Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604210;
	b=0w/S0qWx0FfalMkmOA6q2PD3WUsgo7aqqnhBOqxFoAMQXUsS5BVisOrmWWmuU5HzRvjg
	 lxIxb7Vw3sS4aMYdYFm/n357IXMBfYb3pBF5GQTjEqe4XjYxljMLQHa+HdEys6XkqxLdD
	 91Ywji0mi2BY25z4UbMlfj0p3tZQdl6abgBaMJffrrNEYgSAfLLMDnsIAxEQAVLAk4o7B
	 ZP2fzHtzP1vK4qaxjRpF+hrpLwHrvUjRIStSrYZQvZsVNd1qvFDV1S/h48IxsyH2dCdF+
	 7QANGXXYKUqBBJMW7waOS3fk/2ZMBOe1Dfy23tlKfIDhZdGwhF5KFPIO+1NanS3oMRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604210;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=wuKGZtJfvUbnXJlO0jY5aUcALJJaHBdocgkbsbm+Tek=;
	b=1zD5n38UQuulcW1Fe8EmMtvLUkgMck1aMobX9Jarg/Wh4fZ3WVN03z68QzLT1ZyIhUZM
	 3VwdVK/MNX8yKiT1S8wFE2T2HoQpyjjY8mCTm9uIMFx9s46nAK2ICHmrxJj3Cdw7giXfF
	 8H5LX9BrRGXNYhsFqfsfzDM+mBckJn6PC+WTDsZxcaYMRbw5vc1vTXCz69MzSifW07jlp
	 Hyz7Uu5DtKVWDIyFD3EIulofW0Ze1gwjSWQVgwrOIgVrWPHr0Fl+MqzgPZhmgZJNUl2GD
	 CYE9KuLGc7VvTCwfsrRMzp3GFZuFm2pgaZiP6Rnuqb8o+Bx4sC5MB89tAPMSDYnDwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=lGSLUWxM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="qh/rkh3s";
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904D1606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=lGSLUWxM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qh/rkh3s
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D84817A0154
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 19:43:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Sun, 06 Dec 2026 19:43:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796604208; x=1796690608; bh=wuKGZtJfvU
	bnXJlO0jY5aUcALJJaHBdocgkbsbm+Tek=; b=lGSLUWxMKdQffgoxQ81YXbhAR6
	qzHMbyIcqJuJONItsCZ4YsXKUvcMXEFnqBimLja/5QYrIm9LDfZKG14eP8Pz61sT
	o932ZgU8rbZZtwh09oJsPbWyd8XD7BbusWuzEMFNWSX12MnpTAfZtUyKSAjVU5vN
	C/5aOxwowrTy3oPZ0DB4+GsRVpn9qau4SQ4fr4+3L3jowo7WyTGbch4qT2I3D/Cw
	kJsn0oBWY9dG0tGCzMpDoAZb18u4A9CsF6KmOLBIcMa2njRW7iD7OPlJLIuCbZ4t
	NNj70su7qSh1uiOmjl2aeRy9Y+M5DvJwtYs79P+wm88pQ2o76iB3Z+GPb8Ow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796604208; x=1796690608; bh=wuKGZtJfvUbnXJlO0jY5aUcALJJaHBdocgk
	bsbm+Tek=; b=qh/rkh3si8SHRBERi8yYTE5rZ7N9q8ynxxhj382muO4NPuZp/00
	ymD4urz4HmlQRZDKnxBlcySbBvWHKgSjlHgroEQprmpwKkR6WTZbaC8fyqIbChpj
	X25OVcymCqSPS+FLE5U9xLVMDV85/Oq7CURhm1VQXZm1jyG29iltlEQLDsflb3Bs
	ekW1K97k8B4HhVFBgO93ZZyrNu9eiATj4MUmu08EvZ08yy7HlDzaT1v7gCUg8h/5
	euiNR9PyGNnI899mcQsJk2Foq7o6/PRqBTkEFo3M+6nouWRLOP7ZuYDyHn5yXGTV
	/r8/8ubvBVN1VL4tY7Wvr7oy98fG6o8xjkg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796604208; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cqOqaOfJhlu/R3lBjLuuU48cX7US44NymDgAZFFsJ0GodVO
	PMEMXXsVvkF+Rxqg5SBIAspQQu3r8biOJkZG562/kcfjnyb1yq3DKy/EqFjae60i
	6iKUglYJF29vwPk2i6V3M5SsBjf7XUHv0dh6/SyobD6BFDpDbHwqIaP+bJ7N4Vxe
	hSn1OSOozssJeh7LEq9z/rp4NV+6/BbOnPuegVAGMF/TZGV/96CFzKY3Pl+JwWr7
	e6P16pb+k0fRyGKjSm9Keci+gccuqmaD+7fKzUZSJZ3Bk3q/7wSUfUz4yyrsA2HH
	ZoolY5B/Brd9GZ1WkTnHXjslFwsuSilaJQ47h5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:NAdL92kGTsFfxAjRinMP4MiytJG/belY7F1gazXWQDU=:pSca3xGyRcw3RonGVesjuqq/5F/1qOzQXFc3AEDOrvw=;
X-ME-Sender: <xms:MAEWaw0soyj2WekJd95wt9qLDlYeZ_u1YcY0GK3hGWQYSxXrEUjCbQ>
    <xme:MAEWa6JqclfKxLdZbHQNlGWMMgksNQjUVLO84qeVYeMOLYEaqbYAXvwF4et1kVDa5
    _4wzdgur31ZTZ3-x7R4G0_24rg7k6JM6XfwNDCjwaguR5xdQCiCQ9w>
X-ME-Received: <xmr:MAEWa_GwaWQDCk5tRhS-zd1LuofEntc57-tH_4YqGb31KyORY-Zn3sz2eQKodV8NOvDFW6_h9nag0GpB4CEGVU1lv-n0WD-dlXaP>
X-ME-Proxy-Cause: dmFkZTED+e3YGReiAO8W1+mBDjCFgsemsTAQo4xXuqUcVhhaDSwKxxdIPSh+pZsKemZ4DL
    gGSn89AGcPqficcMCBb/rulcVOXX3BU1cNzCDT71nZJs48BJ7jKSveZaMjIinaEuHKWb08
    WLiAqHZtzauEq9Pk4LEGSSySgYjcIHCu/D1RWkiQ2N+436B5cZi9AZIEg6FuEoDsKjf3et
    A4u2mNo8b3aZLHBPed+k4D/Sm1+UG/jR7BvnEo5IVhwS+M16wglKs1ljx2fy/Zor6lCMpk
    lpXeIu+SdMnXbA5E9PNa5GTrYaSM2+OzvBQGG8mEYtZNgPQenAwKHvqfPN2+mNk1GvU9V/
    a2lDoRh1b4eIyrGuNdPHb6ZmNMQKyQ08Zx6QvpTZoj2V2gPCo0hYnFffZBZCF1eCGS6iLM
    48YsrSSwGUnglm3lrx07YVhfI/dDLzZ/BlAf+ZDp1mTczd6twCUbo8IYgoXt71xlcTPkJI
    9M1ldVSaLyhN+mhU1o+tu8ZbTlGYvy43knkblqTaowOqHi+EWQfpgumX6xb29cZPsHYOgG
    xjEGWk33gNFuspGXzCA68wGVc68wfq63AA7Gf4K3X7JdhTYDMtLHJb8mMZ26TtGm4dlElF
    xllORxwnYVyJ5Fl9QNYUiHg0enWnk/xTCLahUrnfpocPgVXIYyjqfHhv+kHg
X-ME-Proxy: <xmx:MAEWa2X6DUdFse236Vbk2V9gQcffoSKl4IPNpzvSHm9UyiO2enjiaA>
    <xmx:MAEWa3zpRGPA3Wuj6qKRnY2aTvtqzJfv5b0PVHy_Zs5Fy_rA5r8YAg>
    <xmx:MAEWa7TPJNWgp7AsCWSxYj2AMgPUuCasyy-nlPvPpqwKdwmaH8UUzQ>
    <xmx:MAEWazh4--dDg47xOwOAliVmS1nybgas1OOH86PLs7RSL2CFnSGi7w>
    <xmx:MAEWa9D9jEUyD1xjXdyUjD-sMLCGJ_R9oEmoiwFt14PQMrmOTeUkHfyP>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 19:43:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org,  "brian m . carlson"
 <sandals@crustytoothpaste.net>,  Patrick Steinhardt <ps@pks.im>,  Elijah
 Newren <newren@gmail.com>,  Jeff King <peff@peff.net>,  Johannes
 Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 09/13] packfile: add support for reading pack index v3
In-Reply-To: <20261023072559.3204273-10-christian.couder@gmail.com> (Christian
	Couder's message of "Fri, 23 Oct 2026 09:25:54 +0200")
References: <20261023072559.3204273-1-christian.couder@gmail.com>
	<20261023072559.3204273-10-christian.couder@gmail.com>
Date: Mon, 07 Dec 2026 09:43:26 +0900
Message-ID: <xmqqwlplapjl.fsf@gitster.g>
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

Christian Couder <christian.couder@gmail.com> writes:

> diff --git a/hash-lookup.h b/hash-lookup.h
> index dbd71ebaf7..03a9be4929 100644
> --- a/hash-lookup.h
> +++ b/hash-lookup.h
> @@ -20,7 +20,7 @@ int oid_pos(const struct object_id *oid,
>   *    first byte is less than or equal to i
>   *  - table: a sorted list of hashes with optional extra information in between
>   *  - stride: distance between two consecutive elements in table (should be
> - *    GIT_MAX_RAWSZ or greater)
> + *    GIT_MAX_RAWSZ or less)

As bsearch_hash() compares full hashes of size the_hash_algo->rawsz, so
stride must still be at least the hash size (for v1 pack indices, stride
is hashsz + 4, which exceeds GIT_MAX_RAWSZ in SHA-256 repositories), no?

Perhaps bsearch_hash_v3(), where stride is short_name_len, the
"GIT_MAX_RAWSZ or less" limit may be more appropriate.

> @@ -1767,13 +1840,17 @@ int nth_packed_object_id(struct object_id *oid,
>  	}
>  	if (n >= p->num_objects)
>  		return -1;
> -	index += 4 * 256;
>  	if (p->index_version == 1) {
> +		index += 4 * 256;
>  		oidread(oid, index + st_add(st_mult(hashsz + 4, n), 4),
>  			p->repo->hash_algo);
> -	} else {
> -		index += 8;
> +	} else if (p->index_version == 2) {
> +		index += 4 * 256 + 8;
>  		oidread(oid, index + st_mult(hashsz, n), p->repo->hash_algo);
> +	} else {
> +		int algo = hash_algo_by_ptr(p->repo->hash_algo);
> +		const struct packed_git_format *pfp = &p->formats[algo-1];
> +		oidread(oid, index + pfp->full_oid_offset + (hashsz * n), p->repo->hash_algo);
>  	}

In pack index v3, the full object ID table is stored in pack order,
whereas callers of nth_packed_object_id() pass 'n' in sorted object ID
order.  While nth_packed_object_offset() and check_pack_crc() in this
patch translate 'n' with nth_packed_object_pack_order_algop(),
nth_packed_object_id() indexes '.full_oid_offset' directly by 'n'.

Callers such as pack verification in 'git fsck --full' and 'git cat-file
--batch-all-objects' would read the wrong object ID whenever pack order
differs from sorted order, breaking bisection across this patch and the
next until patch 11 delegates to nth_packed_object_id_algop(), no?

Two existing readers also inspect p->index_data directly under the
assumption that any index version above 1 has a v2 fanout and sorted
full-OID table.  In packfile.c, get_pack_fanout() still does:

    if (p->index_version > 1) {
            level1_ofs += 2;
    }
    return ntohl(level1_ofs[value]);

Because v3 has no 256-entry fanout table, offset 8 holds
struct pack_idx_header_v3 (hdr_len, nr_objects, nr_formats, and the
first format header).

When "git multi-pack-index write" calls midx_fanout_add_pack_fanout() on
a v3 pack, it treats fields like hdr_len and format_id as object counts,
hitting an out-of-bounds object lookup that dies or reading past small
mapped index files.

Similarly, cmp_two_packs(), sizeof_union(), and add_pack() in
builtin/pack-redundant.c compute:

    base += 256 * 4 + ((p->index_version < 2) ? 4 : 8);
    step = hashsz + ((p->index_version < 2) ? 4 : 0);

For a v3 index, byte offset 1032 either lies past the end of a small
mapped index file or lands inside pack-order tables rather than a sorted
OID table.  Both get_pack_fanout() and pack-redundant need explicit v3
support or an explicit rejection of v3 indexes.

>  struct packed_git {
>  	struct pack_window *windows;
>  	off_t pack_size;
>  	const void *index_data;
>  	size_t index_size;
>  	uint32_t num_objects;
> +	uint32_t num_formats;

Is this member ever used?
