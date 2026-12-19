Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713997;
	b=Qnhvut72kqZ7toaGwFIrhT87Iocu2lBDECViRBpcVFMo5HS3dH2PbEnDGY4MEHQD1ga7
	 dUErqwu0H+ixkCTxzO34m8CX1hoeyi4BbozscnJ/QrLkvnYSmunjaUS0bp5TMLATMKFIN
	 8kRjGqAKm7KVbzgUNu6Oe6lxkPN0diz7U4foOC1l4rnmTu6e0xdDwVeisi4kjke7cqE1I
	 Qw8Fq09A2r5rL9xmDBwRlXvkFu3EY2H3bA44Cmi/Dlsq200MTLHQeVsWpdjZlE09U3HVc
	 ncnc12rS8X7SWNxASf3IYf4td07oDTtfgXZEGecCmrwE0hVfZ5OEDO4Px9ymlnYP5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713997;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=LJ8HSAUfd9baazw1DYW3NRtJhPkBa/oTFTpwGKpTZDA=;
	b=jAF6Gc8vJhzUIUtwpDlICyZZwEzOwI6uhK5lnLq+T5kWKdrPa+WwsZ8SET5K2goWmCGT
	 QJJrwedM3QYx4j2b5ODyiEkj+NaEOLIor3VH8qKPIqgisfwlWFTTxx3euBDFTyTSVN8Qm
	 Oc8siVrbxYZKDKoNWzyerFF0rL8cYDUDnCoIIGv6uuEPycPQ/eURjBrnJx6D8hFCE8vDB
	 C2NQ/SWYpQogRiWpgJ1r6qJORoy54WO8pA+SKM9HRItrfoSqr7hE8aQ/FkQQv8YbC5tBo
	 +9qoxHgA6Q1LJQwezxCBsM6054x0/C5JMOXtjgZXQY6aYHoQTWNa8XgkY82NLnkXBVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=BRZYbpKz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Pv0UAq1p;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92189606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92189606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=BRZYbpKz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Pv0UAq1p
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id C9CA2EC02E0
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 15:59:55 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-08.internal (MEProxy); Sat, 19 Dec 2026 15:59:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797713995; x=1797800395; bh=LJ8HSAUfd9
	baazw1DYW3NRtJhPkBa/oTFTpwGKpTZDA=; b=BRZYbpKzlDPSq/WMguzQa8nc9o
	0X3LfhnUFKYSB2Tvtv5mZ27LORj1KEt/QCpljg9zScasT3onRiFiMks5DGBoYMwZ
	XDkjEJZojbSWpp40Ezy8vqmnINqVQ+NYNj7qXulBL+FVptSUbfZfFmNo/eEbOVQE
	0rQ+NR+qKcvYZgG8D5x7xVWIMB6zID01p3S4NuqfdhSCs8M8/Y+/FI/9E6eeaeTF
	fvSbYUGO4pJG/4USiVdphkhYbsoiZ+OFNLl+iPG8DdhcdfmtzhDqBYbrpVVupckL
	+a1IiVBvv7U6laVEECb8Rjw9Rh9hjIL/qlCPMc49A/ZfcflQKHfteg/RVW2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797713995; x=1797800395; bh=LJ8HSAUfd9baazw1DYW3NRtJhPkBa/oTFTp
	wGKpTZDA=; b=Pv0UAq1pOTODQCRx4que2E/eKz96XsvfoYexAdZBw8YMfX4e/mZ
	pXY0lFLpkcz25GZoBz5ycbx6vh0gQKFoqDmtQQTv0XhbEXLbT/qlPbJmCZGdhC/B
	5ScQTDeP8NBkMfjaIRPHK3VXVLgEA6HXb/lAy4nVQRf6n1dP/C7lvbVGOkLfaXTL
	N49npx5UyZIOadrcPCnIljI3rNlLtX0Z1LoB1kgytYIT2Kz57BVmwC6GJmObw+/J
	3DKBjq+TU9TUzlNkgsa7oy14TG4DW7h+DJNUfa2tXUZz63P1Y58UZOeKkDp9zKHm
	1pzZYSoYcL4nmE7x+a8RNl6Z+8ZiSwRaNhQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797713995; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PjA73/DO7WPB1WIkjB9AVdRwYTnzejXe1Blq7m1BXnU8OiO
	pyi6nQRtjHTblBtq+FR9G9hPu5NtlVWWRRLhMixke9nT2SaaBDDITTVjmFNff2U+
	yvGFLM6+y+cmxNWresDJvX3vcA7Cg9GKfJHczHTQMZlxzhgCEK1JdzyHZJBElZyf
	FPyalHIx6SEBpiZtgINpdMoUmt2fnCO1xrD39QEhLY4J38wFW+2gm9bcSs7EjjwB
	GhX9IS8Q9OBQJa/RpHOO5Odzn2FFhBmGJJGpYW7z9GS9qvV/lz+u8jATuXC5c7YZ
	n2LukrwhbcHmPbQ4/SCnZPZ7BbZAfe2nB6X00GQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:R8Oym0A34v6i2UJ3qkr6UPyYLDE7h/EmA3hi7YaBVKc=:UlLnnuKT0oPeSEbVmdWTxVc45DeRxnU1tepnHEZ85X4=;
X-ME-Sender: <xms:S_Ama14lf4b8gBdaVAE5JO9oly8VVWygp02DuZQD4GEm4yF-1SUdkg>
    <xme:S_Ama6VULyjSQxWfc0uQ0Lc4bXiqU-wlfSa7N_XBzGy8PU-Un-McOsRMsElBLj1q9
    _NU4r0mnZbGuLlacfvmOO0SMI6dgveUNJV8iNKfMgR3-ixAbIuJvA>
X-ME-Received: <xmr:S_Ama51QzfQZnHgWBjTRyCb5s0mAnK7bF-rxAdAX4c5r5-A4EHN2sHJyX3YHCOD7sXJhAM38bNiBRT-q_kMiZFtFvX94xlvb3Q>
X-ME-Proxy-Cause: dmFkZTFynQKGb+IwXRj9Ah/kEt+3mKWaiSvTQIXgRuaWqJNwLHEsxIwdyac8RTJP/WiJ2M
    W/SaHR0kweLLesjkkTEt3RK0kvjWrOb/CqE5l+oXMkv0ct2k8kD6aYYvWfPfCb//pDr4PM
    lb2jqqhK/gX5xQo/jBxnfK9dRuLpdTH3DDj17yKIwvnWpK2WK28dKfDNhbX6l40+t6Xt/6
    wmyM5UjJzlqUV3jjNH5uku0Jvv8Hydu0I5Am6qrkj+MWjhb84MBOtyi+Na6H0yBY5u5j6p
    H+MrCTVjJ6IUQ+oI2siJ5NkZ/oWcoOyrM//F+Tk9iRfS0tuRPk2kcYikqkGG2DZVwTqzVQ
    spCKDCDtBkDVOup1p3kb88sE27ajv5F9GIDBoHpCTlkgfFsDztxpbjUyl99MnKJ4YR+o+w
    KXVjaUXzomGFs7ODKYh93h+nx1YgxD0CeS+JNoqiQg4Fk53dbC5XF5vmb03c88lsKIgVFw
    PVXUdOw9As16YchSBNcKo08LnUcurMcsoea501hjXWBXfV/P5HmsKQMpkBJ+jqGuXTeSIn
    2m4pcmd8k8be6Dpg+9K+WX22MndVwmmM5QFhrsJvpsD3V4bDbZ03gtTGsBgzX9+aPVkqQT
    28X+lK5WvKwdgWV1ItGUEPhlIecbUVZw0r04gJ3QqsMhewPgzctD4iZhc6vA
X-ME-Proxy: <xmx:S_Ama33kXhFGApv5KysyzEIaARG9USGgK77WgfcC94McZIdi6_5-Hw>
    <xmx:S_Ama88STRoU2q_z96jP3Ndq6U5sqZ1RV3hmygl5K9-Zc3QU0_N1wA>
    <xmx:S_Ama019HFXNvlspG6FdReEUcb4-Ei_9CO502P9ST6b32nTiDbM-Tw>
    <xmx:S_Ama5-Rg4zfAsYFTMx0LoVjMKfPqHCwMfcJIRqmA_CgVyzsK4nxMw>
    <xmx:S_Amayf5ciVifaGfrXp0620uxotjsYeruAdTiesradPrMvZmHPz4z8WX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 15:59:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/2] builtin/index-pack: make deferred object checks
 backend-agnostic
In-Reply-To: <20261217-pks-index-pack-fix-deferred-checks-v1-2-ccdca1b1d3a6@pks.im>
	(Patrick Steinhardt's message of "Thu, 17 Dec 2026 13:42:52 +0100")
References: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
	<20261217-pks-index-pack-fix-deferred-checks-v1-2-ccdca1b1d3a6@pks.im>
Date: Sun, 20 Dec 2026 05:59:53 +0900
Message-ID: <xmqqsdztgf5i.fsf@gitster.g>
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

> As explained in the preceding commit, with "git index-pack --strict" we
> have to defer some of the object checks until after the packfile has
> been fully processed, and these deferred checks require that we can read
> those objects from the packfile that we have just processed. But as the
> packfile may exist outside of a repository, we manually load it.
>
> With the "--verify" flag that now happens by creating an ad-hoc "packed"
> backend into which we load the pack and which we then pass to the fsck
> subsystem. But with "--strict" we instead assume that the object
> database is backed by the "files" backend and then load the pack into it
> directly, which will of course fail when using an alternative backend.
>
> Fix this issue by using the same mechanism as with "--verify".
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  builtin/index-pack.c | 6 +-----
>  1 file changed, 1 insertion(+), 5 deletions(-)
>
> diff --git a/builtin/index-pack.c b/builtin/index-pack.c
> index 7e13ad2cc03..81253b3b7d4 100644
> --- a/builtin/index-pack.c
> +++ b/builtin/index-pack.c
> @@ -1658,11 +1658,7 @@ static void final(const char *final_pack_name, const char *curr_pack_name,
>  	rename_tmp_packfile(&final_index_name, curr_index_name, &index_name,
>  			    hash, "idx", 1);
>  
> -	if (do_fsck_object && startup_info->have_repository) {
> -		struct odb_source_files *files =
> -			odb_source_files_downcast(the_repository->objects->source);
> -		packfile_store_load_pack(files->dirs->packed, final_index_name, 0);
> -	}
> +	setup_packfile_for_queued_checks(final_index_name);

Just before this hunk in final(), rename_tmp_packfile() sets
final_index_name (when it started out NULL, into the local index_name
strbuf, which stays alive until the end of final()), and
packfile_store_load_pack() copies the path into the new packed_git
structure via add_packed_git().

Replacing the downcast removes the only remaining odb_source_files
dependency in builtin/index-pack.c, and freeing the ad-hoc source
after fsck_finish() in cmd_index_pack() also avoids leaving a pack
stored outside objects/pack/ registered in the repository's packfile
store.  Checking repack_local_links(), which runs later in
cmd_index_pack(), confirms it never relied on final() pre-loading
the pack when do_fsck_object was set.

Nicely done.
