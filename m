Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516182;
	b=lOTB2joedVrCOI9AfO8HbMk6qdMPQJB7l75Uf23oUh0rsyQ3/wbkGtJgU0TiYsgOsrGV
	 OBD4XT76cE4CL4H1wCwGoDvXUN0aVcTZnWy6iGyFvMLRrEJC96wlD8Echnof+C67f0TMj
	 k2DSleVNp3Bq4f1ascm7H8OjNmo28HQsKoAUdj/toaQHBBWJQg5eBhAUsS/sH62bpacbI
	 x7PR7g8oZrpuLX95Qj3Ss8pD/+QeKdjMbV+lc1LFwhxRWRIsXmS72Rfjqbiyh3qf6APwt
	 RrYtKnC+jfYq/Khb50Pd09M77/TybIGEntGDvyW1LbE+4yQ38uW2yBzvLPUsxUJ8D8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516182;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rDc3SGg4os/wg6cIMdqK6bbdj/qBi3N6LPbPKD7h+vA=;
	b=O17jQSm60hx3cGuUcLqtde6k9SmSlvb0ZUdIsRbzZW9S0hImS2N8n1eH8aYCImYDqFr5
	 r5v9dAt2kyOUIi1yqD02tI6n+NYqFTh/4RgFtDdm78Bu4ejx8p+0oKYsJwlxL93aksIA5
	 t5P5srJNBgCNTr98fqGjnnAYmxsiCtXtnLTYu+wUmOEF3BKE4pkM6jMbwRCX9BKw7HYMQ
	 rucKfJFOE0rmPah8BJqsx5ukPgE/kx5rpzu4iWjmRaSi+I6YT66fKojpXZaUzO4GIGQbR
	 F/Z6uAEYzbeLoVwGn6j9O2cDXzOWJGadAdyUvv2Ap4WstL6+8+IcRj5LICIDDpvWMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Aggczvd6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="yqSxFoc/";
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35F3606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 14:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Aggczvd6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yqSxFoc/
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 047981D00111
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 09:03:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 09:03:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797516180; x=1797602580; bh=rDc3SGg4os
	/wg6cIMdqK6bbdj/qBi3N6LPbPKD7h+vA=; b=Aggczvd6Bj12MNriDPNyHvepy2
	vTFxjieKe6bsxVPEyzsbHUMgIMs0mNsSdwxvoAuaPYSTmbTERt1570fIjyB23m0Y
	cJe6k/GAh6CaDpi+N7ZHpK4XQpIs4qZL6Cp18Z1Qe0ikHdoWD0XwZRMOK0pyHU06
	mHuFMq2qqE9ZyNs8LzA6qYQ4leHnahAncOhu0+FfSyry2jiunoYMRqFhFHxifkq3
	4s9nA4NZfl4Mna505yXWyKV5E/I9W7q9/1wDodGQwW8ko5liQ2CnuDtcT1QeakDl
	FwxhiO93b9W3QHuTM1fU1CnAv0hWckyjkRz/CdhQ13MRcQGHTGrVI96teYCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797516180; x=1797602580; bh=rDc3SGg4os/wg6cIMdqK6bbdj/qBi3N6LPb
	PKD7h+vA=; b=yqSxFoc/sIHSHw1PGFnDbRvokjt8p8nrazw8RsLbukN6scBtz+0
	KURqO5bx0Drj0srkshGLseknQ6YzaAm+BoFZMeOpJ+fkexKIMjCc1+o+UU/Q49Vm
	cjCCu4YHdn3yP32Qs6YXSo+e3jBhcYBtJVpN7YMD8nGhnEpck62MC5LJHQTjWTFd
	4xRtGtV5x1hMgDz58TpICgaVEgwTiMgIQl6mQMSMMfMJoNIcQR9G/t+S+rXrgMdC
	jiV5oxd3gf9jbmEjw44sI1XjkHwT9r+4YwXIGewbBMRMHu67ijBra9Al2AVqXhIR
	KlNyxldlbDatNc/WAV/aGdpMHiw2dT5lznA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797516180; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iKDzCbDJIq4q8gnVcuPnaIcBfsf2gB3KSmtmbTeANOPiBfY
	2lzRIshVYAX5Hch9hK2HBUQfgPwmmWlOtt7rjkFrYlpIUjaKaETnJlrBhMPQ8b3m
	yZduEKpYAW4vFC+1dfHnr5YTNM1LcnYaU0/Y3FRyQp28lFBHHkUeyOT6cT9x7yrH
	SXJ4E2Qhfd0VZ8c/xivP45ZvxzmZ8lM9hR+9VaiuC62IN0BLeHNAyRVn/eetYm8S
	QjlEtFBJ9ByCesdlnUnB5VVwnS6WW+dNm1Pg5NCl8d9lTT/JguZZcyjSUTFxNETB
	iWqyeUUQuoWalEqZf1LpBJs5tCXEXOfqJQEUL2A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cDw6fqUwu5ObU2gHz1vBn2cPfBbmAtBZi05g78itGic=:Xxsj3+ZmpN8hhOb6Z6GKWwNnciCpWDB0jrSuxwRAqa0=;
X-ME-Sender: <xms:lOsjawMIMS_AxCguziuN-yR8GfT3Tug59BISVibIuVcIU1CcOKiPKQ>
    <xme:lOsja90BBD265SE6BkEjrU7hzhqDMVJMFX0NPVOLxXesXBDaui6-GThwotf6fg_Bi
    72mf_zjCCdhI0jcXSDIc9J_bVjtrA4SfKBvdLcqtA4PDBtsIejoNtM>
X-ME-Received: <xmr:lOsja_nrL5U7VZ2wwRUQG5OtwT6kYjJsRgHxhQ7uVC-dQ-l-Clm6_1lt6SDOKyQM5iYtLkA>
X-ME-Proxy-Cause: dmFkZTFEUIZZI+fAD/RvO+ug+713NfZT2W0LF6wx++mUahyzPMChQgdYQmmUoMmswUfub2
    Jv32ew5sDi/x+Uo85tAZFuys30VY4pzMZSX3BZD782H0Kg4xAgDhjEwBOFyxI1s6/3j2k5
    lEsyJWeoAy6v3nBR40+1lSu8/f+YmPps7TxPP75tuc51XmeKHRWAFIlMPcEE+ax5sHUIjR
    KIhymT3E2CrVtsLOiUIAgcpkQsClLVD9qfN7MjmzyxNYQ54fyhb+bRNlfb3Mp60zSzIKSn
    wfztTNfW9gcDUo8gUaG5tHHCnfhpH30zTQTNMWfYYQ7ASBhv2aQ4zCeXLRFIDprc//PXX5
    L4Jm3wbOdi1oja3vAtmc9hOY7hIg6btnWjrELKg0lW8+XrdYmfF6hpBmA4PsIkCTva0jO6
    K0UZxhanhFcUS0DQ2fgNlpFupI+tYoAnxIZomdpA0XuQtUetNMeyS6LQ+YbNULNUHoRuaq
    R77QhBoY1QKWnzsqTbmAIZ3/DFMDhckmKs4J8hwxajoUGjNKFwzZEejJwggxe9853GJH2B
    9iVWNn2wa+PoPcJ0CjTTEzKGnTuHZW1lJlMiApOPO5ikBs2+jQ8xUc56EhpUHbfW01YRKv
    zUdz26MrC9a4wOUYIB/ngQ9rEbFOQuT11C46aodr2rDv3UQFYchGylGchN/w
X-ME-Proxy: <xmx:lOsja0VZlpCxwaLLv-BSG8Uj0bzKOkFhJIXWEPCWLAHjtGzFZGKbYQ>
    <xmx:lOsja1u96frpFH3F0YnlBVizTJ2uJc2RCTn3NpftjceMGZto4IvNLA>
    <xmx:lOsja3a7hVNOJPTy3ypa2wDN-uSyBnfvAb4q_FSWIX9r0PM4fcxLlA>
    <xmx:lOsja0UdXjGW4kj7msIQAy1XYSA1zbF0wpl_HvBKcexQyPD6AX2zmQ>
    <xmx:lOsja7kjQvfP6GVwJyn55Ow23OnqUv4mlJfjtJj9rasnf7Tcf-1B_YVx>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 09:02:59 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c6066a58 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 14:02:58 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:02:53 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PATCH v3 2/3] apply: use size_t for the size of files to create
Message-ID: <ayPrjXqboLPYPdc1@pks.im>
References: <20261214165047.2377520-4-christian.couder@gmail.com>
 <20261215130518.2584405-5-christian.couder@gmail.com>
 <20261215130518.2584405-7-christian.couder@gmail.com>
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
In-Reply-To: <20261215130518.2584405-7-christian.couder@gmail.com>

On Tue, Dec 15, 2026 at 02:05:21PM +0100, Christian Couder wrote:
> diff --git a/apply.c b/apply.c
> index 627f2fcebe..7be426879e 100644
> --- a/apply.c
> +++ b/apply.c
> @@ -4491,7 +4491,7 @@ static int add_index_file(struct apply_state *state,
>  			  const char *path,
>  			  unsigned mode,
>  			  void *buf,
> -			  unsigned long size)
> +			  size_t size)
>  {
>  	struct stat st;
>  	struct cache_entry *ce;

Yup. `size` gets passed to `odb_write_object()`, which already takes a
`size_t`. At least it does in "next", so this patch series depends on
fbfee293c96 (convert: use size_t for text statistics and ident counts,
2026-12-08).

> @@ -4546,7 +4546,7 @@ static int add_index_file(struct apply_state *state,
>   */
>  static int try_create_file(struct apply_state *state, const char *path,
>  			   unsigned int mode, const char *buf,
> -			   unsigned long size)
> +			   size_t size)
>  {
>  	int fd, res;
>  	struct strbuf nbuf = STRBUF_INIT;

This function forwards `size_t` to `convert_to_working_tree()` and
`write_in_full()`, both of which already accept a `size_t`.

> @@ -4597,7 +4597,7 @@ static int create_one_file(struct apply_state *state,
>  			   char *path,
>  			   unsigned mode,
>  			   const char *buf,
> -			   unsigned long size)
> +			   size_t size)
>  {
>  	char *newpath = NULL;
>  	int res;

This function here forwards `size` to `try_create_file()`, which you fix
above.

> @@ -4719,7 +4719,7 @@ static int create_file(struct apply_state *state, struct patch *patch)
>  {
>  	char *path = patch->new_name;
>  	unsigned mode = patch->new_mode;
> -	unsigned long size = patch->resultsize;
> +	size_t size = patch->resultsize;
>  	char *buf = patch->result;

And `patch->resultsize` is indeed a `size_t` already. So all of the
changes here look good to me.

Patrick
