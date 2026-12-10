Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900199;
	b=bgLkMj3KF5J4B56cTFudZACBAE28sYs2sY4VUW7cvLrDAyP5hqo6OBSO7RYbvjEDNs3J
	 XoycLTQkm/Kh7qHz4MHfstGWaAvqrgOhKi/e9LV1P/zZM20HqYNaZJYEtHb8PPfHERpIn
	 L4YRiGGIx/pCG9B2Lh/BBkGZWQcWq3XU7uShf0Ky+IquBrYnWS69yTf8MK6GUZmT5Wix8
	 sqNGKpfBp8W5mrzFzHg/tAzqGgXdvkNu0W+wQjmfwIOfjte6gjAtHITcOGEnXGpzeX0k4
	 eioe3/8nEkUOKV84dscHw32998TRl0ygyvVbk150A+yH0AgUsfgc33xAl13pGXOAa5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900199;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=SnyUyU8sxlLgOzeWLTBqVMyuEmnineeIwo574xzMf1Q=;
	b=ObK3GGARdS9rfxXzm6GTAIPGiBrhOi/tH+wDZg/3SKgV7rWqtCyYpURilojvWfcDYx09
	 NR9ANXa531eadjbJOId4TCVD3KJmGKLPk709hnHXPdrWjuTbPCQHdve6+REbIZJIqE0oQ
	 6WQAkCo8MwV24zWvDpUrkm+5xE9XU5g/6LnjfbNL+Ftl4Hf4tQbPpht3IflOmuf4ozKkN
	 wSuTcTr3X1zIvGSm8QO8NUNhXM6CRAvWOtiuX/60ql7Grj8sSdQGZpqWNnSHat5qLV1Vd
	 gvDkphwApZsLOGcLfVg/xd5Rj9uKRlhESq4ixJWzk+rhlffNbRy0sNM49/Mr/GpWLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n4Y2R6GK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="b4sISx/E";
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E15D606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E15D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=n4Y2R6GK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b4sISx/E
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C3D5B1400197
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:56:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 05:56:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796900197;
	 x=1796986597; bh=SnyUyU8sxlLgOzeWLTBqVMyuEmnineeIwo574xzMf1Q=; b=
	n4Y2R6GKbX1Y/b541WntqmTPFAIemGfmniuvJxMHtSpmtUPo1kQlRhzWKpADrbZV
	Pb0KwMmSu/onWixc+xOPMoxxUTeJLZa8RBgFtrpinVFV5HvUl8spwworSizOrjmo
	p2ZysSi3//BQf7jAKCGP2HVsTWurYmPtQBYZ4d3DbruZYMh1I9c3RFEdqskyiKHC
	Z070gvx0psLOxHQIDm2kUfcJRLaYnBWQXy4TT0L0PjXFQ26Ivc+mYaNXn93mmwhh
	YFsWqqxFhUesAh7csdDkLp4T6aCEkW7cqAUlDPORbWrqAp7UwrIDDi3Jwn2+pi52
	Dg7MqEpMGYq7qThBSRyoeQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900197; x=
	1796986597; bh=SnyUyU8sxlLgOzeWLTBqVMyuEmnineeIwo574xzMf1Q=; b=b
	4sISx/ECnFcz5nb4lW4qD0CaZdulPEPohajfZFYTUtVPg4kLVoGFgaJrmv73Tq3V
	UR+A74SS0CvT8Fvo6JJr6BsXtXywzdae+RHqfJpG4TCt7dn401nc+xktIuAET355
	VKW0xwHf6ZQOIn2MhVWgLJU+ZTJGzyPHr0qy6rRNLsjRYguQECIjtyBf7x74Jqco
	7XvjNt98RmgawxEewg3RKNPTRvYfFTLaDFy15Fz9OnBQoXJcfu4qgbSPR9Au1+cR
	q1UntnsdwAk2ZVbEoex/o6+J6JnnOGiXK6U2LiZc7A3PflwhS7rvMEwHV5PSruAl
	awYyPkpCNB9RLEy+46AAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900197; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ljS6kfD67F7EXWQuJtJ+zOBkF+Mj4oylh7PyHbUxoFZVL/T
	kd67C2RaCci2arLSK5YEsA2vmW2xzdQ5dM5571tR9tfaIkjxNC2z/KOXILX5wgNt
	BSxEqcOWcva1Ym1ox1Xrfh+T8Vs+m+GL8ugzb0WWOHjHx0Q2dpNxkJxQbmICX+Ng
	/NRGksJlqnfySU2kj+LWsM3oCGpjx/+woNn1kptWmAKn9NxkMdiJdpFpCsYctih0
	VXHwiaLezhJz99DN7WCD74FTcDLcHkQap5wp6Bp3R19JeQ7rwxSoWDB7mRD6YpZ7
	1bu3wBTUlB2flAXBoW9dmsFuCdJ3AsAp5AeSIuQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+9krUfmdrcMV8yJqobSKV5Y6KfmWArrCphEvMcEAkvI=:M57gwf0hQWExnMm6Pnj45sNNbOg2EnODb+B8ghJiY9g=;
X-ME-Sender: <xms:ZYUaa9cf3Tj2gmHKKf69xesxJvJohwNsEPgUBuNBaceaAREuQzmMKw>
    <xme:ZYUaaxNYiYXd-ND1WijgvvdJDdTVZS2FLFH9d9zbBzHi9-MDe6WIDdJ7CnTl8vWDn
    7cEa7a5hwQZDcw-icDKngaUEAhCC-jUmR48Dnj8f3k8Wh0mafOoSbE>
X-ME-Received: <xmr:ZYUaa0KIaCDd7TqUQLlcgK1oTkF7AuGLrhAI1PTKO0RCq5mPwNWAIGsH7i73M01_ErcCKQ>
X-ME-Proxy-Cause: dmFkZTE+aJumjvQboLOkmZyn+0MS6BlWOHtR0duRafd2rdzgLs4cRisv1ddX/NG6BQbatr
    iltQCFcPfooW+DKbSLV5mxhcp0q6eHkjx455iNv5+AUnxvXTjmluQJbwaYe8Td9nq3wXoG
    uhgZHDs2Gp6FXbwkzVaSE/6bGv8ZXaNYaGUgWweBNtyaPC0TZNcJ3kMZqNr/QVcDI3R6SJ
    BKnqAh5kl39QH9AXgr/eGgbSYXxdttgGzgMkLYPTwkUAMXGnYkPc0oDHUZg1JfwX3gPrv1
    6ew2xpjXKenVhTjLi5ddz4Fyj/AZ1Mw8QRVgNEfBencafd4dDADECiBmElKhdA9J2vBTPB
    g83OjQJaijVPyQ35rFlqIXV+e8LGxAkrKuVg9qEOfV6qpfFQn4tsjYgkFJNeG7YzUdOIy3
    1fz44d95U/Rp2l8WFQhimsl1+iXm1gMvbwAQgObmB3p+DqbLHgs7dX2cMh3PLT0RtswAld
    YJPCupxdCsV3dfmytY6xz/4V1mk0IW2VbuoV7thCheKN6AfyFJB6/hlt1VRKFGndMNJ8Dr
    Jsl5t2nxlZ2A6m9QG/Aht/233XoOPMKGLMdY5ML7dCjQzdNRnCIreAmW0UMAGSD8piflmz
    Fz2+lmQGqb0ND6QoBh3aiYtMj1OlnzMhCJl50XruMKBAnOfq5QKGwUO7Mclg
X-ME-Proxy: <xmx:ZYUaayGZn7ezgH054qUlg6Q7Kezg2p2GKG8yFgH7nGlkTVwayZPUIg>
    <xmx:ZYUaa8RWukShjA0b6w78mkp_vIuflU3Cyf2pxcvcNhKM3ISNiX8Zcw>
    <xmx:ZYUaa-H0kj-ZfsDe9a2Ce0EQrXqbIOUS95K1XikwJugBnWZilx8hzg>
    <xmx:ZYUaa48cldKMWNBv50C5atCB0Y7A0yFtEFiLBNNYsSmr11zC8Xfg6A>
    <xmx:ZYUaa0MA8P7JambAljsa4qMjysHizGn4yfp6uT4PvjHBXMeBtbrkHNnl>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:56:37 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 496cba9d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 10:56:35 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 0/7] fetch-pack: honor fsck config with partial
 fetches/packfile URIs
Date: Thu, 10 Dec 2026 11:56:17 +0100
Message-Id: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr2Jm7Zi2kT9X3sOwgGFqK5GSDhIN4
 e4WvIC79yXfe28B4ehZ4HJYIPLsxYchgTkegFwz3Bl9lxiMMrk2qsKxF7Q8kcOxoR5dGEJEKyn
 qXBeFOWeW2gpSf4xs/XvfvtU/llf7YJq2wc1wXqYQP/v5rDfvn59Zo8KqK0tVZkS2aK7JPfkn1
 Ou6fgE2sA1Z0QAAAA==
X-Change-ID: 20261209-pks-fetch-pack-honor-fsck-16177245fcb9
In-Reply-To: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
X-Mailer: b4 0.15.2

Hi,

when performing a partial fetch or a fetch that involves packfile URIs
we don't honor "fetch.fsck.*". This small patch series fixes that.

Changes in v2:
  - I've now added a bunch of commits to also refactor how we parse the
    fsck configuration in the first place. This gets rid of some awkward
    global state, and surfaces another bug in how bundle URIs didn't
    respect "fetch.fsck.*" either.
  - A new fix to also respect configuration when unbundling bundle URIs.
  - Link to v1: https://patch.msgid.link/20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (7):
      fetch-pack: inline `fetch_pack_config()`
      fetch-pack: split up concerns of `fetch_pack_setup()`
      fetch-pack: turn `fetch_pack_fsck_config()` into a config callback
      fetch-pack: de-globalize handling of fsck config
      fetch-pack: respect fsck config when checking only objects
      fetch-pack: respect fsck config for deferred checks with packfile URIs
      bundle-uri: respect fsck config when unbundling

 bundle-uri.c                    |  10 +++-
 fetch-pack.c                    | 100 ++++++++++++++++++++++------------------
 fetch-pack.h                    |  16 ++-----
 t/t5504-fetch-receive-strict.sh |  21 +++++++++
 t/t5558-clone-bundle-uri.sh     |  27 +++++++++++
 t/t5702-protocol-v2.sh          |  32 +++++++++++++
 transport.c                     |  23 ++-------
 7 files changed, 150 insertions(+), 79 deletions(-)

Range-diff versus v1:

-:  ----------- > 1:  b2cfc4ad98e fetch-pack: inline `fetch_pack_config()`
-:  ----------- > 2:  28b3dae0af2 fetch-pack: split up concerns of `fetch_pack_setup()`
-:  ----------- > 3:  4d05ef8fed1 fetch-pack: turn `fetch_pack_fsck_config()` into a config callback
-:  ----------- > 4:  1a9509e1d87 fetch-pack: de-globalize handling of fsck config
1:  0511174ef53 = 5:  aadfd12427d fetch-pack: respect fsck config when checking only objects
2:  3e76d1767d1 < -:  ----------- fetch-pack: respect fsck config for deferred checks with packfile URIs
-:  ----------- > 6:  4bd85182806 fetch-pack: respect fsck config for deferred checks with packfile URIs
-:  ----------- > 7:  657bb6dc892 bundle-uri: respect fsck config when unbundling

---
base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
change-id: 20261209-pks-fetch-pack-honor-fsck-16177245fcb9

