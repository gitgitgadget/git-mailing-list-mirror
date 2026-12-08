Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720038;
	b=XCBFXVv5LtVyLCPotk7/6EHCf9UIxz/KmxMQCPANVJFp/dvcXfVJcrnBLZAECZE6njlR
	 9aDZZo23qq6Dp+Wio6Vua31qsD6HyQ9SpRPAqRjG0ovdIGT0Q0GY5oRtBXEOHzTF/d0Pn
	 0+u9YGAcV19bJixkuKg/bF60s3mi2R21xFhDCh3lzTKUqqAdbvbDHpeox147gJimlVvMN
	 d4+jY8eSG+7c6dlrtrCoLHYmxHZDaYGREzdavEkJ4Kr1YFoG2GSauPYFKT0CHVrC9yFhg
	 /4OasGd5aROu/R63wt5UGza7ntckFpyuolCw7QTky7bYVBrpyCJZZxpAInPR24pmvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720038;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Ed5TBuaOgOKKiQ3WFPSMxNtJiAjyfYeBuq+Kprr9WPE=;
	b=KisFJHad1mnBtaFq6sy5YrFjsR25PFX/C53iCd1zba/zidW61heaGDjXGym2FO8LDAkl
	 OGx0logz6cqDEMjr3rA9IlozWQYuqxBm5o+bAqD9/vOVEv35PSYtHpZlUQZqaDFL1lnRE
	 24l66toxp0eKK6nTPM+EnsIy5NM9Vp5Jbtzct7Cn/ZZ47GzIKRD6XQsnUgAaBu237tv+H
	 FfxCtZ1Lj+2ZcpT6RnAa/opzzPK6SCP9J+BBH/CyKAYmlIcrZ9VdHIl9VhglRdXieGKM/
	 0uTpw2I+wBrvE8wb1v5ww4ts5Eb0kml6kgBjDfWg6OSTDyneW6J0CuF7murt81uURPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=C8iPs4U0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XFwO9LPf;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B83606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 08:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B83606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=C8iPs4U0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XFwO9LPf
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 04A207A0338
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 03:53:56 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 03:53:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796720036; x=1796806436; bh=Ed5TBuaOgO
	KKiQ3WFPSMxNtJiAjyfYeBuq+Kprr9WPE=; b=C8iPs4U06pM8mSE3BdT1Yvs8Zk
	ZkNn+May7iPE1V+OalGOP9HjpjX3JH9y0PjL2JL7vB0YjC5lLCXj2ciSXusxC9eR
	s/zFXhisuElA3cn1jaASsLwOJh+CAommQJMItU52GVODl82Em353gY9315/lLxAx
	BS69+bAByR0lzzHUZev0RO1dqPQjTFmyi6fzmOKTAFrRuvkkDz86S28gif0Kkm95
	bGGrDyf3PZt4KzbjjY57oRunOnzJaSLAl9hkVjbUXf9TgcVB6mYizvXF+FbMbLTA
	tH2B3ztc8w34QFSw/LNgTjk+JwKZfjMauUWsGZV1ukt8O2LgyR38zFUIgjxA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796720036; x=1796806436; bh=Ed5TBuaOgOKKiQ3WFPSMxNtJiAjyfYeBuq+
	Kprr9WPE=; b=XFwO9LPf4Q4LzMJXsiqfDmy7nkGCPUhYXcUBSiqG8Oph4tj4At9
	wltonFeiv9mMDlZfV0Uvan/kvG5hF8TF7lPMdxrt9ewyGBmU8DSEwqlQYldZTAZG
	+1BkgGLfct+PJHRk+wtFOKENUZT6wIMhQ09BUOO7mvl5cv0le9a0Vmcu6QY05LYm
	cdVWrrsXjpUQJbRdgEbdrurCPHjPOqQGsOpxY9gXaZrNh5SzIfmjFs9O2oaVPceU
	l7T1rGi2uOE+7QUImEIZpF+UpbAD37Uvco4UzbVn/IiGYNtc7lKqoVaZUSVQdXBA
	/cvBRUzh8YAUf9P9jFjpWKsoSAN6xyxqfNQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796720036; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:g+RN0YqlUVtwpXfB94PPuw4XdYS0Xu+TSDgj3ARg9Cawq1R
	DdCZPA2aNPvGvrERMOT1vG76Ksm6PTlBbWIJ7w4dP2vhjW+yRZRQ8i4BhNYpSogF
	AxOV9IcbTzxCIQSNxoj1i0Y7/8NlkvVYoqCm0XTikej1Qbs/LiXn2eIVnD/ITd72
	vTvL9qQZks/idhekq8tcVXQxwP4rhLyhLUW/XlKYqXjNkDS3e5/Ss1395StdSlUP
	GKP9+fto3vjLAMekGibJD4LFj4DAQpOpVvL+1+41Wqw9h30kR4L69mlJjTsKJFOz
	91rU1Kg9KzHb4QLUOyzaEf9e3vUwXym5HXmAGbA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:buqDt1Xuv5rBNjuH0s1FwLzmtdlWnUlCvDXWkGoioq0=:tLLme0f+sw7nRfXNlWhivj0dVBcFDDSmmhcKGLf32p4=;
X-ME-Sender: <xms:pMUXaxO4fDyq2bPKEXMSgg0LtKVnaXgN2t0mO1F2rkBsRQCRoNygWQ>
    <xme:pMUXazBtaIhA2jYa-tJvYBzOdG4s716HLXGwt2z5ubEIyvAKyLbxUu12tROG8pmZ5
    V1Gbi234Hk1fLF_FlbbFPqYhUVYPq2We5vTQekUKBvSwh7_0CgifuE>
X-ME-Received: <xmr:pMUXa2dbXML7o9pqhRXMCXsdz7GtHBXfxx-R9yZMA8vJ9WgUilMAWfHkASqW_5mpQ0u6Jc5tuyavt277MH20YfwWa8CPTwgXSQ9X>
X-ME-Proxy-Cause: dmFkZTGO/1LzuEywdiacPOn+l5aJO+HJkK8H0Ou4eLt2G7hHCWp1i0gLFeU/yLzeFEy4Uk
    IFeTcriJyECYXMQuMy7DSM9JuaURX1ALsgAo+G+kfPXdeA7n+cNbQLLtkqiHitEHtSGuU4
    uECFBg+K/zSjAQtwNCwyM2wFgy6wcH+ncfwYFFIVzhdrN1gL5OyH9i9WX9Q853NehERUSr
    B0RyK7gtxWMZacO11Qk4ck0iyd4/P2+gAWTeDKeT5uFnk0Uoz64Sr9+WAq2V088MiEq7B1
    0Hg+E6Fwu0qSVpe1E2dBXhgpyANV1xd4Kl4TeHnakTGqHU+CaRnksRfLcVyg+j3QZbhxYH
    XRkjksLLH9nKzgRHXwE1Z8dbBzO4D5e19F4HXC+xLJr39FnJBUPSl4ybGsUlhDobvYrzW4
    EIKykm+v3e209zDGclGOKaumhgKMAjfgvrgKVqXsQz+94vClKueLlHdyT+eroJGGuFLSWf
    ukAY5YWngtvexc5x59dErdXPbEmhjwhrytMPZYKJXQmIM5GIQMs8yeH+mhq+zAt/dgQqdi
    mpmo8SpY9wsOxb/T8Tt4OZkgrLDKk1IZ6V6woDnFJ77uRjaeijCR00/TOGB/CP2VeQzF7i
    vbyfZR5RBJdChuNYo/BqpL3nbY4yjoqqivpAf45WfOyCnGaEsEpogJFsGYdQ
X-ME-Proxy: <xmx:pMUXa6OSTsWedQHme1ztuFZ8-s-QyvlNqLSYbpDVV1Ac8an0YyCgHw>
    <xmx:pMUXa-JvtUpCouujT2uAKCkcfidgPxAtu5XroaVbZ_BmSqfERwCzLA>
    <xmx:pMUXayKt1dIMr42SSkk8UQHaeE3QHwFGSBTPT6xwuy3c_2tNMUYM6Q>
    <xmx:pMUXaw6Uoljk3mfV1KA1Bcu14ggQvdkr9QcH7Yrcu9pKynxEkkYk1A>
    <xmx:pMUXa52O0RIS-_DK9hXbJjBrxK4Xwpf6fPkiQG-NoxDRpc5cKbadW-zT>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 03:53:56 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH 1/7] repack: do not filter non-promisor pack with
 --drop-filtered
In-Reply-To: <817654ef5948f8f42fe2e4e7259c59a6887ee29f.1796672422.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Mon, 07 Dec 2026 19:40:16
	+0000")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<817654ef5948f8f42fe2e4e7259c59a6887ee29f.1796672422.git.gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 17:53:54 +0900
Message-ID: <xmqqjylkxie5.fsf@gitster.g>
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

"Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Ravi Mistry <rmistry@google.com>
>
> Since 0c4142a25b (builtin/repack: actually drop filtered promisor blobs,
> 2026-08-14), "git repack --drop-filtered -a --filter=..." drops matching
> promisor blobs when repacking promisor packs and skips writing a
> separate filtered pack. However, it still passes --filter=<spec> to the
> main pack-objects invocation that repacks locally created objects.
>
> Because no separate filtered pack is written and old packs are deleted,
> any locally created packed blob that matches the filter and is not in
> the index is omitted from the new pack and permanently lost.

My reading hiccupped at "is not in the index" but the mechanics that
objects referred to by the index is preserved is because they are not
affected by --filter=<spec> and in handle_revision_pseudo_opt() that is
fairly early in the process before we start traversing the reachability
tag.  Some objects in the index may have come from a promisor, but a
later list_object_filter__filter_object() call would then smudge them
not to call show_object() with, so non-promisor objects that are
registered to the index are protected.  Is that how it works?

> Stop passing --filter=<spec> to the main pack-objects invocation when
> --drop-filtered is active so only promisor blobs are filtered out, and
> add a regression test for a historical packed local blob.

OK.  builtin/repack.c still enumerates the objects to drop using the
list_object_filter created from --filter so not passing it to the
underlying pack-objects does not mean we disable the filtering
altogether, I hope ;-).

> diff --git a/builtin/repack.c b/builtin/repack.c
> index 71b3e9f56d..6c089c6faf 100644
> --- a/builtin/repack.c
> +++ b/builtin/repack.c
> @@ -560,7 +560,13 @@ int cmd_repack(int argc,
>  		strvec_push(&cmd.args, "--incremental");
>  	}
>  
> -	if (po_args.filter_options.choice)
> +	/*
> +	 * With --drop-filtered, filtering applies only to promisor objects
> +	 * handled in repack_promisor_objects(). Do not pass --filter to the
> +	 * main pack-objects invocation, which repacks locally created
> +	 * non-promisor objects that cannot be re-fetched from the remote.
> +	 */
> +	if (po_args.filter_options.choice && !drop_filtered)
>  		strvec_pushf(&cmd.args, "--filter=%s",
>  			     expand_list_objects_filter_spec(&po_args.filter_options));
>  	else if (filter_to)

Skipping --filter=... here when drop_filtered is active leaves locally
created objects untouched in the main pack.

Given the error message that is triggered when the "else if (filter_to)"
branch is taken, it would have been more logical to write this part like
this:

	if (po_args.filter_options.choice) {
		if (!drop_filtered)
			strvec_pushf(...);
	} else if (filter_to) {
		die(... --filter-to and --filter are incompatible...);
	}

but it would force the strvec_pushf() to be overly deeply indented, and
is not necessary with the code after this patch, because the check done
by die_for_incompatible_opt2() near the start of cmd_repack() rejects
'--filter-to' whenever '--drop-filtered' is given, so what was posted is
probably better than the "more logical" alternative above.

It still feels a bit brittle, though.

Thanks.
