Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214896;
	b=ZVQ6WgaeI2hk37zTP144Hv8tnTxVsQpOnzw1hFfCzDYYDaaM0aiCwROIVHJhoq6P/JXX
	 +D2v3pkKDaTM87ae3ORijUReq+pGOLVQMJFrHnyNCqCGW3eXkrhRmxqORCwAp14sCdo+7
	 +LYXGkqY4IyhXp4mh/nuuvHeC4IxkyG6mwt9P3rWed7KXfIYwF6Py5Q0Cqcx00BTEeaum
	 60F796qboIWr29QoIT26EjefmCgopd4TInZLOBYY6TkxlfrfK5zpW72OW9vd0TQIKkLZU
	 KoHuuVBNyVjxQr7lZql37/yvYvCS2Fowzi5Pf1z8QiPvGplyYTtm3AzpXTyeZmQF29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214896;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Qpa6FjTtm/U4le+28rl1ZgbSCmrGl0d91zXXYnT6Gjw=;
	b=g02mxvgSDUEibinKehYN86jsQn9soi8SXqad4s6hP1ecGtlfRpOtPcc0ofQdkzyayaJa
	 pEz4iUC2ZBaIv7xeYP0WgrdGjJQZcaQDJa7STrIewvpAnvlVpA0aU26xwrnh7mLfEL8SW
	 QFe9zM4jpB8OWKzcdHVHYu03GyPoZ7j9sQz8k9BejX1X5UO9s79qr1Q3kZKcfz0ozQwrQ
	 zu8n1Kg9hy1IYaQd1+ZzyhN3IY37PGK7Jk4yAi1IAq46KuOzAyfr+6Y3+UKUvH3hi+gKh
	 gSNZDIMXXINBn/WwSmxM1v2mlDs7xLLlBeOyf/f6zscXO7pUOSn/kwmsnFCOo82gKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VDZwK2M3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F5XAzJmE;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B336606A699
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B336606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VDZwK2M3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F5XAzJmE
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 52DB01D00297
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 21:21:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Sun, 13 Dec 2026 21:21:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797214895; x=1797301295; bh=Qpa6FjTtm/
	U4le+28rl1ZgbSCmrGl0d91zXXYnT6Gjw=; b=VDZwK2M31Y+dKu+Q5588y7KN/w
	DElOLyN/4UnI5JHXbVz60Ap2OlaxO+bd8WpH6XwtR/KX61sVICimr5IoQy2T+dLJ
	7ppJunyDbMB61U9uCqrgsO3uusmA6rqQgNGz119Vqwfpwh4IHy7TDhNQ8DylQdwZ
	3HAGRFaLf4Qn+2vReJ1gv6+T9BQ9WkHIcqzTQcWohtUPkpDD6jIqR1O4rNRMT89m
	PRNO0i6aC1EAbPK2xZxmMjJ346cygwErdcQhLEiEQLoBYYzOEQv6m0eYZRlxfWco
	plDLtWryq3HfDSeIbkmeewvLuLMlqB0OKnnaeVSFxKlvkaTOpm0qasKyJU3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797214895; x=1797301295; bh=Qpa6FjTtm/U4le+28rl1ZgbSCmrGl0d91zX
	XYnT6Gjw=; b=F5XAzJmEONix4tF6aMLFHh8i6BXEZWUkpubvWJgZFUqgVAKGvRW
	ddIb8xkvyby4lGMkLmI808ZUiUnjKKcOGm/kDFkHU3L8NYcOi6LcsmlPZg3SWcZw
	vhLr677xL+TMdKysG9FKSX3bDl0sLAjfKmUwb4UftcasqEY2I3BVAcETY0MH38m+
	C6CHC8onT3QJDAxNKgQsvMM2XVOf8M35DzygNyZi2kU/afJt0vn3zwQ0bDcG4ewf
	/FPcxf5TqP+wN2vlZZ3CUa0dx4hfwYUsoasKHonWDa5CyqorhGsP/rDyhYQXNnGw
	7cAiauZ3uHp2SYCxxivoJn1/tzxRqa5OtEA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797214895; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:F/9P40XALppPn+wc8gRaFsqbyW7/WbMW2xGxXjm5ELowugN
	0YM8mdLwPBbELfvvYJLuF5j/aXePA6O0YPM8rQDCTsJKPxALpynn/5/0jDtYKoxP
	QElTIuZgl80wNPCD2IE8XseLXWejR/FpZ4IwCDck9reXMhR7rRRgNeere1HVt7Z8
	4yfXSI9sB7dXATw00Z7P90Ocq2HJ3WBLWHWn1cA38VeuZeXTeJCq8O7XppZQrOe3
	DxfKbu4+hkM9b3O5PV3iP4899vhAhoV60pIg2cEGepd7gWfOdkDUG7TSizFJJtwb
	PgZ6PeCmO343Ydto40CB8OHhD3JBKWsPic0/egw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:rSHK6Rp8X25eatM24mRWWGJvLeaoIWwMkGtHey4jFi4=:2Tb4hsn2ZxE/2IraQiljhRBdl83SwpJXxxF/Wa0a4cg=;
X-ME-Sender: <xms:rlIfa1gxW5CR4KRriS501jJZf7pspebrpV5K8alztD5XLlZuiJoi8w>
    <xme:rlIfa9tTuinU0cjvqEQFgXlc61gZHgGejyEYksBy0l_Qp7n5X79S51aDK7tnh-dJe
    YAe2Kd2MNMlTkQ4hkwrXql2tT3h4ILtbmi__uI6DSbh-e9dWh41kmk>
X-ME-Received: <xmr:rlIfa-7QU6wo8yjEc6eucbwUs3IknuLZV-SxaywbO1pgqW6f_acQl1OoRcJLYQ8r5CFWG1ACGn5XI4NTk_rK4Vg1VlLG9GQvHg>
X-ME-Proxy-Cause: dmFkZTGEnaKMNQLwk9yInUBsb4gddbjcgEP5J/LZWKne1pHuMFAHxssjsSrnHKKgcmpytq
    9pqxCD1u8EzUGolQFiRNWyV/Mrj2gF/OZH5ubwz4L8ujO3CtCuqQaEQS7xQT7GHZXC05V7
    TCg0HH1ZQNcgGaGeqqaSMiPvP5AOpo+5RaIUPR9UeUdiv2SKLanEkJpbQ6Qf0CN66K7Xj9
    OcZpS2RmyeOAqQIvP2vUhQYrZi/T+p7jPjMhWWRdLjnRTVgtChvndd1SWOoaTMm3xdxZZm
    vjbF+EWYiuQjAFOzeo7LkWCfDDfDBcYiLKezGfiSiOmfngf0VinhFlPZaTETOnXSOAbos4
    0YRG6OBajn+i8vDndLWw1le69e+ppE1o06j9/cV9vMFOpUQKovxKvgbEf2ZUnwJREch3qw
    QD13LGFnpR4YQfCcztxGlEow50+cLSx1EIxwg2qk8FUmvlD3ybV5H8s9iXLrxfPenpz0zs
    WttjYCmnOFRDiNPTVEg4GIY3UIQ7+4r3/y1N8KOhk4BIRAjMdZfrqeXQljEZJYMnXNospg
    I/N7x6Wb39oJlS1EsDq+pg45XXBxcUymL4BYtDqz7nf3d5AfKc3wnn6rdWrF2JmpxJz/T/
    Dk3Txrq3TXMGfwSe2oSJXUeyL2WOnhpCBEfLYTEzIAF0PqpnNdwL+8FDxh3A
X-ME-Proxy: <xmx:rlIfaxM5u5Dhew4MlZ3K6Ltna-IiSZATW_k8mzCqhtT2UgCd7J6ebQ>
    <xmx:rlIfa0su-FLHkfrczfLECqXLEtDbSyOVLGcL1ZtK-x3JvERN-JVLGA>
    <xmx:rlIfa8Y2l5PqBUew6tVkMhgrT1oNgj6NzdLe86YbU4hlh9B8waB1Yg>
    <xmx:rlIfa-ysKPOcmsxvc-3wSjsFkBEoQ2NCy-K-6iLx0D6ktTD52kTVMQ>
    <xmx:r1Ifa19CNOtWEiA5_ZesYS6uN9X3TyUkBl79HWLI5aX0P0MmP2iQnnSM>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 21:21:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Jacob Keller
 <jacob.keller@gmail.com>,  Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v3 1/4] parse-options: add OPT__JOBS()
In-Reply-To: <20261212115016.213564-2-agab0323@gmail.com> (Abhishek Agarwal's
	message of "Sat, 12 Dec 2026 17:20:13 +0530")
References: <20261202171328.805150-1-agab0323@gmail.com>
	<20261212115016.213564-1-agab0323@gmail.com>
	<20261212115016.213564-2-agab0323@gmail.com>
Date: Mon, 14 Dec 2026 11:21:33 +0900
Message-ID: <xmqqa4m8haaa.fsf@gitster.g>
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

Abhishek Agarwal <agab0323@gmail.com> writes:

> diff --git a/parse-options-cb.c b/parse-options-cb.c
> index 976cc86385..a4a724a865 100644
> --- a/parse-options-cb.c
> +++ b/parse-options-cb.c
> @@ -47,6 +47,20 @@ int parse_opt_expiry_date_cb(const struct option *opt, const char *arg,
>  	return 0;
>  }
>  
> +int parse_opt_jobs_cb(const struct option *opt, const char *arg, int unset)
> +{
> +	int jobs;
> +
> +	if (unset)
> +		jobs = 1;

OK.  "--no-jobs" is more like "--no-multi-threading" ;-) and forcing it
to one probably is the most user friendly thing to do.

> +	else if (strtol_i(arg, 10, &jobs))
> +		return error(_("invalid value for '%s': '%s'"), "--jobs", arg);

We use base 10 explicitly when calling strtol_i() here.

We used to use OPT_INTEGER() for many of them, which called
git_parse_signed(), which in turn used strtoimax() with base 0, so we
used to allow 0x10 (16 jobs), 0b11 (3 jobs), 010 (8 jobs), and of course
1k (1024 jobs), all of which will be rejected in the new code.  Oh, do
we silently interpret --jobs=010 that used to mean 8 jobs now as 10
jobs?

These behavior changes may or may not be a good thing.

> +	else if (jobs < 0)
> +		return error(_("'%s' cannot be negative"), "--jobs");
> +	*(int *)opt->value = jobs;
> +	return 0;
> +}

> --- a/t/helper/test-parse-options.c
> +++ b/t/helper/test-parse-options.c
> @@ -7,6 +7,7 @@
>  static int boolean = 0;
>  static int integer = 0;
>  static unsigned long unsigned_integer = 0;
> +static int jobs;
>  static timestamp_t timestamp;
>  static int abbrev = 7;
>  static int verbose = -1; /* unspecified */
> @@ -143,9 +144,10 @@ int cmd__parse_options(int argc, const char **argv)
>  		OPT_GROUP(""),
>  		OPT_INTEGER('i', "integer", &integer, "get a integer"),
>  		OPT_INTEGER(0, "i16", &i16, "get a 16 bit integer"),
> -		OPT_INTEGER('j', NULL, &integer, "get a integer, too"),
> +		OPT_INTEGER('J', NULL, &integer, "get a integer, too"),

Now OPT__JOBS() squats on 'j', this cannot be avoided X-<.

An obvious alternative would have been to allow the caller to specify if
they want a single-letter option and if so which letter to use.  Then
you could have given 'j' to the traditional use to avoid having to touch
existing tests, and used 'J' for number of jobs in this test helper.

I do not think it is a good idea to allow end-user facing set of commands
variations (i.e., 'foo -j4' and 'bar -J4' are the ways to tell 'foo' and
'bar' commands to use 4 threads), but allowing some selected commands to
say "sorry, 'j' is taken for something else and the users have been very
used to it, so take only --jobs without -j" may be a sensible escape
hatch to add.  So from that point of view. OPT__JOBS(char, int *, const
char *) may have been a better design.  I dunno.

>  		OPT_UNSIGNED('u', "unsigned", &unsigned_integer, "get an unsigned integer"),
>  		OPT_UNSIGNED(0, "u16", &u16, "get a 16 bit unsigned integer"),
> +		OPT__JOBS(&jobs, "get a number of jobs"),
