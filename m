Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734750;
	b=v2Q/7nYNrpo+B2CXo+h8dLGHYls9p3XC5m86mDhPb1p63PCh4UFFVSanM3p0WgMGD9Tq
	 ONdL7o7Y99W24oYFGRsrkaj4VY5qHyShtfFqP5QKPkzURzO3OZrnA0FA4PfTXIgLDfoC/
	 LXKzWd5OlynL0VaaWnNFP/yDihV4/BZ00HJHqYWILrKKo+NIdBq+rfepqWsse/lRVYrrX
	 FWK9J+mZtJdAupoH2TII20HixO1WGWq6maJKjdRlSktJ3t58T945ApSSClzo9gE6xWkrN
	 o6JrmlpwxHrtBsJo7JzDRKKWbVomJk25yZDhrHKqpbamfvMakN66y/OcfcSZl27ihjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734750;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=o5YyTtUpiQ7t++BQKMA2q0Gm5WAElkz3RmXDZBCKLZ4=;
	b=VDH2xhaKi4rYxkyvA7F7n6M+0r1Z86oU7ZR2DMDnif9+tJefWry8dKuQ+7x33TEvRhpY
	 DDeM+TjCasa3zdFqSO7Eg1Sxp5qc/mXEc7wBA4BZhP//9hdPIJU9WihpHErJI2IIqVBjD
	 yJJH72ncU8y4m6eD626w18FWIyyhGDaidLMJ9cSSqhYYDc7+Wy6n6xgjTelGm72bVeVpo
	 ya6bXxhDU87l1mocq1tZQH0Idif2dQlzM6tgEd4OLwmJgPOek8yhK5jqjI/gf+gqN0lCR
	 Dl2y6YAoL/Zgybu6LHq/VvP15p/uadhB3VYaXN30r9JEqB82WnVMSiJQ7w52MyGleMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bOBbHqCr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=usepmsiM;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3DB606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 16:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bOBbHqCr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=usepmsiM
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 8B9BFEC019E
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 11:32:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Thu, 31 Dec 2026 11:32:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798734748; x=1798821148; bh=o5YyTtUpiQ
	7t++BQKMA2q0Gm5WAElkz3RmXDZBCKLZ4=; b=bOBbHqCr18zDojKM6jy0UZz7ar
	NnAXXsR4edhFBF9ASILLd9xiBLKSSC2mRqeKm7HcSGHdU21g6GNh8ijLko6X2XSr
	6yWLC4WmTs/neUd/yHfcYxjeBslyNq46CdPZJpO3JPGcSwKtKXM5drv0dGw8czq0
	DZ85v9+UjLDPza5HeVhvBq39t2ylH2T8D+6eXGxiaDwmlBACNVsA2KJhBRzd/Cak
	KUHYdJotZMS7KbdKglM5FRrPUvmTsstY2Niep56UyrjSyY82Xt9nTJM3DWkse1Nk
	8B9qI0r3BWI+HxngdPydYt9dAh0urBM1HzUwKTBF5S/FKANkxahf/ghwiclQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798734748; x=1798821148; bh=o5YyTtUpiQ7t++BQKMA2q0Gm5WAElkz3RmX
	DZBCKLZ4=; b=usepmsiM88fQxUz29V04QwkoansbB6Xye+yq2MluVMiPLY3ctTi
	Aqf8UJy9q5aRQ/6PZOwy8Tx5vw5CRBVeIw1l+i9rnmG28UNEweXmZO9J3AdiNp+c
	55e5SJFzkTyHxFhIFz7tjMwNPYxlofKIK7W6NK8iRbt154w7i92v4SrSTUrMBAVC
	5D3Gb8oA46z1Qm018T6L1nS9/+4rSHIy0YLE0Du6jGeptrjEMm4F+2YNkcTUVzup
	DFlHpM6LzTeeSCCN92WJzTu9lblNGFufE0C1apUE62sPGMoDyJ/w/XjEwued+RFJ
	tXz4hzYj4ILZ0ybgIXArAz9mk79FgTQ4OZw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798734748; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UwINFHHkfxnseX0vjrE9272FLcghD2VQNXRk1lFmeL3adSe
	VN8I3ELi9qO7QwBMCijDMmesgWGEc587WTD3k9sSHUooTc2WMNmj3xwgazBA1kNj
	eEbM3OrZMdW5OmAMA8cI3kI/6edXEXynsCZVe7JZKSKRF8hJXPO35LH0srHdfbmp
	jkHdrumidWMaWLkgzahAAxVmnuvGTqCekzyHpyc4QioeeAiDD38wvhRa1+cYnxdg
	UL8xjZ6As9g6aAAqaDz8717sXlvRnSofmlC7J5xH0OXmaTLLmQKdIkx7WiYoAFWk
	FTHCdjXS89SwBptlUjf06bgGOSl+siXiCwc3H8w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:zlIenM8r+9Ta3SYqoeB5aILr1ZVtd+hLjvFBk+EW0Og=:kMeAZfRMv7YyU855yOxd/m/J41SclPT1n1FtnoyU4QU=;
X-ME-Sender: <xms:nIM2ay9_e-hn5xjcbtggE4-5XAPSvfTaXePeyPuHKsMJk1cBy2dhvg>
    <xme:nIM2a6JY_6OkJKEow6rmHQTweSvj4ED-sWxQjy6NVbIE42RUzn31DVvT0cyA-H-cG
    W-6BDLxyGjirDImHd2y1wOE96SiGhMvljdUVIZ4LSvbeCInINQi75w>
X-ME-Received: <xmr:nIM2a1ZRMKOA-BzLgbQ08EnyK5rfD3RmJ5b1_EkvLqeHKmXBySIoUNnnYjHNy7RPlsPiTOGKDGYi1KflA5sxxY2PagoEUgPauQ>
X-ME-Proxy-Cause: dmFkZTFXC7Ll4KsU3fIVu5FQFsfMm0ExJiLsEGJ2d7IIHZ3g0LF1p4vYxkvYiBUsqEXfm1
    gM11TqOyUaImzJ6SZen3b2FlsazSmvqy1hpWU8hpXl9UNPpo605MaWhzB7Hntd5VyNnJAU
    yT0fBeCrMePpTJNlebqHYxbV0gPeha6nzLaFCYOmXFZ+lI03D0tanGei2j48P68pQL8jOO
    xYdhlyCQemTB6KIdLQqa2h/+rFcd+M9JOTtulZPVnmOBBGdypA7FRu11x0/EFYrwGd7kJq
    NDLF+wGMgQxLdq7KQEmdUM9YcTCw7wYanTjJFO1T8e7+HttOjWxFyzb4+zwcmSB8DxmIF+
    AOVChh3ZZMuVIDx4Lg3TzJlXaALx1GtbZ+aLHRh3yXxUCcBTI6CbuxENvGwubJV7xhonZS
    HFScXnqOJPR9RLh2izZWTwL7IO07cT0qG3zTKZ1CXFLXY8zK9XuqFlirjZpz7hSG/ps/rX
    w3pznbmj7XPCPpAaazjwF2eDd7lsFT+UolHwW7xJ/LXWQt2GsSJbSH51KUznJuSP1AR6Us
    ClhDtLAapzmR1cvEK1h8DYa0drfCj186mYoVdueEBy+bzv4pZmAZsKwKFstB96cjQwnHOd
    cclwVrJVKDpKDa4E2UT17sUtTmE0fNxtTDOmYQiq6LLS+DCpTnKZLD296PBQ
X-ME-Proxy: <xmx:nIM2a0JpuFy5UVKEKIDXDb5ZXA_rGDp1zQWXBbciip_yLWO0lfNg5Q>
    <xmx:nIM2a7CYT9jxdZBANRrcahrzMRaYywlJgFMWuMncGeBPeJ21vMGgKA>
    <xmx:nIM2axqk4wnP1ikHdtVN3RBx2QGjn4SsWsR--pkAjaqFZduuQDnazw>
    <xmx:nIM2a-hEJ_3luJzZS4IVN3AJXaBPgVjEietKR3Y3x_LDutfzw3quPA>
    <xmx:nIM2a01keE4cgzffsATwM4ykOTxVyXIWObqJ864WYOSWrVWn37iMOcUp>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 11:32:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Mirko Faina <mroik@delayed.space>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] builtin/fetch.c: add the --skip option
In-Reply-To: <2802f00f02712b216e1fb20636a82f4c65e7fabf.1798666474.git.mroik@delayed.space>
	(Mirko Faina's message of "Wed, 30 Dec 2026 22:37:38 +0100")
References: <2802f00f02712b216e1fb20636a82f4c65e7fabf.1798666474.git.mroik@delayed.space>
Date: Thu, 31 Dec 2026 08:32:26 -0800
Message-ID: <xmqqpkuh76n9.fsf@gitster.g>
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

Mirko Faina <mroik@delayed.space> writes:

> +`--skip=<ref>`::
> +	When multiple remotes are fetched, the user can specify which ones to
> +	skip with this option.
> +	This option can be specified multiple times.

What would 'git fetch --all --skip=refs/heads/next' even mean?

If you are iterating over a list of <remote>s and marking a few as
exceptions to be skipped, then it does not make any sense to call its
value a <ref>.

In any case, this new feature, the existing remote.<name>.skipFetchAll
that inspired it, and the misfeature "--all" that caused them to be
proposed to begin with, are severely misdesigned, I would have to say.
Why not let people give a glob pattern or something that can be negated,
e.g.,

 * 'git fetch --all' would be equivalent to 'git fetch --remotes=*'

 * 'git fetch --all --skip origin' would be equivalent to
   'git fetch --remotes=* --remotes=!origin'

or something?  A remote whose name matches any one of the positive
patterns and matches none of the negative patterns are fetched from.

Anyway, a happy new year.  I'll be back online next week.
