Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484243;
	b=mTgbg5Dubu3SqDL3Nl6YvaUf+bFpDDvHikLFIqF7Zgchnfl8shKSZcaSpPZohn6zS7KD
	 boFPCv+oTcwQOciZSbfzrJIMFE4HhWeIbnIM/4F/yBsJ2GoVn7qvcwKhHZ1Pw5BZ4Dr8V
	 kc1cQp2tWUrTez6tz2jTNnqsMJw+dINfvr18kFeKXYwUlKjwGOvO/rW8Z4NEDrdUL1T55
	 vcj8oQ4GBHiC/23EZ+djZe+n1zwfA28c4fYOYNcycP4VDn1cSbBb9ci54Rj2lflRYshJg
	 Ik6zp6koucOj93jfLg0Lx+5M6ZKvwMSWyhFzVfSE5DrZZn2ZYx9H96qbEqcziPJDRVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484243;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=YIpZCahTeGT3+XMkCDuP1ZUhAdA48mqmR8hc9UAakuc=;
	b=rO60to+KzxrWuXn6CxOz3UgSJy7tOyP+VZZH1AxjCin8ccJcf+uE00N2hY/fLa9ME9TT
	 Q7RYN+e7hLjB+4eeRp3E9jxvIkuGM83FZI3M10VKYuQar5HKFEtFx/tdzVt2/zFxYFOWu
	 iT5Vw7Y1a5yGxHuygrnpW3YP3Ce6tAkgEM5KlZAVRDin1fSi9sOBp5wunE3wXpM+i8fNm
	 IR/3hfiXoh6QP1rb6sJlysgIY/g1cifzC+SjyIlcOrivmVfEVNU3bSo4S3ZrsxiSrTnbY
	 2ORzzdowUSyjNenQhoRDr6VSQjmTeBhrgGHF4auobm1pLqoMnDJmeFgevgAhvjuW5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=kTkiXUyU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O1Dh1Ktc;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6651C606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 05:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6651C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=kTkiXUyU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O1Dh1Ktc
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B73447A00BE
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 00:10:42 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 00:10:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797484242; x=1797570642; bh=YIpZCahTeG
	T3+XMkCDuP1ZUhAdA48mqmR8hc9UAakuc=; b=kTkiXUyUCkgmmVXtfjwzmbJY8P
	K5QUSzZ6hYALgXvYPPADsVJwgXABQumLaVYad001L1TgHp7Ac2PtMOu5qnT19e3I
	eYjKDoqEtab3DRpcs69L0UMD4JmaVTEJfn5TTGmdFyKDuKTzoKQEzoQPU6hSsOer
	jo1yqSaRD/YEZyjjtjs9er5rgTMG0eYTF4L803P79Kif75HZMnOAPDxeDjllI/oZ
	O8kFgbOjfP2k+6U6QmzwyRrdEIdMZx87zmSiWzXkhUf53+HKUN8N5g7mo78t2+4O
	LsiTUgs7wZRWGfdJCP8G+cBpwmqbxyH7aigFcIlqmJaKMuVQlm+E2sy7lQiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797484242; x=1797570642; bh=YIpZCahTeGT3+XMkCDuP1ZUhAdA48mqmR8h
	c9UAakuc=; b=O1Dh1KtcYEtejJrZ9FcfKMZcVv/ddMXbD9vk7oALN4pP4Th5ajK
	nR2ROStqr+RJjzpiY67+9dHFXG9O9+AhEG4gMxzr9K76nBOIyNTiQwtg7UiNtvns
	jeXyRvRjSeyjmJyVx8HX1zoBcuzbTTFnERCwtMRlBf0NZ1xmkrIdpYSNz32jMg9a
	H24/vd7gBPM29iXyNcGSyCHhDwSvDurbWKBeVR/QbmI6rKFwIbnhMxan+QLXQGUU
	Mm7g5FL5kpYNoWCh+fwE3QNLacDsh6d7BdECMlvSa1uy4pRwriEfOnxvw/6esRuq
	vyl87leqPBBSa/JkMTrES1cLiWJdd2suloQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797484242; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:kgfs7/TDbQzZUl22S0G56Ii5WebatzpjWDIOYbnuJoh+Gx6
	QgYKzlH6PCffBZvxXMj/xgnUt5W59zeyY9RT65SssU703vRYP2iC404gBewTqWfs
	z+XemM9xussTFgZ/9yKFFnpwgLTjoJF5sE/GyIfcnCYrw/liKLkZGlDsss+I5BVj
	jbf4TXRmcfQxiJi3MmhOAZExG8BwnECJ0pEYarYIs3VcTUpP+8H5K5DflbPnfE/F
	5bF0HxgcswfsupXJKbWDOZ1hJGVrp6a/wjff7FnWrm2ZwpXpgfOpRqkhHrmr8j7S
	nBwSFGif5oiFKWgKjWdho8az8aMETury+RvLQAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:cn6yt6h5nrB0r+nIRZKLfHoAX67Zr7BxRh2w94byQPA=:Hi80nXB9u8B56zh/fJm4qL4bP0pqW8Z6dxnCdaQXViM=;
X-ME-Sender: <xms:0m4jayv1QJJ0dWANpkU2VlCVgHPz3RVD34g67Xlq-qEC-Gk1xSpmMw>
    <xme:0m4ja-XrvQrW45w83PEbon48OEPDCx0uLCYMLtlKZj3AzErJGFWOlknVLca0avH4_
    DqFUdpH4StBFAprUcy35SqvEjGDXFOOnfwfNZEMKaaGl1_aUbxwf30>
X-ME-Received: <xmr:0m4ja2HB--S1G7470dBWd-JDiNlViu0fGwbf8EzLT-43PXwKfSBBMUdMCLzMSKI-HCiNIeDU8Fhk-Qy3CRCSGPyu_TdQ7hht7Q>
X-ME-Proxy-Cause: dmFkZTEmzzq3vpXML6dzvuGgTFXO0zCZiQoecLVsfuMXFN8JSsGvbDunFht8Y/xJCk6o14
    cDecdmcugLjM0hhty8vZAC3lEsbmLh/F4XVgVgRZ7zjR0INMayd9u2GrsDCwlyKSsfo8rZ
    CO9cRa37pXN61kZ/pHEKikPH1iI/VqwDXPTwHaOjUY1/bYiNpCKgXvoxk0eyJNg35g+IB/
    jLBF/n4Oqa4eATE23kwxZwylAKeGJ77o+GTZb28v/YL6D5Bswo47hQVFmdh7lGqY1V5JnI
    iAuAzmWYZoaHTY31UXmTuOLQyyDUco15nE3+djct8+oL7dh1fo0fshPvDD4xDQfcrjygFe
    Fzev/CXMWqvhAgb7mFs9Ft9WqQa5vD1bRvzVlE8mNmCK6Yl61ruOyfWfT3sp457qGZDx7R
    a75+rr0CSmvcCy4z7b08j0fFzjAdfuOxpkRiqLPm//AQkPnXijIore47yEklN/dlQjjwqo
    5K2IUUWP4avfxTtaG/P2vynyo6TXHre0E8OHLcs1pd1xIHmD3AzEcP2EdWTm1EAM1wWgox
    ot4n3gTylDysoKzZ7uh5gHUyAesMkph0m8o+/1lCWR7r9mQD/SEtTyOiybigdxhfYSo1i+
    EgsF7ix+0FRS2VHi8M3yTNkwnxLlLAGcCzLV3bUQ+33la4+byzLq1O6qcl9A
X-ME-Proxy: <xmx:0m4ja42m-5dg1TUuAkwQzwF62SudGoaJTIiSxgWmDvnL9o4FAYYVCg>
    <xmx:0m4jawNV2tIwDW23vg5etFiEMC42Y2okgmqT5k_-ZI-dNUgTehfPuQ>
    <xmx:0m4ja_49F-wC_Qm4hqIDrnEVJqXjPtaKlmi7fgwrMAPaPSZktGW3Ag>
    <xmx:0m4jay3h-CdkCqV2BLjh8M5ceDCNbS6W28Q3AnFAMXp-aU7W7eyOOg>
    <xmx:0m4jaznYoF0BmfZGhsDtW1qCNB291FYlllJ6KAtGa41HI0KqzWtvQJeX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 00:10:41 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Daniel Lockyer" <hi@daniellockyer.com>
Cc: "Patrick Steinhardt" <ps@pks.im>,  "Daniel Lockyer via GitGitGadget"
 <gitgitgadget@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v2] pack-bitmap: drop redundant offset_to_pack_pos() in
 try_partial_reuse()
In-Reply-To: <ab958f13-7622-4cc4-a0a6-a2647b2d57ea@app.fastmail.com> (Daniel
	Lockyer's message of "Tue, 15 Dec 2026 14:48:24 +0100")
References: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
	<pull.2369.v2.git.1797339747609.gitgitgadget@gmail.com>
	<ayE9Jx0rjFfC3Nln@pks.im>
	<ab958f13-7622-4cc4-a0a6-a2647b2d57ea@app.fastmail.com>
Date: Thu, 17 Dec 2026 14:10:40 +0900
Message-ID: <xmqq33rwtru7.fsf@gitster.g>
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

"Daniel Lockyer" <hi@daniellockyer.com> writes:

> On Tue, 15 Dec 2026, at 14:14, Patrick Steinhardt wrote:
>> Please make sure to respond to review feedback not only by sending a new
>> version, but by also replying to the review comment you got, as
>> documented in MyFirstContribution. This encourages human interaction,
>> which we value quite a bit in this community.
>
> Apologies, I was using GitGitGadget and didn't properly figure out how it works. Will make sure to do so in the future :)
>
>> The change itself looks good to me, thanks!
>
> Thanks for the fast review, and the suggestion!
>
> Kind regards
> Daniel

Thanks, both of you, for writing and reviewing.  Queued.
