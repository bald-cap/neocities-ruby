# neocities-ruby Setup

## Windows

1. Install Ruby
   ```
   winget install RubyInstallerTeam.Ruby.4.0
   ```

2. Add Ruby to your PATH (run in PowerShell)
   ```powershell
   $rubyPath = "C:\Ruby40-x64\bin"
   $oldPath = [Environment]::GetEnvironmentVariable("Path", "User")
   if ($oldPath -notlike "*$rubyPath*") {
       [Environment]::SetEnvironmentVariable("Path", $oldPath + ";$rubyPath", "User")
   }
   ```
   Then restart your terminal for the change to take effect.

3. Clone the repository
   ```
   git clone https://github.com/neocities/neocities-ruby.git
   cd neocities-ruby
   ```

4. Install MSYS2 and MINGW development toolchain (required to build native gems)
   ```
   C:\Ruby40-x64\bin\ridk install 3
   ```
   When prompted again at the end, press Enter to exit.

5. Install gem dependencies
   ```
   C:\Ruby40-x64\bin\ridk exec bundle install
   ```

## Running

Run the CLI from source:
```
bundle exec ruby bin/neocities
```

Or install as a gem globally:
```
gem build neocities.gemspec
gem install neocities-*.gem
neocities
```

## Notes

These fixes are already applied in this repo for Ruby 4.0 compatibility (not needed on the original upstream):

- `bin/neocities` — use `File.expand_path` so the load path resolves correctly on Windows
- `lib/neocities/client.rb` — `rescue LoadError` instead of bare `rescue` (`LoadError` is a `ScriptError`, not `StandardError`)
- `neocities.gemspec` — replace shell `grep` with Ruby `reject`; add `fiddle` (removed from stdlib in Ruby 4.0)
