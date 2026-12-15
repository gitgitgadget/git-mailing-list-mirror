Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342530;
	b=PVQVRcJNMw7KhtcvOIeOQEI/ilFP3M13gko/4rJ07EyMRRSFxZflbedtEXqxlCXTC56r
	 lmvREs8dmTbArFsH0fHFaJ9q8qgZ0m4NXa0PKPLiHB0dtCTimMQqpP0Jc/YkJJrXXu4C0
	 6RoW4g7lIo8aKhIUJyVdTcp9BzkmfbW96VQBgbJkSQz8X0EXxBv7iKSkl8c6/RFE3n62l
	 aG1+2uaSVD9A9t0rP2hW4wJe3NLd1a4QKwVcpro8hGV5VTLKLRSMsxIu+PIR0SAMHNZsv
	 LaZ1YA/o4EOpP9VDb8v7bsyHJPrdUDlKVZ9T1mH97TGKHhGvGnqSiMOFfZwZaZqrOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342530;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=culpHg4Go/8cWP5gBTlo0s1DHEVFQvcaOUmOIsG0L8g=;
	b=Emz7F/hNQZyRD6IOHSNkDAkyleymfoIoMsOLbw0/kdg32SHbU6QkuWyuiORLJ/yxmeDp
	 DoDOxm3iaDH/wdw94yhL4DLl0XLs0zaZcdNMvdX0cxvpyUAs7fG59jQABuuSzgx5bkxYo
	 rbCcFM8eExP3LkMBoiW3gef1qR6QRMwOrbH00T/dB4ybqsFGT9vg2Lseu/1Fb12k4yy3/
	 clwKpytiXgpq19ZDBJaUUGCE9Yn9TqRcl+PH/AXZzaWdlPopbElp3Ib0eZmsHv6gv5ytB
	 HnY1QOtW00VwMqxvP4xhmvW936ORfa8/Uaw6mMk9cXoO/0BJ1Zdb/csqwhtUs2PizPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daniellockyer.com;
	spf=pass smtp.mailfrom=daniellockyer.com;
	dkim=pass header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=t6N33dCq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HNBZjr5Y;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56CF606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 13:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=t6N33dCq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HNBZjr5Y
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id B747EEC01FE
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:48:48 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 08:48:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	daniellockyer.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797342527; x=1797428927; bh=culpHg4Go/
	8cWP5gBTlo0s1DHEVFQvcaOUmOIsG0L8g=; b=t6N33dCqZmXt7XnpFVjEM12zzF
	mSNAATYtzaWUdl5/jpAQbtyJHNOyG8pn8wYdent2Pb2kT9hNi7QD3SqeZOn/5m8K
	67/aCUIIEaLTS8z8HOmJAzRAkX+bhlEur7TGwj88cA+sT0SVvN1cd0dEkb254yGe
	guIRzgo+gV7aeabTHjAobimkRqYCvhY/VNF71KLC3nLMiuuJMkFnnL8KVgrU+Y++
	iGP45bx5cA3gyki00qnNYEDsbbZUCPbY9x4GdPG+XCs+6Pu+4ebTjGZjQV5uzFoU
	8RwwpLs6Dm092mB4u1f/+ExN6rfBY4jORJjmv/Vlvh/xLluDvY2jLbp9FK1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797342527; x=
	1797428927; bh=culpHg4Go/8cWP5gBTlo0s1DHEVFQvcaOUmOIsG0L8g=; b=H
	NBZjr5YrsrXKcL5etckZuvk1X5b4KXWrtmajL9guogvkrTdc5gX9095KERoQZOSV
	F4/DjitTXo5PdENpZTh6NSxNHKS9fuWa7SBkzfibtllxuvqSibaqDJURF/GQPGGf
	G0hiO4RXlduYOn46zY6pnLxlUhHOrVeHJCJjxWaVWV+BI709bMOLNhV/oIFm5UQS
	JUWM+T2qgIFAXmudxhdngrM9GyJ5xdQHDz2mRPLkAGd3YJ5tcX39nCXhOTyOvaFj
	6K7JBBGPayPJKJdYcoB4umSrW4bO42XHYgJjNxN70F1o4D/4qE2D0HwVo4IOm0fW
	UtcdlQ+1XRcnTQe1wqzMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=daniellockyer.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797342527; d=daniellockyer.com;
	mf=PGhpQGRhbmllbGxvY2t5ZXIuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:m6jabjcnGAjKNay/ooai+xnv5T/fW6PrhrPGyrcKrZ8pChj
	JMX0NvAVQBEfwzU/U7WP2PL2yoA00sHP/FTT2Spy4BvUbpBTNamdCmyM5OLuzOq5
	DJOXh+tjGBBW/hN0ukAHdGzSSnU3furiBYc1Luwi4sZtIh92UHfi5POV1QlNUwfF
	WNF/Pr5FkyiWouzwT9O+1P1N+ZZyK+gM7zZiICQ0es9jp4boSd8jvYfJR8+djBmy
	Jf8bsOxza3VVXWBd0msHHFCONkE7Lj5olzp5ZAJS5/tCVyKe6Dz+oSV5NRnJlEiM
	//U+tO/j6zq18unsXO0hXm6oOHPPvQNuM15yGhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XWtkLgCj+LwWx/EdtnCN3gC8xx3cD+CUPGHVd26fdTI=:culpHg4Go/8cWP5gBTlo0s1DHEVFQvcaOUmOIsG0L8g=;
X-ME-Sender: <xms:PEUha7jCCaS89PQdqh0a_LoUvpBr_5v5oGwn8yf35qCmPCrpVrpDOw>
    <xme:PEUhay0MSIqvOr7nAtitzxI-U2qoMdruaJAOJZRkRxHC1OobvS0Bg1ebHVn31HM-X
    LfmX4CiKYYFi4LkiPXKWc4wmpsiG5RrEpdiupGfhnCQeAnuDGMb7jOz>
X-ME-Proxy-Cause: dmFkZTGJwgqDl5RFGqNCPcmFuTS3oq/H0NGWhyeaQx9ATqLA2vjtLxyKd/bemw3r4BkN/Z
    0XeCKtxgHWF9mC0ik88n1XxMcKAt6B/xoEx7WdkKy6ivH+6VLX17SoIJJ/WqX+IaLfe+Xr
    VR9SW+j9R0pD/reBG31N7mUA/7Wm7Mq/LE6x4Ua68buoUq3zRJqOM2Tdr7k17SVZo1BZXV
    cqrDUkzSrplGWapm6pfS0AFPde0IbU9rzGU0leGoKw78jmWAU5+OAVg1Odyvwr9sPFQwT2
    zuBDgux7a4GhRrwwAoOOtVu4+U4lyb4ToVBRu4N6Qk+/hLKzE/VmrQ/G8gdHJz1OGViBVD
    zdMUkyY7KS9AeOyzeCOYmPeQZWga4A1B8wYltRF8ypzyleM+mOJrxidANUIdZL7E+Q8/PQ
    /7hLaE0nQebJgi7qeoD3Ud9rD1wmnxHGY/qk9KNCezVlVwxiPkYILUS1sV1HRc0irjnaCE
    BQNrMaxOmt9zgk1PsHJsjso2Qmdk4gtEFt4as/ATzJB8LrzQqy8HUH6cyzlK8MG2EHcF64
    TF0xcezuiXSBdwdiAz5Q+3PK4RKz+ANuEuT/b2BAu2zIqNrHJz+J94RaQc2GK0aeuZRuyP
    hos2A/pTRtL+RlyuQ/y6wqlYSZz1pPOUx2Ie0HvRbgt+8lCmZtqvuCWDkVZg
X-ME-Proxy: <xmx:PUUha08IttsJ3DC2GuxNMplGKXfnZJwaoNKAsILtpeeBHJbnowj8rA>
    <xmx:PUUha0cHlytHnwAZM19wxDgb7nY5MokKSTVJMzMi1r6bW336tHNOKw>
    <xmx:PUUha9FerfHQTKSF-XLmHcASkTrsepznHLA_7oKUkzwmkP7XR9mzhw>
    <xmx:PUUhayemPlv3rgo2aYBZ1d9-VXNBp_JMZZOdz8TF6rYTs354eIBFkQ>
    <xmx:P0Uha9-abgVzcYohYVw3P3WjDCjQp_xp7OcZGCsE6WuVoDk7u5x0p8E->
Feedback-ID: ifdd14462:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C0D23F8009C; Tue, 15 Dec 2026 08:48:44 -0500 (EST)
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
X-ThreadId: AxxfkU1OElis
Date: Tue, 15 Dec 2026 14:48:24 +0100
From: "Daniel Lockyer" <hi@daniellockyer.com>
To: "Patrick Steinhardt" <ps@pks.im>,
 "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org
Message-Id: <ab958f13-7622-4cc4-a0a6-a2647b2d57ea@app.fastmail.com>
In-Reply-To: <ayE9Jx0rjFfC3Nln@pks.im>
References: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
 <pull.2369.v2.git.1797339747609.gitgitgadget@gmail.com>
 <ayE9Jx0rjFfC3Nln@pks.im>
Subject: Re: [PATCH v2] pack-bitmap: drop redundant offset_to_pack_pos() in
 try_partial_reuse()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026, at 14:14, Patrick Steinhardt wrote:
> Please make sure to respond to review feedback not only by sending a new
> version, but by also replying to the review comment you got, as
> documented in MyFirstContribution. This encourages human interaction,
> which we value quite a bit in this community.

Apologies, I was using GitGitGadget and didn't properly figure out how it works. Will make sure to do so in the future :)

> The change itself looks good to me, thanks!

Thanks for the fast review, and the suggestion!

Kind regards
Daniel
