class AgentUsage < Formula
  desc "Coding agents' plan limits, forecasts and costs in the terminal"
  homepage "https://github.com/avihut/agent-usage"
  url "https://github.com/avihut/agent-usage/releases/download/v0.104.0/agent-usage-0.104.0-macos.tar.gz"
  version "0.104.0"
  sha256 "26403f92f3ebb9ebb26edbddeac3335864615b315369149c92989f56ad3efbdc"
  license "MIT"

  depends_on macos: :sequoia

  def install
    # One directory for all of them: each finds the others beside itself, and
    # a status line finds usage-cli beside the engine launchd runs.
    libexec.install "agent-usage", "usage-tui", "usaged"
    libexec.install_symlink libexec/"agent-usage" => "usage-cli"
    bin.install_symlink libexec/"agent-usage", libexec/"usage-cli", libexec/"usage-tui"
  end

  def caveats
    <<~EOS
      Run `agent-usage` to open the dashboard. The first time, it also sets up
      the background engine that reads your limits (a launch agent).

      Before uninstalling, if you don't have the menu bar app, remove the
      engine: agent-usage daemon uninstall
      If you do have it, skip that step: it would switch off the app's
      background engine too.
    EOS
  end

  test do
    assert_equal "agent-usage #{version}", shell_output("#{bin}/agent-usage --version").strip
    assert_equal "usage-tui #{version}", shell_output("#{bin}/usage-tui --version").strip
    assert_equal "usaged #{version}", shell_output("#{libexec}/usaged --version").strip
  end
end
