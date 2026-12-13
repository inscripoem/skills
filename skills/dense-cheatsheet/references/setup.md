# Runtime setup for the agent

Run this check at first use and after moving computers. Handle setup yourself within the user's permissions. Keep downloads outside the project and the installed skill. No administrator rights, Python, Node or permanent PATH change are needed.

## Find or install Typst

1. Prefer an existing compatible Typst. Check DENSE_TYPST, the workspace instructions, PATH (`command -v typst` or `Get-Command typst.exe -CommandType Application`) and the cache below. Confirm with `--version`. Typst 0.15.1 was tested. If a newer build works, keep it.
2. Only if needed, check OS and architecture with `uname -sm` or `[System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture` in PowerShell. Map AMD64/x64 to x86_64 and arm64 to aarch64. Read official stable release metadata with `gh release view -R typst/typst --json tagName,assets`. If gh is unavailable, request https://api.github.com/repos/typst/typst/releases/latest with curl or Invoke-RestMethod. For a compatibility fallback, inspect the tested release by its tag.
3. Match one asset by CPU and operating system. Expected suffixes are apple-darwin.tar.xz, unknown-linux-musl.tar.xz or pc-windows-msvc.zip. Use its exact filename, release tag and sha256 digest from the same response. If the digest is unavailable, use a trusted package manager with integrity verification, or report the missing check. Never guess the checksum.
4. Store only that release under ~/.cache/dense-cheatsheet/TAG on Unix or %LOCALAPPDATA%\dense-cheatsheet\TAG on Windows. Use `gh release download TAG -R typst/typst -p FILENAME -D CACHE` with the matching values, or download the asset’s official browser_download_url. Compare sha256sum, shasum -a 256 or Get-FileHash -Algorithm SHA256 against the metadata before extraction. Stop on mismatch. Extract via tar -xJf ARCHIVE -C CACHE or Expand-Archive -LiteralPath ARCHIVE -DestinationPath CACHE. Keep the licenses. Verify the executable version. If offline without a compatible engine, prepare the .typ sources and report that rendering is pending.
5. Set DENSE_TYPST to the absolute executable path in the same process as the build, especially when the executable is outside PATH. POSIX example: `DENSE_TYPST="/path/to/typst" sh "/path/to/scripts/build.sh" "/path/to/project"`. PowerShell: `$env:DENSE_TYPST = 'C:\path\typst.exe'` then invoke build.cmd in that shell. Do not put literal quote characters inside the variable. Reuse this cache next time.

## Fonts

For English, leave DENSE_CJK unset. Typst includes Libertinus Serif and math fonts. Typeset exponents with native math such as `$2^(n/2)$`. Check for missing glyphs in the previews.

For Chinese or bilingual output, run the selected binary with `fonts` and set DENSE_CJK to an exact installed family such as Noto Sans CJK SC, PingFang SC or Microsoft YaHei. Set it in the build environment, e.g. `export DENSE_CJK='Noto Sans CJK SC'` or `$env:DENSE_CJK='Microsoft YaHei'`.

If no suitable font exists, fetch only the needed font from the official Noto repository into a fonts subdirectory of the user cache. For Simplified Chinese use https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/OTF/SimplifiedChinese/NotoSansCJKsc-Regular.otf and its license https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/LICENSE . Set TYPST_FONT_PATHS to the absolute fonts directory for both discovery and build. Verify the family appears in `typst fonts` before setting DENSE_CJK. No machine-wide installation is needed. Check for layout changes after any font change.
