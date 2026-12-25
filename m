Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235337;
	b=OBlQlgNqTtKnlNAUoGXChOJjXSHCUW9STz9Orx5G5JKr/0LV2YYDdYsK1uCQ73pkDOpC
	 IHKlI2V9+6PGr5Y60o/hlkyf3CjU5C6OiI24qK9a1IKdOdac71ys7vzdsG4vEYJ2cTu8l
	 03/2pmxZmqSxE4No6jy/ve728mmHDvggzcn1KIOv88M1BTCuGorZmEZKaogmih8WC56u1
	 c047t3UQRoDa2uPrG79TlSx6TsYh0ZZS0o5dwLZRunG8oimeAWmoXO1sYsDQh+Nc0LM4r
	 FqV5BX0OR7coBWtqepqLXfBcCpgvjGpMRlVljJKPvGeXEx1x2pibmKUIxkDXZpZI4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=h3N8RKXL8ekdN6zMISgC9F5Tzrf1j2MdqNAb4PJkLJA=;
	b=0LdgS6fCGXX4z8RD6KyFCuUFR2wNx/PkIqyACNaAf5pGqfElAhFnJrwIr0ppmjg1MJ86
	 TiCxL1mnE6EgxuHG2uWKYv5hnQ00x5zaGL7B9KqSK/36vlZepxmc0Nwmm3XcgxrOiDnRg
	 B8CjLFd0mdlGlt6ODDJDX9+WhG8zqyQ/N4AJJwRcC1b7klhvRSR5x7LAtrpvrAlPIEHFP
	 krFJeMelcy7rHmyfXAcki8EGUUblQXc4EW7TvEF0K75EYjiyoH788CyFKkJVxxbYQUOOa
	 sHHgox36PpRJjwbrBXw2zVVtlhU9I7ZTZE+wBqf9HF7HdahaZoQRm3M29aXzdpZKuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx+zwErK;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F77606A321
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F77606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx+zwErK
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7607efdb3so33571955ad.3
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 13:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235335; x=1798840135; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h3N8RKXL8ekdN6zMISgC9F5Tzrf1j2MdqNAb4PJkLJA=;
        b=sx+zwErKLv7bI4pv1loX5f5f27QJbFZ2NNbP52PmRzaFmD8YuqGCtMVW92tHpFKNrc
         +6EpKnJHc9wb662WghFd/EkkeOdTIpl/97VeiD7CiprUoj7fV9zeWGQZLrtWHiifFZcE
         aPAPrYdcm06XCjPzkFzAhIQnlA8+SgMABA/3wYhzK7S50O7ocJO8pPQxvpVw05D+/y5u
         Xndp5pVOrpVGWaoY/gus5Jy+8FNTutv/lPMIfNbQcwOGywnm0BZC1ADYF75cb+dE4XdS
         4F4fy34SvpFHhsTvHWLyi0fAOOm/RdjrEJXO85i8ECsjYDd2jSh47QdA6GT9k4ax1Jo7
         9ojw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235335; x=1798840135;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3N8RKXL8ekdN6zMISgC9F5Tzrf1j2MdqNAb4PJkLJA=;
        b=hOqgIjCvikK+pZbxuPpTwKQmN782Wucw+QSFo7jvgd3dklD1cY+9P6m2usXhUl76v9
         YJvW4ljcHr7kfuXL0KuQTbU+RHSeAvH04BiGsPUOdNjWaWbOyDQZQ8KHYTFMZe4ChwqO
         CAMuzIjHbqzs2cehuQrvJQwGYO1vMc/i3qzf2zIeODjKEgbIJy+iw5cIAkjsS+Pp2Ng3
         shPHBx+6Jylf6FAjBXgAr7vz9NWAPkvXHpWDeduoramLMtmVegWvHvRFoBen2CmgeKE9
         zIUBBXc6Stvnv/lO12wRuk2WA27qcIG3NDuUtywVsOHUFXf3oX3xWqID/vFyWhpOEQ18
         WWHg==
X-Gm-Message-State: AB4q+uE4cfkcAs0IIq2KiqYDYuInYsDBfH7uG1XRTzTeSh7xxqxC2vSV
	GRNyEKNnr5RtwOL3vRHPsRalVJeCX2+P2Unrl3vhJOvrJJo+XIuucpY5/l0Ydg==
X-Gm-Gg: AZFdTZdmgnxaDMgZIcD2kzPqZ/03LWRJuJYK0LSv8XZNQL0d3c4ngLs2+8nqGFxjSEO
	cvo2TO5jYud3kJW2b+YVrIxf65nyxihR6NmYQDDQZGbBE65s4iNr3AnRKUW5vUup6T+LyxouVdg
	8H8tqe6ENnJqHk9a17Mr2/GS97/V5MaHXHCJyqBtPafJQOLBqrY4A2OTQ5RSu44aMZPsn5LVDJM
	b/UxYKt1FWAUZM58YazqwCvDS4kWQOcHu/hO+fwm6VitrpGP3NHrRgYYUFVgVn0hXEguFQvTRsk
	zKyTtlyO7aa0yz4sQoqMrM4FDcbhk77TPtB6q0PBZJt5Fk+lYG2XaH1iB0VNhVLXLsT1iked32k
	KdcK9ATdgvEVV58iHYH6LyGmL7QBycXlJtAeIwA+fNjTimmKXg09qupumKrCnnLIuPzxUaGXfLN
	XfOQTJN6P/XgIDOjtkDHJHTWc9m0+LQUFy+GRz7BunoDUOZ5B4YXimAxCN9NuJ0PCPSqx/012eZ
	xNyOoQmAYBb9OYtfujSVQncCQ5hME9CE/RLxhITgF5boTtl3wMvaWFlS/VkV0rifLP/1PtqfWo2
	fgzwenR7HEhCYS9x70N2XD52eW/pbrtqyig/LYQnPJm2J+Eq8mTaZJp7g39dsEPi+KJWAve+yRC
	WVs8kWrkjdEqVOvG8eLXHuK3j4IXnGA==
X-Received: by 2002:a17:90b:1dce:b0:3b9:b940:b3b7 with SMTP id 98e67ed59e1d1-3bbbaea02aemr10403948a91.8.1798235335374;
        Fri, 25 Dec 2026 13:48:55 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-168.us-west-2.compute.amazonaws.com. [3.42.157.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm10345893a91.9.2026.12.25.13.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:48:54 -0800 (PST)
Message-Id: <4a345427136fc5245e78f436a846296d0742f1a9.1798235326.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v7.git.git.1798235326.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 21:48:46 +0000
Subject: [PATCH v7 4/4] status: test submodule URL warnings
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
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Exercise the warning and sync advice across output formats, relative URLs,
pathspecs, ignored submodules, populated remotes, and commit status.
Document when the warning appears and how to clear the mismatch.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 Documentation/git-status.adoc |  14 ++++
 t/t7508-status.sh             | 119 ++++++++++++++++++++++++++++++++++
 2 files changed, 133 insertions(+)

diff --git a/Documentation/git-status.adoc b/Documentation/git-status.adoc
index 9acca52bfb..d5ed571afa 100644
--- a/Documentation/git-status.adoc
+++ b/Documentation/git-status.adoc
@@ -22,6 +22,20 @@ are what you _would_ commit by running `git commit`; the second and
 third are what you _could_ commit by running `git add` before running
 `git commit`.
 
+When a submodule's URL in `.gitmodules` differs from the URL configured in
+`.git/config`, `git status` warns that `git submodule sync` can update the
+configured URL. The URL in `.git/config` is authoritative; `.gitmodules`
+only suggests the URL to use. For a populated submodule, the warning is
+suppressed when the remote that `git submodule sync` would update has
+multiple URLs or differs from both URLs, since syncing would overwrite a
+customized remote. Relative URLs are resolved as `git submodule sync`
+resolves them.
+
+The warning is written to standard error in long, short, and porcelain
+formats, and is limited to submodules matched by the pathspec. It is
+suppressed when `--ignore-submodules` or `--ignore-submodules=all` is
+specified.
+
 OPTIONS
 -------
 
diff --git a/t/t7508-status.sh b/t/t7508-status.sh
index e10c961268..2a352fe518 100755
--- a/t/t7508-status.sh
+++ b/t/t7508-status.sh
@@ -921,6 +921,125 @@ test_expect_success 'setup status submodule summary' '
 	git add sm
 '
 
+test_expect_success 'status reports submodule URL mismatch' '
+	test_when_finished "rm -rf url-test" &&
+	test_create_repo url-test/source &&
+	test_commit -C url-test/source initial &&
+	test_create_repo url-test/super &&
+	git -C url-test/super -c protocol.file.allow=always \
+		submodule add "$PWD/url-test/source" module &&
+	git -C url-test/super commit -m "add submodule" &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		"$PWD/url-test/updated-source" &&
+	git -C url-test/super status --porcelain >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	write_script url-test/editor <<-\EOF &&
+	echo "status test commit" >"$1"
+	EOF
+	echo staged >url-test/super/staged &&
+	git -C url-test/super add staged &&
+	test_set_editor "$PWD/url-test/editor" &&
+	git -C url-test/super commit >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status --short >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --porcelain=v2 >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --ignore-submodules=none >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --ignore-submodules=dirty >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status --ignore-submodules=all >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status --ignore-submodules >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status -- .gitmodules >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super status -- module >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	test_grep "git submodule sync" url-test/err &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super remote add origin ../source-parent &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../relative-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../another-relative-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super/module config remote.origin.url \
+		"$PWD/url-test/fork" &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../fork-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		"$PWD/url-test/upstream-source" &&
+	git -C url-test/super submodule sync &&
+	git -C url-test/super/module config remote.upstream.url \
+		"$PWD/url-test/upstream-source" &&
+	git -C url-test/super/module config remote.origin.url \
+		"$PWD/url-test/fork" &&
+	git -C url-test/super config submodule.module.url \
+		"$PWD/url-test/stale-source" &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/super/module config --add remote.origin.url \
+		"$PWD/url-test/another-fork" &&
+	git -C url-test/super config -f .gitmodules submodule.module.url \
+		../another-fork-source &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/super/module config --unset-all remote.origin.url &&
+	git -C url-test/super config --add submodule.module.url \
+		"$PWD/url-test/another-configured-source" &&
+	git -C url-test/super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err
+'
+
+test_expect_success 'status compares relative submodule URLs only once' '
+	test_when_finished "rm -rf url-test" &&
+	test_create_repo url-test/relative-source &&
+	test_commit -C url-test/relative-source initial &&
+	test_create_repo url-test/relative-super &&
+	git -C url-test/relative-super -c protocol.file.allow=always \
+		submodule add "$PWD/url-test/relative-source" module &&
+	git -C url-test/relative-super commit -m "add submodule" &&
+	git -C url-test/relative-super remote add origin ../a/b &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod1 &&
+	git -C url-test/relative-super submodule sync &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod2 &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err &&
+	git -C url-test/relative-super remote set-url origin a/b &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod1 &&
+	git -C url-test/relative-super submodule sync &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_must_be_empty url-test/err &&
+	git -C url-test/relative-super config -f .gitmodules \
+		submodule.module.url ../mod2 &&
+	git -C url-test/relative-super status >url-test/actual 2>url-test/err &&
+	test_grep "module.*different URL" url-test/err
+'
+
 test_expect_success 'status submodule summary is disabled by default' '
 	cat >expect <<EOF &&
 On branch main
-- 
gitgitgadget
