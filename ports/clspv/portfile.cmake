if(VCPKG_TARGET_IS_WINDOWS)
    set(PLATFORM windows)
    set(HASH e2e087c043e194bdcca19881ebd0a8a33bf40a0e3520e230cf8a3bbf939e7f19c3a2fe706ec3c14280ccf12e5c771ad5d152efb5c29d5b5614c9f9b9af9bb34d)
else()
    set(PLATFORM linux)
    set(HASH 1d024dd45af7fe4a9877846336c67e193597d3caf77143bc37a193c19abb4b52bf10bba1579566f980613e84be21f3c9531babf72edb07418a8611eb67567980)
endif()

vcpkg_download_distfile(ARCHIVE
    URLS "https://github.com/siposcsaba89/vcpkg_custom_ports/releases/download/clspv-${VERSION}/clspv-${VERSION}-${PLATFORM}-x64.zip"
    FILENAME "clspv-${VERSION}-${PLATFORM}-x64.zip"
    SHA512 ${HASH}
)
vcpkg_extract_source_archive(SOURCE_PATH ARCHIVE "${ARCHIVE}" NO_REMOVE_ONE_LEVEL)

set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

foreach(PROGRAM clspv clspv-reflection spirv-val spirv-dis)
    file(INSTALL "${SOURCE_PATH}/${PROGRAM}${VCPKG_TARGET_EXECUTABLE_SUFFIX}" DESTINATION "${CURRENT_PACKAGES_DIR}/tools/${PORT}" USE_SOURCE_PERMISSIONS)
endforeach()
file(GLOB LICENCES "${SOURCE_PATH}/licences/*.txt")
vcpkg_install_copyright(FILE_LIST ${LICENCES})
