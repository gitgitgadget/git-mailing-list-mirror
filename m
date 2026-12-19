Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709797;
	b=SFnf90HhJ3XrQEu54U1JaM7lJBJtIbjCQpLxlD2clCAJ65lqhp+UtZ3AJlTzvVsvNtaB
	 kemiSxl1jcnO8aeegpFz+iTpUGmF71E/wC8OeLcfukt502YFu7+ACvWcerdfEJIKKwoR4
	 hqSbtCOvuYUxBpggDnS6bonOW0/qy1j3m6Lznx2lwd1ikWFzUp0WLzRSnD7Q1Z/0BMFZC
	 cVSp+EkKbRDu+HRsgGonYfwZxHCiivG/9m84e3lQ3mhr1Lxpc5CKU6Nvj7bRH67xwXpAs
	 IFmmuStqJa4hG7InGFW/eCB8+aaeKSTLmP4POwTD5VMujrxeGYc6PBMyIhWdmldgvPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709797;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=a9jjvdxeBUtvr4cdLbHKLa9C9tjsvXgBUhMLfbiiUuo=;
	b=oyaMs5JU7hDhlLv+oXIxxZm1zrOQ3Ef+JisOZO90JH58Y7P7gDLJWoHm4D0vw60vDBuB
	 A52EJa69Z4PXd/WTP7dMYBUiWNuUG+prwcnwEMzX+IJowPxt5IZ6yaxihY+w7zYwN4xpK
	 7bDynEV2xaKu+mjQ1qoTgA6UxIBj1tAacfa8s4QXA+/Pyh6EYRoLa48Hza5ih8BA3AJjz
	 W/mmxilh4S6tSMG0050iBRmABOZhcEb5++u6BdqK6B0YUiWt9ypd3N4iEzmg7rDWwVSn5
	 UtOJuZDjgzj74j+x8waJl2gVFkzfhUuEo7wmToCmyML5zlcpsrkaHu9TUue9NHGuocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ErozqyrF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rw+SYU4m;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D8B606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 19:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D8B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ErozqyrF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rw+SYU4m
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1AA4B140022C
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 14:49:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Sat, 19 Dec 2026 14:49:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797709796; x=1797796196; bh=a9jjvdxeBU
	tvr4cdLbHKLa9C9tjsvXgBUhMLfbiiUuo=; b=ErozqyrFEPQpVKCuNU5kWgKV3T
	WUpl3ne7x+e0VzzhZ7EHI0m8RFrsViLXd1X5y2rKEdbJGyjPAdt0tpkUyeCBLeb0
	B/62s4U7Ih18lWO7oXtTvkVY2tdomaJ3iOOEN1ua9dBGyN2VbV4xQOzxAA2V9Bu+
	5fh3MOaTtLc2ITDHSYKk/yJZuTW8KkUA+ojrvD+5boO3+u2HMfLKDxQx2lGsquoF
	RQHXBZFdOy+NTJzvE69A+xdaOMdT7QpPDZ/tYcnQm98hhzhSSOMTmDvuTbcFIZ0J
	Bepehlw9mb3gIcMo6ltUz3j2Rrlz+s62PuB4lagInZ64m67CgXkeQRAKN9Iw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797709796; x=1797796196; bh=a9jjvdxeBUtvr4cdLbHKLa9C9tjsvXgBUhM
	LfbiiUuo=; b=Rw+SYU4m3aIdhrq+TZl8Qdg+Xc0XITAHWRFpRpg9jG11lqHMU7e
	78JK/flwkruuTvnMoGnUmzPzjrBxcJIrNX9GtDDXfNoFo7QTxIpfEQ+cs2SqEZk1
	H9lzKC/bkmNj83tkIOoJZYbzumqnSF0swesVmN2TpqKKFSXgxVONsbSWkvNunt+U
	UG3kVI2IlkifqxjCg0Y1F279frLlY0k7LQ+ORziyU+Gpq2Up825UHlWeYBCiWr8q
	gsPcBlbbldF+2n2kRuEYUttFXZr5/7sQ3W8oggROHr3Y9DJLrgOpLf4ZXjX5cPv2
	hCygjoWp7raT+6gGq3mdinJWXaHTUk6h+pA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797709796; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:iUU6zUtFdketMiloDP94k4qRrDFzanSQA8MIevTO4rigkh0
	CZ9wZ3cUxvxSYCZWx2LLN0L77wnfHNNaezA7pLIau1i6FAG7MWVVQml2+sRx8euZ
	vLZ8WKaMboTLix+H7/qcw3E1sCPSEm0DcD1p/ClgkYSoaLzv5B1f35RgunNONUsf
	D797Y6x+PKscmZ0WPAq7uD/Ha2Zcvvln8tQ/op8P5DiB0tLOPCfoCSNgO6+CAPzS
	EcIfobdYIUvhZERdTEPjZu0cxldN8ZQejdxqqbbmrbWYAA6TKyWyt12BqsWmHEk5
	LnqTPqb0tinrrELm2Kxun3Ncja0OE7Wvpz6PqEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:B/2aI8JD2X2x1vDvQAWxDCFpmMORGJ0cO0Y2/VQY8Jo=:jtsLeeM3JzLcBfI7zo2hacQRIv0wTE4VLnenW84jnro=;
X-ME-Sender: <xms:498maxpXgDFzjqS9LHPMlvZMFXkeWkPcM02oR0oS3WX4R49EJn-lFQ>
    <xme:498ma7FpsOteu09dXePLi5z9L7q0F5Okp7_PARhbGVual4tqu4IUo_qdbeXUr6tQ2
    WfYSTOxK71FIuxiEQC8fdVxtmnaMZoqvbBsh9OIn-WZVHnVbz3pfUQ>
X-ME-Received: <xmr:498ma7kOvPpQMJ3MvM-MXOw3I1krdy9MvjVp1BOiwTUA6dS3YjBv0lcEEAs0nSqvhKVC0Ivw7nrlhdJga0479IHCeLXr_HPimQ>
X-ME-Proxy-Cause: dmFkZTF0Wn7ZpUnFP2hg65h/u2cbGE9CEv2DjCAcSXoZjcHaZ6P6ctn3svrJyzpNxwURF0
    IiDwet+OBiWcwj6Irm56odvPLPLMzz7o6LEANRHKMdKhFM4aFjfd0isqoZWqyWSear79eE
    tFbBP08iJlc+uvLbqtnMzirpb8ioYUoEYialDH22DL0rbV8dG+/GtqxTNVEGiTgLFfNO6A
    k/CrHWenpCOA6j7HQM8/uFJA2+eWo6Yjwuro++8xZgs4T0G1w4lyratkQyEP9/+YIGhxNP
    ++JWx+Ni1zVN5shW+Uin+oHfQjJI3bnU9BcwAI1KKVUKtzhTUCcdRCPVRctf9vUyXZsskF
    d1AJtjcqWJnqGf3ze9qFCg7lxU+PD8XvfXF273nxKcC2t3A+WnY343XZrBl5jm/2oxTt6R
    OVT3JzF14uwqsT2bhhKAO1btOzHvFUrrezU9nzRoVTIElddCV/LjDzv3RXbThRojRdeQO2
    hwZGPjktW8reY5CRoRD5+uX286KQZcheEtgCHU7EuqpoC8YQcQDoo2/HM0NwaDW2NjWhrM
    4cel4ILIF6nnk9kxysOEuGEZaxh5cB4RCHetXnOq0ZVVS71tQWs/+wQWFRXT6hmRmcYnDY
    52+/m34vl1lJpbkhppSnkBuWPTDG/F6KFfk5l2mzBgAwrZzQqxIsQt0mqXLA
X-ME-Proxy: <xmx:498ma2n-oqDExh0AntQeS5CIddTXgxgAZ4VPpoaaCrIjGYqIa3k1Uw>
    <xmx:498ma0skJtcAnzpxdEYo_RebwkJx65TJ7BVYlgUC_hlNBmvMkoVZMg>
    <xmx:498maxlXjmlLUsMUBcrMi5Xr55ykse8zD6UTDrqrk-RF530vRcLD0g>
    <xmx:498ma3uVujqU42N2AKPboj4qPpLaUcaQ5JRYMiSxG5XXN3VzudpZng>
    <xmx:5N8mazOEP7Nmyny_B_aywKRDo6OrrUMim0jAbxsKdwH4IaLboDGFxlFZ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 14:49:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/2] builtin/index-pack: fix deferred object checks with
 "--verify"
In-Reply-To: <20261217-pks-index-pack-fix-deferred-checks-v1-1-ccdca1b1d3a6@pks.im>
	(Patrick Steinhardt's message of "Thu, 17 Dec 2026 13:42:51 +0100")
References: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
	<20261217-pks-index-pack-fix-deferred-checks-v1-1-ccdca1b1d3a6@pks.im>
Date: Sun, 20 Dec 2026 04:49:53 +0900
Message-ID: <xmqq1p7dhwym.fsf@gitster.g>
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

> When git-index-pack(1) is invoked with "--strict" or "--fsck-objects" we
> verify that all objects in the processed pack are well-formed. While
> most of the objects can be checked while streaming the packfile
> contents, some of the checks have to be deferred. This is the case when
> a tree object refers to a blob that is called either ".gitattributes" or
> ".gitmodules" because we have special checks to verify that their
> contents are well-formed. But as we may not yet have seen the tree that
> refers to such a blob at the time we process the blob itself, we queue
> those blobs and verify them after we have processed the whole packfile.
>
> These queued checks read the blobs via the object database, but that of
> course assumes that the packfile is accessible via it in the first
> place. That may not be the case though when processing a pack that's
> stored elsewhere.
>
> With "--strict" we work around that issue by loading the packfile into
> the object database directly. But we don't do the same with "--verify",
> and hence we cannot find those objects. The result is that we instead
> silently succeed even though the objects are corrupt.

Specifically, cmd_index_pack() initializes fsck_options with
FSCK_OPTIONS_MISSING_GITMODULES, so when odb_read_object() cannot find a
queued .gitmodules blob,
fsck_objects_error_cb_print_missing_gitmodules() prints its object ID to
stdout and returns 0 instead of failing.  For .gitattributes, index-pack
would still fail with "unable to read .gitattributes blob" rather than
checking the blob's contents.

> @@ -2108,14 +2128,16 @@ int cmd_index_pack(int argc,
>  						pack_hash, opts.flags);
>  	free(idx_objects);
>  
> -	if (!verify)
> +	if (!verify) {
>  		final(pack_name, curr_pack,
>  		      index_name, curr_index,
>  		      rev_index_name, curr_rev_index,
>  		      keep_msg, promisor_msg,
>  		      pack_hash);
> -	else
> +	} else {
>  		close(input_fd);
> +		setup_packfile_for_queued_checks(index_name);
> +	}

In the --verify branch, packfile_store_load_pack() calls
add_packed_git() on index_name, which strips ".idx" and stats the
matching ".pack" file.  If someone passes "-o other.idx" with a
different stem than the input packfile, add_packed_git() returns NULL
and queued checks fall back to the repository object database, which is
the same limitation final() already had.

> @@ -2133,6 +2155,11 @@ int cmd_index_pack(int argc,
>  
>  		if (fsck_finish(&fsck_options))
>  			die(_("fsck error in pack objects"));
> +
> +		if (fsck_options.queued_checks_source) {
> +			odb_source_free(fsck_options.queued_checks_source);
> +			fsck_options.queued_checks_source = NULL;
> +		}

odb_source_free() closes the pack windows, index, and file descriptor,
unregisters the chdir-notify callback, and frees the ad-hoc packed
source before repack_local_links() runs.

> @@ -1327,14 +1328,22 @@ static int fsck_blobs(struct oidset *blobs_found, struct oidset *blobs_done,
>  
>  	oidset_iter_init(blobs_found, &iter);
>  	while ((oid = oidset_iter_next(&iter))) {
> +		struct object_info oi = OBJECT_INFO_INIT;
>  		enum object_type type;
>  		size_t size;
> -		char *buf;
> +		void *buf = NULL;
>  
>  		if (oidset_contains(blobs_done, oid))
>  			continue;
>  
> -		buf = odb_read_object(options->repo->objects, oid, &type, &size);
> +		oi.typep = &type;
> +		oi.sizep = &size;
> +		oi.contentp = &buf;
> +
> +		if (!options->queued_checks_source ||
> +		    odb_source_read_object_info(options->queued_checks_source,
> +						oid, &oi, 0, NULL))
> +			buf = odb_read_object(options->repo->objects, oid, &type, &size);

When '.queued_checks_source' is NULL or does not contain the blob,
odb_source_read_object_info() is either skipped or returns
ODB_READ_NOT_FOUND, and we fall back to odb_read_object().

If unpacking a packed object fails in packed_object_info_with_index_pos(),
'*oi.contentp' stays NULL and packed_to_object_type() returns OBJ_BAD,
so buf cannot leak on the error path before falling back to
odb_read_object().  Note that unlike odb_read_object(),
odb_source_read_object_info() does not act on OBJECT_INFO_DIE_IF_CORRUPT,
though for index-pack every object in the pack has already been read
and verified while streaming.

> @@ -181,6 +182,12 @@ struct fsck_options {
>  	struct oidset gitattributes_found;
>  	struct oidset gitattributes_done;
>  	kh_oid_map_t *object_names;
> +
> +	/*
> +	 * An additional source to consider when reading objects. This can be
> +	 * used to verify objects that are not part of the object database.
> +	 */
> +	struct odb_source *queued_checks_source;

Because fsck_options_init() copies from static defaults via memcpy(),
'.queued_checks_source' starts out NULL for every fsck_options_type
value.  Unlike '.skip_oids' or '.object_names', fsck_options_clear()
does not free '.queued_checks_source'.  Mentioning in this comment that
the caller retains ownership of the source (just like '.repo') would
make the lifetime contract explicit for future callers.

Of course, initialization via memcpy() means we cannot have anything but
NULL for this member in the template copy, but that is probably fine.

Looking good.
