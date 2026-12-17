Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511387;
	b=oQY2c/olw10YwZkUNuQA7ankOSoUORJhuL7/7P8UGEaSMcRlo3MTaCo5q32OtdIFwkwU
	 8W5DQKrxq0Qgn4gEYxzrbcL35/C0O0DYRtRosHAEO2WxMK3wSDV0QcCRbRv/AGdgO9eXG
	 AXWivv7AZklEDIpOS2pteuKwcRG/+uWLPv3+EIf+0sPxWnNNmleSaRa803uhOUoENhdM4
	 cqpDWqVooaU8SuMTAFnH9dLiBYHzc+aBLR1vQg5dU6+QBfuYGzpCKnwSA7hK1u5HLl1Oq
	 7VwDa0yfjRruBlIo2OYR5fwGHyXzmu0buxe/eHFWagXRXXSiuZE9g2ZVsM4BCoTHRCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511387;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=kfJH6SmoLWLcmQpqMco/oTYom6UUkTzaQ/q7FBJwqfY=;
	b=b9AerlQBIXleY/6mNjL/pXujNbKy36oYMebllR4fkVQh1LhRLC5BHGxJdIZHVDiddzAR
	 NrnsxGAKzko+dFVeYy6eley3/jwkkKcUz51eYBNogCr5R7IhrR7JIK80eF4KBXWe+ELOL
	 EFNTtTQ8HKn315VwqLavkNhNDAj0bTBsmRgeIkof76Lva1FVvur95KNZ6C8A7mEAfmn3a
	 NqB9k/TeDW2nYcLUw66lhX/n2mfvOIDCeh1YmpllqbbdXsjy1qS/iM3MoSkIeDCq/JGdm
	 a8lrOT0uHFLf+T/y5bRIAcZu8fIJAG3WcHzjFmh5/OanKshtvqppFaSiNe2WgXqtusg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kQ1jPxZY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vIiOC4Am;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3299E606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3299E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kQ1jPxZY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vIiOC4Am
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 4AE381D000CA
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:43:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 07:43:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1797511385; x=1797597785; bh=kfJH6SmoLW
	LcmQpqMco/oTYom6UUkTzaQ/q7FBJwqfY=; b=kQ1jPxZYNLNXha6P3oooSzh5yo
	gbvayCHHz/ULOMDHURuJpKF4KqJdksAx+A0h4ZBD4sRDQSGIj09vGZw9gclbl20i
	2iBbPkxQD224wy9TkA/0tABFCGUcqvziFAvmpSm+cea/OVhwidQgJs2nGhZ4auV9
	QQwAH6PWUiY1OP9uhRciaiW+kc6MVsi0SWcfItnBXI4511tl+zYvGpos4JYOKt+p
	UZIDnaO3ryW6KF/3D9EiUT8y7RQ3rHyNqXDm+8aJ0yPezgr6alB8NEz/V8Qn+C9n
	lZD+/fpx0q1PARqhSQMyRtPRuO6teOW0Wbxw4sCVgzrmu45E52IP1CX076Qw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797511385; x=1797597785; bh=kfJH6SmoLWLcmQpqMco/oTYom6UU
	kTzaQ/q7FBJwqfY=; b=vIiOC4Am4ljgP6Xty9X4YzblaWLZqOWmYe4mRBnjilm+
	A4fenHd0NGLuHm5mvCu9DnhGZNmHOZENmdozqcO97NMm8LyeuDoyPiM6Z6wJfJzv
	fa+7THo1C0mnVxnH80jl3WwVXGNU0u/SjlhVSW3WlJY9LhH6PtqojPhxjUUIWEQZ
	MD8tCIt4TIzaxLqJWykl46xbCnkxv8jsom5qavK8uxqKi0bcbeyHg+D4uOFUjkgs
	K1P4CjyfQCBxLgJeWVNuSvw106S2x200Hi0BRLlNugNNWkgq1EpImnPdhOoWfSGh
	/rtQrP66No1CZhUTN4jMeRKpjBP04EhAGL7HYpMisw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797511385; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iqv66rTHjAoAd/AWm/Tl+una+JxKQ6A1laB89V+17aBpBfj
	h05uOazZNCH26ytR4fY7kOwdGDIUnfivee9cYH6iOT99o7UXCNoKhNjogWHQqyX0
	/RIcoAHZld83CzmZNk6hVHcuqCw/K5PAE4+rupuHNOWELhZSx1FctIiyXvk/YewF
	BSsth4vgl17FeYSBhNIH7gIkO6lMvRLBVi/svJEesoYohscyJVDagM4VNRWZzuUH
	e+4z7V1IqLH6ZQiXzEs+SMdoNt9uGpQCNHkrWYov0JzOZv7qm1i8KTRxrPC28YHX
	4QsIJYNDNVzuykcSt3K8SDAf1bFgjlM/3uSyngQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:HL7nPQwrPQvQzOxKDvHiemtKiv8w9tjODp7USGfPP6M=:nnVzREhdd7e3iyn4MQze+kl6Ng73iYJygScyDDEYQXw=;
X-ME-Sender: <xms:2dgja6_ycF1R4ThXei_uKq0iROlzExOLSgVWWxiDiPfEf_KeG36ZRw>
    <xme:2dgjaxqjFGVQhmZIVq2RaGLrx2_0iVmCDq5guXVVfDA_kZNFwSjWP53Z5jfTg9-TL
    9pI5FiJV8lQGU_vnRgk80D5Ruw2y-jeATJM_CQFRKLVO9PFA8uvJiM>
X-ME-Received: <xmr:2dgja1o5bfgm5wpsofjhn8O_QLqPe6-0_QaTEv4JsgcRJYlWYt5KkvPWfTpM-zOaivC6H18>
X-ME-Proxy-Cause: dmFkZTF/1eMDb3wZeAC6SyoS5jSMBQUy7gvvHIBwzMaWBNPtJmKI3uReTT1OTe6WlmA4SA
    gjUKjX9bfbLPLoqcTlBdsSYy1rGP4n58TCdaJ+FgaCsKLPfP8O+X3JtXCYJaFfzZlR8CIt
    neQdq0a5ZLz8V16oNCXEFxZA0Y+GwqqRv0SorS0FN0cpFFI9G7CMmiQJkI4fTlR0N1aj52
    t2gRl2xzBtkJWW3FS+1Aj2D0QWfKQjhe29rO7NxwP+gqga76lgi4dn3NIMonsHWl4VLboZ
    O/j2ENbR3wFN3NC7HSi5AZMwnwU++SBPWeEdu3el8+hWK3wcC1gU2Z6SNaIPfkrzkO0/K5
    5vDq5VQ0KyemgnglAr1xFEKNXhOQNGK9k364tLngrFw4enM5oZWMsay1fFitCEgnXx93yQ
    4Ru3fgZwxAKmsdfFJtX7bqygpCdPK/A4ERRDjXfdp6p2axETbawQbltRaW2HO6VkHbCb0/
    7pzQho6uI7wwMwWpZPMFlwnaloDEUAByPfELPwzm9w5Qi4cmtVIZw4ueZTjxU8xhDy/JWa
    8ynL/TvFlHqSne2rFu6OzNORw8UvjrwxfFaEWozR00glOyR/RegKutGptzn03GIden+Rm4
    CeUxy6MgUPmY2ZVAWkUZHb/HXtmBzu8CmwtOCq0kX5eIIu5+CODhiLBBR7rA
X-ME-Proxy: <xmx:2dgja3nIdTu73Fekjli2VB9CZ6_2YHwEp5I7E81BMVolPOxEuuWNEA>
    <xmx:2dgja_EG9IEsS6j4QrF99FqTBuhkR08Ju8Xn-G_LibgRe5Y1i8FuOA>
    <xmx:2dgja4pn-rhOIsZxbHfdIEXB7t4Bd1uLjFU2jrC8biDWH7GE34kgoA>
    <xmx:2dgjaz4b2-lraRJIlQ9XJsXDpUno0RwHPqY7cGOgUwdGYn6Mq2S86g>
    <xmx:2dgjaysoQZ3HJAZIZqAeqGHDoCadmT6xcauaYBayBCelst2Lbkjgv4tD>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Thu, 17 Dec 2026 07:43:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id dde80ce2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Thu, 17 Dec 2026 12:43:02 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 0/2] builtin/index-pack: fix deferred object checks
Date: Thu, 17 Dec 2026 13:42:50 +0100
Message-Id: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN0QqCQBBFf0XmuQF3Jc1+JXqwmWtOwrbsWgjiv
 7fV4+Fczt0oIxkynauNEt6W7RkKuENFMg3hDjYtTL72rfOu4zhntqBYOQ4y82grK0akBGWZIEX
 7Y99L07W1nhoqoZhQZr+Ty/XP+XV7QJZvmfb9Ayz2W56GAAAA
X-Change-ID: 20261217-pks-index-pack-fix-deferred-checks-2599c3760d83
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

Hi,

this small patch serise fixes deferred object checks to work with
"--verify" and pluggable object databases. Just to note, this does not
fix a regression, so merging this can be deferred until after Git 2.98.

Thanks!

Patrick

---
Patrick Steinhardt (2):
      builtin/index-pack: fix deferred object checks with "--verify"
      builtin/index-pack: make deferred object checks backend-agnostic

 builtin/index-pack.c        | 37 ++++++++++++++++++++++++++++++-------
 fsck.c                      | 13 +++++++++++--
 fsck.h                      |  7 +++++++
 t/t7450-bad-git-dotfiles.sh |  9 +++++++++
 4 files changed, 57 insertions(+), 9 deletions(-)


---
base-commit: 2b8f67cf026274450a444a363100d33b45040298
change-id: 20261217-pks-index-pack-fix-deferred-checks-2599c3760d83

