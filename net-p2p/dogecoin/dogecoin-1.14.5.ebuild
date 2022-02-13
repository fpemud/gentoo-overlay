# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=7

DB_VER="4.8"
inherit autotools bash-completion-r1 db-use systemd flag-o-matic

DESCRIPTION="Dogecoin is a community-driven cryptocurrency that was inspired by a Shiba Inu meme."
HOMEPAGE="https://dogecoin.com"
SRC_URI="https://github.com/dogecoin/dogecoin/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~mips ~ppc ~ppc64 ~x86 ~amd64-linux ~x86-linux"
IUSE="test +wallet"
RESTRICT="!test? ( test )"

RDEPEND="
	wallet? ( sys-libs/db:$(db_ver_to_slot "${DB_VER}")=[cxx] )
"
BDEPEND="
	>=sys-devel/automake-1.13
	|| ( >=sys-devel/gcc-7[cxx] >=sys-devel/clang-5 )
"

src_configure() {
	local my_econf=(
		$(use_enable test tests)
		$(use_enable wallet)
	)
	econf "${my_econf[@]}"
}

#pkg_extra_files() {
#        echo "/var/cache/bitcoind/***"
#}
