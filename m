Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599778;
	b=etqMFNU6BY4MGSPPb7PvhVlA7ePYn7yNh2hti0kEGR0ZcXygetQC+Zf+fkSn8sAcE6og
	 1OXGfaMChlW/aJamOPH0mt3MGV9FeSpGf+BzBh5rIOUdlQvirQkhF4lt6CtGJ/3Zg/h5k
	 QY5ZZ/6jZIZ8o3CivywVQ/gz+m1doNlyFZuqrzWxpE0jtWTUm95igRwCZ5D6jdaw8JfYN
	 OaRZilnMTI5CbTC+gXtWo9OACZh1B1oWWoRWA37TKG0bgJe2xApRjXEFQ2tqSYY4x/O8s
	 LnVYUeBhTcZfgHqdcIOqf8u5kqRFH9HZCfMn3SUpz9AqcfYxlUrQccFVRMttmANSbgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599778;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=8/EMzmRZ/13aUw5773u4De4ku3Z+H7Ky2Gj3VNuPBQ4=;
	b=hoyXzM3oSIupy4Hvbj/xMljCL52P+3CJkMlGyNgWjc1TOMP1QCDfKUUEuzPEflIBJyeh
	 9OjmbhTrC4Ww/dujf/Fh2eqe1yorm+M7HYVyIJ2eTo6Yje6DPIz6YrGY+FsxMWVIbPPKG
	 POSprp09N8vvo7yeOxGlRFDSA0kVAorSp3elzVIvStVoCdB0q0+P575kiMyR8WlgmvGvV
	 KqcZjXPz6x++YNpFXPv+rTBK/VFRfNPVAdodnRU01FT45LcyxapgpLuXt/U+lpZkOZvG6
	 YD6lW7rjvul6t5of2YNM1XcBay3UstML0DEOu6LK+V1VBsDJjgpwoPr5XP4/U/55q1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fF0ryiiC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pKBtWmJT;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D916606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D916606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fF0ryiiC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pKBtWmJT
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 8C9F1EC036A
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:29:37 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Sun, 06 Dec 2026 18:29:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796599777; x=1796686177; bh=8/EMzmRZ/1
	3aUw5773u4De4ku3Z+H7Ky2Gj3VNuPBQ4=; b=fF0ryiiCHTV8vv8tzPuv5RdjkC
	WnObM28+6l/so1A93v9tyipTicLFvdSlR9zEOdBQLokstzeRtBxQEWR5HGhXBjM+
	wHYAuA8oeX+hH4zDZ+XrZAXY8DKI+mIXBV/2Vza+UgoQU6kpIroC7iPmIw+TEg1z
	T1Yl6s3ZofxzBwmWY9As+hXk+o9xy7pEREnFcoK1YuR/vEJSl2usRH624tu8GstA
	YJqSyyiKsKS2cvhu0auf4Ua4GPYD/4rxFN9dpvLC8fJmIZ3aZDCbnbvhhAu9UQLG
	FNDvxfnrsCX2i/RTR59OhOMikm5LUM0724qE0e5UM5HuFbrD46U/1PI1l/NA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796599777; x=1796686177; bh=8/EMzmRZ/13aUw5773u4De4ku3Z+H7Ky2Gj
	3VNuPBQ4=; b=pKBtWmJTUkGdpAr6mqb51bmhpas/YGdeAtSYNEjLVyZOCgQUj1/
	ak1/TJwW0kzEZR2yClHRT8iKqI3u9GsrneE2zf8hGbvItvp8EDnh7NPH0tnLI96e
	ugEoVjI6Tea0cN++Q1lBUW5ssGvem9OeWodewekRvGvx/6lfiMVaGzOpqbwjBilC
	zszB4HTKyj2tPb1wiNbu6VKvkkRPH1qomxiValK+n9xeiX3ThFRSlbOe9p1zVWJl
	zw33I3MvGYT2yr4EoUZ3EkPpmS4OEvUDLG4chDAvQJqPbl51L+9JtGz3P1xfT86I
	NpBE0+EG2Zu8rQ3WHT8MCtTFPh+kMu+O3LA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599777; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PZLwtNZ6EFPyAhZ+tVpveYRUdSXoN0/LIRtjPcYbJVCPfks
	PbazCWZhvMaFWuqObiqnPmNgJtOq3ehwqwXETGD+ZwrHWrlLYIIl9fpXXQ4uxeGY
	6lUQdi/fvQXD5hn+dIHzHmAF36ByDIGrJjsD/uuEWngP5TKBuGi8xaoDXA7auYZK
	wbqAkPaZKsA0pWqaNCCibJE7iB6bUvDRfjy3sup8m5czXUHBsM7V+Ec4pCK0k8jY
	LqW8qzG3QxlqREPv75mz8FsyWMPz9oso1aWESSMMp8uQY8ngeRq47J5F9KCQAjEi
	xzT8N8S/g46n3qcY/R+CndGBBepdVWew4eJZFPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:0xCu2GG2N8ccmfotT56o1MpUXzgQk9uaZ6aEZFkQbqQ=:mhApYmO9Qdupn0m8eH5tdIYabBnjIY7yfoLzgdF5Ngc=;
X-ME-Sender: <xms:4e8VawdXrZhc_Yuq6-mcZEgL6bTjJbp9aeYdFwYvO-M0OOrzqQd-3w>
    <xme:4e8VaxRT25hmNwjeG9wQ-9raKJHpzxnfmylSzmnwgy52egGhAjo3F_JjdQR5m3oyh
    khv4RUJ0_VbzeurLJO7tYXXB-4KvLFEBpElnOEz7YGR8T4Xx-BcZZg>
X-ME-Received: <xmr:4e8Va3sVA6STe1tSqmXTbGIb7vzi1yTExrGEMN9s1FfLBzWQ-fpBFM2spyvMVfHGzJZYobaINXIwBc9xEFvi-DCpSGkzcv_JbtPj>
X-ME-Proxy-Cause: dmFkZTGdq/wTlxli/lVfZCxdbYj1IALgnayfmppvmdFGqwPios3CJdzo/lTfohDXQo5tP3
    SftPC0ZkN2qTIpmpHjXms3nfuV63hakSDRsULAopu8rN0jTc9XThqvyPQwBmrUCSelRbUB
    bTAsd8LOHGDKTMWBUkDirrxdCdJmhVdnxeIwxN6UragWsINNmPGPJKFIXCwhKv3Xaz+Wq1
    yzz9ieps97glwlyAiTMgUlpaRDvzNGKMndqj8/jg+pW373Jh7+XECrgbuqi0K+G+r/BmW+
    kjeNFzfxJV8wTxS1YDiTUVAbSKY0YXE1/h9nWMQmgInhx6ErgwTYzaXeDGtFD9tgK6nRRM
    yS9FFt6a5F2+Fmym1pa9eC+nrMHFw9Of+a7qV8YE9fXZgF8e7VtXWceuId6hdJrAxbTpPE
    pBxqQamPV67qduiVfAd+skpomhzoVAX7qO3JzTaSwQn3kPyCOzFXnqQidT+2ptmfxogwh2
    3OmjWVI83w1ja29hEnkjUDEBUdaaUyVLRqtgm7uBjC3g8z97ZKrWz8yAlBHIYWzjowLIlc
    u6Qf8rCTbHeB0VED5jqDxjqzpBdwAMMAVjH/yTT4M7m0vgSa327iuNHBGezKhzBvJtJfFi
    Z7VmnAtuMi4DIqycCpyw09s70Lomy86QAyiaUCl/XhBrNsaTG8uaR4TRbapw
X-ME-Proxy: <xmx:4e8VayfF6YYodfrjMQ0f_7bOYJJSIHF7q3OJVhhZyhfkqzEnJCRJPA>
    <xmx:4e8VaxaK3DJIAQtqxNATl7XsWoEvpQgXc6QKzKiAM0AiJ8pwXtOqNQ>
    <xmx:4e8Va0aN9gzAlpwzHhLzY2zjrRA3BxySZGTujvnLDvpTe9oTZ7dKOA>
    <xmx:4e8Va2JbMntr6w5CaJ2Hf9BdglqZxAUuC1MXQmPGdtNwYlrmkfufQg>
    <xmx:4e8Va1-QhzAbbKOcCIn6csy5oZT9wT6u1yH9frdQ1AcVnOJa1tgRJWsw>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:29:37 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Cc: git@vger.kernel.org,  christian.couder@gmail.com,  ps@pks.im,
  usmanakinyemi202@gmail.com,  siddharthasthana31@gmail.com,
  kaartic.sivaraam@gmail.com
Subject: Re: [PATCH v7 3/6] notes: use the tree's repository when reading notes
In-Reply-To: <20261127220445.45639-4-okhuomonajayi54@gmail.com> (Okhuomon
	Ajayi's message of "Fri, 27 Nov 2026 23:04:42 +0100")
References: <20261126213306.87466-1-okhuomonajayi54@gmail.com>
	<20261127220445.45639-1-okhuomonajayi54@gmail.com>
	<20261127220445.45639-4-okhuomonajayi54@gmail.com>
Date: Mon, 07 Dec 2026 08:29:36 +0900
Message-ID: <xmqq8q22c7j3.fsf@gitster.g>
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

Okhuomon Ajayi <okhuomonajayi54@gmail.com> writes:

> In the previous step we added a '.repo' member to struct notes_tree
> so a notes tree records which repository it belongs to. Notes trees
> are passed down many call chains, but functions like note_tree_find()
> still read objects and hash algorithms from the_repository.
>
> There is a catch in the notes API's NULL contract. Passing NULL in
> place of a notes tree is allowed and means "use the default notes
> tree", so a 't' handed around a call chain may be NULL and 't->repo'
> cannot be dereferenced blindly. 

> A previous commit introduced a
> notes_tree_or_default() helper to cope with this, and ensured all the
> high-level entry points (except copy_note(), see below), as well as
> the internal format_note(), call this helper.

I am afraid that this sentence overstates what format_note() does.

Because notes_tree_or_default() asserts that '.initialized' is set,
format_note() does not call it; as patch 1/6 explained, format_note()
keeps its own NULL check and auto-initializes the tree when needed, as
shown below

    if (!t)
            t = &default_notes_tree;
    if (!t->initialized)
            notes_tree_init(t, the_repository, NULL, NULL, 0);

We can keep the concise framing while making that accurate, along these
lines

    A previous commit introduced a notes_tree_or_default() helper to
    cope with this, and ensured all the high-level entry points (except
    copy_note(), see below) call this helper, while the internal
    format_note() performs the same NULL swap and initializes the tree
    if needed.

perhaps?

As I said on the cover letter, this series looks in good shape other
than this small nit.

Thanks.
