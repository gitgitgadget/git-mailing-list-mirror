Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983809;
	b=mqD7Dr1eeJulID3gp5EAR/olmmA4Gxrc/7JY240BHXhqQ2EbpF1ikOkVDBm5VX5VUY2v
	 yGBYcwxLK1JBakjVQgGIPWcF1vObPlS4IjqsajsWeTfVGhNzlfk00vDwKrprE8PgV7zPz
	 w7phendgPziW6dbOg9ZDoSq46llS/Aw7gHnuF/lxSeX5K3caFtnanrawEg1i375/hAzXV
	 G/zFA4IJ4tl5jR8ySnNUkhxash13EvF9X01G4N3yRZvfPrBD0/XncPBLNQ+65H+8skODn
	 yniMrmGxNsw5+hTGu5NqubCAZi46DT/905IzuVC8NBTab6hGCNAaUA3vUfEP6q7rMkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983809;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=jZ9ybpE3EEuflPedVTK00UrZ/pLRF2uTJp4Vf/Myozw=;
	b=O7BSoIGb/cYGO0JmFnLrXndcuFQKbyG5vrqCQ6xtPZzNPCz9bjXPKYbL9/hz5GoD51xJ
	 EovqEKvgLnMmPhnuEl5jlHWy3vh9xRUUFj6/xR6n5oisHPuRxDX9pU/PTK6EL5sbom4Vl
	 FQ2T57hVAFuhHeOEHrtOCnDGhg+CON04dHzV6hfpzTTITO3f9gcW6FW9qyvJZCos2IFhk
	 lnqpfSeW3CmtKGy6YO6/LHIYMyeMHLKI1TTHd+AvlJsYnIttbIMoLn8lJ77nAjkxAtize
	 5NOgcA65L728Xp2Tpfm1gKNCd4xB4EeFBboVFWRE7N1I/jIE+2YtTNM9+/eLVrTOqmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TvmWYD5G;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="GHyEd+/8";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0219606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0219606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TvmWYD5G;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GHyEd+/8
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 1273E1D002F5
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 18:56:48 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 18:56:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797983807; x=1798070207; bh=jZ9ybpE3EE
	uflPedVTK00UrZ/pLRF2uTJp4Vf/Myozw=; b=TvmWYD5Gh6KTmDtnDKLaHP0t6u
	IAvSN1XwhI2mKri398sDMfvElw6eQSfienWjYpA+FkLcsWppLHQf19LQ7FSBcwF8
	3+BsJRAcGfwOMHaTH7bD75twfeGr4qmkO/vKmbuIE3IVDW2NoX8HSGMlVZTh/ZN2
	xgkac4Kr95sJYv0m2Li5mjiuFaCVqkhQUy4dM3SslkufHjcSVaP8sKPOJ7lv8Rtp
	Th+0xoe2ZN7XQ1mgYxt2XF1+/INsbA+dmwwIs+bEH1byv/vqjGUWCoiKzD8CceFi
	I3h+DqqCcTqWbU5I4Ekcj22fO6yYLtzp6RqOciZ9lFeDEc3g8Ii+nreGeOJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797983807; x=1798070207; bh=jZ9ybpE3EEuflPedVTK00UrZ/pLRF2uTJp4
	Vf/Myozw=; b=GHyEd+/80jOe6W1RCtMY6Ef/WTQFGexOUL/T+RAJbnqX2qk+1Y5
	lcaNVtIlbfY3SaHEQxK9ioN2fxWYX+JCScG2FU9eppzNHjRgIm9ecDyVVFUKSUTV
	eZPhn0RNRN0VZSx7i37LobpzWers0lKoiJKHFby2KCtn9tHpqfya873++CrslWys
	3NEgUXsOQFRq30GuZlLC3TwvvwO5nTBxCwFp/ridN//svl0nc4WxCi85n1iWeRnt
	FTFVTdS/XATwcMky2JfM+lKtdyISxDKwJH8A1yGRdjgGfuRudfxQGFOGgjP3LkiH
	Qr9EdrEYnr1QpSQet6jFGZcnR7mIvUuuEDg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797983807; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TwvMwAqRNeTILvdB4rZ59NmuBQIYYbzJZHcJB9EzuO8O4pg
	fmuQQUXS8SGC74HyseJjBuzqevUSE6C32QZ5iABpIcoEHZ0bf4kiU0AYPezT+AU4
	ld5jSjQE+jTaCoNPcnpGAN8ZF/69uSxTQrdSObLEhLES+XUrKnsyrFVwlStQjGIA
	Gz2j7I3jnZrk7EXV/OV3+f8asj2Hf3VyLBiJnzdDb5sMOsNDR9xd+qzHfBOwxXpR
	PuPHkaWp3sg/ibUjFZFcumNq4dxZ4VokVFms0QbFQNobktj2mTrM4/VMn048MO46
	COlYwW2oZnHA5yEvfb8BBpE/Oqiy3xoddHMbd5w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:p0bON805mozuUj76JE/zaJp8mNR+7Sf0J+YxSYhdkIw=:q7959g6WL7MNT3yT0SJo7VVXIbzeZAlJruSl3j/f/os=;
X-ME-Sender: <xms:Pw4ra_iuAgY1LZN6OjLBbLJbdWFWLHpqel8FqFO7xrlH8d0hDxdOig>
    <xme:Pw4razdHyQbYm2TKL0wcKEJnXMQu_fHZh9GZNAf0tYFl9IATNnsQewEXjYCMeAAAu
    UC76q3_iJprOgOvddvBlgWqg_Fd6M4ImaudW7e8Y1i5hRcA9XHZAA>
X-ME-Received: <xmr:Pw4ra8fE4EbDbkAv3n9i2jCWhDPzVcr3VjAw_dqjl1LOOobfB6cCigt5on1PtpYvXcpk1nxiW2XK98PHFUpvm98ox3sYG1W99g>
X-ME-Proxy-Cause: dmFkZTEBWVGoxR6CQcirxS0rsRJQWh6NNblssSo053JAOR3mC+9pjZIXYYP69rLLAaZHTt
    vOGsY5vzTGBkRkpgQmlx3AY4seZVXDVj1upc9jtNHQDerv7t+WgO26AdsS4SEnufKUHXiC
    AFb/Slw4E+Imb8mI/G0uYwJn8ac3EiJpaDvoJ/pbqVnEWoe+YzRwRZg8MC5FEtKQWQrpJL
    DR16iFZYHfjpP6EXINX6LkduCKmFUNyvW+OkvESY8gZB4UDMW5Gxr1p8VSfcHVUkatWpba
    ljcBl35ly+jMOrqrDdiSpCZ5XlHfc5P7xX8o4Cqkz4C5H2fUYXX9VcPuqfCyyzqvPkwkSY
    kcw0iVTEVnA6agrSDe2WF1/jdZq8sGIYRSysZ61p5jVvdnN1yhCHQlFaxElDDkdNFaAFnk
    yup8Gn8q1Li+aQOBZc4KdSTmbS1RXy2DVtGeUri+8lr++FHGHhGFWvI6GSkBHi19BUHpby
    xulnib1fEQ/SDYvOhadMd/EqBC2zr7Tv8lvBuzgQhAykcOhran6gL1p61tb5+H+w4G1BVn
    6h4tmUSvTLslerOqvnxCZ9JlYz2O+273Rsp08GQEmNhI6tcQKZIWLsnQ6tW9B49aFN+L7V
    BrKp+K3SR7cviLSr73l/0LL+/eDXz6P/24PDAAr3vIPycBPMMbLWd8+Vv1Qw
X-ME-Proxy: <xmx:Pw4ra18WvQCKo4eviIVrQkXt4uMWHnyX9wrkrX_6M1gArPaOc3QbDw>
    <xmx:Pw4rawlckZ5PHZkAu3yxDW_ezinVd8uYRiA3vaZvJfK5YWRUqikJxQ>
    <xmx:Pw4ra__Gcc0L5oJAXzlduslbG2KP842jRHJi_sKsAmL9FhfOlY1Shg>
    <xmx:Pw4ra2neIbW5UsKTHxlFSeihGTHR1B5Q9cGluk5BDcbzImPDMpUX_A>
    <xmx:Pw4razd8DN9vcIs5wUVOrAYlY6KBMzvT4upwYlWwIFXTSjGZrJyiEUyE>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 18:56:47 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH RESEND v2 1/2] ls-files: use the advice API for
 --error-unmatch
In-Reply-To: <xmqqzetwrhzy.fsf@gitster.g> (Junio C. Hamano's message of "Wed,
	23 Dec 2026 08:52:01 +0900")
References: <CAFsHQ-aCKKgwamS4mUhAf29syWXS79VU7HGj8ppy5FZ+uqSYCQ@mail.gmail.com>
	<xmqqzetwrhzy.fsf@gitster.g>
Date: Wed, 23 Dec 2026 08:56:46 +0900
Message-ID: <xmqqpkusrhs1.fsf@gitster.g>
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

> When a pathspec fails to match, "git ls-files --error-unmatch" prints
> a hint directly to stderr, even with "git --no-advice".
>
> Use advice_enabled() and advise() to give the hint the usual prefix
> and let callers turn it off with advice.lsFilesErrorUnmatch or the
> global advice controls. Keep the error and exit status unchanged.

Making the "--error-unmatch" hint honor "--no-advice" and an individual
advice configuration key is a welcome cleanup.

> diff --git a/Documentation/config/advice.adoc b/Documentation/config/advice.adoc
> index 81f80a9274..da6e19a9d1 100644
> --- a/Documentation/config/advice.adoc
> +++ b/Documentation/config/advice.adoc
> @@ -66,6 +66,9 @@ all advice messages.
>  		Shown when the user's information is guessed from the
>  		system username and domain name, to tell the user how to
>  		set their identity configuration.
> +	lsFilesErrorUnmatch::
> +		Shown when a pathspec given to `git ls-files --error-unmatch`
> +		does not match any of the selected files.

OK, located at the right place in an alphabetically sorted list.  Good.

>  	mergeConflict::
>  		Shown when various commands stop because of conflicts.
>  	nestedTag::
> diff --git a/advice.c b/advice.c
> index 63bf8b0c5f..271bec7b71 100644
> --- a/advice.c
> +++ b/advice.c
> @@ -60,6 +60,7 @@ static struct {
>  	[ADVICE_GRAFT_FILE_DEPRECATED]			= { "graftFileDeprecated" },
>  	[ADVICE_IGNORED_HOOK]				= { "ignoredHook" },
>  	[ADVICE_IMPLICIT_IDENTITY]			= { "implicitIdentity" },
> +	[ADVICE_LS_FILES_ERROR_UNMATCH]			= { "lsFilesErrorUnmatch" },
>  	[ADVICE_MERGE_CONFLICT]				= { "mergeConflict" },
>  	[ADVICE_NESTED_TAG]				= { "nestedTag" },
>  	[ADVICE_OBJECT_NAME_WARNING]			= { "objectNameWarning" },

Ditto.

> diff --git a/advice.h b/advice.h
> index 66f6cd6a77..7932be1832 100644
> --- a/advice.h
> +++ b/advice.h
> @@ -27,6 +27,7 @@ enum advice_type {
>  	ADVICE_GRAFT_FILE_DEPRECATED,
>  	ADVICE_IGNORED_HOOK,
>  	ADVICE_IMPLICIT_IDENTITY,
> +	ADVICE_LS_FILES_ERROR_UNMATCH,
>  	ADVICE_MERGE_CONFLICT,
>  	ADVICE_NESTED_TAG,
>  	ADVICE_OBJECT_NAME_WARNING,

Ditto.

> diff --git a/builtin/ls-files.c b/builtin/ls-files.c
> index b044520f9e..1732a8a2a3 100644
> --- a/builtin/ls-files.c
> +++ b/builtin/ls-files.c
> @@ -9,6 +9,7 @@
>  #define DISABLE_SIGN_COMPARE_WARNINGS
>  
>  #include "builtin.h"
> +#include "advice.h"
>  #include "config.h"
>  #include "convert.h"
>  #include "environment.h"
> @@ -780,7 +781,8 @@ int cmd_ls_files(int argc,
>  		show_ru_info(repo, repo->index);
>  
>  	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
> -		fprintf(stderr, "Did you forget to 'git add'?\n");
> +		if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
> +			advise(_("Did you forget to 'git add'?"));
>  		ret = 1;
>  	}

Obvious, simple, and clean.  Good.

