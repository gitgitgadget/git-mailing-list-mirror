Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814087;
	b=wRhHRYOFLbaSvH+av9jton0TVT7uWZvlwzmTQTR14mxTH2ltIOiBBuaW02r0lx9hd3uz
	 j4Bz6WH3Td1mgES3/yCXUx/gJi1CVf0bP/WVuho0VTgQhjLS7GUdVgErhzSmUlFiUrCHD
	 kX/MF9eYS6jj4D+B2YIR+wq9ZQvs8LzmzuraH06q4QZzwvP5aVN12vzpgqyyVFqTEAw4l
	 7Rkfn40FBEE1CrOkBn7L+1HY4Nb9bSWsyCFNj32gs4WReC8vKQ73s8LzIU9SlzCbagNJX
	 MW/d8zzjZv9Xo/iL7XDMyMk0OQfDuXdoX19SmhZErTkFXIJlYG84aniDfOkW85juDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814087;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=YhGJk4im7r7Cc3S81anZk1ocVWiMd3du9zg0Ht83QPI=;
	b=B5++eKlrqp7sgS1RlY1IyaA0y64HoC+UmFHMiHSjHwb5Dbh3HNB0pUltK8JtP4IaXbY8
	 II4LfmrUjAK0189Po3cRp5FYktLjv9cjjHK3CPm+ZTPKCYKJUhJn5lgD+9hpbVdiKQl2c
	 zXISwkmFd9xWuTRIBFUPWcAajO/51UivX+LpgbVjYYORXe2roa4lVSVXFBi2qSGA4k6GK
	 EbP8yPkYB2kZaMNNkx8SyabGG5gMqtS001gJ6Il8jAPvy+4NQpvStYRdkY8lw/Lrvh73z
	 WAuQT5PM3qwuL90KORyKeZgXkW+NdnE20I/PbWz76/2CN93lbQ43a0DzF7fvokO9mdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VzEJuc5g;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="InZHq/ei";
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8391C606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 00:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8391C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VzEJuc5g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=InZHq/ei
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AA8567A00DE
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 19:48:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Sun, 20 Dec 2026 19:48:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797814085; x=1797900485; bh=YhGJk4im7r
	7Cc3S81anZk1ocVWiMd3du9zg0Ht83QPI=; b=VzEJuc5glMy4Bn2J/LPdji/rul
	rQJJI19usIL4kVTtU3qU9EiMluYoOyfsOHs8aK4coPhufD8ofgoNHXduNTWGou8K
	hNXxGDA2J6LzrVwVSNLp9k0if8y0uT0nVvAlzs2f9j+pME25zU+WdEfjgxTdobxQ
	w0D+9qUST7ni3XSOOpNtiPquwhXD8o6r40ZnSNo5bY63aUgTeIa2Q7zBdGGlrrYV
	MaZNz0Y/WHmUBFbGhO3+tVt7ZNx5ECJBn0/F/Jx234bUd6wimvSF2hjV4I4BVhuF
	wuoPOGQgwBJ/XnRwDdUgcG8f38stNP3TXYNmEMkrVPn0rmhLkY3SlJ40cz/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797814085; x=1797900485; bh=YhGJk4im7r7Cc3S81anZk1ocVWiMd3du9zg
	0Ht83QPI=; b=InZHq/eiS3tctrKG5Ya4tY1rI2dEifRaBaPY5QmeYwP22McwJsH
	RLW/wLgIyTvuErTWCL8YuzGoLvuu3ET7kgNY4M1LMuahYhAwcR7YtOq9fjW+Yhgh
	tdJqj84jjOoQBXxFY0e0OwLkCbvbSn9qGVLXSpleXig7C9zGYgu1PrOhM6HKtdQK
	Khs74TStZiz7ihF9iTROWxrJWfSF39Lf0bE6b7XylLhewiZwn5RwkBYYacmzINYc
	JASbo2XHOTG7zT3Ym0TUi5FtD2+cPWBCbcUfJINg2wM5xydPBg6MOsvhe7ihuiS0
	MvQF4AAOqqm06Yw7QzkStTSh5q0l/odfNxQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797814085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qmFxib2PKfU3GV+RYYl3V5l6L1xO9+MdROmiFdYqV8hverc
	RGj7NHatKr1YJkZqIUm+c2udlqs+Q5Ng8cw8c2cg80sskypN5BkO/hUtnPlp/l0D
	w9dFcjnTW2TgJ1boOBzrEuWBEbFk7CPOzri57Ab5jC/+Ok5mEmkAhp35lNDJN0M9
	TCAjL/DyFO/WCY8kxTXNTK5QW4aSr36nLRMiF69w42U0qtndwGVsTL5CRDIuAupZ
	Q4P7K6VHYnfN8WqfiWpY0lJtMI//kD/TEkfjYiwMMqpCC6G86SLGE8sQk4QVsRTX
	/60lwvLlYb/me5uR2MSShnZUKgXBdN3uDpitJFA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FG/6HBh6fISQyR6In3qWw9tXoKgxvVo6XCQDKSyJp3s=:ffxNe86Lrc+WNJRZF0dYegIIDymckhhObOS0hKYAd10=;
X-ME-Sender: <xms:RXcoa_BT5bBj4n0BtErC-ABpwZcTOvWnWvwS4l0AhNn6OxJVZvf-rA>
    <xme:RXcoa8gdfT_jHc7uNoXn0S0wLTzsyHZ0sBe6keg55B4Dx-JOPLj7W1jlJBrf9fqcy
    8Ya6pQ3viZSRyvfdgc1mM49krxrMbxEubrCSC4KkYSTwxCA6F_o8W4>
X-ME-Received: <xmr:RXcoa_lrUcPbG6ZvMQzO0hzVTQJnAYJ8mgRrJNgMvvnC0SVNBeADZ79AC1jkg2lEKUQe54kIUamaGophMbUmDxYXZnuZZVbbfQ>
X-ME-Proxy-Cause: dmFkZTFHAASd+63+WVn79XGF6TVKrzaY9JaxE9Tj0HqDhzrxA0i4Kqu3wEX3+WrychWIPg
    Nv6zHbR/Dn1rWTNuzzlpkx/xeBX2ZIV37srhx2zY0oL72H5rGi6YFJ04ob78k+L+wBENt/
    qv+rQDDL4U8B2S0m9JnHKoZXDcyF0zL4UHMMqpmkfDGvdI4/Wi3fUf827vDpLLekFoZIsu
    q57I/DZGkiMqmPlkW8PDR/nLe/rUHDrJH0qxCFbP+rV3l8ncxtJ7yt43JGkUED3s4bYni8
    lz8eJPCvEFTG4V/PDkIhnCkWQ7cBUTi4+ATR83RTgB+xlxCNi6qdCNHUPiSv12ArotQ+AF
    qcIfH/Z3g/6ssXqJJTiC2CwTDMIs12UJG7KI9xZBqYjtbH2wpmcZv6Mja0rIKw7jN/NCtG
    aYIiIujtlc/tV48ybIKnPCOFa1dM2Qs1U5Khw+fdNQtFBIRn+mKIgSSQKmTFLx9CdyRVCo
    zHQ4JjtEomGGv5NaWP+Eb5Os/8cyyXew2qSLsMDNie1EyDihLsyqdEL9bgBwG3EZqlp+yj
    IpHhW7Zlvk0ziZxYJWEBPYlRPFnSSvcUvd/JxiC+YoZGnRY9S2RnsRQsdbioruQliZo4Dc
    FjZogrnd2Iw/4h/+5iV7EddrC4XGoqBx49drQPGMJsJELiYpzZX8mFsp+RdQ
X-ME-Proxy: <xmx:RXcoawq9WKER6m0QHW9Q-bcrQtGHBuvR2oOJ0C5bueZHnNsDvtq0AQ>
    <xmx:RXcoawGvGAsX7TFwwQu6IhFzN4z5HqEBqP302p-NOOU6EmiagfibHQ>
    <xmx:RXcoa0y3P2isFYf4MK-aQKVwUZLwwdcO4LlV6CnJ2M2B2R2GGMpdNA>
    <xmx:RXcoa9pmygsgHkgFt6aF4GfNQVtqiftmFHlhtZE3uKYqpTWesGawfQ>
    <xmx:RXcoa3Hj3K-MvXqoidh5x5UGWINYbBn7nvQjayMSPMNrnf2hIDbrigdg>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 19:48:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Elijah Newren <newren@gmail.com>
Subject: Re: [PATCH 0/7] 2.98 Release Notes Improvements
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com> (Elijah Newren
	via GitGitGadget's message of "Sun, 20 Dec 2026 04:15:22 +0000")
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 09:48:03 +0900
Message-ID: <xmqq1p7bv4qk.fsf@gitster.g>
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

"Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> This series tidies up the Git 2.98 release notes, fixing grammar,
> punctuation, and such. I've grouped the fixes by kind to make review easier
> (and to make it easy to drop patches if some kinds of fixes are unwanted).
>
>  1. Remove duplicate entries (two items appeared under both performance and
>     fixes; I'm assuming this was accidental).
>  2. Fix tense.
>  3. Add missing articles.
>  4. Correct a test helper name.
>  5. Fix singular/plural agreement.
>  6. Add missing full stops.
>  7. Miscellaneous wording improvements.

All of them looked quite reasonable.  Let me take them directly on
'master'.

>
> Elijah Newren (7):
>   RelNotes: remove duplicate entries from the 2.98 release notes
>   RelNotes: fix tense in the 2.98 release notes
>   RelNotes: add missing articles to the 2.98 release notes
>   RelNotes: fix a test helper name in the 2.98 release notes
>   RelNotes: fix number agreement in the 2.98 release notes
>   RelNotes: add missing full stops in the 2.98 release notes
>   RelNotes: miscellaneous wording improvements in the 2.98 release notes
>
>  Documentation/RelNotes/2.98.0.adoc | 59 +++++++++++++-----------------
>  1 file changed, 25 insertions(+), 34 deletions(-)
>
>
> base-commit: 2b8f67cf026274450a444a363100d33b45040298
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2380%2Fnewren%2Fen%2Frelnotes-2.98-proofread-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2380/newren/en/relnotes-2.98-proofread-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2380
