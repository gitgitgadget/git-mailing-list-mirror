Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238431;
	b=v3rJti4YgL5BlA19YtxG2to4E6KFrnVwXuPaXomtkGJXmjwmqdbu7H/xo9Oe8gGe8+6r
	 BYz4B0vsFZlbEaM0xYbXmSWYmsjCnOQqXkA/D6Rfr1wIUXZTFiizGilXa7RuFWI1wrf34
	 b1CgItr2x164Te/CjGYfiLSKZxXEpExW8QIfEPPPjDd3zCt/8ON2QFBFiNMY2V75YyjNl
	 V8VPbKELWpCHdehn42EOpu9j/prMrMgVeaLBOy91ZxJDIpstaGdhcNM06NgmF5/VbIas5
	 H2JoAa4+8YaG9MDTl700Ms4hUrYqMr++k51lRtPkOHdwuRdq7qNKUhTG8AOnc1Wyh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238431;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X9uNnjJzB3ZfHTspSujlcYlGI5diSxN6GeNWID9dTwQ=;
	b=IeJOa96llKRsgyY224SLniok1mssCCa5ODmPP0nJJ2HDUyI6k94rDVfwmh1mhg7MNUlb
	 XVlPARRJxPev78hp+IkQFUdps7L83o+yEtHEQS2WESWPNTCb+jUbnQM0n2ADsNm7E640s
	 JvdmBG7ViOvXgW2qFSJ7UI7YVj6+BbcF2QFQqLMAsdturXi5+3qbIl8fN9qDrI9xDF+iH
	 PBlmYQ6gJzSP5W7ITuK+Co70SdIGc0rk7sWxz2oDxe4vC3ikmpgUh5w7fA01y5ryKgdvY
	 7X5EgoXKoX7PkbfUElYTeoVLZ4eLDoNpzuQzxiiHUI5Vvxs0iSnkTCx3r4DObYiYK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UP60yHmt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hu8vvhtY;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F013606A329
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F013606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UP60yHmt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hu8vvhtY
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 69D8614001E1
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 03:53:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 03:53:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797238430; x=1797324830; bh=X9uNnjJzB3
	ZfHTspSujlcYlGI5diSxN6GeNWID9dTwQ=; b=UP60yHmtMD9zCXxzFPE8dyS5FB
	fOHDNoWTJx6tgAH5s8jxhRfMYa0sjsp73spRyMOWR0rU8INIF8jcVa0qnKzeIWh/
	byYUrlnViV0dHicVIDh1nKR2CNrxBWfP5SHc9zj2WDQx8c63zuEEeTQ0DAYgUqir
	16jldweU1u1iHUgGuTQHmKjRqeYxO2SgcJkli3wxUb3j8CC9ePcvcEk0IWR0Bm3N
	8XnzDGSx2fzltmVfyqCkaAS+ZqgxBaurkhVbpnfGJYK+38XRx0Dvif5dbx/z5ou4
	I2N6pyWttYXQ2A8AF+2W3EJU5PCiwbCNFaczG60qwU9hJVp8d79K3mvM3Ieg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797238430; x=1797324830; bh=X9uNnjJzB3ZfHTspSujlcYlGI5diSxN6GeN
	WID9dTwQ=; b=Hu8vvhtYCEk7JgnqzqY4cFWKMFIRO4j/P08CEpLGT/42J34/vTc
	6leVDFADI6h879jTCvvKAtscH6ML3j1qxPKt+ENT8LUhFxKfFy/d7UWZClkvZxef
	uP+QrT//SzGo4mA22PLlPvXi/SvB/vh0SmKuC6vswMVO/JGmgVxZARnGoU1wJpXt
	l6BcCb9UDsReF+erA5ZkfaBVWLUPPF5Smz4WxpUUfAe0SG9xriWuHGNrmbYULfQz
	zMe5pjN4ZbyVcgTeQRAfzkAkx4KMcrii6gi7vmXA2lTpPGbItS4NvIhZGpLRaGz3
	Yv93uvwGE9j2wtsir1y1/3y5BRVprFAl0dA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797238430; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:dWMxzaIgkrMRoptkBcNJ5summlqKTgsCOWLD6NFLy0njHij
	poeAjuMJfkoMka1yloGZwDFS8ls65LGrmROcJoREbGgTG7mCIzKtGKldyfaJZfKZ
	qloGO5GqkAagPJAqEaz489rb8fX1DFZB9G01SVKnFVz/8VbBxb8H6UL0bp4phnyM
	SFDH5KV0Eho4btNg5ivrOWiRVwrFdGCbouOi/da9fhck0tc8JxVENDHSUbp9SZdW
	60iWmkU/5jIi4DefBTE9eo2cpz3gWpxyGrUl6Cp9PfXo8/0Sqii+WCMaVZ3vBmRP
	Vm7ozyykC3yyB4kSt8fSO2Grd+yvrE5FIZgRXnA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:to75tgr6LaQ8zpXNtpjOokYbIAB6po1O2wz3G6FjZ3c=:+JHZgwvjHVW703jPfBtaU1vXlYWxBQCPhQ95DOT74fg=;
X-ME-Sender: <xms:nq4fa0WmLnLJTgdeo7kCBhbKjexr52DSUatcoDUhmSARIWbNxoa85w>
    <xme:nq4fa-lobn1vAcJTdj-WmQtFstUe5BQQPPSf-hzDUt57cQhdCS5YmDKeBEdL6MLU5
    71RWaGH2naovh5W1G-E434SEggJNJFp03DUuuh1crQ1rTf_NPGL2w>
X-ME-Received: <xmr:nq4fa2D3WJObk6BmFBybo2XvD2BOvUJ8pG6fN5SXuzKmwAkjRimJCQ>
X-ME-Proxy-Cause: dmFkZTECo0VeU4ZWrENV6otk5GurpAn3XI8JFJ2smXuJvzMJyRN+RKhbHBXeVqcwMGfChM
    UDSRhS3KDfIPix6PPHuK6d6WfxkDaokIpIcHHqw8uE/S4VVdQUHPZEZw3eUlP2eLJ73bmf
    8SNYER7VpRfYfG+TWLpp3wjkCWTlodP81pXPOR4uAIEPovhIHzA9J5o2Z5pLxB3pMZpUsw
    acjyFAZCFYtqo7x7S0xqDt0Vy2zSq25Tfy+9qnuZtNU+o1mv1cfGppjCaDV7COKbnrGU+o
    93vhs4YQVkAEeDMiOSCt2eTuNj9YoSFFD4oQnlgtG2sz/J26qUHJvNbvyoJwgIl/uNn+Wf
    QPYJL+nX8nft5eIbBtm7Klj6MkZKuW0f1xtYYDRPnF1+sY+hTNuPU7cZR+szBIgNClug+b
    5xyqi9XVY7IEBGVELdKJIPg6UXtDJP7kYv4nwBsM5ZTRmwgUk+TvbN1x7BOYQqjVS3Fu+3
    m5cmkxGtmxDplrDqwEqa9RcTtfT5FkbVlpx1Ks5yNLYxjnoEBOWn6DaiB32XVEnxxE2PRb
    oy1s35ILb572ORNGudspY2HHq2UFUE8jbZYVi1dDk35U+VBq5HpddWk1/ytOoOj7qQUDjk
    CHMmoK1iaoE+YM7iVo/c57xfGBCGQ/ROwSEaid9RDmMACJ+BDLGvwqGNn9Aw
X-ME-Proxy: <xmx:nq4fa-fcex-x1XFfbsNM6n9I5GWd5aUY-cLoBka4wHOGvTyW-u2G4A>
    <xmx:nq4faxIW75BwtZQMiuekIfqHBaCB7JJ-Gb5zr9JZlZb2ju5aPU92CA>
    <xmx:nq4faxd90BUnBUFBNMhIK_4QycA7fL8OpS2D1bnZcNaIddUJIwxREg>
    <xmx:nq4fa42f8Lhyzv3ZhP0stJ6SFwjAFXdHzc6vuQC4_UeZS5cc5vdyhA>
    <xmx:nq4fa_s6tTRAKueLUBnyx4pz8Dc1Kbx0StjW1w-QPqxMi3rXLF8Xt5s6>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 03:53:49 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7efc5382 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 08:53:48 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:53:42 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] doc: document gc.auto fallback for maintenance.auto
Message-ID: <ax-ulrED67f6l_dW@pks.im>
References: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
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
In-Reply-To: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>

On Fri, Dec 11, 2026 at 01:48:19PM -0800, Wolfgang Faust wrote:
> diff --git a/Documentation/config/maintenance.adoc b/Documentation/config/maintenance.adoc
> index 165102518c..2785b2e1ce 100644
> --- a/Documentation/config/maintenance.adoc
> +++ b/Documentation/config/maintenance.adoc
> @@ -2,6 +2,10 @@ maintenance.auto::
>  	This boolean config option controls whether some commands run
>  	`git maintenance run --auto` after doing their normal work. Defaults
>  	to true.
> ++
> +If unset, the value of `gc.auto` is used as a fallback: setting it to
> +zero or a negative value disables maintenance, while any positive value
> +leaves it enabled.

Should we explicitly say that it disables auto-maintenance, only?
Otherwise this can be misread as disabling maintenance completely.

Other than this change looks obviously good to me, thanks!

Patrick
