Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990503;
	b=sPPwbI5R5k19ovj4sV5eA0BirN9ybTHqMvUmDuV5dQ/0DDSjZxutZ/l6o4hXx3fqYZbT
	 pGmgo/4HKz4EIjAMTN77YJBtzPH9fkRqwbFg8dNacwJn3b5LvAkNEmNkRjM2SotAE2NMB
	 g0puBFB/wouUhxNQn1EnfRYRfgjYLV3T+TfwkD6sG65NOQAyyaq0rSjtS8etMtxAwwY+V
	 ai0RXotzhZdN1gt+3facGETuca0Ot33UDW/SHG4ed+TVobJsj0J6Bu1NRiawn+p2n/Mj6
	 0zTK3jVgqI61nv2QlZXrKYJX2RL7kb/0vr1JGNVSUnmIBYDkHnwB5+eCvmOwEZGlpXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990503;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yWrvs6pOodVigX4lnZ4nEi1tsLjU2Kjhh2THHBjj0TA=;
	b=N3dJLpLWYZXQ0QV8xcVyqmqnweWVDeb1lpyBneVTuZR/G2NClCbYnRjFfHlD/SlH6ztg
	 KFGP15Ba0XbbE54+fKjBCcCV1pLqE1IpfEXyCbE7jKNGNyiw2W1G04de+heTEm6pjLDIt
	 Vd2HgxDoRFj9xunZ8LmVw/lJAxwSHvb5tkjPqXG6qp2WkfXDboxZhqaTrrEddmGBkbUhK
	 z/dsaktDB7R9ITwDEHUVf2rKONoXDEcNtB2SuJdSPRCdvEOFpXEfHfuh1trtUXXxrdhKI
	 eXvr0YAa/TIcS66TkJp6fu2WhhwUOWTao30u8T9QLmsFxF4HUulfXgn/o5iFdvStvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CwYxZVSL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bhkdibEq;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94614606A6A4
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94614606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CwYxZVSL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bhkdibEq
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6009D140026E
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:48:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 20:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797990501; x=1798076901; bh=yWrvs6pOod
	VigX4lnZ4nEi1tsLjU2Kjhh2THHBjj0TA=; b=CwYxZVSLiJWqma4RhPSOGx3Fue
	wkF2MFnHFeZQ6kOf42sHLYqfuIcPBJC3xfotzz4YOqr+bIDCgX/ozCzeprbnsQfr
	iu/xjOceysK7k5cAgaONLH/WDEbvfXkcDQG6XYuPLd8MH3DbebLz6WgW0mOBzC+s
	Uorn0neyDHEpW3nfuJQkQgOAEPFp5++1Jry67lJbe/WjN0D75rMsf8v9UdjuuMHX
	dTH77KufDTfqgci4LVet0ujToxBZJ6SjIbZIUyXqpnvFvjUM7LhdPMJU3LLYnev5
	4W5wHcRXaPfMj5eTIeWcuU0jOs6Wcf5YuJ5zNp1dwph5oUAy66pnXmXC5SDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797990501; x=1798076901; bh=yWrvs6pOodVigX4lnZ4nEi1tsLjU2Kjhh2T
	HHBjj0TA=; b=bhkdibEqkHdy8AxXMlBqem04tyAvebE5qj7yeESkaxdrCXEPDxX
	TANA0ANK+V8oDOQiS2CIhVW/MqK9LbNu8sz7FeZH00Kt/S1VatKoIBMKwQk4ZZx9
	yfQiHCI8D6YZMO6tmPIiEsDwIojLWmXNg9r1XuAeOxxcT2bOmXecweEbO/Yi1BTY
	Ni47GyflyLyOXssCJFKOglwbBaPTCIK7Wlej92jX0W060Z2tnoD+Huf2ogIFqjjY
	sojNAvVVXi1arUE6WERw16L9OeGKcB+UwwW27clhudkRsRK5BS6G1aEKmC8LttZx
	PWPUGnCyyvuztc/LWmjHKaSHg25o3CQbXxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797990501; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:V2rAZPqiPA6iuD1U/Yiqo3bUWo9bEV1cKP1vjzTMEqYjJxc
	ZxKW1L7WYiUx9D57LXh8BQlfxYCLFXzOp1lmfOHcTcyLW2Wg5EEB8qhduNkpecox
	dsiQFYWhtPYwinH4svV/PYOUt4k7I4kkU5fgjFADrkxECQBFPbrvdJlloi0VtnjW
	FBz9WzaH3OSVUu6vIpx302fDRkwIIuZ9dmF+V2vlA5H3+q+pGpwomD8dK3+Moe2O
	zD3nl5qupwNycHaU2IWpVZDrn2W0by6ylpqXJ0CH4NRPhLocMf+nydVeA8GO7jCQ
	37gvMROa4fjA23xVGTn+RqzpV/bMPkQ2MmzIgTQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:9GRHgLQGWstdZxfgL7bfxdyWi1v4lpzDB33xzihXOTU=:zrFQKyEUCsOYAXxCn9ngy8m9GrAMmRvoZcVwwqgTtkI=;
X-ME-Sender: <xms:ZSgraxPocsS6TTrjhilStxyOBDL0jNqUUmyYlzBOM-wjeMu77Pwd4w>
    <xme:ZSgra6-iILD3sYcvK-_eJrP9E49LE7l5KJJ9NqeuWa0MFY3CRxZySx5CAFkM_Bsiu
    ikhzUcl7vu1OIFgiyloVgXfa3odUsxhCBakT3NddKMXOxeY8WI4Xg>
X-ME-Received: <xmr:ZSgra1SMTHkgEbNx8s5ZEwARYHh8hfqd5m4D8vCpQz9v6gR1Zq8nf360AEPLhYpjpzGVSoXPVPKh1GQD77hlqurpy7_qVo_XbQ>
X-ME-Proxy-Cause: dmFkZTEayHS6BAr0yaL5g6edYXGzHvyPEkJUjlWAjxIVzrwkBkAMuk8WSLkO2jY0KRVh8l
    z1C+UjnGAQYPmqDbHRvC/hLGg5ZhGrptGzQkTG/VkaeLRfGjp2iHBneDJ2C6Fpf2TgEx26
    9Xy9pqvbj+tqXTLDqhJUM0uznNhV5ksSLBSE+J9fSRk3o928sn034yCSsUlVHc83VNWxu2
    EIEd8I9qw54SD4AThSWNJYIwClrzKeAgs3eEPJkyYj0A9w0LVk7h7/gZp/lQyCbnZHOjQN
    VtF7zVfMgP6ZiIPs0Pr9Q0qlJwBQ8iHr90gpe9g6dQRihlr0nitnMCaQy/kyngxrwABzKU
    soa9NlH0Cg/96nM5jshCZB6Z/2a0fxg+lb1vl20ryj84FzY/dBpFIhRa446NuCMi1GAmtF
    fiztRvgsGmlWsg0CtG0Xd2cji7WeEkSUbI3OZNfUfSTWyudbFObIHTgMDrdqDkLJjx13tY
    tQqDXPE7P0+0WBc7T49O8dCkwhD/zjulQS6h6WS1I5/duiyH+eX39azcd6/ypGViqiH+Yl
    yP9m88P0Zt9oljgtNrWI9W0aROjUgWm4W4Otd6R0LB6SWOlaCjbVm9oQvpWP7TcC2ehkAv
    EzpuKmo+hfRRBaCFrL5oTMLLNGuVcZsv2aTG1qfClsAuIr0tRcCZZxmVCdnA
X-ME-Proxy: <xmx:ZSgra8lFO3p5GIjo_ObnFt989ncTvGeLavwA3lAbvnvOcsyJRlewrA>
    <xmx:ZSgra1SCfJykmW_MF9W6J02_rJqe-32MOjUQsDMBO8sSCC3Lcgm-Jw>
    <xmx:ZSgra6NDIcoPTCSVpV3hduEXItqBUOCw8_CJeJPtII53gcGGxyHCdQ>
    <xmx:ZSgra-VRHS-hcBnLJPXq9_9_8SJROlyHq9V4AkqHdcsVfWtrAhDATQ>
    <xmx:ZSgra_ASTiPb6050ELMShHXZQfB1WDyAVZhR0Ko8lHQ-3KdzOm1BRshM>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 20:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Matt Hunter <m@lfurio.us>
Cc: git@vger.kernel.org,  Colin Hinton <colinlewishinton@gmail.com>
Subject: Re: [PATCH v3 1/3] fetch: refactor get_follow_remote_head() setup code
In-Reply-To: <20261208022943.3357950-2-m@lfurio.us> (Matt Hunter's message of
	"Mon, 7 Dec 2026 21:29:12 -0500")
References: <20261018235508.848-1-colinlewishinton@gmail.com>
	<20261208022943.3357950-1-m@lfurio.us>
	<20261208022943.3357950-2-m@lfurio.us>
Date: Wed, 23 Dec 2026 10:48:19 +0900
Message-ID: <xmqqh5g4ojh8.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Matt Hunter <m@lfurio.us> writes:

> In the next patch, we will extend followRemoteHEAD lazy evaluation to
> cover values configured by individual remotes.  We already have function
> get_follow_remote_head() which performs the parsing for this setting,
> but will need to setup a specific invocation to it, based on the

"to set up".

> configuration in effect for the current remote, further complicating the
> main logic in the do_fetch() function.
> ...
> diff --git a/builtin/fetch.c b/builtin/fetch.c
> index 1f76ae624262..fa45a460cb1b 100644
> --- a/builtin/fetch.c
> +++ b/builtin/fetch.c
> @@ -187,20 +187,38 @@ static int git_fetch_config(const char *k, const char *v,
>  	return git_default_config(k, v, ctx, cb);
>  }
>  
> -static enum follow_remote_head_settings get_follow_remote_head(const char *setting)
> +static enum follow_remote_head_settings get_follow_remote_head(
> +		const struct transport *transport, const struct fetch_config *config)
>  {
> +	int ret = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;

Shouldn't this be declared as enum follow_remote_head_settings to match
the return type?

> +	const char *setting = NULL;
> +
> +	/*
> +	 * See remote.c's handling of remote.<name>.followRemoteHEAD
> +	 * for the analogous, still-unresolved case.
> +	 */
> +	if (transport->remote->follow_remote_head)
> +		return transport->remote->follow_remote_head;
> +	else if (config->follow_remote_head_seen)
> +		setting = config->follow_remote_head_raw;
> +	else
> +		return ret;
> +
>  	if (!setting)
>  		die(_("missing value for 'fetch.followRemoteHEAD'"));
>  	else if (!strcmp(setting, "never"))
> -		return FOLLOW_REMOTE_NEVER;
> +		ret = FOLLOW_REMOTE_NEVER;
>  	else if (!strcmp(setting, "create"))
> -		return FOLLOW_REMOTE_CREATE;
> +		ret = FOLLOW_REMOTE_CREATE;
>  	else if (!strcmp(setting, "warn"))
> -		return FOLLOW_REMOTE_WARN;
> +		ret = FOLLOW_REMOTE_WARN;
>  	else if (!strcmp(setting, "always"))
> -		return FOLLOW_REMOTE_ALWAYS;
> -	warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"), setting);
> -	return BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
> +		ret = FOLLOW_REMOTE_ALWAYS;
> +	else
> +		warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"),
> +				setting);
> +
> +	return ret;
>  }

get_follow_remote_head() is called only once, inside do_fetch(), where
both 'transport->remote' and 'config' are already dereferenced and
guaranteed non-NULL.  Moving the priority order (per-remote setting,
then fetch.followRemoteHEAD, then the built-in default) into the helper
preserves behavior identically, which is nice.
