# Copyright 1999-2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="iD Software's Quake 1"
HOMEPAGE="https://www.idsoftware.com/games/quake/quake/"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~ppc64 ~x86"

RDEPEND="
	|| (
		games-fps/quake1-data
		games-fps/quake1-data-gog
	)
	games-fps/vkQuake
"

S=${WORKDIR}

src_install() {
	dobin ${FILESDIR}/${PN}
}
