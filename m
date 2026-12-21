Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840486;
	b=O8DEDedRrT+lgBc2i9YoVRMHP2aekzSMZZ2ICuSQFeisyH/5GPoxWKSf82Y7jjEqOXv5
	 phkqqq1qt7FkmER1g9NIkgoL2dkba33kUKY0Ytb+4YwE+3B2iz6Wch/VLZpkhDZMt7kyz
	 nMF48qIdFao3YrivIen03hPu/YHVAlRJHbc+flQDh/S7Vrv6FUM5F0H/fmhMS+XfKwD3w
	 q6CxOhbeIlEnvSAwmsNziuzoJNLNHnCIDqlh+yNGqFRRQqMyLlqkPUbUWPuKYfyfrTwVw
	 wpncyxekQ/IWEE57UL9BTyFHWHIbHorOvXiimTvsxrjd+qno5vx1kg2suyGf2s90L8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=8HRorK/WB0Zx0tRuZVQgdhgxHlt8Xc02BVxEg9a+sRA=;
	b=TNsV1y5meyRNP1gLfnL+M25PZg5g0mQXBXH8IHIkeoa39MJlixKlGkoDxnjEW8/Xxzdv
	 5pEoGFCTfUoeh0TCZmxjME1d5ySyUtXHtISfPye/R8PBrf/+av599rAEgL0m3b4qmMX3k
	 Yfy43qPdBgPxy7AH2Ex+1UTVi8C62Sbgrh2KRbAsbEL/FDTrk3ixqGg0B2eCnf8kPawrh
	 FDQdI2o1xVY/9tNxl8xfJJlVMmTE1X/BPUnYMd61gC09Nh4kcZUfKCGly6cN3DTo084pC
	 MBAO8HsoSUXQqR1ovo03IgkposOZHi/OqQ1czOjYABzZVtl/WRYTBlrHGsIVCY1wSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=YzD2Y95X;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=flaFzhXj;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A83C606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A83C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=YzD2Y95X;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=flaFzhXj
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7E87114004A3
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:08:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-08.internal (MEProxy); Mon, 21 Dec 2026 03:08:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797840485; x=1797926885; bh=8HRorK/WB0
	Zx0tRuZVQgdhgxHlt8Xc02BVxEg9a+sRA=; b=YzD2Y95XwMl5z47PXEsZ5s1QRs
	6ZF3rdFH6GXEPxudYFd48m2jRrQIvXlg0h475zbNv/7xc4DX3j7QRxWyaTPzzzDK
	6nylX126E1heS0ooJfsYa+cgEDkKR0MDXQVbeubSwRddcEpDlatCwk1zfksmpdBc
	aBIJIduaIBOHFkuki53XHkS0Lk6u02/8Dddf//u6Zvrnmoh5u5RPi6Hiy7u4eydg
	sEs5rob05ljSTYAIqEBQGhI+KGsJpn/LThFvQ8N+9/S4eRye2aZGP5+Oq9LXW5+t
	h8q/y5EmOJKC7ihIBVA1YCNNWZtHQloC49rjMnnLHMLSbMSFR+/QhPn2Tiuw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797840485; x=1797926885; bh=8HRorK/WB0Zx0tRuZVQgdhgxHlt8Xc02BVx
	Eg9a+sRA=; b=flaFzhXjpSsHuRNEvI3Y5KQEzdMwGOjEYIKOCMWtJHyih+P9VSO
	yBjjhb6yjO8B0mDmBBGzm1hUcok9lOe4Wne0a4hH52P8IrdjJ873GQ5WxAHS2iuK
	H4Y33CeS9YJkcauYE/PPUElzlWkppuLh0pZSXb8/co2OX5alaZlBJW2cmBHlME3Q
	Ri4qcT40oNllZNs+Gf/NkH0u9CNmzdif4+Poq0mGlc1Qgsi5vJnJ+9nO+eMH/+zK
	t0HKk2D+4xAMwsIG/E+4nvaiXDHS6m1S96Y6oyYZLJkUFzS88fZuJInwOBgk1NkA
	gvJLDgdKorSy2t2bF07mlU7uzB2dVBfDf1Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797840485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XsVKUad1oSxIJeGshMfpLQR6T9SKWphbMctjPmYjXh+e7Ih
	Qoo042wxZgEnrYCfM6mw8TT23I/vYMugFf2KQy0IbHiWN1sio6Nf39qYjHrkBDi4
	1rpawb+lZ1NL8ujRoNzskPdJihNEjfaqgD/ngMn/YADVACjd3oH/M6mhEF7aEt8I
	ZNCAvNLr0BHC2KeP7GTPYTb8ViDVnFT1gFDG7M4+Rrnz8+//HmQGWQBxXvBjtWyw
	0JP2KxozWmYBQzub6XB1KmVxqB0/x3dGlUYAtbIP45TnWXndCQlFQyMunYHL0TMg
	7MjvOYog9Ivpu/pgV1pDlzD2JNFLtlXloP5vdRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:hHdMyVadGe4WeSkxC42asgD+4y4yN7FlpFs8mHMgRog=:ldipfdEgwrN9oTlQP6C/MxozfGQvXb8QxvctFob5HjI=;
X-ME-Sender: <xms:Zd4oa6E3sRGGmSOTRmYIuOPd_VLSnJ1Ji2m1iB_ROtNhmjxaskC1Jg>
    <xme:Zd4oayM8CMIZdb1sQyFo3fnQ_D6Oksgl5TV6tEUzFXmSCRsWKQIDitnOOV7MCqEYc
    J3vhvm31t7bZYs8ykv7yEf47Me4xvgk3TXfAgMZzHSJzFeco_Fhcms>
X-ME-Received: <xmr:Zd4oa8ef33A0u0LygepLWHEFqXjtpfC-YL1JxDbBFIM6_Pt2F7c5d6-HUHRCtY5LqvB4RJ35DDV613T9E86wVP738Il37g9GXg>
X-ME-Proxy-Cause: dmFkZTGv+qwfFxSFRENzkI0SxvURbP5AXUlzvgl20LxIQSWEVHm5qKwmF4Gpby5i+EfOhi
    52/yDE3K5lWDGJqV06bMKTPfrYc1cwQEptMvDBVhHLci/lCVhPFauBr4MBUXgvlqXqV/gi
    f5Ts2NDwoL8yWCWiDlLPyBXwS5pwuJUXCDe+JmhByggc3oSyiuT5YLqUoq964uL1ksjIQH
    4k/9sg1NxTrtiBJ/Ws4o6wlLJB0wE6jvU7/Qd+T6CbEkHvWwI7ca5K0yyKcxVOr97gEP5l
    VF6Jl146D/Qocqs3qrKb4A03VZtfq5/aOoWr3lZskEkkIG07PLl9BXP9ApYCW/Er3xX8YY
    FULmFFgfwATG0YsDemGkB31rA3Dq9/bGpD0O4i9fO/5qfth0SwgwWk7yWqN6LcDwN//Y2R
    jZ5RgefUjz/x/8E5nFZz/O+OURAa9y1PJ4/9AXqmXHKltPH3/QehqbuebtkliZPYUFlSDy
    +ClA0fHO24EW6PNgeGPhH+s/b/MBWNJF8PgQqXXkwUv0Vz+w872WOCPkgdXwyrYS9UHCqo
    akbi44esMHsijAGzlcrxLVwUXQh2ZexvVdjFF9oKVXfOpsE+9fDldt0vbzd9PX5XLFFbn9
    csqyVLSkvDs1ndDQrzVwpdZPrPZHoJ7a79LfzhXKOt0BE5lQEQ88S2qPoQXQ
X-ME-Proxy: <xmx:Zd4oa_v72FvvRYawNILttw4w_nurN-4n9uuErGNMQ9JHz1Dg6gKZ_A>
    <xmx:Zd4oa9mIQDj078W_KBOaIsysHu0XM4DmEG13ZXW1psfoS6cqd7QCYw>
    <xmx:Zd4oaxyUdUjJaddKqAqir7hlg55zIlrZT1IQa0sUbUViVXxjv0JIgw>
    <xmx:Zd4oa_N_KqU331_81lP3gS2f3XM1CHXUTrPP61kqnZbsvXZ9PAQVFg>
    <xmx:Zd4oa8IiJU8DeTdTbOLEU3C_5PSE-Y4oIagOJZh9w_s2x2e0tT3tajH2>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:08:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  "D. Ben Knoble" <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v6 2/4] status: warn about submodule URL mismatches
In-Reply-To: <123289e0f91c01ef56abb6064646db5fbbe8b44e.1796389090.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Fri, 04 Dec 2026
	12:58:08 +0000")
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
	<123289e0f91c01ef56abb6064646db5fbbe8b44e.1796389090.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 17:08:03 +0900
Message-ID: <xmqqzetzdpjw.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> When a user changes a URL in .gitmodules, the cached URL in
> .git/config can remain stale. Compare the URL declared in
> .gitmodules with the cached superproject URL, then compare both
> against the submodule's selected remote URL. Warn only when the
> submodule remote matches neither URL, since that indicates syncing
> will not overwrite a local customization.

The v6 update to this log message introduced two factual errors, didn't
it?

 (1) This commit only compares the URL in .gitmodules with the URL
     cached in .git/config; comparing against the submodule's selected
     remote URL is added in the next commit.

 (2) Even for that next commit, the condition is stated backwards.  When
     the submodule remote matches neither URL, syncing would overwrite a
     local customization, so the next commit suppresses the warning in
     that case rather than emitting it.

Perhaps it can be rewritten along the following lines?

    When a user changes a URL in .gitmodules, the URL cached in the
    superproject's .git/config can remain stale while git status looks
    clean.  Compare active submodule declarations against the cached
    URLs when printing status, resolving relative URLs the same way as
    git submodule sync.

    Emit the warning on standard error for long, short, and porcelain
    status formats, but only when invoked from git status.  Respect
    pathspecs and suppress the warning when --ignore-submodules or
    --ignore-submodules=all is given.

> diff --git a/wt-status.c b/wt-status.c
> index 238bb48643..bbd0e082dc 100644
> --- a/wt-status.c
> +++ b/wt-status.c
> @@ -3,6 +3,8 @@
>  
>  #include "git-compat-util.h"
>  #include "advice.h"
> +#include "abspath.h"
> +#include "config.h"
>  #include "wt-status.h"
>  #include "object.h"
>  #include "dir.h"
> @@ -23,6 +25,8 @@
>  #include "remote.h"
>  #include "refs.h"
>  #include "submodule.h"
> +#include "url.h"
> +#include "submodule-config.h"
>  #include "column.h"
>  #include "read-cache.h"
>  #include "setup.h"

Are <abspath.h> and <url.h> used in this step already?  The next step
that introduces submodule_has_custom_remote_url() would be a better
commit to add these two includes, no?

> @@ -2692,8 +2696,58 @@ static void wt_porcelain_v2_print(struct wt_status *s)
>  	}
>  }
>  
> +static void wt_status_check_submodule_urls(struct wt_status *s)
> +{
> +	int i;
> +
> +	if (s->ignore_submodule_arg &&
> +	    !strcmp(s->ignore_submodule_arg, "all"))
> +		return;
> +
> +	if (is_gitmodules_unmerged(s->repo->index))
> +		return;
> +
> +	/*
> +	 * Sparse-index directories containing gitlinks are not collapsed, so
> +	 * every gitlink remains visible in this cache iteration.
> +	 */
> +	for (i = 0; i < s->repo->index->cache_nr; i++) {
> +		struct cache_entry *ce = s->repo->index->cache[i];
> +		const struct submodule *sub;
> +		const char *config_url;
> +		char *key, *gitmodules_url;
> +
> +		if (ce_stage(ce) || !S_ISGITLINK(ce->ce_mode) ||
> +		    !ce_path_match(s->repo->index, ce, &s->pathspec, NULL))
> +			continue;

The comment about sparse-index behavior checks out in sparse-index.c,
where convert_to_sparse_rec() refuses to collapse subtrees containing
S_ISGITLINK entries.

> +
> +		sub = submodule_from_path(s->repo, null_oid(s->repo->hash_algo),
> +					  ce->name);
> +		if (!sub || !sub->url || !is_submodule_active(s->repo, ce->name))
> +			continue;
> +
> +		key = xstrfmt("submodule.%s.url", sub->name);
> +		if (repo_config_get_value(s->repo, key, &config_url) || !config_url) {
> +			free(key);
> +			continue;
> +		}
> +		free(key);

Also, checking repo_config_get_value() with a NULL check on config_url
safely skips valueless true without calling git_die_config(), and
passing quiet=1 to resolve_submodule_url() avoids spurious warnings when
the superproject has no configured default remote URL.  And since
wt_status_prepare() zeroes the struct and only cmd_status() sets
'.check_submodule_urls' to 1, commit template generation stays clean.

In short, except for the unnecessary (yet) includes, the code updated in
this step looks OK.
