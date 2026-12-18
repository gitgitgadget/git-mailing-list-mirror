Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602752;
	b=k9/0p+WcXqtndTRc9kiChMEToLUxf1O5eImGyIlwAIhMpM0NNsz6l5JtlsHxZZEPpkVx
	 SXIJcXl6PKwMGj7EkTs0gzyC/EIC3P550l0yMQtfRT6UKE68B+KdUxRbr7YfBzvum8g0J
	 Iix563r4V0igvUYDuB7ig8CMS3YAWqkzbMNN6VoId9xsz8abc2Ai/4CrIsCLsIfFNNPHQ
	 NszpP+ffM7XErJDcTPbJLBgdKga6FHaHfeuwflauPME0/p9EPvdn/BV3x7OwoFT050fxs
	 9RI31w32cu8wS5XtzVXI5CPiLgfj++1aQ7BDH2/WrMN+hYIwrr6WW/zEsAKHgutll9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602752;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=jB4ntza/x3P8VgrANSaC/QzaqtgQz25hdlTXxfsR9hY=;
	b=QKoJlVyggjM4jAoOyoS8/oN88fHHhebq3mM/VDDp8uiJXUNjcQUcIHrPhTSqB8BiPhID
	 s1USwTNIffuWiKlqMtN06a9EEax1bvjDwGzsZKIM0hOgyKL8A9i63f2KIWXb3FlHMwOkv
	 3nU5rNtHX2TQNyrLspSRD7hvxMWT5Zi7C2f8mf/eDxfgHcD3D1nZ/yMatIme7ZflffnWc
	 7ei1cCrAoM4zKqvq56t22kWZrGfLjfRLbBFEgOVh1qMipbTGWKnPwADg3Qv809Ft4IP3y
	 8xGiUbWxS/XYaP2Gj//PsbUI+mQinfAP/uxVhlaQsuLe9Ijf6KrBFuI4RgEJKmoNmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=UyobzUpf;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F80A606A32E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F80A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=UyobzUpf
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wm128pojDDjVyS+0cUvJBaOWFC459kqyHzEE1sXwIGs=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797602748; v=1; x=1798207548;
 b=UyobzUpfAxDhQLxGxEybHsc4ahdGMWxOIBDh+BWxAjO8qYVuSQllVL7Ugt23Ig4N2iEqylzX
 2sNipSaNsgZPSSRzklgXL97U+EjaQ5LDeJilaLFp531Yz1QhIbs9cR/Yt3dBViW2dph+LMoSMpF
 M3JbrtOto1+KfDgqhcjln5bY=
X-Envelope-To: git@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 248d9229975bbb80;
	Fri, 18 Dec 2026 14:05:44 +0000
X-Mizu-Trace-ID: 248d9229975bbb80
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: What's cooking in git.git (Dec 2026, #04)
In-Reply-To: <xmqqecbfq7j1.fsf@gitster.g>
References: <xmqqecbfq7j1.fsf@gitster.g>
Date: Fri, 18 Dec 2026 15:05:37 +0100
Message-ID: <871p7er8em.fsf@dev.null.iotcl.com.invalid>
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

Junio C Hamano <gitster@pobox.com> writes:

> * ps/index-pack-deferred-fsck (2026-12-17) 2 commits
>  - builtin/index-pack: make deferred object checks backend-agnostic
>  - builtin/index-pack: fix deferred object checks with "--verify"
>
>  Deferred object consistency checks in 'git index-pack' have been fixed
>  to work with '--verify' and pluggable object database backends by
>  reading queued blobs from an ad-hoc packed source instead of assuming
>  the 'files' backend.
>
>  Needs review.
>  source: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>

It does what it says on the can. That's basically all I can say about
this.

Patrick also shared[1] (test) changes for our alternative object backend
to prove this change also fixes that.

[1]: https://gitlab.com/gitlab-org/git/-/merge_requests/791

So looks all good to me.

-- 
Laters,
Toon
