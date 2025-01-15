# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit desktop git-r3

DESCRIPTION="Plants vs Zombies"
HOMEPAGE="https://www.ea.com/games/plants-vs-zombies"
EGIT_REPO_URI="https://gitee.com/your-own-os/librungame.git"

LICENSE="unknown"
SLOT="2010"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-simulation/plants-vs-zombies-prog
         dev-python/librungame
         virtual/wine[abi_x86_32]
         app-emulation/dxvk[abi_x86_32]"

src_prepare() {
	return
}

src_unpack() {
	return
}

src_install() {
	dobin "examples/windows/${PN}/${PN}"
	doicon "${FILESDIR}/${P}.png"
	domenu "${FILESDIR}/${P}.desktop"
}
