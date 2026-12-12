# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Open-source PKCS#11 module for Serbian ID smart cards (Gemalto)"
HOMEPAGE="https://github.com/ubavic/srb-id-pkcs11"
EGIT_REPO_URI="https://github.com/ubavic/srb-id-pkcs11.git"

declare -g -r -A ZBS_DEPENDENCIES=(
	[base-0.1.0-rhH4pnQtBQAnE-Gqr4QxkvJZ-HVzjbE8H7vXVg8kRBLI.tar.gz]='https://github.com/kofi-q/base-z/archive/347191af7460c414dd6af5bb277e095259e33043.tar.gz'
	[pcsc-0.1.0-sAX2ftQhBgA4eIzZcQ6-puQh0NJ_iwTVdqSs6nHw7AjF.tar.gz]='https://github.com/ubavic/pcsc-z/archive/93a8112734f30f2c8866434302819415b822edf4.tar.gz'
)

ZIG_SLOT="0.17"
ZIG_NEEDS_LLVM=1
inherit zig git-r3

LICENSE="Unlicense"
SLOT="0"
KEYWORDS=""
IUSE=""

DEPEND="sys-apps/pcsc-lite"
RDEPEND="${DEPEND}"

SRC_URI="${ZBS_DEPENDENCIES_SRC_URI}"

src_unpack() {
	git-r3_src_unpack
	zig_src_unpack
}

pkg_postinst() {
	elog "Installed PKCS#11 module:"
	elog "  /usr/$(get_libdir)/libsrb-id-pkcs11.so"
	elog
	elog "Ensure pcscd is running and your reader is visible in pcsc_scan."
	elog
	elog "To register in an NSS DB (LibreOffice/Firefox-style), e.g.:"
	elog "  modutil -dbdir sql:\$HOME/.pki/nssdb \\"
	elog "    -add \"Srb ID PKCS11\" \\"
	elog "    -libfile /usr/$(get_libdir)/libsrb-id-pkcs11.so"
}
