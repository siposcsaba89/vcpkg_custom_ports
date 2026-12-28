vcpkg_check_linkage(ONLY_STATIC_LIBRARY)

vcpkg_download_distfile(ARCHIVE
    URLS "https://download.adobe.com/pub/adobe/dng/dng_sdk_1_7_1.zip"
    FILENAME "dng_sdk_1_7_1.zip"
    SHA512 3523db4cb6f9d05a54e4df3005f7db5994e5b8e9a6774028161a5d8b457f13c8be8bd090948122d5804cf2308ebdd50f965d81be548ec4d4c045334057a592cd
)
vcpkg_extract_source_archive(PACKAGE_PATH ARCHIVE "${ARCHIVE}")
set(SOURCE_PATH "${PACKAGE_PATH}/dng_sdk")

file(COPY "${CMAKE_CURRENT_LIST_DIR}/cmake/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
file(COPY
    "${CMAKE_CURRENT_LIST_DIR}/cmake/dng_sdk-config.cmake.in"
    "${CMAKE_CURRENT_LIST_DIR}/cmake/jxl-import.cmake"
    DESTINATION "${SOURCE_PATH}/cmake"
)

# libjxl 0.9 has removed the parameter format of these functions
file(READ "${SOURCE_PATH}/source/dng_jxl.cpp" text)
string(REGEX REPLACE "(JxlDecoderGet(ColorAsEncodedProfile|ICCProfileSize|ColorAsICCProfile)[ \t\r\n]*\\(dec,)[ \t\r\n]*&format," "\\1" text "${text}")
file(WRITE "${SOURCE_PATH}/source/dng_jxl.cpp" "${text}")
# only compiled for Android, where these constructors have no parameter filename
file(READ "${SOURCE_PATH}/source/dng_file_stream.cpp" text)
string(REGEX REPLACE "(fdopen [^{]*{[^}]*)filename" "\\1\"file descriptor\"" text "${text}")
file(WRITE "${SOURCE_PATH}/source/dng_file_stream.cpp" "${text}")
vcpkg_replace_string("${SOURCE_PATH}/source/dng_xmp_sdk.cpp" "#define XMP_StaticBuild 1" "")

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_EXAMPLES=ON
)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME dng_sdk)

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug/bin"
    "${CURRENT_PACKAGES_DIR}/debug/include"
    "${CURRENT_PACKAGES_DIR}/debug/share"
)
vcpkg_copy_tools(TOOL_NAMES dng_validate AUTO_CLEAN)
vcpkg_copy_pdbs()
vcpkg_install_copyright(FILE_LIST "${CMAKE_CURRENT_LIST_DIR}/LICENSE.txt")
