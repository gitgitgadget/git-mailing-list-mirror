Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648140;
	b=v7hqiTF6BdTjg4BVUkAkiECHg2BvIDHtrqDM4Gjp77YLrhpDVCzgFhq9J/KWoNdjOp7o
	 fuOqtvfbLgpB9fr6zGyiCDfqyEpWCHsEZF8cZgR2OQqbdiyUstu+2TtEjQuTRVyxaxMWw
	 YxcJReByDE5ku6yMyIBEsLbkYIplU7WwLcd15MOBrP6DUj4iXwSH5C0juirrsWm9B9b8t
	 l7yNli/12dQCNaG38iKWSaf46PwffrRf6MFVmH94qDvjA24ET/2EJ2PaQTg4e67et0SoW
	 737YUwSh+unk+zkBVOY2URdOyelafQ2my8EAvbo2bTVj0C58lFIKseIRMSG2Qis6JNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648140;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xh13Os1B30nABZ+6nQl6TYrdh76EKF2dLlKgI2c9X0U=;
	b=5K1+jvg9/DBZwjyiM5qVn4xJywbbq/w/H1ZgoZS3ShVBG5yI1JFsYFfIt/qLjtkb3eW2
	 G5IXDZOxpOms8r64RHJTHe2cRUapeQyWxAjs6dRzfe99zKfRXjGShRGOCNOjJ6zoLjwbm
	 z1kpjuqDAD4Pq6fUjnQ+wiNqIxZ8BQmXE7wGNxbkx/6HSFGB0esY+fBne1QHMEpKdoeBA
	 RmPUaEnwXQOfLM+qRkLXPTtp4bKwKGuGLnUZpTW2PDW7HqP8I0rjvn0PIw7qxk8TItDUu
	 guID9TlyCRkagD7gqNqdSZRkLCqDnNwgP8SLgga0H3lHkHeoNcuqlJuxju3CBQQfAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aT2Bemcv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qD9ts9+t;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E04606A321
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E04606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aT2Bemcv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qD9ts9+t
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 2F267EC0092
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:55:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 07:55:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796648139; x=1796734539; bh=Xh13Os1B30
	nABZ+6nQl6TYrdh76EKF2dLlKgI2c9X0U=; b=aT2BemcvFFKB4UfYjZqLvXswEz
	OMVeUSNwI3gev4F046NKXgF20vrIXKWgE1ZHEOBO4DKUHUPegxVHsGBW3HYfSSCR
	SY30yOjs07HinWObK9798ZBsXqe8ppM5Ywby8QbaZa22wCIjMAEH0evSasy6VZp1
	iG7GL2Rl/rtGAvVHBKvIYkcsixPaWlbQl4KwRfTOUR9CdZzrWQ918DFZL7QcGIeI
	/5NTV5DMnTyejuUlwU4ejOml5aXUzGEGXDu+ODbILp1wS3Mf4AhXCRHTMznPjEYN
	8uWQiRcCNR5Q5L55DRWkjt/uCVpyR+2QOi24IEOjaqM5QBEmo7E4CecEz+8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796648139; x=1796734539; bh=Xh13Os1B30nABZ+6nQl6TYrdh76EKF2dLlK
	gI2c9X0U=; b=qD9ts9+tdw48vDGCAJ61h9karrtsk2e2dQwltm7lt9m/GlxX5ZX
	d/DLbnVtNLQJdc1Ay8RD+Mbpoo3nJcD0Kene+yJpo731JLH1hBfpBUWjOUkcPisq
	7ufplO5dVal0zmczAWd4WNVQjA7svea/t1PPLY6sygCfSXV4FxsWF4/Zrgz2ZD3m
	axTFIQ+IPCAO+srwdRC4r3IiIF+dTAVAj9CtERLduhpjT3pfejTLccfJ8x62nTRE
	Oe6b6VHMftyzbdguRmTvcl4ETDPadKkuEblRpEc/H7eawrf6/41ZVCSGLdLDzIY+
	rWK2qiGeJQHrEnRNMSLaQaPBStX1BFmCORg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648139; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:G7twKGFhUon4FySvFTLL0YwaRbIwM2Olde+jZIzYn92vBJ2
	p4hZujzho3Sb8OzyPxic1BvWsMOjWpQr4lj1VwCuihBvH4A8xUHKaH8eil5GoDJw
	Yy9I1fdztZmQicZRKScYvOZ+tT33+hI4W7zjTXYTDELMm1irQkp/UmrToibV3XEI
	ZqASSEsWSzsXE63/cMu9JrmHucK1ZMAaaPzie8Ga2zP5XC5mY3TnUrdYWFlkoxiO
	i/aPAfQFn5gyfzJvi9bt4VnG+/3/DtWeigSfpCIX3ABzxiUwdP4wI0VLKHD/Dxmg
	Ll3/pNGNhMkXd3xxzTb/a4RaBA1D0pH7dcRpNnQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:A0VIZ4J2R+CJE6ZYSxew5PgZ5Dqhpyuv2kbH27+WIjQ=:UagCK0z77LVYSe3qL1DHmMdfviosEuq/L9DKU8yGKMg=;
X-ME-Sender: <xms:y6wWaxWSEczrj3fjgAgOlVelOYEmo8uKvteQc5Jg_flN3mVQmxz--A>
    <xme:y6wWaz0V5Iw91IUVVOdr00ceP_oRyBBDzTVnAPVJmwux70Er1zRROuXb4JxMFNciA
    XoCOF5DckGelBQny092PHlEYkm_MtpLhrTsyQdcfWik4_c_xaMmAoc>
X-ME-Received: <xmr:y6wWa_q0sU01k6CkM8koKzj_zTFmdrEVyRvcEkhLzJUuyE-Jq4jwBQ>
X-ME-Proxy-Cause: dmFkZTE5Q00kISsp8mLWetkXjoo3YRkWtU6Z0995OJgYCmCghmZGBtiUg6/XbBUBJybg3B
    g+cy4rMiuGtpa9cf6TydwtiITl2JamMN3zf5bzyfLuvwapLf2F5Hk9Q3YOdzPqbZjA1G2S
    J5fW8mA8T7Xzmqcc3C80cAHd7bZL2odA7ju+1PjzVB+rSm5MVmjxvPBMQRjBpTYtRZHX67
    BKKi0FfCZ+6uT/5rjUPIcJ7UmISHbtj9dYSkAzTt8Ui8TqDnEXLY/VfAgkEujJ/174ZaXX
    1M3lV2L8ppofZU5emwGHN1nzmL9qFtZWaLePqxSS0b513IgKAGTB8YF5juBiLUoNmhnKLf
    9lJU0vHnFWCdQUoQ8k4XFVSYwX4bNfbFEnSH9ZbeHByVIRes1L38Dk8SN3KZ9GMG9G8HEQ
    PVegCdDDgSfdO+65JJJ0UUGPNiUXdzfFYxaAaUY1PnE6y0CHtiVmTtCSPn3MbDJYdDB0EM
    vZvuXS3A56VUiXIoz/4epSaq9XooDdmIhYOHHRE7Mq5c+IJn6kE0C31+7sITvwR3B9AnJm
    I/ejQ4yMY6CztnPBLgopEucGazvJ76xoCjFV+NUFOnmqYs+v9a1wk61DxeaiAlTkYF9sDG
    IvWP3rWPkSHyTMPJBMETKZla5wonDTMUYJ1Gbr+jF8ZK/HJd9tBxH8t1q3KA
X-ME-Proxy: <xmx:y6wWa6UYau5cuYqFN5r_IpF52YmUiYPdzHcLVZqvi1dzGWLFHnVJfA>
    <xmx:y6wWa6aQIevzaJov_0i1xnuYTAVgW9_zPR2uj5safEQBH1X3-ksx5w>
    <xmx:y6wWa3caleTtS-f_oJgLREx8cTMqTtiOdoKqitG1GEcw9xZAZXVfpA>
    <xmx:y6wWa02K0VRxNOvIl7S2asU2QRhkent-8J9PKPtf6rXczCXFwhGX2A>
    <xmx:y6wWazTJwijqxGmtXmQqE21yMiYApIsLc17mB-9MxBphgnRzTZLAA9aH>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:55:37 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 94b0436d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:55:36 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:55:31 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 01/13] loose: allow looking up in object map with
 source
Message-ID: <axasnsbI4VTr2iGc@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-2-christian.couder@gmail.com>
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
In-Reply-To: <20261023072559.3204273-2-christian.couder@gmail.com>

On Fri, Oct 23, 2026 at 09:25:46AM +0200, Christian Couder wrote:
> diff --git a/loose.c b/loose.c
> index d6a2bb5ba3..fe8f540979 100644
> --- a/loose.c
> +++ b/loose.c
> @@ -225,27 +225,44 @@ int repo_add_loose_object_map(struct odb_source_loose *loose,
>  	return 0;
>  }
>  
> +int source_loose_object_map_oid(struct odb_source_loose *loose,
> +				const struct object_id *src,
> +				const struct git_hash_algo *to,
> +				struct object_id *dest)

I feel like this subsystem here is quite weird overall, in that it is a
weird mixture of stuff reaching into the backend and stuff that operates
on the map directly. I wonder though whether it'd make sense to have it
become more of a standalone thing, where we rather expose functions that
work on a `struct loose_object_map` rather than requiring a loose source
as input?

So instead of making the first parameter a `struct odb_source_loose`,
shouldn't we instead make it a `struct loose_object_map`? That feels
like a much better direction to go into for proper encapsulation.

Patrick
