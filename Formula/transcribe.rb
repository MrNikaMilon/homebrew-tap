class Transcribe < Formula
  desc "Native CLI for local audio and video transcription"
  homepage "https://github.com/MrNikaMilon/transcribe"

  url "https://github.com/MrNikaMilon/transcribe/releases/download/v0.2.0-rc.2/transcribe-v0.2.0-rc.2-macos-arm64.tar.gz"
  version "0.2.0-rc.2"
  sha256 "17aa07bacb2e42d8363a6a7962d9944a0b10e95eaecd7a62c3c56a8df0761943"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "ffmpeg"

  def install
    bin.install "bin/transcribe"
    share.install "share/transcribe"
    pkgshare.install "build-info.txt"
  end

  def caveats
    <<~EOS
      model weights are not included.

      run transcribe --show-config to locate the model directory.
    EOS
  end

  test do
    ENV["TRANSCRIBE_HOME"] = "#{testpath}/data"

    expected_version = version.to_s.split("-").first

    assert_match "transcribe #{expected_version}",
                 shell_output("#{bin}/transcribe --version")

    assert_match "ggml-large-v3.bin",
                 shell_output("#{bin}/transcribe --show-config")

    assert_predicate testpath/"data/transcribe.conf", :exist?
  end
end
