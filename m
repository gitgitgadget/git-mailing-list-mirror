Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018103;
	b=yYuboyqov3PL9+TuIdvPTTVkOQLCrTyFUzV8VXByaCOn6JlB7QMdZXIJMptG6vRBEeYk
	 b7lhbBI/uXsfOlVWBN2TeGTCXHI4/2VlBX7GUvVoSKAoG7vUw1AXlIflYw/HYupz5TjCk
	 RKJA6ZdbA2IR4VEwt2QTcJ4dRj+veCJ4AFxboXFJygLaCK9ibjGyFAD8NRelPdPBiBe/F
	 rA+aN8iZwtqRHrFuXMYeB4Lvm20HMOQPzo9SICdk9EJ8IjPjNoUYkSXgNrwt/J6Up9Jr7
	 bJ0F4zDO+0YvmwBaPWw6aWaIEFtQgSiEGFH4yeQq9sdeG/Bcc4/CWeLokBBBRPKptww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018103;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=bO7jombH9c5k5fD+156sll0AwEfDiMw0hXuNSXdIOw8=;
	b=ExA1rSlfrvi+vDmQB80cfXQcWhHCKEnoMSqZr7/qHVw2yBW/i3ObJ/3DPcPYABTMo96K
	 l9zah6OpLiJZU6jpidLq27M5NA1F8oiTwWgsSpJaADlDgjjVacyTo3k1pJbzMH1IaMSgT
	 TZJy34MKug+CRMrqG9xRGvzHgkk0D+mAGIWVixIwr2zsZxoYZFd4b1SmV5g0H7X4iMeD0
	 +kMk3DKoDDGQ8bvYllFDT78tuNoloUgQ71W1GGRBrJ31w9w59MF24wDo0fW3fgk6bGs4n
	 0o02PRVkMbEkofILp1eWHq5fgyeDk8HyJBSZTSCSIYM0SPdaXxm5RvDH4pa8gIsEALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=F2oUrCZU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AHx2v2Yk;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B8B606A33B
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B8B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=F2oUrCZU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AHx2v2Yk
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A33F3140027C
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 04:28:22 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Wed, 23 Dec 2026 04:28:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798018102; x=1798104502; bh=bO7jombH9c
	5k5fD+156sll0AwEfDiMw0hXuNSXdIOw8=; b=F2oUrCZUK/vGESTWI52nOK3YIK
	qSjiSyPqG9SopupQsHbanCzv0wDNnPZv9ZBVUarL0Cuy6fJLIW6Rz4etXhwi2Bfj
	n6/YFG64f7hbLWd3afmCK14vDy74wQpAVYh+FNyJ0WIGSoey5mlfuV4AmgCglomU
	hYCGfMEHtYyb5e4qbMZ+TnRBPiLNhunMmlJqM+z5jqK95ilmJUZ1TJyjpgrabc5U
	R67ByHraA9YSBgF0teTC3lTXmcnPsMlcwWkTPf4gB0y3AIyfPqgwTU0trETrRR/R
	CrYL2IuCD15AaKMTJ+beehgGoYulbhv8Qrr8QBZW1PpbwfuH07dJ3ugsxCgw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798018102; x=1798104502; bh=bO7jombH9c5k5fD+156sll0AwEfDiMw0hXu
	NSXdIOw8=; b=AHx2v2Yk6XQKzERdi+ygz1wuuwqWFFT3H0aiaseVJxV03ARtMmT
	JIrZhKEY+mbtuMGK+q5GdbTIoA8/CbvQUzmrkq4bilYP4mwQKmEYVVKqgUbVHucp
	G1VURpyZCfYP+aAAXeP37lOeYKOpjviLCmIn6+Rnt4JRlb0RgbZ01M70GTBtqwyW
	9ldTPFzsWiq2VXHofnj6v0WMuwKoWS/yhg5oq3RsscD4trn1TEpeOD2U9005OOx+
	ZTs+Kqlku5TR+vzO510zoIpeT47KZHKtE/cnuP6Bui2kFtEMciqZp3Y0qGDivbcF
	LS+gvaN1QURtreTydbEHiV/A5NR3O7UBwLw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798018102; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:G39c4X6vvm5K5IJEwjBqYzrCFxp7lUfd0jDDsy4P21alE+J
	6k3Ovm+3Bp+RHK9ps3KvbTOffYq2X1BvHP+spNQd+5CoDC98jm4DxkDrfKWcz5Gw
	qaCjkkRKVAUFeDvfrJo3LAQoSr71EkoROMTBIKgqZHfwEDdw2CMDWyPnVXqz00eC
	qBnAiyzn6J3eUOvIjZaT7FOUm2dBaXNAfGjYJsUUVvB6+D5a2stO8UQWchKebPyL
	jxZgEUeqloJ4kwErOFjVmFeMps+qAd6FV3jPBRdHFXKWu1meBw6Orm5ARpaIJd/H
	iGqM5gOMW3OpUNxLXEHCXwDEu/UnA7aBK6x7jmw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:mjbx/DS8fXzCsOi4yAl7Nvr6H1C86Cs4Ml/IRgXzpRA=:jTDLNLJTFB3AXhju2G0MWDfIDHZyOreDYtN/7cQXSYU=;
X-ME-Sender: <xms:NpQra4EwrAeFN8QLFT_dZfwnP9H1e7YfCifimYtBDDyKlauuZ5hACg>
    <xme:NpQra4Nz_ac3S9x2ZdNJyYLTuRSIthbCrEQdecqc6i6fXmUAPSsJKiEndRj966H0c
    Atci72_HyaqzRZz9gEEVKwZamA0vBpP1gCNzEqKSAXdBOcMcbBI3Ls>
X-ME-Received: <xmr:NpQra6dziPa9TZ-HpYV7lOCbLHgu6mHugEVXBqcyUGcMj-fZxzrOHvnYedeHUM7axrVaaPDD8qcN2SMsyn_AOVBuTLbWp9Y-EQ>
X-ME-Proxy-Cause: dmFkZTFq8lYf+60nh+6Zx7z5wre8gBF+WYHFEpiiKrL/grMYnMl0f/jzRM4Q8o3guS/z2d
    uviZVf7WVNG7Unh6D7cdxJAb/QqVWkeS33uE1TM5/RI+qGL6QVV5AyQ/QUxNEnReinrtHA
    2LBjp9QDNftJQZSc3BJLqFpwisaXrHIr1oEDUo7E5IlAIhlP2r/VhcGA1ahEjNU2D29RN+
    6v/JwBSu3i8k0xqvOWbKZxKH4O2ck3oCgmx2A4NPhBrG0ifqXYZd7t5+A61Sso+38lqVwD
    cMEPN1KzaP/NkCI3GSqv1VROtpgoGT7grs9N6WL2Li4Vvbbw5s3Ke41611F5OTQTZPejAp
    4YAuBEsE1hIKUVqkQGeryl+gzGpwfnHmTfvCzIE2CTGwQPIkHyVyQKgMk47n+cDXEIetKa
    1LExPfQ3mwOXvjdWJI1HUA++XS119/W3K1gZ/vnMlyFCaPWg0sOYJqQaSQ0eMSkKj0fQM6
    gzkXnPUXekfLx5Gs098WPnji5UwXYEpfjxcWfXbkcyU5cbbovZ4InVagKi/7UfusbqDtRX
    8CnmX+tf6v3E7/Q9PeLC0RxV1dSoO70eauzZiksfZ+dZ5d8uliE/qqf8M8+mZptNqU25k1
    FeaFbhldojYWyDIjB+zEpGkZDZbj8aJ7QYJEG6Lks+PhnKRym2L5tqGe/WnA
X-ME-Proxy: <xmx:NpQra1tyloX9RSkhIxSutviqgJL4U6oTn4hqG1ujQ2me-v4p8jXdGA>
    <xmx:NpQra7kvxpZrDbdDmT5NXP_uDQ73TfbN-4eSbhLOUbzB7lojt6whww>
    <xmx:NpQra3zhyrENJVUtEyF0YX-L2nWKXq8Btjt6VabckfgCivWKLr8RRw>
    <xmx:NpQra9OxgLYOWgvGriDq6kjrbGFHvooBQv9lplPGtzVj4Z6GbAZQWw>
    <xmx:NpQra080HvEahiWuTprOAPT6gY92aOMkz8ffZTk8kqJVE0ot0HVFgtzE>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:28:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aniket Gupta <aniketgupta3001@gmail.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v2 7/7] push: suggest a force push after a clean rebase
In-Reply-To: <0f16e8e8ad5e2ad51c584054b693659b39a1ab0e.1797980313.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026
	22:58:33 +0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
	<0f16e8e8ad5e2ad51c584054b693659b39a1ab0e.1797980313.git.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 18:28:21 +0900
Message-ID: <xmqqa4lwfiru.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> After rebasing pushed work onto a newer upstream without changing it,
> "git status" says the branch was rebased cleanly, but a rejected
> "git push" still suggests pulling from the push branch, which would
> only bring back old copies of the same commits.
>
> When the commits outside the upstream carry the same changes on both
> sides, say what "git status" says and suggest only the force push:
>
>   hint: Updates were rejected because 'origin/topic' has diverged
>   hint: from your current branch, which was rebased cleanly on 'upstream/main'.
>   hint: Use 'git push --force-with-lease origin topic' to replace it.
>   hint: See the 'Note about fast-forwards' in 'git push --help' for details.
>
> The comparison uses the remote-tracking branch, so it is only made
> when that branch is at the tip the remote rejected. If someone else
> updated the push branch since the last fetch, the hint to pull stays.

Requiring the remote-tracking branch to match the rejected tip before
running branch_rebased_cleanly() closes the stale-ref hazard nicely.

Because lease_holds comes from REJECT_NON_FF_HEAD_TRACKED,
tracking_ref_is_current() has already verified that tracking exists
locally and matches the rejected remote tip.  

In branch_rebased_cleanly(), an early check returns false when upstream
is NULL or matches base, so when branch_rebased_cleanly() returns true,
upstream is guaranteed non-NULL for refs_shorten_unambiguous_ref().
upstream_name is freed immediately after advise(), and braces are used
consistently across all arms of the chain.

Looks sensible.

> +	git checkout feature24 &&
> +	advance other24 &&
> +	git branch other24 &&
> +	git checkout - &&
> +	(
> +		cd test &&
> +		git fetch origin main other24 &&

Is it necessary to create and fetch the other24 branch for the purpose
of keeping origin/feature24 stale?  Since "git fetch origin main" alone
updates origin/main without touching origin/feature24, it feels a bit
pointless.
