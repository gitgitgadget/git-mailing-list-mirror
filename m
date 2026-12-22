Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971365;
	b=OVuVA0CrOXS0yrk+oB7AIm7C6W2TwIeTneCFwcJSg+Dz6tJZEM61Vcoqwy7C6A0skwKU
	 uaD66juwbfTTfncRq/mEkOGo+IQt+4ao5SbmfHrOsCWKUpCbkODEl0gNC5xfgB9gSofBb
	 uy1U2PpihXDE0LIzmJug/laseceVlwIfvS6QbUDUmhgWFJMLut+ysEr0YLL7gzik1jkZ1
	 4COV/tvPkQmnJMgOtG87OuYs9HAx4RufK/k+9R3qpuJgzqJoVaveFdGdRjEt6V7mFi5bV
	 7wZ5Bu5VQzgG89rvmF/Un1dDjZiB15IthtPxpPaeg9qxmcuttl5DdMPVkgeUbadquEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=cufqoMar7iK6hvAI00uxjaNK1Ev+D0l5PZ/uRkZHP4s=;
	b=EGaSREYVcIFEHph1PhzSz0+ABWc1fsn6Sr2AepdfbRaKmTcTMd9+gruXe4gyzwffF1zU
	 y8SMAnqJRqfkp+0o2upB0E9BGtrxIh9Hja4PDc6J8v86n+8HGpOxf+HZmeT51dXqkK2RJ
	 6Eb18WY4fIir7SK9Zm9ox7RdI+cGvgEWVQZlTfoVpzk//6qNlYot+v9vaN2FArpSTx0QR
	 nZTaGxpHz4wFhPKVGM2aM5PD4ssreRbEzvezOds8zEKhBPMSNAcmw+HWsLs8QQx90rXBL
	 lk/9mUpuKNFNzFMD/KUERE5gafeHXMxZWY9wwt0jL3JYbQtDISSNI6OKu89TRzMql1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkPXLgu2;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E102E606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E102E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkPXLgu2
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86653b3fa1aso479563a34.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 12:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971364; x=1798576164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cufqoMar7iK6hvAI00uxjaNK1Ev+D0l5PZ/uRkZHP4s=;
        b=XkPXLgu2AGb6b3Oog4ZZk7QmQ0BKMz1a5bkeDb58hKwtyzS1x6ua6KEcF+Pz4L1dZA
         sGBDg1pUCm81BFlwvu1bMhMUD6oMzEgvBwbta8FMhw9jf0V0d1HyocA83dFOKm1DGC6E
         yx5xkejf1aT8Bjae0zPTCyXL+Wc4Qlop4QPZt4vy2U+Akqu2ZK1bO+RNUlxCuKxTHAvR
         /jrOrugtkSXkRGqVIKqLlhEnvqRykgxyP2DjTKxZgT+1WbvfTR7fRZjyo85S3ScvQLUe
         6GKg7P9nzeLTj4FKnmmh4SgCLJKHYYMKIZXs/hVlGO79RJF8mdFrNSYzEf73wv+M/kBu
         WQFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971364; x=1798576164;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cufqoMar7iK6hvAI00uxjaNK1Ev+D0l5PZ/uRkZHP4s=;
        b=mAovslZdTqDlrC7rXrdWE8GiBP/O8oYtTnOVrfABOEg+YWI0Vd3oaK3AYvRDUaUpj3
         5yldCdfbP400WkSNpHiS91nXShV+A4yZbIYCjG/Qu1WQYsx9qbosfRQbf+/G3G/en5GQ
         qC0XROLD0LXZ9LPOhShrc3/lwp7zI2J9d87+XMiwLVVjKX+oT2gljGvk8+ivVyke4HEY
         74wz4TGH3glcDaXWE9u7t1fkS3pvfWPcg+hUXUBY9rtwUdtjRso3BNFu82pjpDU3dYhf
         E1Luqy5nNw0facCmfk8TTD+pdmdksQcqLn/Yxf7uq4PBYFyip4cOQpFUD+6BQbrHxSkO
         XTxw==
X-Gm-Message-State: AB4q+uFwLMPOEk1gaK3DOb/7Q67acGFEV9qet3lijye0JsANHZaEOWoc
	ARhxYTKO5yRda1lHfB7y7tq7QIw3gD76wtPxDFvLcpB4P9xqXHIxMjbaFWhH4H8E
X-Gm-Gg: AZFdTZd5FLy8EB5a3MpSnO3NJnrqCZcKzFcbdxI6GKG/xOk613P9N9CobQc8tYj2RvZ
	0EQb4W/7giI4QSBJcOTM4anYmC0iQngBr7dbi6fqWkYEJvD65g2batwSFNBUsnBV0e6QzQGjRvg
	6PIGoQ13djFQLEjF/QHMDR/dvyciu2ylRCmTq+qx86yxymwN27gDBlVRfsMe+Qikvk2INrNmf40
	en6vz+BaFWh0H4cw6HUEIdRYt3VPMPkKcNy4aLlIntEUZ9DBwoP8wktne54oV9Rp3Q6uw4p5x2N
	ewuTnJA/aRuMb9yrCgvcJ9KHJ232kzLFSW7XlwcGDAYOB74WCpJqTmqXQ2aIAzK/psAqZFbSaY6
	8d6pkk1IxcQfNcypdtNQ3x/FUutv94WNp7G/v/u3M2umx8NuiFA9m08QzMvsFINV1PW/Z1ulOGc
	01NtdP7Si+eUG2WHGAl2AGPTnheZdMHUBR/EQm6dTz3rau35X+/YPF3qxOmAp4eo6C/VrDsvi0W
	xN9bNp5vbLYCVU6OJwBx1g7VDGmKVtBUnex9lxVLOprWBot768qk6iI8P06B42XjSVBME2Axt9J
	2hhnA+VgPyp1CSvyqw93mSWiK5uiZETFuzt1WPAQ061tdbK8eNT4clVmiLiNriJFq9LYLCVAonV
	/ie6PfXG+NuHpWuy/
X-Received: by 2002:a05:6820:3513:20b0:729:2561:d6e7 with SMTP id 006d021491bc7-73ac720bfe5mr1860292eaf.64.1797971363799;
        Tue, 22 Dec 2026 12:29:23 -0800 (PST)
Received: from [192.168.50.218] (160-2-80-31.cpe.sparklight.net. [160.2.80.31])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm8418216eaf.6.2026.12.22.12.29.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:29:23 -0800 (PST)
Message-ID: <da918c6e-eb69-4f02-989c-dbd55fd3b09c@gmail.com>
Date: Tue, 22 Dec 2026 13:29:22 -0700
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: git@vger.kernel.org
Cc: ps@pks.im
From: Gamma Draconis <17joshuanewcomb@gmail.com>
Subject: [BUG] Migration to reftable can lose data due to corrupted reference
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Thank you for filling out a Git bug report!
Please answer the following questions to help us understand your issue.

What did you do before the bug happened? (Steps to reproduce your issue)

     I was testing edge cases to understand what my own implementation 
of git should do.
     I wrote an intentionally corrupt reference file, and executed a 
migration to the reftable backend with `git refs migrate 
--ref-storage-format=reftable`.

What did you expect to happen? (Expected behavior)

     I expected there to either be an error of some kind or just that 
reference to be missing from the resulting reftable.

What happened instead? (Actual behavior)

     Data loss. References that were sorted after the erroneous 
reference, and that were otherwise still valid, were also missing, and 
git gave no indication that there was a problem. Exit code 0.

What's different between what you expected and what actually happened?

     Everything above describes the problem.

Anything else you want to add:

     As far as I can tell, with a bit of research, the bug remains in 
the latest versions of git as far as 2.98.0, and dates back to the dawn 
of the feature.
     It is odd that I couldn't find another report, because this bug was 
certainly noticed elsewhere: 
https://github.com/statewalker/webrun-vcs/pull/356#issuecomment-7160027781

     This is my first bug report over a mailing list, I just hope I'm 
doing this right...

Please review the rest of the bug report below.
You can delete any lines you don't wish to share.


[System Info]
git version:
git version 2.56.1
cpu: x86_64
built from commit: 03b41523c576f26ad34085378717a0c1b287470f
sizeof-long: 8
sizeof-size_t: 8
shell-path: /bin/sh
rust: enabled
feature: fsmonitor--daemon
gettext: enabled
libcurl: 8.23.0
OpenSSL: OpenSSL 4.1.1 1 Dec 2026
zlib-ng: 2.3.3
SHA-1: SHA1_DC
SHA-256: SHA256_BLK
default-ref-format: files
default-hash: sha1
uname: Linux 7.3.8-1-cachyos #1 SMP PREEMPT_DYNAMIC Mon, 07 Dec 2026 
10:17:12 +0000 x86_64
compiler info: gnuc: 16.2
libc info: glibc: 2.44
$SHELL (typically, interactive shell): /bin/fish


[Enabled Hooks]
not run from a git repository - no hooks to show

