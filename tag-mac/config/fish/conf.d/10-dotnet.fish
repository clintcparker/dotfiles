# /opt/homebrew/bin/dotnet is a bash shim, not the muxer, and has no sdk/ dir beside it. Tools that
# locate the SDK by probing <dir-of-dotnet>/sdk (MSBuildLocator, and so C# Dev Kit's test runner)
# fail with "Failed to find all versions of .NET Core MSBuild". Put the real root ahead of the shim.
# Must come after 00-homebrew, which prepends /opt/homebrew/bin.
if test -d /opt/homebrew/opt/dotnet/libexec
    fish_add_path -m /opt/homebrew/opt/dotnet/libexec
end

abbr --add csr "dotnet run --project (find **/ClockShark.MVC.csproj)"
