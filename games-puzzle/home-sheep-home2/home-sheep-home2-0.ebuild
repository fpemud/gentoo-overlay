# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop git-r3

DESCRIPTION="Home Sheep Home 2 - A Little Epic"
HOMEPAGE="http://homesheephome2.com"
EGIT_REPO_URI="https://gitee.com/your-own-os/librungame.git"

LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="games-puzzle/home-sheep-home2-prog
         dev-python/librungame
         virtual/wine[abi_x86_32]"

src_install() {
	dobin "examples/windows/${PN}/${PN}"
	doicon "${FILESDIR}/${PN}.png"
	domenu "${FILESDIR}/${PN}.desktop"
}
