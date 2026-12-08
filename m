Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723780;
	b=jcIJNxcKdcuP2sl0MnROBHhA98k/v8I1IHbnBHiJszyDKQ+ffpKOHn1EJ+VNS37WcGEn
	 m/XOYMAPiSfEj/nVH/Md/WZL/XN5645FEg28e7I+fNlPThcTD5KNOfMSunqzLfREwDZ4v
	 sL7gYD111/gxDHAYfQFjSQyoiXCdlOl5Z84CkauVEY/JkazQRHGsPqFYFhol3cIqobIl7
	 42q7DuwdbhHCrlLdEN+MyGuUIyDWSol4RuG7D/eGnLNsiW+9TfSE8QQTWXP1RqHAz0Sbo
	 05chChBNG7sb6Zd/qvJolqnx7PNN4E5z35vFKfza3GtpAycwIu5uhSEVqKzFPmui66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723780;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=K7cDRjcQRfbTCd7BGad4ntxCRZfDDmcLTcTBsdUGEhQ=;
	b=D/2ZvO1B5Z4XSoYyn7mIU8UhhrRo36YZ4Y88EgOgYGtfcwKZqJBx2IwCdsgPw2zstZ0X
	 JK0EpGJ09zLAzmkxwtoduzY0sM7RWhraSumNS6/sLxZr9UW6q/fOi7FeTyqpn5tIdnNSj
	 RtAmNcwm9Fg6942C97pIDhD3ugz68eqmomto4mhKhUTsmAJRhgUYK3WXuJoIdHbgzw949
	 WoYteKazQwXwB7fqoLIPHwyv9ROBDkjqeGlE/6Wk80C/C4FusO9H9c6qHZWUxiEkqptQY
	 aSihldz9BfgTsNcpXA18hAeBCrVAXD0adVzmdM35d2vJbqdAogMHcaKq69MhWM/NuWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="j/+2fCd5";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="E3i6/noY";
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7432606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7432606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=j/+2fCd5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E3i6/noY
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 38ED21D002E3
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 04:56:19 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 04:56:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796723778; x=1796810178; bh=K7cDRjcQRf
	bTCd7BGad4ntxCRZfDDmcLTcTBsdUGEhQ=; b=j/+2fCd5Yg3XbX3upY5PEDm66l
	FmYTif19UXP4e9bh9+If3OEXdcYeeagcYS22xVKqvwPTvuvZnoHTL0nqG6JjFbIH
	fxKtjvT48gkdw3eAxO3GgY32+mGqi3AV6J6c+NnBXBU82itluIZvTzggdIUfftSv
	TY5T8vcKu/I1hhOh9MoIIP/WYX/b4+ToV77Vg5KU4Gc0Mi72ruDnhcCRaZJdW4Gj
	nTVkmEAdWqJ8oys0zbPfGy+M2Gh2PtBVg7rK/VcuYhp5kZtvs4P1V/klqcZsG2mY
	nD2ajRhh/SXrMtV6day8jJnp/QDIuDOtLRn7l8/rz2XTMf5CKcoOpOOze+XA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796723778; x=1796810178; bh=K7cDRjcQRfbTCd7BGad4ntxCRZfDDmcLTcT
	BsdUGEhQ=; b=E3i6/noY38xuN0dtBAa/4iO2xd4nd6xZ0NWAoUsPwWwtCpFtmAS
	IFQpl5PQq/fPthEa4OXEykc0i4tczTRpO9RXsaZT6UeVsyet1R/EhSUfliE+tgHE
	0tqWV5bqS6hzWZc/XagwoontPSWUr1nYydyPCnjdS7CTNCHXs+fbovYx0pGlWgKr
	rzJeMgtpfrz/h9ZZOOyh4UrNIXOq11wB0Ij84xlVisgUz08Ly+UwGp2FUAsTZZ8s
	VEnpibPneYZ1T1z91pvpYnlccbNY+kGbOKwvBEkB1RX5GTl9JJ4kXZ9FDzpI8HU5
	YeviPbZ/qpi6atHkstRDbK1+TTW49VbSdxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796723778; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SYCbEwkkFxSuw6zgZvHkWkqnZIomzjFvwB/8CrrHbIFzJZh
	UmMOceuoVDq/6HCp0e19rPEDMcuMNjvqECVRLHmZx24zZFsXwCCy8JINqd4KiSg0
	4SXCH9ec7Fpd70kSYAHkPP0fkzSfzGz8LPOYO8yCrxAX2zJhuRottL7ylB6ykkwK
	z9HccCwy/xxUfuWu8Wl/WnA6ZhXHQm82bSsuwUDQLmHob01hRxFP4qbgh5Zjj2cw
	3ihGa1iawbE+7lCGJ6EYfKmCahnsv6VecvEp5PTt1l9eXL+GEugioGFXaWqULkVK
	QmM6c2/XLwymSOS8PrVoSOVtSUOavoRMaKMJKlw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/dVY8KpvKTmpJFR76H7iLVV6vHF4K3pTgHWq6ytdaOQ=:2LTc/xM28o+fEhvXnpjEMbfPNK1LRIJlwTw6EyEQprE=;
X-ME-Sender: <xms:QtQXaylHl0Ep5dxbbHeUZ-nnYqPFujENQntoA-Tqp7QSsKq_GBy2NQ>
    <xme:QtQXa44djY06hfxis-U5n7Wqpu3iNZrkLP3xnwoKgQ_uutJp8oYY7UM0D18kXvsuh
    93lHp8a7d_V3WNUwMKSYkGDJU-esdNKpmWEOcdYvc0TTPV_ir2l6CQ>
X-ME-Received: <xmr:QtQXa23nFwSITkB4JOGwLzQMDydWZoRqoYftzkR82wzdz895IEIcDHzM8iy8ipJ-AN-bJgUInr_wOe8G24iKjAw1FZFE63ONuwaw>
X-ME-Proxy-Cause: dmFkZTEuL6ZyhC89wUOuxcRrGRrZfWu+siqonKNm4G5dWTXdQ+3Yh3sbA41YjJciVKd2S2
    vetSLBroQWPmIPAtj7TVzhNVexv8XGh9LlkefAqQSjlEIjtLPrisonqro+O/Gf6fRklL+k
    4EOboDdKMmcS+OTkTsA19jkLAz4Ov3yBlJ8E0yjqEsozDmJ+3vFuxu+MEPwbMy5BEF8fQ0
    D84vo3H5cB0qWLOlXjGQ/zxQTL+udgRZU/pKwOBPSt4t49edg03VOwfNomV776t/W25MUm
    yRqmjLG23TqR7xsGt5eHTMrk6PZd24JWnyYGPu4Wg5rypiJxz2+RUzQ79tbkNyWX8L24G7
    Yqx6rDpRPorn514nOOwCFrpYqsviY5ikm4XDBRCRerBf3taYPK7M563YbmsqnktDZhCyze
    JVAJGBzTfQC8x+lOYw6TUANIalhdfU7aciVusggFlyiiSM5tkbwzp3LTd9I/aE5rQDbdF4
    b+z7WX5E3c66rrbm4hz/UWXlDJXIgqeZqhyWnwkwrHc+yKtjBH0aVgPqrZ8AUeX5TtDbDQ
    uvP/pdJZ6lEFjhtaAloLWGTClUUYNq/2aWXTU0HCRVKrj/LScvLRTcnwuUY1DM5BUF6a4s
    c+/ztR+AA74uq8Jjq7Ktzk5gk/p5LkTtXHIongE2VnTPd/hJgCQtFYZqDshA
X-ME-Proxy: <xmx:QtQXazGVfosC2wxaigNcj6Pr_cNt02mSDSB7i9Kigme-vuqCcW-O8w>
    <xmx:QtQXa1gaWk7nuHz7JZHBGUfbJl8fxUlQ1nPTvPDm8lRyq4juA8ozDQ>
    <xmx:QtQXa2BF4MmJO2bGlFyRJz-NsWZaENC8KS0f71j3UhyiDx8LoBG9RQ>
    <xmx:QtQXa3QaFSpWPJg1GvB7Op4mQZWs_Wzo8ET3P95TBJ-X8JhMQCDTSw>
    <xmx:QtQXa9Md2RwZTowLdp3_MSHEBMM2uzSli-NLphix4kFtqHRTrrg4cFc8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 04:56:18 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH 2/7] repack: reject incompatible options with
 --drop-filtered
In-Reply-To: <5d556a9ef190c0c28edba364ff9d1343a6291607.1796672422.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Mon, 07 Dec 2026 19:40:17
	+0000")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<5d556a9ef190c0c28edba364ff9d1343a6291607.1796672422.git.gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 18:56:17 +0900
Message-ID: <xmqq8q20xfi6.fsf@gitster.g>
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
> Several repack options defeat or conflict with --drop-filtered:
>
>  - -A and --unpack-unreachable loosen objects omitted from the new pack,
>    turning dropped promisor blobs into loose objects instead of removing
>    them.
>
>  - -k/--keep-unreachable and --cruft copy omitted objects into the
>    non-promisor or cruft pack instead of dropping them.
>
>  - --geometric conflicts with -a, which --drop-filtered requires, and
>    should fail before --dry-run walks the object database.
>
>  - --write-midx=incremental leaves existing MIDX-covered packs on disk,
>    so dropped blobs are not reclaimed while surviving objects are
>    duplicated.
>
>  - --pack-kept-objects copies objects out of .keep packs while leaving
>    the .keep packs on disk, preventing filtered blobs in them from being
>    reclaimed.

A very well reasoned set of options that are incompatible with the
'--drop-filtered' feature.  Reading the sequence of calls to
die_for_incompatible_opt2() made me wonder if we want an optN() variant
that extends the interface in a different direction[*], but it is quite
outside the scope of this change.


> diff --git a/builtin/repack.c b/builtin/repack.c
> index 6c089c6faf..d28d1bfb19 100644
> --- a/builtin/repack.c
> +++ b/builtin/repack.c
> @@ -187,6 +187,7 @@ int cmd_repack(int argc,
>  	const char *opt_window_memory = NULL;
>  	const char *opt_depth = NULL;
>  	const char *opt_threads = NULL;
> +	int opt_pack_kept_objects = -1;
>  	unsigned long combine_cruft_below_size = 0ul;
>  
>  	struct option builtin_repack_options[] = {
> @@ -240,7 +241,7 @@ int cmd_repack(int argc,
>  		OPT_UNSIGNED(0, "max-pack-size", &po_args.max_pack_size,
>  			     N_("maximum size of each packfile")),
>  		OPT_PARSE_LIST_OBJECTS_FILTER(&po_args.filter_options),
> -		OPT_BOOL(0, "pack-kept-objects", &po_args.pack_kept_objects,
> +		OPT_BOOL(0, "pack-kept-objects", &opt_pack_kept_objects,
>  				N_("repack objects in packs marked with .keep")),
>  		OPT_STRING_LIST(0, "keep-pack", &keep_pack_list, N_("name"),
>  				N_("do not repack this pack")),
> @@ -282,9 +283,30 @@ int cmd_repack(int argc,
>  	po_args.window_memory = xstrdup_or_null(opt_window_memory);
>  	po_args.depth = xstrdup_or_null(opt_depth);
>  	po_args.threads = xstrdup_or_null(opt_threads);
> +	if (opt_pack_kept_objects >= 0)
> +		po_args.pack_kept_objects = opt_pack_kept_objects;

The changes in the above three hunks lets us tell the difference between
'--pack-kept-objects' given from the command line and the
repack.packKeptObjects configuration variable.  We do want to complain
on an explicit request on the command line, while neutering incompatible
settings given from the configuration file, with or without a warning.

Presumably, when the handling of '--write-bitmap-index' vs
{repack,pack}.writeBitmaps was written, we needed to solve exactly the
same issue, right?  The structure this patch uses, without having to
have an extra global write_bitmaps_given, looks a lot nicer.

>  	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> -		!!filter_to, "--filter-to");
> +				  !!filter_to, "--filter-to");

Thanks for aligning these ;-).

> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  pack_everything & LOOSEN_UNREACHABLE, "-A");
> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  !!unpack_unreachable, "--unpack-unreachable");
> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  keep_unreachable, "-k/--keep-unreachable");
> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  pack_everything & PACK_CRUFT, "--cruft");
> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  !!geometry.split_factor, "--geometric");
> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  write_midx == REPACK_WRITE_MIDX_INCREMENTAL,
> +				  "--write-midx=incremental");
> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  opt_pack_kept_objects > 0,
> +				  "--pack-kept-objects");
> +	die_for_incompatible_opt2(drop_filtered, "--drop-filtered",
> +				  write_bitmaps_given && write_bitmaps > 0,
> +				  "--write-bitmap-index");

OK.

>  	if (dry_run && !drop_filtered)
>  		die(_("--dry-run only takes effect with --drop-filtered"));
> @@ -303,15 +325,6 @@ int cmd_repack(int argc,
>  		if (po_args.filter_options.choice != LOFC_BLOB_LIMIT)
>  			die(_("--drop-filtered only supports --filter=blob:limit=<n> for now"));
>  
> -		/*
> -		 * An explicit -b on the command line is a conflict we have to
> -		 * report; a bitmap setting from config is silently overridden
> -		 * for the duration of the command.
> -		 */
> -		if (write_bitmaps_given && write_bitmaps > 0)
> -			die(_("options '%s' and '%s' cannot be used together"),
> -				"--drop-filtered", "--write-bitmap-index");
> -
>  		/*
>  		 * Without a promisor remote there is nowhere to re-fetch the
>  		 * dropped objects from, so dropping them would be permanent
> @@ -347,7 +360,13 @@ int cmd_repack(int argc,
>  			wt_status_state_free_buffers(&state);
>  		}
>  
> +		/*
> +		 * Explicit -b or --pack-kept-objects on the command line were
> +		 * rejected above; silently override config-derived settings
> +		 * for the duration of the command.
> +		 */
>  		write_bitmaps = 0;
> +		po_args.pack_kept_objects = 0;

OK.  The above two hunks all happen inside "if (drop_filtered) {" block,
and these make sense.  I wonder if the bodies of these huge "if (cond)
{" blocks should become their own helper function, so that we can tell
which part of the logic flow we are looking at from the function name on
the hunk header.  Again totally outside the scope of this patch.

Looking good.
