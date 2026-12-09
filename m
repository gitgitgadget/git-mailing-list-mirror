Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783458;
	b=OjHr5GbctjKdTGV/NumkVhLeTX6isx/5QeMe5pJKan8PJexkM+o0bf7UrNvuNcfeNa/V
	 /C74rK4aQ0X1IUvU3vbMkAbT85NS3SvTzgZfAA95NIXWMnBgnAvjicoWe1Xc1IxCYBrF2
	 NVpc9sjY3Ugbgn8/oX/UFOfQHmw/bE6Pwb21JkHedSxgP/GsrtSlSPf0MKBZEn0mCHA/z
	 2HBZFocakB6z+gHI8ZnEUcUKKeQG97pZyhWJYwSQ1ymelnHnE0kS+gKvzoUcT/Pkk2eTD
	 RsQOzCvqYwVMh4yaQPEoJbHiq5d1VIr0uIZD77N3eLieBFssbYTd0Qj3agrfWsusXZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783458;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=q1D/K/Vj/8q99K+iHZ8anLcMVu6te2sGa1WSjAnzxTY=;
	b=IV1t6moRtweaKV86m4BTbjPKRRh40aLyz2T2qNZ/lZzI1MzUo6fgCrKYrIY1B7kV/vO/
	 VKrc3gmTDwAGIokSqcGS+kz7uJbALX6Ipg9nyQip7Wiu6PW2ppDzWuBxVLJHqFbrciWGS
	 wcTJ12wqQskeWol+5TMo7gABrN78DQnSwvvINDZBxeZ3dYUAAdSzoSD8EjCNz1EyjOlLV
	 ETwDCB9eD3ZvSHPFF/Las1ii9rRelj1NEbrJkRsDVxc5riXyf8vaaatqeZNCzPQpLxgCv
	 FZOxg7AjCq+F1aUZ5JJH2fgLtRu96XlDoztMd8rqS/rjs8DJr04pX295uXAWaVT81zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nsgFUa7U;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GfAi6Ztr;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C701F606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 02:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C701F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nsgFUa7U;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GfAi6Ztr
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id D5721EC00DA
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 21:30:56 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 21:30:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796783456; x=1796869856; bh=q1D/K/Vj/8
	q99K+iHZ8anLcMVu6te2sGa1WSjAnzxTY=; b=nsgFUa7Uh148lmITqbw5CGNCMr
	SKPvfg+1lKTZ/mU47+XqAMfyw5pQS5dYyq7oLHnT7e763fgp5Fo3wYMX2hOW9dqB
	BorU6IPbq2wQeb4KYPIFe7Ej1TuGkT/jiTWxXBigIJA2Y3qZVHV3zDjBnKNknfHr
	3bXeqr5z4XsZPhNEj3vNzgHjfn7O5FK3MIPQZP96t1LPmXKg1Zoa1KCakePNZ9qv
	keJLUOuJFf7h3DrIrnKNaTEz9o3Rxl/OrUcZM2O9WXPJtGQZNLI58ej0wXenVkjY
	G6ZBkaDVyrm0QAvouuPNZE571CJ3L090NsOoqr+gmRUFT4SPHrlYBOfla8ug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796783456; x=1796869856; bh=q1D/K/Vj/8q99K+iHZ8anLcMVu6te2sGa1W
	SjAnzxTY=; b=GfAi6Ztr1DbOmy5A6XN/drVPmNlYS0CAIWi3Ak0QFvfUTjR27rB
	Js38XiQkpqBpc1ontRTTndIMtRoVcgHo6UyI3EtT6uPUd8RPUiGJTjIacvLN4CB7
	r0RXazzZGhAiKWYGwfy0gablQo4+HQDIjL13EgQj1o5m859gTTiXkpnkoLiYcyaF
	Ykq56v8myHYBfB/nd2Lw14bP5/IKYbRjp/qSh3CKm2UkCFpA9wLLvbpfUA0lgTWh
	DnnP1d+MZV+3L4GRleCgZ1uRM1DSLNYVeMGUoutyil9Yd5OHsXyHHEsp4t7Iq+ag
	5NIsYLFLLjSgKFpBzpupSmKtVTkrxn1tNGA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796783456; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:I3h5+loD4wIFJvXQfFTn99GuRWltim5CV2tauHcCP0QDqM+
	l0txnTnrvr/VcWNP2jdCJAHTe0phYnis8TlKMA/ByOuA4C8SKqesK0ZdBxg2rPge
	7vfi/wZd2VhdnqrrxZDFy6mJLgPUfFTTjN5Ul7zMcSXepFh7tvDkUCj+K6v4/Ju5
	pvPZXK8Uuph6+bkGCTsFFwp3EEg5XwGREiYTMBnclFcXtPy7HqFL9rragsVHMp7C
	G5Lwn1rGm7v/yRvTPvmhysUd9vtjjdGPor3MEWy4Sw7AItKtoTBAyWcXyhWThlt1
	2+jcLFgpVXpO3cbcVB4GGPzixJPQ115Hcjr4ztw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Lr7x8n5jPG4citRzQQh9f1rRyzygHo3Qq0O/CJiTk8o=:emlyoBHIyca5wZU++a76fSfokFE7J5WZBn0tavg6znQ=;
X-ME-Sender: <xms:YL0Ya5uNQTKN7aFAtqc53-sr9xnG2gcgnK_0vcvWyz8IW0GnD8ZBKA>
    <xme:YL0Ya5VzM1sJQV2sdJ1v1n1tVEEaUKtLSHCXFhhKakbpCL0optbxTXby9pIod9x48
    cSsYDnBmkDuD51Jz6UzHYDawwfvCcFf_mmg-GOrHGLaGB6u4FNLCts>
X-ME-Received: <xmr:YL0Ya1GnLnX8w_3XoVlPjQkFLjkIVXLgZJ86FxoJyopejnV5vhL1q75CqiVA2Ju6NP9UPI7E3mi-vBUsj9-9Kq9jeid5KzxpF9i2>
X-ME-Proxy-Cause: dmFkZTFtcxNHxZxs7J6X9E3Fsw2DnZvf9VIE6rtNiR+msQxvVnNUcXquOVTQchepsPLPLE
    2gCGlMafepUWvL5DwK7whbfP6u3uwxmP9pxxad8VtMPGyHIJJhbPCKvGiA3h88sb1002X0
    bRHPlkHpGk7nzPgEXscv0DNJOvx76YITR98OZJSvenLnn3dybsYnXsN9XaY0J5quWymxcW
    0FCEX68pW5o2N+L485v8W5sDu+NIEhnfsC6R7DwUg0U5GwLoL3KtLWsFPCuL45U5w3FH91
    xYU8fEh5X0PgJ62CLnvyXsuBCCUutSLh3eRm8G9ILM8jOGG4EwOHZWGYBK+i23gsHlpxeb
    5pN9czo/z+KZubu1r3O0IdjOPLPCzSWHK6Fn1MPaGdqAqkdljKjSfcn5YItQEDErU5JuVP
    /ZxBsgGsTRtYUJKHlfzVjA3GVDbhaoPgRq+6X8nTiVP6DUWvmZkGpWNMv7FEJ5me8B0RZv
    J01S4nMAlMI5kMp2LP2aoBGJzhehkIqYpPPLs6Vz/NIBn4vvFo6tDELnSEtrY7rHTynvVz
    x8Yhu+UNmNTFeZCqlguOXYmTnG7ira6fBmae37+JVLxjBmSvfA1gxC5JdVSITy9u4hm84/
    qWMQqSMySJl0ZUrdzkPaz6oIluNscVly8TeEamHXk48gU9SJYJyDBOUdRxiQ
X-ME-Proxy: <xmx:YL0Ya70tfdEAmNMxlAYi2c1R4fOSgJ-st_5Q7jHWU0bsXQptVRDPdw>
    <xmx:YL0Ya3MEtu6CTRU4089Kjc36XwOOLjMM3_79iwSOzRCQP8d0AIvMLw>
    <xmx:YL0Ya66QfwOHWn6FCbfv_t5-PhXVzpEOOVAMqQ8oaQw1CFVDMuabyQ>
    <xmx:YL0Yax027rOW8cA9Y6DfF3NChI4VuQcrNRHpvxyT670XulxS9uvTkA>
    <xmx:YL0Ya9TVQAnrWVlcKlBW1c5SPSj6OoaE_a1C3IwiTtYuR-A8jfxi-u_I>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 21:30:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "blanet via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  blanet <bupt_xingxin@163.com>,  Xing Xin
 <xingxin.xx@bytedance.com>
Subject: Re: [PATCH v3] read-cache: hash the shared index even with
 index.skipHash
In-Reply-To: <pull.2337.v3.git.1796616017202.gitgitgadget@gmail.com> (blanet
	via GitGitGadget's message of "Mon, 07 Dec 2026 04:00:17 +0000")
References: <pull.2337.git.1795701443098.gitgitgadget@gmail.com>
	<pull.2337.v3.git.1796616017202.gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 11:30:54 +0900
Message-ID: <xmqq33s7w5gh.fsf@gitster.g>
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

"blanet via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Let the callers of do_write_index() decide whether to skip the hash,
> and always compute it for the shared index, so that the two settings
> no longer conflict.

This is a clean fix, and the updated commit message lays out the
trade-off and the interaction with concurrent-update detection and "git
fsck" clearly.

>  1:  16091375ca ! 1:  a67f1ec39e read-cache: hash the shared index even with index.skipHash
>      @@ Commit message
>           entries added or changed since the shared index was written, as well
>           as all the extensions, and still skips the hash.
>       
>      +    With both settings, .git/index thus ends in a null trailer and the
>      +    shared index in a real one. Each file is checked on its own, so the
>      +    mix confuses neither of the two users of the trailer:
>      +
>      +     - To detect a concurrent update before writing the index back,
>      +       verify_index_from() looks only at .git/index. do_read_index()
>      +       records its null trailer in istate->oid and its stat data in
>      +       istate->file_stat, while the shared index is read into the separate
>      +       istate->split_index->base, from which merge_base_index() only
>      +       copies the cache entries. So the stat data is compared, as for any
>      +       index written with index.skipHash, and that notices every update,
>      +       with or without a new shared index, as each one ends by renaming a
>      +       new .git/index into place.
>      +
>      +     - "git fsck" has do_read_index() verify the checksum of both files:
>      +       verify_hdr() accepts the null trailer of .git/index and verifies
>      +       the hash of the shared index, so a corrupt shared index is still
>      +       reported.
>      +
>           Document this under index.skipHash, add a test, and drop the
>      -    workarounds, as those tests now pass with GIT_TEST_SPLIT_INDEX.
>      +    workarounds, as those tests now pass with GIT_TEST_SPLIT_INDEX. Among
>      +    them, the two index.skipHash=true tests in t7508 now cover the
>      +    detection of concurrent updates with a split index as well.
>       
>           Signed-off-by: Xing Xin <xingxin.xx@bytedance.com>

OK.  The code was right already in earlier iterations, and with the
above commit log, it would be obvious to "git log" readers what it is
about.  Nicely done.
