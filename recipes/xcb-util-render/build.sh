PKG_CODE="SSTxcbr"
VERSION="0.3.10"
URL="https://xorg.freedesktop.org/archive/individual/lib/xcb-util-renderutil-0.3.10.tar.xz"
SHA256="3e15d4f0e22d8ddbfbb9f5d77db43eacd7a304029bf25a6166cc63caa96d04ba"

build_xcb_util_render() {
    banner "Building: xcb-util-renderutil ${VERSION}"
    local staging_destination="${STAGING}/xcb-util-render"
    rm -rf "$staging_destination" "${WORK}/xcb-util-renderutil-${VERSION}"

    ensure_deps xcb-util-render

    download "${URL}" "${SOURCES}/xcb-util-renderutil-${VERSION}.tar.xz"
    verify_sha256 "${SOURCES}/xcb-util-renderutil-${VERSION}.tar.xz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/xcb-util-renderutil-${VERSION}.tar.xz"

    std_cross_build xcb-util-render "${WORK}/xcb-util-renderutil-${VERSION}" "$staging_destination" \
        --disable-static \
        XORG_MACROS_CFLAGS=" " \
        XORG_MACROS_LIBS=" "

    cp -rP "${staging_destination}${PREFIX}/lib"/libxcb-render-util.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -r  "${staging_destination}${PREFIX}/include"/* "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig"
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/xcb-renderutil.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/xcb-util-render"
}
