# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit desktop git-r3

DESCRIPTION="LIMBO"
HOMEPAGE="http://limbogame.org"
EGIT_REPO_URI="https://gitee.com/your-own-os/librungame.git"

LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""

DEPEND=""
RDEPEND="games-puzzle/limbo-prog-gog
         dev-python/librungame
         virtual/wine[abi_x86_32]"

S="${WORKDIR}"

src_install() {
	dobin "examples/windows/${PN}/${PN}"
	doicon "${FILESDIR}/${PN}.png"
	domenu "${FILESDIR}/${PN}.desktop"
}
