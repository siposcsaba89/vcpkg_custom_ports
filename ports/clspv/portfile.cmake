vcpkg_download_distfile(ARCHIVE
    URLS "https://github.com/siposcsaba89/vcpkg_custom_ports/releases/download/clspv-${VERSION}/clspv-${VERSION}-windows-x64.zip"
    FILENAME "clspv-${VERSION}-windows-x64.zip"
    SHA512 e2e087c043e194bdcca19881ebd0a8a33bf40a0e3520e230cf8a3bbf939e7f19c3a2fe706ec3c14280ccf12e5c771ad5d152efb5c29d5b5614c9f9b9af9bb34d
)
vcpkg_extract_source_archive(SOURCE_PATH ARCHIVE "${ARCHIVE}" NO_REMOVE_ONE_LEVEL)

set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

file(GLOB PROGRAMS "${SOURCE_PATH}/*.exe")
file(INSTALL ${PROGRAMS} DESTINATION "${CURRENT_PACKAGES_DIR}/tools/${PORT}")
file(GLOB LICENCES "${SOURCE_PATH}/licences/*.txt")
vcpkg_install_copyright(FILE_LIST ${LICENCES})
