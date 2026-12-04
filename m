Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399367;
	b=kAN1UiN7bSQOnVN6V0zY4K6UOtuHt4bsfcx8MzZt1qmbKS+lgqMCOmMdL22boL0lFgCO
	 YI3FpqT3MWRv6ZTCLJls313gpEAxV/mpjXIykkxxvvXjc8x/cGs1XjQGz8zLfVsHl2zAT
	 8fbqYOoHjB4xuLMTHs2Ldu3gJ+FL8k/KSl1GZI5tmmnfj2NqBvhq5umPFGs5twUF4QPaO
	 Wm7MSqmdmZCfy6aiV2uVAvAIueCNFP5164WurjLNOi/xvZqbWnm3GLb6zkv8uqpDF/Yup
	 Hj5hkTDE86hNDINKCPJQDfOJKm5PWC1PQ6FE1o81aV17+3T185e10QNEGruDqCqm62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399367;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mWKWn3IaGndEEIpfdcXSsAeUqPTLxNdoodq0mVoMfok=;
	b=oE0eQ2Pk4Jb1yiqy1YczdlQP6SLpf/OpXMqoyaNDB3Lk7fDhTxlruWPVYCzrY0sDt7pk
	 r6hM5alFA1945OooP8IGGgUbeNcCET5pf06hxFaLrCsUbETKNVtc0HS9rdOWtIKKNotIL
	 f0qL+DvKr89DRz6YsW0PPuH15SQMHiJ1fnZXTBiSTltQnsQUmwS3wx0p08QRtsVzRFTmc
	 X9bcXTPqAXvJ1F7CgOoy75SOkzyIsqcwFBWeWdfpzLN3vERiZqkqm8hld8mvZmRaJG/Hp
	 sTl/cCSMOk4wezAi4z2vp/dxuK1urT391AR34lUIW++Yg1GeJMojnvnl4fNZ/WNK0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EG9uextY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N4stGxBA;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C0D606A32C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C0D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EG9uextY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N4stGxBA
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 058DEEC1536
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:49:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 10:49:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796399366; x=1796485766; bh=mWKWn3IaGn
	dEEIpfdcXSsAeUqPTLxNdoodq0mVoMfok=; b=EG9uextYoE9FC84nk+49c7UWe+
	ej3oO+hor8+z5XhwDBKE59bvraUtrpDuwz4k2vG+kXdt6eYQssQ/AsY5oGjg+eeg
	pu45Rq9osNRsp3hmQux/LoTAfkYuwBLcJJkktRW07l3XamD/vCWjhh8yIb/1/qaL
	sB2Ephlfid0xZbkPkRaaRWpxg5jo3BYXq6JGka0BJoyluDxqo8k9h6R0umiggkTe
	oxa7C35+2SEDjYJrRQ5cScCLdPJv0XLWCSMEA4rMZ3VMqkFkGYZ7+FG9BiGHz9Qo
	HW0YJCY9AQ7nQMPKqGl3beWgHtdjG7biTJw9oekVyZsflDnfz8QOBwNl97Iw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796399366; x=1796485766; bh=mWKWn3IaGndEEIpfdcXSsAeUqPTLxNdoodq
	0mVoMfok=; b=N4stGxBAs1M9IQJoYJwF/T1D6OF7CK6np4hRx2Cor9XWyjmESPR
	UuvAE00L9NiVpvBZEgQA2dfSxEZPqBtk+yMEdnt1X2iyRM8c1UwVoSCuw63UDqbx
	PwhRQOR1nJ/4swIjrknCkrg3lr4wpcQtSzZJWPGj9HTHhkpPWk4eZrBzLD/4vTf5
	vMc3MqSwMOMhqEUCLtj7IFBhlmo6lgF/xXiVgaX/aNFN6hvVVenPi87kqPPgzmJ1
	jGVs6lhkkUcwjrGbdNUbDXzaMP5h0MxJngZ3xoyr13SBgi9+nGREgU3ywLjUFJAu
	qhxXiLhPiEimmrUVGbFaoIxMMcvRQ3TYekg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399366; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hgO4Z8otz6VvSrYPIqv2Va6hvioZXiX2qA6W7Fsn8j7Nb6u
	C9LhOCNp45nqciOBtQ2k45Y2lGOHutx+dzxUQ2eGzCnR5BPI2HIlmfJHwucRyVPM
	FsmkBEQOuNQXvkdgomd/AUJkEzfqqKlhd/kCFzAHfP6G5qN0pPitCM0Xxk/UO+mX
	Oq/VFF3N0GP64FbqLJ3hx/g62zqlfmX2vC3GlcG+vQjYG2lsyM4pLBIhfCQJrOEN
	j9dZbVYpKcm59H0op/917d6w6lruxCyKQZCwTEbiHs8cXLoEXEBNWZHcqwtWcoSR
	tXYNeoFtUfNpkCQq2H4uZT08GvUXKtsIc11HVBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/EdWSs6n2sZ/eKJaTMsi5Bp5NmFmI1CxBNygcLMu9V4=:jwmbQE5Es07uDoxMSipIW5jLATxs3AfMmFLtvDummyQ=;
X-ME-Sender: <xms:BeESa4BWV_0gqWbDRvQDlcsYDQ5jFES4jjaPMDTgd2eX2tJot0xDoA>
    <xme:BeESawh0euwF8FJTtX6V1aXVPq-i06u-tjpCNM6ZybFUe2uPMfIO9HqRk4OKI814f
    DYW3Wum2BnGcdGrhm5FapapplfoTJTBbCzlMPk9w2QIuTtr2mM13yY>
X-ME-Received: <xmr:BeESa5ONC9BfXCNGPCXFQcHknLjA-KBkpqC6xQLH97zpmH0hYUKXJnOz2COh3UuRYIGVbg>
X-ME-Proxy-Cause: dmFkZTFeEjxxAnJDSCnN/VBTtTve71zTzGbj63sqa97Y1tyIdy8fHZobAPeej+wI8u8DWj
    FWOkm9+cCd7qwLyBEA9No3yatOU5SWhrg4xovdupn08N/+3Fh9dsMGZyJcoA28Yd4IyTTK
    9txkEen1GtcVv17zb0B8/tKMKB940yp0Hf7xi2KIpUyWz+TzJdB0JZRGxXtDNHAlxJEIDZ
    YOk9gpWkfXLMNMaH6JJwQ4Wwr2/8fc3rUq9lspRkzg6owgfxId5AfsfzEaLGp1v0d9mpJU
    a1ugb2C+f2Y04pssupvEuKbjIrolBYZULet+gleqiXHP9q8do2cB+GlC96Nw60MNe2tUTY
    yl+xm4d4TjsZOBt0DqGnJ4gmdfrx6AQP+gTEgPycsjiWN8T4u8PJwIXXCzkau/yxXVF0se
    8L4T4VcU+PI2fxBn2Nd1wfpnq+JeE8MqOG+TLpyOAvAr25xnQe0w36ouhUkXCb8+Y2L51y
    F/5Jk+vllH8FIBL0KhiV4KX1hYnZrLQlcgwImdLQ8PanvvffibIMu6OOuDPsK8ccmrk6Qt
    nDI79tfbujK1iKwTE9bICms6SiZs8aQD7ySjYvAeVnPgT9qmEhsdNLs3XyapbW7aeFLyhu
    iq39plny/FpAQg9Y/TEs0Xh1DkAT2R51ztOXDklrisFz1Zn7rFLxTU2kYT8w
X-ME-Proxy: <xmx:BeESa56iexv2XxkXROegcuNVj171akcwEr2ruVup6PlpKEsX316UcQ>
    <xmx:BeESa_2uLJ-hN-g7DUl0eMzFFyg2mAJKWlmm-DpsfSGdJs7CvkgC6w>
    <xmx:BeESaya7EUDF2jNZEIfmZGEMGfXZK0g-GLAm9s_CkACA6bcOU2KRuw>
    <xmx:BeESa_CFTYyaNbOMTW2tJ3GYuvQ24q-gn0c1UjXWTdtRkki8pbVBNA>
    <xmx:BuESa7akmTZlJfmk53SGPdH0zoYT57I4uW94grHEsLQ8-isrJRWRdeV3>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 10:49:25 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f7ccc802 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 15:49:24 +0000 (UTC)
Date: Fri, 4 Dec 2026 16:49:20 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 0/6] getwholeline should clear the buffer upon EOF
Message-ID: <axLhAERdAK4Wd3u9@pks.im>
References: <20261122140347.41990-1-gitster@pobox.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122140347.41990-1-gitster@pobox.com>

On Sun, Nov 22, 2026 at 06:03:41AM -0800, Junio C Hamano wrote:
> This series, which is structured in a somewhat unusual way, addresses
> various issues that are caused by a long-standing API bug that the
> strbuf_getwholeline() family of functions shared for quite some time.
> 
> When they see feof() on their input stream, they immediately return
> EOF without reading anything (which is good), but they do not clear
> the output buffer.  It is not strictly *wrong* per se, but it proved
> to be a rather error-prone API contract, as we see in the early part
> of this series.

Yeah, all of this makes sense to me. I think the best argument for this
series is that it also aligns the behaviour of `strbuf_getwholeline()`
with its `strbuf_getwholeline_fd()` variant, which already used to reset
the buffer. Quite surprising that those two variants had different
behaviour.

I didn't really have anything that warrants a reroll. Thanks!

Patrick
