Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648194;
	b=flAQQeIbtc8InEhFEMIpXwVeWsRj9R7zG47rTwhFFtMO/gfzFw226wJBkTcwUMqsD/+6
	 8IuVWu2OLwvlviSYKX8/8tvzHSsbIaJ19t97XSLJwiTrRzWY/b5c5qQTzttIYsxvYDbwI
	 rh9HFYicgRGI4PIea3uF6PH7hzqyQBc5zkyuVmVBWL1XWX5avugaScPVUYIi1lUXOXAtD
	 rvSSicS40Q9Fs96DkNHE71tGRiKmPMC+maIvn+PIThgrKBAC95D8DR3KT2zuImdlMS7ID
	 dgtNl9ZUqJn42dFYTJF+4reuhn8UoC9Lvpy7hU8GMQqwZhTK8LfeHukF9MDRZOGL+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648194;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q/VhFnx0V2j3L9ZmCXHnVGPWEVxbI1s4dIr7mtrsQqE=;
	b=gAd1ZUxY9Sjjk3m4skSbtFcICrMFCfgvMwDL3Yxw6WXvRiLwO7MZQNbJsdPwo6TO2bCz
	 ahZgBY8GppFbygk2qVU+JG/GSAY4A8apj3QTG7sHdxtvaJ7wjgQRLYNnp1JPn1VAW07BC
	 OvLyAKDvKaj9L5LPRw8LOyXow0vmjHj+1urq81UDc7qCsdsVw8MBquAD8p5NLEWE96jBI
	 e96fqdqvv36YkChwdUCJx+IApoSz5bWxAadyOqfVbHachs6mx035d08iJCS3SKoetZSUQ
	 cUuu9E2C0QijWlGv/USUHSry9+3lHWRuN2cjkthUgvLFHYBHn3O7eZX86tldFra0xLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="Gsb4D/tV";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="GFmeGfY/";
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E28606A326
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E28606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Gsb4D/tV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GFmeGfY/
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id DAB12EC02FC
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:56:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 07:56:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796648192; x=1796734592; bh=Q/VhFnx0V2
	j3L9ZmCXHnVGPWEVxbI1s4dIr7mtrsQqE=; b=Gsb4D/tV32+zgnWhg5AaaRrhL/
	JcGXu3Q1XpE6JoAaPeJTeJzFbIRDegztXojqPNbEXtRWs6FLuIxaRf8BcRI5t3+B
	G8K+JlrhqTlcfZenLyGW3Nl/huacJUP/pf/tMqRvqt6JwFr5w9pZOQBkkSB+D3RC
	T7THYspgRFhJzuR63eiEwCWtufd2Rzz5CPBaPp+4Ng7zm6v1K6PgTF/AxWj9v3lC
	47wNudijfW9PUM5hwUvfVPM0rP1D/vddJph0AlRnMXcdqfbHMYaU88ebUkQ8o6V7
	nI8S9ln3P/4BHuRBW71Y5dAHhLS4ylenPWOek0yBZjqgh4RqTBANtZOdCzOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796648192; x=1796734592; bh=Q/VhFnx0V2j3L9ZmCXHnVGPWEVxbI1s4dIr
	7mtrsQqE=; b=GFmeGfY/i+cjJUhxBXSaEougfEN7dpJa2rgEuLtJq2AeE07yCwT
	kEEaVwIZEdOLgsIgJCLVjeftKrP7SHYsRTOpyWim4M08Mde4kUXsXjFRWxYUnOU3
	CGYbi65nyNyAnvCJlvNfBdJ7jxxQIOgJYb45wQPYluCfDgvTcJqHDKeMD7DWpjGc
	wZvMPdOOFSKyBpIc7tiZqMP3AdEZZZrpP06Q5wFgQEEvj/NNMHXPrJ/b5lYsJ+wg
	b9wUZCmrzh7EWiuKxmsgNM1YOZ32swBorsH+mxdIpnbdjfF/e3F1eTxN8+miWQAt
	ijTgGCkfHpqqcgT6G9s+Aw7Fn46Mtx2ynUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648192; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:cZVyLwkiw91VXmDVq8fo38ejHHjcDA9gm1M8uXBPWej2SC/
	dWIDs/9mx/qKWlkL3vdB66n5qmswX5tVbomis71ewzDkm0W1Og9BgHLqeJJHkSxn
	XND8pDGg3+xOwYfynuLtjb+ozmK9855lI9sRiXaGjYnTSdt91BGheRCux5qkOACK
	pmCNTzwmCD2hdX6QCGbgmCxixslXf6HWTzGaC5QsdmyJ3qCNjrHoUzj5h7uO0aQd
	Tmmr6UrLL6wybBAqDaiVwlnL55mRxBGU9YnDpJnkBMb4GkJN/+yYzirdKe00lrc3
	fffkk8jYL9KfvyF4wqiXTNPf/QAr+eJn/nmQxjw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7H7nVBow5ltyHq5cp8/zNeam798EOuv6jyQbnQDdwJ0=:Xdd9+poEv4s358DLFhT/YDosqB09vAm2+i7aBiHpTWw=;
X-ME-Sender: <xms:AK0WawjzxpdbfBDKgb-gSvJIYvT1PYHjy9lyAFZx4GWVL-Vu3UjlUA>
    <xme:AK0Wa7SuPFiXhvvXekByFcO3IHjcjGaBeNa-1aUORuI0wpKLZH60NGRfXvfFr19kE
    HbMrPzO0yDQ3wkH1zR6VzrHk3TztXh2ifqMYVpOabiA-pYahEMR>
X-ME-Received: <xmr:AK0Wa6X2_yc5zKvzk9xoBdVNP2N3zTeIBMtglTHiNEd0JBmwgdMvkg>
X-ME-Proxy-Cause: dmFkZTF4FRN/a41JzYKhktDxeOYRVDBrML+Z4mbJdioJnFKWVBuvL7DqXgIankiZAQbgZs
    Jv5QV2CYW0cVN4ZL+9b5XKkLKZmNKL5pC/Hogth8APjQivhgM4LSmddfQ+gzdfXD+Fw7BN
    xxW12GdHdCGWyrly9snn9LyF4uJDWmhsBVHK1F6y7PIsJfzQ4jwdwMAfXq+Z7cCZUP/Y7F
    A0YU0tMZWqT4599pv3/dzqfhDCC1DZyv4ydioT2qN/v2pEvXiA/aFzMnLGYU++i6+qbVu3
    aUaCaTAQEFDRMdTJP1YOOT9ufy6t4kpGHIIIHMFEyw3Ysg60CuLPnLV14zjFOJNI3gaKQk
    4YfVIkYK+SToLB6UtYWZHjgaXuVzczRNaAefSxrDxpWHyYXy8WfOPAKUoOKzQYVnaYeAO/
    CVpaESndDETeCX/LW5wSj3ogjvW6KUUqdFk1bKwB0F+zDcWCAsiPW6FiI4hZN1OUeFqyZ5
    dd6yybZsxKwRd1QIzxkIbeUabIeAI7NsUur22LiwP1r+96dK34cemVSMl2mplc2xtyXtgM
    6E888WO/neSKbZTSslxtkjvbXK+Jnt2BxIjiBPL1Vop/bhX5gmsCtUm/wVyF0uyKab//ip
    QOQeBfrXuKKyzU90cmvxB6oB+U7h6DSlQwTPM87GqVNq0rJBAjzIfVLeP1Ow
X-ME-Proxy: <xmx:AK0Wa3SwXwRtJIbr8vqALDSNRRrOUl05krIgfbO0cjdvxKRVijqCGQ>
    <xmx:AK0Wa8kt618nWpia55_8FV8Vk_Qka3zIntakd4zhPf_PbIji_a0UIw>
    <xmx:AK0Wa1503vc6P0dWsBD1Lc99Hg3LD0QkoZQzRrUhOyeUJOGg8h1XIg>
    <xmx:AK0Wa6hbxqSn_jvXNSUQCq5VF4kTOz73iB_ljF9XEEUQjig19GFw8w>
    <xmx:AK0Wa0MNniYqHJHcPP_KNWzH5LAo60v6zjDmp3mezK6fS12SCxutctmP>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:56:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id cafba508 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:56:30 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:56:24 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 11/13] loose: map object IDs using pack index v3
Message-ID: <axas-EUPqILSGAmY@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-12-christian.couder@gmail.com>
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
In-Reply-To: <20261023072559.3204273-12-christian.couder@gmail.com>

On Fri, Oct 23, 2026 at 09:25:56AM +0200, Christian Couder wrote:
> From: "brian m. carlson" <sandals@crustytoothpaste.net>

Nit: the subject mentions "loose", but this change doesn't have anything
to do with the loose object map, does it?

> Right now, we can only map an object if it exists in the loose object
> map.  However, we have a perfectly good way to look up packed objects,
> which is the pack index.  Let's use that to look up any packed objects
> if they're not in the loose object map.

Well, now we do, but we only added that in the preceding commit. So the
commit message feels a bit funny.

> diff --git a/packfile.h b/packfile.h
> index 22278cc6c6..73452b2a43 100644
> --- a/packfile.h
> +++ b/packfile.h
> @@ -289,6 +289,14 @@ int bsearch_pack(const struct object_id *oid, const struct packed_git *p, uint32
>   */
>  int nth_packed_object_id(struct object_id *, struct packed_git *, uint32_t n);
>  
> +/*
> + * The same as nth_packed_object_id, but the nth object is counted in src
> + * and the object ID looked up is in dest.
> + */
> +int nth_packed_object_id_algop(struct object_id *, struct packed_git *,
> +			       uint32_t n, const struct git_hash_algo *src,
> +			       const struct git_hash_algo *dest);

Do we maybe want to use modern naming here and call this something like
`packfile_lookup_nth_oid_algop()`? We're also moving into this direction
for other parts of "packfile.h" now.

Patrick
