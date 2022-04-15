# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=7
inherit eutils desktop

DESCRIPTION="Apache Air Assault"
HOMEPAGE=""
SRC_URI="http://fpemud-distfiles.local/pub/${PN}.zip"
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND="app-arch/unzip"
RDEPEND="virtual/wine[abi_x86_32]"

S="${WORKDIR}"

src_unpack() {
	return
}

src_prepare() {
	eapply_user

	# Prepare the wrapper script
	sed -e "s/^GAMEDIR=.*$/GAMEDIR=\/opt\/${PN}/g" \
	    -e "s/^DATADIR=.*$/DATADIR=~\/.cache\/${PN}/g" \
	    -e "s/^CFGDIR=.*$/CFGDIR=~\/.config\/${PN}/g" "${FILESDIR}/${PN}" > "${WORKDIR}/${PN}"
}

src_install() {
	unzip -q "${DISTDIR}/${PN}.zip" -d "${D}"

	# FIXME
	if [ -e "Apache Air Assault/Apache.exe" ] ; then
		cp -f "Apache Air Assault/Apache.exe" "${D}/opt/${PN}/Apache Air Assault"
	fi

	dobin "${FILESDIR}/${PN}"
#	doicon "${FILESDIR}/${PN}.png"
	domenu "${FILESDIR}/${PN}.desktop"
}

pkg_extra_files() {
	echo ".config/apache-air-assault/***"
	echo ".local/share/apache-air-assault/***"
}
