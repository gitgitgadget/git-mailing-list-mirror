Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338549;
	b=K8qLoVcRY2bnCmSdvwqV9cCUfhtds5iVv0xLe0ft0AiWRA31E0iwl5fyaUYSxEA+zsYi
	 skLlMyuqEY1x/YcfAZ/kLlRUpSAxyKJKBSYlbWVSNMWYfRGz6fQIVYjzDDuDx9EUrvoQs
	 ZRVHPpsHWOFboB7Zi5oGFoolyy6CzfJUyBkd02xhTZNh68NlaRpL60olf6niIkMLi52da
	 u2pvFgsUMJ9J4SfS66Y0rfHYqNi7QOcKtSqAy6wYKlzeDjt4eWkajfFlSCFCmjXhmxttk
	 Qo83wx4xvTaX2+cJ/4OsgGwkQ96JhGDuYtrLFu5QbURP6nFyQXk3nJt6i+GXeH2V2BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338549;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PWyUgFrv0o+C+Bd1KoGfzl+K3cRltMK36iiJFNFampA=;
	b=sl9txs9G9V9y6NC0O3BFnKdXjOatvS0T6w28F3NfdCHzHtpIChzWYc+qNxrRGKB1rbqM
	 USRCyPW0dpng+Cx58X2PPYnPTErBRzaDiwL59KKZ71V4GomHud79ZRKBwbZJrwHJfiQui
	 CwzOqjIX0S8fdBcUN6beVzFiIeOpPjHfL6+Usl03XQ1a5kueQRmbJihJZ8b8z1mP+jRut
	 lGQ8Mh3mKe1SoluYQCdNNZBbFvaxqNmr/saOJKJhu5XMeuPNppg4QqnXpB+/pRn6/4smn
	 KDp1MEmSvGbAlKWYMNz/l5MJNGYGXOfYNEHs1lo3C/0DVkxP3LZwXb9YV/54EjqoLRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GVKK200j;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZhoA4+FV;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BFF606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GVKK200j;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZhoA4+FV
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 66E411D0012B
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:42:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 15 Dec 2026 07:42:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797338547; x=1797424947; bh=PWyUgFrv0o
	+C+Bd1KoGfzl+K3cRltMK36iiJFNFampA=; b=GVKK200jbeoXUPyUB4g62fPppi
	hcmQRJH2GRfpYAw8icFaKIcsJNeXQk7JeKrKdye4ILWiYtK1A3SNg87bBGdnLMxF
	+h2WCdkr6IGyL80df3QoOIYJULXnbwBA2PXr2Kw8egn9Z637nFXwD1XA/30ZFL0p
	w6VnUUjpJ5+9vXV0NtOaBsLHcgCKYioAfR2TgCCn9qdTcpZIqpgIEB5l+XkFbqee
	flRUTjOjUSoAWZE8gkIyOjOIKfxv57iOwaPouADA5JCv6TiMlAps6DCfFrSTOKn/
	pjAlWbRMEEJJGC5w/17EP4x47VMgG1JXRMWH2marH0v1bt8QoYloPcBNqaPA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797338547; x=1797424947; bh=PWyUgFrv0o+C+Bd1KoGfzl+K3cRltMK36ii
	JFNFampA=; b=ZhoA4+FVXVlzf8jFRe3obtJj7Y2jrr6l2/oinT4LSVAM4jAWqX3
	2uyLgp/Cr5DYRHjVJoX1ouJXjAxjSb2MD5XmBtYVHOBAf0exkljNFTFm6nRVLAMF
	FL6eozkBwOVUQmM0FHzmqRfjCY7PlV4sid/23O4K29EIH+XO+b7gsxUlOV3bsMqS
	H1mc/Md1rxo+nlmJYlO8xi7oDWCloY5dvoWorBktrqPGr1lo780aAqZAyJxszutO
	B6ApZRhmpw/WOrdV7eRzQGWgAnyeHroS47e2JQ1a4P6Pxlbt84gSHVtKqzSdgFRs
	CzQl3TNaNJt5X3DPNxbq4EkrSXb2olMfElg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797338547; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ijiqipXz5B7/IF+CgbaGJaabUjZxry8Uf8iC5a52ygapa0f
	23hONc6+MJgTv0NgbrxdHJv/B7K9KeyA4RSPib5ZSWoV5gmzoSFI1CNh3ptDF0RU
	5eOu0ih5ZjLWDBnLaZTQ5MF/l86Majw76QZ/LjrNbU/z1Hgeak5SYee6H2o+EMN7
	WjcNAKU+xZGKuks9sSVXnMXeL4y6uyRCAnNy06s4HGX1PYK9osZcEOMfJGyGDIzL
	cdGTWRuQm70JYg2iD72jNRQMvn/R2yHqTnj6wqA/lzNwnkcQKWrRggmmRElG0r4Z
	dV1yNU/q03sGMuZTmsEdwo+KSMCWcH6B4XbU55A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JOEPUOpZbQKKc4id19UGplr6548s52OmEXSRafAS0IU=:Xy7pLGjVgjrL0aCQ3N2n1biFleunOXi7cuas3FD5W2k=;
X-ME-Sender: <xms:szUhazVXvwRS0pJvYd591DRK_BYXSFH7mP7TDzmq0XujbUVpGQ5bTA>
    <xme:szUhazC3f_pvNYnGCxtNsZzKm6f6K0RQvgBUS5uyJHALYgZWRLETmaTtXMG8EVRvK
    iVk4rQ6__dcQm7egbXuMOiTqHxAdzy0NV6cHKqic0rTyB5L2AU4CdI>
X-ME-Received: <xmr:szUha8wntBtjsQuB-NFQGAo93HV_l8cMtoyZZSNHtryzd0Z1EoEzXYdQjJWtACZqYR6rRQ>
X-ME-Proxy-Cause: dmFkZTFpQyhKYEszAiYGphv/IQIQl0v7UHum2tptHS2qw2U5W3GMZE1Jar4rTbpi+HoY7H
    Voa6vwVJ+pDVcMREYMD8SL+mtJ4PK9/nJhW7YjZvHpeChCOonTKxEn04mPPpY+0sfH9zwX
    nnvq1PfYzXReLXjI10W/IHrR/W9/tkT76k2l3SPAl2gatTOpQi+ev2ZkXYjLqzJee/uSQk
    AW8HfrTuzI7U19aeC/1At3Pw98/px+Zs4LZYHNM/+7zCBnhANV4E4zGVxssTQl2qtIuKx3
    MHm4hodicFDTobt6+r74p5jwmauezfeLYfpBWbDeL8BADT9btIJA3LWNXgv3fVVqQBjInn
    rmDpWR0H89QeDBvBnJSYIxNcFM1Ldvse2xH9FPSYEXvlmVd7PeCpjZIHTXGhAgf7/0sQi3
    1eKB+SYZxhUwhcb9pg3uUATRHTu3/9M4wnd+MA/IChsT/s5C9GVgWmQJtA6lYuqPQsJD9I
    8HNYxpcyBK+y+PPErVBevdBd8aUfxltWqA+lzJB5NtAbMBCLqhlcsPKy6/miKuto8ttqym
    VfoGrkFhmuInd9tvOb6Qccud9O5hfHvVdnreIy+cYH0P4LSDA23pCyoAw6bpanqe5vHNrX
    TBXrBzzJJY9bm6YXMilP/7ktBgmEzR1o/rKTBfrqjQe+U4fPaPB3EEXlYBXA
X-ME-Proxy: <xmx:szUha4C9UCgi1I6APCcIhn1vlpRj24hneoSvAGR56jlq-POaMQUGqw>
    <xmx:szUhaxYrA9G_GC5UMLUfrOwmQy7ka9MyzYhms7O5YhqMCEEIM6MDjQ>
    <xmx:szUha4id6K0M4j8fY_S7e6IO0m1YKZ-RVZOuI2FSzYnjkzuubMUrZQ>
    <xmx:szUha75MxqDWX6EF9fYu2c0_J6N1z_OD32Ya5ooBX5nZTMZrSUK8ZA>
    <xmx:szUha3A9mG8N_4eV1RKNQBEwobN2c-_0uFwiJk54DJ8Wtk8EFJnIxTVN>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:42:27 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 27480763 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 12:42:25 +0000 (UTC)
Date: Tue, 15 Dec 2026 13:42:19 +0100
From: Patrick Steinhardt <ps@pks.im>
To: nams1570 <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com
Subject: Re: [PATCH 5/5] reachable: die when the refs or reflogs can't be read
Message-ID: <ayE1qyuXHYPOXifX@pks.im>
References: <20261209182341.50308-1-amanganapathy@gmail.com>
 <20261209182341.50308-6-amanganapathy@gmail.com>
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
In-Reply-To: <20261209182341.50308-6-amanganapathy@gmail.com>

On Wed, Dec 09, 2026 at 10:23:41AM -0800, nams1570 wrote:
> From: Aman Ganapathy <amanganapathy@gmail.com>
> 
> mark_reachable_objects() decides which objects "git prune" keeps. It
> adds every ref and, for prune, every reflog entry as a starting point,
> but ignores the result of refs_for_each_ref() and
> add_reflogs_to_pending(). When the refs can't be read, for example
> because a reftable table is corrupt, nothing is reachable except what
> the index points at, and prune deletes the rest. "git prune
> --expire=now" in such a repository exits 0 after deleting every commit.
> 
> Die in that case, like mark_reachable_objects() already does when it
> can't set up the revision walk.

Okay, good, you already adapt "reachable.c". I'm happy to keep it as a
separate commit, but it would be good to note in the commit message of
your third patch that you'll fix up the second caller in a subsequent
commit.

Thanks!

Patrick
