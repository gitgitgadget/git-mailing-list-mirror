Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369096;
	b=oSFexqOb45F9r6FjX0hfRzrCldsHDbIVbET84iQA6k2Hv0V36Rmk9ehJyWAZP7xY+NUn
	 Q31YJ9OE3VUrcdL3t4BDBk8VgzSg3PNFQwL3Ar1cL+SdOl+a8t5AlKedUu9Rv66I1o0RB
	 nJS/b9CzsyGAHiAPZuBMv8EN29m4v5v0UHSNUmT+3MTmqmsPEMwE/CEv6P9jOnE3YxZKA
	 IGMjqqJb2OOQDXwdA2cVS52J2M6YM5wKtPT/YEMFvc+BR0aulyvMv+Na3CBmIfxasrCA0
	 hSYDFHShnMyftZ/ZD77RgafJsob8N97TkLpvBiw8ouN1pSD0NkiYct4agYqopqFAkmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369096;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=mFin+zoQDeqtsoeC8mOICrC6LqdCbl8IM8UwKB0ndIQ=;
	b=LqgEFG1KWFCJOr39JEEdS6LOBy0smk5jEuUT+sppcgAVrALr1JyC6M6WrtY2x5dg3dvW
	 GyljYSlBY/JWwo0xbwKK+wzihV2sccOsyWkUlu34YemiTcCKYQqH4XbsLMEdgLvNAUHWl
	 mrZbXebZv3yZZjLCvoh/OtFFIurZsF7F3aPrnh66uK2JXjBowCgYzZd+J2P0gFsFmeXi+
	 2x65Dad4GeW4B4dOdP0KwSB/G/L3dcBArAPJSICQU/LNPLDi1HJpshIhkEQNDrCwaYbjn
	 iw/KsEG2Fn1imzeZqwuV6AIHZLdh+IU9jyZ8u6CNZDUP2FUOG/zpIo/or5zDX/rludw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=r5g0veAC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z53oCvd9;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EBE606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 21:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=r5g0veAC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z53oCvd9
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2B9201400159
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:11:35 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Tue, 15 Dec 2026 16:11:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797369095; x=1797455495; bh=mFin+zoQDe
	qtsoeC8mOICrC6LqdCbl8IM8UwKB0ndIQ=; b=r5g0veACYsFhqPSgHWLXznJo8n
	HmM9p0iY6GZ5/v/Ugevcuuu1MMsPiWREf4g5z5kJz/sDhGUyfm63XYsvXErtvW15
	hlJuxJ1t7YLZHvENYpfS48s2FPYxLhwUs2FD9HGAy1OOJMSsQw8hDQWMLijaPMIj
	UFR4WGJZ/6G2hvNRMRQdU0+56i8atu/u+LqVoh3W/sYJeqU4xgU7czmZaQ7EYll6
	32EcjUJD+85bdAt+Im1D7Pt9MX1e/Wi4z+FxMXwPdSbav+hZHl8WgqxAUYfLdNyd
	gon5JjknnJ6sahyDi2CStY9AzKNqykR6A+Ms1Q6SE3vqfsNc85tAXp45HXBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797369095; x=1797455495; bh=mFin+zoQDeqtsoeC8mOICrC6LqdCbl8IM8U
	wKB0ndIQ=; b=z53oCvd9X0M1bcp7Vykjuk+oS0xVZq7+ud9caBU6dFdF5LbgibU
	dB2bWrcCkHTfkrwd8Duaie1gCYm0YwT2kFL73Qk7ntCRt8PsAQvUYYud/Nu+nSfA
	ZhehMx1qbQs8iiPHVWsxcXazoRCmiIabjrqeQtMEkGagu0ltQkUJrEKcVm5v/mw5
	okLdlmwm2jTwlf/FYomEzc8LO4SiawPM/aoscv2oRN9DR0mx8yUAGlnuw28mj3Nl
	NzDWxaRAg+75QEP5rEd65SWu/FiKpWHfIiGgkTUa+3FDdpStvcPIhvGVl7t7W5sU
	1dwVEZF7avt5c8/zPw2DXddaNGLy1jqQXkg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797369095; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:StKGOlpodcFMss0zCm1ZBOQO11MMX0Ozjv8VZ5CzUhfF9OI
	0Aeuydtc/iBkjYVR3dDcEWfadMs9uSE78TotI1m6xcVL64nYzRlA/fT+aeRwWFuL
	0cGr3Y461Ie5RRgM0/F8SG6cz5Xv1rtwgXsglrn8AK87DLewfrkpNobahGxmBhXw
	iU19cVeryzO4zmizspr1cTQITPznQHp02c2livlTb2k+HoIpicpsFyVAXqkzJut/
	gI9vJP+9+FKLninMpWTrdMj6yOIPDNwEbw0Divp0iG11EAHmUb+FiJGzBP1WNQnB
	LGyAKiyWW2iZKCj2i/SWhXnempmIk6m0cds6KmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:JURiqrtYPPrdVJ3Fu43W73IwWEf3eScmsyOiR5n1dBg=:UuPMxxO+EvYJ7zjQfUxvX4Ik6bcsdtpy0EiROPi6Mhw=;
X-ME-Sender: <xms:Bq0hazi0xxaeEs5QHpltHyqgAxLuzKkNX5tStOaj9Vf7XpuJg9tgcw>
    <xme:Bq0ha27yvu1_L7xiBNSi3JJJSQTvuaMdcDzJMb6YO1L2WR5bX5bDhkaZIbd1tF_jI
    -GozGqMy83VKk6GEnRZ4PPIuBu0hzx_NRQO1g_W84Aaf_y_QNJ2Dw>
X-ME-Received: <xmr:Bq0ha7aflkxQV_eJLy3XmsXuRIsBInj1LhMRRdBOra6I14LeI85hD5qEg7-lxM4cYnkNFCg3DtSEdEmF5FOsG5oT9eU4Vbrqww>
X-ME-Proxy-Cause: dmFkZTF3gPxesD3jgoRURftnKe1kcE2hedm0f2ww5hZjActLLeagb0qpeoSt//kfh9lBR/
    c00kVSxb/Yl7ZOJ9HqIe43hlnmgLlYEBctaCXgXF6LyVI1LJQfsk6RbuQG9ntmaY9Mn6f6
    KbmHmxfBASuG+sVueB0XrwoISQkPELkqVMgNyl4iPEQl6gRbrw56n5RiOHj1TVzy/pne5V
    yxf6ihBDxtuzxH4Ldw1ieG/OzrxwBQYGgYdv9ULiXXSiSL6B3zOPNBNexrYX+BWjYaTmBG
    8vAh5qGphjvOqN2/HW/Nx14iu/47L/6NzQAKcbO6hUwvqgw/kj9Qq7x7+v94frDA5jefi6
    AGuUxysdXj/RmHZ4dVsObtCW/CQpfqbzF7E1Grk5BPz761uvZ90T6QKOzEbzYQ0tnQx8FS
    l8CKNr5JiR91OzZQGK7CimMajR0Ur3QMsWy7uv+wzGEn8G7xIqDtjIWpZOcJ6zDkAF+8NT
    9OdEYuECLj+fZOW4Yi+huBnnK9g81BNOBARY/VY30QZtS0ma8W1fpRcdgXgbMJNt+lgzcc
    ts4pHO0SODrvKWhmhDCCizDLkrz7W0EdKvnkh8QZBDPTojz+URjKUb42NCtm+XQWnDzkp7
    xAkr8ROkn3+oA9gc943Duru1X/AqvbWchi8210aOJuRsAo50lLxRw38Mbe1w
X-ME-Proxy: <xmx:Bq0ha76uCIW9DitOxWLoM7mZaMLkx760RXJqP7wQxwo_29NBg3XCjQ>
    <xmx:Bq0ha-DX7oEGZN0MMTbkwD6dgjK4QvexaqHnYDtEXl5FFAO-byG2dw>
    <xmx:Bq0haxeEIS8krSG-wA9EuaEnLwLCQqVhpC1LiLfuDXax-nAr1jnEPw>
    <xmx:Bq0ha9IvXzsHWoLbAuOuzgevB6KKOMeV6Yk6XkEcjBvJiAWQxqCqCg>
    <xmx:B60ha6XAA5eo3Y6RzT0Al_jzcrsSWMyRLFN6ip6B4oDGSojjsmqA27UO>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 16:11:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org,  "brian m. carlson" <sandals@crustytoothpaste.net>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 1/2] setup: follow last value of "feature.experimental"
In-Reply-To: <20261215-toon-init-experimental-sha256-v4-1-78836556858f@iotcl.com>
	(Toon Claes's message of "Tue, 15 Dec 2026 17:44:14 +0100")
References: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
	<20261215-toon-init-experimental-sha256-v4-1-78836556858f@iotcl.com>
Date: Wed, 16 Dec 2026 06:11:33 +0900
Message-ID: <xmqq1p7i2qre.fsf@gitster.g>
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

Toon Claes <toon@iotcl.com> writes:

> Fix this by only recording the value of "feature.experimental" in the
> config callback, and apply the experimental defaults in
> repository_format_configure() after all config has been read. As
> before, "init.defaultRefStorageFormat" takes precedence, now
> independent of the order in which both are set.

This may be splitting hairs, but isn't the precedence already
order-independent for valid values of init.defaultRefStorageFormat in
the current code?  If feature.experimental comes first, a later
init.defaultRefStorageFormat overwrites cfg->ref_storage_format.  If
cfg->ref_storage_format is set by an init.defaultRefStorageFormat that
appeared first, feature.experimental would not override it thanks to a
check against REF_STORAGE_FORMAT_UNKNOWN.

Nevertheless, moving the check after config_with_options() to set the
value only when no init.defaultRefStorageFormat set it makes the
precedence much more explicit and in a single place, which is a vast
improvement.

> diff --git a/setup.c b/setup.c
> index b4862369bc..1a5644ba5b 100644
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

Much simpler and nicer.  Now we do not skip on UNKNOWN, so whether
init.defaultRefStorageFormat appeared before we hit this code path or
not, we always check with git_config_bool() and notice a misconfigured
feature.experimental that does not read as a valid Boolean.


> @@ -2889,6 +2884,19 @@ static void repository_format_configure(struct repository_format *repo_fmt,
>  
>  	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
>  
> +	/*
> +	 * Apply the defaults of "feature.experimental" only after all config
> +	 * has been read, so that the last value of "feature.experimental"
> +	 * wins. When enabled, it changes these defaults:
> +	 *
> +	 *   - The reftable format is used for new repositories, unless
> +	 *     "init.defaultRefStorageFormat" is set.
> +	 */
> +	if (cfg.experimental) {
> +		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
> +			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +	}

OK.  cfg.ref_storage_format immediately records the selection made when
init.defaultRefStorageFormat is seen, but is not touched at all at the
time when feature.experimental is seen.  After we read everything, we
let the setting go through the final tweaking.

If cfg.ref_storage_format is still REF_STORAGE_FORMAT_UNKNOWN here, and
if we did not see cfg.experimental set, what should happen?  Shouldn't
we be flipping cfg.ref_storage_format from UNKNOWN to FILES here?  Or
does "ahh, after all these settings dance, still nobody has set the
value yet?  then let's use the hardcoded default" happen sometime after
this point?
