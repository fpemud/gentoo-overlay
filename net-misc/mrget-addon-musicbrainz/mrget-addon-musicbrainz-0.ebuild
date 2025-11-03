# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

DESCRIPTION="mrget addon ${PN}"
LICENSE="GPL-3"
SLOT="0"
KEYWORDS="*"
IUSE=""

RDEPEND="dev-python/mrget"
DEPEND=""

S="${WORKDIR}"

src_install() {
        MYPATH="/usr/share/mrget"
	dodir "$MYPATH"
	cp ${FILESDIR}/* "${D}${MYPATH}"
}
