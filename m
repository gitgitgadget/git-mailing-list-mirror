Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196897;
	b=bp+JoC6apcvAZQKg4fIDAJjGJw/lpGP3wUrKlDao4qIbHW1AZkwZV0mDgANnH7utPM9v
	 RJZyc3bVFI2H3ntMGWkxNIl8i5ivxEqZAK2mM1ZhO2485p9zod4gulXGdWg14Ntnp302I
	 w4X2a2l8c6TFH6FAYZE9QZxx/SmnFbzO+0WbJsHTX/YzHZeCDM+/C9FOJtb8T6holCBZO
	 UgG/uk9ehYo4w3n1LHVXQLq+b5jTIk3og1Fo7CJx7mzWd3RJiemihVGK9lUZiUdC+flQu
	 oSnsKkshUJdV7LzJUZaiIcNC8HaUFxgWH5WGaCZe1MuUKWigQxk/8Yr7uRb/DkQJKgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=/bQ5obZDV15RgU2/TOpK84ohDaakKN9I2MbkFgtusqA=;
	b=CDfpGsoEWEUKL2hjYndFhxUwP6vWow6Vv7ChR0QnMqEoCUeTDQyYcugvFsyWL1cZ+Yhf
	 PrajdjyW1QNydWiKhNsbPoPOKqLABWnRJYFOa4xZFCIeCm2jxprZHXIQri9C7pb/yUOJe
	 O4bJeylxrQu46XRDzE+LidIkAdG2ac7LLb178Phq3N00JPCZyIHlEQSODMSm6N/PrDXDR
	 XqUhhpBlJql+F61tBWEiNxyZtrBhi7BQA9gVj47X0j4fI+vEKYROpXFvy9pSquEAIExMb
	 fyjOK8kjGs4m2alhxp/h687ivyM8TyeYlVKL+Lfv5PcMCrFw/HaEPLagJlUsXLTmExg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=YVkq9W07;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D8LlVrHA;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EB7606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 21:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=YVkq9W07;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D8LlVrHA
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 457231D00233
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 16:21:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Sun, 13 Dec 2026 16:21:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797196894; x=1797283294; bh=/bQ5obZDV1
	5RgU2/TOpK84ohDaakKN9I2MbkFgtusqA=; b=YVkq9W07W7WzUFaUNH/8nNSyEQ
	w5klGGtUz3x3q+RKTwTzU3TCiAQTJSSBh/t9HPWptg+Ln8X8Cb3yzJSXLIlGFbI8
	mKeyl2ceQ1GS1H7kPpBz7z5g0Yoaflxh4yQ78VbFvhZy9FRBii4TMUxT0WefD+ip
	rROhZnaYxHScQWYA2FxSodmRv0qBHb/Qm9VQBa+8aIUyEZ48sSVepXQsxgzQMqQD
	a78OP30p0VWTVJlhBmg+TJ3wJKGHb2jFIC/rNOYZuLenl1pR60ARDfGlWrTvIK4s
	90aDmrYflvV4zpCSLTluSvY86HPi0C9OI7zUfPY4G+aDIlwW7apYpNq+8Gfg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797196894; x=1797283294; bh=/bQ5obZDV15RgU2/TOpK84ohDaakKN9I2Mb
	kFgtusqA=; b=D8LlVrHAFFbciBzPWu5Hx3465E7/TpsGGP3WF5xOWRRiPMX4Yxg
	sT/Ra+2H4HXSCVDesBoufn/lMMEz9E7C9/UPNClWSpBYOJ81unbr6pZqPzfd70TS
	pOm5bN9yYhuHJMMdt/YbIZcH5mkwB0ic0gmKJT0UVO0tJey32l9/JOOoGvYmBNTR
	aYWS7EAOsULTIVQLyTyLdSaxPVQSf6dW/9h+7iHF+o3ACpQLJtpGH8n5ewDVOBXy
	/LulYsL2BMxvQq2hjTGc4bfSLCUbz54drhtnRuIOvi2f35fWqz4ia6GWP6ReA9N/
	u2qAhRFhZ2tqDSBEG3rXWazJQWtgcg9vOnA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797196894; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:gJIl4IacK+R8ZBfnCKWleTxJ5fOgXLLdFo1l2TJQBYA2TpD
	faO6R+KLgW05UzEMyaP8FecwPddsnsrvuhAJI89z/pKirXZZAXFHve3J0llQduHJ
	4yX7AdCiS3q9Gd0PcAIt73Gs9cxpqwwQSnLBqEe4emtGhyKB7AsuXg7H9ICbi+QR
	8oezUsJM9f8V9URjo9fkCWrS7E4srsrJs40XP5a8NeW+lUrz6/yW5ifrE/v+jxbk
	80zac5JOmTuSWmXQv6zDCcDlzmSWyOnNgqnAoaa+So7B3ase8uDWxr6KeRtVMWkY
	5leyWTGkTLfjVnxALzMYH3HUVPfUnvKv+6JMs4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ZACO19fUWVgW1oyWCCMSWTsvnjiRESWy7n8xULOhhFA=:SfZe8q4vJc7N62LJdCRPcxfUqH4SRDx8lFc/jpyrWP0=;
X-ME-Sender: <xms:XgwfazRdQZ3htEfGaAomzbcnRdJScPKhAXXFSjrdkpH7QLWRDCMVjg>
    <xme:Xgwfa7pNrs21OidiNyHel2-CQc2tpyPZAORJ45h1R8CrTVV-hrctOJQ9cyFqXkAnf
    Kscs2vj2LlTfemTYB8vyWVbLkiyH76URgIiqS-TDejcYloaO462LQ>
X-ME-Received: <xmr:XgwfaxLHlsN6rnXJA6MM_uIUWC-8cJVOPCVXoK1FhOqv2PpOOQHXUD_aMT9TFo9TRPhZZ4SI0RrewzJi40KYzVuUJjdAjUePBw>
X-ME-Proxy-Cause: dmFkZTFuV+tu4J1ojVTNHMoovGVCPwO1lbabDtHZlLVq4Vh7q8NSd4a+vryR5+JOyr09dw
    CGlE8jt8TpFkpoiAImLy5OzeyASrKLaW/2ArBdEwBxbK/sTospfw9RgrOGDbxh2t+AVz4g
    yZK+2xM/aFT6fOCQ58iUFUQXeQI+hdqWElTbSkrqn+V77NeChSMV0qLwYpA7agZim5aSjM
    RdWdxhDD7D2X/+xrmoUrFEV1aY3B+61VipxcEULdoZJWMRL5xmSrOmZIur7Iq4T9Pc660X
    plid7zRo/o/Qzw2KlzRGgvFWh1ndmc7GO8tOGzkKHYoUGRcbvAJCaDdIVBrlcO1COSSLqR
    4rfwy/rJJxI3WWdIghjS5YnZ3ZiyOe3hbkIm/jvy4ArGJNrDIqteACBEpMUw7yVI7ZAP7L
    o2voxzZ6I/gwcyf00qtZicwEBKT5mF1w9+fvCevzOLmniZBjoJiNqkius36kpj/gGFuGUj
    sNE5JyCfBf94Fd48zP6PQmxaz7/oNBnovj0wsy2VW+kCWfBc0LYKC1tsoW5DHnTqBuwTx6
    xNSAY/SxDFqkcxxZ2TN69N8Bf+iKqI3EZBZ88djFg53ggMSF+iYUKtOOjfsZ01oYnFqQCk
    gukM99zHKD6offICZ4rbi6FReM14EGzZYwFpXm/trN8PnY7XilO4eveh9Rcg
X-ME-Proxy: <xmx:Xgwfa-oYRmQRnt0OE8g0wUOdP6xbDbkVFfQ_2lCbymWXUXSezXi1cw>
    <xmx:Xgwfa5yUCMXcZzHgeaMTnSt5deEkzCyGjvOJBhulnjsvnU6ieQUH_Q>
    <xmx:XgwfayPI9-UABnvrprRSzt-OijiOIPQCWrQ5SE06iBcLC8VxDI--kg>
    <xmx:Xgwfa-7wzLiQ1qFsREGFwfgZL_MqFbpb8ZCpDA5bONe23p0IV-u1uQ>
    <xmx:Xgwfa54De6sptSj0TogBzZ6E8dXqt8Tov1QDNLSxYDFQ_Q2_H0VBwAW2>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 16:21:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>
Subject: Re: [PATCH v2 2/2] submodule add: reject "." as submodule name
In-Reply-To: <CAF5D8-tmo4RtqEQe9+bcZxQqSrgcoaeHEjBzggkuif65++rg_w@mail.gmail.com>
	(Yoichi NAKAYAMA's message of "Sat, 12 Dec 2026 10:38:00 +0900")
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
	<57be79b11349aab385eac8e6d8762d017cffe763.1796939511.git.gitgitgadget@gmail.com>
	<xmqqpkv8fps4.fsf@gitster.g> <xmqqh5gkfotk.fsf@gitster.g>
	<xmqqcxr8fffs.fsf@gitster.g>
	<CAF5D8-tmo4RtqEQe9+bcZxQqSrgcoaeHEjBzggkuif65++rg_w@mail.gmail.com>
Date: Mon, 14 Dec 2026 06:21:33 +0900
Message-ID: <xmqqa4m8khb6.fsf@gitster.g>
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

Yoichi NAKAYAMA <yoichi.nakayama@gmail.com> writes:

> In both cases, `validate_submodule_git_dir()` is called beforehand. Therefore,
> if `submodulePathConfig` is not enabled, it would be appropriate to trigger an
> error within `validate_submodule_legacy_git_dir()`, which is called
> from that function.

True.

The error message may be specific for the original purpose of that
function, which to catch 'hippo' vs 'hippo/hook', and in that context
saying that 'hippo/hook' is contained within 'hippo' would be perfectly
sensible, but for the purpose of rejecting other types of problematic
"names" like "." (and do we have similar issues with names that have a
"./", or "../" in it in general?), different messages may surely be more
appropriate.

The idea and the goal is to ensure that the <name> can be used as a name
of a directory that hang under .git/modules, so that different
submodules have their own area in there.  We may be able to come up with
a phrase to encourage the use of submodule.<name>.gitdir that is common
to 'hippo', 'hippo/hook', and '.', but use of a single error message is
not our goal.  Giving a useful error message is.

> After thinking it over, I've decided not to pursue this change.
>
> When `extensions.submodulePathConfig` is disabled, rejecting "." in
> `validate_submodule_legacy_git_dir()` would produce a misleading error message.

Of course.  It is expected, if we go this route, that '.' and
'hippo/hook' may have to use different messages, and we would want to
give an appropriate message when the user gave us '.'.

> Rejecting "." in `check_submodule_name()` (as in v1 and v2) would also prevent
> users from working around the issue by explicitly configuring
> `submodule...gitdir`.

Also changing check_submodule_name() to return an error cascades into
its other callers.  fsck_gitmodules_fn() raises FSCK_MSG_GITMODULES_NAME
(an ERROR by default).  name_and_item_from_var() ignores that entry with
a warning.  As a result, "git fsck" and transfer.fsckObjects=true would
reject historical repositories that passed before this patch, and
commands like "git submodule status" stop recognizing that submodule.

So I think validate_submodule_legacy_git_dir() would be a better place
to look for ".", "..", and the like, but I agree there are more things
we need to worry about.
