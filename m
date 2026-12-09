Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810590;
	b=Ac/pOcie3dDYpktd2l3v7F7uDFFSm2c4h6UT1IVLwoIeCDITA/d0/A4a3Cdcc7LGa2IC
	 Bmj7WTOgO5C652/jI0K9D/KJMUKrSP7ctP7PM4/BWvIFj7k57GE5A5kU6KEHdS3Ltgvgi
	 F4+gLxyED6Qyrgn8JLLyUSL/CYDKab5y2byiFagQrpotPIzS3icBcMj9BhGQRQ00j3wNf
	 u8/BKI6x0Xa+ecBHZiNtgE3AoKNNwl96cbFPHG0FBk7cbnoLJUkVDt/Bg5tzH1YMM/Epw
	 aOUoYlb3SZEq2zvmN9uCX9UJ3G7ko96Uv0I+l10gU7dxu3aF2xFZk514b/WLGAKsELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=xAurUT7LKBrLO85Npu6MPkYZGm4plmlcx7dMVXEIe+c=;
	b=YbcDVsftxs6t1qFcywEzb8hj7vuWcRKa1lBsFSqYuqjPd1B1IEZlkc+skYg+Yaxe+HXd
	 yF7fQ8z0BTbcd4jrFV38avJ04WLwkDty+zIsKhyBmGIeWoRcox7pI2aGMNZsR0qQK6mxP
	 6k0PKip1XuoNY/h0y/LZYxfgZcLtv472jMHg2B43lzZXkETsq6PgF0FyTXKMlRaBkEYf5
	 u2DHf8KvmtTzWvUgX6z9rtArEwmLOMlmpbkg8vH9whOuzidBIVFTJQ8Xz6pfctdgbkXYx
	 M6jdSRMzaLzx1bNlOHPRUl8n+Z9mWTB6l1mZy5Lu10EEkpBnj5Ax2if5E2xJvN9HCFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR7s6vCK;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E4F606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 10:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JR7s6vCK
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b45386310so382808eaf.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 02:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810589; x=1797415389; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xAurUT7LKBrLO85Npu6MPkYZGm4plmlcx7dMVXEIe+c=;
        b=JR7s6vCKMIvdOmiQSsTtb/0agMur+nYcMfe4hVeZtB6ioZMMMv1t+4KyWtbmZ8Fnbs
         vBJi4V0Td5uy87QNdUAVOHc5+s8OO28dDjqEh5UpdHKRsrejyZl44TxRK1f8oN/cD82X
         4LHb2HWXc/OgCCqG2vlTyyU/fdXOClbEVRT3m12RuXwMqkNqJizdFEylJPea+NeWZcJf
         nTHiuGqOOqi5Ako5mCSuBJDrqmzSze0GjdB68FQVjBFWGjuFHG4Nqzq1MyqcRA5A+DHI
         cg0+TK74Tfj6n2PZUZv1m72kmYUN4ERQfajv3yNvNq6UtyShjTEGaZbHoFX+fdq3ME1K
         HxrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810589; x=1797415389;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAurUT7LKBrLO85Npu6MPkYZGm4plmlcx7dMVXEIe+c=;
        b=AmwQNDROktN2GGzyef6h0qhKIFm62hyhgNElEu5oGP8scNBk31GbPOLaGkkugaVSRp
         XcufLhWCeBHurUFWESqZElRAAnsahKPIDvVRCwh9dZYbDZDkMO/5qQewz5T+KYeRaEpV
         3ajoEYL1WBZZWJOBqhUu4GphcOMzghG8GSdkXW/lS1TJkV34GCuZtVlTSO0uCynfiUxW
         DpBwcDbQza6J/vxSXQ8bI8erM94LNY9QNEEyzNdbUcBiQRJ1Lu9MWzJ6KDLEyR/59ewj
         kDOACi9PpkacskKx+OOnW5WVA2k9jBaZKTXV38eAGC+gmp13Ry3xRklQmbv3THqvRv2G
         xntw==
X-Gm-Message-State: APuU4Z9sFTEk9qLAUPLFmG5XBJrCui9jIq+z7HKAYdou2jOd104PEVWS
	8TpCT447n61GPCyi4NMHtcwHL0a406IQUbfSB5l7LMB69dj4NJPoEuBjjPhe9w==
X-Gm-Gg: AZFdTZcayI8/M42WA0IidSTxoJMcgybzdNU0PDrL6FZTAZfvIWUqwy+Bf9nu2egAVtY
	nyOs+1pRfRcutfo4WOxOjwruhFLXCHk8ooPp12DFX92cxFOkJXWMmUX5UTmh7ZRiWYB2qjMo6iO
	EI+fp7wrPF0F6NsvylVCGOzghw6gTDlwWf0q7hahKMnXVU/YTQlADmj9LtkLMK9SWi7uRrnqtQF
	EDt7MZJzxEWYAztVvW2VkjifDVrynTo4uPyHSvGxTdnhav+O3W1D3DPc/9eS4hnwb6PeUra1RZc
	fVdr1tSgomPac+i78k/Nf2ss7Gsd4W4InC21ZTDUn8JCur6floCZmJoxlbNo1yEjarSRIL9xBrk
	Am6TbY2dyrJ+afw2/jdp+g/XhWTOxyBbFUXbYmVfGp6t6BbfDxwwRvX3Ot4m44rp3yBPXRYagA5
	oScmfqFgJV7qDgeJP3nzzKmud5f/VWycF5e+Eskno78oHoGRHCBjAg9Q5WMnMtoHQzt5ga0DL3d
	Pm/GVDm5c76o7RsXDbsyUr+ser6q+rGymmxrtU0NbOvAAavuvCO82FpoexdVG9LDRJgPx3ylKtA
	jzAjBpFBbjnyA9eUONtKrc4G7r8JtvfMEQ==
X-Received: by 2002:a05:6820:a299:10b0:6dc:3be3:bb81 with SMTP id 006d021491bc7-71c29bb296bmr1130016eaf.35.1796810588753;
        Wed, 09 Dec 2026 02:03:08 -0800 (PST)
Received: from [127.0.0.1] ([135.232.216.86])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm1702075a34.24.2026.12.09.02.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:03:07 -0800 (PST)
Message-Id: <842a5fd52480ee876b1e4edf139b61f87d6a982c.1796810581.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2513.git.git.1796810581.gitgitgadget@gmail.com>
References: <pull.2513.git.git.1796810581.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 10:03:01 +0000
Subject: [PATCH 2/2] ci: restore reliable Ubuntu dependency setup
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

The Ubuntu CI containers cannot reach package archives over HTTP,
and their minimal images lack the CA bundle needed for HTTPS. Mount
the runner CA bundle as a separate read-only file and configure APT
to use it, without replacing the container image trust store.

Fetch Git LFS from its canonical release URL as well, since the
former github/git-lfs URL now fails in CI.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 .github/workflows/main.yml | 19 ++++++++++++++++++-
 ci/install-dependencies.sh | 25 +++++++++++++++++++++----
 2 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/main.yml b/.github/workflows/main.yml
index 2702ba982d..3ac8f060f5 100644
--- a/.github/workflows/main.yml
+++ b/.github/workflows/main.yml
@@ -444,6 +444,8 @@ jobs:
           && 'ubuntu-24.04' || 'ubuntu-latest' }}
     container:
       image: ${{ matrix.vector.image }}
+      volumes:
+        - /etc/ssl/certs/ca-certificates.crt:/etc/apt/runner-ca-bundle.crt:ro
       options: ${{ github.repository_visibility == 'private' && '--pids-limit 16384 --ulimit nproc=16384:16384 --ulimit nofile=32768:32768' || '' }}
     steps:
     - name: prepare libc6 for actions
@@ -461,6 +463,18 @@ jobs:
         then
           dnf -yq update && dnf -yq install git
         else
+          for source in /etc/apt/sources.list /etc/apt/sources.list.d/*.list /etc/apt/sources.list.d/*.sources
+          do
+            test -f "$source" || continue
+            sed -i \
+              -e 's|http://archive.ubuntu.com/ubuntu|https://archive.ubuntu.com/ubuntu|g' \
+              -e 's|http://security.ubuntu.com/ubuntu|https://security.ubuntu.com/ubuntu|g' \
+              "$source"
+          done
+          printf 'Acquire::https::CaInfo "/etc/apt/runner-ca-bundle.crt";\n' \
+            > /etc/apt/apt.conf.d/99runner-ca
+          printf 'Acquire::Retries "5";\n' \
+            > /etc/apt/apt.conf.d/99runner-retries
           apt-get -q update && apt-get -q -y install git
         fi
     - uses: actions/checkout@d23441a48e516b6c34aea4fa41551a30e30af803 # v6
@@ -499,7 +513,10 @@ jobs:
       jobname: RustAnalysis
       CI_JOB_IMAGE: ubuntu:rolling
     runs-on: ubuntu-latest
-    container: ubuntu:rolling
+    container:
+      image: ubuntu:rolling
+      volumes:
+        - /etc/ssl/certs/ca-certificates.crt:/etc/apt/runner-ca-bundle.crt:ro
     concurrency:
       group: rust-analysis-${{ github.ref }}
       cancel-in-progress: ${{ needs.ci-config.outputs.skip_concurrent == 'yes' }}
diff --git a/ci/install-dependencies.sh b/ci/install-dependencies.sh
index 1967c0e330..e85c9b40bd 100755
--- a/ci/install-dependencies.sh
+++ b/ci/install-dependencies.sh
@@ -8,7 +8,7 @@
 begin_group "Install dependencies"
 
 P4WHENCE=https://cdist2.perforce.com/perforce/r23.2
-LFSWHENCE=https://github.com/github/git-lfs/releases/download/v$LINUX_GIT_LFS_VERSION
+LFSWHENCE=https://github.com/git-lfs/git-lfs/releases/download/v$LINUX_GIT_LFS_VERSION
 JGITWHENCE=https://repo1.maven.org/maven2/org/eclipse/jgit/org.eclipse.jgit.pgm/6.8.0.202311291450-r/org.eclipse.jgit.pgm-6.8.0.202311291450-r.sh
 CARGO_MSRV_VERSION=0.18.4
 CARGO_MSRV_WHENCE=https://github.com/foresterre/cargo-msrv/releases/download/v$CARGO_MSRV_VERSION/cargo-msrv-x86_64-unknown-linux-musl-v$CARGO_MSRV_VERSION.tgz
@@ -45,6 +45,22 @@ ubuntu-*|i386/debian-*|debian-*)
 
 	case "$distro" in
 	ubuntu-*)
+		for source in /etc/apt/sources.list /etc/apt/sources.list.d/*.list /etc/apt/sources.list.d/*.sources
+		do
+			test -f "$source" || continue
+			sudo sed -i \
+				-e 's|http://archive.ubuntu.com/ubuntu|https://archive.ubuntu.com/ubuntu|g' \
+				-e 's|http://security.ubuntu.com/ubuntu|https://security.ubuntu.com/ubuntu|g' \
+				"$source"
+		done
+		if test -r /etc/apt/runner-ca-bundle.crt
+		then
+			printf 'Acquire::https::CaInfo "/etc/apt/runner-ca-bundle.crt";\n' |
+				sudo tee /etc/apt/apt.conf.d/99runner-ca >/dev/null
+		fi
+		printf 'Acquire::Retries "5";\n' |
+			sudo tee /etc/apt/apt.conf.d/99runner-retries >/dev/null
+
 		SVN='libsvn-perl subversion'
 		LANGUAGES='language-pack-is'
 		;;
@@ -57,7 +73,7 @@ ubuntu-*|i386/debian-*|debian-*)
 	sudo apt-get -q update
 	sudo apt-get -q -y install \
 		$LANGUAGES apache2 cvs cvsps git gnupg $SVN \
-		make libssl-dev libcurl4-openssl-dev libexpat-dev wget sudo default-jre \
+		make libssl-dev libcurl4-openssl-dev libexpat-dev curl wget sudo default-jre \
 		tcl tk gettext zlib1g-dev perl-modules liberror-perl libauthen-sasl-perl \
 		libemail-valid-perl libio-pty-perl libio-socket-ssl-perl libnet-smtp-ssl-perl libdbd-sqlite3-perl libcgi-pm-perl \
 		libsecret-1-dev libpcre2-dev meson ninja-build pkg-config cargo \
@@ -96,8 +112,9 @@ ubuntu-*|i386/debian-*|debian-*)
 		echo "$(tput setaf 6)Perforce Client Version$(tput sgr0)"
 		p4 -V
 
-		wget --quiet \
-		     "$LFSWHENCE/git-lfs-linux-amd64-$LINUX_GIT_LFS_VERSION.tar.gz"
+		curl --fail --location --retry 3 --retry-all-errors --output \
+			"git-lfs-linux-amd64-$LINUX_GIT_LFS_VERSION.tar.gz" \
+			"$LFSWHENCE/git-lfs-linux-amd64-$LINUX_GIT_LFS_VERSION.tar.gz"
 		tar -xzf "git-lfs-linux-amd64-$LINUX_GIT_LFS_VERSION.tar.gz" \
 			-C "$CUSTOM_PATH" --strip-components=1 \
 			"git-lfs-$LINUX_GIT_LFS_VERSION/git-lfs"
-- 
gitgitgadget
