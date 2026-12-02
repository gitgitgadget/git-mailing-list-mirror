Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227460;
	b=3sw7PXZ+Ttgq/lfRIzELnhP4PnlctsIs7V+boKwIXDG3TAsHBSq4Y1Bemdyde9aZ1rUD
	 2kQNPS+C+RPW80Clyz8hEVFrg02HWvwixVPhO6Cra21bsqUd0JCL1iBUWHQvB/K0AIlV0
	 cAQ4gFAf5OKC2TrEEUnQlLmfalFevW25/CePWuE8jcxfT36vu7+YdKwv0MNqmiPWV7itO
	 XUE7mHgthg1hmM36iF4j1RnLffEQfsV+7WHdN15QPOAe97/UaUdxI7wwi8BFdigQFY2Lw
	 ZVeC++BMurOE4q3JEvqG3lwpOXZRmjdTnfO8MFbCjOflGXvkTSvk6JwPetZgDeznKxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227460;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UxZsWLd3YkvnTk2xP7u/AHH+GtGt+B8miVgu/tzW14k=;
	b=fpDAjpf9ouqpVw8agLSf5NCPL8p7Zg/HcflIyEUjI1IjdGlmsbSxTGxxupm7akMwrPLA
	 PzOKzBcLsctZLhA76BB/9R1DW9uKrgMmnjx5+VYI7LWCqpGOPaPtiv9VuvYpbswWEnhml
	 Jem1b6JmHsUHmi0ll8whrf/vFDpX6I0lQCquWFXdvU/CFM6+HUyz5b9VGzjTlNoKKgAoR
	 cALt40NQ7v0jGm/bCF6DeSsuW8TpIjSuP1yWt/oWXHD4YqO/nO8/L0Nqb6m11qn7WRE2T
	 I9b5Rv0tbFj0yJ1yem67jVqKLkBTYvVEfyscciJINjHIU4bfD2Z3viojfb8r6/I1wAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=JrBYZsNf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=wXkqpL1F;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48879606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48879606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=JrBYZsNf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=wXkqpL1F
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 821BC1D0019B
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 11:04:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 11:04:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796227459; x=1796313859; bh=UxZsWLd3Yk
	vnTk2xP7u/AHH+GtGt+B8miVgu/tzW14k=; b=JrBYZsNfNsu4b0oMTJGILd51x2
	e1dHqa5TinM2wHpEgxcDraV0tzz5mMPsEkNDOmJHYsxIol9MCWX8E+qCcoUtipGG
	kVRzKueW90LsaKY9IiEEmxBCkR+EQ7+nSgHnSKFg5CpTP8QLpVBWMg2Eb+9LzvNa
	zS7Q/3CCpCXcfV0wHgvNYRUJGJKjHCiJmQhxQk5Q5+COSVYxX72JyToHx0Rl87V5
	qFa2LORIiB3wNoLMI84f4nfuYekWLfdb7stGJsk3JuNg+1WoFbGpUna30fwHVWBP
	YMx8hePTvaap/qUmFy6DhA3sj+Fv0MAk+mI6KnDdaLN4/ct2f13ef0aXMG+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796227459; x=1796313859; bh=UxZsWLd3YkvnTk2xP7u/AHH+GtGt+B8miVg
	u/tzW14k=; b=wXkqpL1Fax0nTr+xV9rNmujpnYlQtZdLCrO7hsqhYxUfMz15jVr
	mLhNlIT/LYLhRpZoVkgkfCOR6Zv6wu9nj7sJ8kUa1EIyeSFKGchZ+ROuNGHf6qy1
	SM1Ec3StkX4fie2U50x/Q7QAOrM1x5V+5n3LLUjGqiH1dvzXkMoUQ88H/a0jfSe4
	VV1Uo4Kx2o5b0j1U1wzpwLffoolTzrd/ktes3B0hOuDngLMrzybn+JTnwJIzgSzW
	v9c8rtSgqDjYD/BEmCqyEm2xmZk2vKSCJPKsHOQX8wLqmIHu4SxxQ9nRQy3C8BDB
	i8UHz9uKAflcpvTa1nkvAHwdoxY3Dr8/Abw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796227459; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ze4KDW8eaC8IKG4/SbMh8XSBmW4jdTSwVP5hBWrOGBzcGc9
	JBPyTt8Q0yNyxTLOW4gkj88ASDxYZLW9DRLkxU9Vrbd+ahy0v3ao+/ZAzFt2jMH5
	5IeaEsdR9vpF5ovsYNmqXpqE1FB+JGhmoCfqSmkjqq6lEv5Lyv04gc4MNGBZAZpQ
	RWhVVLDCmhQzYrxDP+m09OdEe7drTiEaoLeO2B4i1hLt8rBfDsMXSj5pq+oN376M
	NroJ5FBOcihEg2uO6/APSaA2bsS8+/Kw7s65WxPj5sJC902CRb8iGkr83vLTWV3a
	M2DQ2pUqg8vdZ78JikS9oAt1TICPTIelH84cxKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ws5hcLPytEM+zV5MSV4uJlPi2arOL9m60O0S05imhN8=:NIZj2tnT0eBqGUd65fCyf81gTbp44UVNABGLRTa8lJ8=;
X-ME-Sender: <xms:g0EQa4BDnLnrhgbHuWvuL9KQEpoEziaVfU4hZLew-108c02czRBREA>
    <xme:g0EQawhdwX6twFvRhfYprmI2QjyobgMzzoQ80CZwNNYfmDwQbbm9LhqR_OIT_hj_F
    wza23Wjt8z26JGoLMF9QP1-eoqZIdrKEUjPy18epr0J6kqjN0YMug>
X-ME-Received: <xmr:g0EQa5PCkpljtPMOQUE7cD13t5JhQnPqw722_RtLyes-mWd7g2rYqA>
X-ME-Proxy-Cause: dmFkZTGOh3LAKVjwCQWisPBuYNgNwbafTI+XPoYavEu5c/ciGeBSe42P4buC9Shfm79d+o
    iJrWFXE800fs/+K0XPe9ih12Dm5kEyaWIQOi7D/V5WPB9xwRrATTNuVBizTAz6peM0GBfV
    3lJoO6fLzo5hgn0GPWYGsrN3HXWExDlpEYTbymjQXezIOviu5quHybvEI9yopi/hsCSDF4
    vXNmHoDbyGBLo5gwhJjs/1qJDKD9j/WMNcsI/Lp499OxKTr+peOZkpaPoNlNsK666BGst8
    RbpjvCxi/oykMcaEIPIWObMicFCJy2wifk17jAqrXJQ6fZfUP6zOlCFnVhplNjAZifyFmO
    l6ORUrQ/R7xwl4k+Noa1SQjg9hvFenfV/eL9I2brbXeI5Ty4WKkfKWFiQrtZNHsKuQSVwy
    SaegeYDWtD3VOzQiclLVs/7jhbpEJk8F9iKdMqt8mQ8SKineq5BeuD6dC3TJ0VyXoJppgb
    UF03Cqb8bQo+H2bMPaJyzIccKEPr37gXbvEVVLU3RNG8XZ7g+KIfla270wtoESO1qy+7C0
    kl+NNFn4Dj/X/iZ5Jp7mLQG+OdMQlMskDmWlVEEgkJcbpACr3uU9I2GzJEZF9wnuk+LkxR
    MgC1YokumKU8Nj6AzzZ99UtfW+PB+AOtP6KBcxnXYm37b6/fmwAZKKBeGL0w
X-ME-Proxy: <xmx:g0EQa54zqz_6IG4uD6ffI5jzY2U8YTHTFPbLk2ynWcIq2AveNgUJLw>
    <xmx:g0EQa_1rs29g1HYd8FuKAWYbDbpU47D3OWDYUX_8STdUR0qGRH3kYw>
    <xmx:g0EQayY0PlPK_-669JcpRaXuqwhgbZIal8zeeQwPZZ5wQwJ4Wn9_Zw>
    <xmx:g0EQa_AK8zZnOC1AUA1mZv04rySPuaxM2jutvY2YemBm0MKL1Jaxwg>
    <xmx:g0EQa3x2q_Gv5Gb3lrKtBncyiytEpZZD1chcqHaybortTkDUVP86Hqro>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:04:18 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d5d9d674 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 16:04:17 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:04:14 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2 5/5] builtin/multi-pack-index: de-globalize options
 handling
Message-ID: <axBBfsRueKV8T-rW@pks.im>
References: <cover.1796147221.git.jltobler@gmail.com>
 <46a59a5daf5200f840832cbf25430a9a6cbfedad.1796147221.git.jltobler@gmail.com>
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
In-Reply-To: <46a59a5daf5200f840832cbf25430a9a6cbfedad.1796147221.git.jltobler@gmail.com>

On Tue, Dec 01, 2026 at 12:16:16PM -0600, Justin Tobler wrote:
> diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
> index 7dfae23411bc..ac99fec7d3c5 100644
> --- a/builtin/multi-pack-index.c
> +++ b/builtin/multi-pack-index.c
> @@ -62,7 +62,7 @@ static char const * const builtin_multi_pack_index_usage[] = {
>  	NULL
>  };
>  
> -static struct opts_multi_pack_index {
> +struct opts_multi_pack_index {
>  	const char *object_dir;
>  	const char *preferred_pack;
>  	const char *incremental_base;
> @@ -70,11 +70,11 @@ static struct opts_multi_pack_index {
>  	unsigned long batch_size;
>  	unsigned flags;
>  	int stdin_packs;
> -} opts;
> +};

Nice, this patch looks simpler, as well, as we don't have to free
`object_dir` anymore.

Patrick
