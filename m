Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650867;
	b=2fYJW/6tmuhzLHxTzZ7po6/wgfq07jCJGS1KOnS8lOWGL7+oJ4WQv9zK1hg73MVoIudw
	 tH/tCCV7PnX4e2z5jKSoTZvkKs12NWHnptq9TWo0wW9eyClI1PFaZBwW0CwnbXKZlxJ2M
	 xycBZ9mnix/KnHzyk3iIx3Vr5WNqfuIU2eg3p593mi+5Rst6lJ1tkCaNx+TqnwFrhxFdg
	 AhB7V2Dvla8rcaoECaqCJbtXJhmuKVgbMXVKLlytUykbYoREIIAM0+FMOi4ZCBakxw1qq
	 rC2cAveLQ9h6Hlnrx5VrY0Asya0m9xj1aL/3nKULPRYSII/zfy9KeLk7oUohcgYpxvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ulmI0nAWSFW0c1m+jmAMSpOnH0g0deHKXZfHR6tHZqE=;
	b=FmwIX81BZoOA1vhBk9jpsF9DlPlzBSfVhkxVJYiGUMf1iwouUyP8nz9Y7ZH7hCNuM3E/
	 xGZrCdoDiycmWSwHzauvqdNs6nhEIjvchnYViEZuW5qIurrBQ/z1t4jovg1TCpNcQVIpC
	 20c92rrfXA5dzJyRlMB04Z9f4eBe3TRdbzegFMlIhW5bhSHSkQonogxJC92rdE7jiTGnr
	 7SayLxOjE2gC7Lw+Fx27dpD9Of729ncsUxP+x/giQ2UhLYGkmcIlJbVdL8kXoyivwNH4r
	 6doEJTk5Sec1Q65VbrguEXunJaQSbhtniCiZYnqFzCEOiZ3Wlx02loAgpl5VbXg9Png==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zu0VUxI0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0444606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0444606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zu0VUxI0
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02f04a426so25913745ad.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 05:41:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650866; cv=none;
        d=google.com; s=arc-20260327;
        b=PGxdNx/KtP5/2dhjHUfKPlDOkVde0UwBqcqTt19IqIU0a8tpG2QyMQOs59dVJY/QDW
         Vzp0IAhjQGogFDmIfoqe+LNiK0Ivz4Xj+4Kyy41lnPglKNjHw6izn8NEbp2fS/ID93Rt
         +YT1SzxtgMMUTgeJupTYuc+oXFAqeonedjsSISzfR8CfCFaR0CjpFDxl4mewvqMbGXu/
         GBCMegfFySKfE2hX+jtNioPOEJZzCPDasI4XqhuvC2csVqr3C1pWZnGhdOBgtEfAmj+D
         rTv9S72GxnUl1IN/BtLR6PaVCfr90r+rL1ChzZonSVbhPArCAlsG0UP16C7+8gyIRSNt
         lzLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ulmI0nAWSFW0c1m+jmAMSpOnH0g0deHKXZfHR6tHZqE=;
        fh=xJkqUjAysdt5OP+j+MjAdST+/XqpH7zkxHmIPvKOgxM=;
        b=raTFmYM1PewMW7iqF7tb6O8iRpNsD7OjRrLQ2ViWrwIUSJKc1oLlgAARv4xBEYqdod
         euCUVwKQIsnNklUsfaGZC6VS39wO6aPQuVRslJwOvof2aQramQClC1z7EZT4FNveTNj7
         YB+XwyAQ2e8tDYW/IpNAK+wICwMLyI8OT6idN8ntGMlZ9k7VN4M534PW88ep7w4uT4YY
         xSVypk15h09uB2omUGK55PL+gqRcrgrucF1V2HkKgDuUuF5S9OIDj2KyXcxafo3JHkEG
         wNhUka5Gc5tDrP4W3bg1fciDk/b7jp1AltzAxYJCqIjnikHBLN/qwvoNqL2jAhEUcJvW
         GV5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650866; x=1797255666; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ulmI0nAWSFW0c1m+jmAMSpOnH0g0deHKXZfHR6tHZqE=;
        b=Zu0VUxI0ONdtJjrt5B5MgF+z9KQOufV+Ybzr3PyeGME+erELMy6fydm7NeZu+iI2Uu
         1Hh9wuZApv+h74zMJsA+As38bSWkrLjT9vDnIIOWwgp9G82nf0WDFfCNGQWXtLRlvqb1
         00nF0sfmIrtC2AL1wc0IkeRTzeGsUMwKnM9n2Pbf4LqoPaweP/MkzrtzRUAXmn2/K4Ui
         nLWommpu27d0STffq2N+z+UZ50ddUd5EQPhOwi+O3YJHQdml9oSGAntCmlla4PITp2fZ
         t+qZegyIqUzkgK7lQE7VmhKJudu+7DP65IzUBFvQXs4bhcVqyAJOiFkOs7cMqA/7m10G
         HZEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650866; x=1797255666;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ulmI0nAWSFW0c1m+jmAMSpOnH0g0deHKXZfHR6tHZqE=;
        b=qaYZInK+OhmIJvJVvtWQjRbZCyBZGR+T+B6sjaA0W8mebV8FrnhsJZzOl3Ys9CNSUQ
         nFdhjo3I9Ydp138zN88tAf3SsjvEVdhq4vammboXHi85qj494CpEoU9oKg6iuHOrhnUb
         dX0wCyggnPPNITcaF8ogNywJXZ8uRuXDlGPsU9X+1yJgy7OweLeIkirybspWF/k/6mQ/
         hZDU/h1Yh6onMgEuedab/wDBZMDzbcpHgyD/RDV0i9WiwpOnmRVeZ/C9f8cZ9M48UchD
         c2Yo9ZHJx2ZLwVEEGbBvhU2zCTmYBfRUSCwjFzzD+2X4LukPf0N6gXMgak5I0dx+MqzB
         LxoQ==
X-Forwarded-Encrypted: i=1; AL+hErFfek/cyxvzNyhh4gmM/PuY1nS61vAIVn94b/9IOd6SjUuo6OJxhxkkCFGNs8V13375hlI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n4gnPIgZ/rMAQoySNrplitW82TM1+xZ5oFIWuO6L3PtHZOc54
	ImPTFwAzZh4i+FotZb1tRuh85o/jhblvZgBU9efAtWbfE69V7vMQZsjW0QhEDuYknALPoe23p41
	uUhEZMiat5eLHL1FHP+FNt1kRdQ4/xb4=
X-Gm-Gg: AZFdTZdsLkeETDsE16JUQfrHpQpJXY4f6raI3M/3FmRKWdZsvabWI6x/f3CwlH7ZSaQ
	JCbIUaYu8S88PuZpRBYem4KezbmmtpWIQHepN18kqrk21eVGOxiibZpGsTVOdrk39Rp5UqLRg9Z
	W7A1eSKEOu5EGVklNFN4fK1ezzh/W0JdAwjsoZ3YDS5KakZJhwpEMMxBfCm1tIVNqGeGOED85kf
	zhXQ/I5DSma3hKZM9adMAHmwQaB2BS889y7XLTJzXO2SA21/44HM0l1b2u2m2LWvue9W+sW4Gri
	gjPyIw8f4kJPr5TtyJafizQoRYxbrc8OBepSgUU+sSLSQGwXsoLGInnsjkqrPxeDOzzmVVU8wTW
	xc/sGhkLkihyIgpcex54zgVBeWz5jO/dQUBOHB2dpBvJAxMhl0lM/g1HLM9Fko7uxYogshgg=
X-Received: by 2002:a17:902:d4d0:b0:2e9:8ef0:cf6c with SMTP id
 d9443c01a7336-2f1ba16a7b4mr115489875ad.26.1796650866031; Mon, 07 Dec 2026
 05:41:06 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com> <axafjZuL5afOfrhv@pks.im>
In-Reply-To: <axafjZuL5afOfrhv@pks.im>
From: =?UTF-8?B?T251ciBHw7xuZMO8eg==?= <ogunduz@gmail.com>
Date: Mon, 7 Dec 2026 14:40:54 +0100
X-Gm-Features: Aa3M54qmmzgs0_XWz98k1CK0rZk2eSsvE4fVH7dFCTsAFjKB8afyEglTLyBS6qI
Message-ID: <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
To: Patrick Steinhardt <ps@pks.im>
Cc: =?UTF-8?Q?Onur_G=C3=BCnd=C3=BCz_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> By now I can really only give one recommendation: keep your hands away
> from writing commit messages with AI and write them yourselves.

I understand the criticism of the commit message. I simplified it for v3.

I maintain a project that uses Git's blame code repeatedly in the same
process. I encountered this issue and wanted to contribute the fix
upstream.

> If there is a language barrier, maybe try writing the message in
> your native tongue ...

I find the tone of the feedback unnecessarily personal. I would
appreciate constructive feedback focused on the patch instead of
speculating about a language barrier.

> the main purpose is to release memory of the scoreboard, where freeing
> the global state is just a secondary effect.

Got it. I changed the comment to describe the scoreboard cleanup.
