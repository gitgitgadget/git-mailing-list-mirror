Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338540;
	b=R3Mt842p8npvJ5Fk4p1jufgo9bofJqaqGpbdM4oH0U0LfWF/VUOHOY25BX3xEdMl3IC7
	 T/2D/ik5fnbad1taMP7skzc40qO31N7yEmEyh75ysQAr+7Rn7eGO4M/KB4sGiQrjR3HRA
	 RgRP075SF6nM/JHb3mJjeNd/nHKyN//tJKD6Ot6n0pL6XTkMSB2kYR3ctgX64ACTycI4q
	 tdtVyFrmpNacqsl+7G9ZRgfMOItfTDnQt+OqzLNWCOuucVKZG/LBv3TWdgw/a2ljErKz7
	 YZgbnAS5gARDrGL81ZSW2lLUQrcS+tmvPAed8KgKyWPI4SGILusWoXkXalqfWZLYP6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338540;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1Dr8MraLZFq12At1KDDu15Dzi4y676luVFmCgUr3t6w=;
	b=rdeWU/Z5GCCgxXYL97vOvjPPlTO1pOgaSXmTfdi0irT54gwGnRFJ5UkwzIH/qzRNJrPF
	 SHCqEbTYPClg5pTLzbDCSquHy978pHOs3YpWCjBXXXpXP7Bkziqkl5QrMtV4NWBEK/fVD
	 mHv45iL+3C+Z9smw7UQ92A1DDWBScArx3GDqCOT1BkzODaeX8PLcR9f3UDE7HdMglZx+5
	 8PiBTaKZHjLcLtaxdenQ08aIR50yQDxbJ4wnoHyLqsiUCAMWP6D6nlrpNek8VsOn5qT6I
	 2ktbhICofFvJX2ikWot43xjGwf2+GxNxnfHdBZ7WjbknVkrRKtgaNpfyb/MvZE7iiVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=WNKWQ3fD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=u5hdszkP;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954E9606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=WNKWQ3fD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=u5hdszkP
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E51C87A00D7
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:42:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 07:42:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797338538; x=1797424938; bh=1Dr8MraLZF
	q12At1KDDu15Dzi4y676luVFmCgUr3t6w=; b=WNKWQ3fDQbnuEJFhliqW5sIcR1
	7OoHY8QZPPKz9MU1w+sLTH+tuHrFA2uZ9s46oYst8EWNc8Ju9phJ+5D9PIfGbaWG
	5oHoZXdjg62WnumZ1N0Au0H3nkXUexVbmm5nyRN5vLK6SeESDZ7PqEw7QaXt5cUP
	y4uVher57m5zdTTDkGxImDxHmkNnTLRXhBsgZgAEMI0WFj/mEnCfQqodDeiPFa7g
	ZrbaczwAAIzv3fxYR3RdzLXFBBndMVF5bOfj/JFi9qG/VUM4a8DGkMO+CYjTSKok
	/kAvUMGCrDZcLuEiR6sDXLon4UMQw4bMNneFylJCKsz5DDGA8m1WbryJj1WA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797338538; x=1797424938; bh=1Dr8MraLZFq12At1KDDu15Dzi4y676luVFm
	CgUr3t6w=; b=u5hdszkPFc59sDo25awBDrciT3yi5zcCrYm+ZPRRcfKXIwVQLc6
	/qJIyq8XxRARNVXrzs6xNt4FySiPNYfB1nJotPBgxnt6GCTCWa38GVSMsFoLWSIy
	D9XQFgzdPobLmG02qSi4KLV0rfodZuaYoQAyvoRqsrfyo+iqGRwmV8v3a+Y29+Pk
	i5KMk3nUq1ZiSvnnX7Ncb/gkoor0i2WH9xdsxeV34jPdIe7BCpU4vWZoivWAm30S
	HJPm0P/jDez/9vye06cThN/P0eZc3GUr13np3MUYBdz5SXxHKyp14oTahTfl6r/8
	E80+538RmqvSQZcWiV5RrL0/h8SA3t95vyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797338538; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Jcowz7UwNdgQoj07unwLx82RbV/outa/8ZluR+c2dUJP2fZ
	VxFi3Qb2qifbGzwU6DBjbkeQxDRFKsvm9mj6KUoBd9/auuTuMhcqrUa+N/yR4rg0
	O7fZrNth2E37r1ySxYtYoqKiJGd5cWhPLMOpSRkY3j1lCEjCOgxg5K629u++eS5N
	ZHbdp/ryo75IHmY1XIMhSWLIYNbNspha9Yjt0qmhSPu+hYIgZHrw4LqyUEbDiCr7
	BFx2ClwuZUCKrLyfXsxpgsrTTAao4PKa84HPaoBn/Z+WmbmP0DZapBfabpCldG0Y
	eK2EW0CxjmSrxeAEak/vLMGRump8E+TGH7qOF5w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:N4i2aOMN+AIQLV9HQTv+PlUQHD4F1i7zYBN/7F3mNhI=:yV/7IoIx2oLK6x9vA8/McL+C4w8LB7CtS88qFmzVMvI=;
X-ME-Sender: <xms:qjUha6IarMgWaILL4E5hhNK-B5oWw6zVbD7iwgHYPCbfgEJzpxLJUw>
    <xme:qjUha5naXsyNH0SaZHLRHFiWELqKc7BOKuCnl50nagW0b_XYb-_0vVbcX118RpNAx
    KGwFN3GeWj-7HpZVUqlVbJXaEfb7RImzlKj8V_f4dM4bGqc_sCYrBQ>
X-ME-Received: <xmr:qjUha4GRUqTU8YalP00TH7eRR7ap5r2VoeP3MXIR_8Nag0y5H1Oz1xMTP4m6hCk8IEEJwg>
X-ME-Proxy-Cause: dmFkZTGAnEhGE4LF+dvPMwS8+Cdz29rf+NAz4bXBAgtg00nxZy0Elh0lAe4v4a5IeGmnyk
    Qp8IQyOq3br+KJPBAzR6TEaIoKPvERdatdtMlxvCDEnMZuH8/ArQyr/RcKbNkpHEWdVHQ4
    c/ZdxwUyp87gc2Z9B4wwIekWY9n8aTOwEczZTwYxK7pZDGvvJoPoMtzl94gYvP4cPkD0HI
    Sz/W3u4PC9xNt4FjU9eDgWYznLCzjg6qSOi2aROqIUjiEc3fQF1KkucB4unqcrq6DEVgJ7
    HHhHojv5TnqR71gSBat+OE95B0fTgdco75wVpG/mJ6UosWXRgIdSBRnPJ8ZXq/VKrKZ7Wa
    HdKXI+d6OefaHxVAD52iA/d7O8qIUQIT8g3jBEsOUS7lKzGQ+7nZQ74biZQLlc28jTxPOQ
    mWTrz4tYoSVghr6+k31IAhQodzlca6Kd5i0NgJs5w9rlQcMYNXc97Gvk58LAJSZMWZCCCj
    faPTokkEMyhV7JuW+DpY+VTrVEMBjbo8NcsWlzB1kd+SYpmdZT9COaMoOmdA8rtqXf/adI
    1UO4aHtQ5ZLHrySIZrhk262LMHIDFkezhypamoZPgHCjDWbDVnIbVC17CphC2p2o6RRG3O
    aY5C1CLW41XwMwSs9NBT2xxzxeNgjgib4ordA7dHNmVl7R36rW/SxflRKqeg
X-ME-Proxy: <xmx:qjUha5FdmA_A3WYWSQxxuNMhzywoaHJ2yhr4N0WK4y7RqpRau-_AwA>
    <xmx:qjUha1OY_fFqWyJTmdO0sUfy_Qv3USPDfTkSwp0VV6iwmWkUJVVjrQ>
    <xmx:qjUha4Hu6VA2uOj-fjxDeaDkIbfziX-UiqFtBtVc5YBn2Fi_dZjonQ>
    <xmx:qjUha8N8oco525UdhtBhFNHWaILCHYvrm40ZB1F-OAl7n8D23fXj5A>
    <xmx:qjUhaxledSsITRig6myeYWos_agoUUw-YqSZe_nOgk5_4pgA-o390Gc2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:42:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 61c07889 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 12:42:17 +0000 (UTC)
Date: Tue, 15 Dec 2026 13:42:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: nams1570 <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com
Subject: Re: [PATCH 4/5] revision: report errors from reading a single reflog
Message-ID: <ayE1oVVqpTXfXo9U@pks.im>
References: <20261209182341.50308-1-amanganapathy@gmail.com>
 <20261209182341.50308-5-amanganapathy@gmail.com>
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
In-Reply-To: <20261209182341.50308-5-amanganapathy@gmail.com>

On Wed, Dec 09, 2026 at 10:23:40AM -0800, nams1570 wrote:
> diff --git a/revision.c b/revision.c
> index 372d15a97f..d5add748f5 100644
> --- a/revision.c
> +++ b/revision.c
> @@ -1701,16 +1701,21 @@ static int handle_one_reflog_ent(const char *refname UNUSED,
>  static int handle_one_reflog(const char *refname_in_wt, void *cb_data)
>  {
>  	struct all_refs_cb *cb = cb_data;
> +	struct ref_store *refs = get_main_ref_store(the_repository);
>  	struct strbuf refname = STRBUF_INIT;
> +	int ret;
>  
>  	cb->warned_bad_reflog = 0;
>  	strbuf_worktree_ref(cb->wt, &refname, refname_in_wt);
>  	cb->name_for_errormsg = refname.buf;
> -	refs_for_each_reflog_ent(get_main_ref_store(the_repository),
> -				 refname.buf,
> -				 handle_one_reflog_ent, cb_data);
> +	ret = refs_for_each_reflog_ent(refs, refname.buf,
> +				       handle_one_reflog_ent, cb_data);
> +	if (ret < 0 && !refs_reflog_exists(refs, refname.buf))
> +		ret = 0;

This feels weird to me. Is it really correct to signal that everything
was alright when the caller asks us to list entries of a nonexistent
reflog? At least to me that certainly doesn't feel right.

Patrick
