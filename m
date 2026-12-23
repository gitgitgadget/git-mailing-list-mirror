Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020736;
	b=d5xHObQ8m6Hv/MyZnRpw6SySmOJR1C4G/0rY4xmX2LvIDpggMaYsX7i4ubiIZiZcqIqt
	 xDSbAmAASNuPsWGvDUoTz/FVApKujZFNBKdG8L44jC0nE3Q+Vp0JDa6wMU71KQUoPR7R1
	 THxFUHrVvkpbUhPmh9GP/ixkekbitbf+9QhgpvTt5uMY0UJFyEUd3KsIq7Y64OLBBbzfu
	 fPy07uPX/zUOqLmXgymZoGWOw04bnV3gu3gvj08lVuQm/J92xOIBW1icRHw/N5clMUG2C
	 6IGwOb/r0fRq1gcD10THoJL+GukrsR4QeBvQScDDEXWKwhO+Big9gcKbys7K2Ue9a9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+WXNb6jv+efnNnTPDKJXe3fMWiXIf2ybPWNsrpKVhfM=;
	b=YSZrr5C13tBz6OSJO4lBerAThoza5dcbNtzTbynfCVChaDDuHWrk9QMTBQAkQW4sX6Ja
	 lQhyel2vKcuvYAq+S0iPz+nZTbCU4ubmclnt6nQ8uNiQoHrC2kP7jAekQuhMrfwfQk1hn
	 jfLJfyv1f/S8QZW0Xj+GFcqLIFtpIB66c1E4QQAOQ/QKBQg9MUuU/wp+VasOUW4b90QWr
	 Tcn6J8iuO80IT203F4gsXZ0/jJjaqcKHe88fJkGd9GPWwUvf2TvGDb258LyvFlsIVv85S
	 ddxXtPCvrCrKHI15zdEyzfa1mF9SsnT9/JZz01KYVByYLDj6cp1KX8uE50A1Lmssxig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLvKoUzv;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D41606A333
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 10:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D41606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLvKoUzv
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55abbe80d3so265625966b.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798020734; x=1798625534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+WXNb6jv+efnNnTPDKJXe3fMWiXIf2ybPWNsrpKVhfM=;
        b=XLvKoUzvy6cATpISxzScx/pmfjQ2gBQsLUJA4xHGZABgWAy4XNZshPfAUIh8DXuHUN
         6NO4gVQc9/EERC97+QuyGzoZtySXRtTAo91EW3TodLkHcAPdh+RTjDSf+N1uBnDIqNAY
         DfwN9fwa6gyTVyE3aIZJBLYllvv2hwTzd9Pg66jkISriqB6G3G9ItnEm3B7XzZnnTkBs
         T1ecBy+HwqsD7rW2vNKmRmrySPT+251cAMI2WMMXTLN6BPiu0AcFpTVcWb7CNWNClR3H
         2W0VUqUDP9NEjViluYVDW8XTA7tLhiyCwQPI1HCycplJDrY7bnZ2gncZeAOXUlC6P9wZ
         7cSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020734; x=1798625534;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+WXNb6jv+efnNnTPDKJXe3fMWiXIf2ybPWNsrpKVhfM=;
        b=eDpujHirk1KAYpi/TSLneky9xmfCAbOhW1dBS69lug6CwAaN6q4j3kBqurr2tgxr5I
         uDFgnlPQKn2AnA2aU0vwZ2PxKsSqWpKfXtZpU8S1bFNMyP/Cg4J6YcP42IGehC5cGF6x
         e44A7pdDfmAAtx9qZghmAyKH5MPtA7IuZmJ3WoQ/Bjz3TO/O45t+HLliaKDRUz7tj5uq
         Hjk4dwmvMyC3VdBt1eXlfIybyLDgo0Lwf/9sXScukAh6lvL2prxAae5RUWZjrlfTRMVQ
         2CVzGL/OsL5wM/ol3s8Jv87GdmCFoh80ua6txO3hJ1hxHAYEQtTr6xzT7aFfTyKS3PbD
         /5ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGHRu3o4GF9BC2zOJ73kRGIPHwhyKN6lBA+33KU/k9v3nFqr02NsDk7vvs2bqc2u0larac=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/b2CLFjU3QhHf6w9ZtwnqKYIFkHiWDuVLau3jvIM65DoVwQAH
	46b8K1nqMTBAKPxf1bPZ6tqv0eeRLwVFTUwtFisyqampziFgm/tfeRN0
X-Gm-Gg: AZFdTZfQrGwqDhyWghlVhNysoz2LZ+cFPZtlB1g1FRoxi3eeWZ1imMUnHsMe1ORzRGi
	KHa8t+TEtCvWN3wwbJZ9ioLCjr202jg8tdbD+S2NUnmDLFX5PLhg8trFhKF1v880bkRcqB/Eau4
	gR6hFxhvrhGQG+dj2NA8khCInFBgsywRez+UKXAWkwVTXFkIbGVRdklm2E+zqHIqtxSzNol1LHK
	kWE1TUKkdlkmVECDKpvKtcl7V9/PLWmg1nQAuTKL9dgptzLsI25hAgz6V9isyLnRXT3ttw/vlBF
	KgBx+X78ffKVID/6LDLpFVcqS1NM2yy/FkVhv8CBCFcpcajbdQjF4Rt+7b99LdAT7FOlVGq4CK8
	PXgxdkvJiUZAiwqHh3QM6tEwg+ts+6CFm1FqHHne0MuO8d6JrTEQk5vL0Z8FMeX/Az9bzc6RZos
	8Um4tuF+sIVH9dnewCATgVFxBvPSOL5SptTbta6pgltGkTXTAJ7eYjCBKB4iH9hzqWiCyoZUkm4
	q9dQOXYu3jfq2IQnBGIgJwQDpURzxXxwWTjVG7JrkwpcO0Pe/1O6BaMHPRqT+757CvQXIqgn6EJ
	uEgIlQHxlolHe72IxAZjzT4qcp6hHbkQ1Cf60csOAEYZWNmpeIs5NAjCbsmvQgDPQLvCbNC7qx0
	wx8FzKYsXQoLS1wc8aNobGS+X43oesFI2JxvnlN2FX0Dc
X-Received: by 2002:a17:907:d40e:b0:c46:7645:861 with SMTP id a640c23a62f3a-c59ea5ff553mr360833266b.7.1798020734462;
        Wed, 23 Dec 2026 02:12:14 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm323394566b.45.2026.12.23.02.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:13 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Phillip Wood <phillip.wood123@gmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Matt Hunter <m@lfurio.us>,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Subject: Re: [PATCH v18 3/7] fetch: add remote.<name>.fetchRefmap
Date: Wed, 23 Dec 2026 11:12:11 +0100
Message-ID: <20261223101211.83656-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.13.g892ba88f26
In-Reply-To: <xmqqbj6ch3to.fsf@gitster.g>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com> <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com> <c712f718e70633c768af752b83e7ead0207ea0c1.1797980386.git.gitgitgadget@gmail.com> <xmqqbj6ch3to.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Junio C Hamano <gitster@pobox.com> writes:

> Unlike filter_prefetch_refspec(), filter_prefetch_refmap() leaves
> refs/tags/ entries in place, so if a refmap includes refs/tags/* it
> would map tags under refs/prefetch/.  At the same time, later in
> get_ref_map() ...
> [...]
> ... filter_prefetch_refspec() discards any item with !rs->items[i].dst,
> so for a remote using destinationless fetch entries (such as the "cabal"
> example with fetch = master and fetchRefmap) those entries are dropped
> from remote->fetch before get_ref_map() loops over them.  It is a minor
> limitation of --prefetch on such a config, and does not affect the
> fetchUpstreams path added later.

Yes to both. With the "cabal" example a plain fetch stores the
branches and "git fetch --prefetch" stores nothing.

> Note that if remote->fetch happens to contain a refspec with an explicit
> non-local destination while fetchRefmap maps the same branch to an
> existing remote-tracking ref, the earlier fetch_map loop puts the branch
> in states->new_refs and this loop also puts it in states->tracked.

Right. Such a branch is shown as "new", because that list is checked
first, but it should be in one list only.

> Style: if you need braces on one arm of if/else if/else cascade, use
> braces on all of them.
>
> The "else if" condition handles refspec items without destination
> cleanly.  When called for fetchRefmap, the message still says "fetch
> refspec", which may or may not annoy users, but we can address it in a
> separate follow-up topic after the dust settles.

Good point on the braces. I have them and the double listing fixed
locally, so both are ready if there is another round. Otherwise we can
fix them in the follow-up topic, together with the message and the two
--prefetch cases.
