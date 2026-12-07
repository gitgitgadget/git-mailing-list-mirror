Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626759;
	b=IuQThZaZWBY0ltg3/uWNwTf4exjBhowSDDi0q1yen7HQjpfLp9kihkYqFb72oX3OHFhf
	 Q27HXPDB4HaXJ7QsY4adnz/o5V4/9kCtoiOLEUTPzVhyFGlfXoN2oVtB/TUOe2pNi0e8m
	 bgsaIL/IQsfu1knwXY9NaHqtvZYrGafhkizJ4xHWnQwdDVfZBjaoC5BUnzUydXRWEhN+P
	 gif0v2BIi5HOw3jMlIn+hxtet5/VIvjmMbMtptS9rFVqhCV3Ni0mA0jc9kyeGvOzwl2SW
	 toxCLDoXk/AzYRZBAf42LkSdqBQrEBVWlaKqMfc1HRQYmDYjGWsOcDTNULilBx+P19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626759;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dkGL8hjhgN4y4vkmRcvQJsxnvdLgXSVRJ9sxc24Izu0=;
	b=tHztWlf90CpTAt5Wz5zQH7dpoNi7BrEfTqu014KeCEnQy/S52XtAWgj+CFvl0Gk9nJQG
	 0SKylKFHmSTWHHo6wsohhAHsqJHw6ccWswODKdXrwZFh8ZDsKPGDTaTOqHWpG7flSUFmY
	 9qTdHvmxcskc4TMPvART5IuHjgDPDn2vGgO5qHxgnHwLqRN7kTPx/CW1Z1v4nS1f0cXAS
	 UdOYkwpLK1oRoUfy64SgbQyia5jO9ewn+Qawj/XXEqBttwTYCtd2FGxlmCIfw4NQmmwDZ
	 59ZSvtxSAVgAwGSY4nM9pInExitkjvKXYKoNP1d0xeQC5zZ6u2CJCFHsWcbHEoGH5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jQnYQIGK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=db5zbLm2;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225CD606A321
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 225CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jQnYQIGK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=db5zbLm2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 35BF11D000DC
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:59:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 01:59:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796626758; x=1796713158; bh=dkGL8hjhgN
	4y4vkmRcvQJsxnvdLgXSVRJ9sxc24Izu0=; b=jQnYQIGK/46leYjQ4dQKNS/cTH
	yRDjfC234cJA83WPMhTfMHxFT7VcWikEDEONo1cKliCBSKewuwupR2RfvGomC7DZ
	/fHRKBo+e2lfuAhz08b5ll8d3vPId0ORiv24YOJ1X19zBuksNsGIJp4bCEAnLdOE
	ron+7CtGbD8szQMZqE726xa67oA9bIbUQCO2k83M1AUrpMVUnbAB4vlyr3QvKYB9
	PJp8+Z6lnT6YPXR12Umeq594qPQl++mbXVvLVL7AI7A+e8L73gvtyTt/YI6GeHmt
	r1SFyjsbkW2mI8XIYHmyRLDaG7lrkA2La+xcBy26TGts7IZ3zRXqBOZh7PkQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796626758; x=1796713158; bh=dkGL8hjhgN4y4vkmRcvQJsxnvdLgXSVRJ9s
	xc24Izu0=; b=db5zbLm2DA5dLu3aIL/QvrdiB15gYzsvzTOJIwAF0m1HCY54oan
	RQHXKt+THtz4c+jA8Wg20XU6HCTjxX7/DP3wTBvMoPR5YqNX58YVhZcMNOPvbt1M
	Zk30fE7Xl1w3Ch9ZvUst/1OqltV93jHQR5/ubvX5dGzywEWO6UgjfCsuO1pUH8qa
	lvsV+K2HYPK48jYwbdFtPuSkXF60JKB/C7OYYskQTDFdX/7rl+pwXNHyEYRTx821
	0nb8Roz/IAl7wNqdCxqxMG/y5798C/aXXFE4yqy7uO2m5/RbkbEQpHUM8GD+/58t
	h/v2RAmzilI3aSGomSkGigPTRMpMSl2ZZmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796626758; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:C+wFbXpeox/9GtguVdW2kGJ8O6H3sH5PqJO7Cok8/Ud1y7L
	43U9be2OUQqq+dZG74Uky+xx3JNovESaVvGYdYUesiBN3sb836Se776HgK8rePb/
	ChkQoLMo4/p6V7QALFLZuwRU85g1FMiP2vLaiB5vZSRECf7RZN8+GjNdrppXAijv
	Qggqh8mB1xlGH6xENWDmjcFNgtdTEdqQxJ7yyKZ0S9uzfQrhlG4UmWTiAQQLww9/
	HfSAMEXJK+q8X3cR0jEg+JZdQhF+ZJwlP2MGDbsTMl5MvFWJCacn/kGn07xC8bbz
	3Rx2kx2fxk9zNh6fyJKY3JtZJIiq0iTS9q+3s9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:s2nnswc7cStCoT6vTOwUWbmGOZSomM7D/rp3iBmoPgY=:QDTLw+3XolQHZaVFC4FQEnMg6PjwkXjSH5Ad8rW3Tos=;
X-ME-Sender: <xms:RVkWa7DXHgIyiFae4VuUC94BanZOmTXlEUzgIg5pMuphaotsObUarg>
    <xme:RVkWa4_t-8RCH6yZcsT_dAEX5-PJK9BYOyubKn3wFSKCmxR9o9HErf4-FLiMnC3Fm
    K12Fq5AzYZdhokFRwtrnwm-lJOVKAAXP_cllOBFSXCmiZNXLvK0t9U>
X-ME-Received: <xmr:RVkWaz-oBG38RlPX5rfgKg0-7drN5yPSAGBmHp9xXV7up-TqRq1tFnJ1VcW1osOmXIE_iSA>
X-ME-Proxy-Cause: dmFkZTEuG4YFWk+y2PKpfBMOhMWR1ftgW57Pzj3KSERuVwGx2JPnlsLOd9wVmrojDgljBY
    baC4KAjdhKjb30Q4EjAjwq/Kd7wmtHvhJhe/1fkgT5yeA3NpwSdfON8pmdK0Fw0WOvBFot
    4qEOU6zcGgLqayNNQBM/fZDGvsdqfgYhbB8a4u8gPZtyHGSEkVQ8Z/4FnfMkkYUkJ3bjE0
    L8d9+8S7PS4/LJ6y+wJW324JfxWiHxVfVZW5JDXhWheSU2fgCuZCIz0v7SA3aYxrTgsrws
    mBlTabWZ753quRfcoTehKpuzwQFbeJhM2JCD1tZFm0ppXGJkj8/vp42AO4vSZAxbc+V2KD
    6PKOFM3pxoENivJBm9WfHRBt/JBGyZVDfptfEcp+Nba8BHpbdYMOAHSenKCUpMq8sQG3ZQ
    SLPqWW4N9uKuWeRmNwNIcOYkRkVhz7GCE0v5dFFBfHgRtfiJ1qHfRaPHPC+mi0LMfMcK08
    25E1e8nPh/FRCM4dMVVkTxE3YY8Yh5qUCM1gbrpCk6EGx+lTrvmjqsf8kulrEwWwIa6IKU
    DZKYd+7HQolfWQlRcIBt42+rSvrXUF/fNk8jQmsGQcxaOtoL/V+WR3caBsi4Uy52OKKghr
    gpC6aBf05ezVbAuF3KYlCqf7FHpvNBgrV4lJ/tll/5njALL5IjudhmlH3hcw
X-ME-Proxy: <xmx:RlkWa3fAAj9QjiwzOB27URn91kM9eb8JIGNe13YLXsDm4EkS1uH18A>
    <xmx:RlkWa0FYLFeLqFMmNxwLPyux7WPiiqn1uroWEtIXcla4i_iXV69Rug>
    <xmx:RlkWa9d6qbnABGpApfOEgmFQE-jorffMMoKHB4w00sBZAeqjrtTbWw>
    <xmx:RlkWa2GBjW9wzkUrF1QzU3JMhmXyE0xsh764_oqFJWKW_igv9UxCWg>
    <xmx:RlkWa8bGa4ld7Jtos692NQ_K-RP0E-a-n-mGzktSrnqf89h2-acpb-G_>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:59:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 018f5a48 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 06:59:15 +0000 (UTC)
Date: Mon, 7 Dec 2026 07:59:11 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, John Cai <johncai86@gmail.com>
Subject: Re: [PATCH] reftable/writer: fsync table after writing its footer
Message-ID: <axZZP8SYw2bzX0tw@pks.im>
References: <axJjW4vzZnafA_z-@pks.im>
 <20261204182535.76118-1-amanganapathy@gmail.com>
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
In-Reply-To: <20261204182535.76118-1-amanganapathy@gmail.com>

On Fri, Dec 04, 2026 at 10:25:35AM -0800, Aman Ganapathy wrote:
> On Fri, Dec 04, 2026 at 07:53:15AM +0100, Patrick Steinhardt wrote:
> > This failure mode is quite surprising. I would have expected that we die
> > with a lot of noise and refuse to do anything in case the reftable stack
> > is corrupt. Did you by any chance also investigate why that's the case?
> 
> I hadn't yet, so I traced a path through the code now. As I see it, the
> stack fails to load in reftable_be_init(), which saves the error in
> refs->err and doesn't print anything. Every ref read after that fails,
> but the error gets lost on the way up.

Okay. I was afraid that we lost the error altogether in the reftable
backend, which would have been bad.

> If you look up a single ref, refs_resolve_ref_unsafe() just returns NULL,
> which is the same as when the ref doesn't exist. So "git rev-parse HEAD"
> says "unknown revision", like in an empty repo.
> 
> If you list refs, the error does come back, but for-each-ref and gc don't
> check it. So for-each-ref prints nothing, and gc thinks nothing is
> reachable and prunes everything.

Yeah, I noticed that pattern several times in the past already. It's
bad, but especially in git-gc(1) this has a potentially disastrous
outcome -- it's completely unacceptable that we ignore errors like this
in operations that potentially destroy our user's data.

> You can see it by cutting the footer off the newest table:
> 
>     git init -q --ref-format=reftable repo && cd repo
>     git commit -q --allow-empty -m one
>     t=.git/reftable/$(tail -1 .git/reftable/tables.list)
>     truncate -s -68 "$t"
>     git rev-parse HEAD     # "unknown revision"
>     git for-each-ref       # prints nothing, exits 0
> 
> With the files backend, a truncated packed-refs dies right away with
> "unterminated line in .git/packed-refs", so I'd expect the same here.
> Should reftable_be_init() just die when the stack is corrupt, or is there
> a reason the error is kept for later? Happy to send a patch for it if
> need be!

I don't think we should die in the backend. But we should definitely fix
callsites to do proper error checking. It probably doesn't make sense to
fix all of them in a single go, but it makes sense to fix the most
egregious callsites.

And as far as I can see, the worst one is `revision.c:handle_refs()`. It
takes a callback that can return an error, but the function itself just
ignores it. We should definitely fix this logic and bubble up errors to
the caller. Same for `add_reflogs_to_pending()`.

Let me know whether you'd like to work on this. If not, I may send a
patch myself.

Thanks!

Patrick
