# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=7

inherit git-r3

DESCRIPTION="A Game center"
HOMEPAGE="https://github.com/team-phoenix/Phoenix"
EGIT_REPO_URI="https://gitee.com/fpemud/sysman"	# FIXME

KEYWORDS="x86 amd64"
LICENSE="GPL-3"
SLOT="0"
IUSE=""

DEPEND="games-emulation/libretro-bnes
        games-emulation/libretro-dosbox-pure
        games-emulation/mame-libretro
        games-util/retro-gtk"
DEPEND="${RDEPEND}
        virtual/pkgconfig"

src_install() {
	# leave empty
	return
}
