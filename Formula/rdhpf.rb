# typed: false
# frozen_string_literal: true

class Rdhpf < Formula
  desc "Forward remote Docker container ports to localhost over SSH"
  homepage "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.4/remote-docker-host-port-forwarder_0.2.4_Darwin_arm64.tar.gz"
      sha256 "ecf124063cfc13735329e56361cf8565c3a543e81f95c26f6f48b1aafff9f954"
    end
    on_intel do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.4/remote-docker-host-port-forwarder_0.2.4_Darwin_x86_64.tar.gz"
      sha256 "c35521ee7fbacc427a6df2b32ea21c1dfb106dbbae0b8252dd006605c16a9d5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.4/remote-docker-host-port-forwarder_0.2.4_Linux_arm64.tar.gz"
      sha256 "24a31faa85ca2f58ad38efef6b8bbf9cdbcdd3ef772c43bb2c46c21028b4f2a9"
    end
    on_intel do
      url "https://github.com/tomaszpeksa/remote-docker-host-port-forwarder/releases/download/v0.2.4/remote-docker-host-port-forwarder_0.2.4_Linux_x86_64.tar.gz"
      sha256 "ed686e1d621cfe2daa63a0087379744e1be5d9c50e38ede482dab4929a123a77"
    end
  end

  def install
    bin.install "rdhpf"
  end

  test do
    system "#{bin}/rdhpf", "version"
  end
end
