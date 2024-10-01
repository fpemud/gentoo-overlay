# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop

DESCRIPTION="F-22 Lightning 2"
HOMEPAGE=""
SRC_URI=""
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-simulation/f22-lightning2-data
         dev-python/librungame
         games-emulation/dosbox-staging"

S=${WORKDIR}

src_install() {
	dobin "${FILESDIR}/${PN}"
}

pkg_extra_files() {
	echo "~/.cache/${PN}/***"
}
