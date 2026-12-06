Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598349;
	b=u+QJUB1iaN46Apv4ve5U2Cs7+tmgw9h1lIrzreMliNkWxM6aQ5Bnje8YeNf3MJdpFlzA
	 fFfQ3mCOTdqM7sq7frDxuuqNqLMAHCG8ZaqR8tbn6WkS8TmPm8enLMo457r3OZ4+SNyhs
	 zefMZDqg6YmCMhGfQnv9mVIXVW+W03XBmUGo2hP0x2iSKssjfoESrEDKfRnhPmD/XKHOh
	 es+cLrsYtpwAavcv/CIiupnQs9lbCNH1Vq2E0NjCyzAETo6eTpBa8jzxaZPzMBuhzeBKT
	 EgNtxN+68CkcWw+Hhk4rVSD9u+hj55hShhP4QqtPYDQHUnulZtGdAVqRvQXoJl7UGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598349;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=G/pN3Tyq9goBhdlwzfguy3b2jrAfw7Qf0QKzAVtrLf4=;
	b=IyBSm0R/xQftkuRSgvDlN9tbQqcEZl+hbqrAVG/hLUj5b8JPcUhXNnd6/oVqaFeAWhUV
	 osu5kXZmBjhMT1kOwhJRIonwhhm6ZZkUadMPEoy0SPC6HwCa5OxR2d7vfOBUkNGQl6JdM
	 CEX9t5Um1WKqAIS7011VfCcwCgfAaW8PKqZqqB51U4OJ98VyyhCAgi04FteLbM7ZlVUl3
	 8hEf8dE+4punQooqu/ZsWu5OEGM5ncbjY9ubPVr/t2ht8y7bTgu6Pe5sBRXvtp9p6jxUY
	 291yBUfuspMsg8X+EEO+D59srjiTmFg+l26vjnhpiN9F+VLl9gQDJOjQHcHZleoC0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fqqkwELQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IYtlyz3y;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B141A606A33A
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B141A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fqqkwELQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IYtlyz3y
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 0B6E7EC0311
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:48 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Sun, 06 Dec 2026 18:05:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598347; x=1796684747; bh=G/pN3Tyq9g
	oBhdlwzfguy3b2jrAfw7Qf0QKzAVtrLf4=; b=fqqkwELQZV511m2xOK+7en2m3v
	H65cY8FJEQvXu3/K4JcmG3KHSuxvOSlMdRLtbUY9TMygg2Tp1dD6FS0FNE4nwM7Y
	RRhzFlXk6eCBi3MJSa6Jh/ihpfMtIbil9gkeJv2z6Vu+0fRiQwG5qXXiUg3pYOB1
	UkKtIX+UWGFFdz3K3hut8qQFhD+uXtrRlMq3R8GDN01xLqbKzhqWrWBPTS4u938O
	mSO6W8OSWli/Qprrqp09rGEYSJulkzBsJYTwRFR51xvjHJw9T1hzWuV8x858ogVV
	PYs8I/+fLDWnPBU816CUiGtwf8AquHSeGOp44YVDcBzOenvfa2i+WxERSJIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598347; x=1796684747; bh=G/pN3Tyq9goBhdlwzfguy3b2jrAfw7Qf0QK
	zAVtrLf4=; b=IYtlyz3ywx87e04xsqNk8xb1/vh6LhT6O/3Esc33MVGroWGVFwV
	rgTnb93Oon9d9xeyVfTha2exRKfcXgk3RG6bLEbf8EtE1Cf/zee4pRiqBc25G6nj
	47Dr5ZkL0TY0EuuhWKgnTwX3ZWSZsWZXdIRYq9sVvGlSLVlNqDTWqL0rebWlHDiq
	Dko4oZNRavW1m94MYRxmbPmOe/A7HsKCubg/+PepsnYOLj34w7dasNypA6wmOjNv
	4xhhLEIngDjJpg0sHnQXtP1k1FiUtl1RHtZUa/9QZmEzPenN5RPoPOVCXd1FANw6
	AaxIRlpqCk4SFHMCMoYx+5uBAWJZJqxlEuQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598347; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:d1Qnv7giOZ5fZjDMgE5FZMZ+93xti7jl/Zz8GerSV6Ent1Z
	z3WldiqKAtMsNY4P1VEOiemIHJcWKiJCSTh0aMf7HtXwmsKqAwpfaloQLG9zW92l
	I5fd5A5fQK3Cld6ctKBLkOAu+XnxXp6B+/Wspz/kgjwtbhDwddfwhS+NOhNX2a2P
	swr4G97CpI9ZdvOWO5oPHUu6S2AX6z4QFVG72AGMXh0dcKFMEPDEvMkXv4wkdIJE
	5Bt7AIf5xC0c9tsT4aSf+Npf7Av4CkdWqRkFVSHPNe0W9p0fOZow2g8pj4gbigqj
	xOftG6Q1ecLunCitQnb/+ZcUBmYj6Xzs0nX6JRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:bsehX/e8ReYTzo40j9a/5AlsCXHJUJAMCIzIOH5e6gg=:ZlwAd51ACHi/nzCO1rWLOGLWlRMSQDBOvUxDMNe6fw0=;
X-ME-Sender: <xms:S-oVa-tUR0bM0RBT2CJFVhm3m0rLZIcDZj7oQv82JLOU3nBJ_z-_PQ>
    <xme:S-oVa6cKfXiC6WEyNcHbWqvfEanL3P1l_Lwy__98ARpO_VQOlQ6emuqLtGaIyxj6m
    FuNlVWmoeKGTkh5YGPFBA--dYMfXbOyO6VutmoFO5_a4iXY3CdzIg>
X-ME-Received: <xmr:S-oVa-ygrbZpTerAzb9nsh4SwC3QsVlNiluhH6jsDeJTGjjqzoox4UEjg3tesjJYMI618TfErrgRioi-XTwILO997qhofJ1M_0Qv>
X-ME-Proxy-Cause: dmFkZTEUHm2S5udTtpkhGSLctLNtl//1Z7/LjsoCx/Ea2eQU4rg3sni47FDwtCk6q8mhA+
    INMu/5jPWyjLROO+jHN6eYdLB0+4rlqxyz7OUC21b5+hDJOXGehZVVCs86bLyX0HH7J2GC
    WeXJTKq3BTTFVpWc3btx/b+DTjXD8cgXp48YdBEKDp9q4nNOmO/lNS+r5ZYwOXp6QRlUuK
    fhGjHPMCGxiMeV28k7yGoojEOss2YkjxQ2CGPa36pfR14plMTFFYmyIkvxwHG3ZziGDALV
    ExNlymFP/VlS/tPDYDN3qLGXO3mNDH1CW6skqpiiJ8d7i9axxamY5Z1/Sn3oA4YwdWiWh8
    1u/2ZHmCzUVKoqQ2ANbaClzZYFwT7NHC/AwrBmHq9xEoyB2wQ2tsfpyKaQ/1xAynstZcwZ
    UTC7ZpltUsacL3SkxUAaxaK/FpLm7CwdqkVEqQ6viCoj9D5XZ4dJloGRpB2ikbdmL+qLdz
    7YjSDBglL52CXp4uEJyeezvNtQbt/iYzZJd4k4P3hfzJEw8BzktTzCJGqIU1FYJaiUWAzc
    ChxQKGL8LHssjObY/OiDIZNVU+Znb+VE76S8z0vkd3O3KubSTy5LVso7U+ryoYoOTWyFS8
    vkXJXc2nSj+7Wg6G1JIA2sRqlogEOSFsi9PhXRmA0GRavF+kCxbC2arv7ksQ
X-ME-Proxy: <xmx:S-oVa4GaMaHfNBBJkXNMuD5zsbOS5XGwkxNq6kO3qvh0m3P4ewOQ1Q>
    <xmx:S-oVa6zkGy0tlhT7noq9poMxXXgrmBOjz7ZQxZvAst3Wzad3MTW-5Q>
    <xmx:S-oVaxszeYn2o1p3SvBS-3rJz4ImSLPEaIi3IwYTohtRlA_qlqmXyw>
    <xmx:S-oVa_0XVHuPApKSryWH-Ol-2ktShN_fJA1ArCvz_NQLZm_d5969mQ>
    <xmx:S-oVa3u9gcgELmt4BDtZjoawIByP6qnKrNAdON4Mdr3HYah_RsP1oQog>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:47 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 4/4] Documentation/config: fix typo in
 "maintenance.reflog-expire.auto"
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-4-17b2d6dd4867@pks.im>
	(Patrick Steinhardt's message of "Wed, 02 Dec 2026 09:45:51 +0100")
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
	<20261202-pks-reflog-expire-performance-v2-4-17b2d6dd4867@pks.im>
Date: Mon, 07 Dec 2026 08:05:46 +0900
Message-ID: <xmqqfqwadn79.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> In the documentation of "maintenance.reflog-expire.auto" we accidentally
> refer to "maintenance.loose-objects.auto" instead. Fix this.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  Documentation/config/maintenance.adoc | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/config/maintenance.adoc b/Documentation/config/maintenance.adoc
> index 165102518ce..7066fe0e168 100644
> --- a/Documentation/config/maintenance.adoc
> +++ b/Documentation/config/maintenance.adoc
> @@ -116,7 +116,7 @@ maintenance.reflog-expire.auto::
>  	negative value will force the task to run every time. Otherwise, a
>  	positive value implies the command should run when the number of
>  	expired reflog entries in the "HEAD" reflog is at least the value of
> -	`maintenance.loose-objects.auto`. The default value is 100.
> +	`maintenance.reflog-expire.auto`. The default value is 100.

Makes sense.
