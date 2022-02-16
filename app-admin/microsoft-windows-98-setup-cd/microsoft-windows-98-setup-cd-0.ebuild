# Copyright 1999-2015 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Id$

EAPI=5

DESCRIPTION="The .iso image of Microsoft Windows 98 SE setup CD"
HOMEPAGE="http://www.microsoft.com/en-us/windows"
SRC_URI="http://fpemud-distfiles.local/pub/en_win98_se.iso"

LICENSE="unknown"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE=""

RESTRICT="mirror"

S=${WORKDIR}

src_unpack() {
	return
}

src_install() {
	insinto "/usr/share/${PN%-*}"
	doins "${DISTDIR}/en_win98_se.iso"
	ln -f -s "en_win98_se.iso" "${D}/usr/share/${PN%-*}/windows-98-setup.iso"
}
