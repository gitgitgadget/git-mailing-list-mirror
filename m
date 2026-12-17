Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491486;
	b=jkI2RtNqvLmBCJJCKLswU+vPaJOEsXqOIGwQx/YDwIImJQE3P33MX3/EyXWEnTFh/OnM
	 wFR3RzrpY73zC/avILWpTFOYeFQzutLLSrvUUbmghDH5hcJV+qdEiIFZpD7tLLat6XABj
	 Er/66AkwRWU5lQ5xvFwhuqMNW/XwYVwZFp5GZInKEsya8MP18E++iZ0nNdFaqUpcdufkj
	 6axIn2M+JaYUgxJW71uoC2ezYzj7lIay4AGZ0XhWYlrAd6W0uCg/R83uVnALT5bjoDmq4
	 1q9Cu2PW8Oauhud75oNUPVAY90JFrCjOuflt8fGZ5/S7vqGFZ2Bu2nBDmZg7+Q2gRDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=3FnGsMPCZ66/4ULncUI/Si9kWUKlRbRfHM62HqWv4DA=;
	b=gJ2W2luncOZp0Hq3E1GRsgsVdpEMv8cR+V6RWyW4IifSX8pMecTkpc8nUaG2HPnXBSjM
	 e5cwmlNJPfUTfS2LDNytujF6G3dT52Piv8GBNW45rOx4xays+AYRdU6ad/Qm5c7PC9XAt
	 okqlASXJ3hPGedgeypRVBIZgdS7NwQ99t84EtKKOH/X0RxZyToigLJjluEjEWHMwc9Inc
	 SOJ7ohYZZpbrvtdCsug5tKFuAa4rwbB3gP80VVWWpETlNwn1F93SFrwgSe6Aqp6MWQfTJ
	 MUX9v0DDUkfFzWsN3NXPvszaH6uA7Zmxmji7gqpKjFfC6sUNOUTLbfhucSqByF2imGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OKECY+HF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ik6QBGgs;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF8E606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OKECY+HF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ik6QBGgs
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 72F561400122
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 02:11:25 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 02:11:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797491485; x=1797577885; bh=3FnGsMPCZ6
	6/4ULncUI/Si9kWUKlRbRfHM62HqWv4DA=; b=OKECY+HFuSn/hkLCaXEAkIYF9A
	vIVLuFMBT3Y4ggOeL36x0aMSihMjQdrYZC+B8UChtGVqlckwgSEonrVAlkLJXnN6
	7eDCCJIuLZ/dRDyj9oj++xBiQ7wOTM2ZASExMMYQ/2NxbM2kMNPHQdFnzLOH80rj
	7xZvFcs/e8kf6G9vREH3kIs5yvLzNcAsOIzHn8Y8SMy1Bm5JIn11Rgw0rzRbdxlB
	vVvh1gz3H2d2YnGehd0iB4UOAVZzOorGHh1FVUCfC6WBIdJfuRUlqEn2wnQp54yF
	ZbR8YQGMA2GDr/4L6vbmIqSjzRlzkztND1XuXnq8Lm1ZsUgoZjNbeGAQ8xvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797491485; x=1797577885; bh=3FnGsMPCZ66/4ULncUI/Si9kWUKlRbRfHM6
	2HqWv4DA=; b=Ik6QBGgs5tyVSicMiCFOE/vwW0oSlGZ8RCA7moFEBH9GXyAQJf3
	mahHEXgV9DO+pBP9TCP2FM2t2r0yiQRB3PrcVvz/g3OqFJU34+3G4fvEgon5V2M3
	zpjjdhvRvz8I5AlU6pxVbae1areTsaa8IxkKNEYtVPliTb1t5ZL4PEBM+6OgcYdO
	bBeHPz5s0jOx6D8QylyFn19OCmOZwN39pBH36FNHnDrlRi1M2aDUkbXTSIjXacPZ
	2h2SNLlzwZgpc2PfG0WOzGmQ72In96DB2S5r5kslD5vPJEGbK4ASSJ1b2ygUm6jT
	HK+58OcjirA3VPgmfAmNlGLTEQ87GRixlBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797491485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cW0vtmeyQaUMbdI96EzXHNRIrw7SLQ7terVhEnP0uJHoVwq
	mjbB9eQmUNND9+PNXoEBWuanKIPHN16Tr+iWhsM2PZbjn2qu+IRZ0WKuOxPgQzXl
	tU1Vh/6HwEyR4vtph37h4wvNE5K9EjqDmuRn1y9aEIPhs1Lrd93a8we//kdLB3EI
	5rEkDqb6nSydpU1nKnv8RFPNIP4kuzlEa1BDDSG1hqH76CJgaOdn9IarnRfWriPC
	IrGPx+gd1R4lRAfQ3Xblf2FoRwg6/3c3VOMQcOJvcZ1PuD6+vIqRIwNPT2s04zSq
	Z4Pui7FOfRNyDNwFOVvnZasS8zpBjUf0f9pIrTg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:IJP70/edL4O19L+FaBk1EJ7YU7HzEsylGPyaE6iqhrk=:8conPYpmT0aM9eA1eKKBp95od3ZSSVX+Wc+LxufIIuQ=;
X-ME-Sender: <xms:HYsja522WRqLQOjDQ1O10ucCUwoq7lk5TlbmfvpbaoUwBhxeVKIhkQ>
    <xme:HYsjazwQcUi0O7pVFYWRpAnB1ha2sUFK4nJ0TrIsJgiI685ojE-XwrKYT6IcV0YjW
    JPTfztGVEHicVt7pQaToJveLEZzNFZ90M22ZqTSBWaKuhuU4HjA0HM>
X-ME-Received: <xmr:HYsjazsszbR0xWjjpLO9z5ODVMhEnE1Gafp6LslEcnZpuAbmONrOIRQhNGFnNPfe2qEYJCb1hFQ-IS1iZeHR_otEbaV9cCI1ew>
X-ME-Proxy-Cause: dmFkZTGd4YlzixCGy5yEZlEZ/99r5fmpkwLAJqZyxptYMQ2uZx5KI8oKP1yWgGG5LXTsYE
    ydDlDHnZt2ve5C62XeyWXgpb5FeQXWPILq9twc7nCXEyoN3DLDCG2rlraickrXAt9klRDY
    RxqOIDfyqHw3MSVSadQZtnmdaTu4Fm2OFPOTFHDYgwkXmNSkWvQXZPx5EzXNTQTOB6WXTe
    jnJC/a1z3YCbqRg7BwDWm0fKnxkBwIYKbYlllbYsnuXLCObLuX0Lsnyq9thkAiOFGNLx+4
    ew8zfIyyxAaUU8BzdOaX460YFGY/SKFr5gvDszTJL0lOh3RKoaUKTHYeSSaY0OeFC8z7i6
    /LaFLbUKL5Ck7c97MLJXH0XvTScc9N1GzKIwXmMD8WTUURmViaiAAa4AltppVGVpzAxeKh
    IvN0qowc8fif6et9yOhw4KEKuJ+19oDZarC1A0LkyIpEelSq1ro7mnP8hrYIoeT9BuiaC0
    q6alQbdL3mE9QN2vTVm7okd8rMwA9ZMQwIQNOqylrmEdCS//y1bLFE7x+dpJreQ55x4Hr5
    Cno5rDtkBSlXu88udI17uh8m2JXESVmU0MKLftb5skddMTah6sne6CWu3dONWPq4n+UrNS
    qy176QvRD3Sj9UD94yeLMgNPOLDtPqYbvSZm25SBElU5QWJZ96Eh1WyWQugA
X-ME-Proxy: <xmx:HYsja9xGaiVO-rOE9eukvQ0icU8mwBpx6A0Ki7V3FeKXwi-k-7W_Hw>
    <xmx:HYsja-CiL-uGRWBCfinTppS90K_d48HYpErxMoPcsVyy-v7ZkKKSUg>
    <xmx:HYsjaze4TeXxpf4Wk4HkF-a0_DZ1p2o0YxBbkZXfvNC7cp8cVBs0ng>
    <xmx:HYsjawlQVQjc1NDlR9xe6Fg8Ay-AAgIPLTzp2xtWABa82eBpWuApig>
    <xmx:HYsja_wczYOnDzTSo31_b7gj4ik1ir5Twg3aBrxT942WryeLWG4zSLqW>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 02:11:24 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Jacob Keller
 <jacob.keller@gmail.com>,  Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v4 0/4] clone, fetch: reject a negative --jobs
In-Reply-To: <20261215081001.838503-1-agab0323@gmail.com> (Abhishek Agarwal's
	message of "Tue, 15 Dec 2026 13:39:57 +0530")
References: <20261202171328.805150-1-agab0323@gmail.com>
	<20261215081001.838503-1-agab0323@gmail.com>
Date: Thu, 17 Dec 2026 16:11:23 +0900
Message-ID: <xmqq4iccs7ok.fsf@gitster.g>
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

Abhishek Agarwal <agab0323@gmail.com> writes:

> "git clone --recurse-submodules" and "git fetch" do not check --jobs
> for a negative value, while "git submodule update --jobs",
> "submodule.fetchJobs" and "fetch.parallel" reject one. Following
> Junio's suggestion [1], this series adds OPT__JOBS() to the
> parse-options API and uses it for clone, fetch and "submodule update".

Everything in this round is as expected from the review discussion we
had on the previous round.  Looks good to me.

Thanks.
