# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop git-r3

DESCRIPTION="SimCity 2000"
HOMEPAGE=""
EGIT_REPO_URI="https://gitee.com/your-own-os/librungame.git"

LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-simulation/simcity2000-prog
         dev-python/librungame
         games-emulation/dosbox-staging"

src_install() {
	dobin "examples/dos/${PN}/sc2000"
	dobin "examples/dos/${PN}/sc2000tool"
	dobin "examples/dos/${PN}/scurk"
}
