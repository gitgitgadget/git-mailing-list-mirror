Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847157;
	b=F7Py4eqhxIA3EEBpuG9Bd1kMWRnpeEiemSbv3N5phHStPLdMd++BjDFM+UOkN30FceYO
	 NkJNdS/pas6Z0NH02DMHGZSsLgmcuEiGgx6fBY5x5tPukpUEnZaga3GvENOpUBK7UJLLt
	 YHtxACY/WwZzwrf+M+CWIMxi1jzqfQNB9qdecU1KALdS+LLczaui57uUZUefhzxBoBSOB
	 W5vAmrvmu+2Ws+7jAzaXycuUzMz9aqZv3At2m7/9fwgKpaAR1Z8wbUZYgfWEj9yi+KPUj
	 Y6ICwFgBKBkRqAZ9IC8m78hZeKqI+WkrCkJSmKmF5Ca7VeRYHTxQJTPFtlwd9g6ReVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=scIiYy87ZHe2YRozwmb0DZu7GQ4gC9stY84aUTmYnC4=;
	b=mRPeAIryMorH7oo8fa0N6fUpAmKBk1zz4+v6rYB2Nr+xPV4C1j0NNU8HxcAN3tzCgkC9
	 3hYNnbXFDP8UX7JEclcG6oO6jyLRWyegaGH7oIkJA/5sJBu+OURyGPPar4lRSxc8ljXxN
	 0bqP8/49FbhFHBbnBWMxuV/IE6AM/+wBTuA1LLzf5Sl7kInV/uvoSd97u9NA2+aUmoFXu
	 MbQ766wM+d1PejP5ukZsgy/3KfFJjW2/T5kb96BS1134yBduD8WDKNuzW5Y40T3zCCbqB
	 0T/ww75CFaDuvAGgp+vCMcDCYXHDEXDWX3obdQj4pTIJhaPopkXMAD/8vKzt6c6EOHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AfptD5/E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FD1606A323
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FD1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfptD5/E
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so1692375a12.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:12:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847155; cv=none;
        d=google.com; s=arc-20260327;
        b=Zy4V/mAoVW/lRSV6/fMRKti2PXaCj6wZddtyyPSVi1v5hkPKNN4YO+0rpB0h8p/B42
         fHAhStUK1vkT9mLqgrXUvMTFm7uzT1aBpfkmlJVB9o95CXkDf4pBbgpN/qeF9IO1XQb5
         9/GyZ9S4vpuwMhQ8msv+5K8UlgdVrfTUVlYr2s9GbS/11lSr+tVzT9ziAdtTm63HKH7+
         vL7Tl9eOuy/YHeKIkZEF6XsbeMZ0vodAZzQ3eOsEiUvrbVHaI7CeV212FkJ4tCfsGX1k
         r9/AcrJWrFowDODElBNBBuKs+c+x3ZT4KLaVunkLqQliUJgzLHQ3VJY3WL49ke/5yUU1
         CxoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=scIiYy87ZHe2YRozwmb0DZu7GQ4gC9stY84aUTmYnC4=;
        fh=eI0CCkPUCXz5coLuC7KQo72zFHm6wMUUsRUtKf/5EX0=;
        b=MbF34kNhYHroHtDv3EFc8cdBT63+qHbri4dZUdU1vnwzHdY9DH8dRVbLSe8wZXN6EI
         1me+q4hQEiR+wE/Xj7gc4tRsvTSY/QN+MZgdqEvegU80UsfO733nk8Y0WpBCuFGhGgqU
         PdKJfW6g6jMTY3jkNUOFtDS/J4iORAX339/5eKMUmPVeUmGCu28p8TpbBXZPiyus6uaP
         inc/P61kfOjilEAo5Eyly3/H4lu3s8t6Vlp4ao8ctAHaa8R9UvjSbhweFqYvudMIebiX
         q4kv0ZMKUE5znQxZy8nv6wlP8yWBagIOwptrnmE0124uIkI02jKIH54NUfeOr7koWwUN
         pWcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796847155; x=1797451955; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=scIiYy87ZHe2YRozwmb0DZu7GQ4gC9stY84aUTmYnC4=;
        b=AfptD5/EwC+Y7w5G2u5sy/Za0EwiaH0dJDAZnvFR7VtgNlX2tKRGXbY+leOG6xam5b
         gxKYZoe7oYKzyJrAMALx/ofeBTTWa7BQBqOSmo2phnRQfOixnQgIOFXpVS5bPlX/bT5v
         uBuOy2ABICLubSDH5EHTy33yyZr84zs4SXALFyamuJMo5Xn34bi7CWJrbucXKuMcSbBn
         IuAfKqxRZOQ9ud05D19JVwpR+UtQvHe62B8QaD0VkEt20T13vfJR71p2+WnWqB2Rfet2
         NvtoLM9gBaTHhrffr4JeQAfgMD9vu7IHV82AFW3wtKStgTVsIqPRUgWBGaXNjp81Qlr8
         ckog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847155; x=1797451955;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=scIiYy87ZHe2YRozwmb0DZu7GQ4gC9stY84aUTmYnC4=;
        b=GE126HToV05wGDXclDQe76Y1Y7LlpXUUdwELGXvdRTdwWs37VKAp96NY4x2sWAUK6/
         ZtmtPkDq7dw4X5UNgNCuw5eNEN+y9KDQIabPZ5/OWUpBZX3YAyQ1E1SWXjMVtklgYpj4
         jYPg7dIFzEOl/sLha3POOvIGGPot+pWoWrzY3BZ/VxXaKH1DXs3NEIdt0qEF+qW/T+nW
         0hqVFA40ol7WQfn3y813cpg7YVQy7YOtDgHpkgnCf2buCX8EwqyGai6kGRmBV7jjt0cw
         FJm0ULwhcQDd03dom2TsX4ojJvSC9kzdOXBPCMbz1y3kP9H2s5sUXJyXEAt2DoesrWwP
         sNgQ==
X-Forwarded-Encrypted: i=1; AL+hErHg4FsIBQG2I7g22yEjIWQcNNLI6pljzSzVovwYjg9/qmFaBcEHLcUMSjlG2w8QoRHBWUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ZHjMbALvWQT4vW/OpaFrYA42BqYF2DUXmF5M7yjn1SD+V7FJ
	73i6YjaCgHIkUvgKHCGvw5VXmd3KosOas8cOjV3N2AxEAtI8yfxwwgz+tgClfSKxfnBRj6Lnfmq
	I7hV7DleT/dBWFhfNlEUisbo84RyC7ws=
X-Gm-Gg: AZFdTZd9EG/JAuT4p8D8V/pyoMox77u29upjjdoAHwUEkcxMfWU4pIvl8VtryeBcOP0
	C6LdVTjHm2exPvWP4HfyE6YygTsfHCAkx7AbZVbG3u/epji3HxyHIPOkwHpl3IlNT7Gq2v2D/hR
	D5L2TVxy/9tXJDxCNIg2umUvFTDdyEaYzDNW7oUtZbg5tSwG4boIjihEbgFz1TBVDdoas1YAcnU
	cAA5NdcfJoPDx7LMykk4YuMl5Whgy4v+1VmSGK/BC1nvxDlp/ReCxp3sgJar+l0ywUpotn7HgQB
	kJPqWWJ5wIycgUyuJoUToZion/hAJgQBLjhszT6UXWDfznnxEyyo9Kt0Mycr87X5B+JvnHdy98Z
	8E1M+qiiqzCa7olnhfn68YmqjjHScwE7Ehzni
X-Received: by 2002:a05:6402:42d3:b0:6bd:310e:8667 with SMTP id
 4fb4d7f45d1cf-6be65feffa8mr2244711a12.44.1796847155404; Wed, 09 Dec 2026
 12:12:35 -0800 (PST)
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
 <pull.2412.v16.git.git.1795633584.gitgitgadget@gmail.com> <f94dd7244335206114930d33b2bbaa577fece4f0.1795633584.git.gitgitgadget@gmail.com>
 <xmqqpkvss5dp.fsf@gitster.g>
In-Reply-To: <xmqqpkvss5dp.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 9 Dec 2026 21:11:57 +0100
X-Gm-Features: Aa3M54rAwOwzlMwQKj-o8gyUmsOkte-D7FSpIV_Y1uKhkgqZKAEpkW_fXvkLVhU
Message-ID: <CAHwyqnUhbQCtLEeBKrQwbA_7nx1TPyfzApGiM1XHQtTK-CFAGw@mail.gmail.com>
Subject: Re: [PATCH v16 3/7] fetch: add remote.<name>.fetchRefmap
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood123@gmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Matt Hunter <m@lfurio.us>, Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Content-Type: text/plain; charset="UTF-8"

> > +     if (effective_refmap)
> > +             filter_prefetch_refspec(effective_refmap);
>
> Doesn't it break "--refmap=" and "remote.<name>.fetchRefmap =" used with
> "--prefetch" if you call filter_prefetch_refspec() on effective_refmap
> here?  In filter_prefetch_refspec(), any item without a destination is
> removed.

Yes, it did. With its only item removed, an empty refmap looked as if
it had never been given. In v17 the refmap gets its own filter that
keeps every item and only moves non-empty destinations under
refs/prefetch/, so an empty refmap stays empty. Two tests cover
--prefetch with --refmap= and with an empty fetchRefmap.

> > +             if (refmap.nr)
> >                       drop_destinations(ref_map);
> > -                     map_refs_without_dst(ref_map, &refmap, &oref_tail);
> > -                     if (orefs)
> > -                             *autotags = 1;
> > -             }
> > +             if (effective_refmap)
> > +                     map_refs_without_dst(ref_map, effective_refmap,
> > +                                          &oref_tail);
>
> This does not check effective_refmap->nr, so when no refmap is
> configured it still copies and frees every unmapped ref in
> map_refs_without_dst().
>
> > +             if (orefs)
> > +                     *autotags = 1;
>
> This probably has the same issue as [2/7]?

Both are fixed in v17. The call now checks effective_refmap->nr. And
yes, a refmap item without a destination left an entry in orefs that
is stored nowhere, so tags were followed. map_refs_without_dst() now
skips such items, and orefs is only non-empty when something is
stored.


Harald
