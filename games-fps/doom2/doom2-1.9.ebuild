# Copyright 1999-2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="DOOM II"
HOMEPAGE="https://www.idsoftware.com"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~ppc64 ~x86"

RDEPEND="
	|| (
		~games-fps/doom2-data-${PV}
		~games-fps/doom2-data-gog-${PV}
	)
	|| (
		games-fps/gzdoom[nonfree(+)]
		games-engines/odamex
		games-fps/chocolate-doom
		games-fps/doomsday
		games-fps/prboom-plus
	)
"
