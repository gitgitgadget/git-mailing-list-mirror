Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905075;
	b=U8frDp/Y6JaKepoBg6jeU/dogCGOHnl2NGBviQ4MvcHoWCnRDyyXioUEvMoh9CaIyjgN
	 p+SRuA4mVjWeBI0nuEkxqQl2knzKNNbVy3AL4sVUyMxPm5ePFn7TsIUCDy4jbyzaJn1B2
	 X4UYiP9vwnjimK964OrZX0HWoiKHSb51sMX+WqtYTli+j/F5HGDBEiSYlxpnhB/0XZx0m
	 usUkwb0CwPB3bTVVlpKSe++P6R+zIAS4Mq14GpszJQ3UueN/p4k06M5NXGYDHHt4ep+ZK
	 kZ6mfa40XfXTQqQ8zR9jkP5eZjwWIhQlFL13Xxqb24HYosHrqNdU8AVTj7DQCWip+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905075;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rxKYtxYl5azpXr9cN1ur7Mo3SJSfNIhQRPmQRmCPoOQ=;
	b=flYF/D3qFUW19ufPWIf++p+OlauCKFqsd9ZE6gBdbou/bV6aZPAbPABEKprGrocbqD7U
	 YHksCrmJ6vEmbX43w2tkLVzpXgtiuK4uh+MC0UBS46qRDhIrFidGNoiC62M9/5PBeC5Zn
	 BnzpfPh0YhDxXwU15OSX3M6wrTqIhw8SA3ER9Q3EoyOqCodjgXSS0258m6dTSSODrmUzE
	 mEmkasAJAhWT3fPK2FQ2gAdEoHgJewvE4dyxVMjA5FC/tZR7eC4n95KTP2/rFDvsHxM2N
	 EbxoLmS9HuIX5RlVW6ZF6KVDeF1ziaIiyvbD1apaViqFnxvC0LwCwAJdhErWyX+ZXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bdOdBGNm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gQWprRZl;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2184606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2184606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bdOdBGNm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gQWprRZl
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E3E941400141
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:17:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 07:17:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796905073; x=1796991473; bh=rxKYtxYl5a
	zpXr9cN1ur7Mo3SJSfNIhQRPmQRmCPoOQ=; b=bdOdBGNmVEhFyAEHk5PSrKMYX1
	zrSeriwkL04pijrBF+Jgr2chbV1+HkMW+xWhTTnQPKUBo6VHUhVXuKWNsp+rwgDl
	KfTDrt1F0yTaZtK7dfRfJOn0Y+Yjt+eGAUfDp9mcyojid6m5NS2vs90OOWVqdEjZ
	/CNNFrFEnFq6dOMVOsl3ktvs20jwc0cCTldi7qVOr0W6nS9unGyi+HZC3OVJHZ+P
	MG9hhF4JRLMFUjABWjD7rbvaqqK+6U5YSXBB8g4kmkogvB4arwoxeHYoxaofAsfT
	IhWtL85R0/cEer+vEk2e30amt40ZYwKKGAPlCJiWlCKZXcpLwYdmDs3S1fOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796905073; x=1796991473; bh=rxKYtxYl5azpXr9cN1ur7Mo3SJSfNIhQRPm
	QRmCPoOQ=; b=gQWprRZlbWrAmOtD2IokgK922jS2UBx2WnImu3rGeA17AOBaa4L
	rTDGkP0w+uLNu8DJGe5YZOrik1O7posaFgd7LEaFLULtbwC5jUmhh2c9OF9G6lF6
	zQikqFgqy00YrUSNm6PNyRSQL6P5GIelQNDh8ZJwQbrnrjlFGXou7sLxIvkqxUAS
	VQ3K37sdARR62b2HwbFGSzS0URYATKkXOEHjDpTgb5HC+kVXizEQlmZzPcfHWdtP
	OhWwPaSrpLCbUr4b8zDMOFj10R9XczI36nhsEx2UvMVdDHReL6G7j2YYNA/lzUn1
	hrYm5uVw7Qb6JX/yd6qy8Wn34dqqC4lRqkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905073; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MIq422t4lOqQBh8Bs8QdKjtjXow3Ygrc7SbKeNP14SPspZo
	MQF9cEZq2HspewM6L6zYPR+6MI7wVXwfQog2J5sI9uZrZwhRRgzMfgeENUGfeeGc
	cUTWjO3SrtJ3RDHhYHvTzabRasDMZK7hP4e/H8MPRlutChLUS9CTeoFkTgJT4XY9
	qRWSlTy03dPVvoQXcWMHsErn8XEsdSvrYsx8v2k/DLBPo16vK/th0R3bFrQy83wu
	welos+PoxLXH+NXB8sTQQ5XANyVoAPIhdhrBhTlbFSOy2VeDI9L3PGhUSRffWI8B
	bjAl9gxtZ1CKPGUFh0BFcX+MdnsV3jx9ddb8A+Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DbWnlkP8xcLfnqANdf4BvgUiD+flBaMTyQ4bZqTESCM=:10L2DCOoETwEkPQRPBKB+SQYetfZC20247jQwUdEsmE=;
X-ME-Sender: <xms:cZgaa3PUGNpbfBmR137kZGUQ1-ESv0l9pu2s4xEPF3scySkLofEYsw>
    <xme:cZgaa39mCZipg8xdj1vjKy3sUIKb9iqrMcC2YFuiR9gIl1lh90Yy659LLDm3njYCG
    IQUI8DsZUW28HIcCa3ffsDUSx1qYJcfn_fhEdLDkZsGCQLz4QaffQ>
X-ME-Received: <xmr:cZgaaz60cwHZbSKxnIHikCYAPr_DhSKBnlTIxJRO__NI1PokLR4POeDjhQSiL__KrzB4hQ>
X-ME-Proxy-Cause: dmFkZTEwnXDSNKAf0RaN7yvjb0GZX5IYLzZOevVxWEh7G4LZw9VKIFT64Xvnuorvo5zGvv
    erCeFo9GTfN20MT/9qvhUUe+nGEzZq9FjQbnYPpuNXUyO/cOMkIsJDl8zystXqWMXIiS2W
    Nn4TOgipBkVJPSIOQhq6Ky1by9Vtgj9lnJJQn4hon2YJwbIwKf4zc8JpYdlwGLmHy+eeMe
    JAhGe4APZA5DLJULrbHT0dOutipbUVdtIXv9T7+kH3h+8kinv/QHJUDg11O+ciq5tN+rxS
    JEM4eVc5xiRlzkAx55E5pBuILVqaHGHSj1aQvCbqQnlhBWeJ2/jxLj5RPDawNm4+4TMEQg
    Ddds8+NqEAflM6K0+w1V9eMM05x7fPDlIwKOiA+u90oCSDMVl1jPQ/lbVKq62Y48UNZkzU
    P8Foku8ghIVlbCas8Zu6CDwXWV4WUsg+RJJnfL2IinFuNr95HXb+0hY3m6FP0b5QjPbFpD
    fy9EAFoWVML8l8Cr8aDOIGaC7dkybXw8vp2gNDvf4ie4YnJKPEJh2b+TNyYhkue23t/Kly
    9Xfm2Nsha8fGEUq0byDSfrJCn1cKB8J40u13k7kEdPcZR0RBrh7YApmQg0FbhrMAvyq+1V
    RDDpk7Eh4dVJFKgNoPrlRa11IoxRjkRpc+0TOT74WNew95utdQso1uxLbF6A
X-ME-Proxy: <xmx:cZgaa227NacQIVOZ4JOB837B2hY_zuWvMfpT2Yo_YXlYKHwCm7PVhQ>
    <xmx:cZgaayA5h7CSdiOluKl9DMOeReEXXLi1T_NhKCPiM_kcKnmvg8zfhw>
    <xmx:cZgaaw3-_a3Yfaggn-bdHF-xdj4ZNr3nQecNnymoidsMeFAlYUBeLQ>
    <xmx:cZgaa0uM9Zz6HRsanZJ3b_Kseomx-W4FG3lxEaSJktv-KgxAvdH7Wg>
    <xmx:cZgaa5-e3CwlmD8teopqLVB16fNe61S4d86d9PdJTxz7fcLVDOx2yC3o>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:17:53 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d96c4905 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 12:17:52 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:17:48 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 4/7] builtin/receive-pack: abort transaction when objects
 are not committed
Message-ID: <axqYbFXa7QEWd0-r@pks.im>
References: <cover.1796848278.git.jltobler@gmail.com>
 <d811307a7b81c4be4bfd4727a3130075a1790b3a.1796848278.git.jltobler@gmail.com>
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
In-Reply-To: <d811307a7b81c4be4bfd4727a3130075a1790b3a.1796848278.git.jltobler@gmail.com>

On Wed, Dec 09, 2026 at 02:51:49PM -0600, Justin Tobler wrote:
> In git-receive-pack(1), objects received from the client are written
> into an ODB transaction which is only committed once all checks have
> passed, right before references are updated. If any of these checks
> fails, `execute_commands()` returns early without committing the

Nit: s/fails/fail/

> transaction, and the caller then finalizes it anyway.

What even happens in the case where we finalize a not-yet-committed
transaction? Is this something we should detect as misuse of the
interface, similar to how we detect invalid state transitions in the ref
transaction?

> This leaves the
> ODB pointing at the freed transaction, and the quarantined objects are
> only removed by the `tmp_objdir` exit handler.

Okay. So the consequence of this is that the temporary object directory
lives longer than it really ought to, but other than that it's mostly
benign as far as I understand? Regardless of that it's good to fix this
of course.

> diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
> index e1cc430d0851..b768d8d03a2c 100644
> --- a/builtin/receive-pack.c
> +++ b/builtin/receive-pack.c
> @@ -2136,18 +2137,19 @@ static void execute_commands(struct command *commands,
>  	for (cmd = commands; cmd && cmd->error_string; cmd = cmd->next)
>  		; /* nothing */
>  	if (!cmd)
> -		return;
> +		goto out;
>  
>  	/*
>  	 * Now we'll start writing out refs, which means the objects need
>  	 * to be in their final positions so that other processes can see them.
>  	 */
> +	committed = 1;

Nit: `committed` is ambiguous as it could be either the objects or the
refs that have been committed.

>  	if (odb_transaction_commit(transaction)) {
>  		for (cmd = commands; cmd; cmd = cmd->next) {
>  			if (!cmd->error_string)
>  				cmd->error_string = "unable to migrate objects to permanent storage";
>  		}
> -		return;
> +		goto out;
>  	}
>  
>  	check_aliased_updates(commands);
> @@ -2172,6 +2174,12 @@ static void execute_commands(struct command *commands,
>  
>  	if (shallow_update)
>  		BUG_if_skipped_connectivity_check(commands, si);
> +
> +	odb_transaction_finalize(transaction);
> +
> +out:
> +	if (!committed)
> +		odb_transaction_abort(transaction);
>  }

This exit path is a bit weird. Would it make more sense to maybe record
whether we had an error and then do something like:

        out:
                if (err < 0)
                    odb_transaction_abort(transaction);
                else
                    odb_transaction_finalize(transaction);

Patrick
