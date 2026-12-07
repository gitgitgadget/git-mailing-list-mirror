Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611811;
	b=VLM2Zk/UTClF5InrMwE7wY4d2UHqJwuIg9a5+4TbllUI2FN/xVwCBSg2WDSvoiep+lUB
	 ZOrZ/8pAwt1OBQUxGpuMUMrfvNIKlDlr6jPhC3BXQPVejYLFCEkmSoJNtcp2xMEerpPRB
	 AJOxGSmsMxiAVhBhPROVd82nM0V9LfIMQ1DXdv5j8d/b2ts4TsPVtENpcjDz6p7y4sQQe
	 J7OpvPcW29plg47Bns43i2op4PyOepQp/KrZjRm1A7mfsGhB8P+iUW4GJwL1V+5v9n428
	 By9MnnISgSnQlq6NhrOfBMEPkXCq2Ia432NRYtdAZ+/0Yl0XsFpXvPN4C0HsrPK0GOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=TnoK+ihdd0tX83fvw3nUtra5+s9+HEXkHtpRCOcf448=;
	b=Pfc+0wWnwlBh3i50n9c84xfyPfyLwVNU7Md6UiOSEI4Rg53rfL9i5OigrLC/H4zy660B
	 +cdsAPZWt7ydzBhKAHdBi9gNN7pKMY7kcCwixAdRu0kERPKqxePzgt0TJd3du6EwpTi27
	 9fGqqNBTtYYDSHvjkqcs8+6Yh9FYyclU/w34zdrlMuMDkF7AK/AtzwLcZlsibUusQOLB4
	 06nlDnZOViAkFDCJJMEcr8jKfanS2ticJ6DN1SfoHGP6HABZJBZ29bvHvWg8vvtKV+O8R
	 siPyvSTt3LSGzcPOgzzH7py5qSUil0Ae9yLSKepHiiL07+TDyUW64pw3yI2jK1MIMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qh2KAGYw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="rqBc/71O";
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C86A606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C86A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qh2KAGYw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rqBc/71O
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id C4E721D00246
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 21:50:09 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Sun, 06 Dec 2026 21:50:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796611809; x=1796698209; bh=TnoK+ihdd0
	tX83fvw3nUtra5+s9+HEXkHtpRCOcf448=; b=qh2KAGYwY8UMd8xs81+5RtDNBE
	y7pgBMtayfmCodQWBIxkW6TFvEruuK5IRiHmJYDjPSschIfgVEgQf76gfy1dMxGe
	TVx/lPLhCtOcpLgzdJYvuYbXgDqqeYZjrfYl808m9SCvPcaQf30sYKZDBAyiwz7A
	N3cdr2zy/QvKUXcKzcRnfEOwxdJrfQhB8xuwsYw/ySa5D3b2jIqkGwneimQvfYn7
	zwO+MN74EGElDr7FJDlHWW2IM6sVH/BMIw0U5LFYBqUNF02u3xn0bivAROC9U3RN
	uKRToO9GGUjQxNRpu0tiak+9QhNAZtkjpL0LkYvBm03vwDbSb6EVoSiF/dRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796611809; x=1796698209; bh=TnoK+ihdd0tX83fvw3nUtra5+s9+HEXkHtp
	RCOcf448=; b=rqBc/71Om7FwayJBpHhcpRzUAT+oO5BCkzwa3qq6ufq7rxizNdd
	HsDdpODB9I6GqqZrDIBq1xjbQrbnZc4O00NmAt86DPC6rcMhCcVmASyJrFB0Q9OW
	hhwyS+Hi+HSQ1r+4G9htoDn1U3jEjD4R3dICF/HIOLxaud/0UniFUry4JSu2mBy4
	oLdsHqrHK2mVW5z7jiZF28XP77Ttg+rZfXMiDJkQZdlBd99KBqrqjt9dtg3cIjUA
	L1L9QCoplv1gqVS354UcpZBfQ8c8lkGgGrQByNA2+pd5vY1rfO5jV4TO8jV5zchN
	i308+i/MEYUklFHJz63KuJXwwMCHYnYL1mw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796611809; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:h5A00ORMFpxj0EIRSCaHiUCNzsAo3FaNakmPwtcEUl6kRH4
	VkTaNTBwHrzFW5/KvQVbNPti93VqzUBEvhK1wgaBLcWZ316twcI/zM9HzeS5CTk9
	TmVxIWHRRYMvr6r8A2t2xwKYwAfaK3MpWX/9XK5iUS1mFZmumrUWO80pOD99bEku
	2m9KBKkIT6Neycqvri3b5TszRHGJiHq/J8E08OSpbY3ksCyBzgu/WIEepMBR6Q/Z
	Pb/0fUqCYMq4ouX4pjz9uFffcDdEF3r1xzbUf4RmA8bPhhBvggN1Gh8Wd7+Rxxk5
	jQjWv+8A5O+hKsZeupGvgO1Qpb1iRTY2o6fg9uw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/cDXhOxm+O0lC2tLUMx/XuIyLxncAb1Hipp128OPMQA=:kJ/gAq3Pzx+kU6mfBd44+IzQo4cn9aSUw0lwlQoFWyk=;
X-ME-Sender: <xms:4R4Wa-myY96Tti06q57sspV2lEbo3bPbgqu4xV2GJwnZ7AW22cbmWQ>
    <xme:4R4Wa8tpKVseNwwOYjpU87JKb98veX_jQqmtVwCurCuPE1GzK0kkzLEhdymwyKh8C
    WFhrhlNlYiRqtlCeXSSMy9OXkUwMrcP_K3czaZHU3dgX9o3xZgHY6s>
X-ME-Received: <xmr:4R4Wa08A5Tndi3S5oCTttrv4OmmmpsahPRKuRWZ6PA5tcRNHsiNaPkPKUlpy3kk2xGFbefyOOnET8LldOr70MKpposdMUvYRkxPA>
X-ME-Proxy-Cause: dmFkZTEEfHjhR53tiwzO3OLPARVSUoB5KWfuyR15AEtToP+UQzqwS++agjAoyr7/tdURgb
    JQWlsZi88K3YfXyzESMZ1vmSa9rvFb6uVuQCEV8zVyzPfhBeunp0EyxX+Syqih53A7PsJC
    BO820AS2NMf8Hqd/pQAjlGzJBKczOVv5pJIisu+3ObzTJoy2Flv86oV/KsZCzTMde18ylc
    RdqD/lTE+TW6A+VOfpRt0ufLDFA+3gcY3drQ5GWO+CvXGmEhtG4kiO5UFk0FK1B4u3mYrr
    wEx5FkYpmD95NcDo68+aJyEcBUgLVpqZhZWP7D9AAieJhnHWlQqNSm5ZzhU3q5+7CT4cNf
    BvhPJA/S1RuBcVmpABrc8uLesH/M3IDeQIstVgtMH2hIpaxemq/rI8H33w2Pe6wBu86knT
    GV/uDUufndW4W5f9hoOPxRYn7FTSc3KTa1893rl3/tYIHay8jTACfomJYKRzLojqObr/MH
    PcVHhe4Qv94cZXPcfd8sHv9uMTJ/HI/f5FXZ3/mbf1vQyBym+v3eY/+D8Longl6py6Ldgj
    95aG+mHvMhyZx/gw4cSQcwJZGLaHvpOdkj2LC8Fm3GrHSE5SuF4UNr1xjItGSnYtj/ftlw
    t4L3c3lCTRtqIy0fcBTZLV3458Hz48sLboxjGrKW/ibHPYpWooOlZiaiYASA
X-ME-Proxy: <xmx:4R4Wa-NFPbXg9J3NqvziBJx4ERIBbq0IjLqZqq0DDHalB-s3Ws9nwA>
    <xmx:4R4Wa6FwOrQ1dAFXhb2jHd4OrpeMy_Q0y7vM_MtMfzKmfkjBYvZAgg>
    <xmx:4R4Wa0T0erRI2xiaG2B-JTF50ZD6xp_Mr-Ybr1YHg7u7lDoD3TCG5Q>
    <xmx:4R4Wa_tguMzMvIFHX4wheudP1p-G2NuUu96c80HiSGV9rNYpeCCeBQ>
    <xmx:4R4WayqaeS4ILcTQfUglcPIZO6nr2miwlWHdoLRi9tUZzyR1CGUxE-ot>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 21:50:08 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Alessio Attilio <attilio.alessio@protonmail.com>,
    Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v5] pack-objects: handle missing promisor objects
In-Reply-To: <pull.2333.v5.git.1795650160536.gitgitgadget@gmail.com> (Alessio
	Attilio via GitGitGadget's message of "Wed, 25 Nov 2026 23:42:40
	+0000")
References: <pull.2333.git.1795635624820.gitgitgadget@gmail.com>
	<pull.2333.v5.git.1795650160536.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 11:50:07 +0900
Message-ID: <xmqqse09ajog.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Range-diff vs v4:
>
>  1:  b2112b07dd ! 1:  1129e6a3a6 pack-objects: handle missing promisor objects
>      @@ Commit message
>           pack-objects: handle missing promisor objects
>       
>           During a filtered fetch in a partial clone, index-pack --promisor
>      -    re-packs local links from the incoming pack into promisor packs. It
>      +    repacks local links from the incoming pack into promisor packs. It
>           invokes pack-objects with --exclude-promisor-objects-best-effort to
>           skip links already stored in promisor packs. After a filtered
>           --unshallow or --deepen, this walk can encounter a promisor commit
>      @@ builtin/pack-objects.c: static int is_not_in_promisor_pack_obj(struct object *ob
>       -		BUG("should_include_obj should only be called on existing objects");
>       +	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
>       +					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {
>      -+		/* Missing; assume it is a promisor object. */
>      ++		/*
>      ++		 * This is the best-effort pass that repacks local links from an
>      ++		 * incoming promisor pack. A missing object cannot be packed, so
>      ++		 * skip it. If it was not promised, its data was already absent;
>      ++		 * later access still needs a remote to provide it.
>      ++		 */
>       +		return 0;
>       +	}
>        	return source_info.source->type != ODB_SOURCE_PACKED || !source_info.u.packed.pack->pack_promisor;
>
>
>  builtin/pack-objects.c   | 12 +++++++--
>  t/t5616-partial-clone.sh | 55 ++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 65 insertions(+), 2 deletions(-)

So, according to

  https://lore.kernel.org/git/gxUKqIWRaKjakrzUnYi4xxRIVfU0BtL48tBKT0Yv0Gbs1SZ-AVlZvFvnb2RMx23lAJDL2DlYd0RFvJWV9rgB5BydfiSu333gz-3kYMOO76s=@protonmail.com/

should we consider this series retracted?

Patrick, I think I raised an issue on the "Missing; assume" on the other
thread, and this iteration tries to address it, which you may want to
take a look.  Or perhaps not, to avoid contaminating your eyes with LLM
output and whatnot.

Thanks.
