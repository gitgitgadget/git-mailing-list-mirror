Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951882;
	b=Y7Ds4G9H8DSXBL2gchI1H/uV8JwKzDIePOFPejSZ0pfKR+cF4Qr2Gu9E0MGnvLF8LqG4
	 s2Mb9ySCzYdpzgpwXxylPjr0pf81NjsHLVPrVrjUU+sxp+yZzaqLpu1b2xmlVuBz5oTvO
	 h/0jHTI441j8saQVZ+BKsKVNNRxy/o9WWblMUVRO4kXylcnwtPk3YSEIsdvDqQIuWZZjJ
	 DGt1YLzYf7flcXWX7VaMP/K2PGJ3/W7XqkxZRnLA8Prlwr1IalEQvRjXEjuefxYSyz0+k
	 Qd8xRs1ls6Hgl7Dk1aiPv/a6RKWx6CO4GZ2qBhQmFHPaDyBR5RXtOoLENLo6z5+72tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951882;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=FXKGfKjl16c+Ua968ykyOkQe2/x4C+VUCi1q3t9/Mw8=;
	b=WMWy4IDyg9yNpaqVpNvX08an1do8p23XpJID8/CRNmOj3q6A2KUzV9cPvhMHA6RNva30
	 uQy94iHB35/Eu9Vs3RlQQSuxZtPnvxf6iDiKO12Py6PgXg+xCDd8tLL2b/vHS6NN7Hmup
	 Fi4wCClM9WAgm8Ph3t0d1oaDuzvUioIy9CzX1c0G1oIvF1ewHOzv4QiwGzzttrP6aoJqa
	 GNNoH3HUYFnH4WR5gs5eQMGUj0ZwnJuZa+Lmm5SBsrJ+le+LKhGedidkwqwlfi5AgeagR
	 pJn9+a7s6NxZRIHo53yx6EoU4OZ2EHe/1db4ZoJgOHDNyrcaKDb+3uuQnntEmuXviqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EuKmtWNx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KtyRC39U;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF84E606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 01:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF84E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EuKmtWNx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KtyRC39U
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id ABF251400116
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 20:18:00 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Thu, 10 Dec 2026 20:18:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796951880; x=1797038280; bh=FXKGfKjl16
	c+Ua968ykyOkQe2/x4C+VUCi1q3t9/Mw8=; b=EuKmtWNxNjLL7pE6Eo/1V7elaj
	SrLb7PZLSJENv2HrUQA8GDLrS5yN3VKQluJgfpDcEsjF8WnHgzViRf9igYgWL1iH
	holwgBHzhShZmc0oIF5WQWojIxEcQiPVMxUQKgs7eeoNhJGFXKklisev79KukEMo
	XcPSpncmxdrLqP4dg994rufEGvwqo0oGLObvmiO4XypXsZcMQqM6nNx7+sfyDWGi
	4oZg6/Jf/oH34aJ53F14lwOEwK37YoTAZYk/WIeh6njxaYuAIEU6ChI9Tklu/Rlk
	xlZ2+zIwfcRrUVfBQQiMLC5UnLN2tTZxBqQ7zBKiiqd5PSPSCLU5N/YlZI7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796951880; x=1797038280; bh=FXKGfKjl16c+Ua968ykyOkQe2/x4C+VUCi1
	q3t9/Mw8=; b=KtyRC39UxqAGHERXfm4ZwP80HjyzTyivGZRcO9NFsKw1YulTkvi
	t9HSAOGmSqGr4F7zP7kN+uq4doQSDkdaRWrs5MwODh+hpWMdcrDvHTfH1CQwqvPi
	rfOrFLGRuROnKe0aZwOrs6WdEwsO6GISTIiwvi0cWyqqbHDp1a5iXY2Ma9kY54l7
	E8oJ44slCPuqD+LAmhUeJueioTpdwurdF6ne9kCOZAqQ3dTnF1jeP3sIg4g5Kv8N
	CUt0rdOSiqXD6SmjlyncBFpViG/AEtBvmhcDWeSZhytdTmCMutJBhnOYPGoeJvQc
	sq5hCfIKU0T5f7MKeCQketm48F3GQ1bMo5A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796951880; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PlF1QcycmnhMn5Mp6/rJ/Cscw3Pbio4ebfbeCP5SbSwnHar
	iIRLGFRBdM8f+hykuHN2C01jUD64imB9aapyaA7yfQ74sKGddJ001mFEdO2F+xdW
	8FEg+HujGomTyIGk2mzB+NgRwGe0Y7pODtHwrpXq3V2r/2U1w+3S/xclSPMvgnQb
	XqZpXumPfmlYiemFIgpciwyFfbuMsyTX/aH/WVvHCrzVT+cDMqyGUwC+c4yNPzO3
	zApsd16vxDRdRm6JUlFJs5AxRX8xs6GzBKhRJbdN8FTvi9evrMRqJ5o7E8D01VMb
	5AXvNkWuix9fTueE1ssnkWXRa9UuYuzQ7ES2zVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Jpt9lHCRap5iwnJSwVRJs0BsBlBAS6l7uQM/So9jYx0=:2A/xUy85SWV/B+BpAODwxoF8kDYw8uO70T+nLxyQ9W4=;
X-ME-Sender: <xms:SE8baygjGWmbMUMV9Ps3tCOpq87zvR-oEbn6Txo6oLs7GwQEAmdN-Q>
    <xme:SE8ba6CoWNHlHcZ34OZgQLlrYSld3xIDzPGR_Vy3F3PTkHCbcLzDkbU5TUkbcJo-P
    g23OSMZQ5yV1mF8tGTzZxVwy1FLs1Y5Lcs9vrzfKxfHPgTCKyr-bw>
X-ME-Received: <xmr:SE8ba_GZqWvM2MAnGJgKmefMDZ8ODKURCPKhTLru57eRIWw4I3SXjeV1tuVKRpb9-T5AqHA_EdHPlFJI8ulGzOEdqbUQRVn0CJpK>
X-ME-Proxy-Cause: dmFkZTEV6DHB4Ck/4fGM7fH5Upfqes1pMGhYkXF+ayJetn0V5GGb/3RkMTEKVz0HfXxiC8
    uYWT2HrWJ+Gwl1LDjns+pp6XGI8ulMBEqYMf6woJkF0VRSujAd+HNMWxB04O+tjUaLpWAC
    r1X9GeifLNF5qhfGplKsDuLvaVdlnwod5DgGpRJ5c4ERpEpP6kQxh1od78Fp6eXPHBfakk
    04dkSL4P4X5XCNUsNJjQd4dzGLk/drxdPc076jiwYMNYIdNbvKNN2rdV4AX+B1kGtC/jqu
    Ni0PoKb569MxYAycL7nJTWsUKUEOdFbFVAeIh9TNPhsdCUUTNIwsJgRBGGbo3kvhq1qSJL
    mSdprP+8cEicDnjYxHcokw631VhUF6wuVtnpeA/vFarOLh/skoRRf3wRu0+EHff+iSIPJB
    QLQXo14tsseS0WAPEngphMzw3gVrJc0MQejzWs3K/dCrqLMaYOzKg4RROWmsz79u4zXAEU
    kXYQK8NazHx0OgE9H4ftCRV45UJcfoAFe1tTGduqMO43GlbkMaSRu9arC/KC+SWswd1PxK
    a9TbXBPteKdmhoGpP7emXPZEw/a8bfEutQ3AQNxRt2wxgoddEgzIjPh6ZJ7d4lCRrexdlm
    2L5f1H6up+7gki/GgYxM4XxTTETRrXLl4A5tN/DFQSbjhycFfruztCk/9zXg
X-ME-Proxy: <xmx:SE8ba6If0fjGi0VJUnJEMRn05zkGAAo23HYg8bC11PaHJZV6Mf0FKw>
    <xmx:SE8ba7k5DyZ71Yo4cbclQ4bDhILuMdhlmHWNMGp22p_b38fLjIRr0g>
    <xmx:SE8ba6QXetUXflGtvhH2ckxeqhWMJ2gOOwDWUJS8ezjUhtCiqJtfsw>
    <xmx:SE8ba1J8VCHXWifpCmsg9bjuszlvyYJt0mg6GKG1CKVmp6mT2JvCNw>
    <xmx:SE8ba2k3BU5WdK3ALGSiAzOpKOVRkT6BpG5gsSXu8BVbaGCe1zSQs16N>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 20:18:00 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: nams1570 <amanganapathy@gmail.com>
Cc: git@vger.kernel.org,  ps@pks.im
Subject: Re: [PATCH 2/5] revision: report errors from reading refs for --all
 and friends
In-Reply-To: <20261209182341.50308-3-amanganapathy@gmail.com> (nams's message
	of "Wed, 9 Dec 2026 10:23:38 -0800")
References: <20261209182341.50308-1-amanganapathy@gmail.com>
	<20261209182341.50308-3-amanganapathy@gmail.com>
Date: Fri, 11 Dec 2026 10:17:59 +0900
Message-ID: <xmqqbj6shayg.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

nams1570 <amanganapathy@gmail.com> writes:

> +static int handle_refs(struct ref_store *refs,
> +		       struct rev_info *revs, unsigned flags,
> +		       int (*for_each)(struct ref_store *, refs_for_each_cb, void *))
>  {
>  	struct all_refs_cb cb;
>  
>  	if (!refs) {
>  		/* this could happen with uninitialized submodules */
> -		return;
> +		return 0;
>  	}
>  
>  	init_all_refs_cb(&cb, revs, flags);
> -	for_each(refs, handle_one_ref, &cb);
> +	return for_each(refs, handle_one_ref, &cb);
>  }
>  
>  static void handle_one_reflog_commit(struct object_id *oid, void *cb_data)
> @@ -2847,8 +2847,9 @@ static int handle_revision_pseudo_opt(struct rev_info *revs,
>  	 * register it in the list at the top of handle_revision_opt.
>  	 */
>  	if (!strcmp(arg, "--all")) {
> -		handle_refs(refs, revs, *flags, refs_for_each_ref);
> -		handle_refs(refs, revs, *flags, refs_head_ref);
> +		if (handle_refs(refs, revs, *flags, refs_for_each_ref) < 0 ||
> +		    handle_refs(refs, revs, *flags, refs_head_ref) < 0)
> +			return error(_("could not read references"));

OK, now we return a status code from handle_refs(), and the callers
better use it.

What is hard in reviewing this kind of patch is that a patch text does
not show what did *not* get touched.  The post context of this hunk ...

>  		if (!revs->single_worktree) {
>  			struct all_refs_cb cb;
>  

... continues like this.  Shouldn't we be checking the result of

			init_all_refs_cb(&cb, revs, *flags);
			other_head_refs(the_repository, handle_one_ref, &cb);
		}

the other_head_refs() call here for consistency?  We could declare it as
out of scope for this series, but it feels very much in the related
vicinity.
