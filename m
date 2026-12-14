Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209496;
	b=B0h3LteYwoFmGcbBLTXoMm/Jx6I/hUOSGQkhQYQ9TUa069cO9+bFgkxbty1u/3ocW654
	 y9xBfKn+RwHJIWgBWmBiKqczSUM52ylwJf5UG4/i3CptFTb4uoElBbEJHc6S3MeShB7an
	 7YON8XWwaNO2EOQiFb/WdgZsmEbDGSvuBU/Rz17+QHB/zEhmCTWVP0+6WueENluEcfmwj
	 7V2R4ezDX4qBDHSoMhmPXBW1hMwCv9+dK03d/1NVpiBhV0rRkcmQR/ZA8LU2V44B5vWNd
	 PcSTKRfvSvNs95S21YDTNKs1IMEGstkWZQJmRPx+4PPjlNepvmkf2i+d2MEFOLEyIWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dDiS7qpDWHwFxxWThj7pXtuS+T8uKEP9Cd6kGQ9d6cY=;
	b=P34T4YkhUfKhk4Iiv/RmNhIN/3ZO229F8XC5B3KCZOxng1YfuNxF1RgHbVz4eGe3M6bG
	 aDcPvxjAlETs+nt5dJrLv2z9iSjB7NBhYHzlgygNG0ld/mfXRYIBrqkpPNitpclQ52O4T
	 y7RapUPs+eL+a1v79KLQ+DfGvB4K55Fh7LrXF/Mz+zCRmkKuGMrEaOVnb+zRMmarj21xa
	 QijIK6n2JI3CNozD5hgLIWiK7YDdjrWlp68VQxRaxk6zgqkOSxi2bUtGC7IlJ14ssy3zX
	 L8dbHG1i4DxNYSkZsjAjI7VIGuCQgABVtf8BM+JhDtVl6HbAuqFZzD1atzybks2jzIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="ixS5Uj/S";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S0o74X5w;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C50606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 00:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ixS5Uj/S;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S0o74X5w
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 3B4241D00059
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 19:51:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Sun, 13 Dec 2026 19:51:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797209494; x=1797295894; bh=dDiS7qpDWH
	wFxxWThj7pXtuS+T8uKEP9Cd6kGQ9d6cY=; b=ixS5Uj/ScSEJVO0LYPuqKfBswl
	nNYiNgSepDsjSv6/+5rY4a6HmaSYEtzVLJ/vhCDrIpFhSo41SdwPrd93E8e3Kv13
	cI6d+46rWUgH1wTudN0fQIJ9nJ0TV/g5jA7hy0PLPz60G/EYkhgL011OGb4e45tv
	+WlacH/MnH1eApDhwz8t9NSNPY22MZe2mPAMu6yIcZSqUJ6ZrEscR9+3P2MVlbFq
	mYMTdN1o59y9/KumljzX5x7vhb2T+VgP3UuxTU+CG5eReun1W1z9Ha5kivQvd2eo
	W8uE0MplS1E0STLcPo4c0kAWTGhnxvZVOSM3rofvJpijNaM6DBS5CVe/01qQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797209494; x=1797295894; bh=dDiS7qpDWHwFxxWThj7pXtuS+T8uKEP9Cd6
	kGQ9d6cY=; b=S0o74X5wgQO+BG6Sm2AuIzDSK2r220xWPn+ha+vq8C41Cf6ax/q
	G7ec9fllUPoXf2sisTha8XJO9YuNih8VGjiqo/4BQhhZa66dukk1742BK7f7001Z
	j8u/GgH0OUT98gzWdZc6Za8GtUVq1vsQLlXwWGUcmK71/g6NkFnVVg7zfYq9Habm
	iH8ST7eJ6ZDfWjXia2nF/P53QzDmXAioc+qDlhL1OiRSGrAbT562LkGsHR8BeDV7
	0jeLCQSmmF4Bw9Gvp89Y/FfcC6zwrerhPTwcNMnhXtHSlHJCCuTN36S/hAibjuSb
	yF+B61etiA4aHY9A6lJpPvFmOd02RsQKmHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797209494; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:CV7flutcAXoKxBC1AF1CssAM86y5M0qVnze6tT6Dhodqa3a
	wrcepp99Lz1wfjJvkCixt+xerMR1JFxeGAlQBjzubAWxFlA/fgmx1VvoKQ4i7Zh4
	ck5T1SXW0ve51sNp+sbmlToLkX9DKrkGlvTBoPoaAGMjIFRvjMCX25MObQzN1j85
	EREVDw7OIe3HzWt9/Lg0o8mmZuRh5Wwooo5b2uoB8TdEdOFMSdp0Q5jJcIPbjND7
	0sz/hLs/bQWq/jn3HCgrW3Rbvq5iO31YeO4wNzQlgA56N6+noTBX0OTyyt4a5LaD
	v014AenM6tHxXGzCTzLPUO7TmpukDGR9TlrMFUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:uHqxOBpD04ZvjJ19wbmDQ1XgqCS3YDSPcSwi5Zd4l3I=:Lwl+2XsykNTCYWwK++qcaRfZ7SYITD3B1Fm7JlowYX4=;
X-ME-Sender: <xms:lj0fa_NPIB2lSfSXHfPJxYOPD6-34ZATY2-X43c5sc9zcNzNtJGPGQ>
    <xme:lj0fa5BXA2u4SN3GZI6zqAdRGJB0iW7Nh8fSXxEyosFIlu9fFXVNqWGVFYuHihva0
    tHKsanp2bJovUflGVdiZmDqYf9CTlkSBu0i5ku1Zzju3LBCxr4>
X-ME-Received: <xmr:lj0fa0dmZL09e4W_sK3XJird9kbnqPONr8mN1s-04_wauBioUa6rk_zNeTMY-AaD70O_TOB70tYR3HwZ-rp7dGOxEwmiShmj9A>
X-ME-Proxy-Cause: dmFkZTFEOJ7hYMkYnziZzRjmbsi9w/k9xHfBh+u+1OUu14IzpzMFEnVTeIFhvOxyiFcdHs
    SaLDhLDcGoYvvMzH6UbzJLWdkBW5V0MZNU0m2Oei2mYoALyaafukjBb3Oaxqw2RieG0Mpy
    m4Wexr+dhoOOVdhvbRjzMj2WAmpUi+MzE9aAEMqer6/so788+6t94PVMkZMabqt/jRaQUI
    bvxuNLAkZO+0n3j2wW/HrN2zje/Gw+lucqvO/PlkrOwpk++jb0rBw53aFOL6xN8M2/sJZQ
    zMylR7LgtZV9Fo6N/C0NrcGkZt/g5fmstOfkRCRyO4PBMcuLBf2D6NwefGUbTWvhsVktik
    eyg6d+8HHXNAv6meaQIupOwaPegOIAgbNzGYKMmZ31UDfT88o/x8dSP0N2K/63J8BlRIGD
    +6UhG5taS0oNonneal+bN3XNL5a/pPr9onXoOsYA0lkRtwyub49sNeAiINYQr+RuSUpT4B
    ueKkefIup0gb7F/AUJ0QvhoWsEbIKuJqrxfnVqwLIfX168Ogy5Zyt6ifSgkEvpI4vJxHjR
    ULCuY7R6/Zyso/33uP8NVaxxY2Iz7ekZyOr4Jgnj732CyNKAxG71/LaSC8wJOqa7VPIWi6
    M4F57QDvuAK54h81ZzgpeliHXCtncNOLtv0sbLSTteZOuKcXgZoIy42K6kNA
X-ME-Proxy: <xmx:lj0fawN0ACjRJ7FZ2uMhBl72fsBUEOKzrY210PsBpjlCIZFr7DWchA>
    <xmx:lj0fa8KlbiVnYLmfWC7-xVJW2sZObNgMz9DfV2i0vYXKoOj2iXoAqQ>
    <xmx:lj0fa4LdmERQIeQZIWsKcDLSuxYNKZ-mka17pzDgZhpZ1FKf4GG24Q>
    <xmx:lj0fa-5stP46NO9fZlPGhHLqbBPctMAfHI5WN5njdIit2Qk0--QfjQ>
    <xmx:lj0fa31gkXkDBl8owrOedmpW8IgqshnLyblGWWjwNqlcfPyLdOB86pj7>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 19:51:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH v2 7/7] repack: support --filter=blob:none with
 --drop-filtered
In-Reply-To: <6feec1786f8eaeff947b4f94d4c2770a8efa9a16.1797014251.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Fri, 11 Dec 2026 18:37:31
	+0000")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
	<6feec1786f8eaeff947b4f94d4c2770a8efa9a16.1797014251.git.gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 09:51:33 +0900
Message-ID: <xmqq1p7kit0q.fsf@gitster.g>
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
> Since 1e746b00aa (builtin/repack: add --drop-filtered and --dry-run
> options, 2026-08-14), "git repack --drop-filtered" only accepts
> --filter=blob:limit=<n>, even though --filter=blob:none is the most
> common partial-clone filter. Combined with preserving HEAD and worktree
> blobs, --filter=blob:none lets partial clones evict all historical
> promisor blobs regardless of size while keeping checked-out and locally
> created blobs intact.
>
> Allow --filter=blob:none alongside --filter=blob:limit=<n>. When using
> --filter=blob:none, every promisor blob is a drop candidate, so insert
> matching blobs directly into the drop set during the pack-order scan
> instead of building an intermediate set and filtering it again. Keep
> --filter=blob:limit=<n> on list_objects_filter__filter_oidset() rather
> than requesting sizes during pack iteration, which would resolve delta
> sizes for non-blob objects too and duplicate filter logic outside
> list-objects-filter.c.
>
> Signed-off-by: Ravi Mistry <rmistry@google.com>
> ---
>  Documentation/git-repack.adoc   |  8 ++--
>  builtin/repack.c                | 11 +++--
>  repack-filtered.c               | 25 ++++++-----
>  t/t7706-repack-drop-filtered.sh | 73 +++++++++++++++++++++++++++++++++
>  4 files changed, 99 insertions(+), 18 deletions(-)
> ...
> @@ -121,9 +122,11 @@ int enumerate_promisor_blobs(struct repository *repo,
>  	 * contains promisor blobs. Direct enumeration via
>  	 * ODB_FOR_EACH_OBJECT_PROMISOR_ONLY is the correct approach.
>  	 */
> +	target = (filter->choice == LOFC_BLOB_NONE)
> +		? to_drop : &all_promisor_blobs;
> +
>  	ret = odb_for_each_object(repo->objects, &req,
> -				  collect_promisor_blob, &all_promisor_blobs,
> -				  flags);
> +				  collect_promisor_blob, target, flags);
>  	if (ret) {
>  		if (ret < 0)
>  			ret = error(_("failed to enumerate promisor objects"));
> @@ -131,13 +134,15 @@ int enumerate_promisor_blobs(struct repository *repo,
>  	}
>  
>  	/*
> -	 * Apply the filter to find which blobs exceed the threshold.
> -	 * The caller owns to_drop and is responsible for clearing it.
> +	 * For blob:none, every promisor blob is a drop candidate and was
> +	 * inserted directly into to_drop above. For blob:limit=<n>, apply the
> +	 * size filter to find which blobs exceed the threshold. The caller
> +	 * owns to_drop and is responsible for clearing it.
>  	 */
> -	ret = list_objects_filter__filter_oidset(repo,
> -		filter,
> -		&all_promisor_blobs,
> -		to_drop);
> +	if (filter->choice != LOFC_BLOB_NONE)
> +		ret = list_objects_filter__filter_oidset(repo, filter,
> +							 &all_promisor_blobs,
> +							 to_drop);

With object types already resolved during the pack-order scan, inserting
promisor blobs straight into to_drop avoids building an intermediate set
for blob:none.  Keeping blob:limit on
list_objects_filter__filter_oidset() avoids resolving delta sizes on
commits and trees inside packed_object_info_with_index_pos().

If odb_for_each_object() fails partway through under blob:none, the
caller already clears drop_oids at cleanup, so nothing leaks.

The documentation update and the end-to-end partial-clone test in t7706
confirming eviction, fsck, preservation of HEAD and local blobs, and
lazy re-fetch look solid. 

Looking good.
