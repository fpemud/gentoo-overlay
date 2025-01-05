# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop git-r3

DESCRIPTION="F-22 Lightning 2"
HOMEPAGE=""
EGIT_REPO_URI="https://gitee.com/your-own-os/librungame.git"

LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-simulation/f22-lightning2-prog
         dev-python/librungame
         games-emulation/dosbox-staging"

src_install() {
	dobin "examples/windows/${PN}/${PN}"
}
