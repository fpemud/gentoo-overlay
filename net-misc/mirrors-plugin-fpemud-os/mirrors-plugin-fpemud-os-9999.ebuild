# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit git-r3

EGIT_REPO_URI="https://gitee.com/fpemud/mirrors-plugin-fpemud-os.git"
SRC_URI=""
KEYWORDS="-* amd64 x86"

DESCRIPTION="Mirrors plugin for Fpemud OS specific data"
LICENSE="GPL-3"
SLOT="0"
IUSE=""

RDEPEND="net-misc/mirrors[mirrors_advertiser_httpdir]"
DEPEND=""
