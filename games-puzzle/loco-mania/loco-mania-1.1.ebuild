# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop

DESCRIPTION="Loco-mania is a simulation of a train dispatcher"
HOMEPAGE="http://www.loco-mania.com"
SRC_URI=""
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-puzzle/loco-mania-data
         dev-python/librungame"

S=${WORKDIR}

src_install() {
	dobin "${FILESDIR}/${PN}"
}

pkg_extra_files() {
	echo "~/.config/${PN}/***"
	echo "~/.cache/${PN}/***"
}
