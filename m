Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516195;
	b=QKgMNQtvTMsrGQm98isOOg6vYFSoUoWK9JY121tBfQHKTJzLf98uoz8YrkV94KgaOyQc
	 KDBAe6okgWz4Kd4/eAUGEWd+2c1YKeOCBYzd5ng3+AG8Qfq9AnFkWl6kGB9JVYi+sNlNq
	 B5q0P8QYvlna5dzXYd85rrR8PY5vqBxW3k1oignj84EEjWCPEMwHKGppniBo6w9zYuLFH
	 74qTCiLFC37Bj3nMkB6TGm3FuMeLsaxRo289VIu73oCNhvaqfIZZD0CwQvd/j06cpbxVc
	 AS8XCt7vnS0uL0WK4TXgxaVbHEaELmU1wzNoizzf6v6PVj1jAWy3XFlCd1Sdu4PfO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516195;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YVhN59szC0jzFzu2AJQiiNa+ad1f9SwogVs+mtlMe2o=;
	b=os2//kmdBBiRSnF8qy/BXr9i9wNmd6XwqyOSfm6qEG1i19cRAbOgIcVp26jCi/0X8Y8s
	 J+f2FjA2BmlT/01zOGw6Q5Mc/vhTQUNaJArCj8JAjIARvt37c9uPeagYkfjPtuTcmOQbZ
	 6QuM1C1a0NBbcdf7hajd4ZI+LRLpcYk3NElkoOJYWRGWaVmg2QTX+WVO7Mvl2kJLpBADK
	 ZAqHK1kHQD/UzwFPhOjaGL4/dh/3BQsmu+NTr/WoOdA7XndueGlREZFSs0ycmuuEYgk/J
	 mKMdruTfTim4pubSibzSviwrB5wCrnjs7EtNv5vqADTSyNbGxD0ONVIQvqMm1IN5Wyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="W/Bxolh4";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MEEokAOh;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D59606A32E
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 14:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D59606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=W/Bxolh4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MEEokAOh
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id CDCD61D0005E
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 09:03:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 09:03:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797516194; x=1797602594; bh=YVhN59szC0
	jzFzu2AJQiiNa+ad1f9SwogVs+mtlMe2o=; b=W/Bxolh42GKmMEQZ38YtQo4HKy
	YBKrXyWn1SqiiMlakOctMRQjsQRtnUXPcGvgewknHKbAV0OjS25Hbwh0QTylHJyP
	GLLX0YB1/FPsFylODHBdTgKQX5KcsALlq5QCFlcd706C2bLfmtPxO8EeSS8ZQbyQ
	SG3ZKAe6lDeqyXjoOeQ39Fv+34Ih7WkrqQNb+bj2j+CPQMCx5Zryw3sBIQOK8Oxa
	MkqNH4vJL5YBnHUBd2X4bvABpmsq97xtrEICuepTTSZCRgSgmEKzc4v+/cjv/oVV
	reRoFs6T1Rq6vVFfWd3hA7s5pAu4g1L6FhFFvH01f7Q9u5S1WRorVvXvslSw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797516194; x=1797602594; bh=YVhN59szC0jzFzu2AJQiiNa+ad1f9SwogVs
	+mtlMe2o=; b=MEEokAOhZiKdNsTpbxRbKMpOGNtKdDIM+ifqhUgBTmSGaNn2aQe
	GxpIrSPU/QbjZ4lDL29DdRxr6P1K4Y743h/Ti5neokzoMLlDQAEDE/pXA1wEXWoa
	TobXJmSkJFtdC7BfUnLXqw73ih/AHgSm2MKnJD0F8BNJLb27+qYB3wpT0U3udtVy
	HbYNFoKObPMka7sIoC7JIjOvub3bxjV3OXLAbat9DtaTU6Hyd22QDljcX8c7EGdv
	K1brqKyHWZM/q9LIQn7y9ChCLR603rQwg8ATy+osVGKTZEIBwdBhDrLcNWOsx+Gj
	s0tU5UuDVuzQOTJDfT9eoqoP/IG/iPN8EQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797516194; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jz9CFzJlb+Un4olT4eTQBIsYHTFOZCZwj/bxFWgnTx2Vuo9
	DHBEGT8q0S6LoyHyCmDmnRLi7d3WOXJ33o4nad4ZKaawKZCqcARIBCQfJRE/lfbp
	bwyJ1gZfg1IrJrzEa1Em6SGKlAF1rECAIJg+fOW3DpV5pWbiPYfAchhVsfHBhj2S
	yBQ9xJrBmm0DUbAaLU7AqN2Bg8dKZxST16frTNdS8u9UxlOga1xZwkn7XmH230ct
	TfPrnM8nQ9pB7rEnfAYPyfAtOS1kmsBKFq48/IeIEnvRfD+ogu7jVdIMzWtvrBXS
	DIn10+vwoOoFxZFN8yODek5gjW1jLtGnPKc+WzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:R9jxBlpiMgb4bB8NuGSwWggKkZsQc0YuFZNrrC4ia7U=:RiQ1pcVUlkoj67VmPEJc38hpBLID6Yttd7HggVFEsrs=;
X-ME-Sender: <xms:ousjaydVkTLOVeGE6kLE54wb48CE19bHNUJiIRHNTk4X2kE1ex4-9A>
    <xme:ousjazEyg4c2DGFIz_o97SVf4LCMzzodxIXk14qLP3hriy0XJ6s-A_GqlvJnDJvjV
    otVdhvqqoPgdD3WOlEaRPeoxzVj356rsm7AGivGuOPJv2_qZVNhQhQ>
X-ME-Received: <xmr:ousja733MvhlwSguk-Yy4rBz26t4mHGHRujU-0nRM4S8j8eUCA5GqIJdPJIWCHBrO-wb_QQ>
X-ME-Proxy-Cause: dmFkZTFWCKxrsORIW7j6Olgo77TwwfcJEyPwn4XF2LVqlWECppUDpvjnIh6jr9C0FlejBz
    U1HwogGzwGjCKtGQvUBoMlF1GEEfoFvHdfA9gf2Y+fre0BqlkQXF0IcOTdXXK6iFeZh9be
    c4RF4tLmVtj4plDinkLaSxT72FfIjSQ1Kola57mbt/2SCayndK0WDFnyW56qMiTQElOZjR
    pVJLytB3li2wNXO5Vnh2bzWbFnOis1M4wHRl9PqDHpAWhInh1vknxkUWOTWHEznGELbTmq
    gjzL+d4erByE327AFZc/UG6fVUcWPJb68soenDlxTHXBsn7PLMjzNVPEu0E1zVdLrsVDQ+
    zssKEml8fTY9QaVIAOY4bBqal6pMdk7X8zi59gDGqHHIqDNOAZj0yE7j3HuQlJIdDvk/cy
    6Xo49wjS+JKfMakRbDRhOVo3DlCIplXlvtoq/XJuR3xyZ2MKWBt6O5EAI0CFdFGG/baLNZ
    xLISrXWl6b4pptJe1Y0mwyjlY1LgRs63Q1IcsAOlt6G829sjSTgZ/4xzQJGlWoRsTb4X0R
    +j0ktB1hqFeGmauSl6umAkdJBKGCkzm7gyB3hRIsks7AHiplM1AkRza+sbvADiolorqKx+
    GZI/kyZQyk9ONOL0d3Nk28QJeM/WkJQgV063Km0acHW/7f2Epkef+6E7JzqA
X-ME-Proxy: <xmx:ousja7lzJEZ_WgolgNxB6y3LnYSAL5VSuBq7P6CHpvaUNlyVLb6YsA>
    <xmx:ousja784H-_S0DIq7QqIZswtBJPqBLhC6VMqmv9Wtpb6raJGGXIN3A>
    <xmx:ousjawodV9NiEiC9ZMDXBym6_6bWBmIJZ0qgB2G8g6N687ciXnzUNQ>
    <xmx:ousja0mhnweWozSwaS19gwwBSuG392UrI2zzTTNuWQCWJW6Lu2wq3Q>
    <xmx:ousjay1XmtYjbABhFf7cnWMw_vY-U8_385z8e2U71xDCHcNeP88PrMuJ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 09:03:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 06fb0055 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 14:03:12 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:03:07 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PATCH v3 3/3] xdiff: drop LONG_MAX check on merge result size
Message-ID: <ayPrmzhNAvTZNOOC@pks.im>
References: <20261214165047.2377520-4-christian.couder@gmail.com>
 <20261215130518.2584405-5-christian.couder@gmail.com>
 <20261215130518.2584405-8-christian.couder@gmail.com>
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
In-Reply-To: <20261215130518.2584405-8-christian.couder@gmail.com>

On Tue, Dec 15, 2026 at 02:05:22PM +0100, Christian Couder wrote:
> Since 288266c11d (xdiff: use size_t for merge buffer size computations,
> 2026-10-16), a `size > LONG_MAX` check in xdl_do_merge() makes sure the
> size isn't truncated on LLP64 platforms like 64-bit Windows.
> 
> This check was useful because that `size` was assigned to mmbuffer_t's
> size which was a `long`. Since 81db32ddce (Merge branch
> 'jk/xdiff-size_t', 2026-10-15) though, `mmbuffer_t` has been replaced
> with `mmfile_t`, which uses `size_t` for its `size` member.
> 
> That size was still passed to odb_write_object(), to
> write_buf_to_worktree() and to create_file() in "apply.c", which used
> `unsigned long` for it, but the 'ep/size_t-object-and-buffer-sizes'
> topic and the previous two commits have changed these to `size_t`.

It's a bit curious to refer to this topic by name, as I don't think
there's an easy way to retrieve that topic in the future. I'd have
rather referred to the tip of that commit.

Patrick
