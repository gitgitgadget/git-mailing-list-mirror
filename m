Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721816;
	b=uC3Lff7gD99b7K42sPwY5OUWxnP/yRs7eEfl7sGoxHjpOW86u+NzSvQ2oddIOnnU6YjV
	 lU5EgE3x/nXPzJ0+BNfs4SJPYLJ55l5YbbYBLF2SUytfoUYLHnXdrXtuyrqJzSwhOEMvX
	 R9WOxSFLisrN9rsDM0ES7p7dAderd5hmujhcsrhIqnNo1v9+Kub9wzauys38tRV7MrvLD
	 6p/NiYzxl/219keqoCnHYLcApgiwFgL+ZCAOR+ZE4/v/j/hFTbdFKlgFeSkIuJGmN0sKV
	 wfzw7+mlIkI0aLhK1ifcnAJFRNVXOtAmeyPf7Tsv2WAyCjBeFZqOXVXCigAv/8sw+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721816;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Mc/Eee5aYmF8pNNV74mP02cCxHUQBW8LzdrY33cC8M8=;
	b=FROR7urSCDYhJZfXc6SNCEUlTbUomNlrRyENx8j7MkRdlKiZXr9J07jhNrTZPzMN3XoM
	 1hkunGbLuSZBkEWjBZ1JtfiqGSqSQQnBg1vdRKSlv3V/22yOrUghtj5UoNT54lqcSTow4
	 9pYxjQhqNdKcUSEzOqe3rrevf5UPLndkKkS4fO+Ev4rmYTElzNFTEN8Vz3gQT5axQ4IG/
	 VfJVI5e6PsueyrfXusL5O1zmJUUFNnNNY6aOMf0TPoxxSu3eAU0VjbkBKFB/RWH+dY157
	 3F/jn6KIJM488y74QlyXhJh0/GHKflL/xHetdpAOT/dGv5ZTaK47PDP9bVC4tOatIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=WWTdedLa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1ByDSFAh;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0930606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0930606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=WWTdedLa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1ByDSFAh
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DBA647A00CA
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 04:23:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Tue, 08 Dec 2026 04:23:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796721814;
	 x=1796808214; bh=Mc/Eee5aYmF8pNNV74mP02cCxHUQBW8LzdrY33cC8M8=; b=
	WWTdedLa43x+P+W2uhOCSkc/37LTKLSD31rmBQ2CLBAoiVh9bwGNzktjHfEeairK
	XJ/Wfif1z8QePvER/DgkqETKm9PCEuajOGx6dv3ywHRmXBmIJD/rREkyQYwTyuT0
	mKe+4sLej0oPxcAHmg+t5GVqPrSIyz5biCH9JMc30lBGbNfVcykq6oR3XUjd3+QO
	LxQuKlvKwp94NRDKvmZhFK2yz7KzpPK27Z9fugpxby5fa6cDf+n80EtPpVkIUlHZ
	Fv1ALy3pZiPOQveoo9hzas7CAYBokS94ig5NfiQNjoksq5dOaebjqgd9WW+iwbkP
	8ET24BUIoTleENQgkogRhg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796721814; x=
	1796808214; bh=Mc/Eee5aYmF8pNNV74mP02cCxHUQBW8LzdrY33cC8M8=; b=1
	ByDSFAh+qTQ7I+2V5975n7aqoWPZ7FAK28lMM3AMGGowo5WDPxVnX72UMWL2JNCp
	9eU7lUCr4VHSoqfdBFGwk45k+VstIF4+ry+GZzLZpXEOX42vn4u7CwmmfaBg/EGT
	VFonUN/Q8R2LbknVlCvFRsD2EL46ZBHW4Js9eBjd9iYjN8kvVdZbP468GQzTXS0a
	RgG9fqBunS2UyjYwPpZssrJ3QtBvfycpKU0Q4OGIzwtlKtLiSfSZt/+MOTzKjMzw
	PfUCeclTtZRKCehac7gbPhE8GwI+fBFXjEerVVfMbgDeYls0diZBVYjN4uu7s8QG
	BlhrlrKOnxZf222YME63A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796721814; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:S4ZXWSGwkoM7cQdFa5WlN+V31GH2n3R8l0Pia7V/Dg94vzG
	mVCiMVjYcf8Fj5IQGK45Z+LZOJu+MhnatyIq5zphX2DOdGkMBeAtSDtrSNdTrQ8f
	pKn8VckZZK+UYI5DbbX94bLiyQsVvkF7dxde0htneIatk8DSe6Jv0X9tah58v1HT
	J/mZoPGwMehFP3hqqBwdq2HBTYopw7aas/2twhwXjkzHHO2lIWTGbC1fYHNhhMA3
	qsA/ETYCxZjP6tDlTVynDW5ESF2GZuWihSdKk06O3tUXwPZ33cyGbU0PoQ/itvyA
	o8XIx8mD4Ay3u5DojEYe/UfWaOkXtxI1Jjs5DTA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9U4dw9/c8d8PRfj7qX619mnScBv8Vr3IJkFHvZ+EoEo=:x4E9UhVSVPuPiAKJTHoYhAfHVf6xgtHQqAzeFzRKO2E=;
X-ME-Sender: <xms:lswXayY32NvAcB0FMDnFW8U_Qc9msYTua9sLxYKlNRYrxWko9LfFsA>
    <xme:lswXa4qnIdxLt8hCA63uICFJIhxY0JDpiRcJ7_IhXlkrQMfncuGXZbgclkLB7sH79
    VaERthzUk1HmOfLbVbPeYTrNT0X_4UDMsrHW-ZY7gFkdJWTX78hIw>
X-ME-Received: <xmr:lswXa2bV3P7P1FszjSVMpiH6LSLv2UN7Lxc0G3YJTL_MLYM7yKflMA>
X-ME-Proxy-Cause: dmFkZTGaP6iyiXtZeyV2VKaiaDqo4zUOxdO2EIc3hIrnUrCETKxXqxZbiJvZPsu8GXzSFW
    gMEPwJJd+yYiqGgIvdQ5JXG6VRHdsGu6KMDECrz9qNVwhaYhwxzel/vV+ytC766qN/jqr1
    RGRmrJs6h8rhtbU2Or1stXb611spnpnYf2QfXy84g3a06+VHbVZox1vg6GxO6lSFGNF1vi
    u379cm0/xcs1SMbCDVP8S0oPjWwuuYtBJXuVMBdfNdVJXYREsOYh46LcrPTuftgJMdVCpQ
    4K2ROcbutVYe/shE1Dxpfub2Pq8oFqjtdm/gGT6GswXW0tWP/u8RbR9Y//cSMEs46Nehje
    185EQ4ywYqIX2+21VMvIYyYKUeXNGtYCsAD4hubNQewQUshUrMSUn8Ec917/5CBHuZzvqh
    UvUs4PBGt+wW1ZqXNERPk7Cy7/Wf4agZd8Gc0funZMSHBEGKR+M3YLRO+iad8u5W+QoVTb
    v/AE8rUltA2G3Po52/OUzUQnAxJE6lGms88e6MCWugMvL0/xyD3l8x3UBOqVBAF8u3N4Gy
    nao73PDoS/o9Ll3ZO5c9DM7iOlLBYA/vG9SQboYSfKcf5Bp5rd8Lszufmvc731hPOkvejZ
    ap3pTqECS1mt1KGaHGxI27LSyJg9N02LAJeKolmdDJxYg5+ki0vuF103jaWA
X-ME-Proxy: <xmx:lswXawT8KYSlCbcz_S7xx9kU7g0n9t_puHpFmIm0US-HHOze947Qfg>
    <xmx:lswXa95mjdT44pNLiwxau_4cyw1N7Kbah35uQxoVuGROxbchvdy35A>
    <xmx:lswXa1xKG1GWKsZzOrG2w3LevnNdFYyhPdJ04aEf2_Sgaf3y1bOqsw>
    <xmx:lswXa8QRbMXab_2Ak-0vez0xwUb2aQg--LV-hsGowvixpUH71o2ppA>
    <xmx:lswXa5Qs1Zai-zZ8HSWMe-jByuexGE_p6ZuYtEfZuWgSjq6BZurPeURB>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 04:23:33 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id fe312b88 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 09:23:31 +0000 (UTC)
Date: Tue, 8 Dec 2026 10:23:26 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Andrei =?utf-8?B?yJhvdmE=?= <andreisva2023@gmail.com>
Cc: gitster@pobox.com, git@vger.kernel.org
Subject: Re: [PATCH v2] builtin/clone: fix --revision when remote / local
 hash algos differ
Message-ID: <axfMjt95yQ6TIblO@pks.im>
References: <87mrr486sg.fsf@gmail.com>
 <87a4n3ufqw.fsf@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87a4n3ufqw.fsf@gmail.com>

On Thu, Nov 19, 2026 at 09:00:52PM -0700, Andrei Șova wrote:
> Under protocol v2, "git clone --revision" fails with "fatal: Remote
> revision ... not found in upstream origin" when it is passed a valid
> commit hash with an algorithm that does not match the default
> algorithm (under protocol v1, this error message is: "fatal: couldn't
> find remote ref ..."). However, the hash points to a valid commit object
> on the remote.

What do you mean with "default algorithm" in this case? Do you our
legacy default of SHA1 or the default configured by the user via e.g.
"init.defaultObjectFormat", or something else?

> The refspec item is created before the destination repository's hash
> algorithm is set up, so when cloning repositories using a different
> object format parse_refspec incorrectly parses the hash.

Okay, so specifying SHA256 wouldn't work in that case.

> Delay the initialization of the refspec item until after we have
> gathered the remote repository's hash algorithm, so that it parses
> correctly under the expected algorithm. Consequently, leave the prefix
> list empty when --revision is used to get all the advertised refs.

Hmm, that's of course rather unfortunate as it can cause the remote side
to enumerate a ton of references that are irrelevant to us. That's not
really much of a deal when there's only a handful of refs, but it is
expensive when there's millions of those.

> diff --git a/builtin/clone.c b/builtin/clone.c
> index 4b9929b980..07a4c2db98 100644
> --- a/builtin/clone.c
> +++ b/builtin/clone.c
> @@ -485,7 +485,8 @@ static struct ref *find_remote_branch(const struct ref *refs, const char *branch
>  
>  static struct ref *wanted_peer_refs(struct clone_opts *opts,
>  				    const struct ref *refs,
> -				    struct refspec *refspec)
> +				    struct refspec *refspec,
> +				    int rev_refspec_idx)
>  {
>  	struct ref *local_refs = NULL;
>  	struct ref **tail = &local_refs;
> @@ -506,7 +507,7 @@ static struct ref *wanted_peer_refs(struct clone_opts *opts,
>  	}
>  
>  	for (size_t i = 0; i < refspec->nr; i++)
> -		get_fetch_map(refs, &refspec->items[i], &tail, 0);
> +		get_fetch_map(refs, &refspec->items[i], &tail, i == rev_refspec_idx);
>  
>  	free_one_ref(to_free);

It's quite ugly that we're comparing the signed index with the unsigned
loop counter. I'd also claim that an unsuspecting reader will have no
clue what the new parameter is supposed to do.

> @@ -1478,24 +1480,24 @@ int cmd_clone(int argc,
>  	if (transport->smart_options && !deepen && !filter_options.choice)
>  		transport->smart_options->check_self_contained_and_connected = 1;
>  
> +	if ((option_tags || option_branch) && !option_rev)
> +		/*
> +		 * Add tags refspec when user asked for tags (implicitly) or
> +		 * specified --branch, whose argument might be a tag.
> +		 */
> +		refspec_append(&remote->fetch, TAG_REFSPEC);

That comment needs an update to mention why we skip this in the case
of `!option_rev`.

> +	if (!option_rev)
> +		refspec_ref_prefixes(&remote->fetch,
> +				     &transport_ls_refs_options.ref_prefixes);
> +
>  	if (option_rev) {
>  		option_tags = 0;

Curious that we unset `option_tags`, but not `option_branch`. Both of
those are incompatible with "--revision=" as far as I know. Probably
that's done because "--tags" is default-enabled, whereas the other
option is explicitly marked as incompatible.

Anyway, what I think I don't quite grasp is why this code here needed to
be reordered. Wouldn't it have been fine to keep the order and just move
the modification fo the refspec to a later point?

>  		option_single_branch = 0;
>  		opts.wants_head = 0;
>  		opts.detach = 1;
> -
> -		refspec_append(&remote->fetch, option_rev);
>  	}
>  
> -	if (option_tags || option_branch)
> -		/*
> -		 * Add tags refspec when user asked for tags (implicitly) or
> -		 * specified --branch, whose argument might be a tag.
> -		 */
> -		refspec_append(&remote->fetch, TAG_REFSPEC);
> -
> -	refspec_ref_prefixes(&remote->fetch,
> -			     &transport_ls_refs_options.ref_prefixes);

In other words, I thought that this here coud stay as-is, only that we
add the `if (!option_rev)` to the call to `refspec_ref_prefixes()`.

> @@ -1525,6 +1527,12 @@ int cmd_clone(int argc,
>  	create_reference_database(the_repository, NULL, 1);
>  	startup_info->have_repository = 1;
>  
> +	if (option_rev) {
> +		remote->fetch.hash_algo = the_repository->hash_algo;
> +		rev_refspec_idx = remote->fetch.nr;
> +		refspec_append(&remote->fetch, option_rev);
> +	}

Okay, this part here makes sense and is what the commit message has
mentioned, that we perform the change later. Let's maybe add a oneline
comment saying that this needs to happen after we have learned about the
remote hash algorithm.

> @@ -1589,7 +1597,7 @@ int cmd_clone(int argc,
>  	}
>  
>  	if (refs)
> -		mapped_refs = wanted_peer_refs(&opts, refs, &remote->fetch);
> +		mapped_refs = wanted_peer_refs(&opts, refs, &remote->fetch, rev_refspec_idx);
>  
>  	if (mapped_refs) {
>  		/*

But that part here still puzzles me -- why do we have to now record the
index of the revision refspec item explicitly?

Patrick
