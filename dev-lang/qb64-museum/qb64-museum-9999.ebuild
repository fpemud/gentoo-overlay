# Copyright 1999-2013 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit git-r3

DESCRIPTION="Programs tested and fixed for QB64-PE"
HOMEPAGE="https://github.com/a740g/QB64-Museum"
SRC_URI=""
EGIT_REPO_URI="https://github.com/a740g/QB64-Museum.git"

LICENSE="freedist"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE=""

DEPEND=""
RDEPEND="${DEPEND}"

src_install() {
	insinto "/usr/share/${PN}"
	doins -r *
}
