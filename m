Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575997;
	b=QOi9ISQCKnOObo75nhsGJ8O1sBWB0yaEyYK2+nozFa3Scz2yQoypujzC+wsjsmC13z3n
	 r2OgGj3wpGS5171SVidEFzudI5VcuXY+ai17RwL5CcW6eNpeaonhpBQIYzYD7v2YFe9ho
	 /tKWCJjE7nNKwcV0fQ+cupHxlFfDq/Won0VON61wU7I0yIAn9m0cwYzK90dnzP9iiKmMg
	 3mZQ1J+F5uzazxdSdGZHIlFCuX2OT3odIFRN2ZPWEfG06Y3WfuEIHZZnxZqT6ZxgxuubK
	 R7w9b86cZWxJ7FRopVzjAqVcfa/euxQRpp5+mhWbH152EdKUWuw9fiAeFqae4Hg6gbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575997;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=24LiwtwI5s2puWfy8XU6QkNpakThQ44nW1HCVjKobYA=;
	b=rnE5Y3ssh8clFdUB19njp8+LmGvlXpb+42oHlr7HI7lDmgcuZ9DRpegFjDStaSMdAQDA
	 V9HpuR8xoRO8gFgNUMermjCQXcStIp+P4EJLNwU9DCz0s1O9SoQ8HUKM4INF62sY6v1rJ
	 hIrgK1/K0+DwMlGjv6cVRBEeSs2LsO0eHbZB3ZtW2ktaTDpjgIBz82dqnC57a0DS7s8PI
	 L/GU+kHqvCUDNqNHGT6+lDve8iG3wpgWYoYWAWr1yozo8CxRil3AEFEfb/ASCc6YGD/w8
	 wDD7MkBqZWjkfgj5BW7307Ahn17auDpV0q9s8ujq2RTFz+arxJoMx/v58i0bR6Ixj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AgneliyA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1Fz22Qfc;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF90606A32E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 06:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF90606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AgneliyA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1Fz22Qfc
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E12187A00DC
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 01:39:55 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Fri, 18 Dec 2026 01:39:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797575995; x=1797662395; bh=24LiwtwI5s
	2puWfy8XU6QkNpakThQ44nW1HCVjKobYA=; b=AgneliyAkeTitUp2HX8Qpxfava
	epGAwBf+91j1QXyNmV4HMrcd1lsokgq+aWWRMXU6sAmJgPHAb/npoVyVGZcgbsM0
	SgAwNcoH+J8+st32rH7nxhsJ4SBWZ+sb+cbD96OzaFkDTQYabbkFCCTzpyZO7pyd
	pq/IeWMQ2yG0Z84bxnZjECG2SJhqhcB2YUpzCMpClr8w4bqEqO/MqH9WjDoE5BvZ
	9ak+shviU2ab8pRP8+H5Tb+4BV/WDP/5GHPOSegN07EQBTp3OeGoPIcsPanDNai6
	G4nBeRIPmJJGVN6QBTkmtNYpvzNTV1Doea3HCB9mi3ZKJbVVlOPvPV+4jefg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797575995; x=1797662395; bh=24LiwtwI5s2puWfy8XU6QkNpakThQ44nW1H
	CVjKobYA=; b=1Fz22QfccGz/g/aKFjTNwY3k1UIgwEwk6F96lNUwGFH8hSVkmaO
	q3UBY3nKY3xsLjszKuZlB293gR07+2r+zr2uoLF0ev2V+Aczf/KR+Zp9am81qG9K
	SrAIzLIdaJiyN0Bi7ET+keeY8D7QfIHBJUoerpyr5ghUTG90Al/LE8/OQY28c0Go
	ldC2G5HtJBLjH2jO9Tq6X75/cT6tHzvxiwp0KoV/R+ORVAc4Oj/peLYB+laBuBck
	tjd/+fT6+7nNkyy/cJnTBzL+ER3vMtPp1X8kuVbJ5IwQtKc3TH0oZo6jfsg4Oihx
	tlvlkup7zovMdi2GxI7i8LPx89tUAtuX3Sg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797575995; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ltqd8M9lZzay8MuB/heUnwwVOI6Wo9hqfmfJ+YuRU6F+kvB
	xDd3wX9Wmvnt2wb/K2nT1i06IiM5VLPxeJm/+cZ5fm5kOXuuFmCQaYvvANj7iaiN
	U9Vuo6EUjO57o4ZoMSDq/HNkuyg3wEfSv6G31fJuylilC7+vHnKmLx/Cbmva8krk
	ek7/lksvhM447RJ5IWyTmlpXJmd5e3dPP9wqtorOBSlByXXCFEAZuuvidTmw4AT1
	L5B+PkF5sXdt60biDBV1JqlZNrSCNtgO9UYBGjy0B2P+18h3chlf19KIjph8Rmoc
	TcxmYVdkyi/gFZFSZ+7Izb8ZmxPG/seczmaH6lQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:c1nTPsLe+n69u+f3Q0GeZk38TZ4+88roU/q7+cq7+f8=:DfzdXIsB9GFVCWVmp+qC3QnVK+GR5My/S2sNnTBNH6g=;
X-ME-Sender: <xms:O9Uka6ZRlonTy4oQTI3H4f511ZicCjX7GppIinT07y1mLlTe_W6aIw>
    <xme:O9Uka0aokj74CodOZkNRN0Z_YyUpsWpAXtNHzh2x2bLTxjJywEbo-yuv8fYBB2Ooc
    gAUJjJIGbxgPsL0m-xls-Bq1GE_cD25i8-dvTcJrgvtdPk0MAWS2Q>
X-ME-Received: <xmr:O9Uka5-XEqo7hZOKHgP1yPRgdg52JFc6cDv1TotkAGyxbd7gj4E0_OkJ2NroiayQpOa0b53yE5B98-Guxf91m_eSdLOH4LWqSg>
X-ME-Proxy-Cause: dmFkZTEOEVWoLctsi3p+FSHV2a1NZJcJoMvKig8n9LYzz1F3HKUeK9RVKUUaHOtG0WCzgt
    CsALpgCHYb1ZpXTMM6K7X9uiDv0BAnKstx4HPeYf5hTtnHodVRo6uxKUAiAHX+HsNvuz4V
    WPMl3u0UbC6JMLsRuB8QHrOaIWsK8o3qfP5olC/fcrYoJX8CLgM0Ds89DNW5mSwLcf/UAw
    WSTbzncxNU93uz0RjaEDhjjOGbTiknRh39xwRBtP10d+DLHs5Rpc3iner2G5Gxrm2twHrG
    izsBn2/FYOidKRv3Pv2py9KgFN2dH4YszNF9HmBbUMQmd1RWD+DWiPY/0wk9khoh/92rHI
    6oQ+YU5O5FwZ8sC2XPjoOP5kPsEKe0x9Ic6rJMjXLzK1rfE8Ec0fQBOjv+84DzaLzxHb2y
    Bceqobb4LriZYa5jvz7ApQTtnaHJGD/2D2jwpbrtqayKz63gbYO5usygNA3Cg/RU0aogj1
    +mYmkxRZqQY8Qly7hj7SKXLZ/FUY4XM1Cvx3/2xZb0H8QP9K4Tti4UI5pgNhqv7HFw73wF
    SOACJCyY1AUr8wpBGCv2Cmx4iFQaCVJee3zqz51ApoTu8zzlmzara8HhWrp200v6Kqn4gr
    MfzVzvtWZQ3CLQjNdktUvnlUOVofMApFowWvinDAxeDAz4ImE29xuChtNIZQ
X-ME-Proxy: <xmx:O9Uka7h215-_Yr5ni_K8_BBvTcR-aTIxfy7gMf7ntvdW-A_kDgPj_Q>
    <xmx:O9UkaxcSSFLETciMjSUnjEUo5zHUEU9OruPTLj030Q4hNuQUKnShsw>
    <xmx:O9Uka6qrurYWSzy7PhFezeAklNZYG0plRdct38XKJfoLLimagzxZ8w>
    <xmx:O9Uka-DmWLgicXQmMjVvVUmli7W8o5y7AJmOiNRBXtTinP1KNXaclg>
    <xmx:O9Uka0cIoJ1EiUEEtV_NUVbM-udpOitrGXz7yngwAKPx4uGjV0FaYS6x>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 01:39:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Brett Wilson via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Brett Wilson <brettw@openai.com>
Subject: Re: [PATCH] diff-lib: fix sparse-index dir/file conflicts
In-Reply-To: <pull.2360.git.1797551262279.gitgitgadget@gmail.com> (Brett
	Wilson via GitGitGadget's message of "Thu, 17 Dec 2026 23:47:42
	+0000")
References: <pull.2360.git.1797551262279.gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 15:39:53 +0900
Message-ID: <xmqq7bh7rt1i.fsf@gitster.g>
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

"Brett Wilson via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Brett Wilson <brettw@openai.com>
>
> When a tree contains a file where the sparse index has a directory,
> unpack_trees() can pass both entries to oneway_diff(). Treating the
> pair as a modification trips the assertion in show_modified() that
> both entries agree on whether they are sparse directories.

Mentioning an example command that hits the assertion (such as "git diff
<tree>" or "git diff --cached <tree>") in the first paragraph might help
readers spot the user-facing symptom quickly.
>
> Process the file as a deletion and the sparse directory as an
> addition. This lets each path go through its own pathspec check and
> uses the existing logic to show additions for the individual files.

Wonderful.

> An alternative would be to change compare_entry() to avoid pairing these
> entries in the first place. But other callbacks like twoway_merge()
> explicitly handle these pairs to resolve dir/file conflicts during
> checkout.

It may not be a bad idea to see how hard such a clean-up would be, and
how much code we could remove from the downstream consumers like
oneway_diff() and twoway_merge() to simplify them, but that can wait.

> Signed-off-by: Brett Wilson <brettw@openai.com>
> ---
>     diff-lib: fix sparse-index dir/file conflicts
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2360%2Fopenai%2Fbw%2Fdiff-sparse-directory-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2360/openai/bw/diff-sparse-directory-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2360
>
>  diff-lib.c                               | 16 ++++++++++++++++
>  t/t1092-sparse-checkout-compatibility.sh |  5 +++++
>  2 files changed, 21 insertions(+)
>
> diff --git a/diff-lib.c b/diff-lib.c
> index b644154397..647c701658 100644
> --- a/diff-lib.c
> +++ b/diff-lib.c
> @@ -535,6 +535,22 @@ static int oneway_diff(const struct cache_entry * const *src,
>  	if (!idx && !tree)
>  		BUG("oneway_diff with neither idx nor tree");
>  
> +	/*
> +	 * Unpack-trees can pair a file in the tree with a sparse directory
> +	 * in the index. Diff the two paths separately so each gets its own
> +	 * pathspec check and the directory is shown as individual additions.
> +	 *
> +	 * Note that in the reverse case (dir in tree), unpack_trees() already
> +	 * handles the conflict via df_conflict_entry.
> +	 */
> +	if (idx && tree && S_ISSPARSEDIR(idx->ce_mode) &&
> +	    !S_ISSPARSEDIR(tree->ce_mode)) {
> +		const struct cache_entry *deleted[] = { NULL, tree };
> +		if (oneway_diff(deleted, o))
> +			return -1;
> +		tree = NULL;
> +	}
> +

Placing this right after the '.df_conflict_entry' and BUG() guards
ensures both idx and tree are valid cache entries here, and
S_ISSPARSEDIR() only matches S_IFDIR so regular files, symlinks, and
gitlinks in the tree all take this branch.

In the recursive call with deleted[], idx is NULL so oneway_diff()
cannot re-enter this block.  Checking prefix and ce_path_match() on
tree before clearing tree to NULL and continuing with idx also avoids
the pre-existing hazard where ce_path_match() previously inspected
idx even for tree.  For example, when diffing a tree containing file
"folder1" against a sparse index with directory "folder1/" under the
pathspec ":(exclude)folder1/", file "folder1" does not match the
exclude pattern and is emitted as a deletion, while "folder1/" matches
and is excluded.  If diff_can_quit_early() triggers on that deletion,
oneway_diff() sets '.exiting_early' and returns -1, which propagates
cleanly out of this outer call.

The comment about the reverse case also holds.  In unpack_single_entry()
in unpack-trees.c, a directory in the tree is only exempted from
directory/file conflict handling when the index has no entry or already
holds a sparse directory:

	if (mask == dirmask &&
	    (*is_new_sparse_dir || (src[0] && S_ISSPARSEDIR(src[0]->ce_mode))))
		conflicts = 0;

When the index instead holds a regular file, symlink, or gitlink,
unpack_trees() sets the tree side to '.df_conflict_entry' (which
oneway_diff() turns into NULL) and recurses into the tree directory,
so show_modified() will never see a non-sparse idx paired with a
sparse-directory tree.

OK, sounds about right.  Let me queue the patch and see if others have
any comments.

Thanks.

