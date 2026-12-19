Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686397;
	b=ADY5obneucCpclWNB8vVvEYROAvXs9nCsBwHKanqwWpWvkJISv5AgLhQn22G8/X+hsdf
	 P1JWbBFR7BZGPfIf9y9BtgRkNxP/PkfswX+cRY0f3QjMEdryCY08Z6HG6+ZNrdo+hXxBO
	 9SNrMfQYfpzLFKYhQI5uIIjPCXIv0005G0vLD6dgn4LmGBwHno1R5NzJBekxY4jv5gJNO
	 V7cx/4IEYCfrAHMLnESgSLg6dGD2pPrSsEiT+TEzvaVoSBmLT+7nhMJOLXulzLEect0C+
	 ioTmdUIju7u2qKUrUD4Gk7bPTu6YkFb8JrGSUj2xAo+rp4Rhb1QNbmTXQFTgixPkWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686397;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=MXXmcF4ce6tnCUqJ466/KYMDRZZKSxar6yug3sk1434=;
	b=MwtgxnCpBkKI9lETBlemlUrlXXtGgxZRIIxhDHp6xDwKZt5kpxjQrzHRSpl+/O0DXGRa
	 UJ8/UZcTByXBzSWDYB5gv3/M2UsdyyQxFT3qy0SsHzV3vdcjYMXDrBDqn84oXpt8JkBqC
	 MPUZOAdWvXjFD6DYT1zKdMzlTQyFRJbzM6hhkrLroYdYP7os7EL84NCGZBSvNdI4z4jEZ
	 1llClm1nNuiSkp4G5H09yJZ8HYJJBRpUtzZcG9Ljr90Ok9uYOgJlyONzS7aX5lXJT2YcW
	 lh/Q5VpIeQElb9nR6uWDhTEA2c5ri8ThKrdZdYlD+Sc+0P3CcBcM581FReqPW4a5qlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=a9otxmi8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YkHM0KoX;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D739606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 13:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D739606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=a9otxmi8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YkHM0KoX
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 28DA27A0057
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 08:19:56 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sat, 19 Dec 2026 08:19:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797686395; x=1797772795; bh=MXXmcF4ce6
	tnCUqJ466/KYMDRZZKSxar6yug3sk1434=; b=a9otxmi8/qEP4Spq/s30ccW6YM
	v2kVJEJ2tkjWAUDcwpkg90vARJ25EduPm33hQUpYqJlW9wXcJOrhVgj5GhB4LjnO
	EHt6vdwecajbuv2vadwa/+ez3iDBCpEHDRJ4D2jglEulm/5aYy7KyLqkhiFhVPsO
	xMv9V8tTVwGB96sScNeL/Mg5JDrwF0KqAjU0b3BfMMmVoScJ93qBK1yvV3e9YHQe
	uwIHJxkeDxOBLo8hJUz8cfLxGjId1fh3FRQSJz87bm1wUzvInlyuToQEWDz6Kez1
	iscMABnKBUe1G+4GxhW2xz1409dEsGeirie4Svj5QBwIdBh81MocL/ndCm5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797686395; x=1797772795; bh=MXXmcF4ce6tnCUqJ466/KYMDRZZKSxar6yu
	g3sk1434=; b=YkHM0KoX2Qa2o6hbic8T3CnKv77LL2lVfdMTUnSTboPtWP2mSTb
	oDMR0XtUy00E1kpFhb6Miiz5m7iuy35kVldSr2nnBv6VVykU9FVbtvdhE9OwbLKY
	GBZNFIwsEgNHDA6QgNo7ytHTWAkxta+15Bpq+vgEtHK1iOq91Trt+Jbly7oPc3uE
	zOYxIUErLUXWz0bsdXZa2xyd8pXPho/UXLjyAA0Ox0kX11crCATBY8zrXg4ZCse6
	FrL63ZMHM4B/05YOHuNt2eeOLs3dt2C1FdIO8XTAiBohONEPpiIzi9WNM9EjO1qs
	esY0ICMxZEBLtElA4J4636VqTZt2BY4W53w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797686395; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jwS6IKWWWfHk3y7JigGTqP7esMmSdVhZtrF2z8NISqnZSPV
	5JNqZseJ0RgPUKugiB8PqAjHHgsTpr4CuwhqSkCoKmM7RK6HGoGDwfNcKiot2pc4
	xHWUnCkVorD3WpiLvVC9o+6yM0CsV0oS2LbJ0N/ptIxuA3X8v3iSGcYhvs3lEOm+
	4kVL7dgp4AB+eYkIhyDuxQMkk2xl29NItMYpRP5iaOm5KpEzvPLt+yqQ6PR82rG7
	tUJEnfuMZHiSzwPiDheUmpXflFqSWJg5v8OJlS4WXYD8sPYCIEeZ9SFjJgKr9bY4
	7i/VfTxmDUxEz0oL/ePLw2woDFKeJhSjEWz6d4Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:36mGC8zknTB4KtkmIJ/06S1/sk2WlURJIqc1qlhxrAI=:1BU8u/1G1UFyb4k7VMfHSmC1VwKOcjtki5FDd6Y/RFA=;
X-ME-Sender: <xms:e4Qmax7MbyP_AHQPO9fufL8dMHDLbF0i_d4BUK8YfX0lyKx07wcWkg>
    <xme:e4Qma1zD0dIpmP2aIwT34Rixf4XwDid6piM7IBhQGv6vClt4MRABA2h4f3z6KK4MV
    Pfwh-XTH4bXOqDFY-cbI_XCSa9is-06P2XBucSpdfLr4iSSGbAVTgo>
X-ME-Received: <xmr:e4Qmawxpt7yqyRp0X9ffOBQbGib_Zj4bGeu_jLDaBRQb5N4BSDCzbtqB_dmli6RB-J179OZeBRQTdiXN6CPQyskZPN4pEo1nQA>
X-ME-Proxy-Cause: dmFkZTEjehI9fE0GcNk42VGhx1FD/nyvsBE3hOdaFRfNgIcz560zaEEsvtx511dg41E4gO
    L395ZFmR/g2DuaNCBBPaMlSg4A1Pb6rAZFP+2QbITe7uqU6xcMx1LdnAmFXlI8l9mLIIjt
    nW+2xAWGAVdkFlqC2Dwa9KkwMWtOzdV8LNuHUyYPtok0TVyeHMmzpNhgLd84zRU4hOGl0V
    y3114xcc83hKiyS8iI3GJBeL9p6rbSRaEtlEM7RinJOtuuhuEnj/xlg4xu0fNfeSVtJ2Ej
    A8bqNa61G823OxvN5KjsB69bEzQzPNtUkEA5G4Jp7O2UtDf38xkbP913fqtC3vuCAJRRpk
    A/NooMMR/pJLki7uMD5brWsCgH4ZqXgV+DJTzJ5023jWwBwitcdGjXvbH35JZkIwo6VGl5
    HwNDk4xUqPOrtbMLObhRe5Do48scsdcjIqY2NId90YY2UWFVzT9pB4kvo4z7BXicaLmPUT
    tc6WBXaqFPtPjaNMwkrBBQnILu5490g7RlcEKBuzJl2vIAE+dSvamWb4mFePLGo/cIjvWV
    XVCl+HhRqvr4q2bNh1QbbS5mpnBIERd33MjorXEWHtZvPtBqXnXQdFqWJ1BichEwH7Vlb2
    eIdmnOPOJH4m6rf75E/GASbfL3YyhKQTYsrEo1jXrH/VCHdT941q+Zr/M8hg
X-ME-Proxy: <xmx:e4Qma1ysKefOPD2Tcn2-RZNYT2uOOSQ5mysVnuLYGYDUdR9bTJiVdA>
    <xmx:e4QmaybIfr-cUbqQOXRUGIMAutEJxCCSeK8zCsRp4uMj8mUg_O2LIA>
    <xmx:e4Qma-W10eulr8-uSxTJfheNxq12VOZc_D77G5EfQW7T7U_PIbdP4g>
    <xmx:e4Qma4h4C21GcjgHXAPM_ayk-Mog7NXX6fFI1FyP0rgCwoZavz8hjA>
    <xmx:e4Qma_PA7FNzMr6ehsJ7DNHBq7Al8zCxPBLfkAMc7gWC0-HAYNvrs0ze>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 08:19:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org,  "brian m. carlson" <sandals@crustytoothpaste.net>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 2/2] setup: use SHA-256 when experimental features
 are enabled
In-Reply-To: <20261215-toon-init-experimental-sha256-v4-2-78836556858f@iotcl.com>
	(Toon Claes's message of "Tue, 15 Dec 2026 17:44:15 +0100")
References: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
	<20261215-toon-init-experimental-sha256-v4-2-78836556858f@iotcl.com>
Date: Sat, 19 Dec 2026 22:19:53 +0900
Message-ID: <xmqqa4m1if0m.fsf@gitster.g>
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

> Existing repositories must keep their object format. This change
> builds on "setup: fix hash algorithm detection", which makes sure
> re-running git-init(1) in an existing repository does not pick up the
> configured default hash.

Now that bc/setup-default-hash-algo has landed in master, "setup: fix
hash algorithm detection" can be cited with its commit object name and
date as 02a08d785a (setup: fix hash algorithm detection, 2026-11-24).

> diff --git a/Documentation/config/feature.adoc b/Documentation/config/feature.adoc
> index 9d775bc3a3..14fd84fd73 100644
> --- a/Documentation/config/feature.adoc
> +++ b/Documentation/config/feature.adoc
> @@ -33,6 +33,12 @@ the reftable format for storing references. This new format solves issues with
>  case-insensitive filesystems, compresses better and performs significantly
>  better with many use cases. Refer to Documentation/technical/reftable.adoc for
>  more information on this new storage format.
> ++
> +* `init.defaultObjectFormat=sha256` causes newly initialized repositories to use
> +the SHA-256 object format. SHA-256 is planned to become the default hash
> +algorithm in Git 3.0. Note that repositories using SHA-256 cannot interoperate
> +with SHA-1 repositories, so some forges and third-party tools may not support
> +them yet.

Spelling out the lack of interoperability with SHA-1 and uneven forge
support right alongside the feature.experimental entry is helpful for
users considering turning it on.

More importantly, it may not be obvious to new users that when working
with established projects, these projects are the ones that pick the
hash algorithm they use, and the user has no choice other than simply
using what the upstream uses.  That might be worth pointing out.  Or it
may be not.  I dunno.


>  feature.manyFiles::
>  	Enable config options that optimize for repos with many files in the
> diff --git a/setup.c b/setup.c
> index 1a5644ba5b..7dc72b98e0 100644
> --- a/setup.c
> +++ b/setup.c
> @@ -2891,10 +2891,15 @@ static void repository_format_configure(struct repository_format *repo_fmt,
>  	 *
>  	 *   - The reftable format is used for new repositories, unless
>  	 *     "init.defaultRefStorageFormat" is set.
> +	 *
> +	 *   - The SHA-256 object format is used for new repositories, unless
> +	 *     "init.defaultObjectFormat" is set.
>  	 */
>  	if (cfg.experimental) {
>  		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
>  			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
> +		if (cfg.hash == GIT_HASH_UNKNOWN)
> +			cfg.hash = GIT_HASH_SHA256;
>  	}

Setting cfg.hash to GIT_HASH_SHA256 here only when cfg.hash is still
GIT_HASH_UNKNOWN preserves init.defaultObjectFormat regardless of config
order.  In the block that follows in repository_format_configure(), an
explicit CLI option, an existing repository (repo_fmt->version >= 0),
and GIT_DEFAULT_HASH are all checked before cfg.hash.

create_repository() is the only caller of repository_format_configure(),
and both git-init(1) and git-clone(1) behave safely.

- During git-init(1) on an existing SHA-1 repository, we will find that
  repo_fmt->version >= 0, and that is enough to preserve SHA-1
  repository.

- During git-clone(1), cmd_clone() calls create_repository() with
  GIT_HASH_UNKNOWN (which temporarily sets SHA-256), immediately calls
  initialize_repository_version() with GIT_HASH_UNKNOWN to clear
  extensions.objectformat, and later sets the remote repository's hash
  via initialize_repository_version() and repo_set_hash_algo() after
  transport_get_remote_refs() before cloning objects.

> +test_expect_success 're-init with feature.experimental=true keeps sha1' '
> +	test_when_finished "rm -rf repo" &&
> +	git init --object-format=sha1 repo &&
> +	test_commit -C repo initial &&
> +	test_config_global feature.experimental true &&
> +	(
> +		sane_unset GIT_DEFAULT_HASH &&
> +		git init repo
> +	) &&
> +	echo sha1 >expect &&
> +	git -C repo rev-parse --show-object-format >actual &&
> +	test_cmp expect actual &&
> +	git -C repo fsck
> +'

Checking git-fsck(1) after re-initialization along with the new
feature.experimental=false, override, and clone --no-local tests gives
good coverage.  One optional addition if you ever reroll would be a test
with init.defaultObjectFormat set before feature.experimental=true for
symmetry with the first patch, though both share the same pattern in
setup.c.

Looking good.
