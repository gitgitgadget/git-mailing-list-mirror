Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824439;
	b=lnMYPxdPidOK/QNa1wGAqfuaSnjNl/zrw8TXNzvl8tfn6Rr5KuMoXkY78/S9nhJLCes6
	 ixBZgUyHf7uphAQBn5zRCZFzksp+eMHrOv3mJvUNSl7w6zNZ9Fv4h7ArgZYAHXNAPmaFY
	 wqR8THTFNGJbtxhJFFROV0L8BDedlOiTFkMAq6a+qnNJoHpsFHz5l9vTF8316tuRwHYnQ
	 Ju87TY+7CLN3rmPirg9u1BK65Yh0XI5NmlsFf0/74ZT7qsTfp8dF7W7mKJ/3XVjH7rw0C
	 BaIxMko5/QuGrZodFSaABK7iwWqwVCFP2u0Im+pMvp09/95auNfAPo/ivR6hAkqfifQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=cQMWrZfZ0pcd7bY9SrGirLE6YDnQXrr2o0LQh5qm4vk=;
	b=KgujgFxjBjRFZCXYs0L1a2CU496UAtAJAwlyu0cRa+7xYL6cD8Yt1DizGHP3VVZ3MQMy
	 X9qIKXU0olNVI4Ck+9B9+k8C1/Gb54fcN89JLiXzUn3m7cvDOyd2sc/E0AbvcdwsRxOKp
	 lx3ZjSfgr4edNT8ty3+Uj4CaINuWcYdiv2ougW2a/KqBl6rRxQP+NV0eUui4is5mOC3W+
	 knGSw05+hPDYd6w4wDSF7yv6SUPgeS3MRnMHrsV+cpt/9z5Xm2Rq7r5PTwS2R2iFC8LTx
	 zIDM5I5ip00VvNFyoUZWTJYwrw1a2PVnZnaCZZIvzW7zKnWsBkr37OG111w9VMoR6AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EzSHHzie;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2AF606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 13:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EzSHHzie
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so12193a12.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 05:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796824438; cv=none;
        d=google.com; s=arc-20260327;
        b=hC/v/GqfAZsb0IbuXVcsBYp6Nm2GFtgdtTl1fbCS5uUROeSnZNblFb0+6MaB8BKKxJ
         n9LY9BBgmdZJ9y8QcNnGghtjhc/8BA75ZBMjGtYQ8oNE70WgRu028WT4UilIyDjgiXOg
         r8AMwT0H80yYLAXeLku84vLTtgCYMoLhHGHP1JGRJPt+bVa7pzU59VDDqKeK0sYlIy6m
         yN2WMF0+/aNNsSTJL1ZSA9c6f8D8X1p7PW8N87lcbrapGG0nxMPpknrsC7PIz10GmvZQ
         dSBZ6vDugs6W4iM+eEfN6OGkJlOxZB3o5BSB3QDV0SXiH1dF604EHnYtWptmDTmmd26A
         3HOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=cQMWrZfZ0pcd7bY9SrGirLE6YDnQXrr2o0LQh5qm4vk=;
        fh=zDvdUF0eUAc1Ie4/dJi+qMas0LEQN6UdHu2wdU1RcZ0=;
        b=qyQuegqix0gRXKpyQq/iZ04ukdwU9Bibe3xtUzBfgQYRxmReAJMSTUnez+Ubua+Giu
         l5bp03Vu04x/coBBeMNaaAg25AbE/cuOmQILxireFsgkvi5lExGtGhDVcPzba821t9HP
         CZDPB0PWM/vgb5XfIBAMjDeL9mUubIjii4QT1WKF7en5rETp8IwySR+SRd9xjI7/ekFk
         csNHqor9ddk7Q1bJkEKJjSrN4Cl4vvK0HDUFuTxsv9iGCSxlD4x/F7kCIL+s/ky0ykye
         zqH1xN2YSQAn9nh+ixWbpKaE6Fm53miIb5KYN/QdipUfBy5xHBMAforGag2Wgm0CB1zZ
         bMwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796824438; x=1797429238; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQMWrZfZ0pcd7bY9SrGirLE6YDnQXrr2o0LQh5qm4vk=;
        b=EzSHHzie6T20nSSI5D0vW6m2QZjiZCVga6VH79Vcsekh3z1A26uEnCkDeuLhuNCBGM
         824r9ytIiP78nFqYRUt2/66zGqD526uhhBIDrIsyKOil/eyg3elSDqQRP4A01MUoH16o
         xxIBktvabG8ebbaofgdspKwxWS9cRt47/ubrTunV/1Yf4EO9youeTte9ok6F1S2RmEEI
         2SV5aIe27/cPLIgUaaq7OYcr51AUi1Z9bEZzwHr1rw/3REcFVRCCdgP/Q672WxGsza5D
         mLMoCe8YY+6rLd4nZ58VkGoyd2rRmUb7QodA83ik9Qph5TFOWa3tn4IEiIIRC+pm7AmI
         fcVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824438; x=1797429238;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cQMWrZfZ0pcd7bY9SrGirLE6YDnQXrr2o0LQh5qm4vk=;
        b=N8ziU74/dcPg1JpQUqwJA/DEAYYO/hcMN5vMK7OtwhO59ElGER1EmdJcaV3BBzE4nj
         PfCnVbIQM6HNf1WB0S2rGrvmbQ4ozN6xlqlLGfSs7hHdYTx0pxJkgMYNoCYcAdECRVyP
         km/s82spPaMbJhQWpU5aqeSObAMhr+Ez/HftjB3kJahjjD0MgrBQ39eF13GeLJg7ErNt
         N6/AHl9oNHRxwPXAM7TZlyaoDkZbJ5uulASLsqGtS03Nqy9E4sEwn2TGoFjn39cQ3lE0
         cTEi5KR8EE4J2KpgsrXX4a5nlhB9D9e14oErJ3tgporjQ8NQVwX3x///8hIHdDtu5PXR
         DohA==
X-Gm-Message-State: AB4q+uE4BxYLNChFgeaY79/36syu7Dy/2DH/mkCXPOFlfuySGmrHqCKt
	nRaGhkp8A/cSbRVQ17MEivMsfHMuBpHStaM7WNhuUOgEtkBFFyAV/yYsOzgXEb8dCoBPmfZ7S2k
	gxjuquIJIYLusbeN5NJuR+mzN507xGhN9mSQSZn2AxThlY8d4ZMPpog==
X-Gm-Gg: AZFdTZfnVDgzeXekbcSNXaMVYMLhTxK9cFA5NGW7TbbVWpHgLa9Rx09MeinpC1yvJnq
	DDrVi8hW1IiSYb6f0omcaoO/QrqHNMK5x9svNG8XoSLEJhOrofOVR/zqcop2fbKLS5Mi5gjU2EU
	Xx37dMD8UDfIKdE6lNFn1i2Zuees2qVKOI2Tfyp32f+gy8A6RGa3oABA3sJmY5WGF3r3g8s3cDJ
	2+ZhJJsWWfoHJevcuHwVHq3+/66J7vjMIC/zh0r/exVP0Qf4kcP6mPFkUTezIfWRFpm5oaSs8eX
	/98PGAqyJU44Yl2QUJLBSrSqIq13tlp7sO4038lVKZBwGkf1dbpSF6ZhpPyKdi69D+WXMpMwJKF
	ngE0l6yV4KMS3LbPEPJfJyVhtVHblLW2uRD9Qe4zNLoL7meUl4lWi/PpoaqLYW6RxVNZD5dbGdr
	cgk1Br5Mu/i0ds1XuyLbRGpj1NxWo397g=
X-Received: by 2002:a05:6402:a591:10b0:6bd:37e2:d0fa with SMTP id
 4fb4d7f45d1cf-6beed1aecf8mr38568a12.31.1796824436824; Wed, 09 Dec 2026
 05:53:56 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 05:53:56 -0800
In-Reply-To: <xmqqcxrbszaq.fsf@gitster.g>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
 <381dfab0dd58205de318f46f3d2c15ba6ee7e7ad.1796672422.git.gitgitgadget@gmail.com>
 <xmqqcxrbszaq.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ravi Mistry <rmistry@google.com>
Date: Wed, 9 Dec 2026 05:53:56 -0800
X-Gm-Features: Aa3M54qC9-MB0EefwN9ow0JoegZK9uYJxRmmhP1JMIpcHv2pBPumhhGUSts6MMk
Message-ID: <CAF+mdidJ_K1EJdA_OoxUNPzFi4VNUkudFrcei2VG5vHBNRLk-g@mail.gmail.com>
Subject: Re: [PATCH 4/7] read-cache: add read_index_from_ext() with READ_INDEX_READ_ONLY
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Siddharth Shrimali <r.siddharth.shrimali@gmail.com>, 
	Christian Couder <christian.couder@gmail.com>, Patrick Steinhardt <ps@pks.im>, 
	Taylor Blau <ttaylorr@openai.com>
Content-Type: text/plain; charset="UTF-8"

Junio C Hamano <gitster@pobox.com> writes:

>>  		if (!must_exist && errno == ENOENT) {
>> -			set_new_index_sparsity(istate);
>> +			if (!(flags & READ_INDEX_READ_ONLY))
>> +				set_new_index_sparsity(istate);
>>  			istate->initialized = 1;
>>  			return 0;
>
> when we did not have the index file ourseles, so does "READ_ONLY" mode
> matter, and how?

For repack it should not matter, since repack leaves
command_requires_full_index set.  In sparse-aware commands,
set_new_index_sparsity() can mark the empty index sparse using the
current worktree's settings.  If GIT_TEST_SPARSE_INDEX is set, it can
also write index.sparse to config on disk.  Since a read-only index is
never written back, skipping it avoids side effects.

> This avoids expanding the sparse entries.  Even though we skip sparsity
> conversion, we still call load_index_extensions().  I wonder this
> interacts with extensions like "sdir"?

"sdir" should be safe to keep: it has no payload and only marks the
index as sparse without expanding it.  Patch 5 checks whether the index
is sparse when walking HEAD to skip sparse-excluded subtrees.

We also need the "link" extension so split-index bases still get merged.
IIUC, all of the extension readers parse the index file in memory and do
not write to disk or fetch objects.

> This somehow feels a bit brittle.  Shouldn't post_read_index_from()
> learn about READ_INDEX_READ_ONLY flag and skip the processing it does
> that are against the spirit of the flag itself?  This caller instead
> knows that check_ce_order() is (1) a part of post_read_index_from(), and
> (2) the only part of post_read_index_from() that is safe to perform
> under the READ_INDEX_READ_ONLY flag.

[...]

> Ditto.

Makes sense.  In v2, I will pass flags into post_read_index_from() so it
runs check_ce_order() and skips the rest when READ_INDEX_READ_ONLY is
set, which cleans up both call sites in read_index_from_ext().

Thanks!
