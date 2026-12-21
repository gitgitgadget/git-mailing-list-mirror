Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797870057;
	b=HX0CJjscQayhtPdka+jnj282y8ZPZr9C1+0M6xv4zz2PjLHvM63ImM2FO1bIcd/4pdpM
	 IL4TneHCTQuYBECbuTJsf0d91lbidSIqiYOQFz9WvIkrJeSXcIN65GPAQ0BIb+k8PKj+x
	 wp3rC4D/jz+ubsXlwr3dSif07rFSCATOefJNzmrh8/HUOrxXD72Jhy3IYhnMwgJksfTYL
	 wQMQm36Ac45MKbNhuiJZPJy+w62rATmUjBd6rmOdIgb//q7jiIdWYy70lYYnxnn0gVAD9
	 i0cRErwstO0KMzGFX+hZYHhPhBPToYfxY9FxTSr2cu5ReHQyOfakTK3IMIVyml1F3fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=evh6E7yeSzen/gVnfbWiaoBzy9c2XZRxsUY+Eyx25aE=;
	b=Ixrhsb2mUYxe22en8JKkawEgCmlN8wfK38KNDxs4/D5oOvy8rpuQPSmo9d5EG2KUUSHJ
	 2VvQgRkk1epGy9m+vVkybYqjGz98xUQxVAwF1dkdmtNZ6JvuTebXB5Rto+8Qo/d0qfq7f
	 tQn2A0NhAl4W/oB2gpTNSmJguYTFpdXCq0U9Qdcf/9SImlqlHuG5dErcXY/yVr6NdCdES
	 4MXb1cOxV1/Z8SuK3irlPPgzZbjLZfgzKZLy+8QzitcRgffdahjycC5xWCiNb0mjsj3D9
	 yrTXKzN/w4G/KhGYAA4k1TGfffW3afSuuMp7DBmCxqzBfYKqTglt4FOtQyBKmrGbedQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gW4VuPtR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6369F606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6369F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gW4VuPtR
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b4095ddaso4268089d50.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:20:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797870056; cv=none;
        d=google.com; s=arc-20260327;
        b=O3I92A0gKTkWHNlSLyF9MuWeyWGEccM/f4i8V8pAt8b0V3e5rSEjhWiCSQEulkCdRP
         s2w9fhVmuZzcW2ytn46KtCLxyik0oMuMazpN5BMCUM15qRZ9zUKiUTdoD/sCJvdPWK6+
         9C0QIol8zvyEiIK1KGW28DQbVS3zNsl5BuVWauBo0t1zRyDxazRxhPf1j6ZimlY84fo/
         YDOrsFP/NhfMWH5XbTWwM0mZdgDU9MFESF3b6YZcP4HSeXUxr8NTW4pngqD9wwTS8UnZ
         7Azj6nbuha8kIuOTTiBH6pZMatMrbxEzgvXlPfK0GwFhEZX1SGpTbPoQs/nCkusuPwsY
         PSQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=evh6E7yeSzen/gVnfbWiaoBzy9c2XZRxsUY+Eyx25aE=;
        fh=j4RL08xKTOrt8zeEZMPZNsRXOjiCEB3mbvHjNbX3qoo=;
        b=TEaX870616DdAABKVMSF86gjOcdR5VHu8coNysIr0ic44Khjl8ai0dq75QMNj0AxQt
         73gjk9ZtxnrbTohJMVovYPecoaBRZMwSIPSiFTEFzhbxLweKD+WDh6sYuIhItfMGr0Se
         ptproSeyl2HxU0uYb/2tE65r0fWdH4V8URbobfov4pkj2WlS5Uxs9kKNb2WxwqRwwrWs
         kqVi71GR1OIJVAywFKdiClagPD/26o05cLriTSBtq4MBkgmeTsZ17wDdafR+Nmc4PpDF
         VXy/N/Swc8nV6D5blj80mMW7pMYzynD/Zvw5xTHJNpG/WiWl6/8WrCDTXTPBWVgboBxW
         A3Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870056; x=1798474856; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evh6E7yeSzen/gVnfbWiaoBzy9c2XZRxsUY+Eyx25aE=;
        b=gW4VuPtRUA0bp2SpeNKgI0ANlc00jTJ4IPeH2fE93/aeiVOtkmtEA0wfCWv5wOuTfR
         lrRTnBPfe+UV5iVFFkpN1zsz7PqY79j9jdL+Sz2aAxylv2lWLIGn8KhUPM0tXl5HPhSS
         DvHt/UlfjXKvbHwRzeWEdAe8ZOP/zBvYBX1nLkA0h+iIzpeFUWcCIhW01Y5oB7bSfaiV
         mddsQA8xaAbm1Krtdan67J++PFuiED+EZQ/Aw7i9ppCvxh+1VRep/T/QWZ0b2S+jCf+d
         BGRCNQWQLeiMdmMkhpqDww8mbtoQs3ZZjBlAVOCuHIm4rFqNro3ysNkchv8SBDRmLQ/d
         MZgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870056; x=1798474856;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=evh6E7yeSzen/gVnfbWiaoBzy9c2XZRxsUY+Eyx25aE=;
        b=WzEVXTn6jjKJcrc3/hGEd4dx5fcR5ka08XC+6FCT7yAi3htATD6uSbHLiRnysZcidO
         VK+LhWgM88fW8nrvpROafMd51BfcTRjKWiJmbnHAeQ5uEgJ6rcifcKjQQIvUd392V8S2
         jxKS1p4LPpEltZdDf8G7rZEzmQboLEDMhphlrXk+TPZHAH/Z7d8NYtwB8HPLKttEmfox
         8kM/CuWHBsL3YmOGN6XA6OK7+SnnVCBIA/pOui7TZHzjR62zIK/TSzvnWzc34ZtcVZPa
         Fk+xqWUkPK4hiw6D+ov0g6/oPtViL8wWhYHBMR80/Hmcsf0pLPl9SniGZo4+/chITOzh
         0xGg==
X-Gm-Message-State: AB4q+uHuKWJT653SzZViA07Ag85n4/hqHniy1T8wo+L+umcO7Kxgey8H
	LebCObjV82D31Q9fGFk5kT8Af4VrPoHML7r5YV33JNIpjFsGPtUJMpZZhwtlbI08knyi+bHZjA+
	T9PkUeirDr4o04LgSGZ5xEAXsq4yWe5+C0WR+
X-Gm-Gg: AZFdTZfXP3gXWBmlcNZjVZTZFgBJKf+NuWMd74VjYaH4aONSa/0PJ+wHiWpKRGmhf3v
	KBhbx8tQlhVswkyD9ic/bgspobSo3jLqBhrjcCA+db5Vs6S+Ypa1mjSU/Gj9uR3d1PLgTm2rBbf
	uNug7ZhwAI4KlAc61IrdqL5by2HkgKZINTghtFsjn1M5eygnc9jCwWHuOHAwb1cW+0uAz8xldy6
	OWgCE2E9rn9xMWcPP9qx01TTLRrfclxCMCI4/aEdbieZmb9P+Dq3PfGom0Sv5ptY3ZLbz9caxsK
	cdtz2G2/Hwqqq2QkD3sccVTNcN6WaworhCk2lpaw7JY6t1hvykvPuwOcp1YvzmdwKHQCNRHgK4V
	3hcjuT1InT37RNj2fiZ0bvNAFmbVx5EhNz+0M18+P1r7UkzVt85BTn2r0/NkiCQpr/6rMjtNkU3
	/k/IPVAMfaWOc/jHC4n1ga2p3tlQpBvW2yx0gp8UgF/6WVXNuAY9ciEitgSvjzZCxSO1M=
X-Received: by 2002:a05:690e:807:10b0:67d:c255:9c0e with SMTP id
 956f58d0204a3-681da605cf8mr1822600d50.44.1797870056380; Mon, 21 Dec 2026
 08:20:56 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220163930.666956-1-vanshambhatia66@gmail.com> <20261220182111.GC2782574@coredump.intra.peff.net>
In-Reply-To: <20261220182111.GC2782574@coredump.intra.peff.net>
From: Vansham Bhatia <vanshambhatia66@gmail.com>
Date: Mon, 21 Dec 2026 21:50:44 +0530
X-Gm-Features: Aa3M54qT9DuVP3qWKkaA9e-GdRajfnmK5wMAojucTs7TdWpBoCRa8oYuV0KGk3c
Message-ID: <CAGA+K6MBv-O3sYRuYuNx2hPhiMaC53zSzyJCQOR5m3sSSufDKA@mail.gmail.com>
Subject: Re: [PATCH 0/2] refuse --no- forms that crash
To: Jeff King <peff@peff.net>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 23:51, Jeff King <peff@peff.net> wrote:
> I left some comments on what the negated forms _could_ do in the
> individual patches. But given that nobody is asking for it, I'm also
> happy to just turn the BUG() into a regular error. We can always loosen
> it later if somebody cares enough to decide on the right semantics.

Thanks for the review, Peff! And thanks for the detailed explanations
on the individual patches. I'm glad the manual check was useful :)

I agree that refusing these for now is the right choice, and we can
revisit it later if someone needs it.

Thanks,
Vansham
