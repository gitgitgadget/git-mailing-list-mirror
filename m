Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743346;
	b=C2rgCo/JqmdQy8MGI4KfJIvlLUB+3xtSdbNw2bTSkMmBlEWI6HbdPkT0CQoVlBpsnC0Z
	 gjF+VJNxtz5iI3eeeyZsOHte+ZAoozdY4TRuCFwQGu3oJDIvVkS787qpCO9oCrldXvVyc
	 ke6dssnXKld0vO78we+gSPDZau7JBzC7akSaVnLYyvNi6vAo+6IBuUyytk5K+StodKAd9
	 reoXbb5rd9D9c5CJN4YkLmGu85cjycNc8Lx1wl81Ibo4rVL6dq012/tEiXeQzPB3ZK6Wv
	 fmCuN4eWrfsB9kRK4KKHSJRlN5f7Y8gCf4m/SuRk8MdfGi28E8W5cobuYJvJJy/jPjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SLmjtWLv5gwlgdmjOaIGIoX8dp9BgKUouPNttnoL4rc=;
	b=FLKED2Qt+Et678ijsREFouZUAgmDEsWD8nNN55ABjRF7jJMHI5dkHVXte1xsVIJr8USh
	 y8zgApXAFyd96NiY1Hm4b+Whf37QkVbl/cZPFSuCmHhXOZusfTfntj/tEBN+kwsJGfN5v
	 +SYohLmvDlFWRcs6RsEkgkL/rbwTiPMc11ShLY1oEb1cZqhw6amdkhb2wy/O1ZmBvI2pD
	 H6JdCmvyNqIfDDwCMt8syoAuLTQyCO7mzTF4qxTPgA+f/t5j5BEc3mx+V0gy+gY8b2AQ6
	 sy4fZK6OG2/WbccMpDgSJAM48nrzWGB543/5jfMeSv48HwD6aQssqM9ND7jbZ4ZgAEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kdj/HcpK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77046606A696
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 15:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77046606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kdj/HcpK
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb845433b8so47215e9.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 07:22:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743345; cv=none;
        d=google.com; s=arc-20260327;
        b=kSQ4/Giy3m6muUVTjPuYesLdlSQoSxsE3HDzrhjB3DcvEMEXqttwUProWT/dzVesvE
         FeBJhfCbLWHCxFLJRqMLyFwjt+vSlZiG027mDDsVuMtWBkg3KJzuQh5XbWsHKKWoVwq8
         qEAu1jIBTyPLKwsk1ukFcyjrvrt0BahjOiDQOzwQA+haYleI37syfro813cv0wJxetVM
         1bS4p7ME4b/NJPnY8x60a7MvY2dw3Rmg30ZDq/dCtl7SgXiaAnXV+Q+x7jrJ2NaUyw0a
         quh0Zyuwg5QF0Tq1Nnl7an3DDuKPMf6PaS3Rsr4ghtigi5h7xEzMjxcBAA46UDTW5rqN
         JxXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=SLmjtWLv5gwlgdmjOaIGIoX8dp9BgKUouPNttnoL4rc=;
        fh=zDvdUF0eUAc1Ie4/dJi+qMas0LEQN6UdHu2wdU1RcZ0=;
        b=lSpTy2dcWNdDfhpSCD3zJOT4bJBaUleV9VlR3aRlKzbMqHyLKDWdRP9xN5XoYH1CNV
         yaExRN9wEy0ehF2t9LAbqeqEX96IhwOHgoHjDSUnOgF68di+USO9GaZ6k/IPuccOrrM3
         LutrkheWN6JQg92I9j3gEZKZe3JmlA9kJIpHhfY8pGshbHWAL4/EBcAQ02nonQAtlzIy
         yEkIGvdtk5q9RLlT+mPtdCNDjhDkGNEgiWubWDzfygpkN7wnOz7e52bDLZOPs8Ecaumd
         GFY/emnI3sGNkGVx1rJKSsQRkbps84rmIrSuXhF3+hVCMRsD0bFYXb4DW8b1E9wkHsyA
         BbDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796743345; x=1797348145; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLmjtWLv5gwlgdmjOaIGIoX8dp9BgKUouPNttnoL4rc=;
        b=kdj/HcpKZR6ZeobT+zJhzW5uONpaPRa30tifBy+X1Vnot9cZBfUWo1CWD4nuAw8jlJ
         TxvH8TjNdmPAqXYT1p7a6xogMPYXLpuzw5DzZW/TXNSlmcHYgS0M9uEhjQ8SMGCfKIh9
         gyhnj4TDdnlew7xc01ijOTt5x0yX5T+gETVV2NEL6LpEJDkx+rvd7TRkjoCDzgF7cHxy
         89Jip7vZ9WoGRxuzk4bcsXEveOQ8j8x2RgEf3hgeQ2xLOYpPnykrhpm4bng+cVRyqhSn
         k7Um1ORBujan/v2TmEfjaHDPcONe+3QdxUgVbvwQkmjgG2WBg0X1s6f5Cjnx/pDCNcqK
         Lqpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743345; x=1797348145;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SLmjtWLv5gwlgdmjOaIGIoX8dp9BgKUouPNttnoL4rc=;
        b=sH689hlpr0z4TN2+n2vEbEK4jYTdFuzLc9wa9w9lHDeOvteUqTQcYC3miYXC1dko33
         3cRl1L6FEBFVdBDJbWBhXc1qQBLSn8RLgfp3PHpZgbi/CLBD+mG2jDdZtbVznOdGfEfG
         bkjfEaittEO0NUqeXLNnK0171wjH8Q9jewsmF3mF15qOSVfsvr55b/LQtnLIzky/SE17
         GJOZzBnAwe9OFrH4T98EreFWPVF9QwLY/CzAM4zdoSc7zX5UL3ienZqBp98QaJUvn7RS
         1/bQZ/eZPNAp1JmdxZf/5xDHtmtsuYD1HNjkN8roGSTjZxrHbObc82uCHgaAU6gkSgDS
         /gMQ==
X-Gm-Message-State: APuU4Z/2u7fbEG93HQO3pK00mwfBx5Jd7UBcSdVhDazq4fuRxD0NOSJm
	+o0lpcNg8UvRDD4ColqBV0uOqHx9730X3eB9IVmUKYZFrCUPa8rSUqtiIIcjFoTUx2DH9e8L5PA
	3GypOWjeML0V2/PqAajVtq/YwIWp1TQmj6Aa/de9L
X-Gm-Gg: AZFdTZfTyxWco/hpgYyxG5FCZSa2GcfzZAy6KkzSTx2GA2tu/AUBy33b/0MZoHzoOYl
	qnTtqUbb1JR6kQ4Ju/bBsTWTAzkZqnxr0l8SrFNpFxdt3AZ9jNUTWwiqtoBmqjvK5OPGHP/vEPe
	eK17pYbS8aRRKtMPPI6+MezuqBjhvS4JkQghhBAm4X3qRz8rbCfLtdch8YzgHGuKO0DTjPGAXRW
	P86nfGbi6s9VQ6YxWyQZlLEdR0z54ma3jlS4RTFAyggdy6jjibLM1qRyQY02Pm/q1Cqy1K0Fpyw
	+cBpCQNzmE9IOgtqTYf6KgHjhEUvnn5qSum/aUMHVVJBy6ajXVxPUhynvgWCsF676jb0hlDzNu9
	UHqSgsIiI0Zu4wavziFFtwJq4+OffG/yQU4ZUuor/JbXv4ev9pzRY1XC8j30i7aotX2XewSR+M0
	Cj2d0aCviR2yCPkstOPThfvrUx0cFEKXWqPgW+66O1yZdB7mTZKdIT
X-Received: by 2002:a05:600c:a08b:b0:4bb:b631:92e9 with SMTP id
 5b1f17b1804b1-4bc073d1275mr520705e9.12.1796743344192; Tue, 08 Dec 2026
 07:22:24 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:22:23 -0800
In-Reply-To: <xmqqjylkxie5.fsf@gitster.g>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
 <817654ef5948f8f42fe2e4e7259c59a6887ee29f.1796672422.git.gitgitgadget@gmail.com>
 <xmqqjylkxie5.fsf@gitster.g>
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
Date: Tue, 8 Dec 2026 07:22:23 -0800
X-Gm-Features: Aa3M54onmf5BfX-kCNvPV3zku29ayL7v44GJ9XfZs0cHWdD_uFJ23u873ZYJ6D4
Message-ID: <CAF+mdidOd6isZVkfqhUzJVTduBEJsnszFNq7W8cTB9DDeFK7=Q@mail.gmail.com>
Subject: Re: [PATCH 1/7] repack: do not filter non-promisor pack with --drop-filtered
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Siddharth Shrimali <r.siddharth.shrimali@gmail.com>, 
	Christian Couder <christian.couder@gmail.com>, Patrick Steinhardt <ps@pks.im>, 
	Taylor Blau <ttaylorr@openai.com>
Content-Type: text/plain; charset="UTF-8"

Junio C Hamano <gitster@pobox.com> writes:

> My reading hiccupped at "is not in the index" but the mechanics that
> objects referred to by the index is preserved is because they are not
> affected by --filter=<spec> and in handle_revision_pseudo_opt() that is
> fairly early in the process before we start traversing the reachability
> tag.  Some objects in the index may have come from a promisor, but a
> later list_object_filter__filter_object() call would then smudge them
> not to call show_object() with, so non-promisor objects that are
> registered to the index are protected.  Is that how it works?

Yes, I think very close.  The difference, IIUC, is that promisor objects
in the index are excluded by --exclude-promisor-objects rather than by
the filter: those in promisor packs are marked UNINTERESTING before
traversal, and missing ones are skipped before filtering.

For non-promisor blobs in the index, --indexed-objects adds them without
the NOT_USER_GIVEN flag, so --filter=<spec> does not filter them and
they stay protected.  An older packed local blob that matches the filter
and is no longer in the index is only reached by walking commit trees,
which sets NOT_USER_GIVEN, so --filter=<spec> omits it and it gets lost.

I will briefly mention --indexed-objects in the commit message in v2 so
that part reads more clearly.

> OK.  builtin/repack.c still enumerates the objects to drop using the
> list_object_filter created from --filter so not passing it to the
> underlying pack-objects does not mean we disable the filtering
> altogether, I hope ;-).

Right, enumerate_promisor_blobs() still uses po_args.filter_options to
collect the promisor blobs to drop.

> Given the error message that is triggered when the "else if (filter_to)"
> branch is taken, it would have been more logical to write this part like
> this:
>
> 	if (po_args.filter_options.choice) {
> 		if (!drop_filtered)
> 			strvec_pushf(...);
> 	} else if (filter_to) {
> 		die(... --filter-to and --filter are incompatible...);
> 	}
>
> but it would force the strvec_pushf() to be overly deeply indented, and
> is not necessary with the code after this patch, because the check done
> by die_for_incompatible_opt2() near the start of cmd_repack() rejects
> '--filter-to' whenever '--drop-filtered' is given, so what was posted is
> probably better than the "more logical" alternative above.
>
> It still feels a bit brittle, though.

Makes sense.  I will separate the filter_to check from the --filter push
in v2 after the rest of the series is reviewed, so it is neither deeply
indented nor reliant on the earlier incompatibility check.

Thanks!
