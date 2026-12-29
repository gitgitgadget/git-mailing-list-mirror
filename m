Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505125;
	b=ILQTM5Vy8nOTe8dsuHcUsr0MPJvuZj/5CHj0G/XIeWbenFj1xYgf1u72A5oVMSIcr9b8
	 eQE5u1x75t2Awf8YIHV3x6XMHva24kHvNfyeQ0SlQ0bP9StGPMqnBhuv37WcZnq7Vyaqp
	 fnqZs2KOVFCZP74rpVqFxr5e3qg23pEWHipmfBr8Q04dFf4+nfbumMrXYmzunLNSS/bML
	 9OaVBNDaycdzhBT9h39pX5uHDvK7lSF6m9suLu9yKfXeUAhDuuIxKHNlxQD9LDlQMlEnJ
	 NXXW59Ga/PcXe4NZS0oPDs3tx+m9TJvrNS3toFwlp/Z4jJ+VAq8kJVFsG9OOELJ+d6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505125;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=RYwdYaYjJI2OhPn6Z6XNdk1/T0Tx1i4oK1KvwRXhX+8=;
	b=oxBqznWWeq3kSWC3L+AHmDgVF1tXqbWWijrZT0XxJuJyc8hS43anRPKG+zVrZwzhjBiQ
	 k4c0EQ3WPuLdaMGEVAvKXK1Z1BfDWCPeYCll3nzcQKnQCnuPI7QB4cjJZ49JM9LF/B/J/
	 OGjmZFGRd2uRU4jso+6rVl4s/u0w1PSjXsQJ6K09U4jyN3gYjWTWk18YX6IsYfaWzoMbT
	 TJcXvG4Iu6ucUeklwHLonsDyRysiywFNsfPXGrpZJ8xEJISdyScGXB/V3iidK34FniCBJ
	 9zAovX6T0V5t0leZiLnBF85CQM/2w16qImFe/qKGf5RMRLoWmhuk1hwiokw8the07Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mr8F1XAX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2pQ+5Mgw;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D623A606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 00:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D623A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mr8F1XAX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2pQ+5Mgw
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 22FAEEC04B4
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 19:45:24 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 28 Dec 2026 19:45:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798505124; x=1798591524; bh=RYwdYaYjJI
	2OhPn6Z6XNdk1/T0Tx1i4oK1KvwRXhX+8=; b=mr8F1XAX9BO6od6F5ThOTRSpdh
	Kz0oD7sIHNsjcwKU/J+JFaXBazTQHQ7H9KyLM8l6nLwK2YgT494Sq+IhlN16u7aM
	KIq1vUGdg+pTV8RNCHETtnVsThEYC487xHExVMkDT3gR+qyeyt4B5q8m994T2KPy
	3el0CejN6K5WMZKAskm9CEB1nyBwmpnT85sithLybpU1IHYvBMC8G5N44lD5BWOm
	O979ZI+On5DYahpQdB5oq56daj2QSNObWeOV8Y0RMT1xlzIA/uGn9PSlycBg6Jwe
	iEZMzVvcMFvYFwtENc+OeidA+RYljpCCSs+Wk9m6wQdr9Jxf0cD4TkUSqMaQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798505124; x=1798591524; bh=RYwdYaYjJI2OhPn6Z6XNdk1/T0Tx1i4oK1K
	vwRXhX+8=; b=2pQ+5MgwouoZ2DA3U2JnHtPDsdYaeYxLYBx8X/Kvo/h06fWB5W/
	OVssRlNAhVJ3dlOZwtw79TtkF0SNBDkCkNPJSpn6j/51svGCWMeF+pY6w3t4OXkM
	BV2p2UJyiItc8lm+9LDKexFaGhKPB9nndYbH0Y/KckbxY8smVYyX3ejMszSkJvDt
	042YW85hSfTkb+5+IokHcJSfXSOKXS3sprcCq4CjwiXmkn2VeXvm7Viu2tlyt4Zp
	cYbGCTrsMKMgkINHQShfsEC0frt2PD7PkqIUA9hsL+qNMqHVUb3rVLlmpLt0tvmP
	RaYpcmbcckIjUz+JhA0nHHWh10ZtQdB5Ztg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798505124; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:I8siX2iQte8izE6MbBuuLl8vsJfaGw24Cw0iGRB5UaG2Ozg
	yeRvEFGu8Wl+uR3IxuRMUNkbfdE1c7Tdn34Ih0GBoGNzPdnatEy8muVHCX2Qx3Ak
	/p2quhhc1eUlV/X1Q1yYIVGxIiATtzshnBWCbNJ9aEi99FObhkQsrz1E8Or4RC4q
	1tA1xtf0Sv3uZGeAKy6l7wCY879dGY1R5EUNVC9jgvyv8BX+b5ymKXSLInEy62wv
	Q8YRob8IGKP8V7DN9Q32GpasFd7UFNz51SnkKKLANFFzkxyy24CobUTCjhbDro2j
	mzHv20Esj8KdDe77Q4pQ8o2A9lPAg7qOBGv7Ahw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:+Sg+muAG2lc7cIpj2JhNMQ+80YHCchxfp6LIxdCkhro=:OoTqD2kuKi1Tpl5syggyyR8K0js4LWN20DuZc0avtbA=;
X-ME-Sender: <xms:pAIzayncjfR0szD3CThEEkbhibozlKScmIFUC6ctQqzQnHOEBOEthg>
    <xme:pAIzaxSL0cmxzcC4FdzpcF0NyObB2JUxOOZcbNbO7gcqKGWuhkHvUuKPwgOANoo_n
    hD2J6YMXNbF8BWD3vF-f8b-9QcHjLLMSPA2PB7bx-jz0mckk0AsIA>
X-ME-Received: <xmr:pAIza-A3GvRU915_KIddSjYLCAfvi1s6T_jIftOxxc-mCXh-wvXYs1TW3Y3E7aFpclckch-h5pQmklfDv4jt60tvnomUMhnrsQ>
X-ME-Proxy-Cause: dmFkZTF6/m4RXH80jcLR09TYbRV7KFBMgwkdGKs+LekHa6a5ZqDV1prhrbZ//n5dejTcnJ
    MnA1R8GOAVofGnoMuunIKlrstcVUYUGkM+PJf8t2FYR+Y09KOus7VV6N9s4goMOWw33sE/
    yg1BxseA9BUVW99kRaAQNQlcb72X4f5TZsR00yuf6+MFuuLL6Z3MVqQ54GhH0Fum1ll0kJ
    X/hcBJM28euV9eU/l105mrZ1HCXttvlRaDhLhxa155QN5yPER+6bZXDR2yEUQni5wVuexR
    J/oY4CCMsN2DqR7La0S4j6UouFbQMIlVRXQaxsdliF2kEUkB3nx87WvZNCGr1fcb+phNRT
    YzylqaqC7aYrbwJR6chZBnlxW98DGNLP2v3aAgQpk7Q8LB5Ndg5FzPp5PUnuu0CU6CiFFg
    LjeJNELnvJxbMZOKh68eHFbK9TM8j79ygln1OHlxUPT+CN+laPoIWrGh607EZKC1KXyZzm
    65qXRLu58F4myyFRUJX3jvKHZnTL9tDPzH5W/bFkBYSDC7G9RCBiIqiPbJSODZWGn0kKp9
    InaHIuWj+jicgrbcZpn+Ml2ERxbCI77PfMi7aYHrDEuqIeNDwA1zoQWMsMcSDSi5drhfPv
    IEwtr96YKFwnemtGfKX/PmpTocWZ6Tqs6KPqwnFIsSs8qFKtxiY2N2Js7utw
X-ME-Proxy: <xmx:pAIzawSOpyhhfd1qW798pMaRB-ZvCN1IYcIBJCSknW6SHSy8wdM_eg>
    <xmx:pAIza0qLAKd6y0cleaU1QTA4Iuf3ZSRPTSYBrdrKIPi3WRox-yCDNw>
    <xmx:pAIza6xLKTdeGksF2H0qZLOZolTyFtuztTY4tX5EIypq4_jcerU_nw>
    <xmx:pAIzaxLK9O6tEk5mNT9R-8RWqU_oxTraAH9QGsBm2EfBOwbHQrjfzg>
    <xmx:pAIza1RWoF30ICOdGCoPsLHNVypcK2FMRUP6BQMZCz73VSDoYAPXXcyY>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:45:23 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Zhenao Chen <huocaijiasuo@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] bugreport, diagnose: fix crash with --no-suffix
In-Reply-To: <CABY3jGZUntFO=8bPZKifgy=n3Bd-HQPCKqLR5ktLiguoRcbuSw@mail.gmail.com>
	(Zhenao Chen's message of "Mon, 28 Dec 2026 11:10:36 +0800")
References: <CABY3jGZUntFO=8bPZKifgy=n3Bd-HQPCKqLR5ktLiguoRcbuSw@mail.gmail.com>
Date: Tue, 29 Dec 2026 09:45:22 +0900
Message-ID: <xmqqcxqkdie5.fsf@gitster.g>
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

Zhenao Chen <huocaijiasuo@gmail.com> writes:

> `git bugreport --diagnose --no-suffix` segfaults, and so does
> `git diagnose --no-suffix`.

Enclose these in regular single quotes, not backquotes, as we humans
talk in plain text, not in MarkDown.

> Add regression tests to t0091 and t0092.

If you need to describe what aspect of the change is tested, mentioning
which script contains what new changes may become necessary, but
otherwise drop this sentence.  The diffstat below tells us more than
what you said here.

> Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
> ---
>  Documentation/git-diagnose.adoc | 6 +++++-
>  builtin/bugreport.c             | 8 ++++++--
>  builtin/diagnose.c              | 11 ++++++++---
>  t/t0091-bugreport.sh            | 7 +++++++
>  t/t0092-diagnose.sh             | 6 ++++++
>  5 files changed, 32 insertions(+), 6 deletions(-)
>
> diff --git a/Documentation/git-diagnose.adoc b/Documentation/git-diagnose.adoc
> index 0711959e6f..d770d37709 100644
> --- a/Documentation/git-diagnose.adoc
> +++ b/Documentation/git-diagnose.adoc
> @@ -8,7 +8,8 @@ git-diagnose - Generate a zip archive of diagnostic information
>  SYNOPSIS
>  --------
>  [verse]
> -'git diagnose' [(-o | --output-directory) <path>] [(-s | --suffix) <format>]
> +'git diagnose' [(-o | --output-directory) <path>]
> +       [(-s | --suffix) <format> | --no-suffix]
>         [--mode=<mode>]
>
>  DESCRIPTION
> @@ -44,10 +45,13 @@ OPTIONS
> @@ -154,8 +154,12 @@ int cmd_bugreport(int argc,
>   if (diagnose != DIAGNOSE_NONE) {
>   struct strbuf zip_path = STRBUF_INIT;
>   strbuf_add(&zip_path, report_path.buf, output_path_len);
> - strbuf_addstr(&zip_path, "git-diagnostics-");
> - strbuf_addftime(&zip_path, option_suffix, localtime_r(&now, &tm), 0, 0);
> + strbuf_addstr(&zip_path, "git-diagnostics");
> + if (option_suffix) {
> + strbuf_addch(&zip_path, '-');
> + strbuf_addftime(&zip_path, option_suffix,
> + localtime_r(&now, &tm), 0, 0);
> + }
>   strbuf_addstr(&zip_path, ".zip");
>
>   if (create_diagnostics_archive(the_repository, &zip_path, diagnose))

The underlying diagnosis and the NULL check for option_suffix in both
cmd_bugreport() and cmd_diagnose() may be sound, but unfortunately, the
patch e-mail was mangled and cut off in transit (it looks like a mail
client collapsed leading tabs into single spaces, wrapped long lines,
and dropped parts of the diff), so "git am" cannot apply this as sent,
and humans cannot assess what subtle breakage it contains.

Please regenerate the patch with "git format-patch" and send it using
"git send-email" (or GitGitGadget) so whitespace, headers, and hunks
stay intact.

Thanks.
