Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649414;
	b=aUA+L9iswJ7UsEIDOrZCVrm2mj15R4F6v+lzKtPOZKBlfkR7eNIRPQFCNG2FeIyMdiaZ
	 R8VyyQ9Y2zXDRkiB7rxhRV1cqKjc85r+rKgcTsdss7Yn40coAtXPvGzwpNEdu+zMGl3vO
	 Pt85hkryvFN8sd9NXoPgeYGe7PBkO+NSrOxgl0VRMGBhUvftb05aL7BgBHpsB28Ew9TCv
	 n0BoGKYq3FK4V06koImNBIrXkl4E50SPFe3kR1LfuolZwYDI7yqtiMv2vc3m1BfUxBTvf
	 xcKAiWVDplsSMaOuhieXJv2+0ydGDkOJZdRJxfcnwS5d30pkhSYWd98Aqab24hrXigA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649414;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nsirxNr2/s0ggvVdZJbKsoVPB2M+/WNH4JdvqUZ2JUs=;
	b=vW9Hu76eyWBQndG9Htg7g7oEmRbX8YFA3DsoaJg4L9N0wnXngZQhUYgKs3Jwq1s7i80y
	 yHors/GKLC3V9HfTVFV6ZReFKQkl9Kp/UYTgW7q4V+703OtUNkcrGXSTPA/Zq6/pCayU1
	 EPKe1XuGOliokQ43fRi6IVb2bwMGCqUwfnkKfaTZYMlljmypVtvmPQ6iWLbXp5dxO3efg
	 onmfpeZPPNYMaWC6PPelg9V66VdPXXvnGYKPViSS6InetCJsUIQFKBeEaYNXf7+sAqoVG
	 +qZh89RJLJy+bK65NrDkucyxskehATzQWhnuG8KBsRoljaZvNNt+b11Gat6lI+M+gdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UN4x1ntv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ONQOgGHY;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F2B606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UN4x1ntv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ONQOgGHY
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4432E14000BD
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:16:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 08:16:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796649413;
	 x=1796735813; bh=nsirxNr2/s0ggvVdZJbKsoVPB2M+/WNH4JdvqUZ2JUs=; b=
	UN4x1ntvKvH6BxsQG5HZjAxkK972RrGbCDSrK5Nz4xpe5SPPNPQhbB4ta2H5+FIi
	ML0l21ot7H/JDgXJfAg3Md1jY6reqJh4AEQHoFmv2UB+A9VJ7Wk3s/wI0BE/v9Xc
	ayS3CaD1O4pHsYcfRijs6FmUomf7xKhu24il8oCVETrV7Wtp4Yva8EYOvIbGKnWU
	ClHIqK7cwRwK5kNcz/HtEXBDL0G9tx3fmPAVYv+ImXtHsNXPZ0ZYVkN9Mq60ADWf
	CaN/1FOLIxQvIVIiqpFGBWaX0tW4KX/HlxYLw9/d9sZcIRwSq4/R58VeTwgcHvEB
	MjU3KKffgY3siaNyDYOqAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796649413; x=
	1796735813; bh=nsirxNr2/s0ggvVdZJbKsoVPB2M+/WNH4JdvqUZ2JUs=; b=O
	NQOgGHYwPLBWH0UjgSdQVAygJibpyYzyzq097HKZ/u+olmySuWh219ILJSPccMaG
	dUWaI1iGsffOxrt5JtdayKG1IwRigb/ShlAvvWcTLhfDdL4IV7ligo1aLTeb3Xl5
	zSvLu1YY1bGo44Dfy7X/8pLR/akaEwHXiXcZOfLgDYtXXgxJIdlFVOTM38G28w9F
	DH9V0qWic8bHs7B9laTuTdGK0yFRp+kZsPC8Qu+VYE4Dk0R0TBYL6s+G+LaOPWo8
	zSRqwuXse3OocchTFLHz+2eD8knN+VR0F7HB1UWl3ffjhKE7XXnekWykNAuTTZDD
	sU0BYMNvY4SXFH1a5Ltjg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796649413; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LoALCrQ+qIKNu2+ogHrdPmLPOhS1985M1hcpC2hZICk6orh
	U+96+FREX++zzpUqYxApU0f0G5p0mBpTPTtFKk8YL3mjfXmqv7UoYr56Umhe+kra
	OKNdD+68eg8Zm87WA2wgKyJYUVNaf6Vs5jdXUdlXnVnLtBstNQTK+6pSQojBRmo5
	iWwWvgRpm1vvO7JrUpnnhp6KiV4rnbJUqaUt9u86C6zYBDaWngZRuuNLW2F+XBu8
	ilahGf5sG3Y2C8n/YB7A983PaIwN6orC6juqSN8TcQH5ojFts//LI3l/bcWTcwBc
	Yr4VkhZ69S5wKxsO32A5M6fHQOrxvYCHWwoPBTg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mRBmPvJg5M0mjmmOw+3flt7lfEba+xoRqxGoF9nEBeU=:2fwJVRPUYmgU95nJdJO6wLKNqwOWocWoeC/JuVzpGTA=;
X-ME-Sender: <xms:xbEWayHqBlVfsjIBKHRH_jaPPglt9q94BL-xpYefc_RjFaENajWYSg>
    <xme:xbEWa6xNiZDEQC-lYy6Rj2TQuPvrX30fze4OllMd2qhZC13kxOB-FeV0vj4F8oF6L
    b1bUZ8qgYlUiIb0fiO_ekcVUL3is68FxiGZwgyDeZv4nlUnTv53IlI>
X-ME-Received: <xmr:xbEWa5iiTN3eAaEF-E9UscoN0Yz6V9dDgIaJ3JgXhxRChGkDV0QFaQ>
X-ME-Proxy-Cause: dmFkZTG3vzTSshyKf6OP2AetklOsM7dOizKy21xQa8fJ3t1P+Wh5tg6TV9DDykUEw0df4X
    jUXZvbfNBdH2R4cY1HqnyxvZFnmxcOiygUzErS8fR+fbLw9B4H7f2/zvtiYCq+SrQqWgGh
    +7EiOhOE/C/LpbTIfoTPwxTWDrLIwQbJvNBk3hgi+LSGx1dnruOoV3YT+VK62z6+FFNz/T
    1cRduTnsjZKPc3vOxSwJEkMxF76cPnsS6PRrVSri3grtM6xb5u8xQ412UsHgRQMYm+Uk2Y
    n9s96ihH5nxIxe/a3lSMGi6OCuFbc88q7w6xoWZaTpjPaNDLPyQRnvb02j1e12Yv9zU+f3
    3/LnU1zQ4kwcNmdDWfwxHj3cKPEjKcf8nMSQZMoe6rARxj4r9yCFqMvDgLm/aaAtvt5DWL
    12acKIhFcom9poJsHft1ANlCtOpKokA7bMj7OOgl3yiIH+jb5PrdPImQbwcwazelheVtDf
    3oZOp9PZDN1JGvR0zaKyuUcLQ60vSrFNt4yngqhyOWfP1VOATSIzg9iYw7i2w25pKIT/Xg
    x75oIpLK7ctW42QnuonBMVHBTI/J4UtRkOwyIZ2cK26j1DHoYZ7dNL3S+BUXHDWy+R6GSg
    sgjsX3O1RyBil1Pc/LOW5D8CSC8E4mFK0Wl81SNzYSNpS2uFcodWVVRwHWAQ
X-ME-Proxy: <xmx:xbEWa1xOoLDJSQxsUhaxP8kWHCyVklkTvppnzWmd13L2RpMIamydmQ>
    <xmx:xbEWa8KA2anJmWhkpp-epxNAW7vwFz8N2VHMaOOmr_jAnek7FZW_TQ>
    <xmx:xbEWa8Sfs7QkqvOOxMZ_KxJmCyPLJyPTTP-4oSInM3NDrVsJ9AM6CQ>
    <xmx:xbEWa0ooiABHlLAYoySX226dk7dvU2KnrzlEnGuVEkv8kEgY-vDPuw>
    <xmx:xbEWa7MgQXa78gI92WakXBsIWnLqYVh_ef3lJlD3ZdwB_FeFSF2OE43Z>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 08:16:52 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 64ff77c4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 13:16:50 +0000 (UTC)
Date: Mon, 7 Dec 2026 14:16:44 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v2] refs/debug: free the wrapped ref iterator
Message-ID: <axaxvPPYzRcA9Gn_@pks.im>
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
 <pull.2332.v2.git.1796639646249.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <pull.2332.v2.git.1796639646249.gitgitgadget@gmail.com>

On Mon, Dec 07, 2026 at 10:34:06AM +0000, Onur Gündüz via GitGitGadget wrote:
> From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>
> 
> Commit cec2b6f55a (refs/iterator: separate lifecycle from iteration,
> 2025-03-12) moved deallocation of ref iterators from the backend
> callbacks to ref_iterator_free(). However, the debug iterator still
> calls the wrapped iterator's release callback directly. This frees
> its backend-specific resources but leaks the iterator itself.
> 
> Call ref_iterator_free() instead so that both the resources and the
> wrapped iterator are freed. Clear the pointer afterwards to avoid
> leaving a dangling reference.
> 
> Add a test that compares reference iteration with tracing enabled
> and disabled, and checks that tracing emits iterator_advance messages.
> Without the fix, the traced invocation leaks under LeakSanitizer with
> both the files and reftable backends.

Nit: this paragraph is overly verbose, as it mostly just restates what's
already trivially visible from the diff itself. The only interesting bit
of information might be that the test only fails with the leak sanitizer
enabled, but even that is kind of obvious.

> Range-diff vs v1:

Other than that the range-diff looks as expected. Thanks!

Patrick
