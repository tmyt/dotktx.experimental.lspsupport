# Publishing to NuGet.org

In GitHub, create the `release` environment, restrict it to `v*` tags, and
set the Actions variable `NUGET_USER` to the NuGet.org profile name of the
publishing account (not its email). Protect release tags and use environment
approvals as appropriate.

On NuGet.org, create a [Trusted Publishing policy][policy] for repository
`tmyt/dotktx.experimental.lspsupport`, workflow file `release.yml`,
and environment `release`. Limit the policy to publishing new versions of
`DotKtX.Experimental.LspSupport`.
Allow new package creation for those IDs only if needed for their first
public release. No stored API key is needed.

For a future release, use a new, unpublished package version and tag the
release commit with `v` followed by the NuGet package version, omitting
any `+` build metadata. Pushing that tag starts publication; to dispatch
manually, select the tag rather than a branch. Pull requests verify and pack
without publishing. The release workflow publishes to NuGet.org and uploads
the verified, repository-signed packages downloaded from the public feed.
It does not create a GitHub Release.

## Retrying a partial publication

After a partial upload, wait for the accepted versions to be indexed, then
use **Re-run failed jobs** on the original run. Do not dispatch again or
rebuild: the publish job must reuse the original `unsigned-nupkgs` artifact.

[policy]: https://learn.microsoft.com/en-us/nuget/nuget-org/trusted-publishing#github-actions-setup
