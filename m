Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649872;
	b=umgpKTOKWTbAqHg+uWDQaeBSnqtD/NR2kdRzgXdM6i6W5a+dVCOIH27VVGxo/X9qiC9i
	 h2Vy+kArxGJXpJV0F2ZaMYnzxdsBBOxY6eYCCub/liVM2KGgc1WmosHeiJ14o4FKA5iz0
	 jxoAO/k1BJafIixVdYrNcEDsd16PokEnTFdyPmJo+J6bbRYrCitHHUsnHv1stxbJmbh4X
	 hOYFaD4q408soLYy0amCecm8EEljwEkaRE5EAmDAjNScNXkE1D6BBqvS6qMzeGsBn5iVW
	 hjbajxsYhgAsnDdKrkE5TqTu6je3Fkin3c8KwHQdkjk/l6j/IcDoG7J2A3FG1G2yrVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649872;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=91ZOs8CmH235XTLFLzF6ZY8SMNEScj6n+Tup96JrPg4=;
	b=vWrl2Lwb2DB0z8SdV9hlt2aBI6OYBF/KyvDsiifwf69ec0p1Ayf6hVJHfYMZKhLf5d60
	 58RAFneRGo/7xNvins5Ih7sBEGtHxrNlvEt11uivd4XRDhsTU2TARQRQVtVIcGwmlV/Zu
	 ZPIXw8S5q61o8aQNzb6SGxOMBYdjlguGJk6akyxxrbIpQ/+XbEfriGMQuXgBkhUoR4ZwV
	 4pg6gi55spjLGJ86EBvKUzRgWbnf8cjxVJKKnoMi5yyZsgGRZUVY1jIJtEYiiB9tu4MjG
	 5XbFPRJgA6ju5iIUltJl/hsfC0V3+QiE5YccgIIVJ3lJuPlM8QjdwVa55WWj3h8BNOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=rpKZyl0t;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xdr6KsTy;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B40606A321
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B40606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=rpKZyl0t;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xdr6KsTy
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D904E14000E7
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:24:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 08:24:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796649870; x=1796736270; bh=91ZOs8CmH2
	35XTLFLzF6ZY8SMNEScj6n+Tup96JrPg4=; b=rpKZyl0tAYFz1CS+yNM9sZaTjK
	9dtF7WAYTQ2EtlQlO25hpgubUFppPCGoRMZW6z6kN2yqDyxJSgAHiec6hB7sSECL
	IPH6qnCaeaAQYNPEPeegDOjstN3GzASa4AFXj/m+4kP7x0h7rdvQtYr5/Ag+KnPb
	Nk3M4WjYDN8GkPs1OETaVq3RrXntiFDLOMH3GRqQZTVAa4llNPwL3q8GzjZtd5E3
	zV771WHoc0XFBpZXzblLmrY7nYW6kdXfeNfFZx/wrg1TJiTsLVlbYFDBrmGm2sqo
	8nFFInUeTPy4rVUhpEOh2JHaBelbsxX/iDFJdXZYgJ3fncIpwKBk2ldPSsQQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796649870; x=1796736270; bh=91ZOs8CmH235XTLFLzF6ZY8SMNEScj6n+Tu
	p96JrPg4=; b=xdr6KsTyB4C/sNhC45A3kbafhiRQXuINpBna7Wt88TUj64f9s2z
	A773D4rwO0XKOKTWf09HMS7tTCFP5iUJYa/j7MhXpsWVNXqxGKM1QtnGIOuiGy9D
	4mxjzwZj++l6a2yrAMdFMjGHNSXFvBpFXhB1/l0u/EPL3Jo+ESUIxxR07TSCxdLb
	pe3TaDs1a8z9G5jwJHdXN4v8BGouKxDVZ1CBvFRpqLmBw7Tym9guQSEPOYs67zlv
	xDoe7JLgs+XXlCBGzvvDdXH2/8TpCnQM3+y5Mn3+y4lKVt0wf9Y4+xo9/HDn5H3L
	IjQkxTKCXa9tvRDl0HCyanZw15XLSK6jy6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796649870; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WJ6x3zSvFUEQ5U0qdlxCENzHsu9x5QP5Va5fEXP2RaqQqOL
	MdPR464AD6oXBNtmfF7uywsJihdDz/O7NGr78Z1VcFdfeepgw8nW+1yqlQ4xTG5e
	GW+rdZ8bOQVQjZGf65o15ZkUYANXWSU6rcEI/IFENQAQX+M5DsnBa01atKs6Lg/e
	s2oRqYkx5ZhS6HPIbnk2QPt3aE3vjl15Zw84raYulgS3jyTI8BGZDBDe2R+JHA0w
	ZYlMJU3JGXtLnFr42fX20oiTUzK5FfxBf18Y80up6LZiyy6cZYrClbIpNkepIUiG
	TPUrpZV94JhEn9cbwgYWn+78n/0iGARdpADcg5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FyL69vg/ZlI8qFDalwZcIWKCcAWU+r9bIxpTAsICM/4=:Is5V7cPJhMV7HEDNOmDEUJaOISyUUBfjbtANIUTmTKI=;
X-ME-Sender: <xms:jrMWa3-La6LEUKRUD32HrBnbpL-NQR0oFIyFWXCu9wuEdaO89Lud0g>
    <xme:jrMWa6s_YeW72Z91xRtDgHQ2dfflleLYzxvIOUHw5AqH3UghQcrc6O_HhiZIIQmA-
    SlDDuMFKQN_QBu7BUCJpyKNOG9eTKnXLLle3pVf3J1AZ27yLLhtnQ>
X-ME-Received: <xmr:jrMWa6DLKXOaFOxbi5tR22qZ-w_g2rGO8Psj5yUaHBbtbOVri3KjxQ>
X-ME-Proxy-Cause: dmFkZTEXwvSjv+llyX0JWx4yAzpc0hQ5MV5MXQxjY7t+pFjB0YB2HHaTKI2iS+if35YZ9v
    nK26kEUkHIpmBfLkWhK14dgr72J7rlJzrpmOebeNlaAo3sgIsDDVKhO+eMsU3/ZS0UtM6l
    Xp5CnOxajNz6nY78/YV6kp74qolbh0/QwNpZrs4ZZSVAi4ooZFMgMW37SE1TiV9JQ7QJZ9
    qCrgwYEbz+8B06DaSv1thPBxIjsR6dm8ZNuVyHno62DGzg1KnGyEwQDutfKsK+HYM/Yjy2
    dQbFLYQIxOtbAGrj5H4igAlLBiYES2qiLuvxK0hiEa+p+vZBFRa1qOz1f2hx1iwleQluTj
    Ne57U43RjiVw1kzD5W1njXhacZsYFY/epT96/Cto2UZA5IHR96wMOGqI6Y/OLJm4mFMm3i
    QTbAvGGZMUIHHfx+Zwh1QPO/edtIXahf20nC8bgVMrTHjhr2V7+GPrDbAVQYcZ5UAx/DCs
    W1I1Kdsje8Mh6k6CcwVHK1mCRmOhroHRFJfwyjaB3M07BAW+TRl0tRlp3pnP+5O0WAAyAb
    ue7lrCiShFtOkL1xsrvovo/9UjXDC89yzq4TpRia4vVlVAEnEIvhT1PR82bbdM5/sENJXm
    JOV2dv8tNJdm7s7qBCSuMMrLdz2r5idUVyyms319QO59tZcdRCeG3mEeQTtw
X-ME-Proxy: <xmx:jrMWayWBXeYEliEGLZXM8xeHHIXNB29mxSno4qm4306l9j8fmB64lg>
    <xmx:jrMWa4BwNOlPaO8aj-L0Hm00pa2X07s_Iy37etb1aEwx8QrB-XVS6A>
    <xmx:jrMWa180_Wy8ztFmZM7rWYiYrIf6vuCF_5ZITBqHEAvOt43Jwe4kAg>
    <xmx:jrMWa_G5WxbYDp8JBe5UkAIdBFtSRjOf4_ZfZvybX9iBJ8gp9zlplA>
    <xmx:jrMWa0QSHBpJPrfmNpXQ830RiEA7WySCd1_xwPolQGHrOBvqk43txRdz>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 08:24:29 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 563f30e4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 13:24:27 +0000 (UTC)
Date: Mon, 7 Dec 2026 14:24:21 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3 1/2] setup: follow last value of "feature.experimental"
Message-ID: <axazhbtWHAzsWvKC@pks.im>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
 <20261207-toon-init-experimental-sha256-v3-1-7be0a386bf91@iotcl.com>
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
In-Reply-To: <20261207-toon-init-experimental-sha256-v3-1-7be0a386bf91@iotcl.com>

On Mon, Dec 07, 2026 at 11:35:55AM +0100, Toon Claes wrote:
> diff --git a/setup.c b/setup.c
> index b4862369bc..1e33ffcc00 100644
> --- a/setup.c
> +++ b/setup.c
> @@ -2802,6 +2802,7 @@ struct default_format_config {
>  	char *ref_storage_payload;
>  	enum object_storage_format object_storage_format;
>  	char *object_storage_payload;
> +	bool experimental;
>  };
>  
>  static int read_default_format_config(const char *key, const char *value,
> @@ -2849,14 +2850,8 @@ static int read_default_format_config(const char *key, const char *value,
>  		goto out;
>  	}
>  
> -	/*
> -	 * Enable the reftable format when "features.experimental" is enabled.
> -	 * "init.defaultRefStorageFormat" takes precedence over this setting.
> -	 */
> -	if (!strcmp(key, "feature.experimental") &&
> -	    cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN &&
> -	    git_config_bool(key, value)) {
> -		cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +	if (!strcmp(key, "feature.experimental")) {
> +		cfg->experimental = git_config_bool(key, value);
>  		ret = 0;
>  		goto out;
>  	}
> @@ -2889,6 +2884,16 @@ static void repository_format_configure(struct repository_format *repo_fmt,
>  
>  	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
>  
> +	/*
> +	 * Enable the reftable format when "feature.experimental" is enabled.
> +	 * "init.defaultRefStorageFormat" takes precedence over this setting.
> +	 * This is only applied after all config has been read, so that the
> +	 * last value of "feature.experimental" wins.
> +	 */
> +	if (cfg.experimental &&
> +	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
> +		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +
>  	/*
>  	 * If the user specified a hash algorithm on the command line, then use
>  	 * that.  Otherwise, if the repository exists, use that algorithm; if

Hmm. This raises an interesting question, given the following ordering:

  [init]
  defaultRefStorageFormat = files
  [feature]
  experimental = true

Do we expect "feature.experimental" to override
"init.defaultRefStorageFormat"? If it was the other way round we would
obviously expect that the default ref storage format is "files" now, but
as config keys are usually order-dependent it's not that obvious here.

In the end I think that it would only cause more confusion if we were to
treat this setting as order-dependent. But I think we should at least
document in git-config(1) that individual keys can be used to override
the experimental defaults.

Patrick
