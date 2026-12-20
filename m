Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784778;
	b=wYRkWS1Pp8T9LT7qMJQ75EPhz24I+EtmquN/NwiVSl8BqYxj+5F3ZfoLvUWv/HP9lH99
	 CijEKELttXkBOqUHn6YSmseYuFgWf7VGsCZfSCMPVKY18ZrytA4OJ9WpUQRUwy3k/iNE8
	 TP9Pa6QP7dWI0APhim7bWJTCQYmtouG5iMJveZPYQRDb6do8MmTZ/P4De2RLWRDSRoeL6
	 48/2cv1BN+z8A4DvQ3dLdvg6MrC0V4tTjCccLo7sTIghGhXGwwy9G0V2V/QcgVrwSWMEC
	 FfhEa3CnbyAP7DrKSi+1vK2knKTrYPzoEimwaHLr8CCqKHo5R4bq6etMAWfm2WY+uWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RAYCRigdeYpnqjYCAOe76//0yFye70u168UBZ/QeP4w=;
	b=WeYEHLKJxEcRoJLydNR5lO2noxU3egdzayhKOMF9JZlUeK+G8Cr7kc3yvA9Wj+tmRAsy
	 IxkKfzxFTxkwUWjGX2DNF0L7Tnpa/AoFxHeeGXtXlLQtK8r9gXVnDNDlRtHdhIAtu6BvE
	 S8w8CPLzxj7oeU/f3aZ2HDJ4txpkkNPe8OS50VrpDwVjxSe7E9XvdOEzZaadzyZ7HVItj
	 ku4TKqJPw8HQysDLOEJ4eUyGIyWYPMrlxkL0TLtp08MZfn2EGwAhzAs3SMDPPtfhz1+ZY
	 m0qtl8dELm2BTsGpf0GckVqdd0pOizTcfk/Pjz7G2ulw47ymhUO8kdDakyxkFDgRstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl74kAci;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46716606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 16:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46716606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl74kAci
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so7444207eec.1
        for <git@vger.kernel.org>; Sun, 20 Dec 2026 08:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784777; x=1798389577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RAYCRigdeYpnqjYCAOe76//0yFye70u168UBZ/QeP4w=;
        b=nl74kAcimnXlX+lnY8T+pET9TB8nkgkJarK7E7bXEZbIC4tAG338Zpa2EvSR3Qa6KW
         0NaSm2o7+cFWq5upsrQRl/eUDpT1OBJwo33VNU2wnNh5dCUIdJ9dlomgpF+RPBRGhRGJ
         d7H38KdNyzoxFgcj0GDpz8l5ulKOHGqa7GrqLkdBQnZZmco7ddcyaQGTFthUESqvShkp
         9/R/wgyIIS4eYWmHZCqs2wRaN4N9VRcDqSNwBxCjuXDug+7ovuKU94B2A5bEtxeGZtPG
         jnMx9VilaySvHrv+kb+1dtv62jho/kl7qrsxHoeXQWvgv4abxULK8kbWmZCqJ7T4X2RS
         W4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784777; x=1798389577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAYCRigdeYpnqjYCAOe76//0yFye70u168UBZ/QeP4w=;
        b=PfHDrvKLlV3R37fZe2UgDlq3KgoqiXC3PSgrdSSr0Tp+Ppcs4fc3lXnoFrJyiviVtJ
         16EsCuF44bPWFGL6s4FMmvnSlLpFSSPH9mtvOYl/oa61U0rgc2CI2YDB/M55XnFrk1+0
         9gSwjkn+4qbI/G5w4IEGChHI4xgNrSrD1iuw8CPJ/W0Qr21w8nI8mIzWG+Sdp/vO4lkj
         66iGEwNwarTNWAjegMW4K+aT6tUvthD+gr3LEVmaMeRvbTAVfUNXFKmdPMgcMgMgJ97+
         fQTi4ovrFxP+C2wOBVZNxJH3EuscFsQGjtS6IoNBBw2sH1aPxEo3fJeE68ZpRlaI9yo4
         yGZA==
X-Gm-Message-State: AB4q+uG06M0/YareUF4TuL2EG0rLBI8ox+56W5D63iLExwS45C/8NeWC
	I+Nwh2o0KMHukJ4Bx2FX0/X18Vhg+T25wfVgKCh5QkXYyyQWhi11V7kEFKChAQ==
X-Gm-Gg: AZFdTZc8fLqRF71GZAXsZf9GMa4wHtHrEj+cN9o8QMf8RNgyhwS9geNSJ0188aVSAkm
	qkdo+KzevnLRrkkizF291fdJx/F9wEUUhlcIdT1ZnwtSWy74GpWfbjIpx69yIvuDYWCcnqdff+3
	2LI+PDfji7ti9Zpc9Nh6OR0zgkRIOFM6PI/XBD8KKgxDbZOx+GsHnj/f8lSY7DYOfm3VZLya2f3
	iC0uLZDE3uN8ibdRKWD6rH83L2F13s9uWHqzpd/elepV8JzdSshVF1CmXGQCOjcLrGqfFfg4SsS
	Bt22aq5R+pzWkTJmKw6kBHyZOGgnX3GWAKnMIq9T1CUxRCU9Zc3PJ5tWCLdsQuOvLpmJqS90T0e
	aZe9zStaqTwhJGpvMKDt5ryviS+RvuRO/4I0iwR/CeJSjkbDd7ZT+cEhRvMmeFw8uAcXErX3jw9
	QxhqQBqMb8GUFRIJ6m6Yg/XkN95ox4Qeiwc9eMduI4Gq3QRtz5wvAh4BuOQMVApYVlY/rFohkDs
	6WrzgcUxoaDAObZv+4fg/GdCrJm3hyFoouiSq4MxlB8+QyykkFV5vNhZ0ZgEFY/iK2rYv8RvYaZ
	Ss5rNROmuYT6LdP5POkwEZN12BQkzDQ+xZiLJ9WrnR30dhgv4MxDxrqqWH+QyLBfLWuAosP1AbK
	IwlwCj1fgZjUPeA9kCv9UETAA
X-Received: by 2002:a05:7300:5415:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38a9cfa8874mr7018754eec.23.1797784777150;
        Sun, 20 Dec 2026 08:39:37 -0800 (PST)
Received: from Lucifer.localdomain ([49.207.193.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm16340721eec.3.2026.12.20.08.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:39:36 -0800 (PST)
From: Vansham Bhatia <vanshambhatia66@gmail.com>
To: git@vger.kernel.org
Cc: Jeff King <peff@peff.net>
Subject: [PATCH 0/2] refuse --no- forms that crash
Date: Sun, 20 Dec 2026 16:39:28 +0000
Message-ID: <20261220163930.666956-1-vanshambhatia66@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"git apply --no-directory", "git apply --no-whitespace" and
"git diff --no-ignore-matching-lines" all crash with:

    BUG: option callback does not expect negation

The code behind these options cannot handle the "--no-" form, but
the option parser still accepts it, because the options are not
marked with PARSE_OPT_NONEG.

This series adds PARSE_OPT_NONEG to all three, so the "--no-" form
is now refused with a normal error and never reaches that code.

If supporting "--no-" for any of these options would be useful, I
am happy to discuss that as well.

Vansham Bhatia (2):
  apply: refuse --no-directory and --no-whitespace
  diff: refuse --no-ignore-matching-lines

 apply.c                  | 8 ++++----
 diff.c                   | 2 +-
 t/t4013-diff-various.sh  | 5 +++++
 t/t4124-apply-ws-rule.sh | 5 +++++
 t/t4128-apply-root.sh    | 5 +++++
 5 files changed, 20 insertions(+), 5 deletions(-)

-- 
2.53.0

