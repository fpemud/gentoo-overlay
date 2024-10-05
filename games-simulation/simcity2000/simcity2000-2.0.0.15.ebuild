# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop

DESCRIPTION="SimCity 2000"
HOMEPAGE=""
SRC_URI=""
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-simulation/simcity2000-data
         dev-python/librungame
         games-emulation/dosbox-staging"

S=${WORKDIR}

src_install() {
	dobin "${FILESDIR}/sc2000"
	dobin "${FILESDIR}/sc2000tool"
	dobin "${FILESDIR}/scurk"
}

pkg_extra_files() {
	echo "~/.config/${PN}/***"
	echo "~/.cache/${PN}/***"
}
