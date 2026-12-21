Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865637;
	b=4uYCl+HZHhzZwijb7JRcEme0oafY/lxYyf+9GX4miXE5Jgc5vwX5EtChcb1Da5Rz/g/A
	 e0d+36aoQjUnjTf+92HM8vdM1xLchd0Fa4Aku3w7ROlOsjsW2v7RmZNk/I7kn9f/KTFmC
	 +jxgJi8kPcy6oHdsirvF96qoZnjhP/iKG7rK2w0rSMqV7I1fXPkr9U16OnqBYikh2kROv
	 pZURZ3PjV4IGJOi3yabLL7XHS4jEaoSWpu/1w8iHmeH62xFfoY2eCZzYZD/f+kijHsMx6
	 kSr27gg3IiyN3XKLb6ClbfTZwOJtA01Ykz6Q/u6SHwtpMYXhh07TJgmWZh73Ixi5F/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=aT3G76/cmsfk+ecemAx2hbjbrts9wkQDviz44lPTujA=;
	b=YXqPs0LiaN6sVbotot/qayUOFEclCt2yb+ERz61FL6SvC7/2d4RKYfc1c1tBT1/Zs/J8
	 uoyIOFYa4D6DSpY0OgdDIMvDOwNORX+ZDdXO6GC7o2GEIuNosDTuyNSsWaPZwOBZlJK4b
	 1umYiClPgnyNWXA2GNiFEI/wXpMXAwCgTWEMJiPM33xOIhes2Xz17j3uz7ySKKrCjsV2w
	 +OZ2xlVY9eplXs2M96hZfdWzXzZZbSuUjrBtzqRgKsb4oWxNZKDz67sDAkYj7xuXe6jYW
	 Bb/kS63PKppT9MJRxWkWOyqqPSXT4N7HrtldOUr+AytKskAtZmBjvfnHDMlG+fHWM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7gmPcFc;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CBE606A689
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CBE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7gmPcFc
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9543c361cb3so101676585a.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865633; x=1798470433; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aT3G76/cmsfk+ecemAx2hbjbrts9wkQDviz44lPTujA=;
        b=a7gmPcFcD24/qYn7eHyckxaksuFiNHkQwW1H9KF6uJaiD9uPPKOQQoXqC5e30rsAur
         ogvJHUZeXJfUb0K+7dWIh8QDFyRdxzxw0e3EBT7SAZrEBbYH0gbHNCO40dL5jd+xE9wE
         J9uYtETeauKj9OjCn8+mdHH4iSOSMISm/KIp+AL7aFEF+9+jVKqNGcm8/fDFgh2QBfq8
         baXVitfXH2KSt3GepHcfNnqfP4glXTU2j53sB+DRL8xalDrIeUGhJus+jmizKSA3Ntmo
         RdcjvLwOwZwpsOzNVSoir5c5cLDNGuWc+tEci/mdz90Kuj8oiQQcWaW9FAAj82zgCooH
         GboA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865633; x=1798470433;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aT3G76/cmsfk+ecemAx2hbjbrts9wkQDviz44lPTujA=;
        b=jRG8e/UtaB7iL3lt5Px7BXjHnGtcs1nwmJ6ewi+kLDNhjiDdiVCmOaMp8YA5CNmSw1
         q1531ggGVnkfDyl178anZT8RWPkshTearOI4XT38rV6rt3FppqenNuYu3uJp5Eqx44ZV
         RuqaFLes2pjdrnq4tgghL2qaSg5X0+K7bHa/zuXK56VBlpStJzUkJfriiVcB8cegjVsa
         GJKCV+ZfP/8qEo9L1qIgPzGwO3VIll12UjMQ+4pWxamgAsS5NzSWi5P56MgmGnC4PpI5
         bqCjFGSvdxzTng/BFXLAHV+2reOCYrHeDxuHPtXRdaLULq1enujm3Or3c0J6Eb0MCTgm
         Rjfg==
X-Gm-Message-State: AB4q+uGeC1kJhi91pDsia7kLCBHeKdN0DaoNN3Cbry3rT/IQgkx1+Rq9
	CmuLvxaQVY6sonAHlHMez3hKAWCOYdisU5rTgtUEbwF6uPDoazOlZshhWqAKow==
X-Gm-Gg: AZFdTZeSrT+eqG/fN78btf3/HVGKZKF3kOOHjwgYYE5Q72/SPO2ekFF20BVjPy/hWhw
	jaqcBQalXAroa6IZF6rdbb/JXK2kdblt3mnpoUqDzUBtnP4t1JOeIZhnhdB9FIsX0mM8OK6O5H4
	aU216gYkFKYGRQBXSmcwFjMaQrhaF6ditFvilKEXdv5vcwPKqwR5jknL1RNJHZQUPu9Kt/QLm+H
	OrGkVWx5T2PM5rrl6AOjajYE0aOuZSkJD/Xy1LoFrFZuW0qxbpovaMrT4bP/fexOMzOYQbHwwbz
	ThdH3uGIKygxp75vTblYW0K14a367e5/Vm01VvmYuZun7naLBTrSQQaXZl3cyWH8X0AI0cOK6Zz
	98xnrx2GYVr6utuyk1XpWznpOs9kuDELwTTvw7uBLF1AOj73tkTFc2NMBbIEi6uLlM+VyPnNSUu
	bzD3zPs7nifttMACu88X59hZyyqDC7+N/Pn/Nr2RaijKpPpZ30iK19JQL3hw2oOXWtKUBHbmyN/
	CMFwTr9ijyTTRWWRSWp9Nj8pU7UuDTp0mYV/yBC+11/H199nZL6XSNAciJ5S5FNJUKLaOFK9OxK
	goa1uXN/2W9ZiHg+Ob0vimthj4NHs4lR4OLXfB3sVQJZTW8S1jEa48I=
X-Received: by 2002:a05:620a:2403:10b0:94e:160d:f4f with SMTP id af79cd13be357-951ddb9f9dcmr941933185a.31.1797865633495;
        Mon, 21 Dec 2026 07:07:13 -0800 (PST)
Received: from [127.0.0.1] ([68.154.115.184])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9527177d31bsm494506885a.9.2026.12.21.07.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:07:12 -0800 (PST)
Message-Id: <pull.2384.git.1797865631248.gitgitgadget@gmail.com>
From: "Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 15:07:11 +0000
Subject: [PATCH] MyFirstContribution: fix check-docs errors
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
Cc: Aaron Fareed <aaron.fareed@gmail.com>,
    Aaron Fareed <aaron.fareed@gmail.com>

From: Aaron Fareed <aaron.fareed@gmail.com>

Following the "Adding Documentation" section verbatim causes
`make check-docs` to fail in two ways:

1. The boilerplate manpage template uses an `OUTPUT` section header,
   which is rejected by `Documentation/lint-man-section-order.perl`.
   Replace `OUTPUT` with the standard `EXAMPLES` section.

2. `Documentation/lint-manpages.sh` requires every built-in command
   to appear in `command-list.txt`, causing `make check-docs` to fail
   with `no link: git-psuh` until the reader updates `command-list.txt`
   in the following section. Add a note explaining this so readers are
   not confused by the expected failure.

Signed-off-by: Aaron Fareed <aaron.fareed@gmail.com>
---
    MyFirstContribution: fix check-docs errors

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2384%2Faaron-fareed%2Ffix-myfirstcontribution-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2384/aaron-fareed/fix-myfirstcontribution-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2384

 Documentation/MyFirstContribution.adoc | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/MyFirstContribution.adoc b/Documentation/MyFirstContribution.adoc
index 6603c7127b..49503065a5 100644
--- a/Documentation/MyFirstContribution.adoc
+++ b/Documentation/MyFirstContribution.adoc
@@ -516,8 +516,8 @@ OPTIONS[[OPTIONS]]
 ------------------
 ...
 
-OUTPUT
-------
+EXAMPLES
+--------
 ...
 
 GIT
@@ -557,6 +557,10 @@ You can also check that the documentation coverage is good (that is, the project
 sees that your command has been implemented as well as documented) by running
 `make check-docs` from the top-level.
 
+NOTE: `make check-docs` also checks that the command is listed in
+`command-list.txt`, so it will report `no link: git-psuh` until you
+add `git-psuh` to `command-list.txt` in the next section.
+
 Go ahead and commit your new documentation change.
 
 [[add-usage]]

base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
-- 
gitgitgadget
