# typed: false
# frozen_string_literal: true

class Rdhpf < Formula
  desc "Forward remote Docker container ports to localhost over SSH"
  homepage "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.3/remote-docker-host-port-forwarder_0.2.3_Darwin_arm64.tar.gz"
      sha256 "6a8b021be20715445329244b1547f6a6b504504bff1514ff57e5b9e8f360c987"
    end
    on_intel do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.3/remote-docker-host-port-forwarder_0.2.3_Darwin_x86_64.tar.gz"
      sha256 "05d1b0e736f7e614c1cc70176b519158c0659c0d895bf183db2efeea57b8f5a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.3/remote-docker-host-port-forwarder_0.2.3_Linux_arm64.tar.gz"
      sha256 "05791f3ed5a4b774aeed1996fd0d7ac9d2e7784e1e59a15c438400f4d6b9766f"
    end
    on_intel do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.3/remote-docker-host-port-forwarder_0.2.3_Linux_x86_64.tar.gz"
      sha256 "f1abedd206e13d9118fe62731452df26d4d2f6f42923275c50c08ef51587fb55"
    end
  end

  def install
    bin.install "rdhpf"
  end

  test do
    system "#{bin}/rdhpf", "version"
  end
end
