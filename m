Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622210;
	b=la4+ETB3HbYAtrIL11OnHyMJFWLl+anSqEIT1EDYvUpGuGLNZClOdplgYtkIQC5x7B6c
	 3XDvvUsztc0tr0dey4vSy4P8Iau6cvklpFPstDhNZYoQdV9oo+uLAK4cU7kqDJTVh8tnh
	 +novV0eT3n0jGHg+bD2WF9XSYmSpeFZTsJqrztvMS5Am641rFXG5ejZzCAliifEdRXQOC
	 LwxN7xb0BFRe95DuzD/TP8WEjzUyzW71QIck0mXmdMS8ODRUrf125qQzwPH3MskID8mzH
	 TvWCcnzAtOG98m86pn6n/kMroKsA90BRtnXNewAWDFACQ29P3bK52BlPbrMJpUnYYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622210;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=zGw06AW526gL2x73umZJDu7L4HUZrVuNpCBJdxxNd2E=;
	b=uGkYBSK9JfDPa93QSpoIYMCSt588JtV8LblWyDHqN3fJYvGmiwAxPMduiBg6KShoti5E
	 pWg3UK3H+yWi9q35c4V329wHgXvX5FtcvCvmI2K6DfajmSvqItqhZxYJ40ljDj6Gq940X
	 YrSggxflTJnOOjaPfXBusRYVuFUQ1v+HCKjeuat+4xCahaD/zR7jqwGN0IO34+APeCAue
	 cvJ3bgMrblJIRjYS9iNmitcBFP9BY8tAxU7a1YLE4bRyA54QsoyLJXcgbXsh9XTExWMwa
	 nLnOPkpN69Xwvt8lHBNhhyiOnVVW3ii9Jmkl2zccvxb9rq1SuGYnH4Z/zKIEHEI+Iag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=puzW5pcN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=08hsI9nZ;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F19606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 05:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=puzW5pcN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=08hsI9nZ
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id EAB1D7A00F3
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:43:28 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 00:43:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796622208; x=1796708608; bh=zGw06AW526
	gL2x73umZJDu7L4HUZrVuNpCBJdxxNd2E=; b=puzW5pcNIA0EQR9Ii+BOaiR8zn
	8COXLzKhhCFNEGOCkbpP2FM0U489JQVbURt1HB8Qhvpd4I/gSPu2QK8aQtycMLKD
	Uc42njAqNo6whWmw+lQCIbLiCN3FXMsMAo5M5NTlkKQbjbShJ4WN+JXSlr+FVJAs
	G198CESr0LGX+1matJEfUbHqw7g6Ig0xQiwiv5dJMC0sdyi4iCS0qSmt4fReTzUX
	b+tumZ6cc7fpVrv79RTQLK680J8/sHY5Q3M+JjgbMzXDQe5mccaKHh3XEC3FGmNx
	V1zCeDlbm9qwEJO/pGDfujsaNNGrq2b+faEWQpbTuEg7S+DidZWBv5OMcQZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796622208; x=1796708608; bh=zGw06AW526gL2x73umZJDu7L4HUZrVuNpCB
	JdxxNd2E=; b=08hsI9nZNUd9ddaV10cBSH5ALUy5klK4hQNV2NmtjaDodwn7LZ6
	YmnS7yLZuUwMGWvl+bgUZktWcQtL909LLzHULGWl2FMMI0cZrHw3eUy2msV6whBg
	ls8X26ZzTbkVSJmy2RuuL2Y4dIga8/B116+I/aZgf0OX4ChCFI5LN4CMXnWbqgTq
	iIb9NaZSrnAoMxXIGRBQFSR1dxTFqqsZHgs2crq43C4gXeRHswvTEwAq7MasdWeu
	+4ARMC5v/oRk6oTLGoP8iORwuVkZCTeQf2KLmiSvbNbMSKSGQR1IYu5BrXDSn1hB
	e3EVSkMAMb7Vgw+jYU8vwoGD5Ueg/3wwstw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796622208; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:GK8eWyHYbVjE5rvAhedD1lopZqhsQ5/E3n6cVqig8hYMq4M
	7vvKrpBXhv5jvOze3iFip5IY9hPMPhoAbB0BCTTTd9u2W4gF25kTCxENmX98Ro4K
	DsV7ObvYLJcLOQ+rRkcO0e+XYAFub+JcSqn8TORH7uWiKUsLJ7f3+fpKdy5qrnhb
	hywntfRMRKjjsaVN5XIqHjyE0uJujtSadPikFvN+dyHNcUuwJW/Ec/I+HKdCXshg
	5h/bkQsvFzHUBmLcsQC4QUvcU0M0jr8cvkmUVtpqbXIMe0MUwPUAPcoslXck8ghj
	GZVsnUU73DCB9ar08ThZ12I+3XrbpIIYek8pIdA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:eIspntqaeYOw+Wy2g5d5fLMXrFuisiVQMXFDgq0LpYM=:HS7aJUOUnd8DRhj+N2Nw3g25Ha59WK//Mxcf5xm5erU=;
X-ME-Sender: <xms:gEcWa2QlXozqrT_rKCUCoG4EXuLSbDopItYSyABQYJ0tuHUd5zIyTg>
    <xme:gEcWayqqCqUEiOvWW1mEdaBn0F_-Z5S-y1uMPHaraq-ctxZhI0CUe0vV2tG2W_8Zl
    xvuITnS1yJYpEeTkzjv9f8znp5XEvyn3RAbFTPQBSU7cNaig3QGFU5o>
X-ME-Received: <xmr:gEcWa8LCNsjeSErtHp7LFtzTRweM4Cr5vmwP5gxjDR_IoRreXHMwkW_IQsTdbkL2othg59bRVa8ck-aPNeCgGXK3VFjZkWWw6h46>
X-ME-Proxy-Cause: dmFkZTEvBBb3Vq6PvjNA1LmLlqeMxjrpPvvx2GbyOYEph3DhpvhO3bG6Y703OAjHLUcjYn
    jP5Gm9nR0Ylw/WzFQXjIoWewamA9qWAeqiaxsQ7dHQuJx7R3wB92TxBbJkwnD7kWw41vu8
    BvMenzxxPn8LWGzauGWzVxPeOYfiuOYk9CHupQCV+E03tS1ovu0sZ+KcYSOR7xjHqBOe1S
    HPvk+guw98TInkwjIDbPTt7mklwuQC33vfjPIsyPBGrkpF9OYQngHGncBklStMOSU+b8cr
    TfWdnTjrKfZl3XEKIIhZgbIVqUYjRDGG8IimUnxh0XhPTBARB0JKHGaMTaR4TuoJnJiaL1
    TrgIDCD4LrrbUCVgor2M3htuQh82K2TmPz03LbOSaTPChweTtyJa0UixvLG4DftVlAqAu2
    G5i7z0zF3zsuX1f+t3bwEJNZoofxSuYfVyk0wQykaJQAELCSvFBUAJHqsL1Mn5pONiX9y/
    yN9srXBAK1gV4EWqqTpAKTwgKTPyBMJ1jowwPi03lwTj9Q5Fx4/v9y/QZfCptMHSy2bUp4
    qSrsgzvHB2ANkJrq0c5bys1ntx64gu0THmn493qUWnDGNYL5nnrVtiSg9x5pb1Nhk3JSeo
    Bi+6ijNtQP9k5KIDPkUCiQN3R03o7fuhqvt2s9fCJvDfKN40iOk2R8WLhniA
X-ME-Proxy: <xmx:gEcWa9pixL4YQ3nKt1-Pz9LX_uW8JqNDE6kTy1XvSkR0zeUgaefPYA>
    <xmx:gEcWa8yvewzTldQqe4dtZjMw4P1-9f0hP4U1rbU3cDwUUfrogpC35A>
    <xmx:gEcWa5N7p2weea95b7R_JEa_XOiuJgs4kmZ5Kkpc8KVISvjQW77d0g>
    <xmx:gEcWa573EniwmEnXIoMdjhs9-pN0EiUnedzSNdN6FniEx3tisT579w>
    <xmx:gEcWawRSdT8vH8etS5TSXsAPunTSzBSvMtxlJ2bigM-VdFZTuOIMB0p->
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 00:43:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>,
  Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 1/4] xdiff: support transformed records in merge matching
In-Reply-To: <279ec378886f3ffce3690f7fcd3a8d5e3916d62a.1795996885.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 30 Nov 2026
	00:01:22 +0000")
References: <pull.2511.git.git.1795996885.gitgitgadget@gmail.com>
	<279ec378886f3ffce3690f7fcd3a8d5e3916d62a.1795996885.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 14:43:26 +0900
Message-ID: <xmqqv7557iip.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> The merge backend compares lines from both sides before deciding whether
> changes overlap.  Whitespace fixes can make otherwise identical lines
> differ, so let xdiff compare transformed records while retaining the
> original records for output.
>
> Add an optional line transformation to xdiff's record preparation and use
> the transformed bytes for hashing and matching.  Keeping transformation
> separate from the source records lets callers normalize only for matching
> without changing unchanged text in the result.

Keeping transformed bytes separate from the source records is a clean
way to preserve untouched context in merge output.  A few subtle bugs
show up when tracing how line_transform interacts with xdiff flags,
fallbacks, and fast paths.

> Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
> ---
>  xdiff/xdiff.h    |  4 ++++
>  xdiff/xmerge.c   | 16 ++++++--------
>  xdiff/xprepare.c | 57 +++++++++++++++++++++++++++++++++++++++---------
>  xdiff/xtypes.h   |  2 ++
>  xdiff/xutils.c   | 14 ++++++++++++
>  xdiff/xutils.h   |  2 ++
>  6 files changed, 76 insertions(+), 19 deletions(-)
>
> diff --git a/xdiff/xdiff.h b/xdiff/xdiff.h
> index 8fa513fc4e..07c15c630e 100644
> --- a/xdiff/xdiff.h
> +++ b/xdiff/xdiff.h
> @@ -73,6 +73,8 @@ typedef struct s_mmfile {
>  	size_t size;
>  } mmfile_t;
>  
> +typedef int (*xdl_line_transform_fn)(const char *, long, int, char **, long *, void *);
> +

It would help to document the memory ownership contract for this
callback in xdiff/xdiff.h.  Because xdl_prepare_ctx() assigns
'.match_ptr' only when the callback returns >= 0 and xdl_free_ctx()
releases '.match_ptr' with free(), callers need to know that the
transformed buffer must be free()-able and must not be leaked on
error.

> diff --git a/xdiff/xprepare.c b/xdiff/xprepare.c
> ...
> @@ -133,6 +137,9 @@ static int xdl_classify_record(unsigned int pass, xdlclassifier_t *cf, xrecord_t
>  
>  static void xdl_free_ctx(xdfile_t *xdf)
>  {
> +	size_t i;

Style.  Please leave a blank line between the decl block at the
beginning of a function and the first statement.

> +	for (i = 0; i < xdf->nrec; i++)
> +		free(xdf->recs[i].match_ptr);

Why not xdl_free(), which everybody else seems to use?

> +			if (xpp->line_transform) {
> +				if (xpp->line_transform((const char *)prev, line_size,
> +						is_eof, &transformed,
> +						&transformed_size,
> +						xpp->line_transform_data) < 0)
> +					goto abort;
> +				crec->match_ptr = transformed;
> +				crec->match_size = (size_t)transformed_size;
> +				transformed_ptr = (uint8_t *)transformed;
> +				hav = xdl_hash_record_verbatim(&transformed_ptr,
> +					transformed_ptr + transformed_size);
> +			}

Doesn't hashing the transformed line with xdl_hash_record_verbatim()
create a mismatch whenever XDF_WHITESPACE_FLAGS is also set in
xpp->flags?  xdl_init_classifier() copies xpp->flags into cf->flags,
and both xdl_classify_record() and xdl_recmatch_records() pass those
flags to xdl_recmatch().  Wouldn't xdl_hash_record_verbatim() the
correct thing to use here, rather than calling xdl_hash_record()
with the same xpp->flags?

It may be problematic to add random members for line-transform to
s_xpparam structure.  In init_merge_options(), merge-ort chooses
XDF_HISTOGRAM_DIFF by default.  When xhistogram.c hits its chain
limit (64 identical lines in a region, such as repeated "}" lines)
and calls fall_back_to_classic_diff(), that helper zeroes a fresh
xpparam_t, drops '.line_transform', and calls xdl_fall_back_diff()
on raw untransformed '.ptr' slices

    memset(&xpparam, 0, sizeof(xpparam));
    xpparam.flags = xpp->flags & ~XDF_DIFF_ALGORITHM_MASK;
    return xdl_fall_back_diff(env, &xpparam, line1, count1, line2, count2);

The same thing happens in xpatience.c:fall_back_to_classic_diff()
and in xdiffi.c:xdl_change_compact() when a histogram change group
shifts.  In all three places, line_transform is silently lost on the
fallback sub-diff, causing whitespace-normalized context lines to
conflict.

Note also that if xdl_fall_back_diff() or xdl_refine_conflicts() in
xdiff/xmerge.c runs line_transform on a slice of the file,
xdl_prepare_ctx() computes is_eof = (cur + line_size == top)
relative to the slice end rather than the real end of the input
buffer.

Finally, in xdiff/xmerge.c:xdl_merge(), the early shortcut

    if (!xscr1) {
            ...
            memcpy(result->ptr, mf2->ptr, mf2->size);

assumes an empty edit script means mf1 is byte-for-byte identical to
orig.  With line_transform, orig and mf1 may match even though mf1
intentionally changed whitespace on an untouched line.  This
condition !xscr1 triggers and copies mf2 verbatim, silently dropping
mf1's whitespace edit.
