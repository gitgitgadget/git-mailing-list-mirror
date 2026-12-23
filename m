Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991106;
	b=qV0GuNev2fy3EepkmkYHvykFcH0eBAQ2WwhjnDaHFKhO6wl5hK2RWlK3jfNqwDTSHvx5
	 Joygmy7WVncvleLNLpaXQWTvux8Zv3/nFcZ1BwanSva77CrIbDL/pkgEzQfWDqi3G0WSf
	 ZkR03ErCWbYr5NoyYVQ0nixv0tU0mcHdmb5b1kaUjnzwusK14I100Q21YdImqeYO+00+K
	 YQ2XaABzKfr9MhOwKgEY9ReBROfqcptGZ0AmqcKkrIjRuVnE0ABqImQ2Gv3hYK/+evZzw
	 SFuwOPTQzJgxftL2AZr0BkNNj0t/hefiGc7oqgTbfdtvPruBcfO9mOJOGH+gUOGdMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991106;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=uxYQN8FxNjAoSo4SnCTQvNRGILuWtYczH/UpNQtrnI0=;
	b=K9QOCLvvysLnNKjrZezWFC8BwC8gF7oau1Murleq7hunFQKvysXUqbzBwvNeNXNaLnBr
	 4GLeBRDFRP1tLzC7fy2K046lAeDqc0DP1D1B+eysgWUlFpzatX/XBb6/RXgEDzxzstIr7
	 qK+qxpoG0y8SH5WD0AlN6m+ZCrgu6FuTevdUaPWDESghKFtJcp/EWcPeFc4IbdycZDuht
	 bOyJ1rhjbfjWvFWkDSJaQMOe/xD2qnAKHfq/3TvEkIWEKv0nGtDDKP+jzi2ydU48/0DxN
	 MtaxIAAoLxdWIRREqwEemvMdpoNJO3PH+50YRmZ+v+PbrbdNG+qIVSQle09R+nD4/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sTWrLiaj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uuxDTT0K;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363D5606A33B
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363D5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sTWrLiaj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uuxDTT0K
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 50F29EC03FC
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:58:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 20:58:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797991101; x=1798077501; bh=uxYQN8FxNj
	AoSo4SnCTQvNRGILuWtYczH/UpNQtrnI0=; b=sTWrLiaj2jFT4tV7S56YkINufk
	bXeWE4L56eOHGxt1rQMQS2lCXbS0o7yIMlQTp2nxWp7V1wyfDFPfUWH+6e7tOTYQ
	pdd+wZH68tvhhSs51070V9mNEeC4LNRtNwPXrV0lCq77HxRxY1CAGUJ0z+sbyHm8
	IdWXYtty5QF06fv8PS/FPjZ2q8vKKdGsCvTNXHe8amU71PI6mMTlaYJwBa1N01SH
	nGQj4K5GnRjLHQjQ97KEXJjCEOlNZ90rSDPAaRSjGoP7P8tbjgr5hsZzpW0VNOQd
	FWDZnDrylAVw7kva29olrfU+LyYgW7nt9hiunhvfWn1CcDytyI1MT7RihSRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797991101; x=1798077501; bh=uxYQN8FxNjAoSo4SnCTQvNRGILuWtYczH/U
	pNQtrnI0=; b=uuxDTT0Kma562hPrFpvQT+GlJwL1ivWnoLarlMty0IlOOE/vm+3
	v5f1XqNQOswr0bXPXPOZParpg9fNEolPPN5k46YtXvy4z9nDj1RZeAP+A8Skosmj
	jOmUisDPu5HoqmXN+ga4i32YZzCevWlNVOdDMIkGOVP3JFirU30aSgDtwATPKePO
	sskRJiSmEY0PI+pCVhEBBvO14eNW8BiMhVx0oAg0t0om9evHgF3wI+i3apSRHOuD
	IAF6v1K4/ro1oXJRbnGSzUOBnqM0J2cW74Z/4KMBecGvF1L57dDOLJLm8DjbVDZN
	pEaOxD0JIAEbRqXJhtWI37JM4oiJmmEBSCA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797991101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jl0Ghqh8d+/1Cr9TrVIfcRz5EH9KNe0XErPTjVx0DKyNsAj
	BQARXKAV036U2wXQOu9Gyl6oDH/JGWOXaHy/m8Kuq3cVBvUsQ8Ew8uNWxGC0EplH
	rGqizH4GPHEsXWnKzkubtUaKR5/MHFOXX2TqBpOksFYeTRq4VNl+L3WVcKsGkDLc
	CYnxpyivRwqAdOP1U4axMOzqhXC/0wlhxsiFXceYUt0HjUIpnv4TfObusUxfVlXJ
	lMBzCQAZ6cxAkllt+on0vrevwecqHewEKDPXDlvZGTtGWQlyjR3L10pAUrUtEddX
	hKi4C9B1yceg89i1bLXvbgFVFzh5bG+vRZwnCfA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:e6Bjr2o1LveuhPjWISphEoR4JB6Bivrg6rT4y+zu5YQ=:8edPRfNm6HSQxH6XutSoNKBtNDTZv8zClKpx/+mNnik=;
X-ME-Sender: <xms:vSora8dkbb9OTUHatzsiFySSs48FNcelZifcvCQ-5FLsKhmh8REowg>
    <xme:vSora1NzwaZEuXunniCMTndGGjMw_WgOCaBkTU36gXH9X-ZnfFKlh31oJBvYi6jdt
    1qQVfHC6IHU475efCkjoMhbtjN3d3U4AQuf-TNywa1MCApBQDC6Zg>
X-ME-Received: <xmr:vSorayi6aIb6Yg_OzUl5p5jxUubNR4lfA1jKXMD1AkiaNslTSVqPlX7uPbg76wxR9vEXctNBNVOhRY8OWHf6xSdzHgA8axHagA>
X-ME-Proxy-Cause: dmFkZTFoW+IadIYOsYeQMM5zpcq+jVJ7ObyBeTVZsxnXcqtYTtf3n302Mo9zhVibNG5vdl
    T+vX5YqiFGu93/HWOQvsk+rtfJp3K/zY4Ps7X7hLH64Boo9FeQkrusjnfe49b39fTxgSdY
    lj4tkt6YsLR6MSoHggtXXeA2C0+PZ73zNkRkYDRwNr1A0aRozGqNf2zWsTSkl8aqyGwRvl
    4IDwJlSeK/mM228GHG9fC1cByHCAAqf2uArAYRfMJiUkzfHh7zZKbv911rbH0FRnMVRCvR
    dEADYWqaGx5vajEPER01B1uhlr8AY1ZsBwUMyZmNNCwuAISHgZnaxRK8bAkR8OtW4XMLqK
    4IRnU4Ry5Ix4vROWMMzM5OBjZPHk0lg8w/GCnsVXjOFbGFfDSUEMvOX0DXcuqz/IyjUy9M
    hJlXNHDY0cCPOtXzpAMP/UDG0fwdlEaHOof1J7U7ff2qjz3d89sx/1KPjAK60+GWRPJmBS
    12rWieN7oNv5yCGMQOpk2lKUNIe6ar5NF79VaxkD4GMVUwtxxMSsR6SrNCM7oUtGX/uV14
    OviwsBx881sdRk4KxwZqS22iiC1KVSvFX8gHsx4uYb62Vw2zsRMOIt3/hhqLzJq3Yfrtoz
    xX77/feTtorCTZeWbDG2ZTjzbDiaabkgzc35V99DErF0P7hsC/SL1Gj1zmWA
X-ME-Proxy: <xmx:vSoraw1B13d79tG9mUg-WfgcnS7NwgmvQUV4UVoCMB7fA8jsIh1rVA>
    <xmx:vSora0iWVVZwk_HBuuD8V0R9liGrzL8kmP3GWB5l_Adc6ZveRxbBxg>
    <xmx:vSora4f6a_D3dATqEfNF8WDNGPpyp98i70SfevCaZPUeJQAJhhET1Q>
    <xmx:vSora_kIbu-AchxDUmhUDotGdZ5JZAXQoi38mSu7F2HKpp-BWAnEdQ>
    <xmx:vSorayR7tyyxW_vz0HQ846vEuIFBnaw64--yPkL91NxJj8AH1GhXqtX4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 20:58:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Matt Hunter <m@lfurio.us>
Cc: git@vger.kernel.org,  Colin Hinton <colinlewishinton@gmail.com>
Subject: Re: [PATCH v3 2/3] remote: defer remote.<name>.followRemoteHEAD
 validation
In-Reply-To: <20261208022943.3357950-3-m@lfurio.us> (Matt Hunter's message of
	"Mon, 7 Dec 2026 21:29:13 -0500")
References: <20261018235508.848-1-colinlewishinton@gmail.com>
	<20261208022943.3357950-1-m@lfurio.us>
	<20261208022943.3357950-3-m@lfurio.us>
Date: Wed, 23 Dec 2026 10:58:19 +0900
Message-ID: <xmqq1p78oj0k.fsf@gitster.g>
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

> Git emits a warning for an invalid remote followRemoteHEAD value during
> any command that loads the remote's configuration, such as 'git push' or
> 'git remote -v', even though only 'git fetch' ever consults the value.

A later paragraph notes that "git remote set-head" also reads this
setting, so saying "even though only 'git fetch' (and 'git remote
set-head') ever consult the value" avoids contradicting yourself later.

It may also be worth mentioning two other effects of this change.

 (1) remote.c:handle_config() used to pass 'value' directly to strcmp(),
     which would dereference NULL on a valueless boolean config entry
     like "[remote \"origin\"] followRemoteHEAD".  Storing it via
     xstrdup_or_null() and deferring validation to
     get_follow_remote_head() turns that into a clean "missing value for
     '%s'" error, and only when "git fetch" actually needs the setting.

 (2) when remote.<name>.followRemoteHEAD is set to an unrecognized value
     while fetch.followRemoteHEAD is also configured, the code used to
     leave '.follow_remote_head' as FOLLOW_REMOTE_UNCONFIGURED (0) and
     do_fetch() fell back to fetch.followRemoteHEAD.  Now
     '.follow_remote_head_seen' is set, so get_follow_remote_head()
     warns and returns BUILTIN_FOLLOW_REMOTE_HEAD_DFLT (create),
     matching normal last-wins overriding semantics.

>  static enum follow_remote_head_settings get_follow_remote_head(
> -		const struct transport *transport, const struct fetch_config *config)
> +		const struct transport *transport, const struct fetch_config *config,
> +		const char **no_warn_branch)
>  {
>  	int ret = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
> +	char *key = NULL;
>  	const char *setting = NULL;
>  
> -	/*
> -	 * See remote.c's handling of remote.<name>.followRemoteHEAD
> -	 * for the analogous, still-unresolved case.
> -	 */
> -	if (transport->remote->follow_remote_head)
> -		return transport->remote->follow_remote_head;
> -	else if (config->follow_remote_head_seen)
> +	if (transport->remote->follow_remote_head_seen) {
> +		key = xstrfmt("remote.%s.followRemoteHEAD", transport->remote->name);

make_remote() always populates the '.name' member of 'remote' via
xstrndup(), so formatting "remote.%s.followRemoteHEAD" here is safe.

> +		setting = transport->remote->follow_remote_head_raw;
> +	} else if (config->follow_remote_head_seen) {
> +		key = xstrdup("fetch.followRemoteHEAD");
>  		setting = config->follow_remote_head_raw;
> -	else
> -		return ret;
> -
> -	if (!setting)
> -		die(_("missing value for 'fetch.followRemoteHEAD'"));
> -	else if (!strcmp(setting, "never"))
> -		ret = FOLLOW_REMOTE_NEVER;
> -	else if (!strcmp(setting, "create"))
> -		ret = FOLLOW_REMOTE_CREATE;
> -	else if (!strcmp(setting, "warn"))
> -		ret = FOLLOW_REMOTE_WARN;
> -	else if (!strcmp(setting, "always"))
> -		ret = FOLLOW_REMOTE_ALWAYS;
> -	else
> -		warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"),
> -				setting);
> +		no_warn_branch = NULL;
> +	}

Clearing 'no_warn_branch' in the fetch.followRemoteHEAD branch also
keeps "warn-if-not-<branch>" restricted to per-remote settings, while in
the per-remote branch skip_prefix() sets '*no_warn_branch' to point into
'.follow_remote_head_raw', which remains alive on transport->remote
through set_head() and until remote_state_clear().

> +
> +	if (key) {
> +		if (!setting)
> +			die(_("missing value for '%s'"), key);
> +		else if (!strcmp(setting, "never"))
> +			ret = FOLLOW_REMOTE_NEVER;
> +		else if (!strcmp(setting, "create"))
> +			ret = FOLLOW_REMOTE_CREATE;
> +		else if (!strcmp(setting, "warn"))
> +			ret = FOLLOW_REMOTE_WARN;
> +		else if (no_warn_branch &&
> +				skip_prefix(setting, "warn-if-not-", no_warn_branch))
> +			ret = FOLLOW_REMOTE_WARN;
> +		else if (!strcmp(setting, "always"))
> +			ret = FOLLOW_REMOTE_ALWAYS;
> +		else
> +			warning(_("unrecognized %s value '%s' ignored"), key, setting);
> +
> +		free(key);
> +	}

We can see that the variable 'key' is used as a dual-purpose variable,
in that its value is *only* needed in only two cases (either !setting,
or the setting is unrecognized), yet its non-NULL ness is used as a sign
that an error exists.  The variable is heap-allocated on every fetch
with followRemoteHEAD configured, which feels wasteful.  I wonder if we
can lazily do this, perhaps after we see we need it in an error message?
Remember which of remote.*.followRemoteHEAD or remote.followRemoteHEAD
needs to be reported in the early part, and use that as a substitute
for the NULL-ness of the key, or something?
