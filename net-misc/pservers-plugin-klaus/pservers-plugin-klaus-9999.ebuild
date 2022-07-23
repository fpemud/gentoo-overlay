# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit git-r3

EGIT_REPO_URI="https://gitee.com/pservers/pservers-plugin-klaus.git"
SRC_URI=""
KEYWORDS="-* amd64 x86"

DESCRIPTION="pservers plugin: publish git repositories through git protocol, http protocol and klaus web interface"
LICENSE="GPL-3"
SLOT="0"
IUSE=""

RDEPEND="net-misc/pservers
         www-apache/mod_wsgi
         www-apps/klaus"
DEPEND=""
