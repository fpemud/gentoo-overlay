# Copyright 1999-2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Final DOOM"
HOMEPAGE="https://www.idsoftware.com"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~ppc64 ~x86"

RDEPEND="
	|| (
		~games-fps/final-doom-data-${PV}
		~games-fps/final-doom-data-gog-${PV}
	)
	games-fps/gzdoom[nonfree(+)]
"

S=${WORKDIR}

src_install() {
	dobin ${FILESDIR}/${PN}
}
