# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop

DESCRIPTION="Home Sheep Home 2 - A Little Epic"
HOMEPAGE="http://homesheephome2.com"
SRC_URI="http://fpemud-distfiles.local/pub/${PN}.zip"
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-puzzle/home-sheep-home2-data
         dev-python/librungame
         virtual/wine[abi_x86_32]"

S=${WORKDIR}

src_install() {
	dobin "${FILESDIR}/${PN}"
	doicon "${FILESDIR}/${PN}.png"
	domenu "${FILESDIR}/${PN}.desktop"
}

pkg_extra_files() {
	echo "~/.cache/${PN}/***"
}
