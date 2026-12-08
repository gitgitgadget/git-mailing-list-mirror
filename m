Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712142;
	b=YyDMpYmczblwAy18A/1mEwW3PXyWKOuHN1gik2gVWOqXicNYjfZMhLLx9WzacXy/PzPR
	 O1Sy8KrT4apTSWSIURAZdo0kX7ppBW7MkpRdBHniEeC4mIp5kdyMcdwu1QFa/35TjSsbz
	 boDH1rwZIi1O9/YCv5VY8sHi/n4b43U7bkLWqPvQOG+JlOoq0c4i0ufrpjyk5PQ4+Lag0
	 gyq8Yov7P2AoKK+uV2+ngUmyXsucbH24pryNc4xIxna3W6IVrAhUUBfz7NmmeSG1Y6Iu8
	 bmqhSSVUIQ8CIL4OcbdUa1kq10X1C5eZQG+Cr5tRRtmx++hBeS3SarAx/FGs3tvHjNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712142;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cxTrV2yslxN3e79T8WtE8MfVvdcHR59XKLCEFV5+r1c=;
	b=N2DgP49SXQicJ7LIy7N5YJ4DKfcJ25qQMNheap/rEpCoGqo1bfGAYeA6FAKoAe1drhIM
	 umpxhpdpmu7tnsCxmlZgfGT54A/KI+45+bYxwP2QwjNDfLbCUHA0EOdwAIDlbmqADJ8PT
	 zD6GHuErzjqsv3Ko/efnGRKEXhLOpc3HNaKPqw1vIsZ6JmK7eF0+niJQqMCMa0ZUDXbIi
	 2QlTpNKR/FUmRqJexn1JuLlG0g61i+rLcK7tfeYjFyuV+ROpTbeUQCrrx6FGF2bYAySVv
	 cNcfXpcV4ynwLx6bquhap/3um7ihmkDEX+NRzCvp53XInm4H4ygESJqkNL1zTDRZtuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=e4nyUXDk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2QCRUe5e;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56470606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 06:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=e4nyUXDk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2QCRUe5e
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id AC9B11D0016E
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 01:42:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 01:42:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796712141; x=1796798541; bh=cxTrV2yslx
	N3e79T8WtE8MfVvdcHR59XKLCEFV5+r1c=; b=e4nyUXDkrxCBZiHx9LCdrEHnQS
	OZ/DN1L9lCgdL1EcDWxAkKhnISkPVLuHmpxPzeQ5Wmb2kLtjEtJb0up5z9vz9tA7
	7TaLf4gpGew/k9W8WXyA+uvg5qh6zS5WR4c3UK/niL1wcVfzrES68oXtLPSqbFfN
	L5onE7bFw+GZvdqx6FhcVWwFxZ5FT5b4FK3Nk0Us4prlJ4tJKBQ7f0X169LuZdwd
	YXfb2HvJ13BDroIn8hDKDhAEiQhiFQ3iiTzZSr8G9Pnla1OqDDQwkGTfBao22cTY
	sgGGNhNiki0J2YZQwghjVaXy1d73QglxwNY0uP7tCkKZL1RhWItXKJ7dTM2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796712141; x=1796798541; bh=cxTrV2yslxN3e79T8WtE8MfVvdcHR59XKLC
	EFV5+r1c=; b=2QCRUe5esdY5lZECOA/dNV8WueGo0EccSdZkMTDMdVDLyGWH+ym
	pI8TbH7dJWsvMKDn5zMUW2K3kQ/DEiN6tTQpARzI4+Q1MjiS2c7rU2MDlFz8ZEt5
	DGE1RpmLiDvyO2GH32kbOTgo7bTv+kPKvYPDTYUtskjpDm1cMGE9gOvpUTV7ruzX
	apGECKCk1kmr1t5shGCMJV2l1SU2mIArK7Qh6UWAmNR4LTb8sPJi5rp0dM3i4so+
	4BPkUWKicin9bor5b5p3iyuQ/u7w46VidAVzAbNjJeq1zqD9iyZkcMxBeEDxakTf
	OgytiR4rnkwSpu02j1jrUfAfRFw3Uuq32cg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796712141; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:j1NrRyxWFssdp1Rg3IENvCH7gIL61nSB0ql/TF4gMfG5Bi0
	+X1BBtnXfyM5K/FAqcj1sNi/qRpqXjBk+6ecLJtQhYM3S2dAbIUcTeLysvH3zDsK
	QUSzswhd0xpjskkQb9IJpTGMVQoPUrtsyr7u0NCyinK+sMvet8y+1ugZ7NR/4rF9
	RfL2ggabw7gfykU6lX6kFNbT69+gjJc8entqDKYChYtZyVMwxbtiIGq1WD6ae+JB
	iq9UQ6qZLIv1L70Ar8BQC0Y0uwpxlCuFdo60KPQ8ngbeYWt/jzAdxYzumvKeI4Qi
	nJN5G6YKfuc/GCKhknIrVrIRJABLVBmi3ml+HmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QDQtJIRr0myhqZ1LvvdoSuLEST7DWVXV9XM+a9av7Hc=:+AFwHL1rODhLdYBG/J0ILUNnk3/q6KDSMQ5XDycaW3M=;
X-ME-Sender: <xms:zaYXazuEbw4JzlJukSSTjCNfB2S2alvCjtlBtQgat3PiNiYOfP8R3Q>
    <xme:zaYXa75GfhjCtx4AWvS6_zmVCOP9x6zLw_dEo3slANFdmq6UAKpd7AR_dY6QQEJjR
    cwxKhZIQ3zK4U1CwMWOTFUIH0TmvlY63hg2rWnS3DDnU24mxdiWLs8>
X-ME-Received: <xmr:zaYXa0Lb-BDYkp3sysEYmJtmLNBeYRg6ox7Ykr6qLVaUxxuWGhWVlA>
X-ME-Proxy-Cause: dmFkZTGlaB+5baNk7cOqkdcBlOjmU1HCnlzaJyrrPBgJ9da0x26bg4+ofCKwxTgBvfkVuJ
    BakNbPYIEUMhZYPpMSHEHUQPnwaDR/0Dl1QoMmLfyi7fE5WASlpG4rajkt1YH+AX3t22/+
    l+m4ud5auiUwdM6iQ0UbHosvy3wvzL0DqLorbXJgr78kaZTisTGNTlAAu+cCRPqNyjQqsE
    6fJVS8BdWE+yfkPi9MQxz2hE9tFk47OZlDCf88FC2sZevXUwRvtooBf4+KxtX0Ocua5qD2
    5QTZI8P0WOHJRR2oUCpEVgYfXEvtBj4yxPjp7oeqUc8RBbhbPzuYnAiTFQRvJ7eQcoQjeo
    WtBjlH/W8CgNnRTiIggfj3AVnrOaiX5npF2LdU4QdY49deuZXJZkvckDFd1pZFuJR4Ujvd
    3wyRW7wTLT68YIc0YvA66HVzKqqSXaE4jZVctd0kQ9XWgdlL7QUDawI2k1P0jNTAtieXRp
    aupANEpGutpGpjpX8xAxGzjKfVtAUBI6/nZ+rXw/0+g/CfcBdGXfABMe1YUN5CMTQ6VfOo
    szhWn4zxn+K0Sml160v8ftG4Ck0w3qiZaOmjXd1r4XUkGJtGtN2bN9BqJOIaWCSEB4rMg2
    CAZiZffhyBzpoJrFad9W2+IOm36Uww3fHJUokD6isxHxM/rIl29zLpmjSmjA
X-ME-Proxy: <xmx:zaYXa74qlRTVtykgajmvedP8WealjuGCF17_IYGUafrt_3Q3bXfOlw>
    <xmx:zaYXa3xic137Nfe93PC3wmMBRu3Jx9MDSKY2ygH9UYXabfO2qkI2Ig>
    <xmx:zaYXa_bXfdHhP-BuMfGc98IZxnBcxaXGArO32rdNu5IefKPYCYHJ4g>
    <xmx:zaYXa5QBNxsv2YLLsf_yV1Kva8bVpE2kAAroHTbjo2p51d62OycdWQ>
    <xmx:zaYXa0w2lZaFf53gr0Dfpg15MScqd_gVZzKPXOeRFQdIRxOFsXR3pxAc>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 01:42:20 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f7eb6145 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 06:42:19 +0000 (UTC)
Date: Tue, 8 Dec 2026 07:42:15 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3 3/3] refs/files: sync symbolic refs to disk
Message-ID: <axemx0cfoErGhqNV@pks.im>
References: <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207180319.75257-1-amanganapathy@gmail.com>
 <20261207180319.75257-4-amanganapathy@gmail.com>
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
In-Reply-To: <20261207180319.75257-4-amanganapathy@gmail.com>

On Mon, Dec 07, 2026 at 10:03:19AM -0800, Aman Ganapathy wrote:
> diff --git a/refs/files-backend.c b/refs/files-backend.c
> index ae12d61471..a87d0ab861 100644
> --- a/refs/files-backend.c
> +++ b/refs/files-backend.c
> @@ -2198,13 +2198,17 @@ static int create_ref_symlink(struct ref_lock *lock, const char *target)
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
> +	    fsync_component(FSYNC_COMPONENT_REFERENCE, fileno(fp)) < 0) {
>  		strbuf_addf(err, "unable to write to %s: %s",
>  			     get_lock_file_path(&lock->lk), strerror(errno));
>  		return -1;

Okay, this now uses fileno(3p) instead of asking the lock for the file
descriptor. I'm quite indifferent whether we retrieve it from the file
stream or from the lock, either work just fine.

> diff --git a/t/t0600-reffiles-backend.sh b/t/t0600-reffiles-backend.sh
> index 26385aab7d..14c752b9a8 100755
> --- a/t/t0600-reffiles-backend.sh
> +++ b/t/t0600-reffiles-backend.sh
> @@ -580,4 +580,16 @@ test_expect_success 'deleting root and packed refs in one transaction requires p
>  	)
>  '
>  
> +test_expect_success 'symref updates are synced' '
> +	test_when_finished "rm -rf repo trace2.txt" &&
> +	git init repo &&
> +	test_commit -C repo initial &&
> +
> +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -C repo -c core.fsync=reference \
> +		-c core.fsyncMethod=fsync symbolic-ref HEAD refs/heads/other &&
> +	test_trace2_counter fsync hardware-flush 1 <trace2.txt
> +'

And here we now use the new helper function.

I'm quite happy with the shape of this series, thanks!

Patrick
