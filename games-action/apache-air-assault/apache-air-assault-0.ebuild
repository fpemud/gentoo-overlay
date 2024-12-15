# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit desktop

DESCRIPTION="Apache Air Assault"
HOMEPAGE=""
SRC_URI=""
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-action/apache-air-assault-data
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
	echo ".config/apache-air-assault/***"
	echo ".cache/apache-air-assault/***"
}
