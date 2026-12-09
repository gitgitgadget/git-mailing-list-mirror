Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846836;
	b=gGIGONHMWQed7Z+AWhP9wdyrHnc/OpJguWCZ4rCBFnR59kGv0/UcbeH9FE5cIOhEgUZ7
	 H5mubWiJl+i2bxFe+nQDjqCCUqL3oKm9g7L/40Au8Dak5iANJSVzkOc4d0oEg48gEDpTU
	 S4JUc2/sncCJSfX88Tub5/lndTa3/H1qcyHAkOY7aiHuXSjPccQjX5GCd7p0frhx2VCWV
	 r+jg/fTiqGxYev6Zka1lJTf4K9dhdx4A5HQ9Via1NtYroDDUsY7fIa+uq6qHRzR7q/7BG
	 JMKLZN1uExU+vd0BNshNLN1cxsMVi5jcvepSApPrL11NrPHjDPvpzkfIIc96MJ3iJpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wz7uEvZsSxVnHq1SF5pD8EwBfuXxwFwCQtCCaGznrvM=;
	b=QYIPf6mYErkYzewaSVZ+N/NQiPnBSiOIdq4OvoTsDPe9+3bHo52DmL+IAxsPrkCJyJB+
	 9t9kqK9JpXsYGwjqjkbdOxtFbt4gBqXAIjvxxY/qwU5nT2thG0F2XSYxgF6NhWt4ffROt
	 Li1ynqaNNSZD25I+hU+MBc7SmNXVany68S8zsrAZUq/osqjS166XmidcmO6PGrDywwWKu
	 tg267IPquAC0wyxh4nhyKhWiBwPacCmya69tkopW5pVPpJH3ZwHFIPtcMyNCu79NV5DUK
	 P/wY4WjeJoI18maQU4VAmYv6GxuZrX72eFABS8JZRoiK6gPQOnwGx0egNWG6bypKCWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1898r1S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FE6606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1898r1S
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55995a9ca3so142896866b.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:07:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796846834; cv=none;
        d=google.com; s=arc-20260327;
        b=XorAsodUTwvyQr+pKv+E5NTvrdpBTvmFdv/zXfAEIxscEbGVAkF3vuZRZfMiYzZX2m
         ZKrCdLFtbkfxWuXfioatO4FcuzXy3DGIEdyTqHZTaxneehgrQ340JtWqbMmB/Ri3/ROp
         dP+X46X+lVHL4/VA2M3wPcUPLC05YpzOGX6u2L6B4lpY67jc3jtL5BLRd359VWXo4eF7
         uldmNnIDNIdTp0bPU/c1iU2iBslsy4G0tYq+rc/f2sWbWjVq+syivBw8k03pfVfLJ4Cg
         JBqcCzudALHcc67fUOwT6vLlJmMe7JNAUvdbQV2jepempEpSBROCIbFn54utKg6ZgXIE
         OJTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wz7uEvZsSxVnHq1SF5pD8EwBfuXxwFwCQtCCaGznrvM=;
        fh=nNncwGcWI5zQRUSbLza8YiHd16YO5NoPctWpEY7+u3k=;
        b=A8BdP5i4NR9Y2QsEMi2L6siRDNAJT++bppauQL0MDAxR1s6/2R5Pghg8+OXIGqxyrm
         bgQnOXe7c7kYZdzehNldx4pg+x7rkd/l8PWAzZWywgogkh7Mh504DK/rwx6UP5Ck83fm
         wy/JaCrHjOCbA49++gIVsYjHOnqtFGOh/uXw+xJGPjFSxuRZysg5Ndit18N4UmQleCRW
         4Icq/qQoUbzxiwBKsjlpqFHcgcan8HkySR/8c3LzW249NE4JCcerr8ShpwVEldc3QVQF
         LfimDNHk0jVU1Q5qeLHSFB72QZq/KBs/pmY7nFuKmzzuYwu20+9YqER/QFyTMrgg+cNC
         BYvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846834; x=1797451634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wz7uEvZsSxVnHq1SF5pD8EwBfuXxwFwCQtCCaGznrvM=;
        b=S1898r1SiuvPPy8sp+N7Z7eYxeLV6az2rnVS0Xfjmsj/XTF5yyBNoUq6iD2RljSPXT
         BTMaSiz/BH8KDHzRz3JiibTt9bN33i6P+bqAAqw9lXwQVzvbJfBxCd2m+Mfnnl+aMXH5
         3+/BAhlwXS6o+VMHIM/1qFoTnlv2juElGg/SBDSI3O6VnJc8DcE8JnvPR/rZY3a0IzC0
         /HWtuV72vDCalhwtWevp7h2fsLMDzW0ARQw0YGf2vgEYOcSYnx5L6Eli+g0IiRifJzuU
         nryRvvqJjm6MgUWiC/PrJM4/tzjy2G/SlKbTIl4iQeo3HaAz4Xsr711JHHmKFpuqklka
         TblA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846834; x=1797451634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wz7uEvZsSxVnHq1SF5pD8EwBfuXxwFwCQtCCaGznrvM=;
        b=PURT7adZANg7GhR2EwPbj0kAHObOZJwdguAevti+gz5nyJ4Gp6hFV+Uo7FYZMR9CFH
         a9wFwPVwG2e+F66tmhbLA+KVVWyU95uK5HayZgMwZzkGxzioiGkJCA1s0u7o8Nywg4kR
         KXNj1TphzzJO5bvGS0eniBihijht8gC2ys8Sih9d8uWpB+GcomTaNzvOFY5NufF+9oJy
         8ZdrcKesnxfz9vErKnMU4+kIHQnWEmqqdvxtEHTd84+DBMzIvRrXHE98XxjwiT8HH3Op
         FDHUPhley+wWxC+YCHfKarSR23zKWhNzbrmkpNBtWggpB08zRnwLQn8TdfhYwOica0bb
         sf4A==
X-Forwarded-Encrypted: i=1; AL+hErFpIyUN3oi4XiP1y0eBxiEBM5vXpn9MfTxEIQQKNkKMUOrvXQFrcA/nDgrKiEy1nPZJX0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP4NvwhFa86WuTykSgpZZCPj/ZGxYwxZdl3n5kOF+RWJE4aUB9
	hSCpwCHzY6xmTlqzYmhqOgP49FEWaxDrkRbswslf5V+R6hBGawSJkw5kkJ086m64FOmDi6X9OhV
	2lDAfC/s3jV9/isW4tfyjV6BcNNxMfro=
X-Gm-Gg: AZFdTZc/FXBPKtmN45nD1JhU0/ksPHPqkzBmw5rqQTeS1DaQ6gJ7mLbOLDqLjhJGkt2
	zj9z9VFDSc3+m8RetDMvjunMDNOCTzzv1wT8ZOZldVCSjeE6ijS2XBSL24fgcQl/7UV0jvS9U59
	aShS3pyrbwKdxGRyVSO8n+4LG8i9Sj2Uk8VeOqmfzXR8MecvOUl/v3JlTuTqa1oiZ7JN3lgJUA4
	Y7+MqrvDfXMf8xYqxqZZNPqgdzdognk7ESgJkFqmPemesYE27eWnvShgcdTToM/ff2ebIPlRqoX
	8tpfK07eErIDOJglXEF4p2YHiMX5b7DC3m2MQJOD0jZvhAqEtT+fhZzijGp3KD8kglhDntcW/Y3
	XF3f4AR7MLHAL96W2P92VPfBkShhDDF2ENBYTPg==
X-Received: by 2002:a17:907:7917:b0:c55:8878:c563 with SMTP id
 a640c23a62f3a-c55965e43f0mr270570166b.45.1796846834189; Wed, 09 Dec 2026
 12:07:14 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
 <pull.2412.v16.git.git.1795633584.gitgitgadget@gmail.com> <72c288a81ece231434d3e4fa870cce714c9942da.1795633584.git.gitgitgadget@gmail.com>
 <xmqqld6gs3zp.fsf@gitster.g>
In-Reply-To: <xmqqld6gs3zp.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 9 Dec 2026 21:06:37 +0100
X-Gm-Features: Aa3M54qrQlOh9pX9L1sPmHbRQ3q0BvVv6RMzKPkGlwUmySP3vbEPke1fLk_K3Ic
Message-ID: <CAHwyqnUmTM7R_15VVj1VnoKxw-nH6QipfkbvL5EhyvsJ6cr04A@mail.gmail.com>
Subject: Re: [PATCH v16 2/7] fetch: let --refmap apply to configured refspecs
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood123@gmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Matt Hunter <m@lfurio.us>, Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Content-Type: text/plain; charset="UTF-8"

> > Tags are followed when the fetched refs end up stored somewhere, so
> > --refmap="" follows none.
> > ...
> > +             if (refmap.nr) {
> > +                     drop_destinations(ref_map);
> > +                     map_refs_without_dst(ref_map, &refmap, &oref_tail);
> > +                     if (orefs)
> > +                             *autotags = 1;
> > +             }
>
> Is "if (orefs)" here enough to tell whether anything was actually mapped
> for storage?  Because get_fetch_map() still appends entries with
> peer_ref == NULL when a refmap item has no destination, a non-empty
> orefs does not necessarily mean fetched refs end up stored anywhere, no?
>
> A refmap entry without a colon or with an empty right-hand side (such as
> "--refmap=refs/heads/main" or "--refmap=refs/heads/main:") likewise
> creates an orefs entry with peer_ref == NULL and triggers tag following
> without storing any ref.  Only setting "*autotags = 1" when some entry
> in orefs has a non-NULL peer_ref (or skipping refmap items without a
> non-empty dst in map_refs_without_dst()) would make "--refmap=" and
> destinationless refmap items behave as documented, I guess?

No, it was not enough. A refmap item without a destination adds an
entry with no peer_ref, so tags were followed although nothing was
stored. v17 takes your second suggestion, map_refs_without_dst() skips
refmap items without a non-empty dst. Every entry in orefs then has a
peer_ref.

> We would want to have tests to cover such cases, as apparently the ones
> in this patch did not catch such a corner case?

The v16 test only ran --refmap="", which adds no entry, so it passed.
In v17 it fetches with --refmap="", --refmap=refs/heads/main and
--refmap=refs/heads/main: and checks that nothing is stored and no tag
is followed.


Harald
