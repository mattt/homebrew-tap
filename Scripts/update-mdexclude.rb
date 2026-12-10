#!/usr/bin/env ruby
# frozen_string_literal: true

# Update the binary formula only after a complete, verified stable release.
require_relative "release"

repo = "mattt/mdexclude"

template = <<~'EOS'
  class Mdexclude < Formula
    desc "Exclude folders from Spotlight indexing on macOS"
    homepage "https://github.com/mattt/mdexclude"
    %<darwin_arm64>s
    license "MIT"

    depends_on :macos

    on_macos do
      depends_on macos: :ventura

      on_intel do
        %<darwin_amd64>s
      end
    end

    def install
      bin.install "mdexclude"
    end

    test do
      assert_match version.to_s, shell_output("#{bin}/mdexclude --version")
    end
  end
EOS

render = lambda do |version, archives, checksums|
  stanzas = archives.to_h do |target, name|
    pad = if target == "darwin_arm64"
      "  "
    else
      "      "
    end
    [target.to_sym, Release.asset_stanza(repo, version, name, checksums[name], pad)]
  end
  format(template, **stanzas)
end

Release.update(
  repo:     repo,
  path:     "Formula/mdexclude.rb",
  previous: %r{/download/v(\d+\.\d+\.\d+)/},
  archives: ->(version) { %w[darwin_arm64 darwin_amd64].to_h { |t| [t, "mdexclude_#{version}_#{t}.tar.gz"] } },
  manifest: ->(version) { "mdexclude_#{version}_checksums.txt" },
  render:   render,
)
