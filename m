Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505040;
	b=cLeEVdp/qFKYay9ANK9geuiSjK4UMdc4mNJF9+Bmf5r1R+uFlzpJKYVGAECbnaQvTu0W
	 qoE0MJYHVX3DnhKg+D3iL01Mw5SPUYaHSSsJLRTviTmOy1CrMGwSj4eS47YDwAr1TNzN/
	 LGLYhAjwED+tBjEjW+OU+G8tOYg2OM8/lc1Q7WzIXgoGllJzwtYTQptdF9RUmfWevSaFZ
	 ZnHXxijkCB8V9tep0Wyz/pZslQGBlHip8I1f3M3OfYTSbzlsNIAdDp19OfXiIrdBtHsq7
	 fiDn12nlLlXAYtxbv1mp4AMwVLaFsnYrLaITTy/p5+IRa5PoC88mk4uWNgBVoi2T1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505040;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=zbASdXkSVDmqpgOU42JKe9ZdsjdBjRur8f1UqDA1yiE=;
	b=Zmwigzzj/kz3S0zHjVVtk1PFCuT/P2bDaWtbtA1qqc/qT5Ti3nG6hFAiWZtUHVINUnlZ
	 GCjkR4o73CHL00OUu2U1roJ6d0cD7GCKFpoiccn7WM1rrkYJdsqO0AhbFlLnboGwSenV3
	 ZFK4ZMo35Q6R3ymqU05D4KA05ia0M7vEu1l7jZRN746TPCgSWfz8MzFCaZob97moFuGhI
	 upoy2Q5seiGi/Qeotb6t0f9BBnUmOqbLoba0ZoFQ7IXMvlRguCiNsUXJlgoRlQ39GKBRQ
	 cj14xTb+cg/pRuraHWQ5g/JcK9umR9IzoOnl2LhY2Lz2ZeMOiT00VqG4RSnpaLf+Hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daniellockyer.com;
	spf=pass smtp.mailfrom=daniellockyer.com;
	dkim=pass header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=W1c0f9lS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HX2OgI6n;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A86606A32F
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A86606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=W1c0f9lS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HX2OgI6n
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DE3047A00DF
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 05:57:18 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 05:57:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	daniellockyer.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797505036; x=1797591436; bh=zbASdXkSVD
	mqpgOU42JKe9ZdsjdBjRur8f1UqDA1yiE=; b=W1c0f9lS9+E6iZfZTX8JTkVMte
	oGuL9gqlrTh6387jJuNUfTGVewexcUGY27hhq5ZjEJUhs2NLuJqx9pda1uS5gPij
	qc/PQvX+bwnpbJmCJ2/sD7uayzOPp8239Zzr2Qz9tshM+E2tQA8COwn5jJQb5FQM
	Y7a1bWRt54AdazLD1duxz181Rf3tIKvfAVOaffi4iQB1136DUnzWJjnTJ4m+t4KV
	AYnnjQr7DO3PGTzAwAXAdd9tjik+q/TIsXWX50Q90U7pu71bFrBxMdJk3s9WKSAK
	B6wiiMqAaHdUsm52q/KSHqITQueGSbilr4nXSvTJnGiYdmRcW6ckbNWet4ug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797505036; x=
	1797591436; bh=zbASdXkSVDmqpgOU42JKe9ZdsjdBjRur8f1UqDA1yiE=; b=H
	X2OgI6nSO+Vm2ji7rWnYOK0oT6ZgEBTxJzJCj1aYkhtzeaTBpvhnop5/Ww7dbt1Y
	crZwBGEzNvnRB6B36KRpjr23FG0GrQFKQ7TH02EbQqjPqIom1rfoUnBXADRZ3WmD
	HAada3Kn4rcePIQWnQs+ah2czvXIqMIuYGZomZub/mG2CAKHqfu3YgmHDZXfzjpG
	V0DpEo6ANmibojezkG/TbrTRVjAk1F/0GT/+nLljJrV9Xu+PKGKB4r1EUfvCKHkg
	ld7DrS25J8QHKoJLUXUkZ2St1J1ceOF1aswX5aUIP0neFq4nqBR4+I4rLI1KeGtl
	J+0vvxcEx+l8IvnYsTopg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=daniellockyer.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797505036; d=daniellockyer.com;
	mf=PGhpQGRhbmllbGxvY2t5ZXIuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SGWtCDHrn/WgXEmLDHGnc2x0d7wod6K5e9fU8f3RPg9ZYH5
	bO5UgIxVzCC4TfS99dbDBAVNnJOS7MP7OSKQ4Gog8jfL4YYhb1q0SkE/hQPYenm5
	xegkWTUhhqver7K3+TnxIUjwW1SnikrIpHiAmzG+cpyCAGW1OA8puVsnh/KsuEf8
	dj4cwWYK0/EiCxMOpzgVc1TNNzq5g+9Jr4nZhJRUvXtSBuMiEwCUDcNLRFquo08u
	PByADfbAwWcesahz0X0KThDptUWbZdJxEywX5X1RommqXOyokC1rj+wdSRuFx5Ug
	9//HgVs8Mr6dtL0EHvi0m9/lWAOdPpw3JilQJXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YM0ZN/DbYD6XwS24fGcSfrbFAzztVs9ZRxFcALVRqsA=:zbASdXkSVDmqpgOU42JKe9ZdsjdBjRur8f1UqDA1yiE=;
X-ME-Sender: <xms:CsAjaxqyqCnWjpifr6hFdogdrKNNrP8gqOsAcG1mjB-iMv1Olhvs7g>
    <xme:CsAja-cEXuQWWtpM9LUzDjAAmkqvaXsYwHQ-oL7yszGlpCBBArwc5_8U-juH5PHdw
    38tfO9h55eK7njANigzbh2l5ARW50u2iz9O3PJ4BekB5WDuFi3DQks>
X-ME-Proxy-Cause: dmFkZTFC8yKhYEWt2p/Mqjle+VOvGZprwnKGamCbLrxpRu9p9F6ui+/erHnvlhkd4E4amV
    RqmGCkZ4khF8v26CeB/LwV0YFwz8y9urQTDmAeDP/uLvvwrXGV/hsMHPXyfsNhnRkmN90p
    8nX54tpm7UwPVWCxgiHF0+IAbbiaVYTuqCwWiWUMiO69GELjQy8n8DyN+96tzzt8vj3c0H
    uauPY4KkgelAujymkhZFIeqQk278cOFUoeB5qE7ZZFz/2JGCAQ6r91ycUqayXoWEsv5f5q
    7ySOS9cR1ZnBTQQKYLlKbcyunEU7ULxWPn1WMqQ3kltDaEybmee98Irfanq4FDNym4IJVW
    OGhZUenRdMp1Pj7BGgHc9oLId4ehI2vpchWO1u7TVIAOL8QpRUjfWk0WgPrDBiTGGcRPdg
    K1CcKFla9D4AoqEbm+fAqe3kknqb55/MUZE2pSE/QyU7Qw2ZHAmi6Mfyx9XRzsDd8Zbclu
    bkMCsCOjK15SFBYc8Upo5+RvK09E95B3CduoffqC6Ln0uJsMWOjfftKTsBQSD51vfYB1ul
    ghWt/j/RVmc+9geQarFpsfahDNPRXv141s/ZlVUjtTwxUCSGVe/X6ly1RozlNKRtVsG9YY
    LdwrxfoSasH6JPd+zpY6c6w4LBGwRQFW6/u7XW5KBbgmA+D3p8ml7qYVwdCg
X-ME-Proxy: <xmx:C8AjayGFiZdefu-BnhXwKq9Jsy_CuoMgRvYFB9cfbyiJOmYLxCedBw>
    <xmx:C8Aja7HYX1ScebGHDm08RIrvKJAyk2nfTCNT-7V3u5pDLQJJ0VzDgg>
    <xmx:C8Aja_PEC7XodyWeCLyIeqHrQy2hRzaD0hSgjcj-a2Jo5WC2OlB_dg>
    <xmx:C8Aja6Guiv1jZMK6hHeMbk854G4lSzupDtGJvlRDJg_J6B9F7T2EqA>
    <xmx:DMAja_hHFstO5EaqZVP9J4bbvvijxSr1wNGBbGeCL2JCQcQOCuOWqHYa>
Feedback-ID: ifdd14462:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7FE66F8009E; Thu, 17 Dec 2026 05:57:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Aec8Gc9upCVs
Date: Thu, 17 Dec 2026 11:56:54 +0100
From: "Daniel Lockyer" <hi@daniellockyer.com>
To: "Patrick Steinhardt" <ps@pks.im>,
 "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org
Message-Id: <b9333dbc-4501-4c16-a31d-9758fe926bf3@slotai13m14>
In-Reply-To: <ayJDJ5b88rbuTmni@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <06a46fcb03c6210bd8346638c64dc6588ecb1881.1797326987.git.gitgitgadget@gmail.com>
 <ayJDJ5b88rbuTmni@pks.im>
Subject: Re: [PATCH 1/2] diff-delta: skip candidates that cannot improve best match
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 at 08:52, Patrick Steinhardt <ps@pks.im> wrote:
> Hmm, I can't reproduce this result. The proposed change _is_ faster, but only marginably so:

Great catch!

I checked again and I could reproduce it, but I did some digging and discovered it's because of my local version of GCC (13.3, default in Ubuntu 24.04). If I update to v15.2 (latest major), I don't see the original performance issue and therefore we don't need this patch

I don't know if there are specific requirements around GCC here, but I'll drop this first patch in the upcoming revision

I'll also improve my local testing setup to test on an array of OS and compiler versions

Thanks,
Daniel
