Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218496;
	b=UWBHc7XYBYfLQl4JuOFF/+4Imt+BStOBWLCSTIKAKLjf+B2qXNc7fHhtzbuaN2bePPd1
	 iDyDWOh8XEOsvKYs+J0QoeMTmpeKFbc0jxRT6ufOFQ5N6KlwuMg1OeqzyomQwH9vr4UNh
	 T9yEPwwvY6SFsU20PchdybHRNgya2rA2dgRx6YPtz5HfVhnriiNmW9NNhlc7zYmZlAbIJ
	 7F5wDvmlaqoVp0YHJcqVSB/QfdV5rJc2fxFU6O7H0D7rqHRm4ukWBOM/MlJI96PcIGcrR
	 4LYDNRulDUPUXAQ+sZzvNjwO/ObzpXJ9O3CocwMrKqWZYH/U/bOfqqJnISfZv/7013Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=atwGdRF+IEeYwQ4OGsRV8q2tmyKRXe+14S0UqY4iHSo=;
	b=vRF53mBbILYYKi0S5JuBCy59W++XGcsNuhSVGXiJXuCd22Z9UCmfmaHPigN5NRN2Lt2K
	 BSBGol+nfaoDECRpwvjXAwRBG01pdvHsPaSAYpQHReV6GC/ZubEXH9/qh5qKmvHglOZcM
	 MH2YhmFTJF2CiLw84fdOIKaihUk/hpH8vLQh7YBSkV8lpj97ZtKIyWJlGS+Mccrq/9BMv
	 xE1WVHKMkjnx2azADVoxfWMTsP5jt92yZmvzqpXa0SklPIPFDgUb6g8iZtoQotTx3uUm2
	 g3XRhKUzYY3Pl0fTGA922ByyGgvDRrs9vCB6jIkplEJTiv/2vN77hLv8pziP1Xc9WzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=n3vneD8F;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wC4iBrdt;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E680F606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 03:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E680F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=n3vneD8F;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wC4iBrdt
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id 0CC261D000E1
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 22:21:35 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Sun, 13 Dec 2026 22:21:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797218494;
	 x=1797304894; bh=atwGdRF+IEeYwQ4OGsRV8q2tmyKRXe+14S0UqY4iHSo=; b=
	n3vneD8FHjga85ETiOftGG+g6WA1BUhZ1SJyAU/lMFwclRjusFonYotJ2Q8JL0u0
	Npqr3RcpL4H1Kbh384dIeMVSMzS75fCwhUu1bOUU2jjHwpwHc7gdMZ7sfl4lB9Nb
	qrz9KbNAGdMvkc6HljOBiwFVnF6VTvrw+Vp487SRsCRGn2qCdgELz/lT6xIxA1WD
	YA2WYLB9fr1ptrg5FqIZJM2oduwWHM+EaTbi7pC5GH9FmS1A6Y+B9ScSmjdiATzd
	FsnyGWTlR5jigemFHULvrvJ0tTIF7OaVM9IiUZQjAFKLRaUB6tUYxOlvVA4Wxm66
	SH2c47oHUUiv0aNJAYU95Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797218494; x=
	1797304894; bh=atwGdRF+IEeYwQ4OGsRV8q2tmyKRXe+14S0UqY4iHSo=; b=w
	C4iBrdtHkA/mYotzEfujZjQsHjLnMDrattLRWv3ZxoAvdtKxNWjVCjELrDsVTd9h
	9CtcflX0AgCpd7TpHT75hMabcLJ7uqFNxF7bpb7GnxBe/mKaDoy2W4iLTF/inKaX
	OI51rJUCq/UkNQfG06k5niR2MYf7GBOAhYBYeff6Vc5RtP8pQhnBApO/noHDgDd6
	iUBlWiGMsIbam/GiCeDPHXnjn5s1WsqIIYrsphVqcouRupMIsFtMzVBYmytxFO6b
	BN4vhxiygukFbyqypOJIQ9ne6DOYg31Cav0LD9fSH7PP1foj42mrcGCc7XVZtSlz
	ZCb3s9SX6sGcYhrtB5E0w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797218494; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TwfXCLgGIM17JcRUDUhWM3AbDvjRVmFryMRjvm8JfhR5zT8
	mONV1dY4CrsG5ebGaphUVLi7Ys144uQ2t12idvvaCkL3XfNttKKcH4OMtja/p9cy
	SXHKDUNhEbDeWbPqqqR2fF//wGoiWaect5jCtyAN2DuitQlo7pzAQ3GraJvske6L
	etA/68kN1eJRe+4bluBkN00Uenpmek+VMYp7/gV8DGnr0juWrfEg7geheBx7dHqW
	gLCRse6Sz/1zDpek6H+OvaU4ajp7k1dcLA/1tzHJCkhTKbF+ZZYmMtxUsQHYmAni
	wjDUEI/4+qgGq3wwMDVXZevzNZqS5XOGg0alkiA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:bU1e7bl3hPHF1MZ+C9Euc2EK4zalcZS9YN42v1cozn0=:jf+185jqu1xrO59KRfPobvLP8LTFf2/QDosb+4nWyeE=;
X-ME-Sender: <xms:vmAfaxk614p3PAWNvDolqP4FZJCehiM_xOVDhw36u8A6TqBQWZ-89g>
    <xme:vmAfaz3zEBxEmdpB9cqaU_jCULHS6fTfCqSIzUb0mOC0DFfQQMGMjwPSybTLuhBTu
    5MaCtep2b1bx--OZ6f2bnDvwMTA5GnAnfQP7wFhj2J2NhcjjhnCxDg>
X-ME-Received: <xmr:vmAfa8ps5r3giiWN1alW1dgjVwNQsY0YcsHEJpdPY08iI3uhBL2NoJmS3dbfSxmL6kl9F4jKyDLWLeTViLXtm_g4QPZMfWZJOA>
X-ME-Proxy-Cause: dmFkZTFzD+qUCYX5720cVWU6wN5poOmjrPUixtqnIBdl/YQ5sYoiuqBVrfUINSff4J5jiS
    5C/xPdy7Ogci3Atd+GqCt53adlp/LTjy/MXyVAJqFNyHdOfQwbhr+PDnkDcIVWeIdjEFNy
    uhltjpGDfvSc6gszPLLg641Zs35pH2NQy68BaBmVsycmuDGNXPkvvxfV0g604Y7FxDQdF5
    tnrLDxPrSuXH5sPt6eTW+KDgwGWgyDZhImhO7gsXNBLFbMAF+pftgXvJB0uP8TAjqbgy7Z
    q+/dqUFkZhFmN39tSFrLujN13pjU/awJnff1juu+wxci4uU0i910CzxSV2fHTw+wqoCGYe
    7fV79UjDQogqHOgGjrrFreZwH2Cx1ws0RCa5H2O0pjwHrmHH4hD00+mM16z96I5JbKPouK
    718dX99HBZshrTebw/7QAr6Hnu9TMRvd69UBOoTbjE+zI98aFxKgUP07x9m+sLpncMTjWv
    yiZcYpMFdQkYE/oNlMXkZs/MQxUqvkUG4FZcHWCvlT/SqgqN9KKABYAyyUy6jpEsHC+BoD
    CKqwfSTOnvxcDF6kANyi2ouVbUptIZrpkP73vUkoq5R8+NyivSxZRuOid+nLohkCqwz6cf
    lRUgj4IkbcYHQC9JIN05jwND0yCTTt4hV77w6Fr2VAWW4j8lNzxiLYt2UzPg
X-ME-Proxy: <xmx:vmAfawfcMTAkr2Zh58WJEdzUYS2UyLSjWjjAoTdLkAOpqH7_Xrtphg>
    <xmx:vmAfa7ounub4O8yrbhvtwnY-BkrVAf2U950XX-ycoWvzrJatHbjsKA>
    <xmx:vmAfaxFPY_2WP1TIJkjHMfI9Zpbmz8UY-1S7R4c0l-paZvOtJCR8Qg>
    <xmx:vmAfa7sD6UUACAK6MIVTM6Wutuyh1un7nVmX4ZQbGNEBr3z2QNl7GQ>
    <xmx:vmAfa4Kz-1CBupeQcLiU3HOwUNzzGXwrjcqd0tiP-R5aL5CWLrsdHi5q>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 22:21:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Jeq via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Jeq <wenjieq2013@gmail.com>
Subject: Re: [PATCH 0/3] xfile: add large-file exchange between authorized
 devices
In-Reply-To: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com> (Jeq via
	GitGitGadget's message of "Sun, 13 Dec 2026 12:45:19 +0000")
References: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 12:21:33 +0900
Message-ID: <xmqqwlpcfsxu.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Jeq via GitGitGadget" <gitgitgadget@gmail.com> writes:

> XFile lets individually authorized devices exchange selected working-tree
> files without putting file contents in Git objects. Git remotes can carry
> encrypted announcements and grants. File data travels directly between peers
> or through a configured relay.

Adding large-file exchange without storing file contents in Git objects
may be an interesting project to pursue, but it is dubious if any part
of it would fit Git proper.  Shipping an entire peer-to-peer transfer
daemon, relay, coordinator hub, custom cryptography suite, and Unicode
15.1 database directly inside Git core is questionable.  It would help
readers if this cover letter explained why this subsystem needs to live
in Git itself rather than as an external command or helper built on
Git's existing config and extension points.

And we are in pre-release freeze period.  I won't be looking at these
patches myself.

> This series supersedes #2520 and contains three signed-off patches:
>
>  1. Add XFile commands, working-tree protections, documentation, and native
>     tests.
>  2. Isolate first-use test state and explicitly initialize XFile pthread
>     mutexes and condition variables.
>  3. Temporarily backport Alessio Attilio’s long tree-entry path fixes from
>     https://github.com/git/git/pull/2514 so this base passes t1600.13–15.
>     This independent patch can be dropped once the upstream fix is available
>     in the base.
>
> The series is based on effcdde351a5f37d13f21ce6d2af9c61f156cfe6. The latest
> GitHub CI run passed on Linux, macOS, and Windows, including win test (5):
>
> https://github.com/git/git/actions/runs/49090744507

A 21,812-line monolithic patch in 1/3 is very hard to justify as a
single unit.  Splitting 1/3 along clean boundaries (for example,
protection hooks, vault storage, crypto/Noise wrapper, and
transport/CLI) and folding the fixup in 2/3 into the commit that
introduced those issues might make the result more readable.

Also, 3/3 belongs on its own topic (or should wait for upstream PR #2514
to land) rather than riding along with an unrelated feature series.

> WENJIEQIU (3):
>   xfile: add working-file exchange between authorized devices
>   xfile: isolate test state and initialize pthread objects
>   tree-walk: backport large tree-entry path length fixes

One administrative note.  The cover letter comes from "Jeq", while the
patches themselves are authored and signed off as "WENJIEQIU".  Git's
Developer Certificate of Origin expects a real human name matching the
author identity rather than a handle or mismatched alias.

Thanks.
