Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832904;
	b=Aqg3RqbceEwRVcboIiaKaKIdEb/yNh98oDyfBST2kztn2wqwEC2K5KyFjA70+mr2reik
	 Yd56q0pvt8Pi/i+6dVwOtCBF8ndSmNItlhgZ4/36jWAd3GJCH7gIPDqlCw4QEaHP8wFuz
	 qhdQt3LQGkwOAPXgFRSPHYVtDz9+bdXkrpRbgXothXehBJ63BBfTDqY1GMxEQmkGvT6vB
	 8uxUhwsn5U5KWFmDuzwo+uPR2jmjNSlpzKk5KXFj8X0rs9dBXjhJwCdg356CdMWXU6aWY
	 /d0yZv2g7/UCVsnlXdnVE/lSKck4Dh66xZw4xKQByffw9F6/yV3rjrDGhCK8LiM6erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Unsent:Content-Transfer-Encoding;
	bh=OAWh8+27d3mVhkWXGfHyV1Ruia+joDiBFMiVU7g1AoA=;
	b=HIuUqpMJ2qBiXlpgX/diItT4N8SaMVlORaFoXYOgdd39hOSEQM6bWQRCQEVw6CO/TM7R
	 Tt9nca8JoxErXCHNd4gjQsHYLjMXJYh0XK2MkNr697UWi2QDeAjGAKyWxUlRWRIAmGMHR
	 sSKwE3iPlekv+nmFWLZS3sAPYf8a/fRoT0cRkv5QU/JKxh3PjvLoTW0dJKRgvo6idOE1a
	 1LLyKbxuQXO9JWmFrFdaTXP0D2X53EZLZInEIQqfPOWCOUKE7E+y8AOZS0003L4YFs1vD
	 49GSuy4VDVg0MHAdkU947df2ZAfBwg6QKa69ZjNQmABbYA0tOi2XRk3LCzWRnCUjYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QpeI//wV";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C55606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 19:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpeI//wV
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so16507595e9.0
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 11:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832903; x=1799437703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OAWh8+27d3mVhkWXGfHyV1Ruia+joDiBFMiVU7g1AoA=;
        b=QpeI//wV6kcjn8ySl8XvFArVOHsLjAS6Qvt9YyP9lq+T08/ZDAJS0MWg8kBrCREV8E
         GonSbcnyvtn04C39U16x28f/u6Md7ZinrjMo/yJVsQ2iwd9KxzTgXdS2H/JmLBCIrlDF
         2VI4H1zcijahpRrBVEWjL7JrztR2QBOk2UXvSfArWNqa/QYnBixnB2Ct0NuJ8FvzXQBL
         5wHgm//QfiHD2+cLR6xFl3pbj0B8A/zaokvR4Zk5vhRR33ReE7ysm5ZP60luVg9J6RCm
         OR7RSy8p7Im2qL4QD8GyC9Vx6RDKTwbdk9lHPilqYPSnQLQQjsuEIbbz7yZum4pVaNWO
         2ibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832903; x=1799437703;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAWh8+27d3mVhkWXGfHyV1Ruia+joDiBFMiVU7g1AoA=;
        b=tIp9+VJi9GDWoefkE0ZnAMuxRWI4ltV9Z/5dscc3sIrVP3sMi6orW7S09pwtLonFT+
         FpHlqKuhFjM0xp+RucyPPYV8B9Whl4z8w7rG73WQstO+Dw9eUQjzqDNnfTmWqAmpYhyt
         pf1Jf4ZnGGEY1nTow6/+2Ew4R9+rdQR8uSzfuaYAm1mFM9/vBCEGX9lHfpu2ywsmXE2d
         OKeqkc+o7GwNmThu+1gBxdYgDWgaD1Y2oS7FkHtyjw5xfah5PSIDv0+hXO8FRwrUJI3/
         hSU6XIsrpiGNQS7ya6236mxRp963OG+u2mQkPMEcwEqOFjtZT5vGAKNbihbs46bPYZ06
         5KPw==
X-Gm-Message-State: AB4q+uFh5o+3vp8b4GWXkvMJXXu/I+7IGH82yiblN5LvSoF5mUdqR6Ve
	/707nqjqqUeaokk2AQzyK5c+84DRsCzTaav+wzeMzXuZqhugH9frp3/w
X-Gm-Gg: AZFdTZeBD3TGg9/WsouWvHRcUQIZDD4d8OkQU4ZjRKqCjODe9gpPNXmvK4mS75By9Nk
	EX9uzYfvBWruWU0OXAcsjfcggR4WFR+heLVNTesw916srBQZeIdNYjJaSmS7bIllf+PYZjsA+jY
	lMFwtHXdjc1BiGLaHpegN90CEGUoVFYfns+waJY3lUzBpwAkolCMgYiMBsE99RVNC7+181haJ4F
	StuZ2Hgum8F041eXTcCPpxfzJZYHMjhvEdqthGaXRvgefSLk4lBHVyWLwTVq0PkqhuelmmaA3zF
	4p1hnR2HmeBOJ/bpVfUlFmlHCMbSch+7+p569YtLD9uE7wisAWDhVTxZyGRU2hv2w1BUZib1stV
	8/wfVDN3EjKgEYrqGD7qRkpR4W0t33ytWMoieZgKk6TA0W0MzDFJGC5JkZ7F8X+dKKWPNtfilUW
	rP0AMxJmXh1VO4pdmbl3T3zBQNOlqJ5+n464ThJKJaY/tOphxU87Kax4RlCqii5xTsCUVA2ZVlz
	kkxy/nS5estHHpaHH1b1Qep/C5zHSTFrjZyv5Xwvt7H8JgchTAbTZ+048tdjdomxHAIL1gurOeW
	vH6ePw/29av3ui9lznZdGgEH9sP/jBKyWUG/OcSznAX29Cr8flXP0oK41zOxBDUICJc4tYHrP0L
	BiaPelPTl7pyzFXOuOT+vMGu0E7K7/jHzMC3KMp010mg=
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr472859475e9.31.1798832902759;
        Fri, 01 Jan 2027 11:48:22 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm46794843f8f.14.2027.01.01.11.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:48:21 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Tyler Cipriani <tyler@tylercipriani.com>
Cc: git@vger.kernel.org,
	gitster@pobox.com,
	pa3ck.perosa@gmail.com,
	usmanakinyemi202@gmail.com
Subject: Re: [PATCH v2] push: fix --force-with-lease forwarding in push_multiple()
Date: Fri,  1 Jan 2027 19:48:09 +0000
Message-ID: <20270101194809.1565861-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <20261104184950.403069-1-tyler@tylercipriani.com>
References: <20261104002721.304153-1-tyler@tylercipriani.com> <20261104184950.403069-1-tyler@tylercipriani.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Unsent: 1
Content-Transfer-Encoding: 8bit

Tyler Cipriani wrote:
> - Using --force-with-lease=<ref>: (i.e., expect that <ref> is absent on
>   the remote) could overwrite a remote branch if <ref>'s remote-tracking
>   branch is up-to-date with the remote, which is the usual state
>   following fetch.

It's worse than that, because the bare --force-with-lease this got
turned into applies to all refs being pushed, not just <ref>. For
example, with a diverged main and a new branch:

  git push --force-with-lease=new: multi new main

Without the fix, this force-updates main on remotes where its tracking
branch is current, even though no lease was requested for it. With the
fix, it's correctly rejected as a non-fast-forward. I think that's worth
mentioning here, and ideally testing.

>  	for (i = 0; i < cas.nr; i++) {
>  		if (cas.entry[i].use_tracking) {
>  			strvec_pushf(&argv, "--force-with-lease=%s",
>  				     cas.entry[i].refname);
>  		} else if (!is_null_oid(&cas.entry[i].expect)) {
>  			strvec_pushf(&argv, "--force-with-lease=%s:%s",
>  				     cas.entry[i].refname,
>  				     oid_to_hex(&cas.entry[i].expect));
>  		} else {
> -			strvec_push(&argv, "--force-with-lease");
> +			/* <ref>: means expect ref not to exist */
> +			strvec_pushf(&argv, "--force-with-lease=%s:",
> +				     cas.entry[i].refname);
>  		}

(I've filled in some lines between hunks in the patch for more context.)

This code is correct, but I don't think the !is_null_oid() check and the
separate branch are needed, because "<ref>:0000..." is parsed to the
same thing as "<ref>:". So this could be just:

		if (cas.entry[i].use_tracking) {
			strvec_pushf(&argv, "--force-with-lease=%s",
				     cas.entry[i].refname);
		} else {
			strvec_pushf(&argv, "--force-with-lease=%s:%s",
				     cas.entry[i].refname,
				     oid_to_hex(&cas.entry[i].expect));
		}

The tests pass with that as well.

> +test_expect_success 'push to update (allowed even though no-ff) multiple remotes' '

Nit: "push to group (allowed even though no-ff)" would be shorter and
read better. Same for the other test.

Both new tests fail without the push.c change and pass with it. I also
compared pushes to a group and to a single remote with various
combinations of lease options, and the results matched.

Regards,
Andy
