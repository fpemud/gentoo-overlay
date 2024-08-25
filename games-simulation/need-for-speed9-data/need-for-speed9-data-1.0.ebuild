# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit strip-linguas check-reqs desktop

MY_PN=${PN/-data/}

DESCRIPTION="Need For Speed 9 - Most Wanted Black Edition"
HOMEPAGE="http://www.ea.com/need-for-speed-most-wanted"
SRC_URI="http://fpemud-distfiles.local/httpdir/Need.for.Speed.Most.Wanted.Black.Edition.zh_TW.CD1.iso
         http://fpemud-distfiles.local/httpdir/Need.for.Speed.Most.Wanted.Black.Edition.zh_TW.CD2.iso
         http://fpemud-distfiles.local/httpdir/Need.for.Speed.Most.Wanted.Black.Edition.zh_TW.CD3.iso
         http://fpemud-distfiles.local/httpdir/Need.for.Speed.Most.Wanted.Black.Edition.zh_TW.CD4.iso
         http://fpemud-distfiles.local/httpdir/${MY_PN}_update_zh_1.3.zip
         http://fpemud-distfiles.local/httpdir/${MY_PN}_en_US.reg
         http://fpemud-distfiles.local/httpdir/${MY_PN}_zh_TW.reg"
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND="app-arch/unzip
        app-arch/p7zip"
RDEPEND=""

CHECKREQS_DISK_BUILD=5G

LANGS="zh_TW"
for X in ${LANGS};
	do IUSE="${IUSE} linguas_${X}"
done

S="${WORKDIR}"

src_unpack() {
	for i in 1 2 3 4; do
		7z x "${DISTDIR}/Need.for.Speed.Most.Wanted.Black.Edition.zh_TW.CD${i}.iso" -o"${WORKDIR}/nfs9_cd${i}"
	done
	find "${WORKDIR}" -type d -print0 | xargs -0 chmod 755	# FIXME: why 7z create directory with mode 700 when extracting

	# Restruct the game directory
	mkdir "${WORKDIR}/Need For Speed Most Wanted"

	for i in 1 2 3 4; do
		unzip "${WORKDIR}/nfs9_cd${i}/$((i-1))compressed.zip" -d "${WORKDIR}/Need For Speed Most Wanted"
	done

	mkdir -p "${WORKDIR}/language-pack/en_US"
	mkdir -p "${WORKDIR}/language-pack/zh_TW"
	unzip "${WORKDIR}/nfs9_cd4/0en-us_compressed.zip" -d "${WORKDIR}/language-pack/en_US"
	unzip "${WORKDIR}/nfs9_cd4/0zh-tw_compressed.zip" -d "${WORKDIR}/language-pack/zh_TW"
	mkdir "${WORKDIR}/language-pack/en_US/Support"
	mv "${WORKDIR}/nfs9_cd1/Support/en-us" "${WORKDIR}/language-pack/en_US/Support"
	mkdir "${WORKDIR}/language-pack/zh_TW/Support"
	mv "${WORKDIR}/nfs9_cd1/Support/zh-tw" "${WORKDIR}/language-pack/zh_TW/Support"

	cp -r "${WORKDIR}/nfs9_cd1/Support"   "${WORKDIR}/Need For Speed Most Wanted"
	cp "${WORKDIR}/nfs9_cd1/00000000.256" "${WORKDIR}/Need For Speed Most Wanted"
	cp "${WORKDIR}/nfs9_cd1/nfsMW.exe"    "${WORKDIR}/Need For Speed Most Wanted"
	cp "${WORKDIR}/nfs9_cd1/readme.txt"   "${WORKDIR}/Need For Speed Most Wanted"
	cp "${WORKDIR}/nfs9_cd1/server.cfg"   "${WORKDIR}/Need For Speed Most Wanted"

	for i in 1 2 3 4; do
		rm -rf "${WORKDIR}/nfs9_cd${i}"
	done
}

src_install() {
	strip-linguas ${LANGS}

	dodir "opt/${MY_PN}"
	cp -r "Need For Speed Most Wanted" "${D}/opt/${MY_PN}"

	dodir "opt/${MY_PN}/language-pack"
	for f in en_US ${LINGUAS}; do
		cp -r "language-pack/${f}" "${D}/opt/${MY_PN}/language-pack"
		cp -L "${DISTDIR}/${MY_PN}_${f}.reg" "${D}/opt/${MY_PN}/language-pack/${f}.reg"
	done
}
