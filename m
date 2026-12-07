Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652750;
	b=HYmthxa0Uqu8V04FsN+q3g05AixmQt6OVG1FD6nGU5DUPR5O7ryrkRbC5eP8uQfeogYG
	 ccyQEsXhxa8+7r/UNPEnAoVA8LwwOjzR4GVNK5yl7vaLeW+WfHEOMQdW4oTpSMBaPeChm
	 bLp3rnlFyzKKxJV28aKy7+LopV41iNFoOyL8NovlvaEPHHyMFqH0sMAPN/P6gXiq/TN0h
	 LiqvLaabjwm59pZN5sV3586NQiJE0HKc6QmH6+6i6OXu/jOx1q14V/3uKqFtQMVvsaqSE
	 1zslrXr+LfRZkQfOdzazusXj8AA8guKrgZU+N8uAiuUUC6H7m466p/VTud8+sBiUXZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652750;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ac0bwaBPKn5j9pWAGqBSFy3ll4FBovEhrDFZNpj0TRo=;
	b=ud7YeIoGdvRlc4VAIiCUwuH4L8de+/VDwxFCwy1KDZdOPtk3uFAeRa6Q8Nmmmqkdw5dh
	 N+6sdRjltwQCxbwl0hBot6gbEMppfqQzuN5P6Yy2j/Gd25xJ6LZ43r6HiTnbNTNdueWye
	 eG+qBF1f5yFrtA2Suc4zqv7L1CPaJOipwE1YnKdUsjJLf2+/FltSr3Zep4VuKBHLeSskn
	 hntGMXpfM+5fx/4ao7qXR7XgaJ0fadOO2eAYT/wKEg2H34PWnSzizrIuiV+zP/eRFPlRt
	 lIf8RWUHOFMdWgP22H3liw9WKNGbb9fjJrM8pXJAtPj9iwUw9VQliIi3cHKy4BRs6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MLalmBG4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Tp2qG/YU";
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C519606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 14:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C519606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MLalmBG4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Tp2qG/YU
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 89BE01400122
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 09:12:29 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 09:12:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796652749; x=1796739149; bh=ac0bwaBPKn
	5j9pWAGqBSFy3ll4FBovEhrDFZNpj0TRo=; b=MLalmBG4QoNFbJIt0k6y4uRIPj
	vAaLri12a0T/aUfqM2zkHcXZKtm/bQGXxjTPQIqTm3UkJto27yLF3b/IoDxTpiYE
	06kJeOjuxnt97XFZdqHjDgD71iGaO8hBdMLLu2QpzxZQFxHgSz9prtdZ9MG51Wml
	lS1UmgIcqzcNjIBnCiXTQjH93iubr0DexMiQcgwRYQKgym/hHKVevWDpXy4yWQdW
	ck8m5me42Cn21LBNwr2ZUeVaKe8G3jZes2kXXaHazTZ6ClAGPw+RklE3NKv7B+kG
	vjg4TSHz398NV5VDC+w9V2o75eq8/YTIBbDQ0w29tEne5duLGW1rjVOVkAxw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796652749; x=1796739149; bh=ac0bwaBPKn5j9pWAGqBSFy3ll4FBovEhrDF
	ZNpj0TRo=; b=Tp2qG/YUPceer6xR1WZI0s2ycHw0fDh/Hl3OS5NiZwfCNbcjhnq
	hQwc1aR0Y5j1o4y8ExxJpELJZVAq/4D2rpbbYT+252Rraom6TtiG5xxcmueaHtsL
	aJ9O/FCoDYMS+fWl4uy37Jpqi6f1DE3RhFGjut/lMfv/3PBPvBONFCSztAudMrI2
	tCvONSYasz5moyc13cGFVM5+T4+m9q3KA95H7nI/Wv7IhfeWv8Bg/BMabhGdC6P9
	pw0zpZ3o91Vrdj1zh4UmqB4b04bc0naqBO7+R2E8A/UOGteOas0qhQHvf0L0UEg2
	jPW4XgDqeQmpDVawWQ1PHLdpAZhjJyo38Ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796652749; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BkINAAyVhiTRfS0XVNPprMRT3pYODym40lIErxB4fj+6/cp
	buwIZV3rm5CgGXY5BJ5VTI/VZhirKvBHXM9MTfF/bU8o9RiUt24oH1Xk96KWk9eh
	xVYpygUs0n8hCT97ZnOzUPW50i6vtcplei4FKrKQyymSaNiAEtrpqPplXmyGQ4v/
	LQxpE9b7sPUFvBdsz++1V7BIEUcFEi1a6Wiqxy0fNLGiQ1Y7vosr4b1DNZGY9y5G
	6W7TTM+Qu/BdMAMoeM981rr+po2z7jRAbTTMuYH4gpzWO/Vk5yy3C/EgW8UrtNma
	eSaZQ+Q8mfmUBSz0VRYagtLawCi/60E5tfJ23sA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xsynwC1EwIdcA0yZGlkpCOmu5038vvtl9K4Mic+VeKc=:hrIe7GBC3Gi1Uku6lz9gGlPlCB6NIwKiYUNt20pr4U0=;
X-ME-Sender: <xms:zb4Wa8WrikVgVat7NUMXyoAk2iPkz8T5PqGPhdVm3qwOnnNTXHLxZg>
    <xme:zb4Wa3cHJ31xe6nNoFetxFzIWDOO1MteYUQ1xESJqty-iqlAbcWjBQ0F71Z2-B7Sz
    83csq2oU1Xgfh_etQfBEcMn7iW2Fv3J9UdHloP41c40Xaxjplpbfik>
X-ME-Received: <xmr:zb4Wa4uqGRHoGzCYzLHxFaX6S-al56Naqk-eL_AAFvIkgtwGWSOBnahf55_HNIrd0mpgcsPBBr_uXCcDBcOCDy6xzSdKRPTqUb0M>
X-ME-Proxy-Cause: dmFkZTGmYqnPgKaYMHF7cxolw3JWiMg5mPemZl86unHsMrundKscADswH5gsFFQu0P5Z+t
    Fa7DpEzbdtyJLw8H3R54YUHjETdmQo3yY7cGJERzow7lXvS1zvR3BNsV8bL5qqZYmLhfj1
    qfC1gDG+0fiFn/CpgcylwJ+Hj6IlrxxUuUJS483fp2dF40Tx/9/RIpI5Onc75Z6Q9Jwxo6
    5k0jljpNKVrNUrr2VqauKA49u9ZZXcHyN5UlCuK0H5fQwcXkiFHrITrY+W/3Z3/6Qz7eN4
    0PcG4l3PPr9ZKcSRBiDqLSNcs0A9r427RVAbWWhWHtRap3OqTF0tyK5nspkkhzVHd/4urt
    MNjnX3fxUtz+TduVAehVoG1ablr6YbgUpmTE2A+GiDEn5dXPN4fkrwqohGmF/P61iJ7cd0
    HgYq+uu0rmI9ur1F3/0SSilmA1wjOy2FwyrISYwxBsWVPLqBXV2vUcFlHNvYxcwtuRnxqy
    k9AeAfkAhQJIyimJkvtmM6wPejSfP9gtcM8Din/zImM2A3LlEExq104xQtj4SZRNHgyRi5
    Ovp7DOmHvLeh4bcGmFs4P3/P1Mo3nMwJ89rsQWgJ6kcy4bCCRLoROPX2SWbGSXA1SPHhJO
    Qvmioi23lyim5fWeE8uA93LE5/+AfZNLw/Hx8A2Z4M7AM2+wo2OIUqlzP/qw
X-ME-Proxy: <xmx:zb4Wa2-p654YC_U0t2VCvJhnOgltVmbj5OKWPlpYSU_FRHOJnWUPiw>
    <xmx:zb4Waz2b-g3qJ1Tp79oAAkTKGL2fDmKKdZdmDtReeODtppHzn_mU0w>
    <xmx:zb4Wa7BAZSHnKQxkXQsY9vqh2TLiDJxVJvLADmnXoElB74SNozQwBQ>
    <xmx:zb4Wa_fys8gRP1r1V00_dk3_YXnyHASZhcYjrwFkLCHikCSRWshXyg>
    <xmx:zb4Wa2OM48jpqo36LQmqrYRLbfWCBWU3iOVUQ3Vs6e6LP9recCRNVskG>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:12:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
In-Reply-To: <axafjZuL5afOfrhv@pks.im> (Patrick Steinhardt's message of "Mon,
	7 Dec 2026 12:59:09 +0100")
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
	<pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
	<axafjZuL5afOfrhv@pks.im>
Date: Mon, 07 Dec 2026 23:12:27 +0900
Message-ID: <xmqqmrqh41tg.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> This reads very much AI generated to me. It certainly has that feeling
> of my soul being sucked out while reading it, where you're sitting there
> completely empty and you simply cannot comprehend what you're reading.
> There are words that read like they should make sense, but somehow they
> just don't. *sigh*

Indeed sigh.  I am not sure if this particular one is so, but there are
too many messages that smell like one.  Why is this list so full of them
these days, I have to wonder?
