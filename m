Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239127;
	b=eiBvdNS79xTJc21/m+fMjueJAnZsYS+hL8aegDI7GI1FOuFeT8A9Bd4IJuK7f987XJZO
	 u/9jOeWF3eb3imqE2l7WSlQf3sDnCWqpfORVLyQQpySqZLN9mBasLiObQj3E0ekDq/rQO
	 Q5IJc6ePvOMGjuGIVr04P5ILrq3FRUBh79ldq7O4mkit36JrccIGIHVCM0sJUtPZa1fUs
	 W0Oj325jYL74FlZI4ELO3k4sdL+SuHHUlKazayMoCFWr3CJinlifNpq7tOC8OLjJR9Jzc
	 PwWwTz/T+SD2b1icr8Rf0DSxzn8eaGJTkKn00rnA19xTrq6I+amFLHECtc0gi6qOcAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239127;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c1iIp3FZJkYq74JuHfVUBscooavwNbJn774MWXM30e8=;
	b=dg2CrzBDiRQ3pikFjP8g2idGRvgtMDDJ2Uw4xMSfCvDy8wey9k/TgsTSomEBP1mR/Pij
	 Sa7gQyCVLiV0E0+u9Te/UmdeC8PN7YK3n+qa5lASIx168RiqcyD8bnjlDi/sKivAY25Yx
	 m3eTB+HpqZJ4YiBmWT+TyzGG9kfcg7fcHk6AoqhCSgbHrrfphcrlYf9pp7RyB0D125+ih
	 3jsDxF99+RaLwKjn2eYTvY0azDCfQ83CDA1E8Dlwk+pXv2DbG9pjqBgxmyHskTCMRYLRO
	 ubd2KZjwsijwu0jk2TrVZwujTIoCg/Wx2q5vM5Nvu4Z4ITRKwNWPfuFG7BJsM8T2AjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Suv1Z9F+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JKg+hFlq;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFFA606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Suv1Z9F+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JKg+hFlq
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id AFCAB14001E4
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:05:25 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 04:05:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797239125; x=1797325525; bh=c1iIp3FZJk
	Yq74JuHfVUBscooavwNbJn774MWXM30e8=; b=Suv1Z9F+zQDYCbQHtwKE0o3I06
	GYlhE9vWKBEk2CdEC6Mw2kggRalcmVCCCCjVTp9/Crfs2oJXkvS3/9Jy9D4rC4H7
	iAxI7c2XRVTgdx8EnXQd3MbgQBIYjZaOqo3U14TVMoJWy1gl6dp4CJCjw2AuI/nC
	3ei31JusLbQU2ROhlKFClfnbNlf96QuGrPJRFZXf4Iy6ygiXRSwlyWZlpNFR6+xz
	vbVxXdd/vWkNA47AL6E0pJGZI6FB2Sp5naZK8tknxGaxJX6VO/AkQ25HDYZSnlj4
	ABYZZOFfEWHSrXsM5CNSSWj124xi86BaAHnU3HKJkLfwc4S4qmsWcIAS/HBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797239125; x=1797325525; bh=c1iIp3FZJkYq74JuHfVUBscooavwNbJn774
	MWXM30e8=; b=JKg+hFlqm6WtdYMJCfSHYNu8dIj6mkp12SCXqjSO3kB1Wy/xFkF
	8Mr9o09wlJHAh+QxYzW4mjdoGgXQqIEI80R8cj4jedFUfONqdWr4/sjRZa4K5JiX
	QTWV9jYgC5MZgYwEcRUZwhMtg4lGktTCINt/yqwxPgDJAnQIpqclfsbkiQFoZCcB
	TTGafKaqiRtye9pBihKgUNDN9nK6fbIEtOANzLK35LUvVxSmi1Fxa7RYcd8uWrcf
	hnFaOJz7SQnjiLm04lRfTddZ0favYnoYDKVA175DWqmPYlHaL1Noco2LiEwxIcop
	azJ0AE9qC6f5T+f+csqmN1DK5lSNZbscIFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797239125; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:QTdRt6am/FCpOSTf6SylsmnIuySAO47SBQBnpt0bKG4J2j5
	p28V6R+9GMD48KuvegVpo5rAs79ZK/j6tR2/QOO4WGjB/6WczvgkgX68RE5dH8UH
	89Kc8FmMpk4SyAMZevMla/2yZ8cZ6Gfh5Ur1IyWw/U16SEte2hCvugMWRahLw0gr
	fvHrOEjwYxJOGDiZ0zobKBPcPLNt589W/fOhJlGJvB9jkMH0yf+ITdxOJSvp1kB8
	YpuXq94oNo1EVrR9XJrxqpqd8z/76HcDHpK4xzUHLnOOSOAk9UzZ6hzOi6StXY+Q
	WqXfETTWcPiLq/tQUGW8gQHMoNOkwUV96+5fMLA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UK08stz5YTQqWaInSBF8zEYE8WKY6XwMlunSkVnQ/6g=:NP/qRS1yf6XEQ/cOA9LCrsfDXL4XXgG2cSL7d8SF2Xc=;
X-ME-Sender: <xms:VbEfaxmayQO0hu2AjE7e_xDhZZQvtmF4ksP5A8K8em0KdU6-W5ZRXQ>
    <xme:VbEfa_EWI3kx3iCr4KpMJsI0G8zdTLmuo5EQ_JhSeZCQ9Dc81pYpwvr9WspOESnRV
    KDmKM2bTRAs9iWAu_o3KRCQHQ-Anaxrj_DPudJpXwVoL_BPNMjk>
X-ME-Received: <xmr:VbEfa54m_SkYDO20AuK2Efro7oN47Smjvy8nKo1MOSRnwqU1wmAipA>
X-ME-Proxy-Cause: dmFkZTFLnTQBYh7x730SSnxQcU4mBeGGA/dOVtE480+I9g7avhBuvh/AufH/sFB5yWzbAA
    3F910hD+AZxz5wmgcvvGw1T5hUnhrRTOEe4DTkRazoMpuyyrNnqjp8CrRxKyN9E+qsG9+S
    NeqHPXFM+GTuuZT3NJ5nDT/tN2k7oGNqxS/aYZkS+7CW90LplsoRF6NAJeUoQtt7bE35ly
    jehXxKsJ5gPWLY8kLX/62GTbeq0pB7EJ2zpv/9I6nRSV5ZhwxieM7hRRQd+PqqSJXmbs4f
    U1EWEYX2m5Uc6ZRc6jTo2aDgpgpXOzUpPHvZpS7Ej2A1AaTTxB+2qKD3OTcAXCjisf1/Vm
    QOPYAsB5My35UeSb2AGlgalux8mc/07WCTDHV8YR0rXB9u2NiKddbgxLVPGi2bynjqjhO3
    fPKdUHVEwF/5Ma3+9ElsiOCJ+seFPBhQIy0IN6ZWgjwprbHDpXeyYdWtkpEstxViOChoB/
    yrAdk832542pTYzc+HfffskwjUfE/42v8fggXbhvv28vL5VG0+0lOO192rm+xUXQp2Kk5C
    OHQg8D+HCo0oVsyQfXCnzub7Mzegn1rnOgt0gUn4MGGyDITCXJ0M5nUC+Eu2i73DqoaeXI
    FjAwiXlZ2UhWp+W397uaeXNuP4E81yRnJ06CuvVTf+j7kcjO/XYVVU9V5vTg
X-ME-Proxy: <xmx:VbEfa3nT0n3y1UBiu-EV1_exoWHnae_ZfOcMML7LBEHSX-TaTsKbfw>
    <xmx:VbEfa-qUAyaUoMx37DW5gqG6aCskIW5LWb1yU2QWz6owHjiQC0V4WA>
    <xmx:VbEfa2sDVu1ZoOJBdQtI9QSTSgsSD9WcaNZpR6qKEf0ZfotoXVyc4Q>
    <xmx:VbEfazHyL7kbv4dBzhHr-Pn7XmMNJiLzkdqGL3z1bm05RdCTY25UKw>
    <xmx:VbEfa71hAbrS_SCsMP4fa9mPgPeVfF8-dwOQfXp02PRuz7MT__a2fZwv>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:05:23 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b3f33137 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:05:22 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:05:16 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org, Alex Riesen <raa.lkml@gmail.com>,
	Brad Smith <brad@comstyle.com>,
	=?utf-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41j?= Duy <pclouds@gmail.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Chigot <clement.chigot@atos.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v2 4/4] meson: enable BSD directory and fileno()
 workarounds
Message-ID: <ax-xTAtYsRZB6vtg@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
 <cover.1796971361.git.gitter.spiros@gmail.com>
 <2d1027e96fa3462ae7d066eb916e5cec137f7c47.1796971361.git.gitter.spiros@gmail.com>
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
In-Reply-To: <2d1027e96fa3462ae7d066eb916e5cec137f7c47.1796971361.git.gitter.spiros@gmail.com>

On Fri, Dec 11, 2026 at 07:43:38AM +0100, Elia Pinto wrote:
> On FreeBSD and OpenBSD, a new directory already inherits the group of
> its parent, and an unprivileged user cannot set the setgid bit on it.
> Git knows this as DIR_HAS_BSD_GROUP_SEMANTICS, but meson never defines
> it. adjust_shared_perm() then still tries to set the bit in a shared
> repository, and "git init --shared" fails. This is what 81a24b52c1 (Do
> not use GUID on dir in git init --shared=all on FreeBSD, 2008-03-05)
> fixed, when t1301 failed there.
> 
> On some platforms fileno() is a macro that looks inside the FILE
> structure, so it breaks when given a "void *". 18a4f6be6b
> (git-compat-util: work around fileno(fp) that is a macro, 2019-02-12)
> handles this with FILENO_IS_A_MACRO, which routes the call through a
> real function in compat/fileno.c. meson never defines it and does not
> build that file.
> 
> Instead of listing systems, check whether <stdio.h> defines fileno as
> a macro, and only then define FILENO_IS_A_MACRO and build
> compat/fileno.c. Such a list would already be out of date, as FreeBSD
> dropped the macro in 14.3 and OpenBSD in 7.8.
> 
> On Linux the check finds no macro and nothing changes. With a fake
> fileno macro forced in through -include, meson enables the workaround
> and git_fileno() ends up in the binary. Both builds pass t0000, t0001,
> t1301, t3900, t0052 and t7527. This is not tested on a BSD or on AIX.

It would be great to de-slop-ify this commit message, it's very
obviously AI generated without much human attention put to it. I've
already called this out elsewhere on your messages, so it would be great
if you could pay more attention to this going forward.

> Helped-by: Patrick Steinhardt <ps@pks.im>
> Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
> ---
> A note for AIX users. Git's headers define _XOPEN_SOURCE before they
> include <stdio.h>, while the meson check includes it bare. I could not
> check whether this changes how fileno is defined on AIX. If you have
> an AIX machine, could you run these two commands in a Git checkout?
> 
> 	printf '#include <stdio.h>\n' | cc -dM -E - | grep -w fileno
> 	printf '#include "git-compat-util.h"\n' | cc -I. -dM -E - | grep -w fileno
> 
> If only the second one shows the macro, the check needs the same
> define in its prefix.

It is very unlikely that there are any AIX users reading this, and I
would expect authors of patches to do their due diligence on testing
this. When it's hard to test like in this case, I would expect the
author to explain why they think that the proposed change is safe
regardless of that instead of punting to the reader by reading docs and
writing down their findings.

> diff --git a/meson.build b/meson.build
> index d0457979d0..e76d1d6a09 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -1303,6 +1303,19 @@ if host_machine.system() == 'darwin'
>    libgit_c_args += '-DOPEN_RETURNS_EINTR'
>  endif
>  
> +# New directories inherit the group of their parent directory, and the
> +# setgid bit cannot be set on them by unprivileged users.
> +if host_machine.system() in ['freebsd', 'openbsd']
> +  libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
> +endif
> +
> +# On some platforms fileno() is a macro that accesses the FILE structure
> +# directly.
> +if compiler.get_define('fileno', prefix: '#include <stdio.h>') != ''
> +  compat_sources += 'compat/fileno.c'
> +  libgit_c_args += '-DFILENO_IS_A_MACRO'
> +endif

These two are unrelated changes, right? Should those thus be two
different commits, also so that you can explain the latter changes in
the context of AIX?

Patrick
