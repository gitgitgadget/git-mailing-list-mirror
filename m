Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625262;
	b=Oo+ju4fgL3Zik9rxlm7TAjtojLOJ8LWpg00VcdDRxZxOo3y8oUC0x4+C/WqG00SPG5mb
	 +3FkbPl5WX2/XpGbcAoLB83sq33NlRBykKmqw7tJJm3mPblhjGUHCqozplZbnd1mxCZ2h
	 wzQs01FY1j22a7vZT967mm3RbVNrmM5Yw9U+enZrhOQgS27+zNhh7DptzfUe+Wzb00VsY
	 dZGk6K1uEHKdJVe3aPbdl4K3sdAdstzSkDCQQplmqNaTE5KWfXVIGsLmJrPM+l+ph8p3k
	 hcpJHvlyuWtnKRmu5DVFc5/AOdnPs+4+GkYsnBGugEv8/anKckHwI+DT0P8mZRFn6lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625262;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IavjLqDfYwXehKE6QZlNAgSW9lxUwqMKpHXbJnBevAM=;
	b=l2fK9Bqgtk3a1Cejhx/PwALZM9zRL1XOSGTsc6WkDtyvABj4Lv7VdeM4vJFxUQeKpV3I
	 Ns8jF/7GnfXsxdAVdoxQ4gkbasnUBO/77HQIj1gcNGXIlA6kgWKfwTb1FnDu1LgVKFwd1
	 w8sDJNPEvREcHsiSiujStHtKCrhkeZdImnfNYUhVU85dqP4Fpt2NIOMy6ZVMNzk5iH+7h
	 4h830xwhknd6ojH/9DgcfSZ4oDe462JA4LN2qgLzScF2nnTtMroKAdIW+2IWbTBcyYa/q
	 sJQ7g6c0sR2pP6vrU/3QVdZTtvT6ASxGWmJpGg4X85OKxue/geKTf6NuKa2gNTwOeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=gFCeeLK7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mENgOQ3G;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2109606A32F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2109606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=gFCeeLK7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mENgOQ3G
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CCB987A00DA
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:34:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 01:34:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796625260; x=1796711660; bh=IavjLqDfYw
	XehKE6QZlNAgSW9lxUwqMKpHXbJnBevAM=; b=gFCeeLK7VjWtOf7MICEH76gO7C
	EJhSVqAk67sIKOMPw05vIg9rDcCvRMVzCQVV3hF+KDsAlKPh7WnJLKUXLr4XRio0
	H9PMtGSBPfu+4Z0aWbmSW2kqMrHm26Iwrv07mBy4T9XJ9eEFKQL12hLTnQWmVj6m
	8qWBLR4RMbEE/2mqQleq/ylSYTeBEo5cyj/OmtM6nW6yeQrKfqxj3MYApiobdq0L
	FgcuQCNWPKTTsveMJrD4UNxsr3sBkj/NAFsBej77CSWldiuUuNSoraOkqPKSBBct
	Od+XgYD+OSsFjGYc5DF9mUX1W89HoPV6tPWt0ySMAKNhH9ue+F5rEqiDYQbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796625260; x=1796711660; bh=IavjLqDfYwXehKE6QZlNAgSW9lxUwqMKpHX
	bJnBevAM=; b=mENgOQ3Go87GnHEugzh/t2m7mTKLsKxYIRPTan0r/cR7BDYmFD/
	PS0cJ+yVFs66Lg0UXC6W50n5tjuIRGJ5z8OSOEI3a3Kon4uXw4fPEMGYt5UV6wll
	HReZbO7PbYOPv14sFiSfuO3vhCTE7Fzb4nN+wu+lk0VwWxa736D5dTANHhf/nN9r
	FrvqD7YLnUJ88UDDfsodTog9im82W0ryfBmXZGKsNvKHx7MJO1layP28HvmlRi7S
	A2tYJeF8fhLrUzoTt9v8feKXs+yGwgHJEefvJwwBCbbyjcUuAkTlYvELeCEnzxAU
	Rp3t4IfyAZuh2feCHegH1A1cAEk+R/kk5nw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796625260; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LWn/IzvcA80a/B9ss4ogZzLHEcnoZ+8G7nJCOggByI+w/RX
	rtVYqat2lvlVVCwyBgheH4uRb0Lp+UQWUalJcu/euYXHzQyDg2xp941Xq86GtU2L
	dn9/uWgYczL6HTM63X6x5BglHS4RsDm3i+DlY3z58KrVLGRXFR4QGn/b88p2aINT
	8knRLT3gXzs16dWQU0x53iUjqQ5gXi861KhMB0SXaX5VxclYwmIo0GW4ghumM31y
	0++OnIR5kUMUgpqZaewsbXeadNFHT8sTaZ0wK07wVRNqh4FtjUCsXPFXaJi0OBPB
	S1r/bwlCknO4Hdfn8/9qYAa1d2r37/3Y/RA+mxg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5OsJ8uxM1ySz/c1N+pPMOUIwohdBHAdv+sIRVMJPp70=:IdlRax9DgOc49xaIcwQPJdVdKc5W57z79cuQgRFB8zk=;
X-ME-Sender: <xms:a1MWa9xjByFLWu51FolyWzdkkh2riyaqHYBuj78dUOp72An57pg5Bw>
    <xme:a1MWa0Tt2-3VFKrwC9bR5TLjpHo395-NZmV_QSbksqaiwRxAGDF9xhcxRoPDsOdzW
    uZR0-tVrDj4TuF4jJBynGuG3nZRU--tkl_F5ZeSTsL63Tp4vpMsyq2z>
X-ME-Received: <xmr:a1MWa8Uraf60Mu-jIs84TlNExKMKHC-7iVGaPL_COp-1xgV1vCZjjXWXek69SABIhJM1yjA>
X-ME-Proxy-Cause: dmFkZTFy6l03Y20xLxmppbf0R+/EjXmsvF7h+aKv8w05BnbOSbq6JvJc/RQVX5pTf/zqxb
    CzJkR/emUhX8qvgMQ2OIDbymR1v+eoVoCq0N5a0WGBuOKlHP4FVj37BT/YymQDR84qpXqK
    S51GrgPal4w5XSQMC1HIezxgammtAbnzl/pv9LxhjjObM4rrfxB6zOk6ce0DX53ASweso/
    rVyvB3aV3yvcJcHkuXcTsZnuA6eJBc2Hf5DQ754cQcAcSj00xzUg79/d7bKhd3QOGZeb+O
    t2ACpLhDKzy9ruzwsQhXPDaVZZNiy2z5RI1+Xp3O0nlnDh+FuD0hRoTZnB3A70QiQT1Ues
    cfiS4MXEXvS4Q5+5x+Vh0GVQsNwrYUL/f4W9UEE+hegMSzgsiaeyIwaMnIUJi2N5SJNTZH
    9ZJ9v1wtDBirTj2h3Yth6gwLUPFc1no9qlKmq55gKBm0I2mQTMQln3lGdxw1t6vEJvoy0w
    N1vmbxMEBXQpYZYl4xF/8cDizAmoSKcrOWwCW3Hdf6slQgkFNIj3usQvdRa3PMlj2Vlb5Z
    6+niZNz/o8Z10gZHyhBsNzoMYBjuTX3lAXKwl+CYBeeqvwo8dUOM17TgCSlS7upNy9IXlj
    bAIu1eKEgElNzm9lP8ZTWXoc4kDoDgsfUGt+oFZ/fFo5yeARjhqXlancKdig
X-ME-Proxy: <xmx:bFMWa-au1tixyanwTK5H0nW1UnhasEdhax2z9pmefS5rPcAlatUIdA>
    <xmx:bFMWa61R1JGEBX2k1xBSZfRKyrpTz6B3LaDPyiLoNPV3tgsLDtlV-Q>
    <xmx:bFMWa4iC2nioZT8yMYoscn5y4_0_XKoSYYLQZQu4UVeh8_3F5vGqbA>
    <xmx:bFMWa2bXmpMfMWMXUFA2k2KK1gWfhQQk8gqYWl7kLJPJI1F0agfDog>
    <xmx:bFMWa7UrvMEr-jd3HbmY9ZGM2n_bepSuXsJnbgLtnXdUq96qxEg98_5N>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:34:19 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 5a0ea5cd (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 06:34:16 +0000 (UTC)
Date: Mon, 7 Dec 2026 07:34:12 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v5] pack-objects: handle missing promisor objects
Message-ID: <axZTZB1h8V64Z7YE@pks.im>
References: <pull.2333.git.1795635624820.gitgitgadget@gmail.com>
 <pull.2333.v5.git.1795650160536.gitgitgadget@gmail.com>
 <xmqqse09ajog.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <xmqqse09ajog.fsf@gitster.g>

On Mon, Dec 07, 2026 at 11:50:07AM +0900, Junio C Hamano wrote:
> "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:
> 
> > Range-diff vs v4:
> >
> >  1:  b2112b07dd ! 1:  1129e6a3a6 pack-objects: handle missing promisor objects
> >      @@ Commit message
> >           pack-objects: handle missing promisor objects
> >       
> >           During a filtered fetch in a partial clone, index-pack --promisor
> >      -    re-packs local links from the incoming pack into promisor packs. It
> >      +    repacks local links from the incoming pack into promisor packs. It
> >           invokes pack-objects with --exclude-promisor-objects-best-effort to
> >           skip links already stored in promisor packs. After a filtered
> >           --unshallow or --deepen, this walk can encounter a promisor commit
> >      @@ builtin/pack-objects.c: static int is_not_in_promisor_pack_obj(struct object *ob
> >       -		BUG("should_include_obj should only be called on existing objects");
> >       +	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
> >       +					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {
> >      -+		/* Missing; assume it is a promisor object. */
> >      ++		/*
> >      ++		 * This is the best-effort pass that repacks local links from an
> >      ++		 * incoming promisor pack. A missing object cannot be packed, so
> >      ++		 * skip it. If it was not promised, its data was already absent;
> >      ++		 * later access still needs a remote to provide it.
> >      ++		 */
> >       +		return 0;
> >       +	}
> >        	return source_info.source->type != ODB_SOURCE_PACKED || !source_info.u.packed.pack->pack_promisor;
> >
> >
> >  builtin/pack-objects.c   | 12 +++++++--
> >  t/t5616-partial-clone.sh | 55 ++++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 65 insertions(+), 2 deletions(-)
> 
> So, according to
> 
>   https://lore.kernel.org/git/gxUKqIWRaKjakrzUnYi4xxRIVfU0BtL48tBKT0Yv0Gbs1SZ-AVlZvFvnb2RMx23lAJDL2DlYd0RFvJWV9rgB5BydfiSu333gz-3kYMOO76s=@protonmail.com/
> 
> should we consider this series retracted?
> 
> Patrick, I think I raised an issue on the "Missing; assume" on the other
> thread, and this iteration tries to address it, which you may want to
> take a look.  Or perhaps not, to avoid contaminating your eyes with LLM
> output and whatnot.

Yeah, I can adapt that part. I'll use my own wording though :) Will send
a v3 in a bit, thanks!

Patrick
