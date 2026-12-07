Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631355;
	b=EzE9Xdne4TXjKZhNXdkcf0bFB2MzAsza4mvDpSGrxNlNAu9JGF6wvjYdGVs6I0mGf+9k
	 YahmRUCz86zY1iJFJgHv5F4rxvzqBlub1EPfnzACFnoEwcxJvvDd4sSpzqfK2MW1YjxVU
	 1IS88bFzBVK1uE5xMK6oDT4i+6CnwYcg/cCkMTQ/KPK3qiBdh6xW5shnBLwhXBOKlhsIX
	 qxNnHVA4vxRIgTmf4Voe8i81LdiLxrz90p6++1gUq8qlPSjVG3uib3APL8IHjql5PBqbz
	 19RpaFWx/9CEBln1cxTHcP9kO+uz+RQKgPAwWRFyBw1e9fID/Y2AUw/KrIFgpU1wIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631355;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2tW7g2P+nqgNE3GO3LXcuFub4slQs+hzJF3FPgaZPH4=;
	b=0qDySTU2YX1OCOxCshYck+q5HU2LAUBVN/TOCDpf8N6FlRGOTm5X0uRWiU58XgTtJt2D
	 LHtT9ZM2argk7DSvcvnnSTENj1aKkUObpXDE8Rj1MV9tcPFfOL9bQtcMriIVFvsx2m0m7
	 vjSNwYLXlg7nvV9kXIwLhxEqlWCmgwzg+2gQxrMub1vAYJtAYTrGmLekSQ6uK/08aaxah
	 u0pJ0of5w3iFVVh2Z5cq84mYzeOl7hycSlSG/23T6+j8+aSiJq+w6PNBp8Tdz1Bfj/1dq
	 lnuMQKQ6t1mnYTqULoPSoPbQ4mR1hPm6/LRVCbfD1ZlfxQpAdjEf7yPOJkt6QW8ZQpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S8hbESbV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V8Q1gYcH;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEA2606A322
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=S8hbESbV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V8Q1gYcH
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id B9A271D001AB
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 03:15:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 03:15:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796631353; x=1796717753; bh=2tW7g2P+nq
	gNE3GO3LXcuFub4slQs+hzJF3FPgaZPH4=; b=S8hbESbV88M4YsBF++9JPdOvAL
	FKVz3SHJu2Jzl/FNj7ZngpFz48bpsEaFydax0cjnFbvgr3JIYuzTGJ8zebLiXGfI
	lXDj383+QzpA5x4tcCFsTVFWz/BAe4Q7OLLDtsTaFxIqr/+lYT2oV7wLnTKZ/O8e
	RUPjdOga4kcRgnEd1X/F3WaSFOATbaLtDxk4b3jI0gnf04touk6/2aI71GhuCOKB
	X2r0rzbxTJlBqT8iyecW9CvX198QC5egj1RyU492O1Wj93HtLhqm8UvWxAE5OT0A
	yet2FLjkusuY5nBM4XTvHhwMJuWUp1K3DNJs0tyB9HiR2MV0boC840M3XR6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796631353; x=1796717753; bh=2tW7g2P+nqgNE3GO3LXcuFub4slQs+hzJF3
	FPgaZPH4=; b=V8Q1gYcHAS4PU+4m4v7Od1rpT1HHveg9g5RdVp18BOIqFbQ+GGv
	DCYx9m/9uEkolCvUaJYIWaRKAvaNYsbuC+gw5c1zkeshtNf7Fpt3uBrEntn8eIzh
	IAcAO2GBznJBxutfmxvO28m1ZOVxzGdfiVTnxqTt+HMVuIk5rHlq+kFQaJ0t34Cz
	8qlDz6qspMsPLK5oyktzRLv/GkMCZCg7f2uSm6MKUzj3M955uWgHkxqHL1yO7Enj
	CsFPWzxTDD4Wj95UY2HGLmW7AIo6+p24HfBofd/ezgF7r9Ydsymuvhx9jsp3JXbQ
	3f2C/yh1Q/cMyzgKq+dni+uWy5DSf3PhalQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796631353; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:AW3JVpS8x0f7JzSWjToZzpHCym4ETULk7WHau4SSJKApthD
	dOPHKLl5knG1MlfYVyLqxAx0M6WqVzwofS8HVXP4H6X1RJEZIvPJ0p568CGUf6bC
	YwMipd/Ou2lKNmD0Gu2pa/Vu6PNszvGX91qHeb2zDP6itAWHm0N6yuM/AlGiwCCU
	Myq+nEufAHAY11RkW8QETdDWdMdrXTKNN4UnHiOaguDSe3/m4OzgA0ezRKg6dmtt
	qLdioemFpK7jAcVXNFdz+g0wTpr4OEcDRR1VDVP3tgaf3GIXogvZFAmaY09dPgd1
	b4wRbfDZmpaNFNbqPyXK+UnuiP0/vlxUHFQiQaw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:v+9+XlUUxQMNP/aKkQbEclLBxabBb7sCSp+sXh3Zpnk=:e8WQO162k0FjQhxpLMsADelk2aReWGZ4KADGkWE1Q2s=;
X-ME-Sender: <xms:OWsWa8hiMZX-y1B87dPGWNezps8AqiYo69yJirXBVyHzyZNK-L1N0w>
    <xme:OWsWa8e2-BZBMTArlNhlFqlwyuzL5SWuVZ2Q7QCd4LJlcEXFDZjjLuFeUy4HTXpLy
    Z19-vUpNbDbCKvsGXI9dpxC_3VHLqM97k6JyueH3e1o7mRdvEBAWzk>
X-ME-Received: <xmr:OWsWaxelDoLqF0BN_edCWcglmn52VHcycK-F7D0cvKFujGlyij1iBCgROuBX31VAmNKzC7c>
X-ME-Proxy-Cause: dmFkZTFkSkoKsVEARjjYagdVZ2Dd6Pk2qiAgrS0eSG8hhorSRU6+RyxJvfPwq09squ2wDU
    EQFeUMpcJysrZmvFlIbUj09aUIZ3DC7xrNIWsK719/5VSE5aTrV/Sa2aXJhKD0nD3a3zfa
    YFeJjO7+cSXg5ADvLCthO2EWa82ibC+SY8ub7ClbcFnHlNpXmGRKFs/vRRxwUJFXVjv8E8
    P7EnhcS5THd/oAzh1+RTWtYkOXHGoWQZhNr3EUstHzJ1/tBBp5iR3GCmozsMq9829Ln6R8
    upu4vKXGQNS1Rn4NgCvP4ifF1LI/xl3AsqollAMX6Nvr9XTV93TZhrGl7+aWojh9g2L2Mq
    e97YHzgrI5QtY373oL/yFMpdug7xt1HuzAsNIvWhYuDoM+wGcc7elsTjwxC9rduRo8TDx+
    jdGq13pBPvDuBtLeAgb97K8hj6bShlFIEkTy0UGl3dWhnAWwGdQdfy0DQNnEDZ4awySJrL
    taPOHo4yw3CqeB8wIWY91X8dSO7DB21R1a2ScqhC7SKfzSPKrbrVxNXg9rtJC3vuCZwN+h
    5jCJ97UddhmtTAqem6CV8War8/ryla8WGx1DecLsoHnrZRM3RVQKdGcNwaKQB2zghvMxD0
    ji7yvSOAR8dXmhAUSlSpLi7uYVLyruKErAQJ8DjljSgPakY13x/ZoaQT/5UQ
X-ME-Proxy: <xmx:OWsWa294jZSPAl9sPxfn3XjVIuM3ZsaGwg9BAijSAdh3jtImKUGMsg>
    <xmx:OWsWa9l8JQ0hE2tVua07Z-Dq0kJQGTQAulokFJxyEFjBRMktZ8A6Cg>
    <xmx:OWsWa4-fvpcBsijAKIHdcRe5B_RKDTHgW9TvIRLT_Ytjn68GExlf0w>
    <xmx:OWsWa7lzK2eyNOmGmuxa1axMljcoq-zG5isSTQLmuz4dhdM2a1K6nw>
    <xmx:OWsWa8f_fPGEjWKe4Za-2ZdW_nIvyNocdg553vkOVwjAOrM3gOn4IUdT>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 03:15:52 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ec5ca486 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 08:15:50 +0000 (UTC)
Date: Mon, 7 Dec 2026 09:15:45 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com
Subject: Re: [PATCH v2 2/2] refs/files: sync symbolic refs to disk
Message-ID: <axZrMZecTbposY1r@pks.im>
References: <xmqqik16f1s3.fsf@gitster.g>
 <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207050325.23756-3-amanganapathy@gmail.com>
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
In-Reply-To: <20261207050325.23756-3-amanganapathy@gmail.com>

On Sun, Dec 06, 2026 at 09:03:25PM -0800, Aman Ganapathy wrote:
> diff --git a/refs/files-backend.c b/refs/files-backend.c
> index ae12d61471..b166d4c8e8 100644
> --- a/refs/files-backend.c
> +++ b/refs/files-backend.c
> @@ -2198,13 +2198,18 @@ static int create_ref_symlink(struct ref_lock *lock, const char *target)
>  static int create_symref_lock(struct ref_lock *lock, const char *target,
>  			      struct strbuf *err)
>  {
> -	if (!fdopen_lock_file(&lock->lk, "w")) {
> +	FILE *fp = fdopen_lock_file(&lock->lk, "w");
> +
> +	if (!fp) {
>  		strbuf_addf(err, "unable to fdopen %s: %s",
>  			     get_lock_file_path(&lock->lk), strerror(errno));
>  		return -1;
>  	}
>  
> -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
> +	if (fprintf(fp, "ref: %s\n", target) < 0 ||
> +	    fflush(fp) ||
> +	    fsync_component(FSYNC_COMPONENT_REFERENCE,
> +			    get_lock_file_fd(&lock->lk)) < 0) {
>  		strbuf_addf(err, "unable to write to %s: %s",
>  			     get_lock_file_path(&lock->lk), strerror(errno));
>  		return -1;

And this now got adapted to to also store the variable locally first,
and thus we can fflush the stream directly. Makes sense, too.

> diff --git a/t/t0600-reffiles-backend.sh b/t/t0600-reffiles-backend.sh
> index 26385aab7d..1aceb19bfb 100755
> --- a/t/t0600-reffiles-backend.sh
> +++ b/t/t0600-reffiles-backend.sh
> @@ -580,4 +580,33 @@ test_expect_success 'deleting root and packed refs in one transaction requires p
>  	)
>  '
>  
> +check_fsync_events () {
> +	local trace="$1" &&
> +	shift &&
> +
> +	cat >expect &&
> +	sed -n \
> +		-e '/^{"event":"counter",.*"category":"fsync",/ {
> +			s/.*"category":"fsync",//;
> +			s/}$//;
> +			p;
> +		}' \
> +		<"$trace" >actual &&
> +	test_cmp expect actual
> +}
> +
> +test_expect_success 'symref updates are synced' '
> +	test_when_finished "rm -rf repo trace2.txt" &&
> +	git init repo &&
> +	test_commit -C repo initial &&
> +
> +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -C repo -c core.fsync=reference \
> +		-c core.fsyncMethod=fsync symbolic-ref HEAD refs/heads/other &&
> +	check_fsync_events trace2.txt <<-EOF
> +	"name":"hardware-flush","count":1
> +	EOF
> +'

The question whether we can avoid `check_fsync_events()` in favor of
`test_trace2_data()` still applies.

Patrick
