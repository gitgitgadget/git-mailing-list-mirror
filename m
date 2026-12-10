Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920487;
	b=ZvtodjbNAayMhndunoQABHtCaSxrYHBG9SaqkcOjBnDDETRoKS7xJcqB0MEaITvtn/G3
	 Wj8mMcTCtT6AN13EaOApBDWTyr3D4JvxGnqdRcm8FiMTj6xv8XKaNk+B8kzDkM+CeQlFk
	 N9D5sXC0ym93QHFWtCAAzwM7JWRtncNN3pBVS0XnQjDGbHQwAxtrbi5n+OWtnTC4NDpTE
	 HwUC7O0lxP8As/Hi+RgCfIRm6iyLSPmtdvCgNeGTqk6Y9P1B/iX153R+NhVdlvjvKIbav
	 nDmxImcpGp08tkiOOPoCVYcEANJqyFFBQwLM3vKVnX6zgP+JSiSTpyi+INfzDTqDcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=rkQ/SRrZMNC7L8V9paXqDoQtmpYCOLecxnCl7M1Rhcc=;
	b=H1FantJy6Dud+vWEZcVbv3ojrNfSIH0rY5DgIRu7a5wp0SpnXEM/B41vETYi4tGQI7nh
	 kYx1g1ZCi+qV4SIO98VHof9hdjPn6dkM+i39nkRoZRWX7f9EZN9Gj39tpe5JdX2mciiZI
	 iOKhGFiOevJZF//E5+JnoFfp126l1xI8/6soJQinYDapQJUZpMPsjWWx23eCHe7KkZOC7
	 RW2AYqrrbhbwUB2GpjnVUB8J/FU1vMQnjx9QwCMDx79c3OJ9NjdG6ntglFQvcW9ZXKfta
	 YAstELJ6yp25zVvACZ48x5zzXz9/0gsnzEPWBwaNiOHeFTjnG7kInrTXGPYZPotrWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aN+VNOQF;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3917D606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3917D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aN+VNOQF
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6d290b10a35so1047859eaf.2
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 08:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920486; x=1797525286; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rkQ/SRrZMNC7L8V9paXqDoQtmpYCOLecxnCl7M1Rhcc=;
        b=aN+VNOQFIBuDtrBfRFaqhnR/6I7ioZKebvGkM+Kf8RyiT7S5j6rked0kH4R2P/CHgQ
         fy4/303A3AFaZhE4Iy/CHKleOS/gE5RBKUm+LMqIGtBY+EOWmyckBqPS+7AOSLkpdTp/
         nSg+rX51oJQ+a50oZt496a3/hM9l/egi2nT4TkpnihyXVkhrtmQEED9aiCSHKszom6A8
         FLSf1aaUhMehfPYwwuGAZGb/BtqA5E0TlXo6H1M2Mvt0h/4TAvE/rUNXTNtrWp+TC1vK
         aQMgWmyKy/867FBRZLwvZo1jdm5Ap7KdowRRUIWYq7HhMOHRUY9Tq+9osihcfKwrdL+W
         R/YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920486; x=1797525286;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rkQ/SRrZMNC7L8V9paXqDoQtmpYCOLecxnCl7M1Rhcc=;
        b=iIMb9Z2K3losh8ZqzN2Xy+pJ+JNAuYuCN4oazHJ1K8QUL3cMvQuhBpJnRvDkFNr7Xg
         D4cKpPeLSyj3278TIwPA6/5SU+KqfPuI1OxMPfsOUOLP1I6DWdXZ6pxcrHwPy9hDmkC4
         Vb5ijGOdxL6QHhKEzDHiE/BCq40J6CGMWeixXr+Y4fYUQHmnnOUVNF34n6iPxf1L/jlN
         3nwRAHx7PAytW49oJe62oE1Q7BF0liCIwxhJ84Erfb5ukBj0/pauB2fjxfl968bAuX0S
         ZW8klVPJ0ZkCKkZu3vFJpm3rD1XVjNUqgbgKlnILF2BpfFiJSVbDa5NgHDanKabbp1Bg
         WfuQ==
X-Gm-Message-State: APuU4Z+jdSkR6zay9E/dtQSj9gaBDwYGC9wV8nMWMEsX0rBT9WIrP1ZW
	wsbUC8eUUFxPvqzgAyglkM8Ty509sCGUCrXA1ET3OpS4W9YnMpkM+ASWXtaCPA==
X-Gm-Gg: AZFdTZey2e8TubQiOWIkGw9RgU3VHxvo7xYR6m0DT0Fl3mjPCr6g2DhEKMzx4RumO1b
	Ankd6QGHsemUsobDxYFP9Spsfq2YkMgZpS6ypGM1kUFYKmlmtF/liZMkTck+tFh/FUe6Txr5w9D
	7CiWUQzeOuC2KD8JVSyUYytgO0MTlCIctdffaaHyxamCUq8t2CfGk6XGa+tC03yLaOpA51iaU/z
	YcLsng2xtdb2QQk4mGyUF0+AmxXn182TE+N7jmCMap9D1nkMHOZUXiF3yriG3RLYci/XIqe/MQm
	niXhJTbjNDwZ1b0Vu93NSqv0ee+i6PYDy8zv+Dn/Z/2w2BXk80pKfMQ2FnzdzycrKTIF70zEpdZ
	aOG3wNo+EMe/qOlB4Fn91w2uzbWor8pIi17vKzjMzkiddtzEarTVB6Px/y/gmo4LIbUBn60tSTC
	7fAvAFvnthxtm9Ttj/6Er4PzpOEzTgB50dFi50lu1B8e3ODbX1KMRMZOVzfzx3usTxGfz9GGYqr
	4+S2jYzdfbHEjGTMOyr1v5uRM49yc8RG0G/wkqbmPyeWLO7NqxB/5LZgHVJ1rDdSFWak4NyBgaQ
	pj/LqBg2gvAohT+Hs9XP3dyNau5vMWdH
X-Received: by 2002:a05:6820:c602:10b0:6e4:1587:d2b9 with SMTP id 006d021491bc7-71c299e746emr3474026eaf.35.1796920485931;
        Thu, 10 Dec 2026 08:34:45 -0800 (PST)
Received: from [127.0.0.1] ([64.236.200.81])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d951cf8sm5411195a34.12.2026.12.10.08.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:34:45 -0800 (PST)
Message-Id: <pull.2359.git.1796920484833.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 16:34:44 +0000
Subject: [PATCH] ci: download JGit from Google's copy of Maven Central first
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
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

In Git for Windows' CI, 8 of the last 40 runs had an Ubuntu job fail
because JGit could not be downloaded from repo1.maven.org. `wget` exited
with code 8, which means that the server answered with an HTTP error.
Since `wget` runs with `--quiet`, the logs did not say which error.

An experiment that let `wget` report its errors showed the cause at the
next failure
(https://github.com/git-for-windows/git/actions/runs/48495129428/job/148975555812):

    https://repo1.maven.org/maven2/org/eclipse/jgit/org.eclipse.jgit.pgm/6.8.0.202311291450-r/org.eclipse.jgit.pgm-6.8.0.202311291450-r.sh:
    2026-12-10 07:38:50 ERROR 429: Too Many Requests.

Maven Central therefore limits downloads from the network that GitHub's
CI machines run on. Sonatype documents that these blocks start short but
keep coming back and get longer, up to 30 days, as long as the heavy use
continues (https://central.sonatype.org/faq/429-error/). Every Ubuntu
job downloads the 27 MB file anew, and retrying would only add more
downloads from Maven Central.

Google keeps a copy of Maven Central
(https://storage-download.googleapis.com/maven-central/index.html). The
file there is identical to the one on Maven Central (same SHA-256) and
matches the SHA-1 checksum that Maven Central publishes for it. So
download it from Google's copy first. Since that page says the copy is
not an officially supported Google product, still fall back to Maven
Central when the download from Google's copy fails.

Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
    ci: download JGit from Google's copy of Maven Central first

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2359%2Fdscho%2Fci-jgit-from-google-mirror-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2359/dscho/ci-jgit-from-google-mirror-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2359

 ci/install-dependencies.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/ci/install-dependencies.sh b/ci/install-dependencies.sh
index d35c64102e..c2ba6bc6b2 100755
--- a/ci/install-dependencies.sh
+++ b/ci/install-dependencies.sh
@@ -9,7 +9,9 @@ begin_group "Install dependencies"
 
 P4WHENCE=https://cdist2.perforce.com/perforce/r23.2
 LFSWHENCE=https://github.com/github/git-lfs/releases/download/v$LINUX_GIT_LFS_VERSION
-JGITWHENCE=https://repo1.maven.org/maven2/org/eclipse/jgit/org.eclipse.jgit.pgm/6.8.0.202311291450-r/org.eclipse.jgit.pgm-6.8.0.202311291450-r.sh
+JGITPATH=maven2/org/eclipse/jgit/org.eclipse.jgit.pgm/6.8.0.202311291450-r/org.eclipse.jgit.pgm-6.8.0.202311291450-r.sh
+JGITMIRROR=https://maven-central.storage-download.googleapis.com/$JGITPATH
+JGITWHENCE=https://repo1.maven.org/$JGITPATH
 CARGO_MSRV_VERSION=0.18.4
 CARGO_MSRV_WHENCE=https://github.com/foresterre/cargo-msrv/releases/download/v$CARGO_MSRV_VERSION/cargo-msrv-x86_64-unknown-linux-musl-v$CARGO_MSRV_VERSION.tgz
 
@@ -109,6 +111,8 @@ ubuntu-*|i386/ubuntu-*|debian-*)
 		echo "$(tput setaf 6)Git-LFS Version$(tput sgr0)"
 		git-lfs version
 
+		wget --quiet "$JGITMIRROR" \
+			--output-document="$CUSTOM_PATH/jgit" ||
 		wget --quiet "$JGITWHENCE" --output-document="$CUSTOM_PATH/jgit"
 		chmod a+x "$CUSTOM_PATH/jgit"
 		echo "$(tput setaf 6)JGit Version$(tput sgr0)"

base-commit: 266e43f1f7d2a0bae6eff610dc2ea8c572cb321e
-- 
gitgitgadget
