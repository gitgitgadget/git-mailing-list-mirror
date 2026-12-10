Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905095;
	b=XpyVLL/LPjvfz+X3M1o5wrgDWnqSREkYAsijhMF+Dv2ia/rh1RU1523odQGMQ80QuwKZ
	 xbRcUJdJMQyMZAa7AGj1UFGqDF5v9bWNm3j33NReCaRqguJvTC1kWVhT8YCzwoA85rcJc
	 Ilou2W9zR8kG4SMoqVAqrEBnrWK8GGksCQJK5BoL1PCawd2IRtAobv7oSSv7P9DVEe1zW
	 wSUCGLwX4nmb3pw5l++rySsalM9q2nP4xJWwgJva3nRz6O2duSLtg2KhpnKijDmxtJCS+
	 htSggC0WmX3IdsHCNGUeTqgeVe6Sw1C5FoejPH94iHZdOhnO+36Mveu6dUHkwc+9G1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905095;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JAGo1Pu0URtSV+YA9ERQMOyxFYka6Zo/Z8LQ2Vr5Dm0=;
	b=GUH+/ALTkuyFIdWft5r84he3Zz8pv4c/CP438OixwyNY61PBtvkaAG88gUs6KsNSYWFL
	 3kQMS5wR3BioCj76sLOiIyOw1Uw8RDBdDXOdQN5CNG5VqvFQhAjRBIe2udz4xrU+mzNXI
	 jffN3ZqKL+nDvoRNHcKHP1Chh0KnLIGktMc6Iztu0JerAvHUMGzDgv9xVUbrCT2CuDAYn
	 zLmkPVksetiJGNst2zLv8F8c+2uwabtPHeljKALVLr98HMUPaJ5ldyu5d62gu+RYXYeCl
	 E2wpBZX1s+VzYuIjT8m4TOiSvlRcm+csIi7hbVnEbp0K1BTzVc1rouM56QwFgg7wvjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UA7YM+5K;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FxXXe63K;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8413A606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8413A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UA7YM+5K;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FxXXe63K
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id B5AB3EC041A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:18:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 07:18:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796905094; x=1796991494; bh=JAGo1Pu0UR
	tSV+YA9ERQMOyxFYka6Zo/Z8LQ2Vr5Dm0=; b=UA7YM+5KtaIx60UJ8F7uxVR8o8
	scr5pl0dDMPXkp86EiKn9+T4908eRgACYi/lvm9zu79sx1fa1m49a/88hCbhaC5i
	glEhUqPIX6h+Qy4b4b26+v4VO0EjsVqvXBIkA6QX2IPly+av+PCjy5bfAsvpKCf3
	3bOT/nuTDVrEPCpamVuSbtjF6LVGUJTr/J307KBEdtSe1vFYqdf1Lwfa0BkL56jp
	p/mhxRO4faV/5kSPXV89+Jvw0dq5P2A7y78F8uwQYqDqoI42iUBcj5Lguok3/Yg0
	Pdilp3ONENQy58UTyfgBdjKxDapNBfGlmUYVnlHpXnh4ljQUSUh9/0KV7HuA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796905094; x=1796991494; bh=JAGo1Pu0URtSV+YA9ERQMOyxFYka6Zo/Z8L
	Q2Vr5Dm0=; b=FxXXe63Ko/z5aiuTX6/PZGEcLEkFmoUL0akrxbHWFlMviqEI+sE
	JNfvxE6Mx3eUmJeA8bEWfBnpFSh6N6nCMDoYOMY0wq6f0kWKmep5FXhnmFJR48Bd
	TxgdzB0yGFfjalIjyIvIAIm/zSyRiXgmgMmendQljgxOj3aK0J8x4dMPdCgX5Td8
	FQNtF0IFnGJdnPlawDkJG1FnqsSEhfNKQX85xOmF5Dr3tzmPlqLeplDriz4SC5sD
	AsFEGhAaM5MrrUe1tgxLR29lDp4NorvTIXMqghmGg18elY/wG1kydNjgH8McuwP1
	5Wl3zqquMdZ/XwC19kxeB21ch3v3UtxdazA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905094; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nj9p3ZTtlgFnysLnFvyz4pSx0/n9YMQ5cysWA6Fepi2faMO
	MfPbNj3qmaxoRT0gISPve9Um6FYCSmYp2NiClFOGJHx7na2j9T48D2B+qbylpvUh
	Zs4ovRijiPxf+bi7PpaYUgI9AWrKuAomUscVHLwLjEy+K1MFHxJ+OHR5MmDQRkVN
	0cn/wsEt6XbsLRK9/Lpvkr8I+Ls/hCsYXLolXsW6b9nMAAHwgdA65DqhifoWVo6K
	vK/H4hDeJzrOpDPUcXJh50xLv4yG7ob7T5feyB+0rSN7CskH7e++DCQ71ZXhhag0
	Xc7EY1IomgQMhKrFanUlmeOB+hXJzlLezW95eKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TwKz5TrWN+1OHCavOglk+KCMDv4DL7qVpB3u5g9V6jQ=:Prnk4kJAa8HFOCJ5aa1CrvhY9XJO6q3XhyZ8IJ0zko0=;
X-ME-Sender: <xms:hpgaa-7fkSTl8GTf0is_VZ3RXGkap9ia7gZ7FvJLTAkvGOXfZohLHg>
    <xme:hpgaa97LR01_glWog5PvzS8B0rPkoW3PhHb-_i6F2doPLsEcU3ShL9yL3TCKT8kU0
    ZjPinuFcJ-BGCNHNE0kbESIq9CRZzjqjdlz39k-Ylsp8eRDzpR_wzw>
X-ME-Received: <xmr:hpgaa7E3rBEZ7j7Rs05IV6kRYIe3OgRfWGxXUfQHI6sUHIwFVzd_dp_J-h2WbTjkaCkKxA>
X-ME-Proxy-Cause: dmFkZTEwnXDSNKAf0RaN7yvjb0GZX5IYLzZOevVxWEh7G4LZw9VKIFT64Xvnuorvo5zGvv
    erCeFo9GTfN20MT/9qvhUUe+nGEzZq9FjQbnYPpuNXUyO/cOMkIsJDl8zystXqWMXIiS2W
    Nn4TOgipBkVJPSIOQhq6Ky1by9Vtgj9lnJJQn4hon2YJwbIwKf4zc8JpYdlwGLmHy+eeMe
    JAhGe4APZA5DLJULrbHT0dOutipbUVdtIXv9T7+kH3h+8kinv/QHJUDg11O+ciq5tN+rxS
    JEM4eVc5xiRlzkAx55E5pBuILVqaHGHSj1aQvCbqQnlhBWeJ2/jxLj5RPDawNm4+4TMEZ0
    84zGnODpGaiI+HIXDBOTkxjhB81o2YNqZmRQUlf8dyDBMusNVXeBCh7QA1mgkv1CbPxRh2
    ni+zSH96pSddiJpGwG5sWGTme/MDjfRjRfo+KT6bvhVr2ya+Kb5SYb4eJbA5qTwKTDewo5
    Mfnvwk8dHvpy/qvGaV8tFkzt2f2B0/n38b5V/faW05tAw/nPOYZOD7vJua15Sdg7IIiCLx
    0c0kG6IXChTu8wfzM8LHbgAlmktc7lRFVTFYD4kOHP+M+N7XIDthUX3Vw2yGjYOrEWHI34
    KGy6KuP5J0CutFlbWPkxN/jNCr7UEeeoV3NT3wVdsg6IRbUWns5pGluq0RAQ
X-ME-Proxy: <xmx:hpgaa2QFYz3hxfHoGqZyJisv9oQKfrhN0RiPRuBtVEZ5ucKSgCmeYA>
    <xmx:hpgaa0uh97Owwdy5f-ceoaXlkaYQC_SsZXb8pnG97EkvDKS9UQGiNQ>
    <xmx:hpgaa1z6FHQzKmc5qA04X5mt5xhWzwo-xFiFjrzet8EAMrdmeb3hTQ>
    <xmx:hpgaa-7zQbagFYrUx4PrtZelILNS7d8Kg75AdorcF2-XPxSrJ7ANLQ>
    <xmx:hpgaa8qpMBSSlK8E0GTnIMdAVup5f_LwFD61IGg3s1sQJ2bf4Onm-vuJ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:18:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7e2ca042 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 12:18:13 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:18:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 7/7] log-tree: use ODB transactions to compute remerge
 diffs
Message-ID: <axqYgXibJ76sbeL0@pks.im>
References: <cover.1796848278.git.jltobler@gmail.com>
 <eeda809502d915166d59eb0f3ecab36f37c664ab.1796848278.git.jltobler@gmail.com>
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
In-Reply-To: <eeda809502d915166d59eb0f3ecab36f37c664ab.1796848278.git.jltobler@gmail.com>

On Wed, Dec 09, 2026 at 02:51:52PM -0600, Justin Tobler wrote:
> diff --git a/log-tree.c b/log-tree.c
> index a9026a417688..d2a7660bc21c 100644
> --- a/log-tree.c
> +++ b/log-tree.c
> @@ -1037,11 +1037,10 @@ static int do_remerge_diff(struct rev_info *opt,
>  	struct commit *parent2 = parents->next->item;
>  	struct strbuf parent1_desc = STRBUF_INIT;
>  	struct strbuf parent2_desc = STRBUF_INIT;
> -	struct tmp_objdir *objdir;
> +	struct odb_transaction *transaction;
>  
> -	objdir = tmp_objdir_create(the_repository, "remerge-diff", 1);
> -	if (!objdir)
> -		return error(_("unable to create temporary object directory"));
> +	if (odb_transaction_begin(the_repository->objects, &transaction, 0))
> +		return error(_("unable to start object transaction"));
>  
>  	/* Setup merge options */
>  	init_ui_merge_options(&o, the_repository);
> @@ -1078,7 +1077,8 @@ static int do_remerge_diff(struct rev_info *opt,
>  	strbuf_release(&parent2_desc);
>  	merge_finalize(&o, &res);
>  
> -	tmp_objdir_destroy(objdir);
> +	odb_transaction_abort(transaction);
> +	odb_transaction_free(transaction);

And this change is now trivial. Nice!

Patrick
