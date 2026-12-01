Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122718;
	b=ZnN3oavoil3la/XWxZcQL0DEgjg17IwwmKCqZLKUuEe8QMm1wvBPFOgtg1NPtLg+VEul
	 owClUnD7G/fCh3DcQv3XU2JD9iham4BEz7q93D/FrmYHOcEtTeE/isboFYNMuPg0OMkhU
	 aATSb/GVqKQqYyVqJWv2bszvirIjtTVLOTEE2z46ZI5O93supc2xKVLKz1qhrwYgmUiwM
	 t1TR+gLwZbK23yjYq5Vk24xUJHNC9cnZKqmQzUPnG1JHXazljJ3Bm8JMgkJ65KNWRWlJk
	 4xaRNbZAT4WXe9VkXw9PfW0Bq0wqLTB30EuG6r5fkXDygHsWtueBB/nNhiS7vrYv+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122718;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hJg1zybT+uSBWLgtmelS1aqRVqdxMvVC/dxQhseajUU=;
	b=vFlPdtp7aLmyNcRkD+9xalqbzvp/e6CkepxUgldcefJAnNZoaVVwj/uUEFKKtTUzV2iC
	 bdpGoPZeQlr6Jc9Rf1ZOoIFg2utoWAWEZX3varMsRqME2d+rXcEMSTdmh0YeEqU0p2yII
	 vM88KEjbhWOMDznNDDTx5kKCTLfArjmXE4s92kN+VjiGD0hQFZrCes7QjxlqyR7zmOtmv
	 3KBAJKM4Iaqsd2/NZ2/JFaYy0Mxl1Q4KQnd1q4nuwaehjyVJAuFYZ0Rr2GwgGtkLPJ7uQ
	 1VRLucUR2K8nIJEdUQIw6MItYrYHEfCNKW/NgcGe6H6ao72zlmpK+cq2RhAJcIDwXLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=tNmVioWP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="H/d9qGuQ";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9416F606A32C
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 10:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9416F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=tNmVioWP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H/d9qGuQ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 23E3B7A05F8
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 05:58:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 01 Dec 2026 05:58:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796122716; x=1796209116; bh=hJg1zybT+u
	SBWLgtmelS1aqRVqdxMvVC/dxQhseajUU=; b=tNmVioWPKRGw/5W9/yzbUwvozA
	btd0PDJUa+HdNhaM7lX+OHNUIs9PhHGLV7UxkTXz3iRJmoL7w8boyN+3jugtZYxQ
	JRR97WrN04/hDCpDOeB4v/hDsPniOrWXD5VH1ogvJZqi58aC91AslIM7+RdwlQQ8
	FseI9DA5m7SzAbZ61WA6T64MB+Y+USSF1XtlnIabHdXmgwt90PtXRFdrW6UztMWF
	3kXkQdElxBKsYcKAUFpJQkQawV3ZrPIQqn3zyYcPx3cHMggfvekVz8/cuHIcQh4a
	kjOdpVOdN42gqpfcZCg3l4waa0mszK3zPI6cCuD2dF2pOHageIikyDofcelw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796122716; x=1796209116; bh=hJg1zybT+uSBWLgtmelS1aqRVqdxMvVC/dx
	QhseajUU=; b=H/d9qGuQ2IA/MxQ6iYM8kVpIz7L81UOAEiF9NUsgh+aPsqtMqN3
	ImTGoQV+VYAtKq/srq7NTvofaMXQWCOnlSVK2GiFpSFCQQiPfdcfAqGxWkwIalsC
	crepFHKUKP9IJ4sI+xaXXk5YBrttKB8h5I5UrWBK75Z/EAM7Naa2ShCYOpBXzFN3
	UKxNMZESok4hsSiU0qRqMgJri47/yWyGgEIjUGBvPzD10Tiod2najrgLf3QblWpC
	8YXmbcPmPG+VQbGT1Fi9D+9OxzBZcQ5NhNag/7wRUg3pFa6Cir3Eydpnoxv9jKup
	Dga+xbz0FPNnpr21aIMcVPf/Ka5Dib4K8mg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796122716; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:F+/QG+n67/uLtNuQmuvMLC2cSM5nQ2zg0Fs1WQiRuIcRZjo
	TYqDlV38ZXT/t3C2yFAlQ/UkwqprIGBi1eyQvqHM3IA/B7HQL90Ooc4noZFi/aIp
	gSwTh9hUiKn4ZAN/+XRPxllIigYq2uIjwK45WZJ/mNib5vEL5av8YH+MrJAfSgBU
	e0SKls4YQFXrHd2xxEjjeEPGppULQZdpgtuirE5Zbeq0EeE8ehb9BX2q+k0Dagmi
	GFBvm1ilwKh2XOE0JsCUFwkvSzJYx2Y4YdqORMkt0ID7ihrx2qSHGlfdAk4nCAe2
	Z03KFa1rpHXRxoRIlcje73x9BcABj7EKx4JgftA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ndgtaXA4FdtBXtYgwg7ZkZuStCN1zD8P4YSAoHs1WgI=:+nfLCGyVIJid/Hxt5I6Mma6h0yt7dh3N1jCededVU3U=;
X-ME-Sender: <xms:XKgOa1Y6JCJJOu2-JCtsG6HfWLFeoCxgxEcBjr7vHE1GCPvTYjKR6w>
    <xme:XKgOaya6sUnPJ2KiMIJxGiGAJInrCZyWcCXH6KDKF5i0L0ezMWpWxiPq7SBtnxOfV
    jIEOJTkQfwuMUCNbDbBkmGqYQZAFXB9pD2iyglXgu3ajiMNJi6F8LQ>
X-ME-Received: <xmr:XKgOa1lcO9FIgNCfs39h54CWmAi4Qgm_4OgXH8trv7k9ZepJMo-LkPK_6TEja6rT0JNk-A>
X-ME-Proxy-Cause: dmFkZTGl4/tLT+kFgdzpZt43HrG5610tynZGllbT0pYz8V9ADXsOX7zZ3ouFJkXX12zmS1
    nFlLuyX9u62CyO+QzPvMptzQ1AuJgnoAkWtOiX88vgClHeP7C1n7WZYYfTvLMJZCdKLgU2
    nGAAUMkOBSmzS+jyoMcs3/je2X13HBBYm11Mq3n8QIa2COeQw/yq7aeC3RXZjJjvo06IqE
    bxfXRGLUkDdC0R15EhM9CGwEhdAGr/+DCS+T3aIe+/hGKjaXEQRgv0qWRSBqEcdcK1sWAQ
    6zkgiJBpRyAiLtApZ4BnuNCB1Wc65Y/7oobdY9qP82O5AohGVowtODgEIHvmgfeeKqwRfs
    mcYTi3BH8a/ti6wExu78Et8OAzm6pu/qTZeGzoUmRDqA1i+CLX8MASp9uC9H2N53TgRvEf
    aJ8VdgT7Y9n2UTdRrtHpq16yb8eHlbPOs3SH/w8nkr4mzOg27FEKoXZuOAhjmnf9vAXdY2
    UMabGV5lXu+5u79Ub76gXdyOrbxxWLRcQgfa765yFNBGB8mW/ImmVocksP2QN0oArBYOT4
    R8MkPFdogbZHGq6kRBtbWEdYFW8QsuPkdgVJDsSQFGRv4D4SOwzXzEOz12hwzf9FFVpMuV
    1a+geHIFoaOthsA2u3Ye4EVVHTSpDZ2uDtwovhIOjbWOkh+uFifXOuUzw1tQ
X-ME-Proxy: <xmx:XKgOa-yQJONA9WkyxVOnqlNYv4PuXkmdrsboRmnbm2MN2m9RWwDAOA>
    <xmx:XKgOazM6HLw6g3shkZofguuuOkD8zyXoczLTwRwq38GN1m8n4cu7YA>
    <xmx:XKgOaySF6vK9um2N7vPyuSrTdsPk9GNbaSnpGbjNhvQ8YGxzz1H2xg>
    <xmx:XKgOaxa7PfKs0I0f3F0tDZPXrPZox1MgiJJCUZIlt_d-ss5qfAau-w>
    <xmx:XKgOa7JqPEH5_yLEWehj0iuXPeqlYkCT7LNzjg1Nrg8WT4JmFfX3qwOI>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 05:58:36 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d17c1e57 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 10:58:35 +0000 (UTC)
Date: Tue, 1 Dec 2026 11:58:32 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 4/5] builtin/multi-pack-index: simplify how common
 options are wired up
Message-ID: <aw6oWC_yENDJjd3h@pks.im>
References: <cover.1796075503.git.jltobler@gmail.com>
 <1c16a0988239253b3695c68c138b4b71ccc00de9.1796075503.git.jltobler@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1c16a0988239253b3695c68c138b4b71ccc00de9.1796075503.git.jltobler@gmail.com>

On Mon, Nov 30, 2026 at 03:55:00PM -0600, Justin Tobler wrote:
> diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
> index 2b4e2f0cce9e..d3881aee6a11 100644
> --- a/builtin/multi-pack-index.c
> +++ b/builtin/multi-pack-index.c
> @@ -100,20 +100,13 @@ static struct odb_source_packed *handle_object_dir_option(struct repository *rep
>  	return dir->packed;
>  }
>  
> -static struct option common_opts[] = {
> -	OPT_CALLBACK(0, "object-dir", &opts.object_dir,
> -	  N_("directory"),
> -	  N_("object directory containing set of packfile and pack-index pairs"),
> -	  parse_object_dir),
> -	OPT_BIT(0, "progress", &opts.flags, N_("force progress reporting"),
> -		MIDX_PROGRESS),
> -	OPT_END(),
> -};
> -
> -static struct option *add_common_options(struct option *prev)
> -{
> -	return parse_options_concat(common_opts, prev);
> -}
> +#define MULTI_PACK_INDEX_COMMON_OPTIONS(opts) \
> +	OPT_CALLBACK(0, "object-dir", &(opts)->object_dir, \
> +	  N_("directory"), \
> +	  N_("object directory containing set of packfile and pack-index pairs"), \
> +	  parse_object_dir), \
> +	OPT_BIT(0, "progress", &(opts)->flags, N_("force progress reporting"), \
> +		MIDX_PROGRESS)

Awesome, exactly what I was hoping for.

> @@ -154,8 +147,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
>  				      const char *prefix,
>  				      struct repository *repo)
>  {
> -	struct option *options;
> -	static struct option builtin_multi_pack_index_write_options[] = {
> +	static struct option options[] = {
>  		OPT_STRING(0, "preferred-pack", &opts.preferred_pack,
>  			   N_("preferred-pack"),
>  			   N_("pack for reuse when computing a multi-pack bitmap")),
> @@ -172,6 +164,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
>  			 N_("write multi-pack index containing only given indexes")),
>  		OPT_FILENAME(0, "refs-snapshot", &opts.refs_snapshot,
>  			     N_("refs snapshot for selecting bitmap commits")),
> +		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
>  		OPT_END(),
>  	};
>  	struct odb_source_packed *packed_source;

I think this causes a slight change in that the common opitons are now
at the end of these options, whereas they have been at the beginning
beforehand. Doesn't really matter much, but it can also easily be
avoided by adding the common options first.

> @@ -380,16 +357,14 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
>  				       const char *prefix,
>  				       struct repository *repo)
>  {
> -	struct option *options;
> -	static struct option builtin_multi_pack_index_repack_options[] = {
> +	static struct option options[] = {
>  		OPT_UNSIGNED(0, "batch-size", &opts.batch_size,
>  		  N_("during repack, collect pack-files of smaller size into a batch that is larger than this size")),
> +		MULTI_PACK_INDEX_COMMON_OPTIONS(&opts),
>  		OPT_END(),
>  	};

Likewise.

Patrick
