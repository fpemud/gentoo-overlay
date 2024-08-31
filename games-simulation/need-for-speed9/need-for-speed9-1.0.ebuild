# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit desktop

DESCRIPTION="Need For Speed 9 - Most Wanted Black Edition"
HOMEPAGE="http://www.ea.com/need-for-speed-most-wanted"
SRC_URI=""
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-simulation/need-for-speed9-data
         dev-python/librungame
         virtual/wine[abi_x86_32]
         app-emulation/dxvk[abi_x86_32]"

S="${WORKDIR}"

src_install() {
	dobin "${FILESDIR}/${PN}"
	doicon "${FILESDIR}/${PN}.png"
	domenu "${FILESDIR}/${PN}.desktop"
}

pkg_extra_files() {
	echo ".config/need-for-speed9/***"
	echo ".cache/need-for-speed9/***"
}
