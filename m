Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576763;
	b=AJq15yLYMq1V2sLiK4kJn1B1zMGwIXzv+InbpH981uLUUDk8ydiLO2w7fm9jfhBmmxRU
	 MHwOta7Pyae0M9TBQWtn7i5o62n3QSFwGC/9R0CnrhWi4oKn+B0WmcIKVV+tRJbce4NUk
	 kaG1DSw0z09NYdwFfmX1W3FadvbDp9WGUDyocJ4vjeoX5rouSxI2VBRBdCgEFapGOcYPV
	 GIKKQfNRPl5cxsHlSAhFAtJQ7/M0n9rBlvPdFUkDT9Q0IL0k2qmugGDlgt+CNKai7ZAAk
	 23yx9r7EpJ38N5ZCdEqiaju6tc8q1eHoPbKb1N1Jh1i3Rpa6spyHsS3198fusrE/OzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576763;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=xXOhs6CKRHhXzC4w0eEkm9N8+Q978rkQijS2r3gQLbo=;
	b=HI/le6iXCWvLrtnyNc9ftRrB7TgJ2c6tVPAaXrbC47XGf5tIuT822q7HYUFO0fFwK6tk
	 Kt5sJaaduawab+y1H9cgVKLAaCBxycRAyiu+TrQqt6TmiuOfY3czErLx7AFwQsaZjSmQg
	 ALZg+e7KYDAXIOtmCByJJx89c1wX/koCE7gQ7szPYYDNDT9wrwkDUoTx/sjn27DLOEfb6
	 7CAMcoRnr7Ud9Bl0hbKmFDdUnCmJFsZerh12X2FN0gxrAHKNyU/sdrrCr1JTByEeDViza
	 cQ+J+R4OSh3+cXmSXpiz0rjzb/jdEzdAO9uQv05+ZlWr8XWzcF3DviMm0sbp8pNRk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RwPCCwjq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rb0vA11S;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B30C606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 06:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B30C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RwPCCwjq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rb0vA11S
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 91F4E1D00095
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 01:52:42 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Fri, 18 Dec 2026 01:52:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797576762; x=1797663162; bh=xXOhs6CKRH
	hXzC4w0eEkm9N8+Q978rkQijS2r3gQLbo=; b=RwPCCwjqaAfou9uGkjFfcHZ7tt
	BLLVkIh4z5IefRlwJP0yGjjwVVQhwUEfdTGYgb8lOby9Jo6Oc2kW+TxDu69C8sSG
	evrj/LdsDki/VYJLBISrSLz+dEPXE7Qn8h8BLmW4IGvp2lLG/Y/r6fBMvUR0mbXg
	j79hddtYxfCS+9vBMW+3a1mKWToJRaRt8lqgHL4aj4BS7gVDIIZyFqGELy0j9u5A
	K+U9LNbbf03kxkCSFTkVWVG8HgNUzUsWVk8HIKB9gCu3XGHoJF7O+DusS8+0VDJU
	LjH1jLQ8mNul8v2KslHfvNvsLFDbncAfXmdaVH/K/h1P+h3P05IL36On8zow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797576762; x=1797663162; bh=xXOhs6CKRHhXzC4w0eEkm9N8+Q978rkQijS
	2r3gQLbo=; b=rb0vA11Sw50qLc8TWC1r831vYxs3LgpUzl9Z7tc+lEEVsR5dR4u
	aSXS2SNJg8XHxedZt+GLNPkIMFwk4uRhHZkOXdPiEqa3JAy5kXhtaSKSDx06X+l5
	aducDuxVAu6x6ZOg3tWmPcR/pWkcLWUN3MJnV+YkzY+NMKn7sog5slQm2DPU8sAI
	ctqq+3VO3E8YGSGJyQMpUT4RApu9UkikIoUpuKDR2jFP8I5vJ99GVr7wpDaL2XM6
	WH0d6ndOocXEhQi/Qgv5KPlKrYwn1wHZRq8odh91fqkpYlA/UjjvNB3h9TowaArD
	tDTvameI7yGO3jtGZ17yAHOlE4GEO+QsKlA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797576762; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Q/P0oSEPAWbguUm6bBRVwNCMGSsCpYWZKiAjF/rGB3lrzAh
	kXXgVSzY0OZlZ+O1NFXFdTDQLMQ3Zuzettlck7PCeMraiK6Xz+EMo6ypufzZ1KCU
	9G7uiCKDyGr24HRhKdIL/RE35k6y98w5D9x0ZLp2hg0yZLWuPT0gtVAG+LaWiIx6
	athesrQ0iB7DTnD3p5byXEP/3Oa4nzk40FeX3LJrCD8j+ch1L+6uJlX2mStWJpM5
	AbdA9ieqZsO2r0a9Lq7l+By04zQJPwvM1ntSU9UXFsWAgZy3HttBs0FnVP61Ra/s
	x0kt2TC5fqvO/1kErk/3ebwbIzn2GBjQdEBCxnw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:D2QHNKmgOFkV1TT4Ch+aBrwHOGBJX1rfvqx5VACiS3A=:hiAvg9SMr4nkzgFJuEfBOx/dr6QA/eMRjKgHRMDfCLE=;
X-ME-Sender: <xms:Otgka4kiNA2aBbAPXiIMTGzaG7NJnpZR_aIDA_MIOVevkf7Bgk0S7Q>
    <xme:Otgka7gL9xEjyPahuFckKX0sqQ0wdH8AsUl87gndCo72agKz1KVH6fEuPVkhkipez
    qD76titvtwMzk6r0R1CFxAN5o6q2T21jDg25BNKGG6MG1RvG3Xm7Q>
X-ME-Received: <xmr:OtgkaweoGkHP-XaT1dailf4rw0j4VBTPR0jX4FUn7zF3II7Sgtu22CC_ydgkLeOCN6KsTZ6mockUNMNyQ-96A3JVRrYhDoMt1w>
X-ME-Proxy-Cause: dmFkZTErN6Z8T8/w6c0omKfGxt9RPaLPswEPgm8WGzPIyz4ZWAA/Arqjr3DH4OmQ6O1d+0
    AzBGRCSN+vQonMpmFUcw/EHlTTEfSPv/jOEaBM9pP319SFBhbrw6nxT8Ao0Y6HjrjJ5tMb
    VZ0qOzR7kJErAeyEDz4Zx/B4H6LqRUb612nOv+Hj7WI8l0hC53DwyCAXaWjTlG4kb04yzM
    jRuWAUBmYfVWiaAfnAoS5g/We9eF1QSNBo3J1i5mNmLUWq84WmYCSOGP1Jdrxn2vqn4npp
    jbMNjVJuEgFRELV2k6/1X3AGFnwySaRneWdxZdEtODOo5YRTsWnpoqBK6EeQEv2JkxgPUv
    yuM9zXX7Pp3KkfZJ1sBPnPPxsNRRQ+xAMrSXx8qaYb+LLV9BZqaLj+CMKpMqrsMRzrHzTW
    MOfUGlmaKCC2NLyuQ7hJiNZSVq7DXGEIVw/YZoqoPGaql23auJbXCxJl2mOYipl7binAEf
    8cXj3IdbO2d3XfRBb1ECHvMX9LyE3yOEH6+1SvLSjU8YU26rJwThAg+yaE6ZBj3WMCWtEF
    WHJhbYdYKHZvr4jD+CNsMT8XWGLT892vG9ZmmoRCUQbXSstfF67keLO2tIfnbI6vLMs8Xj
    XPB263tq1yR26itlqkw3qejvDO6OtUKRSxCgrScT3nEoHbeCgaSJrQVOz4VQ
X-ME-Proxy: <xmx:Otgka7hEsYdGeROOSjmZBl9VfisghW9P1xjl-0nZittJsWEu3HSP-w>
    <xmx:Otgka4xhTVp5iLTYfsaaWYIFoO14obrsWpm26Q6oqTlRzZO-BkU6Gw>
    <xmx:Otgka3Nv1txQXAYYVEG0_ftdAne--j9nLNxPdnOpygMS66gFTmLG5w>
    <xmx:Otgka5U8ezUCqGotgCJRGSxhfbhpvHSnm7s3g4Wo5wer0Yg-euE3SQ>
    <xmx:Otgka4irEzq2LHj-o0fIkKQPIyP--pPjCZL5WahPTr_uAGagjhQaQYbe>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 01:52:41 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Alessio
 Attilio <aattilio@ik.me>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH] config: allow inline conditional values
In-Reply-To: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com> (Alessio
	Attilio via GitGitGadget's message of "Thu, 17 Dec 2026 18:46:01
	+0000")
References: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 15:52:40 +0900
Message-ID: <xmqqv74rqdvr.fsf@gitster.g>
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

> From: Alessio Attilio <aattilio@ik.me>
>
> Keep project identity rules and values inside gitconfig itself.
>
> Today, includeIf selects repositories by directory and remote URL,
> but loads matching values from another file.

The above is highly misleading.

What relevance do "project identity rules" have to this patch?  Is the
new mechanism introduced usable only to set project identity rules and
no other configuration variables?

What is the point of mentioning "directory and remote URL" here?  The
includeIf conditions are not limited to them, and unless this patch is
about extending the variety of conditions, why would we need to read
words about what you are not changing or the patch is not depending on?

Why is this proposed log message filled with so many meaningless words?
They may not individually say anything incorrect, but they sound more
like a random and incoherent collection of words than an explanation or
a statement that was designed to convey some meaning.




And why is it "but" and not "and" in "but loads ... from another file"?

> This makes gitconfig
> a wrapper around per-project configuration stored elsewhere on disk.

Being able to include the same contents stored in another file by
multiple "includeIf" sections is a _feature_.  If you write them inline
under one condition, you cannot share them under multiple conditions
without copying and pasting, which anybody sane would want to avoid.

> Let includeIf assign a fully qualified variable inline at the
> condition's position in the config stream, preserving the existing
> matching rules and the existing last-config-wins ordering semantics.

In addition, the new configuration var=value parser seems to be utterly
buggy.  Quoted subsection names containing '=' (such as config =
branch.\"foo=bar\".remote=upstream) retain literal " characters after
git_config_parse_key(), producing branch."foo=bar".remote instead of
branch.foo=bar.remote.  I did not check but does it allow you to express
the valueless truth?

Real Git lookups (git config --get branch.foo=bar.remote,
remote.c:handle_config()) fail to match it, and the new tests only pass
by querying "branch.\"foo=bar\".remote" with literal quotes.

Also, subsections containing an odd number of literal " characters
(e.g., branch.a\"b.remote) are rejected as unbalanced.

Why do we want to replace the file inclusion mechanism that is working
perfectly well and that is more powerful by allowing inclusion in
multiple places without repetition than this new mechanism being
proposed, which adds handcrafted parsing that is buggy?

It is not like this allows "last one wins" location, either.  The
contents of the included file would be seen at the same location as
these "config = var=val" entries are seen, no?

Please do not add a handcrafted buggy configuration parser (or any
parser for that matter) for things we already have a perfectly
well-working mechanism for.

