Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778440;
	b=atVk8UWgR1AQsALlmWwiaRFPrPqgEQVR8tMFy174jEcTSSxwREj5g/PzHM/OkRyFJ/O5
	 D8e/96387SWRNIyjHR0Wb63n0YYsryGvbWLYm9Qg7AAQTDoJ2evmXb+m+/aCHLIfVd0Is
	 W88gfrEZuCgTr8cncA5+y+AiiarkyyYjc6y3a75Sr3CEW4Vss99epeLd0lAcPsPzjYyNH
	 vMMILCjJzCel21Gq8eOIy7e0/qsuS2Ou9sJ/VS479pObrQzkhG5BwK+be+YyXEb1Xx06p
	 HL8Io8zgyX4IVEL0Hf0DMV6f9RvmrFdsuOobn9HZpKVL+OFtZ1bVhgF7ZOp7Z0RiSjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KbxFW+3SCuhYZTK3vLrhw3vHubeRdS8wIDtK/exYPLM=;
	b=K8HraEsjNdGspnPGMNPp/OGhX8y95+o6yZqRcFmRea9WUyVu5EDmeXYhTcvLJRNAFMSi
	 bLg+LaQIIxydA03IbGkkFPQs3Syekij53W3rh6SCI7JvWQt88Iby31wNoQ8smAPdh3a8A
	 M88P48UP8xZuhAWN83cLUAEvfuHgzgvLWSLxWg2ireXazX5Tgeb7OM6FxY3Eq59tKFq36
	 RRdTR3ZwZew6DTWhSBPoE6DTnHI0INwDfApxzO660fzMEOxN4RncyWWTyDl1P1JZupI1L
	 zPP969J6S9SVO4uKuI1LuW+TOsncedND0otcEaZZSIhLmy2VICgdLmYR1AyHMBrEf/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bAkzb542;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF37606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 14:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bAkzb542
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c3c149c535so9121a12.1
        for <git@vger.kernel.org>; Sun, 20 Dec 2026 06:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797778438; cv=none;
        d=google.com; s=arc-20260327;
        b=eyteUIwjUWAtYknkIzLDhLuQ7JS9wv1Nkfl32I/cO7B6qckzhshExUGEJh7gKdeWo/
         uZd/42zQo5rc/RY2onh+CBaq4Z/JJj3mp5He6kwLHJp/fG7t0UsIOOB5O0rwNK/vqo82
         VQTyZibY8LBJ6OTvd/HzpaSc66kg7MaCx43dM0vg802MQqcvH1tKYLpBIX5X6tNyoA6G
         GvgYwsRBOQYI0UMDYGvEoel/aPVcJGFuv81HxXJP38o9XGrjb7mGnhbRLB7CIIkfdha3
         D5cEnlCqyOau08W1jK/d3/+u7uvMHjSKlQZPCe7+z/ZzEff0owL7OB/SBi78JloUEifp
         4Y4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=KbxFW+3SCuhYZTK3vLrhw3vHubeRdS8wIDtK/exYPLM=;
        fh=upuJZwHc0HjP0BoP4G5EMFalzF0GaBx2VZ58nWsj8UM=;
        b=ZKxuxA9eDseAUi6F5eNqS8vnjCKXDEiIrZzTQDYllKgKj3X5jIUWVtegZP5EQ9P1HW
         OQJOe4ZKv+OSrNs/4Sg/eliZXUIikgGB2cE4BzKs2MQzACpOLZ2JETl4fXP5ruYna7px
         keS4Fhrf2InUPBVDGEkyjdjxtyL/NiqiKIrYd/GtenmC7GKojhxSUEKlLY5Mq1MSpl9X
         LwBR9xb2C7N0OjjRPE/ZHYFgZAi41xiztogW+y2+OCICf2BWF1Mqx6/E06tuBJ1L7+KR
         qyh0VZBSfm1aWuMVG1LieEZebjBgi6DCA2isz1diNV0BT621rDDh90n4VW/sG5mtlKAb
         O4Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797778438; x=1798383238; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbxFW+3SCuhYZTK3vLrhw3vHubeRdS8wIDtK/exYPLM=;
        b=bAkzb5425FTRjrvyZFhdTrQ2BcZ1+b3oMcGIIb5klBUYPjtwjQobqPaW08lo/+STqb
         icJpJt17u8mXSbzbAcPl2oXQaIshOnM1i0M8pHwDhLpd/w5t7AYpGCt62jC0R0xzbdPP
         QheoMovkeDsz2JYvjaqhPe93sXDcMFM37svsh4vJQzxdnVhjgPqdHVqXlQEFL1Y0/4ux
         9yysGsPKdxkSBoPzKo2JI1uGgFxe9cdaqtUw+gyk/qYRruZy72MWNhdRwnGOVuW1YVKq
         X5/g/fBTwHanT7ssRiJFjdVrMHXUqmYweat7hetcJEHBhvKqUxvnI+SN420syJXb2E/l
         HhwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778438; x=1798383238;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KbxFW+3SCuhYZTK3vLrhw3vHubeRdS8wIDtK/exYPLM=;
        b=um8knn4CQm069Dpt1BQTOuUmxJ7mv8nuU/FvxyHbBOVRWOhmWdD0KFuThdMFhvAFFX
         w/td/gvUSjK1+nB4mOfI1ttwjq0TueR56GzbwK4pQjeRkhzDUsli5Zw4IwJpnrPMP3Ry
         z6j99cCbh3oaZvk6MEkPAHEotJSn4BZtPFUy07oz6ATQ7USIOGtFwiwUSI/V4M8M6hQ0
         Z/ZP9+DAqEg7+CD3M3FMvNM8mieRByYBoQU0EpgayQ0XLHdgwWHD1xwsUM3BihKLB1Mt
         AumsUKxi98Ujan/mjWZv3jI685fBTT0z6a2rLcD59KR0rOLhAwHzdHyHJOZmF3qLCaHD
         oFkg==
X-Forwarded-Encrypted: i=1; AL+hErHm15mWVNiofUn1NKH3c3AkwOjEKVdKpwYqRIP6muah4Kd/rmDzPCheR7Z6XhViFB262gk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhDbSv1GRkRgD4eDhcTK2OAjB+EpQTR+p3VF2K+4OyXi/eMmZQ
	BJl19vsv2zuQt7HwbikSPOcZEmiADhVLJkZyM3GQ61L0eYCVpJy+BPI/mSrJ35YFkmRrXUQuEM2
	VA6FZtelymElclImbnQ0+EMCLgh83KNJ0kd40EqPa
X-Gm-Gg: AZFdTZciAxsdHzgbmCCDOdU4U0kzTtjTtA2NDORapGy9ncluwg6FIQxRQccWtG9mrZ/
	zNzg8K+VkQHSqMjLgJxLU1+5VBX3Jvzg+AtpFKxTXldCmNFTmcpFT6ThOyhj1QTVgSNUZ1N3ql9
	GlOXEaB36Y0z2k++skhqrEo+pXVcak07hF+M8X22eLPZT1kPv71InZZsimPsd5fNvl3z7syh+ZE
	OeXWmehYxXNHNg8+nJf+RHLFtVs5hfB1M5cIbBcNO9PUwa5UXbh/B56/gGXcSXRHCPg5BYU0waX
	bRLVxeViGa7PfWxe+6GVP8/zr1v924WA0iVvWdXDz6BvqjC/2LKqLs7CuKaPzCARlo+BwwwEQJf
	WYqN1q6rcRCDKxhPMpa4ZdywN/YNmwpYXW60F8f52Gq6QB/5NQm6PhWEAAV/1adPmHnZXxokME/
	odwiEFUqm8k14fu+WDacCoDPFCuqZ/Trc=
X-Received: by 2002:a05:6402:424d:10b0:6bc:c263:6c30 with SMTP id
 4fb4d7f45d1cf-6ce2d55311fmr32577a12.30.1797778437785; Sun, 20 Dec 2026
 06:53:57 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 06:53:57 -0800
In-Reply-To: <CAP8UFD1u7BfcFPrj7s9kkYBy4N+iggRPprmL5_q5oy7HHYOK6w@mail.gmail.com>
References: <CAGWgyh8cywUwqhDfCXhrD-R63vKxVgpJm-PmXQXT59wqSVHR8w@mail.gmail.com>
 <CAP8UFD1u7BfcFPrj7s9kkYBy4N+iggRPprmL5_q5oy7HHYOK6w@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ravi Mistry <rmistry@google.com>
Date: Sun, 20 Dec 2026 06:53:57 -0800
X-Gm-Features: Aa3M54q-56ogOp2QwEWn8L38a3gjZfU6yCu8J1oy_T3hGFq12wLxhf2Dymc7L00
Message-ID: <CAF+mdiepMFsoOG1qkAzWRtazDHwX2JbABmo8Sds-2iAnqB+JeA@mail.gmail.com>
Subject: Re: [RFC] repack: design choices for skipping index-referenced blobs
 in --drop-filtered
To: Christian Couder <christian.couder@gmail.com>
Cc: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>, git@vger.kernel.org, 
	Siddharth Asthana <siddharthasthana31@gmail.com>, Samuel Bronson <naesten@gmail.com>, 
	kongfankaikai <kongfankaikai@foxmail.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

Thanks for connecting the threads, Christian!

Reviews or feedback on the v2 series (especially patch 5/7) would be
very much appreciated.

Thanks!
