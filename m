Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241533;
	b=UJX0WqWwFsOu0SmwuqdiyufaCL+/ZOwPtqyG9D4KUeo9ig3FWJmGmjsZ7Xd9Q7Ytttsj
	 m0CdtiOLIFE8K50B0OD+MJr82PC14DZnp5moGKK53lLgPS9wJXXOitHqUvTYWpOUDUjgB
	 aejCfJXi3/lxYgkUy39i5mZ36Cx6oeMefiQuBvcbFh9rza9t+ViJ46IehuJPCKGqEOxEJ
	 3K9bfksPK8tg/u1z1+kS6arF3Rv4WH/DU43ICU5Hk9rj4B1upOhRAGMHFqqQ6y8y5jMK6
	 rYvA+gKWEpTiywKXVP7nnLS52h+K59UeCuwtiMvg03lbLNueXw91eezSU2L4TO4z8sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241533;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K76C8W/KEr4cVfTQuKNVMM6hL/jsTJ2Yz8M9s2QTARo=;
	b=rlSkRa2Jyvg1/KV00mxpgykJmU3R2Hf9+pQG7ZUSynbWrUFBVKyct4R4+kAUzmFRKIe0
	 rdv327Uvtapm7wuW9vwu5x/sFBMSTYVi5IuwJDZwAJxmiPsUHeqPhVs2MY5LrNdm9dhI2
	 V+303YXIYcG530htNMcJfZ7uMZBqwxV+SW3XduAtcCm7or+0GlvtwfE2M4PVhjWL4mN5N
	 kZhmtozz9TsBDFy/HA7eLe/U3glwz9YKB40RKXrq+48mGI4ycjEaIsBsaBDn0YDYRyhzP
	 8q1ZNagXPXzJFnwVWcNkXAg3JknSIaxT+q10N0RyTkY4Dx5DVEG887NGom0xDKr87Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OByRJZVF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JmkkgI7U;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70386606A32C
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70386606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=OByRJZVF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JmkkgI7U
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DA99E14001B9
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:45:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 04:45:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797241532; x=1797327932; bh=K76C8W/KEr
	4cVfTQuKNVMM6hL/jsTJ2Yz8M9s2QTARo=; b=OByRJZVF/O5f3+qq5+bEVv00zm
	VtaTN7+CKYCObVu6PvcxPgmCjcL9pMXRAg3asLsaUw96eN2xF+tMWQpfIwVnJxNd
	01CTfAH9zY+0i/frsTpwBoF/Smp8Ea1tX+kdid/5WoCQTXGB1hCN8V8Fzhdu7mk0
	pw7NtbS1tLqENMS0+o7s5qz50INhR6XX+hpMlEOy1p1KhLlPrw1Fk2++peqfZgYw
	6FBJHlXq7r+LJMVZg8H8Tvdtix0JTBiBr1w61w1QOqO1YRso4BbXXfwdP+2g5VIu
	FXGTcpQigKuoWEzRGMhiGdpNojrw/0nu7ftXNjZZwbesmpElJVrqEBsYGZlw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241532; x=1797327932; bh=K76C8W/KEr4cVfTQuKNVMM6hL/jsTJ2Yz8M
	9s2QTARo=; b=JmkkgI7UVIfAaZnrI+oXrgULXF+XEkI1lIoYSNJEWhaB5/6MwCb
	LhUcepb7ufWVxoKqSG50MxdqhJIfVIgxVII87CPF4im72Pretozo7KN0Q5j8dYfw
	TJeCRrHPpaE8w+yee3sJuYOkE9hW1Zk6utvVgltukLAxC4IG8g/phvdCHZoJHC4E
	cEGD2HW9dwRaaMm9i7Xjet7cTnE6sjtks1Dg8wcBzgPFJMYiA0E7OpQv8as6ma5V
	GY4zd8LzSMQBDVAWOiCdpQ6xLsLGFwow9M4WJ80z5dFHTGvKIHzgTM+wXWGieE60
	RBiq+4LHZ0fsQ5zLHFYi90NVXT5+rTQosCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241532; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:L5kM3mnA/tSRfB84Y1d/HBHPtsM58uEGm4Zk0oDf0mU0m6j
	2+SrV9VUELEIFBBj8OeOfl1wA0aUGHD44+bAk6bfw3hK3se+717OKSdLdtq9yC2T
	NQyfLMFivRAfifHAbY1VLrCEGWMlBYbZAFpi9hgtXF1umcyCQHFk+sD3B2mju8JS
	4bhReqEi3Qlf02jYak+s+lXUXWVPAETUETdv6la6JlRsIoilIuJyZ8e0k0J24GRM
	81YUknwF2ZbXxpADkQVcUWxX+8NzZLnSmtAsGydfx5nkaSAlphG4osQ571F+t8oc
	8BA0NMclS8K7S1lRQNFEt6Emat3gJFfC7YWNCCw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:npIDkQXGoBXxljuU/N3HRcgMBC88bhRHdlnef3BNWsY=:/5cssM41WAXLcW5DmFNdqsgyGD3bycJ4sZ/s6jXWnbU=;
X-ME-Sender: <xms:vLofayuKoUSH-9eh3LrYNaQx-MMbKoN6EB6hQvLFiBg0vTB9GzHvXA>
    <xme:vLofa6BWQjc8ozU27chPPOmfS-jx6R-1bPkM6wIzDhDibeUYGGdUkA-luWVAwS2h0
    cZGwjuIAqxLWUdY380iLbuYh4gimCxfP70eyihlXn_hZTJcEbD7TA>
X-ME-Received: <xmr:vLofaxZ3sEOzrmdg6y7I0SRdpUalMMmSg2iLaehMYdqqiEGJJDeZ6A>
X-ME-Proxy-Cause: dmFkZTGAo6q19I6bgQUlWt7frTU/vyEZgUKwgOmwywKJgDOYAFyvRpoh2a+efyw7UWMkG0
    yFCLNiGDshiCLMT/tHjuiO42+iaaDkYTyK38PrLiMa9W9JtYGxlQ6O/oR2FPs0by/GQ1M1
    yjoUKcQ3UL5vPXvUyEryUb/mnkuHDZUGbgVpdOOzKGFuem9Nin3A79Sygk/+bL7pH+bkws
    Tn6ih17c49MszH3WVy+SD9RYjl2U2JKttjuzazuZttTdq+xVPA0uAoz+KZJI+fhbUIvE1v
    xHRrG7cTV1fn2ll1xd/TSwyci0kA74jysDmMIyNt1kCqTWUMopoeOzAcaD+TdX4hw4vId2
    Ii9wxU4g6EMNFBBavzye97GnOLhWHjTQ23+reuLquyssKK9+X//v/FxYEJGP1+fMmmAluR
    4IAdz9meqcnSEcrtiOwp+Dn2BzjfyaFUEEiVKTA0NlX30j5+lwZmyFLJfXumDyHLtP2k0/
    adwDE5vfagBTiT3Vk6M0D6B7lSbdtxlDlidov1CUMwL5YaEPO/4KjYCwJUI1hTFkEkzjnV
    6T7Q5bvqUAxFRFvqqmyqY5S8f6sijxnOb9ngAej2Aac6FENEo1ehzR2mNZyC+3oxPZW98+
    2v2TypTmZSybtOIIOLQjphr6vgni4gH0bVGIJwI13VNReMu1xCj+eJaHQH2w
X-ME-Proxy: <xmx:vLofa9Ut9Ua4tbraZdOZeEp5Dk73pm0utAReagzKitK26zu7Mw5p9A>
    <xmx:vLofa4MRbvU6c88K9PPCG3aSjRAPMuHosJ1_cmQghH7nmLkXNXixkA>
    <xmx:vLofa_bc_jOCBlyWpuqi9Ergzk2tC6mg_xEKdtH5g0Ky4pX6fyVRVA>
    <xmx:vLofa_8U2O0xcSbmuRZf0ErT5qG4ybef3vX6EzM4q_8XQ_2Y15tf6Q>
    <xmx:vLofa4AeGMPslJgGzNGQyQxwqLp2qFVBJ10zUv6LcI4T9yc7MTGcmNmr>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:45:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6776dec2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:45:29 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:45:24 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 08/10] loose: remove now-unused repo-level map
 functions
Message-ID: <ax-6tM1LBe_wF2TP@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
 <20261211145301.1583113-20-christian.couder@gmail.com>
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
In-Reply-To: <20261211145301.1583113-20-christian.couder@gmail.com>

On Fri, Dec 11, 2026 at 03:53:10PM +0100, Christian Couder wrote:
> Since the previous commit, repo_oid_to_algop() looks up object ID
> mappings using odb_read_oid_map(), so repo_loose_object_map_oid() and
> repo_read_loose_object_map() are not used anymore. Reloading the loose
> object maps is now done by the "loose" source when it is asked to look
> up a mapping with ODB_READ_OID_MAP_RELOAD.
> 
> Let's remove these functions.

I would've folded this into the preceding commit, but I don't care much
either way.

Patrick
