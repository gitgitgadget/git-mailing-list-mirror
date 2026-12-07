Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649959;
	b=neYKO490Rbd04lJSOYoQeS8Ea/R9e7tvaqZhMcpuW9eDrNI+sRTnGKwIqCjFKobHHZiY
	 Bdi9CwMReOkHLYsVyaX0yTtYKJDNongwwat2uSLuKKPd592i+X40zq0BJTvgLHssBzhZ7
	 FuKmrUS28MoB/ftpuxdx3QFng69RmMab04PC53JxI4L4NJep2n68P4DoMvpYl3GWVH9YP
	 xZ7uAhtSsHr57WuZMR+xZoLnNkCfKpWlEFLQA4xTCJku+DNMjEl5QCIOoDY5jEA5l6Imi
	 +00ADFB8TTzwwXwO88FVCfu3MM3bVGCOUbBKWQ3A6JpSW1U0+SowK36Qw8awmU53jQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649959;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wvucgCDpfIEvymyKMjawYB2O4l7W8Q5pN/rYggRUHdA=;
	b=IroxoKmRPZpatO5OGFjtdzwXFpMDFsJ/qtSg7ckjpRBCXpgxwqed9W/n2Yakdn+ZdyE8
	 AchQ+5DtSRdNwezhRN4aTljaqNlL0Onp/fbF3iNguJI+1sur4X/wFPhsluPO2aT8VD2Pw
	 wpYil5NhWokj5j7hVoRUjdQicdfhArOPhf/WUztm+E1UOXjgomr3LDFKFStowhQGudCd5
	 GllYf0mV0f3+inUa9L5hU27Ejc0mpnmc24W3C9zqAN19z+tu/zagLhXwtc/baM0sKp77N
	 HlrT/UEKxOplp/GxKAkwtV9i2wqmCWw45Ne6nwHKhy+wHf1YK6PVa0Cr8hv1t59hWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BXEqPgmI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hKlf5Uts;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84958606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84958606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=BXEqPgmI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hKlf5Uts
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 83111EC02E8
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:25:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 08:25:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796649957; x=1796736357; bh=wvucgCDpfI
	EvymyKMjawYB2O4l7W8Q5pN/rYggRUHdA=; b=BXEqPgmIeF40EblrYeQ21imodl
	BcNz+lIprAFzxPVO970DsWkt9k6KKF6anALezq2fHkuwXJCLNHu9+aUl9gPvsEz1
	URqv8qNXq5FRtCqwsx6ApHE+nf9/IoH5Y7993Jd/MSpvEUyVtz30tf5RGg3sd41B
	RgeJgNDSw4vXhnG6FB/LR3BG4/y3EBCik8H0HhT7gk6fPQ8CbrSkzJTc8LQ88n2+
	+H/JKKWS/qySDZx4LCDyDOlSjDHINdys1YCRuT7LbPhm8KDzuF7oL4VuyQ0RMDSB
	wKsDG4LuJagRskU+gLcBGrJ//7aNmoK5OUD/4Qygo1h34LwW+lWHXilAOGQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796649957; x=1796736357; bh=wvucgCDpfIEvymyKMjawYB2O4l7W8Q5pN/r
	YggRUHdA=; b=hKlf5Uts/AzPSNgooNzNKwkgafbCg22fnIY5i9IpdrJCaRXaxl6
	lSj9Br7URH9ultusYIsTeKfT9FqEt/hnR3sgwm8PPetmpRoZkO3e3xh78fEMx6A5
	BRbvQSYlzGfF97wqAUKd9WsMk7dcM5xUlxlqRD25Qz8/om8lLRMFQ7MNNtTq4Wc1
	ghTzd0Apb1bKG8VRpCFk3H/fysPR17ceaL9jJwTbcm5aqqqGjGko+uDsQ7gHFaeV
	FL71rg1/cPOU6CCML4giQym+lwxkr5PlQbFdubCcojcSORMIWMgZDO5PwPhCswbk
	+5YGoPMFoEANraq39hpnkapxytYWuPb+3pA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796649957; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:eJ1o/O9tAkTfs5ieGSGYFaRpFx/03AVuJ56MHo/TtDPHJLI
	QSzHdOBgZRgfnWmVGwzGMWCVMZreQzHF0Jikzw8LewS+FT0oBRl0frrMMWWa+Jjp
	LI4zo4kjZh+XOtJojdSL7ZxSrkg8Iv+2Mnck2+KUB0RdsfhBbubd5siV7ucbrk1s
	89aE82EmDcIW6RQDcaD6vgNK4w4+NrvcyKzEWtKy45/6FzqfzhN5uPcVPQXHNDFN
	o9UnV9FeCj+qZkBfoIT09w3vzbb0tFJiGpNKsSyQ5DpRB8fk696mxYdWZp91a/Fj
	j79xMCl/mOUvvJ9hjqfxSGTLEwd6XMx1pRlYprg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TTOIJAgzfahslqAnobid3BUlL5ni2QgrLSKjqVtoGJk=:kGbPNgwMJUE0eL0GRP32+rR8Wnltoy0B6ZNjg1u+cJ8=;
X-ME-Sender: <xms:5bMWa8EooCO48B7kZY4x3pss_w9UbecxlGqwOtN--H86YnmugYCbig>
    <xme:5bMWa8y3jLHPoWNdHLHaJ8ZLn_S7lI2S-EMIGJS0sktbq7p2YdAPiOsE3Wibmqgys
    YxMYIPnZ68r43w30eDurNfFSTwk_tsLQrImLV6a6gCfgHupk6qzhhg>
X-ME-Received: <xmr:5bMWaziSmZK1Ux_tC7eMpOvlTlIa-15csb2XquX5A_K8qmCpHa2jBA>
X-ME-Proxy-Cause: dmFkZTGOk2iDAl1lEDpKDjIRrhrtZ9AEgja6exGPhPRHQZZO7kJZSfBZMYzmuJerfm14sW
    s/Zr6Q5wwYxvMqJ4kbDZf8a1GV87c+djGaJDEIF0yCfwk3rSnPn4AIWMl8a9UDHh9dg04O
    9+UXD0AvrN2ICoiMJNeS52UenHrymcM28Y+C26p9aCXOIG0PNz47YfduiD/4TyydDfQOom
    yJ8eYpT5d4UnV8B8YKk9ofzeSUi3jgcz5c7JgrOyveUaDuXxVFPG7nIfdsCcZrQcvHNH4L
    OvSVg2UIfqwe1Vi+e3KacdkJ2jyyvOzq/+ftD0WAFVmN8v/OTYztsgDbCPTI8b/Cl0ZvsM
    aM56KnH0MNOXKzpiXx9iNs2VLAzJqXb82PcQOukdAqkd685Nds55isnEgmFLCOGRHnj2fA
    B4bQqo62WvC84IBUJwe1macj/1YVSRN5BAuRYvSWdKvqRamC0prPUnCfquGpfrTLUqaxcm
    FghlVB8XNDFfZSt9VKOgmz2wm8qfMQDs4FBh0GyE/IQz0QtBCxFDq2XiX61xq7v04500ws
    wwMDX1hXrGX/zu9W5VKqgbuSaRQx3AJGCknz3XpFiUaJzQwkimAH9gwiYoc41MWGWjMIE+
    w87HMpVH1R2kZwqdxSNYX2KV+N8Rz8wjdQFxYMgdnUens6N+nCJjsqYc6njg
X-ME-Proxy: <xmx:5bMWa3wVLKlt1-EMDH1Ke03R9zgN6C-3PVoqIRgkbizaQkmXLFjUww>
    <xmx:5bMWa2IJxGPu12bg_BPrFDcy6QcCuiupGoS4_pSRUOttYbT7TVkgEg>
    <xmx:5bMWa-SLz0f7xgKTxUSz7c8FY_TMv5ZxHgbjceJm9ispa72dbLoNqw>
    <xmx:5bMWa-pxECcqO3SLzbBnjfZ9Uf_3jimzRz95H31YKyqnxk-uGToCHQ>
    <xmx:5bMWaydPCgXGQsOYfdvHBLVVznGODgF6Gq7WuuLJRbHDE8Sw7vvMS04b>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 08:25:56 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f6ecdbe2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 13:25:55 +0000 (UTC)
Date: Mon, 7 Dec 2026 14:25:50 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 2/2] setup: use SHA-256 when experimental features are
 enabled
Message-ID: <axaz3lbB78zYb8f0@pks.im>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
 <20261207-toon-init-experimental-sha256-v3-2-7be0a386bf91@iotcl.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-toon-init-experimental-sha256-v3-2-7be0a386bf91@iotcl.com>

On Mon, Dec 07, 2026 at 11:35:56AM +0100, Toon Claes wrote:
> diff --git a/setup.c b/setup.c
> index 1e33ffcc00..2e9a498fce 100644
> --- a/setup.c
> +++ b/setup.c
> @@ -2885,14 +2885,18 @@ static void repository_format_configure(struct repository_format *repo_fmt,
>  	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
>  
>  	/*
> -	 * Enable the reftable format when "feature.experimental" is enabled.
> -	 * "init.defaultRefStorageFormat" takes precedence over this setting.
> +	 * Enable the reftable format and the SHA-256 object format when
> +	 * "feature.experimental" is enabled. "init.defaultRefStorageFormat"
> +	 * and "init.defaultObjectFormat" take precedence over this setting.
>  	 * This is only applied after all config has been read, so that the
>  	 * last value of "feature.experimental" wins.
>  	 */

Should this maybe be turned into a bulleted list? Makes it easier to
extend/shrink going forward.

> -	if (cfg.experimental &&
> -	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
> -		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +	if (cfg.experimental) {
> +		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
> +			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +		if (cfg.hash == GIT_HASH_UNKNOWN)
> +			cfg.hash = GIT_HASH_SHA256;
> +	}

It's a bit funny that you have to reflow this whole block even though
you've only added it in the preceding commit.

Patrick
