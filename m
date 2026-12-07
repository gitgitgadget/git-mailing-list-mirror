Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631359;
	b=EHFaN7NRdJcZwsRYdjr+t+uytXUqSecjCejb5qOmIIoyr5V7/c3dY14bs0XuNlUbYxCE
	 47YUia/NtCEsVvHuUd0HNOf9zQ/ZOtzk3K2PKe7kc41hoVGZFDDNZJR0WEn8fCSnf/wNf
	 oDyA0zRcyTMkrtbnv9JluBYYqsj/BNBe6tw3Xl+/wiNk+Tik+vU8YbGwk8KGOxkEfJZ1I
	 akumUnA44I4CJcNfIk33aXAPp0QJqn0Yx1L9IYcXrOn3UYA+CqkgfYAikiAlG4SimekqF
	 xXZzJc28/sDLi/U+9fkuuqQF4yFezkyFeAYQh254tQlhgJqvdKFxaP+sudZsgBVLSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631359;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qYSoo8jjdVQ1QvSZ/yVUdJw9yKNmXawAo0lc5tl+bvA=;
	b=PHPjqP8mZ80vlKw2Ja//wqJtBxR6qKVnqHnROeOL9qIcwB4JxHuD1BALFcR1b+E1kZE3
	 a8o1hYqSWyHq1RE9+8fsYAupDZeW+RRKxgGwpMAia+RpPCQqaJDCeZ+Auth/5Y05NVDEa
	 5ebvOCFTnGJJYBLySVp1A96jmZK2L3fdQlBHCeF5uCbqh/7O27o2Ky/989raHr3bCPu/V
	 eM435zyGVCKtuEYSG7jb4CnI0OLqkNhNA/iZgZ0YnGoXGvPf//EN7tn8KkGpbOKS8PSGR
	 OPIsBzx4SDaHUuoxY236EUgSinLqs1UMUoFmt0e11w1WhwU3KNkjCAbC0hpA2Vltnvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=LWuiDE5g;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fZQMWJRN;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5011606A322
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5011606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=LWuiDE5g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fZQMWJRN
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 1519B1D00188
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 03:15:58 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 03:15:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796631357; x=1796717757; bh=qYSoo8jjdV
	Q1QvSZ/yVUdJw9yKNmXawAo0lc5tl+bvA=; b=LWuiDE5gZFI5ibhMzbO5bmUG2Z
	eYZVwTLy+Y4G+8BfxVOttMEDpwbIrHjjoaMPfDroJgECqMJDSwHXg0q4imkZNY81
	2gdELluPoK4id3pX7ja+CgNikQVe4jFsZNGDum0naXoZS+zMRMt5QEBl2uaoJxLW
	HUmUJzt4/vGQuS7cwhKZi0cmHBLT2VgRN9Trer1+bdclYtr+2dinfT4CBE3pXkZS
	ixAYZjNHzPA4eRFOYrGmKIlIAQzwOjq5GQkSXcNUhf51aEe1/ah24PkpJIBgdhr1
	a0309p9zKzt6lfsgqHYiNgynMmhwLD/1H5W/KNK5/3BzgrJ8g9yni+Dr5b2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796631357; x=1796717757; bh=qYSoo8jjdVQ1QvSZ/yVUdJw9yKNmXawAo0l
	c5tl+bvA=; b=fZQMWJRNnvCTWrCyz9p3y2ogQK22mxdmHfpvOpkgQ2vOSwyN/Lf
	GqMENUWk7r0OKMc51QCJs2lOWHKWgrjXbz1LSWe+kn/2sIfkuNEydoBiKFYK9gH+
	DXANa0CVgjEqo0KImx/eT5yqzmhyMYldJApVuJjpos47k6xHBAgnwBw4djKlRruk
	UyXFiG2bBhq6Z61KQCtA1D+K2Uyu1izludPkmg8sxLGRpQkCPqGizce/LrR1S8s9
	vSURh0ckUjlH2dzV2BfPsU0hzfV+LsJlwHQ2vkzPMuYBKRuImM1c6seYmVBwvzXZ
	ceesdskHq6TxqpDmtA9iREhVlwNnDOPDMnA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796631357; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Bm0tJIldu0MxC7Kv3/zhMFVEDt4ML9oH1kYrOZ7QLNWWsFh
	UHYfZQ/GHHNG+xhu9fO4U32nNB4m2522gcGYHAcrZ1VeD6SMlWwkkBg1t43ZbfxS
	U4BzqoEsldEMV0vIvmrG05r3cQ6ElglEjJfPgcUMI+WxFH2cA79L6hwk+QETpTV+
	SWDsUDFjfIbPerrmzuj7eh5QYlEoEfojJ7y2IMKNzyjZlWN2vv9gypFNTpAlcSun
	6G/SdJX9z3wDw5FaYj4W6wWydgX2EQ6m+/LCKs/hcjdTeDwCAPeoS4hP5dJtIZZs
	SpzGBJjISxov9lFi+0D037VYgQ+DAeG/IhnzwHA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Q6Q0LRA4e6DjBM5wNXqkcsdrJnif0syRk3AhISAl1xE=:Vpo8SpKnSv6mAzwvYZKg+4xDT7gxU3kpyANHZ/Bh268=;
X-ME-Sender: <xms:PWsWa4HuOpxLd1dn5lp9ei7w-TH-LyuiJJyjMuKeVefDqc5YiMWygw>
    <xme:PWsWa4xqHeYrRd-6VTFGxm7d00_ipWMsCR9acPV3qZCGNF_13lfWIUK2COij6sJPl
    OThvKflXiqN-mzdQFhSqAfH_XbIcTd3Ehytpfnkn1kIHA1XQBENTwc>
X-ME-Received: <xmr:PWsWa_gtzj0e-qyaWUA-xYDI16rwkgcN4wOQYd4ki07u494VtAOBztRFjGQpbv1x4y9fqL8>
X-ME-Proxy-Cause: dmFkZTFkSkoKsVEARjjYagdVZ2Dd6Pk2qiAgrS0eSG8hhorSRU6+RyxJvfPwq09squ2wDU
    EQFeUMpcJysrZmvFlIbUj09aUIZ3DC7xrNIWsK719/5VSE5aTrV/Sa2aXJhKD0nD3a3zfa
    YFeJjO7+cSXg5ADvLCthO2EWa82ibC+SY8ub7ClbcFnHlNpXmGRKFs/vRRxwUJFXVjv8E8
    P7EnhcS5THd/oAzh1+RTWtYkOXHGoWQZhNr3EUstHzJ1/tBBp5iR3GCmozsMq9829Ln6R8
    upu4vKXGQNS1Rn4NgCvP4ifF1LI/xl3AsqollAMX6Nvr9XTV93TZhrGl7+aWojh9g2L2rh
    yTI98IGA7TNxWbRDyNn0IXfpHX8qsBdTrVjF4ilNh9ucWa/mEyHLo4j+wmteBotcYfsiDZ
    YClPwUEaCk9HG0dS3TVyAhqDXsbONhCZRKadkFJWeIYUAoKV4uIQlQoIaokBefzhMS7B3J
    +S27PK5ZrNd6npZG8QaGAuHMu6I3IGLstpW4h+qy3adwVFmEdBEkVpHYqA9FvVBh3bFW+s
    ZtGx1jDte4jWHdv52WWsf1ANq76Cy0864E6A54zGG16vaFA51+l3TxtvNPeGBRFu1QQr4o
    R61zenwZTuYDyuv57wL1bg1BF51HyaoDqcihUp4UI591xc4oERrIHSY+hPHw
X-ME-Proxy: <xmx:PWsWazzmgOd74s6VaVxzIcdTYPGZQber-PcVlVHRjevGYLVh_0h7FQ>
    <xmx:PWsWayJrbRKv5vZ4mZffWdVCPUhKvVcukaBuysk0qAzKCqSYzMQMgA>
    <xmx:PWsWa6SqwHBH6ZVTviyftvO_KVDwhBL3J9jrumrABtbE2LKeY2j0Bw>
    <xmx:PWsWa6oJWxBhP9SCo_0VQwWtebhK7qztPUEse-gIn1jR8Rf27_KUkg>
    <xmx:PWsWa8w7OeEyx0jSW5xikxkLDcZSKKAgVa_d-cJf_hboPqA5FoClOx2N>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 03:15:57 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d209b72a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 08:15:56 +0000 (UTC)
Date: Mon, 7 Dec 2026 09:15:52 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com
Subject: Re: [PATCH v2 1/2] refs/files: use the fd we already have in
 write_ref_to_lockfile()
Message-ID: <axZrOMwP4Rm0rdEH@pks.im>
References: <xmqqik16f1s3.fsf@gitster.g>
 <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207050325.23756-2-amanganapathy@gmail.com>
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
In-Reply-To: <20261207050325.23756-2-amanganapathy@gmail.com>

On Sun, Dec 06, 2026 at 09:03:24PM -0800, Aman Ganapathy wrote:
> diff --git a/refs/files-backend.c b/refs/files-backend.c
> index 1bdb16c0e7..ae12d61471 100644
> --- a/refs/files-backend.c
> +++ b/refs/files-backend.c
> @@ -2087,7 +2087,7 @@ static enum ref_transaction_error write_ref_to_lockfile(struct files_ref_store *
>  	fd = get_lock_file_fd(&lock->lk);
>  	if (write_in_full(fd, oid_to_hex(oid), refs->base.repo->hash_algo->hexsz) < 0 ||
>  	    write_in_full(fd, &term, 1) < 0 ||
> -	    fsync_component(FSYNC_COMPONENT_REFERENCE, get_lock_file_fd(&lock->lk)) < 0 ||
> +	    fsync_component(FSYNC_COMPONENT_REFERENCE, fd) < 0 ||
>  	    close_ref_gently(lock) < 0) {
>  		strbuf_addf(err,
>  			    "couldn't write '%s'", get_lock_file_path(&lock->lk));

Makes sense. It's not like the call to `get_lock_file_fd()` was
expensive or anything, but it certainly helps to reduce mental load a
bit if we simply reuse the local variable.

Patrick
