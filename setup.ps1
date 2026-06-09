# Setup script for neocities-ruby on Windows
# Requires RubyInstaller (https://rubyinstaller.org/) with Ruby 3.0+
#
# Ruby 4.0 compatibility fixes already applied to this repo:
#   bin/neocities          - File.expand_path so the load path resolves on Windows
#   lib/neocities/client.rb - rescue LoadError (LoadError is ScriptError, not StandardError)
#   neocities.gemspec      - Ruby reject instead of shell grep; fiddle added (dropped from stdlib in Ruby 4.0)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Find ridk (ships with RubyInstaller)
$ridk = Get-Item 'C:\Ruby*\bin\ridk.cmd' -ErrorAction SilentlyContinue |
        Sort-Object Name -Descending |
        Select-Object -First 1 -ExpandProperty FullName

if (-not $ridk) {
    $ridk = (Get-Command ridk -ErrorAction SilentlyContinue)?.Source
}

if (-not $ridk) {
    Write-Error "ridk not found. Install Ruby via RubyInstaller from https://rubyinstaller.org/ and re-run."
    exit 1
}

Write-Host "Found ridk: $ridk"

# Step 1 – Install MSYS2 + MINGW toolchain (required to build native gems: json, openssl, llhttp-ffi, fiddle)
Write-Host "`nStep 1: Installing MSYS2 and MINGW development toolchain..."
& $ridk install 3
if ($LASTEXITCODE -ne 0) { Write-Error "ridk install failed"; exit 1 }

# Step 2 – Install gem dependencies
Write-Host "`nStep 2: Running bundle install..."
& $ridk exec bundle install
if ($LASTEXITCODE -ne 0) { Write-Error "bundle install failed"; exit 1 }

Write-Host @"

Setup complete.

  Run from source:
    bundle exec ruby bin/neocities

  Install as a gem globally:
    gem build neocities.gemspec
    gem install neocities-*.gem
    neocities
"@
