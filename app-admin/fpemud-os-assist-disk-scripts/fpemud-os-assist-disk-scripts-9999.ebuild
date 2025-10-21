# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit git-r3

DESCRIPTION="Scripts for Fpemud OS Assistant Disk"
SRC_URI=""
EGIT_REPO_URI="https://gitee.com/fpemud/assist-disk-scripts"

KEYWORDS="x86 amd64"
LICENSE="GPL-3"
SLOT="0"
IUSE=""

RDEPEND="${RDEPEND}
         app-arch/p7zip
         app-arch/tar
         app-arch/xz-utils
         dev-python/blessed
         dev-python/grub_install
         dev-python/gstage4
         dev-python/pyudev
         dev-python/strict_hdds[bcachefs,btrfs,ntfs]
         dev-python/strict_openssh
         dev-python/strict_winbcd
         net-misc/dhcpcd
         net-misc/openssh
         net-wireless/bluez
         net-wireless/hostapd"

src_install() {
    dobin bin/*

    exeinto /usr/libexec
    doexe libexec/*

    insinto /etc
    doins etc/rcagent.conf.in
}
