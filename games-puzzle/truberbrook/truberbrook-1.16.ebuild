# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop

DESCRIPTION="A Sci-Fi-Mystery Adventure Game with handmade scenery."
HOMEPAGE="https://www.factorio.com"
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror"

DEPEND=""
RDEPEND="=games-puzzle/truberbrook-data-${PV}"

S=${WORKDIR}

src_install() {
	dobin "${FILESDIR}/${PN}"
	dosym ../../../opt/${PN}/Truberbrook.png /usr/share/pixmaps/${PN}.png
	domenu "${FILESDIR}/${PN}.desktop"
	# make_desktop_entry "${PN}" "${PN}" "${PN}" "Games;"	# complains Games is not a standard category?
}
