# Copyright 1999-2015 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Id$

EAPI=7

DESCRIPTION="The .iso image of Microsoft Windows XP setup CD (amd64)"
HOMEPAGE="http://www.microsoft.com/en-us/windows"
SRC_URI="http://fpemud-distfiles.local/pub/en_win_xp_pro_x64_with_sp2_vl_X13-41611.iso"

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
	doins "${DISTDIR}/en_win_xp_pro_x64_with_sp2_vl_X13-41611.iso"
	ln -f -s "en_win_xp_pro_x64_with_sp2_vl_X13-41611.iso" "${D}/usr/share/${PN%-*}/windows-xp-setup-amd64.iso"
}
