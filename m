Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184305;
	b=muLG+BGfT58Q20biBuocTyp3wcnc6OuAh8PfTxNCAmjbA21wSo0MuQWfDHAU5ouoLsf5
	 bzBm9Lckk8HYSplOhTqshGX6nzbDeiSss932HixlCp57qOL3an7R0qnMyEb3xxvHFV1aF
	 Ek4WfypPh0/5AhLxWC+rOfLMOSTqjubHDJoFcyKfi7kh+6SX5pGN59qHmfBcMdUa+K5vM
	 iobJXL9XinwllK59ycRFUxjBApszR2iuG+LEF1mftoRFyseNXZyx2GJa1LvpYdghjZbSm
	 qK2h0VO7KwKp8UpBUHZ9XFJnLGynK28JJE0ksf6b7UTj6/+tRc2XN3wFAT3ust5Smjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184305;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=K8zk2f2y6oyWEEdt808OcSG+WhL65Rn5d3lWRhHfhhA=;
	b=rjlgzYi7sNgRaq2a7i18uLVkTnZYZEgFczholWohXl0dnHBrcm+oZUkIRpqUtW/1Rmhe
	 Mruauvuxy0BbLrLnbxbHnO/TSQThdeoonqAmbY9/KQuf+4u5W1z4ojqFkICsMO5xVxCnO
	 yWIMrSN8XSfr+TpslZiskRzHp2OH0z5l6bQpTd38I4M43Eg7g3lB5tGR6hbLd6qzKeIbA
	 Ds+IEHvN+b1iNuG4/zz5tCCqqlem7CU1kwhPuffiQ2u8blStEPXdFyJ/lPRane59xWg/Q
	 mMgUrQRBoGDvKMS6LyR+0Xd5j6+FCHxhZnMIFsTk4oz3f3pdqCXD4O4S4F6ERo+2Vyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TlCOZ4Iw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XN0arD1Y;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E0E606A327
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 07:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E0E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TlCOZ4Iw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XN0arD1Y
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id CCEADEC01C2
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:38:23 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Fri, 25 Dec 2026 02:38:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798184303; x=1798270703; bh=K8zk2f2y6o
	yWEEdt808OcSG+WhL65Rn5d3lWRhHfhhA=; b=TlCOZ4Iwz0YT7ByUyYG+FkW/qP
	aEv2x4xznfw5kByYuhWvZ04ErsPf4L9CaQgVbhfyKsMMAqhaqIPoABm3OvYqIUJS
	Ei4NU3LdkAfD5uzCLtopZRyHfo4qByzJZ59c86Nuqitf5S3dBbN5Vt45SPZeZ51M
	mXv7gCy6m/ltcDbpYoiX4E2lKnNLsePLweISkXtIaV/RTQ/mmUUJdtZrEW4BmrQO
	U3QrieLd5LLHgp3dwNFNYa4AzLtXcO1uawVobenm8Q4OpXrZuGKdgRAOyS7nBYYw
	mInZ+aUTZ8wdDvyfw7J68jyjcaZpiwNBkkkc0ylt+iOt7i4enDasLLu45sEw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798184303; x=1798270703; bh=K8zk2f2y6oyWEEdt808OcSG+WhL65Rn5d3l
	WRhHfhhA=; b=XN0arD1YY7dfAJ4nCmuQEM7kLkKfIWYJwkAvclmNHkra1PeCJ8O
	yS7AMXReupQ469eSjFK4ZpqubWnZ749/9kHO0vDKRKaUdM/euINUT1K0Afd+HPbN
	+UI7CYJ5xIVLeq36sPAwOdmhrNUlrQnYcOtIqAFRZ/RZkoMjrwvYItUgucdAvR6K
	2s4UrdY819JfIflM0iodlKCcpOKE6UEMOFCvk8WivpsZ9ODLwNRNAa1gU4euQvJh
	jJ3/mWN7EmOEg4hYZqumvwTvlCyW44SmbCx6kEPBJmyOveK5pcR4Q+0oqj96FutM
	WyUdbgCleSjceYaffsOulwfAvBVhONsYmCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798184303; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VKWmDIColpO1McxAr4RNWQGFtWyKm8e/OGsWijK/a2HMFsz
	d2oyfhMTcQ1G3hQDfcbAALAMeI+haWC0xcagdqbLVVI/HRGI2oJuZqJSH7euCN76
	oyUJIb+HjRos+rf/uPSVF9luUfcfAMKJi16XohxVsMCB664sd3YXAxen7QSQcPwm
	+lhE2rkkv8y0sJL9VW2Bd2rD9lddmpoZ+iKMftpyOWTmMF+wZY8Ss2omefjRrsSW
	+h7VlQUNEU7H0eifwRSIjOOSSp7Z5VEYvQbikfaxTg4uBwtIVYeD+w8RmZPMx7j8
	sGTEgwiB6fOep02XSaoZlghwoZIJLB9aDWmIacA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2ysiAN1/ADL4bEYrDCmCe5ilwKsDF84XIQhj5qGebOI=:jAz4WRXddzfP0kicwPPY2ebTQfLDg4Ecc9NgpdF9lz4=;
X-ME-Sender: <xms:bx0ua9a45Btx1IlXCroZBHyGvZtYaYxCSs80o5TvcCaZSghP6t5SVg>
    <xme:bx0ua4E4LE8dhXuhC-BrPLL0srqBUdYIfW25EDre-FsgrYO9h3s2yNhGL8puHz6se
    IXJ9O_pqmR8VRjD59qRGJ6L2z9Ky13CmlBtYODxCdRPOC_1FLJR9Lw>
X-ME-Received: <xmr:bx0ua5xPR66fxaAp6PXDWkxRc6VY4SZomWK5jvLkSzxVvrTRuOLCei-gyinpIM3JtKeK3gx-iuLgHtJNvb6InUfTXJ2jGoPtkQ>
X-ME-Proxy-Cause: dmFkZTEb51Y+hG5VIzysES0gbgoZhgb7b49wc+4mNOqsn16QOcFw9MFOHoSAhD6BgVdfp/
    IxvPRIxoPgGLmKMlYWT6cmZrLA4095/QKYpHeyxkQ7g5wzKLrMwp4ewnFLx7yBEPGAd6gL
    Mdes6pLZ+2J1HbUnh73FJTK+Fv7/BAJvVrxjc/C8mqAwYG9ied/YOuiaNItWKv3u5AUvmf
    9YEVPBntODhOpEtL5DvBrov3zPVW4h8hDixgWeHI+vgUfTvaF+N9iA6TJHBpGhV2ne6HSq
    z8P/HeGMFumkPXtMUZpQvG7SBuVagVKhQnmxUj+ORNNqpur1l2pZ8ugH/55gBwv6wbZ9m5
    SQLXR/ULrK2ipyTCb6PYtB5m/vET3+P1pap3fpYyojfbpVjxVlS6GPL0vYKDREAGCt8wsQ
    hREk+7NdGrkf/wFpXtRVe8Xzeg73zREld6SAXf3/x2LgzuvQUoBWfRYOURZAzL+Z2vE0lK
    Yr5PIAPFVvrrXVs4OIb5jg2TcshIQTIwx7HTDgB5vAJmB/Lcm2DDzFwhEtqeFbZSbIrdOC
    nvVC5EamxdBtwIfUUTynWrMKzWf9KK3bNkMvx3ddtWzdKEfg8E1x4/c86lihLfg/YBv8eO
    vCG8ihSrzFtvk/ZGjReFJ74N7TYmxd7dtoDDds1A3CmFHy4Mi0Y6snJSQa4g
X-ME-Proxy: <xmx:bx0uayl9oNXD94msKVT71djlzi3b5QDFWWuWsHXH87-MrGoUVSD_ZA>
    <xmx:bx0ua6nvCXwlAsgBb3kBNTlW4DRz0ssOUYjGRq1mRnzDdzofuH0ytQ>
    <xmx:bx0ua8z_iMoLgNKcRwuTjo0n9XXrk-EqVObwYpgObbX6nhA3AwryOg>
    <xmx:bx0ua3qoPhiXMHSqDrAyzSwcuirara5uh86b6x3l2Qro7UeqQ4j5TQ>
    <xmx:bx0ua67AjP0l-eYJgj2Lm2S8f_kPea429mbpYs5SRunUy4u7H7aCnv8h>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 02:38:23 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ju Liu via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Paul Tarjan <github@paulisageek.com>,  Johannes
 Schindelin <johannes.schindelin@gmx.de>,  Ju Liu <ju.liu@shopify.com>
Subject: Re: [PATCH 0/2] fsmonitor: stop leaking path strings via strintern()
In-Reply-To: <pull.2358.git.1797009244.gitgitgadget@gmail.com> (Ju Liu via
	GitGitGadget's message of "Fri, 11 Dec 2026 17:14:02 +0000")
References: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 16:38:22 +0900
Message-ID: <xmqqmrptzu6p.fsf@gitster.g>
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

"Ju Liu via GitGitGadget" <gitgitgadget@gmail.com> writes:

> A long-lived git fsmonitor--daemon accumulates hundreds of megabytes of
> unreclaimable memory in busy worktrees because both fsmonitor_batch paths
> and Linux inotify watch paths are interned with strintern().

Replacing strintern() in both fsmonitor_batch and the Linux inotify
backend is a clean fix, and splitting the shared batch storage change
from the Linux-specific watch handling makes both patches easy to
verify.  No remaining strintern() or memintern() calls exist elsewhere
in the fsmonitor code, which is nice.
