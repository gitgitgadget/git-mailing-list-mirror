Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009702;
	b=hsAGDE33cTENHC0TS+/ObJQyp524kTzQ4ONONThzWRm5m7QCqJo2jccWNZ7qe1yuduhX
	 3uEiP1kXBsqdKDZfBijkS6qOd0ZhblcUtRkoj9DNShw6VrZXuP/e/Ygt73VKlOcg2fret
	 P8N667euyAkClFuFoyLt5X3j+0rhic+tmlomzpaoz+JqIdC/HdCtEO/92ElmIT0e0kh9a
	 W3ErxbDZr8wG+xBV2sukQPpTMJC7o7/6qtxfZV16CBDy5xrzI2SJxPExChPCBoe7YK5La
	 ApIvHDqNGqBZGTvLj/A0L3nX25fzox2AYVCy8Dh+JwNxI7726NwDUFnjsuubN5jHeKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009702;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=sMCa6FxVm/MwrKty0FSwGxAxaFs7ma2ga14hRBMhBIU=;
	b=FFGEtkF/JRwDUGF+GYX6aIpo08xy3PdDYghGs5KnSf7HL83IXLqKfSrcbgfgPn9MagZw
	 NXF7oRdS2Fa6t9RtHb+EGZitUPFKX0gre78AnBq87eUtOoJey4VQmfdp+MIPRHx6B768S
	 KlJV24XHHSm/DXZYW4G3ZdPJJ1ihSo0vWL+sAajLI/iTuDkSjx4j+cdUaK9edhfQVG+SC
	 RJ0LgVu1VRgIDnatPJHniX/1RpEQbnTym3X2wgBAINbXefgSkpPbZhf6A3s10oRLeyXs3
	 pIkT2Sr9SKnCdZ1R/BAtcWensd/vNHm+cXi8ExqZkw/RofbcCmIK6bIs6M/FDPnnqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iQARUxKs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tBTMAf6V;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA472606A336
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA472606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iQARUxKs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tBTMAf6V
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 242F3EC0302
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:08:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Wed, 23 Dec 2026 02:08:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798009701; x=1798096101; bh=sMCa6FxVm/
	MwrKty0FSwGxAxaFs7ma2ga14hRBMhBIU=; b=iQARUxKsmWV3BKMuqbM9onwtxk
	u0UPGN+Q1VfwypvxmFvFyKperu7fzZGqE8RMQJXpgdIRJikY0KmueNmcMhJci06r
	YoFkIFqpI2ODD2xUgOoJHvMsA1ACLVj/E3+EfEWwiPYHMZHvgVLbvF8OBY9rxFQw
	ult1Fb+CYpRNpiLPfw4Pmk7ba9Hoj4yDOjW3Ljnm42HSj4o8ZCxxMKBnZWIQfAfH
	bEFVsQxnzZiBwGC5I31Gtg6/fflTjo46XDgtfKvdf4ri3HR1kqR27fveDqXb4zcf
	fBnKoIjkaNM34Eg0ZNg9e4Xq2feHQYPZEQ0Pse4Gm0GbBdM/W9Fsb7+ZFiMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798009701; x=1798096101; bh=sMCa6FxVm/MwrKty0FSwGxAxaFs7ma2ga14
	hRBMhBIU=; b=tBTMAf6VWc2vXWQB6Km6tW4ksQrePCuOOpbaVJBiobSfH1xEDhj
	uRX8ac75Ywuto8hiQ812UBzXNwoY+0ZiVv3aPw0rt8n4MqWkwhF+CjHQAu/6ExCF
	msvIPWitYDNZ+8vtdrHIR2xa2kAUg6R9uMcI5fxkaZwo/64poG4Uo5Uji1tvaPYE
	YGlww8DSAtsPdip1bckdea8NNOjJywFIFW3i/JL3tyEf4p4Eev31NXcAVDFGJrS7
	Lht9n3FGGzhKP6MMwC29ei8w2YskwFvyymDlPR7l/0oM53jFbYFq8S29Zw5mpRWG
	68NenJap/xy7Z6PDeUpu3muDRcOtkoK0e0Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798009701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Rfs9qVdIaFvgctw2SMUKz2woOjivmpyt1rX9IE+AGiH99g5
	EH0dmRnJOBmg7Dd74O1z+BtmiEeIh72G/z8yZq2rSlzMJJSmc0E8KMBLpby4i21i
	KGju/duLLYErGRA7usHfjs2QnqiET5064x6bRwb90ek6nj5cQyAcj5kiobzHlbcs
	jsvFOlOAyZTJBCoht7dRNpah9oBFK6ioN/Y/TmdTqxczKrcNJdckJLFMiF2aa3ks
	RoPAYO8QTv616YCCTrvHPOPjDzetZcAq5AQVv27+94lsBkN87Yj/61A9z1+S7BO+
	D/mtxF1A4IDmjZzZWB78UOEPka2etQziV4AAdvA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:jKZ2KypE0gnEtRG1GgUBIvojY+0Kxr8Rx15XRgd5iK0=:tEeq/Yr6/BUJM0PMmBf2suGH7Y02RfC8z7N32iUjulo=;
X-ME-Sender: <xms:ZXMraz8m0AtQehZVBFQ-9Y8RMuRRjkuglxFds3AYRyOx12b3O59SfA>
    <xme:ZXMra-zdeXyCFYWUhfJxMbLf-aIXNmrFLZ05-b23G2eEjvaZJdrxNfbG0kz4-z3Nx
    bPC6AEb4nfDvkvUJxKW6qRv372FGZGnj93CCoW3iDp6SJYFufnvptk>
X-ME-Received: <xmr:ZXMra3NDYk7xgccXt_RRwymPw1lqFu042RyTUlouExuvdXs5GNVnEjG2yaPIqBIwVuIQKYC5CDoGM_Fo2qqlL9K9wdiZQwEVow>
X-ME-Proxy-Cause: dmFkZTFO1EgZ7TjcvH4tnnS4V4QHCJNcA6aFwx9OHEs3btn5Ki127TWubD5QDupcYVgUHt
    d+MIMaNyvZe+srsAI9Cyrq0fBgi1VERbxJh1MkHbFkmdOS/g70quXps4EfsrWWLJBvDA9S
    f6+3/Vzr7czEf4wdAlAiM5FrNa7E1DaDXRCg6G7+gJIvAY/G9echFS1WEfCjgLhmclUqKH
    r2hxJ4Oma9wjsYR8ofT2HwVanVAFMzWWdkE/4pQCTf0qrJhszWeRV7TKUjz56WbBecaz7L
    MxxAoWsCadOMvocZUtl4iYyITmypxNR0R1O8M8KE/lWsJPlxGtVcDY6f6QInUtmXco5hhk
    8C2h/vtyh0goAz28vmNOMNJ/vYKqRYFT4/Buo1h2/95sZK0D1Kc677vw/DT8xRQ4+3rBTg
    qYDxs6kAciAXhcxT+mtedzjvCfpAlgb2LtN+9ESlLExfKX0sACPDYvIp5F9MZ1R66vJD8A
    Vu+IKSuzLnqITh36pkZLVSrE2d3iE0ewtyD8NwrUHdKJ25rieQJZjPd6HtiT3x/83g9b1i
    6mApkC3GF9BrIXyB7Kfu4EAZSB6XHHCZ2FDkzTmCq+SN3M/4W3G6WGgqSFAFtAc3sf5c0L
    rEFLEbrTlMyBDQQ5Da4Un9f/kmgeXB21svDQzBM4FwHIKl6LPRxRr8OQLMnw
X-ME-Proxy: <xmx:ZXMra78nXQWXDT5UR-PW0Dx3rJx9USPGp3nossNVbD2x54-TCyhSdQ>
    <xmx:ZXMra84UsmiFNVJAFObIvlbEoNBJWj5LuE0v_1nVLM70gkApzotVyQ>
    <xmx:ZXMra57tI0WpjnCKqD8kD0n__Gi0YrJ4aSiAgELfe5R7FG79eAI5VA>
    <xmx:ZXMra9pwM0z09_Hw8Ej2M_qLwoiL8krsK2AQUGIuJKvinJAwdj_dFA>
    <xmx:ZXMra6rclCpcWSmJPaDFI0FgVOaBrfzF9VNWcZ0QM56h6YwUEXRq6CgF>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 02:08:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Phillip Wood <phillip.wood123@gmail.com>,  "D. Ben
 Knoble" <ben.knoble@gmail.com>,  Matt Hunter <m@lfurio.us>,  Kristoffer
 Haugsbakk <kristofferhaugsbakk@fastmail.com>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH v18 3/7] fetch: add remote.<name>.fetchRefmap
In-Reply-To: <c712f718e70633c768af752b83e7ead0207ea0c1.1797980386.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026
	22:59:42 +0000")
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
	<c712f718e70633c768af752b83e7ead0207ea0c1.1797980386.git.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 16:08:19 +0900
Message-ID: <xmqqbj6ch3to.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> +static void filter_prefetch_refmap(struct refspec *refmap)
> +{
> +	if (!prefetch)
> +		return;
>  
> -		free(old_dst);
> -	}
> +	for (int i = 0; i < refmap->nr; i++)
> +		if (refmap->items[i].dst && refmap->items[i].dst[0])
> +			move_dst_to_prefetch(&refmap->items[i]);
>  }

Unlike filter_prefetch_refspec(), filter_prefetch_refmap() leaves
refs/tags/ entries in place, so if a refmap includes refs/tags/* it
would map tags under refs/prefetch/.  At the same time, later in
get_ref_map() ...

>  static struct ref *get_ref_map(struct remote *remote,
> @@ -544,6 +558,12 @@ static struct ref *get_ref_map(struct remote *remote,
>  	struct ref *rm;
>  	struct ref *ref_map = NULL;
>  	struct ref **tail = &ref_map;
> +	/*
> +	 * The --refmap command line option, if given, takes precedence
> +	 * over remote.<name>.fetchRefmap.
> +	 */
> +	struct refspec *effective_refmap =
> +		refmap.nr ? &refmap : remote ? &remote->refmap : NULL;
>  
>  	/* opportunistically-updated references: */
>  	struct ref *orefs = NULL, **oref_tail = &orefs;
> @@ -554,6 +574,8 @@ static struct ref *get_ref_map(struct remote *remote,
>  	filter_prefetch_refspec(rs);
>  	if (remote)
>  		filter_prefetch_refspec(&remote->fetch);
> +	if (effective_refmap)
> +		filter_prefetch_refmap(effective_refmap);

... filter_prefetch_refspec() discards any item with !rs->items[i].dst,
so for a remote using destinationless fetch entries (such as the "cabal"
example with fetch = master and fetchRefmap) those entries are dropped
from remote->fetch before get_ref_map() loops over them.  It is a minor
limitation of --prefetch on such a config, and does not affect the
fetchUpstreams path added later.

> @@ -403,11 +412,17 @@ static int get_ref_states(const struct ref *remote_refs, struct ref_states *stat
>  	for (ref = fetch_map; ref; ref = ref->next) {
>  		if (refname_matches_negative_refspec_item(ref->name, &states->remote->fetch))
>  			string_list_append(&states->skipped, abbrev_branch(ref->name));
> -		else if (!ref->peer_ref || !refs_ref_exists(get_main_ref_store(the_repository), ref->peer_ref->name))
> +		else if (ref->peer_ref ?
> +			 !refs_ref_exists(get_main_ref_store(the_repository), ref->peer_ref->name) :
> +			 !stored_through_refmap(states->remote, ref->name))
>  			string_list_append(&states->new_refs, abbrev_branch(ref->name));
>  		else
>  			string_list_append(&states->tracked, abbrev_branch(ref->name));
>  	}
> +	for (const struct ref *rm = remote_refs; rm; rm = rm->next)
> +		if (stored_through_refmap(states->remote, rm->name) &&
> +		    !refname_matches_negative_refspec_item(rm->name, &states->remote->fetch))
> +			string_list_append(&states->tracked, abbrev_branch(rm->name));

This nicely handles the v17 feedback on online "git remote show".  Note
that if remote->fetch happens to contain a refspec with an explicit
non-local destination while fetchRefmap maps the same branch to an
existing remote-tracking ref, the earlier fetch_map loop puts the branch
in states->new_refs and this loop also puts it in states->tracked.

> +	repo_config_set_multivar(the_repository, key, NULL, NULL, CONFIG_FLAGS_MULTI_REPLACE);
> +	for (int i = 0; i < rs->nr; i++) {
> +		char *ptr;
> +
> +		strbuf_reset(&buf);
> +		strbuf_addstr(&buf, rs->items[i].raw);
> +		ptr = strstr(buf.buf, old_remote_context);
> +		if (ptr) {
> +			strbuf_splice(&buf,
> +				      ptr-buf.buf + strlen(":refs/remotes/"),
> +				      strlen(rename->old_name), rename->new_name,
> +				      strlen(rename->new_name));
> +		} else if (rs->items[i].dst && *rs->items[i].dst)
> +			warning(_("Not updating non-default fetch refspec\n"
> +				  "\t%s\n"
> +				  "\tPlease update the configuration manually if necessary."),
> +				buf.buf);

Style: if you need braces on one arm of if/else if/else cascade, use
braces on all of them.

The "else if" condition handles refspec items without destination
cleanly.  When called for fetchRefmap, the message still says "fetch
refspec", which may or may not annoy users, but we can address it in a
separate follow-up topic after the dust settles.
