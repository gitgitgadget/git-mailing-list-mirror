Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187897;
	b=w6HgJ1iOm9fiT1yzoxsuXh1E4iy2ObE7XINJXcmEWAFOGtEP9MusbyLIUN6BDyStuJWV
	 qtqul0FjFpE1w9ABVbYzT1oEdJT5iE8KMBM6jsUKhOB1tjpgasCXLBIjW7OMHEp84lSHg
	 1JpTocNAZzN6OHQf981UnTHZmsEqKD4aNIPRWEyLzPEIsbiAtWHcNRF6Rlo9reJRMQKeV
	 Nh7yWm1ig8z7UST77p3W+rEVpd5ZQ8n40NbcZrmDYzE6YFMlPYqVcVKT8fb2wSDaBADXd
	 6P1Je2braEA4c8WWG47P3Ab9ZN3dI7smXtykNUUKDpYbqVI0MR4drpULTkvp3SXNFnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=1tcCW3FqNUT1djywpq1o+PhqiN4xzK5U8B6ZrnRgais=;
	b=BhETNOh/85o5xESp9usbDXpckWvX6L3tZC6jfIHyItVSx9KxhHHpKMVlFEgeU2Skns2c
	 PLYo76UYXxQQ/uXtatuuuLZ9663QJJLQ66Kn9vA1xtarD2+YuLb7a6GXRYI4LLIchWhdx
	 spHWKd6acU/j3mz5tMxX5W8EFLgoaDJA6AvoEr8vISRJJaQ3ghcq3/8X9RV3cIjBu3pL4
	 xydeI6LIYAUOxnSnrBNboeU+z4HF4Wglcx7ByFIf+GuqvoAI958YYpX0odQOHfcRBCGUJ
	 mTH6dwdrgM4vLd57dmIHktbZyVIBuRO6r0TukuEF+nnX6fQ2t98GmP4uDppOVb90mzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="BQ80PV/S";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d0Xr1dS+;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63668606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 18:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63668606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=BQ80PV/S;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d0Xr1dS+
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id 63C831D00033
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 13:51:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Sun, 13 Dec 2026 13:51:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797187895; x=1797274295; bh=1tcCW3FqNU
	T1djywpq1o+PhqiN4xzK5U8B6ZrnRgais=; b=BQ80PV/S+sZ23PqOvC3YsmBkKh
	Y7EH25t+aaIoSwSf6QGDF1zOgxQSvRTUU5naRvNku/NLu0gWKntkZRRqDGouAHk4
	x4E+lzBTvxmpb3E1MzOS2dgKGu/ZsDabFMMuX7PXx22KVbO0j7yh46qnBF2q0xHJ
	iOL2D+VI5OLD0Bf0/FsqUWsehXPdVXqTIFxPXfoGBSutasy15e5pXQbixsOGGwZj
	5pd7QNXT5lq52D/nyWyn9IlhyUT3RB0oKcclK/Wt6zw+AWWXVdEFvupegPbFsDXn
	UziHDoSmXNqBForMn0zCgkrIUDUm4sPtJbRfpv2/2dXMPmPPZ0WoIXQ6ab4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797187895; x=1797274295; bh=1tcCW3FqNUT1djywpq1o+PhqiN4xzK5U8B6
	ZrnRgais=; b=d0Xr1dS+YTzMrFA/Fs4iQDgSP8j75uFa4cf3k7GUGtTNFJqTu0j
	qMwn4TTGNypiyA0yTcmZFGk2ucIGErseShDzJpRPvSGE8DbcRTANe9PPdE0zimuE
	EeETLtj/mjRPge7TP3/2e9wKZGKdlPdOwGNNquFKeXrUAeQl7huvhc5Hyt2zr3/3
	wmN5ASqLc3OiY0lxczr/tocCwvAatzn01UoVy8QSv6RnU8mkagCqYPPucMsOsfof
	m7yQJUqA573M4Y3hylzZqUGtHNAb318nHfKI36ZJiapEFVJeV1mVQ6Hkz20kJiQ/
	zDI3JfpW+Ynd38i9oY2ZkaXF4/mqX0nxQkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797187895; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:n/8RXQ253yNC6sY/T1hnmabpY3NhZHRFZ5j/qIdotpFVGXE
	DDcFgEaklVp63OPDoFcNrLtMWpbyYVdX/QT5JAvLqx/Kufw97adzhga1WoxKi6mA
	+L/+ckRhRB5CyHIc9mzYALpQpdKUhwdWenVpc9hINkQnXtOfeHuR2adhUJTH1FVN
	FxMRpxk+Qh+q3n+PAFQU+ipKq2G2qzBcCZFUVtEICz7CJXU0s1ra0h1MyBUGmQPy
	TW6NifZUXg05wT8ntli9SY/mBWxII5nnAkDWrHdmum7CR97fEeg1JqN1z+csOE2f
	KmY2BzBcqDGHw4o6eGsmmw2VRH2gXeJ4Utr7P9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:+euJMui56o8PUfvb14MqihGbzNPqWckyToodZnVvQTA=:j7PQON8YjSTHV4dbpFS02cELbXU8qS5/yNNNoN21Cds=;
X-ME-Sender: <xms:Nukea0-iNn0aHOQBKkbR8rkT2T5OhcB0MH3TTfZwmgJ_DNRrAHY9LQ>
    <xme:Nukea0INvDp9uimhzlFpoeZpVpWP84pS28r-so0amG9bD7-3DL6AOqcqEIZ6EVUmO
    R6K4JozZBl-CnW6qZQELtnKtmovXYtp-ge0up1pdUfeYqalSDLkCg>
X-ME-Received: <xmr:Nukea3b5UJ_KjpreVtR_VULdMOkPwrQzBZyJtt5coAZvIaQdk8xH_mk7adBQhtF-zkLZhhRLS2EzIy0gyDtlp0tlPs1NCp6qmA>
X-ME-Proxy-Cause: dmFkZTFKeeaaZZqy1a9JQxDPud/P3E5xoyuHQ4Xjtm+hcmSMQJY8Twq9MQe0hjQGHby/WM
    LTf4oZ4/lU2yez1ZrDwmj5Tecz8T6GDNStTpZpkpKVmalCN+FRofB68dsudyg6t2Gca6t7
    AzPQD3f6pSLFiomlvN17rpu01+LSNSTkMwidEwRDm82GictczVT7AbfHlBPTRYwAtsPDm+
    5SQ0DHc5wM5IuN//asqbS2LxaLcwWwxNBR4HJHdPCK3vsnD6hYvLotsxVubrJbzHDw62ux
    qTr63VBHHhtZ/QThdxeGomiF0pEh6lbyAI01wOYY4Lzx0z7xn1LqgwYnqogyXbzECaIJDh
    C1KuCnEaRAyRTe2PQz8AcSDFfyO9lIo/KzrN6tQzA4rHB6sqnRsDmfa9RiO9CmIFwZ+oyf
    0HmrU0CT2RFqA30+fVBsOY3tZNWLrSKW4rGOgGePsufCeay6A3f8WQ1fjzlK7UkfZ3Qxxw
    Dk0VXB/w/4sJ72gIhbwkugyd4dIY3fVpcti55LC/ucnLuOqd7gClHbqbcpdMSAdXqIjEPg
    MlvJBRlxHWWhx5MjYAWLArbgRvAXh0A1KJzuFoiJPbYBwiI11/B5MtqIV3jcYuIOn3itPS
    A9/R+tg75qVoLY1l/Fsr3OeCRo1qDlYXBImU+fdDgUnInVM05Tbw4jJgouXQ
X-ME-Proxy: <xmx:Nukea-K-LMusbtQid3ZIb4hXquWmwKVXSxTH46iNh70ksB12Js29GQ>
    <xmx:Nukea9DNRRTAVVDeylNQZhPjX5GoMHWAcF9nFajbRL60Ke2yWv_IhA>
    <xmx:Nukea7oC837EG04p2o_22xd3tcMfoMYwxfqFdeFjQkhIcKw4NvYk1A>
    <xmx:NukeawhPNp_6MSz2qu-j-GLh7WMvfqhP0I5h36X2HFeOqZouQUtKiQ>
    <xmx:N-keawIeBLFT84GpAOcORTjLrlR0vxO2amONaKWJHl89V0w9-HDkIFO3>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 13:51:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Omri Sarig <omri.sarig13@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v4] doc: update-index: update options and section
 formatting
In-Reply-To: <20261212191245.89387-1-omri.sarig13@gmail.com> (Omri Sarig's
	message of "Sat, 12 Dec 2026 20:12:45 +0100")
References: <20261122152538.107580-1-omri.sarig13@gmail.com>
	<20261212191245.89387-1-omri.sarig13@gmail.com>
Date: Mon, 14 Dec 2026 03:51:33 +0900
Message-ID: <xmqqik0xj9oq.fsf@gitster.g>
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

Omri Sarig <omri.sarig13@gmail.com> writes:

> Replace [verse] with [synopsis] in the SYNOPSIS block.
>
> Backtick-quote all option terms in the OPTIONS section, and
> convert single-quoted commands and tools in prose to
> backtick form.

The patch also cleans up several other items beyond single-quoted
commands and tools, including double-quoted "git status", function and
system-call names like stat() and lstat(2), literal values like true and
false, configuration variables, environment-var paths, listing-block
delimiters, and the old quoting in the USING ASSUME UNCHANGED BIT
heading.  Mentioning those briefly (for example, "format commands,
functions, configuration variables, paths, and literal values in
backticks, and shorten listing-block delimiters") would make the commit
log match the diff more closely, though the intent is already clear.

> Create links to referred sections, and update the document
> to use the links whenever referring to these sections.
>
> Use "assume unchanged" and "skip-worktree" consistently
> across the document, and always quoted.
>
> Use tabs before option description consistently, never using
> 8 spaces.

"option descriptions" (plural) reads slightly better here, as there are
more than one option description that have been treated with this
improvement.

>  SYNOPSIS
>  --------
> -[verse]
> -'git update-index'
> +[synopsis]
> +git update-index
>  	     [--add] [--remove | --force-remove] [--replace]
>  	     [--refresh] [-q] [--unmerged] [--ignore-missing]
>  	     [(--cacheinfo <mode>,<object>,<file>)...]

Switching from [verse] to [synopsis] and dropping the manual single
quotes around 'git update-index' matches how
Documentation/CodingGuidelines specifies automatic synopsis
typesetting.  Looks good.

> ---info-only::
> +`--info-only`::
>  	Do not create objects in the object database for all
> -	<file> arguments that follow this flag; just insert
> +	_<file>_ arguments that follow this flag; just insert
>  	their object IDs into the index.

Converting standalone <file> to _<file>_ here follows
Documentation/CodingGuidelines.

> @@ -234,15 +236,15 @@ will remove the intended effect of the option.
>  	the configured value will take effect next time the index is
>  	read and this will remove the intended effect of the option.
>  
> -\--::
> +`--`::
>  	Do not interpret any more arguments as options.
>  
> -<file>::
> +`<file>`::
>  	Files to act on.

Dropping the backslash escape on '--' inside backticks is right.  For
the <file> entry below it, using _<file>_ instead of backticks would
match the change to the '--info-only' entry above and is consistent with
Documentation/CodingGuidelines, which discourages backquoted
placeholders even though they render.

> -USING ``ASSUME UNCHANGED'' BIT
> -------------------------------
> +[[USING_ASSUME_UNCHANGED_BIT]]
> +USING ASSUME UNCHANGED BIT
> +--------------------------

Dropping the old double-apostrophe quoting from the heading and fixing
the anchor spelling and underline length (26 dashes) looks clean.

>  The command looks at `core.ignorestat` configuration variable.  See
> -'Using "assume unchanged" bit' section above.
> +<<USING_ASSUME_UNCHANGED_BIT,Using "assume unchanged" bit>> section above.

And the cross-reference here now matches the
[[USING_ASSUME_UNCHANGED_BIT]] anchor above.  When rendered into HTML,
we would not show a link with a typo, which is good ;-)

Overall this looks solid and addresses the feedback from v3 cleanly.
Thanks.
