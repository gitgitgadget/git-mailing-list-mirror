Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905088;
	b=ErQJbLEHp9bkdG1tyA/d+ysuq83WFFbKLVMI95ml8K248gsEUoA3wU7Fc9LjI+qSV3g0
	 95slhM/5u64s1hSAGR9+ZGEa9TXY3c2dkZ/gpm6Bs2f20PpHrBPQnoUhOUFCjGqKlhKBF
	 dEGf73/eGtaoZqqJGjjHYfbLSAeG+VkYNHc3Jiu8Msr2Yog6tZ6J7sjwe82o2Tb4hI0mV
	 aPrEmue0xvmQEKKIkZDekivH0RwnHp97o+VRdViqTJr2175cKER3syO3xgb4E84DIBepM
	 aXtZEhBnavVyJVdg1Lx5PKi4Mm9evlhDZDpSMBKVRnUrsgkAtJercjWoWIMR7pIdwfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905088;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cw80i+7FyCRSfsnJmuIQR6JKtwInbyPpoiR7vvu6hPM=;
	b=sl6HU6hB9jYxhmw2vFdBGp8ULM2TO7CIfBnZQXLOD8HK3dskqEUOm6SpZoUlS3G+lXhc
	 Jr5KqLOeZ6R9s6TjAWqgzY3F6i6S0hQ5fh7zNws4h8h5TnLps4tdSG24zq4pSQfhtSeV8
	 FxgoKY2UOdMiwzdzXSZd9v/CfgbQEZICLHv7t95TjUDNkUiwc5oqvEiI8dA4vQiWTuvUd
	 0SC9lkBbXj+8sP1q1c5NDcdh68mrWmtyAFHsNP5LKZ31wvNwZkVAGACs4iq1iISklW3Iq
	 eKtiZxBcYro8EYAIg/nsRCKHnK2E2E3KJusA3LF/IxzijX8cUZ8ZHQDxHXejCAxAuRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=HuWMV9VO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x1DtIR+p;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7460C606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7460C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=HuWMV9VO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x1DtIR+p
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id D2366EC041D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:18:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 07:18:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796905087; x=1796991487; bh=cw80i+7FyC
	RSfsnJmuIQR6JKtwInbyPpoiR7vvu6hPM=; b=HuWMV9VOrYsni/XPhRRAJ4fo3A
	AtnpLsizlpXQXCOH6mIUOaWcAwlCp+Zv5qEKlALiiWcxuyPrSkN2QmQCiH54BNQV
	R0/IMmdG3hIRRicUfNfZASKNyRaXLpzV96oLOpWkf5UOrAUY4FZLDziJZMpCpMOv
	6cE3aEh1CbRN54+ElBZc9NBarY+OyGo2vJm8sLOhhhg9PBq+IATlTMcPkC9RRd04
	uZwBwl5utRwUqHSQGdmGemKOlVWLfxP4dqTmaNP8LUChcgKjKNL3++cpB+FJ5ZEH
	EzeasLprmB3ejsrPGvz2E5N3FjU4abhoDQImsbaru3eb9aoJ9hbuQ5lIMpjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796905087; x=1796991487; bh=cw80i+7FyCRSfsnJmuIQR6JKtwInbyPpoiR
	7vvu6hPM=; b=x1DtIR+pZMDO/8pw6qv5EuBx2htxu5n4I8uqy+xvJ8CAjeNZmOJ
	2rM7313ELErS0geEXjroGhYiuKJLSW6jFLh1KVGOR26dTAONTM26etC/4Rh2Wgc5
	sW7Btg4FSu0B45vXXtB9eiEeMj57xTD4PR8yI9WTQ1MbXFLJSUymBJuT/49ImQVs
	2r9nDV3EQau3Ypc5A2CZ/SUAGeab0UULiV1CwdCX659ISknEwNK7dmy7O4nHFRdX
	F2iAlXbMx1G82IgYPAJO05g2eDZEgMHcm5gBYrmGdSKmaHihT9w3ajULZELiN3TZ
	zEbIfFtvmxzDBlEJT32PdGEcsdYYYcmexBQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905087; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TuxYpzaQVGUfAsKfm9A8YSocbmO/zdG4cMj1G8J3gWvWooH
	ldn0XbYwfgGkuaTDI3ChDlZh2VVj4H1LkSpY/2fjjg8B/BBBDfdsWbpUUrumGZSG
	pX3IYusjKX9oWPHVz/24lt6AptM+VRvQsj8DJUeec7/12q9qgGDUPPhQBsHw+KBA
	JKxaNM+LUOfhoEhWguhldeP+avELfmGDdEhUbTQQxuE9mu/lWp+ipnL1d9XsNdgj
	u6dqozAG7SRzOnfKTMduR9ze/gPueO+4UqwmIn/eiulYWCfso62jOk/h9X+TGuP+
	fCTpGRa6By3MlOQi732Lruoi92ZYpXgLjENGHTA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TcGvmG+3g6BMjHDAicqk7M1GS60CeZMsF1AI+1SXI1U=:cw80i+7FyCRSfsnJmuIQR6JKtwInbyPpoiR7vvu6hPM=;
X-ME-Sender: <xms:f5gaa5R4rLYGHBNLVy47icD8lofgRkVsbK6FbOmEvTaRolOkw2mSAQ>
    <xme:f5gaa4zuxxQLylBFJII8ZlZ4BDxqPyU_qt5cF12SiF2Hxmn6_DScgB31QUQJhlES5
    kzNGjk7fyqWMNQ8pSKDCWMKg5fdLYj3FwGraZ5HwpCSc9_e74nb77s>
X-ME-Received: <xmr:f5gaa8dPy_53JDPqWQl_LCpzlvw8KGlwQR2Ib-0BFV8BRBFSMTCso5rSzBOCSHFzYrGGZQ>
X-ME-Proxy-Cause: dmFkZTEwnXDSNKAf0RaN7yvjb0GZX5IYLzZOevVxWEh7G4LZw9VKIFT64Xvnuorvo5zGvv
    erCeFo9GTfN20MT/9qvhUUe+nGEzZq9FjQbnYPpuNXUyO/cOMkIsJDl8zystXqWMXIiS2W
    Nn4TOgipBkVJPSIOQhq6Ky1by9Vtgj9lnJJQn4hon2YJwbIwKf4zc8JpYdlwGLmHy+eeMe
    JAhGe4APZA5DLJULrbHT0dOutipbUVdtIXv9T7+kH3h+8kinv/QHJUDg11O+ciq5tN+rxS
    JEM4eVc5xiRlzkAx55E5pBuILVqaHGHSj1aQvCbqQnlhBWeJ2/jxLj5RPDawNm4+4TMEZc
    vd2DWtG5ik11/1X9PwpTzRo7VdlHzQfI0ZQPbO1nFbNH6qCAqa3QJd6Q75vJANgxKWC8+Q
    /BbKD4iQS2BB/d9o+HZ77Sl+WLgT0IwOZXXTDIyu71MK6mWJc8d89ZkeME7SSebCwrobOC
    mEsASUrkbFKIMU+oi6z7EdV6MW+e6KG4zoU4+IPEsiDawFygjitcR+3sqEkgGut/LW6LUI
    TWHH9RsHs1VvQK0xVtTQl944TdB0SMj2atWo5ZOXrKYUuuQnYi42dXVlC7BVemZtkYzAAt
    PX/+0lRT9gcJfdxkohe+4lgUDD+6eS3/4qVkBJ3hYnrRus6V50Lud6JHm6kg
X-ME-Proxy: <xmx:f5gaa8IKjGvN5QhQBt-7JETx2Snm-7_oDgLH2N-vKVm9XAp_PTGbmw>
    <xmx:f5gaa1Fe6awJUDgUdfKjJ3jFPMjgWnbgJjTR_Y3ZxwOBRN-zJEKmeA>
    <xmx:f5gaa-rZXRjTcKxamaBhhplF7iSOuK0Mm1plYEQPwcosea0FKLL2vQ>
    <xmx:f5gaa2S3Cl1smMI3KdRxX1FHA3y9DG6JRwd2UhhgF8ichBgo-kj3Cw>
    <xmx:f5gaa9DcnYRS7ei2mlz5SNwwIXYT8s-TObpavULhasUkrlVGFGi97ob5>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:18:07 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 99bf3d0e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 12:18:06 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:18:01 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 6/7] tmp-objdir: drop unused
 `tmp_objdir_discard_objects()`
Message-ID: <axqYeSUQhSQEgk8W@pks.im>
References: <cover.1796848278.git.jltobler@gmail.com>
 <6ece24026ce41e3b624f9c60aabe3628030cd968.1796848278.git.jltobler@gmail.com>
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
In-Reply-To: <6ece24026ce41e3b624f9c60aabe3628030cd968.1796848278.git.jltobler@gmail.com>

On Wed, Dec 09, 2026 at 02:51:51PM -0600, Justin Tobler wrote:
> With the preceding commit, `tmp_objdir_discard_objects()` no longer has
> any callers. Drop it.

Yes, as anticipated. I myself would've likely squashed that into the
preceding commit, but it's just as good to have it as a separate commit.

Patrick
