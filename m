Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691486;
	b=Xo+EU5bZ6ErabXwyo+IcICthUq4bz2RFq2nahAhJWjvjm1mVGB2waSUmAyVL346urIz7
	 HIBXJn6muQl5kw3ulZauctsFN01soe8wpa876EpyXAv4aFs06ytLtDD6xPeFvxTciK3Ro
	 0DRTmlbli5LNm44NodBx6g8Hy3xd5OfVE5fqlFBLeqeRS/bT2/6BE7HArQZMRxxIaNjXp
	 463qoz8RT/s4H84ZwQhOdePD0G0k9VKeXpnqFly0zU5jRBsloWcFrHiWQ+yEYihwmf6N4
	 Z35VaxMQgA4IDRI5liR6Wr/KhPgurvhJMMYD+gg5r3qBNFVB27anqKcVxH3/tQYX5gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=3B41Q7P44vsI3nZykbu9dUHmClhHzhYEU3Ct3gm7McE=;
	b=wS1j5t8VQODcuKFtFd7+FgW7Uv9ZPcJmUF95ZGLb/c8xo2H3OaNEegW0iRSmAoq1tLMT
	 uTapC9cQGbwgd2ITKeSrioHhsaQJG13OD1v+s3ManbCj/C26iFlr8x+HtUAd3RHiFoueD
	 /HK+ctbphIzJrg4BhvZWZc54qw0VZX5Phe1nYnpSOBY/BH0i57S1NqSWLxQLeNVGOcDdG
	 YE1cPex9TBnXNMNiX6FXMkt2pQsY/J142oe6JDudu+eFjQN5gbpZJaP60sTql+DJgJuTI
	 q32mTjk4masomHb3vmeBQdziA/nz0t/5uMk3t/U7pFuA8MgHEML8eRlcvV84juIhcRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=oV2jcRoC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=otiUDvIB;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE122606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 00:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE122606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=oV2jcRoC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=otiUDvIB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id E20C2EC01BF
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:58:04 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 19:58:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796691484; x=1796777884; bh=3B41Q7P44v
	sI3nZykbu9dUHmClhHzhYEU3Ct3gm7McE=; b=oV2jcRoCyRoHfmZ1StIueA1C8c
	FzvAX3ROE+RS/8a2Ep3c+Q0dRVFgVmxi1qC3OM7paXg0Gdx1Satquwk5AulusxX5
	o2kiRNZQS0wpMpJgSzrE/fUnVRSZKUYIYP2kn3ERQ4ddhJ9u2FjGZje/FBgmHiEP
	DCnrEX4VPNIhNITYKUgnlubfx4Un+mjI9reSMtCn8xM+cvcfSU1t+fj82vnK3hxo
	9mdBKfQp3m154VTFMDETaJzlMpK6amnXTBgtojdI7azkI5Wy7h/9imJKfhGEuHKO
	oLY2zShbx+nf4YAJQJVoiPzGCb+IcAqzRRJrIlgDKvHocgq+NiUEED+MOf8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796691484; x=1796777884; bh=3B41Q7P44vsI3nZykbu9dUHmClhHzhYEU3C
	t3gm7McE=; b=otiUDvIBBMkQAE2NaQPnMperjFD92m8wU31CB2oEfTktbd0RnuV
	hlt0ULzpvrxsJoPXbxZ1ZAWaQzWR4DC2U71wW/gTODE04Uee63XtR7xG/rZQM11p
	xjaXrd8q0d/oUJrbH2fTVekJVDxe/zRxvnlaFZCUeGxGY5wmm07cZHbocvUFLx6X
	QPBcrO1566x0VytjpjirlzKPkw+yUEh2VB9ucXxOur/fLLDgDbg9fYJMI3hvKgZz
	mKtbu7/wg/XKvlqwVTkDbEpY8J+cRJKBHqB7ylAMxVZrZ7vZxcFAan31aucJmGRu
	U11m3CY/wKr6yWL2r9s8q45ieMgYm/GNyMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796691484; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Q/IpKuJ53dkhmqXmSpe+9clIlua1g35a4XgsFmSLfnf1EeR
	G2EG3puyDhN8Zwlho5vCDD2EGgo2oWjRuqwHO0nqouoYGJRMcdKNhQWHpBO85nPy
	sciSn8LUUuovD7Tn0RQs/Cmpd8fMqyFYmkxTpp287nnYNqj0lb5Hj1sgdH+e8Wsb
	vDwfCEyF2uh4pIYsX/92v6ZbmrfPe7Z6/w4ovCKgCGGfyTyjHLcWNuEOjoSQ+2f2
	YVtpuv2gJTY/THSRg5id9TRzJF38upv4kdgS37jxGxHxEa3AQfvUR37kIMpL4ZCU
	yBIUSbmu/3R7Of6bZ+trvdgJxrMzi49NJc95n4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:K6PBpjsQ9LGeelR1LsSdtuUtHW535b0pGl71GS1vqe8=:hHKoLPVncvwXJQwoCZVwwFPOwStg2bhHAh6t0q+cVAg=;
X-ME-Sender: <xms:HFYXaw2nap0Fp8MBco662-wlbslIhIvX7SMFfCi_JwLvsD6hyPyq6Q>
    <xme:HFYXayjGTNBHOsCDmTI-5GUTlz9T7cdX3IIQSIQvJcmbzeVb5L0I46lxPz00Te0Pc
    ljsXUHbKwVF465lqu39VZ_Vcwtj6MEe0BIIcVgpuhpf1TSklXuHmA>
X-ME-Received: <xmr:HFYXa2RXFjzmJjEkWtSbAyux7eqApWUvn2fGHlpgPiVXq7uaXTRgdxnKf4jHqJH6D7ehYIfMfHM-r6PxL42uevHVuHgO7PJcTAEA>
X-ME-Proxy-Cause: dmFkZTFQ9cmtdbAyOq7RWangdAW2Dvf77Nw3lZm+hrDEE6DftC4K7mJf9sqK43KncuspRA
    TOKQGEw1pcRzKdMpugRKss6gsjxtFG6ZRKWMVCGQUNVv6gjprGNpMQHRj1KIXbIPjccvsR
    NPaFFaq6KsWWV0hRQZqfA0pr1LUSnjM6/7BW3dAkWZME50Jy61Fa8QlMKTqDp072X2Ilpz
    VgwCsJBm8HLloXZdCidb3yugYMH02elcbHEAGIG4y0qysPJrcqsTpS3bZRNCen4Yo3EQdH
    FCaIUbKAmgCR46Dm9EekdyfSmrZF/whhK+d1oRTWDV10JqTp/fEGUKNStRlwjBw4dUt0NF
    aOMm+mD2tyjCBO5topg+UQ8P5no3ad0pn7GET2ufvfuFFf3z5ypHUOmVF47OeJVzZHh6jm
    UPr7HQY6hiMrNPz/No5TFPIHGxoVfGxLxDxcoQDIeCIOxK2uqQqexBctLXkc5OLGpPwiMT
    hPY+hiAnwpNnZBtkDVemXYuqbVx6Cy3LklnJQCQaQwaBfEb4hTugOYYAg/V/aBT9Zey1G+
    8w+tAWB9dtBaLD/v5yhyp7qFyOIwtX680P3NUQ30E+98si6ODdLYUF5wqz587nq9i3gGDb
    kNz08YXYZS2/IdHSEYBS/jasOeuSBmJAc2Z+4OSQ8IvVNJtrHP7W6cq42P6Q
X-ME-Proxy: <xmx:HFYXaziRAdkf8qYulEiIrqcTwU25nxDUgB1HKEx2yOll67NftjfIaA>
    <xmx:HFYXa26gJKiAuZ5S8bNJ04wbajgg3Xhkk54Ibnw8mPE2WHCO6QOWjA>
    <xmx:HFYXawCktNMzNaqf-IcHrWj6KPlugHJI_XW95wafnCq5AKIPNN5cmA>
    <xmx:HFYXa9bdFA3rgTTmHYFISLemU5P3IZRRSDbiTu9E2xuqiuxotOtl7A>
    <xmx:HFYXa2iyuEglvwa8OKjyk2x5e0qo6Z0v_H5UK9PZrfNw3BimlwF6brT9>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 19:58:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2] mktree, bisect, remote: load the default config
In-Reply-To: <20261207050311.23005-1-amanganapathy@gmail.com> (Aman
	Ganapathy's message of "Sun, 6 Dec 2026 21:03:11 -0800")
References: <xmqqwlpmf1ti.fsf@gitster.g>
	<20261207050311.23005-1-amanganapathy@gmail.com>
Date: Tue, 08 Dec 2026 09:58:01 +0900
Message-ID: <xmqqwlpkzizq.fsf@gitster.g>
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

Aman Ganapathy <amanganapathy@gmail.com> writes:

> You were right about reftable. I ran both tests with
> GIT_TEST_DEFAULT_REF_STORAGE_FORMAT=reftable and they failed, because
> "git bisect bad" does 2 flushes there and "git remote rename" does 4.
> So I marked them REFFILES like the other files-only tests in t5505, and
> kept the exact "count":1 check. All three still fail without the fix.

Hmph.  I have a mild preference for the approach to match "count:[1-9]"
to ensure that we do perform a hard-flush (or more) regardless of the
ref backend, over the approach taken by this patch to completely ignore
if we fail to hard-flush while using the reftable backend.

We do have the REFFILES prerequisite on one existing test, but what it
checks (i.e. origin/HEAD.lock) is fundamentally tied to the reffiles
backend, whereas the new test primarily cares about fixing the total
lack of hard-flushes due to not reading the configuration files.  Unless
we really want to ensure that the hard-flush is done once and only once,
the exact "count:1" check feels brittle, even if we limit ourselves to
the reffiles backend.

I dunno.  But this is fairly a minor point.  I am OK with this version,
but on the other hand we are not in a hurry as anything that will be
merged to 'next' won't graduate until 2.98 final is cut.

> Sorry about the date mixup. It wasn't the timezone, I used the
> committer date (2019-06-19) by mistake instead of the author date that
> --pretty=reference shows.

Thanks for explaining to satiate my curiosity.
