# mise-devtunnel

A mise/vfox tool plugin for installing the [Microsoft Dev Tunnels](https://aka.ms/devtunnels/docs) CLI.

## Usage

```sh
mise plugin install devtunnel https://github.com/<you>/mise-devtunnel.git
mise install devtunnel@1.0.1886+37d3b95bd3
mise use -g devtunnel@1.0.1886+37d3b95bd3
devtunnel --version
```

For local development from this checkout:

```sh
mise plugin link devtunnel .
mise ls-remote devtunnel
mise install devtunnel@1.0.1886+37d3b95bd3
```

## Supported Platforms

This plugin installs the upstream Dev Tunnels CLI binaries for:

- Linux: `x64`, `arm64`
- macOS: `x64`, `arm64`

Windows installation is not implemented by this plugin. Use winget or the official PowerShell install instructions on Windows.

## Version Files

The plugin can read a `.devtunnel-version` file containing a version such as:

```txt
1.0.1886+37d3b95bd3
```

## Notes

Dev Tunnels does not publish the CLI through GitHub releases. This plugin uses Microsoft's `cli-version.json` metadata for `mise ls-remote` and installs from the official versioned Azure Blob Storage URLs.

The Azure Blob endpoints expose MD5 headers, but not SHA256 metadata. Because mise/vfox plugins verify downloads with SHA256, this plugin does not currently provide checksum verification. To add SHA256 verification without depending on another package manager's metadata, maintain a checksum table in the plugin for each supported version and platform.

On Linux, the CLI may require system packages such as `libsecret-1-0` and ICU libraries. This plugin installs the `devtunnel` binary only; it does not install OS packages or perform login/configuration.
