set -euo pipefail

version=2026-12-16
commit=a2f3e19d4ad1e876894251632e20c557518ddfd2

cd /work
[ -d clspv ] || git clone https://github.com/google/clspv
git -C clspv checkout "$commit"
(cd clspv && python3 utils/fetch_sources.py)

cmake -S clspv -B build -G Ninja -DCMAKE_BUILD_TYPE=Release \
    "-DCMAKE_EXE_LINKER_FLAGS=-static-libstdc++ -static-libgcc"
cmake --build build --target clspv clspv-reflection spirv-val spirv-dis

rm -rf package
mkdir -p package/licences
for program in clspv clspv-reflection spirv-val spirv-dis; do
    file=$(find build -type f -name "$program" -executable -print -quit)
    install -s -m 755 "$file" package/
done
cp clspv/LICENSE package/licences/clspv.txt
cp clspv/third_party/llvm/llvm/LICENSE.TXT package/licences/llvm.txt
cp clspv/third_party/llvm/clang/LICENSE.TXT package/licences/clang.txt
cp clspv/third_party/llvm/libclc/LICENSE.TXT package/licences/libclc.txt
cp clspv/third_party/SPIRV-Headers/LICENSE package/licences/SPIRV-Headers.txt
cp clspv/third_party/SPIRV-Tools/LICENSE package/licences/SPIRV-Tools.txt

{
    echo "clspv, the OpenCL C to SPIR-V compiler, built for Linux x64 (Release) on Debian 13."
    echo "This is an unofficial build without changes to the source. It is not made or supported by Google or Khronos."
    echo
    echo "Source:"
    for repository in clspv clspv/third_party/llvm clspv/third_party/SPIRV-Tools clspv/third_party/SPIRV-Headers; do
        echo "  $(git -C "$repository" remote get-url origin) $(git -C "$repository" rev-parse HEAD)"
    done
    echo
    echo 'The licences are in the folder "licences".'
} > package/README.txt

zip="/work/clspv-$version-linux-x64.zip"
rm -f "$zip"
(cd package && zip -qr "$zip" .)
sha512sum "$zip"
