Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598344;
	b=goAD31Xv0QUHlq+gNqMWocD2njEode2PsFQ5KQ3ICn5ekZ+eqV9UAMqKrWhXbbEWKRz/
	 sAGIcFRZBjLXEoezvNX+NOV05lFoEFAwoOqjPH6ojrAuiDI+aiGi/te0Z2CeSiKHgflTM
	 cTubW+YDZtcEQpZHbvACcIIODu741IYGslaHyJ2I/OPkyaWvYseP2hthjNiloLAzK6Vke
	 xBeo1BNpGnV7gIkY6JHbN+/N7yFZ2VAh+hN2mJH//t9m3Y9tTxSSyLTAL1y1V+J/z+TAd
	 CDKoxKTtG8hoTV7rkiUD3OGCTE7HRJKb0cFEjD3zw/E2oQBHjJhl37sIfe6SMmqnaMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598344;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5OWC/Agz/5OCLD2OmzRl/oQOyOr53URdt6Fz8mjoiBU=;
	b=yq6p+1qbxW4MSaW4jywKef4drWeJ8pxRbri78XXjViMftNQKDPxLHG8nlvI7ZB/YOOYJ
	 KnCx13fN1SiLtERAvMnZ775NmmpxM5s3QIKvmnNBpnUchkGmTotURm8WXy5l59ITS4xeX
	 ULHqPHkoRWiAs6zvMvUJSO780+t8uSFeAuF7Y73iVQ+hRKoV+MT/F2xRXcry9nQKaUOnl
	 bZEHkfM+n7FifqNiOvgUnexLuVeTMclOLYnY/SBWiYxS9y5qgb2+aEGmceF2ZLGoG9la8
	 DAQ/VB06lCM/LMIM4SYcZXLSpKpp0hpjP19bm7xeAqRn5SM7ZErxiDoYecFswMYV17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mIqqzEMt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jx0PBmaT;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A7560A382F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A7560A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mIqqzEMt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jx0PBmaT
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9AC11140014C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:43 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:05:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598343; x=1796684743; bh=5OWC/Agz/5
	OCLD2OmzRl/oQOyOr53URdt6Fz8mjoiBU=; b=mIqqzEMta4m2f7sABJ/m61GVla
	wWtOLT2t92Ppjs1KIPqr74hiSZy5jrDacf8V2kA8cTcSO8JAq6LYZ/MHIeT/KG97
	/QCZoLkoCaLvaB0N2cbHZUzhNltU5xms69q+U1nIDAWSVXZ9dTP+NykiESJDK5E2
	mS5mbULi3hpra9+cDe5aNWGyYtmPxPGT0qLVwuVzvT5BlDQtRxb7L3JXsrOdk1CC
	y2MmvRToagyaE4AE7/rcPJfYL2oIDekQmAbTrj6uaes5QP1rRakVjI6/Z6VxL5jW
	2gIoBIpWajnFLFMmv9zyMllRCIpXi+7vnkxFgB6449wDqeSCP2Q7l9IBWKFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598343; x=1796684743; bh=5OWC/Agz/5OCLD2OmzRl/oQOyOr53URdt6F
	z8mjoiBU=; b=jx0PBmaTD9rhy8XGTQqQ1uwhmTQiH42Mx07qz7Y0Db3iOxAF2RA
	y1zXJExiZNeokuZVYK9aRGD+mkUlI6dv/QhyabwnAwey08egmk9ci+EeueEqeL9V
	ow98Wq4MeHgCg0OXWBf13z6uGlrExcpqGkMS3/RwHOOpP66DrfTOGa/a6JHWIVbq
	FOEh5/yWmk30e37d5trzsyBSNm/132pAoJQIUrKUkV1gC82Y18qgcmsTf638bbyF
	o0NtghnRxUBdIjASgE8JaK3++wcJx2ZfrO+o4yLN/k+GdELHmGyfQnUFeC2uyjQr
	1uVulIA2R5VQotWf8W0f5AN5WgF0YtnzUoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598343; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ONMf9fFXikEtgiAY4rfXuoOIiwhuYipMv2Mx3nBZrVNiiiU
	GusVjXrxaEP6XP7eIvjQgkMgVP8ebdNbqLHfKdIB/Gbv/kzdqdQPVG2wcujz+013
	XVSNcZ9+asJF+EWHvl4pLSdcEeyJdFX44wUYf15nXpBScDQQRwc8ItTkkSIeuV+Z
	Yw8oV14crTmFxGXK8evSk869ET5Bj1OIVDcNmF3nN8gYuYSpcDcral3jNAuMc7+X
	DYV+XzaTWP4+IcYbo38Hou1OHElmI+mbD5XU2vjglXSzDo5aWIPK7sqpqs5S2bLH
	vUFGN+CctZStgKwBJBgQRWNGBW8OdrTUnTCRZoA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:e+0PKDoSmxbCXI3k0ougRAvhrAxvf52ZfxyWfIKv+3w=:qkjC6jvK6Aw7wWya+B5+Lr+p8CfJ4hdDlVGpki8rUbQ=;
X-ME-Sender: <xms:R-oVaz6dy-GZXj4pb_mzF2YLlToVMuOoy2ligH-pg4fW_pIhSPhhdQ>
    <xme:R-oVa_5nTi-5hlwGCrbgEaKoM_Vo70TXvcu56Ky209Rh9xZRK_sZcBNd6q-V5t-PL
    bvPpok4cFvxl8y6h10fzx6sGFe0RD7FiOgicqV8eM8NrDUhPEFRFw>
X-ME-Received: <xmr:R-oVa_eI4iXbUZWGK5q_b1OUzjFfHVUNaHEiJufOH03MogBoULEkUJi6wn4qzNRcX4jfEj2gvo2DfQN--cGA2F5Q3oNSRB-eGhQx>
X-ME-Proxy-Cause: dmFkZTFhvxj6EWZ4Rza0GdhVZ4mTgRKklQExjvfjdYnBYDTf3bkQHNIt9lx45ux95iRduM
    yr+uMAKldtEjhvRSza7QogviN8//qPyyunizHnCO+Y6M99E0/JUmwAZTZw+FPOnUIsYAEp
    1QQCkKjZl59glYfo+b7TZhrWdSm+BSiY1rOOekD5BLmYv2RDlMNMtWYUxj4CbaP6itOHKf
    HZr3SCGae+B8LjD/x2XjADmuiJgY7Oq8RrOnu1WGMnRsBahJu3aizegnB/7lkppRJwnj+P
    TmNBx04a84NwVOrK3Ll6+s/f9/rG6X5K2HL0+6htbBg9vck5MfmQE7EgIJVLJT2GwPEXFb
    3oLRH0sJpn1aBilfpVPj/P2q08E7YHWP97iVdOOHI2NbCGYorU0kK/HO+kAuGr4Rq6EZCM
    wQAjAjhL/FwfjHL5xeOPYUDvDGbIrTJ1QuP9tJrMSfjdfatMC9daGmQ/fbespeYehNYHON
    1kJC6cdZGop9EPy94YuZSObhJcnXxH63tk9KC5MDDksVfV0qPGxovPj72RN6WkdNR8eDC3
    hR5hdRp+HFrViBX1ex+dn/J+d408V99KQOFx7gYEOUZ/Jpi9LFbfU6HfYyRm+54DI54/GA
    q+DPYYCcpRTB2dCjjbJFyPHXy+Y4arEd3P0v6U0Rf1mfvWHVIdh8gxz9SEzg
X-ME-Proxy: <xmx:R-oVazBJVvfpRy06xEYcYPeVkxuWJyJjCLkAPJ-n9ogRgquru1yu2Q>
    <xmx:R-oVay9__5qN2AjduerwtJ-9Hi6sjUxgwKTOxZUmTzID7XOobjGS6Q>
    <xmx:R-oVa-Ku99qxc39MhoeEV3893X2ghuCvRXyzM-iKq7dSNT0fuV1qdA>
    <xmx:R-oVa7iV135PmMMoeAOcKPM3yx4j6b96y_SdHsQ8HIXaYzFnBshDmQ>
    <xmx:R-oVa0RN1yt8JOcRk5TTqTktqKRHGn4Fimc-E2RgyX0QuQ-rJmgaTnYM>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:43 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 1/4] refs/reftable: don't write new table on dry-run
 expire
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-1-17b2d6dd4867@pks.im>
	(Patrick Steinhardt's message of "Wed, 02 Dec 2026 09:45:48 +0100")
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
	<20261202-pks-reflog-expire-performance-v2-1-17b2d6dd4867@pks.im>
Date: Mon, 07 Dec 2026 08:05:42 +0900
Message-ID: <xmqqse0adn7d.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> But even though the expectation is that the on-disk state won't change,
> the reftable backend still ends up writing a new reftable to disk that
> contains the changes. That table won't get committed of course, and we
> unlink it again via `reftable_addition_destroy()`. But it is of course
> rather pointless to write the data to disk only to unlink it again.

Clarifying that reftable_addition_destroy() unlinks the temporary table
makes it clear right away that this is purely a performance fix.  Good.

> diff --git a/refs/reftable-backend.c b/refs/reftable-backend.c
> index 3ba6a9ac0db..4216a18684d 100644
> --- a/refs/reftable-backend.c
> +++ b/refs/reftable-backend.c
> @@ -2706,6 +2706,11 @@ static int reftable_be_reflog_expire(struct ref_store *ref_store,
>  	if (flags & EXPIRE_REFLOGS_UPDATE_REF && last_hash && !is_null_oid(&oid))
>  		oidread(&arg.update_oid, last_hash, ref_store->repo->hash_algo);
>  
> +	if ((flags & EXPIRE_REFLOGS_DRY_RUN)) {

You do not need the inner pair of parentheses.  Maybe not worth a
reroll, but those who will be reading the resulting file (though not
those reading "git log -p" output) will be puzzled as to why you need
the extra pair here.

> +		ret = 0;
> +		goto done;
> +	}
> +

The loop right before this hunk has already evaluated should_prune_fn()
on every entry (printing the verbose dry-run output when requested), and
reftable_stack_addition_new() at the top of the function has already
populated 'add'.  

Jumping straight to 'done' skips reftable_addition_add() and avoids
writing a throwaway table to disk, while the 'done' path still runs
cleanup_fn() (guarded by 'if (add)') and releases the stack lock via
reftable_addition_destroy(add).

>  	arg.refs = refs;
>  	arg.records = rewritten;
>  	arg.len = logs_nr;
> @@ -2720,8 +2725,7 @@ static int reftable_be_reflog_expire(struct ref_store *ref_store,
>  	 * Future improvement: we could skip writing records that were
>  	 * not changed.
>  	 */
> -	if (!(flags & EXPIRE_REFLOGS_DRY_RUN))
> -		ret = reftable_addition_commit(add);
> +	ret = reftable_addition_commit(add);

Those who are reading "git log -p" output would understand why the extra
inner pair of parentheses is there in the new code we saw above, because
they can tell that it was copied from here ;-).
