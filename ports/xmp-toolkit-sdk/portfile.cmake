vcpkg_check_linkage(ONLY_STATIC_LIBRARY)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO adobe/XMP-Toolkit-SDK
    REF v2025.03
    SHA512 b2282b53b954b3e0b173733c80f3e5580cc7ee7a0b54117516dc396d538c33837dc359385773ddd639bf70a7497e1d625de3b93b5b80ef189ff894a2dcba7763
)

file(COPY "${CMAKE_CURRENT_LIST_DIR}/cmake/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
file(COPY "${CMAKE_CURRENT_LIST_DIR}/cmake/xmp-toolkit-sdk-config.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")
configure_file("${CMAKE_CURRENT_LIST_DIR}/cmake/XMPCore.cmake" "${SOURCE_PATH}/XMPCore/CMakeLists.txt" COPYONLY)
configure_file("${CMAKE_CURRENT_LIST_DIR}/cmake/XMPFiles.cmake" "${SOURCE_PATH}/XMPFiles/CMakeLists.txt" COPYONLY)

file(GLOB_RECURSE sources "${SOURCE_PATH}/XMPCore/source/*" "${SOURCE_PATH}/XMPFiles/source/*" "${SOURCE_PATH}/source/*")
foreach(source IN LISTS sources)
    file(READ "${source}" text)
    if(text MATCHES "third-party/(expat/lib/expat|zlib/zlib)\\.h")
        vcpkg_replace_string("${source}" "\"third-party/expat/lib/expat.h\"" "<expat.h>" IGNORE_UNCHANGED)
        vcpkg_replace_string("${source}" "\"third-party/zlib/zlib.h\"" "<zlib.h>" IGNORE_UNCHANGED)
    endif()
endforeach()

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}")
vcpkg_cmake_install()
vcpkg_cmake_config_fixup()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
vcpkg_copy_pdbs()
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
