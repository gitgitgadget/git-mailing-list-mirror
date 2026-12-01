Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140070;
	b=Y8h1/jE1q3cLASsx+J9vCL8m3FFzLca7GeHmOr37mYTndExxbuA71w2z1CWltR+gyyin
	 gkfja08K+qEfLsTjB+QFu1Q1iE9RLEC0po85LH6Q6LRaxJekVlg7t9J2y27TymoXrVZQ+
	 /Y9gomzUSFZQ0fb5iUqP5dJKUEN3Gc14HlARTyVY1nwBFDCfPFpWba17U7y+IbFmVmj61
	 F6WD7F+MQvcWoZr3misAySKHzQwTJ2Jwx1tmS2mn9lWOYKrQeI5D0GmxMdg9eGsdj3NFc
	 psofK8w84g05pFFicq3fQIhR5HPil7pepd4m/XLlhGIonKVlN/5AS3tI7kUbsmNTcVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140070;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xp9BZ92DO856NgpbOO+Xn/n8rFsOe7+ww0lSYtg7mZE=;
	b=IjjFIsKS/GgI+NwSAc0qIfKBYiIgnxaKR+7sSMveM9N/q6/qWg8B7rqw39HagFCRISYH
	 kPhYJBYMdCi5CWnkO4W3H7NU3btyh4JA+GIbbn3hXRYK/tC4RN+okWL/1EK188iIz/5aK
	 wd/DxDcD7s3V/pSSeXEnpc4TlFALW4Ga1LnbJ7Lt8mpstD84hKjH66NihlSCX3ysLW6je
	 AEWWCsDYGllByFXXTxUaDIHFFFbp8/cH75Xw4FjosOBcqV5Vz/Z/9BT2D3okKDRslvLgs
	 bCnJLj+8h6lAyEmBf8sqj0UnaVe2E68WizY5icVxZ4mo23KwMNZDW7e9pa008GAceNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=B+bKiDPc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BOWXKTmI;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B414606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 15:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B414606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=B+bKiDPc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BOWXKTmI
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CB1437A0497
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 10:47:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 10:47:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796140069; x=1796226469; bh=Xp9BZ92DO8
	56NgpbOO+Xn/n8rFsOe7+ww0lSYtg7mZE=; b=B+bKiDPcqE/Dgo++9XTYpcgTFm
	2s8eH6c1fizQhGMDrMnY2d6O6KkBkLh9PxfbvYGUMbj50BF2CBRlB0LkVX7zDxci
	A+jLBHnsBPmti/nxC4+SGrdQ6PSIu0snW9JeRfmnUIBvaRGQfTFrJ40ra9ZJUimf
	EwhSInZ0RMUBgcuHgSd7rKaisQXRAQT+rk5q3ddsG/E4ptbWIQSz+ITmV5YXFKYV
	GG2KXCqdxw8YN/w2a3YKay9bOmx38rbtzVRExYAbJX6Ff3sbx5GsW7bIFMslw49R
	tnUZKKWn68N7LB8EMn/bCqd4OAtGPCffNKlW4nULz/Ts/WJQj2k+oLC9EXEQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796140069; x=1796226469; bh=Xp9BZ92DO856NgpbOO+Xn/n8rFsOe7+ww0l
	SYtg7mZE=; b=BOWXKTmII3bCSu0HzLP6zzVNhvjT5AIZzt2ax5BK8n0uVvd5MQA
	bKoWUzrq/7EoStZx4GSsejF8Skz+lWHGVWl1KZWOuFeNPwv8+HK6oVfh7MgH/HVd
	tmxxl3q3YH8y2LFI4ds5Fms4JxyY2B9c/mDzJRjnxJZPMdIDr/T078+wijdPTEXM
	BlxSmKB/Ry16Rg9gEioEwWXbcCvMI0mKOHllBK7IdmOcRZzRaBAevRI3SJgqORAK
	PgbT8+9QtGxZgAleHOCsir/qsN0yeMi6Eetj71aDdgCUt94G+kOLv9Umsj9FktaT
	o7HzVDd+uXy0xI0MiWrop2CW4l/QLqR1pqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796140069; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eFBkm1DsBeP0xyi+FzZLhT39PxuBYyT9hDqGVFjAYyXIoYZ
	1UGXPspnubhYX9h5XSnmSM7e74AJTk0YH5XnYKvAfG+1bY5t9ElWdKD7gSlO2P78
	WXNB2/RKKDxM8q1HL164E/PA2etLfbsdUqV90hlscNYXqRB9smPjNXueLZO4pQbf
	xNVPubKIzPwnqN3Sfy2hzIjhZ2xW3COvyaa1H3APLdDykObCgm1nhf1elQqpP8Z+
	cZLXz6l077WsllywU7aKtZFUc57mDMSG8n6p2MWQaiA0oG1m7s6LjW6PGHFcJxXa
	mvvitsKl4lb0j0XWllzxXrgg5pSN7bjrY93s7cw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LpcHc2e69d5ZSr4wU3WE8QdmMbgZq5TaOiFcN1SvkqQ=:vFJD9p5Uzy3ymeM1/IRZk3hlmlSrs5pIrraZce7XtBw=;
X-ME-Sender: <xms:JewOaxmoqnYh6wP-0JbHnMuFzRGhLSn3yKTbQf1gqOyTjGKZXxMvXw>
    <xme:JewOa0QAjjCQrctbYRPAreON6zGSgx6eMA39FL4O0UEDswgMlt6h8eVcHS0Hr4hGB
    v726QP0GhSFmHvPDd31Wefro_5tjtG5SaoRJikoUiV_Q_CIz3tG5qc>
X-ME-Received: <xmr:JewOa1A94au5JxVW5PeGtLfyznn26qEjkcmoVr75f8il1Xm9p0FdWkhCxUQH0hc_4HJCVQ>
X-ME-Proxy-Cause: dmFkZTFaJEmliM/vL9YTObyCcOA/NNfqGom6Jng0z/0tVgsSdvzPPjsldcKTdugUnZyPIK
    mvFOuGOhCHjB81vPXVeUyH4QZ/xe9IJAKqUZRuXow5n/1xO0S5UXvfvc2on7Q51iys1yb7
    kiax7D5rUUZXSrTz/WfabshvuVmDWkOSIF9WjZE3WkDl9lZbHqXaBH6fB8ryOrhCdGx5Tc
    uFiuvQtt+VCUJtwXtbHR+GISOVBEb5T6caleiOALKNdeZ51rVbFOpoyVSL9w5FMf3xkYle
    ruufNW3Kg+BJ4pFNsUQm/P8WYahdNB7mFZNGZB7fgpa59LbQbp+2zz0L3ZkYs5aoRTrafa
    +4rKM7oOqE1CtMCZXYZgavY9OsdfEW/fJMbqiZegogzgtumWVigQjwP5zdLvmGI6ePc1Y2
    NWb+6pY8SaAMhiibzRSeiUzhGatTehNLd1GbsbYAPKrGuN7f1p0htUcSTEeFvfVTFoxgUd
    bgeKsGsS6Mgf2ivxhYCh5LPFJb/CqjLWzFIiWsJ3aTwMVOWvFXeGVDGZaeUMAQio8nzATp
    05eZKuuAzp/i0mD8o+o4wjoaPkmKVGrU4yJdHtOeoP4cxwtl3GdYZj4NAc9NQpW9/wwkH2
    gtgs1kL/GU7c6QQ5DKlNo2+mMiG2dIGRiAaSb2oY4gq5t9GvJz7QOsQFgkiQ
X-ME-Proxy: <xmx:JewOa7R-h1pmiBLaxNX-SeXdn_2x77KIxjqGa4SKA9UKWUobRtTN0Q>
    <xmx:JewOazom2JdViAd3LGpvcQUm11hE6QG-Gx8dXjumcA36hiSLiInH0g>
    <xmx:JewOa9zjaW2TdVjEttpy7URVa8LBPM2Nd7o94Y76HmgRiHGhEMPE_g>
    <xmx:JewOa4K2cP0Hs04V4WdReMqq_1jEL1hObawp0GYMIgr4e2dZxpi4_w>
    <xmx:JewOa8s8tZSd3XC9tLoT8GYnXHC8AvRSoRVv6f8WYtrnh1Q6e51vUKzG>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 10:47:48 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d6e6b122 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 15:47:46 +0000 (UTC)
Date: Tue, 1 Dec 2026 16:47:43 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Harald Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH] history: squash the commits not in the upstream by
 default
Message-ID: <aw7sH9-JCd43kCDX@pks.im>
References: <pull.2463.git.git.1795633401382.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2463.git.git.1795633401382.gitgitgadget@gmail.com>

On Wed, Nov 25, 2026 at 07:03:21PM +0000, Harald Nordgren via GitGitGadget wrote:
> From: Harald Nordgren <haraldnordgren@gmail.com>
> 
> "git history squash" with no arguments refuses to run and asks for a
> revision range, even though the commits to squash are usually the ones
> on the current branch that its upstream does not have.
> 
> The subcommand added in 6fd039c984 (history: add skeleton for squash
> subcommand, 2026-09-08) started out on the list as "git rebase --squash
> [<upstream>]", which folded "@{upstream}..HEAD" when given no argument.
> It moved to "git history" to take any range, and that default was lost
> in the move.

Yes, but isn't that a good thing? I wonder whether it becomes too
magical when we start to assume the user's intention like this, and
users may have a hard time to recover from such an operation. So
honestly, I'm not sure that just doing something and hoping that this is
what the user wants is sensible and I'd rather prefer to keep the status
quo.

I am of course open to have my opinion changed in case there are good
arguments for it.

Thanks!

Patrick
