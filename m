Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655089;
	b=e2qaP7a09cEVZCfvHr7YzHMFHqUzKXf6M3UpJpK8/WxIr72WxUe+X85/RgAn+x6XwAoj
	 XkZHTy+dQ88NVerXayWK2+pfZFTX+O3Qag1FoUmeHyVTK/wZeAtlOvP3CNt1/dyxwkR4m
	 /RZ3jPYqvUFZ0lq0Mor/uiITXCaxza0MPodmL8Bfpro6cLoEURM18YrO9lFLsM/JHmOKi
	 q1FmzcWBcyi+I+P4GBWn8xhonPlqaSHpgt6i8YS8R2ocBWEIzsMC0NfDl9I/FhdDXYVVJ
	 LFqByDfvmiveen8BUxufz9waTuOZquK2G/Xu/IKUD2k/b9leAwgQSvJQuf7vbUZt6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655089;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=n33dWJR7mfHy+95DFNMs0iDEnFG82PmU2BFJkk0CVcg=;
	b=zt67sE6JKui95I4e/ipa3M9SW3JE2ThTe0WVXqKIavBlD9bTMuSZmO7St6TJI5mm1QnT
	 ovAIKnEVZTnAM8OEdH1wSauQnYGZT/q25UcJIqA2QNstPPZ5A02dsqg8N4LzTLOJJfMN4
	 fmtqY5g4TlC31WEAS4s6YYRkzL8jxKO1LYKsfSmmACxBnrwBVc1gjhx24AXNUpNRYb8tJ
	 tI99QWVDgFGW960IJzjtquz+egb3h0YexbsmFrbxbyKpCDouEqwJYbQWiY2hJheUlMpEq
	 V0FPfmmCrPknIsSHx7jFXtUgRST9h1Anmsh0QPtjcnfcFaP6xR4cBPyq49tfpnhVKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=TrBgXRqU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QRVamKYz;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B978606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 14:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B978606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=TrBgXRqU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QRVamKYz
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 20D347A0074
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 09:51:28 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-01.internal (MEProxy); Mon, 07 Dec 2026 09:51:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796655085;
	 x=1796741485; bh=n33dWJR7mfHy+95DFNMs0iDEnFG82PmU2BFJkk0CVcg=; b=
	TrBgXRqUfm7VwK1dhUDm1hih4gI23uXkc3/3RPwXwKuGTYYUYsgM6Dw9spW/8bUp
	UorbdRpwSKFIiO7JorS4EYAr8TOZyATBFhO029XEW6MfVQInotRHDQvIi7SRi5xm
	Boc9OWrV1F7hUitlFcVCRl+w3A+3ohwu35179XqeRzQLTLis2kBlYAGm/EuV7KCZ
	ANpbmETahbRRiQ/WBmC9mvXzUUwiA/zBzs5rp7FHg2UUoqI8xcXRR7ti0ROBxg+m
	JKD2QXUneD4gvnnCjPMO/JvVS+jinndZ+D09Xa9mLh0Mi9m1rDZRlaUjyA633i6n
	+15Wra+/l8zTKAdix2w60A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796655085; x=
	1796741485; bh=n33dWJR7mfHy+95DFNMs0iDEnFG82PmU2BFJkk0CVcg=; b=Q
	RVamKYzBepbRX8lVXTfV/X6AR9k3YoKoul4DAQeQCoJFS6a5aQTliVZg6r0n2FvS
	cFTlMdYJm1EAk4/NRc7ZQjRz/W9G7wEn+gCh1/KNCGwZfAXCvAU5kTNffuUQM2pf
	ep+GUf/BogMhz8TjRdBZheCT0FHJqhyFQ59nxbZGHMyoG7r98WwRKNCQ4dTG556e
	nPEhiyQSZrCO7GWg75ELzYHoiNw1D5fM9+76CdT0skvb1r7df4gbdGH1ZIqa3B2+
	HgC2ut1SOYH2NA0yRVj/zBTy7ijEHDrKUhFumpCMbP/YtCixwDWDPNE0pBONDyBn
	Auo6DtPdaKbZOpPFDlXNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796655085; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Q1sbV/j4nllF7rSB0DEa3plTWTdN0jaH57yMWSQkKPq3k8N
	RzUZtbutpXdvFWaaGzEmH2ntFfIF1CnWd0XSFQaeW15LA9kk3Emys0zuf8d4wufP
	Bw+S7r8lZ8Et53lBExuz1M52bULGIXaXvKLr/+db7VKKBGNqFcm87SfV0oV/kDN0
	t3f4Bf2j+pOZnl9T+XbDGeE8CunOtZit+ec/ZmopTMKZoCMM7qQahuGGC3lh0xmh
	1wqrHa8lt+R1nGLpHJNh84w4p6ZConsy2xs/XoaGc4ggsF9QowFTEApzxE5FXGQ9
	C+Zj0SxGL5QGWP7nP9l7XYi81Qj6ixkM8yvzlzg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:12rlgCix0BjhMwnsVIjU9cnnfztKQA1wsM6nb177cNQ=:n33dWJR7mfHy+95DFNMs0iDEnFG82PmU2BFJkk0CVcg=;
X-ME-Sender: <xms:68cWa7ns56URayvVyANpxDDIKKFnbrvv3Wqv8Zm8vLTAZCk4vQjEqT4>
    <xme:68cWa5rUiIaC7lawC-x6XLohD5AIHH01kT3AQTw2b4ThGm96PLPV75kjiLfh-qN2g
    F9v_f3xyy4dspmStNlo53VeR-Qt7Yq6_21Ht1Ii60PpdHq9JhoRZQ>
X-ME-Proxy-Cause: dmFkZTGNMleijV7pkvzsG+CGJOeXk0gGG7tFR0pHv2AUO+YvvDcjK3PiKY9F0DFGfiBpIz
    de4BeRMuj8P7feCzOayVI7yeuftgXsYz6ywB7HOPMMtScpqqoC40CtWlufLEXEsxPv7R91
    QY7aQ+cdVQ7hLWcE/7LogHGTx0UUxwjGlXQnkS9VPbPv3Sd+4YIGKGiSVHCh1rIrpF5VnV
    2kWtWbPx5Gz2C/PlkalxRdMtXJvYoIYNNAU7nmgDoq4g/nXfocNwsASJsyoBENqkm5NOXA
    LaREgZubCpmJBk2fyiN7eyJVRqYF2NVyAfd7bB5hZETCMbYWewZ/6kcBnClpYBW/0qnclk
    V/0vPPbL2RSn4cmOTUZb2xDZAkR3qwkhK3TAwKjhB9DxJeHfsWVPzByk5Bz36ZOGngqpsT
    BfJrrXD3xXX8GETkJjLEM5BxRsi4GumPToZyEoDfOWbH2a1RooMStkR64oLPqRtvU0zoGb
    13xwPsS1gzyYe7Md8L9YbqKD0etzoYwykA0gkuSQB+rPtbwb63/9N4ClUI7THilMgPvpcK
    gNeOSf/oIQcBMi6DiVlmgPEjy/CwHUA416E5iyfx/Q2XRpozE1qjHrXVMNSOu+fiju6D0P
    3BJKbvbj8VESFgu9+xySGpBJoO4qCFteb6ndL5hSnRTsLcUD/52xbw9VMt1A
X-ME-Proxy: <xmx:7McWa1MhsfTZtgsDIcfpOAagXXJoOTODm1b6NzA4206VuhdiV_Mbhg>
    <xmx:7McWa1zQ_94Rg0uyhYkVLvXw_YTs45LP07Ph7l2NyhVsK9DSslbG4A>
    <xmx:7McWa-uUL1LqVMKE8l0tOPTyURVFplLTrdMgnHF3zDhwh2zjMuNafg>
    <xmx:7McWa-7XRx_TOaY6AV0CK_zdM4Z7IjvImwp7TAz9qLGku3NcvqwFOg>
    <xmx:7ccWazAnpLv2HSwdNHfCQN5FvFyfRNO2fjIcGhfTjMZ-l-fxm7_809y3>
Feedback-ID: i8b11424c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2E3B722C00A4; Mon,  7 Dec 2026 09:51:23 -0500 (EST)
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
Date: Mon, 07 Dec 2026 15:51:02 +0100
From: "Kristoffer Haugsbakk" <kristofferhaugsbakk@fastmail.com>
To: "Patrick Steinhardt" <ps@pks.im>, "Thomas Bachem" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, =?UTF-8?Q?Onur_G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>
Message-Id: <d6ee56e4-bd98-4a2a-ba13-5c62407e64ee@app.fastmail.com>
In-Reply-To: <axafjZuL5afOfrhv@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
 <axafjZuL5afOfrhv@pks.im>
Subject: AI-written Git commit message discussion on another mailing list
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026, at 12:59, Patrick Steinhardt wrote:
> On Mon, Dec 07, 2026 at 10:40:03AM +0000, Onur G=C3=BCnd=C3=BCz via Gi=
tGitGadget wrote:
>> From: =3D?UTF-8?q?Onur=3D20G=3DC3=3DBCnd=3DC3=3DBCz?=3D <ogunduz@gmai=
l.com>
>>
>> setup_scoreboard() initializes the file-static suspects slab each
>> time it runs, but cleanup_scoreboard() doesn't free the slab. The
>> only current caller sets up one scoreboard per invocation, so the
>> slab remains reachable until the process exits. A future caller
>> that sets up a second scoreboard would overwrite the pointer to
>> the previous slab and leak its allocations.
>>
>> Make cleanup symmetric with setup by clearing the global slab in
>> cleanup_scoreboard(). Each final blame entry holds a reference to
>> its origin. Freeing those entries without dropping their references
>> leaves the origins reachable through the slab. Release the entry
>> references before clearing the slab, as blame_origin_decref() uses
>> it to unlink origins when their reference counts reach zero.
>
> This reads very much AI generated to me. It certainly has that feeling
> of my soul being sucked out while reading it, where you're sitting the=
re
> completely empty and you simply cannot comprehend what you're reading.
> There are words that read like they should make sense, but somehow they
> just don't. *sigh*
>
> By now I can really only give one recommendation: keep your hands away
> from writing commit messages with AI and write them yourselves. They
> don't do you a favor at all. If there is a language barrier, maybe try
> writing the message in your native tongue and then let AI translate it.
> Hopefully, that would result in something that isn't soul-sucking.
>

Off topic: there was recently an interesting discussion on GenAI commit
messages on another mailing list:

https://lore.kernel.org/workflows/20261126171926.2766137-1-sashal@kernel=
.org/T/#med88215b96caa888fb44098e30f86ef7407abe50

>> diff --git a/blame.h b/blame.h
>>[snip]
