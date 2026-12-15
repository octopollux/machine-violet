# Windows Git Bash does not always ship unzip. Keep the non-Windows path
# for local callers and pass absolute native paths safely to PowerShell.
extract_zip() {
  case "${OSTYPE:-}" in
    msys*|cygwin*)
      local zip_path destination
      zip_path="$(cygpath -aw "$1")"
      destination="$(cygpath -aw "$2")"
      MV_ZIP_PATH="$zip_path" MV_ZIP_DESTINATION="$destination" \
        powershell.exe -NoProfile -NonInteractive -Command '
          $ErrorActionPreference = "Stop"
          Add-Type -AssemblyName System.IO.Compression.FileSystem
          [IO.Compression.ZipFile]::ExtractToDirectory($env:MV_ZIP_PATH, $env:MV_ZIP_DESTINATION)
        '
      ;;
    *) unzip -q "$1" -d "$2" ;;
  esac
}
