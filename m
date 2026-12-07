Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622212;
	b=s0yDcmi+3vTMeYwryQwXa5t1bgxYN7Seae1LJWFhigU3ZxvfDbHDlKIWtYQhjZJEbIhS
	 7M2lhiCkoc5P9xoJaz+eJyCYIO1bknWvyquiQDZSjEb+aTZmgoRsljxqE7QqDZMi1uRF5
	 VjHRXk1DbikrqaYrPGr7kLgEugjK7RyO5m/tWolnsaNK5hV7SLK1z8nKgCYH3WVQpCVlt
	 sbnyjWsxxDPTRnvrBQ3o5KlFNySi0pdWEXfrJYv99bhaVyHSK/R6HhwiVBGqJHPKVM19X
	 c17E50rdeICVT+AoiyA8Wv9l6qkMJHweNFyiUwKI+yNRLgaWWHjKL+dceo0kE+PSMTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622212;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=TFWuM9jHGLA6IawZnr92ZOUJz+4TyLlSxg4iv5TmXq8=;
	b=UzuskuqXS6y8hfKQ1jdp4QielgKZ2U99A3kFfqJRMJoLvLGpgFp5PnGnjuCgVNEYRtDQ
	 kfdr508DIGdC1W9BJdqsllB1+IzNcvI/xaYY125etgyUY5I/AoZTmayiVdYN1inUt7Gsy
	 Eih12u3jYZ9QHhTWDTreOJgIPxUsNnsnm+UZmRQxZDIXMTTd4u/bt10aebhsnWVgK7weA
	 zs1qQMN66erYUhIorTkRcAwKYVYqX+eVvWpyt7CfQDLalXl9TGzs/sGt+apgFTPK15CmV
	 uo5vDxUjTTRrybyecfIU1HILXZdNElLfk7t3rxg6leQZTR90V/mxJmy8hxpZ7vy+InA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PI8Pyvu8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tHBtelJO;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1251F606A335
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 05:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1251F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PI8Pyvu8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tHBtelJO
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 485A11D00160
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:43:31 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Mon, 07 Dec 2026 00:43:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796622210; x=1796708610; bh=TFWuM9jHGL
	A6IawZnr92ZOUJz+4TyLlSxg4iv5TmXq8=; b=PI8Pyvu8Tgr2/8p0GrAcmj0y3R
	aS6DrUksYD06dtOouHPsUzlOhG9kmZNRSEKAvX3OkHA7IHnocmxLpBcQVe6YoDoo
	S1edQj9q9rdxHtcGav/sO8AKUyBAOK8oC2vB/vIjJ4GtC1URMlypWrOv9HWgZboy
	34+6fKxJ5J0/QSFUAnVRPGRLRFiBDp4tyljN/dnVWftHdJOEl4ZJ0H4DG3fjbHFi
	Ar7/LgIHXMJpCjg6W88BBxPAzDa4XKkaXnXDlcOAn/GD7xnrXqKmkNFh4JzxXFzA
	WyqGWQLdqFHrtQ+PQ1IQV+2Loc9UOr1rbZYlRm4+A0oKWNJrF01F50SMPFpQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796622210; x=1796708610; bh=TFWuM9jHGLA6IawZnr92ZOUJz+4TyLlSxg4
	iv5TmXq8=; b=tHBtelJOVZcsKzniFOX3k0z/u2/MxO9N6As4AvlbATNBqARugpc
	MggfSaTkai3EmyScyM79Nw1ExE92500CTizfE/WjKily6l13SsADzwtWKu4nnnE+
	0HMJWqP20WJrIFBhgFOFkWJmGGmMXTI32L6seOC+jrOZWr7+oDdSZkKgv0nmve4C
	o+gHWzrmc92P+FrkGTbRiaGHwQtEyFDC5Uh75OaqLTTWDlKxMmU2qdUrweVzEMQw
	0/gzyrSa9Pl2OLYYkovU/vYDicsPDRUGszCej3cQNJIyiNwhRLelpiypmufCTO/w
	I3O0ewFPNwP5I4+XNewDyGXiU/DlouSRAgg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796622210; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UbuaGjCuvl/0JvsdVaQ/c9uHcSA+grFAa/cUVFsRvoXP0HF
	eyT/RmDJ3SblbMkCYN896jioMZvPfKUY0oUO2kbNHDyNumHNlZHVlb+cvZ9esHPF
	VmfmDTl+yqH2+GTjATQWWaQlSWqPuJMIRD5PeQqH0sNA3Tbs6YIldyiDH7tfmuA4
	8cnPv/qfEsvs027QEqasfC8aVzbot/czXKTdPfJWSxMhUorpxpjda1jIr3Rw/4YY
	WuW35QBdOhNCmT/AXEJOHj67iUIEqr+pq0sIo/0X6LRrIzJarka7e7BJgQm0oiPx
	DsrCsxUNqVDrOyoagrIUvJVbbCxrdp/EWnAdNpg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:vEi7fhWoeM3m+fL2JrHonD+gjYJyuuAQ6NHMmtjkFwE=:8jPI48cA7Y26YGbR3XDOtTmcRvnVCHQfAt2td4eHYJ8=;
X-ME-Sender: <xms:gkcWa4AXc92gA9xGKBdWv0vcr36wtoySeMFz-niP30fUBjHDwhyl4g>
    <xme:gkcWaxboSnbIRu11dNrDRwkaXMan0QvTEkTb0VTGuvwbJTUagXsSHIx4ckJSKGQEy
    Xtvwjrj4tzODK4OUgEOSe1M7Uy-nnixBl8PWCCabuYSNlpUcO3FeXc>
X-ME-Received: <xmr:gkcWaz4ow1Vvxa_hhZz2t6UWZBXB0rmJLbGVurAk-LDzVS2lSBkVz9udxJuv1wwdlNFXvoR0CKNJdJdMkGAHBNccLtnKJRx5VVxo>
X-ME-Proxy-Cause: dmFkZTEvBBb3Vq6PvjNA1LmLlqeMxjrpPvvx2GbyOYEph3DhpvhO3bG6Y703OAjHLUcjYn
    jP5Gm9nR0Ylw/WzFQXjIoWewamA9qWAeqiaxsQ7dHQuJx7R3wB92TxBbJkwnD7kWw41vu8
    BvMenzxxPn8LWGzauGWzVxPeOYfiuOYk9CHupQCV+E03tS1ovu0sZ+KcYSOR7xjHqBOe1S
    HPvk+guw98TInkwjIDbPTt7mklwuQC33vfjPIsyPBGrkpF9OYQngHGncBklStMOSU+b8cr
    TfWdnTjrKfZl3XEKIIhZgbIVqUYjRDGG8IimUnxh0XhPTBARB0JKHGaMTaR4TuoJnJiaJY
    bFWROlSI3eQ0OmBqq7VA9TzQnefhgcFX5eECnnoym81w3zHCz2vyIqkXFnTLsbckqhK0RV
    /Xs2ABPbqXg7rCObSuHCYki7P2kedC5And5dXxTaNA47omlrVbERDzG7Qfqx5vL//NtdR3
    Y/8N7edY7MH11QTcPvEaYk6p/isXBBtY+sESEoNFBQNTsGmRm+Qd1hZGt0gzhF3WmkUtSd
    LFYheYCD9060MxGltiecvU19cDDFgSQAdYRZrrx/qfEKHWtoYGRY7xDLCWdHVh8B9G/mFD
    FUTUCulRvFYSqI7IDjOiGtth3Q/rUj00INJzqtu7lIdTMi8Xc7ttWqVGbtYw
X-ME-Proxy: <xmx:gkcWa6YACT3lJRs9-w_SE2ytagOV8n2AA-adJc96F4P5xYNpOOxzNg>
    <xmx:gkcWa6gniNXjjHaaGElvLGoO3mNatveq3tQE6PeYlzbj5zjW_5X1YA>
    <xmx:gkcWaz8sdoGgB4Tbeic51kGr7ykDGQodK_06Y18-9qTD-VCL128FcQ>
    <xmx:gkcWa9q4Xg2Ci0CApB5X6voF7wEM3W8U8rrKiomnRiXqUFcQYLNXNg>
    <xmx:gkcWaxAoe4EcV-GeOKsvMKwLAWIAxz8PmIO_D7kWJ90NcO6vap9n8fD4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 00:43:30 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>,
  Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 2/4] merge-ort: fix whitespace in replayed changes
In-Reply-To: <5ddfdca00e646bdc87b0dd09ffbee2c9398f9b1e.1795996885.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 30 Nov 2026
	00:01:23 +0000")
References: <pull.2511.git.git.1795996885.gitgitgadget@gmail.com>
	<5ddfdca00e646bdc87b0dd09ffbee2c9398f9b1e.1795996885.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 14:43:29 +0900
Message-ID: <xmqqqzft7iim.fsf@gitster.g>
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

> +int ll_merge_fix_whitespace(mmfile_t *result, mmfile_t *ours,
> +			    unsigned ws_rule)
> +{
> +	struct whitespace_fix_data data = { 0 };
> +	struct strbuf fixed = STRBUF_INIT;
> +	xpparam_t xpp = { 0 };
> +	xdemitconf_t xecfg = { .ctxlen = 0 };
> +	xdemitcb_t ecb = {
> +		.out_hunk = mark_whitespace_fix_hunk,
> +		.out_line = no_op_diff_line,
> +		.priv = &data,
> +	};
> +	size_t pos = 0, cut = result->size;
> +	int ret = -1, i = 0;
> +
> +...
> +	strbuf_init(&fixed, result->size);
> +	pos = 0;
> +	for (i = 0; i < data.line_nr; i++) {
> +		size_t end = pos;
> +		while (end < cut && result->ptr[end] != '\n')
> +			end++;
> +		if (end < cut)
> +			end++;
> +		if (data.changed[i])
> +			ws_fix_copy(&fixed, result->ptr + pos, end - pos,
> +				    ws_rule, NULL);
> +		else
> +			strbuf_add(&fixed, result->ptr + pos, end - pos);
> +		pos = end;
> +	}
> +	if (pos < cut)
> +		strbuf_add(&fixed, result->ptr + pos, cut - pos);

Does this check even trigger?  

data.line_nr counts every newline plus any trailing incomplete line
up to result->size and cut <= result->size, pos is already equal to
cut when the loop finishes, no?

> @@ -142,8 +308,22 @@ static enum ll_merge_result ll_xdl_merge(const struct ll_merge_driver *drv_unuse
>  	xmp.ancestor = orig_name;
>  	xmp.file1 = name1;
>  	xmp.file2 = name2;
> -	status = xdl_merge(orig, src1, src2, &xmp, result);
> +	status = xdl_merge(merge_orig, merge_src1, merge_src2, &xmp, result);
>  	ret = (status > 0) ? LL_MERGE_CONFLICT : status;
> +	if (opts->whitespace_fix && status >= 0) {
> +		if (src1_size < src1->size) {
> +			size_t suffix_size = src1->size - src1_size;
> +			result->ptr = xrealloc(result->ptr, result->size + suffix_size);
> +			memcpy(result->ptr + result->size,
> +			       src1->ptr + src1_size, suffix_size);
> +			result->size += suffix_size;
> +		}
> +		if (ll_merge_fix_whitespace(result, src1, opts->whitespace_rule))
> +			ret = LL_MERGE_ERROR;
> +	}

Unconditionally appending src1's trimmed EOF blank lines to result may
not be what you want.

For example, if base has "one\n", upstream has "one\n\n", and the
replayed topic commit changes the file to "one\ntwo" without a trailing
newline, xdl_merge() produces "one\ntwo", and then memcpy() appends "\n"
from src1 directly onto "two", turning an incomplete line into
"one\ntwo\n".

Similarly, if base has "a\none\n\n", upstream modifies the first line to
"A\none\n\n", and topic intentionally deletes the trailing blank line
("a\none\n"), xdl_merge() returns "A\none\n", this block appends "\n"
back, and ll_merge_fix_whitespace() leaves it because it matches src1,
silently reverting topic's deletion.

> @@ -1385,6 +1391,11 @@ static int collect_merge_info_callback(int n,
>  	 * destinations within side2.
>  	 */
>  	if (side1_matches_mbase && filemask == 0x07) {
> +		if (opt->whitespace_fix && S_ISREG(names[2].mode)) {
> +			if (fix_blob_whitespace(opt, &names[0].oid, &names[2].oid,
> +						fullpath))
> +				return -1;
> +		}

Further down in collect_merge_info_callback(), merge-ort has a
trivial-directory-merge optimization.

When side 2 adds a new subdirectory (filemask == 0 && dirmask == 4) or
modifies files only under a subdirectory that side 1 left matching the
merge base (side1_matches_mbase && filemask == 0), the directory is
queued in deferred[MERGE_SIDE2].possible_trivial_merges without
recursing.  In handle_deferred_entries(), if no uncached renames target
that subtree, resolve_trivial_directory_merge() copies the whole tree
OID from side 2 directly, so fix_blob_whitespace() is never invoked for
any file under that subdirectory.  If you want to do a thorough job
fixing whitespaces, you'd need to find a way to somehow go and fix
whitespace issues in such a subdirectory, hopefully without disabling
the optimization altogether.

Similarly, in handle_content_merge(), there is a shortcut

    if (oideq(&a->oid, &b->oid) || oideq(&a->oid, &o->oid))
            oidcpy(&result->oid, &b->oid);

that bypasses merge_3way().

If side 1 only changed a file's mode or renamed the file without
changing its contents, while side 2 edited its contents with whitespace
errors, side1_matches_mbase was false in collect_merge_info_callback()
(or process_renames() left filemask == 7 and match_mask == 0), so
execution reaches handle_content_merge() and copies b->oid without
fixing whitespace.

> @@ -2128,6 +2139,10 @@ static int merge_3way(struct merge_options *opt,
>  	ll_opts.renormalize = opt->renormalize;
>  	ll_opts.extra_marker_size = extra_marker_size;
>  	ll_opts.xdl_opts = opt->xdl_opts;
> +	ll_opts.whitespace_fix = opt->whitespace_fix;
> +	if (ll_opts.whitespace_fix)
> +		ll_opts.whitespace_rule = whitespace_rule(opt->repo->index,
> +							  path);
>  	ll_opts.conflict_style = opt->conflict_style;
>  
>  	if (opt->priv->call_depth) {
> @@ -2180,6 +2195,30 @@ static int merge_3way(struct merge_options *opt,
>  	return merge_status;
>  }
>  
> +static int fix_blob_whitespace(struct merge_options *opt,
> +			       const struct object_id *base_oid,
> +			       struct object_id *result_oid,
> +			       const char *path)
> +{
> +	mmfile_t base = { 0 }, result;
> +	struct object_id fixed_oid;
> +	int ret;
> +
> +	if (!is_null_oid(base_oid))
> +		read_mmblob(&base, opt->repo->objects, base_oid);
> +	read_mmblob(&result, opt->repo->objects, result_oid);
> +	ret = ll_merge_fix_whitespace(&result, &base,
> +				      whitespace_rule(opt->repo->index, path));

There are various issues around fix_blob_whitespace() and its callers in
merge-ort.c; there may be more but I wasn't trying to be exhaustive.

ll_xdl_merge() checks buffer_is_binary() and MAX_XDIFF_SIZE before
merging and delegates binaries to ll_binary_merge().  By contrast, the
three call sites of fix_blob_whitespace() in
collect_merge_info_callback() and process_entry() only check S_ISREG(),
and neither fix_blob_whitespace() nor ll_merge_fix_whitespace() checks
buffer_is_binary() or MAX_XDIFF_SIZE.

A binary regular file added or modified on side 2 (say containing NUL
bytes alongside " \n\n") gets split on '\n' and rewritten by
ws_fix_copy(), corrupting the binary payload, while a blob larger than
MAX_XDIFF_SIZE makes xdi_diff() return -1 and aborts the merge.

opt->repo->index is passed to whitespace_rule() both here and in
merge_3way(), even though merge_3way() and blob_unchanged() use
'&opt->priv->attr_index'.  In-core callers like 'git merge-tree' and
'git replay' do not read opt->repo->index (the header contract in
merge-ort.h notes that the working tree and index are untouched).

Calling fix_blob_whitespace() during collect_merge_info_callback()
writes objects even when '.mergeability_only' is set, and runs during
recursive merge-base consolidation when '.call_depth' is non-zero, which
alters virtual merge bases.
