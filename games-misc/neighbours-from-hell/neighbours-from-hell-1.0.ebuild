# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop strip-linguas

DESCRIPTION="Neighbours from Hell"
HOMEPAGE="http://www.neighbours-from-hell.com"
SRC_URI="http://fpemud-distfiles.local/httpdir/${PN}.zip
         http://fpemud-distfiles.local/httpdir/${PN}-language-pack-zh_TW.zip"
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND="app-arch/unzip"
RDEPEND="virtual/wine[abi_x86_32]"

S=${WORKDIR}

LANGS="zh_TW"
for X in ${LANGS};
	do IUSE="${IUSE} linguas_${X}"
done

src_unpack() {
	return
}

src_install() {
	strip-linguas ${LANGS}

	unzip -q "${DISTDIR}/${PN}.zip" -d "${D}"
        for f in ${LINGUAS}; do
		unzip -q "${DISTDIR}/${PN}-language-pack-${f}.zip" -d "${D}"
        done
	find "${D}" -type f -print0 | xargs -0 chmod 644
	find "${D}" -type d -print0 | xargs -0 chmod 755

	dobin "${FILESDIR}/${PN}"
	doicon "${FILESDIR}/${PN}.png"
	domenu "${FILESDIR}/${PN}.desktop"
}

pkg_extra_files() {
	echo "~/.local/share/neighbours-from-hell/***"
}
