Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338231;
	b=TQATDEdekZ4p7ovwts1B1eTTfQNvxgElm34qEGwqJUNX4J4uLk2WGaqZpk9Xan8PLA3x
	 fnh36cG6akcSsZIp+OUYRKw2zpUGzeMPuedTZDYC8kJAqSY/xha2DUqB9bvJVNovHS+uw
	 AZWE5+0Y6gqowT9afBfmuOPFbn1ceVqm9JFpkkqHR45MuPo6t0aMECg+0BdG4DnFS9ysZ
	 hnBM5pr8snafcKu4r/FSBhryJYYHScIIfPeZ501WsoJPqaA3IgfQkG3qJ2Zq8FHmdvL+g
	 3yBfposaUUKIqFugrTGP4tPQAeC9xQfor8hSsCw8vqYPFuqkePeBKqhyVF2UR5FqwwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338231;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=bd/KUPa7rzGXrknifqj9wWwgVogCFxhh4uAqaIXACQY=;
	b=te/zQcn6/LQUKrMeYggUCCvRPBNkhvnyU9fJNsOrtO6y6vY5/gcURMiLrY3Uet8SlgJ6
	 8vS1ZYvMreB0ziVbJt+hFJSkEJdjKPz5Tb8QAHArBcyJJQxipR0AkEJsWLCpxEnoOv2KN
	 HL29RX9hEeDe2ml/fSxS30oqZIL967vJ/I1N1uR1CuQ2AJwr3uKSo7SOogShAwZ/ZfaHm
	 xoVSxaU1kUy4gnEKLYa1u5L5ZN9OEpyvSx+vUJDuiQalVGK4mh71Mr+F/qnljpMt9CFmH
	 59dNh7W4k6uxA6DhsNMCbd8hwLqzsd+gn0V1pVUjqE5QzSOmjVb9QO5X4y8fFh5WNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=c5v+2gnl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="jue/3DDA";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191CA606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=c5v+2gnl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jue/3DDA
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 3D8341D00018
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:37:10 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Tue, 15 Dec 2026 07:37:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797338229; x=1797424629; bh=bd/KUPa7rz
	GXrknifqj9wWwgVogCFxhh4uAqaIXACQY=; b=c5v+2gnljjmhwDS10WhdsmxlaO
	FdhAwMk1J7PY1HqcxkOc+Ru2iEA3vGebVDlYUIbyPeokYk+Lq+aFr84++db7TP8t
	RBKkh6EUVBGz53w0u9aApWpEf14fq7FY4Z51cfGLzHSGOfhx1fhHr72AsFzHsx79
	3x5qqvn6lIaeTsaKIpLrNTk8hpZdG4/0bCZOonIAnsErJqRyGw8v9zDIYFohx1pU
	M88okVpA7765EH0U1jKlKHrF0oZR4WsPzX+gq1o7SbUAOorJi81r3/JzFCxNnwET
	hOqaSFmrfJgde6+wbu8VSkx+EMEnBnT8owhKb06rTift62bQWnM2GEDfTrjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797338229; x=1797424629; bh=bd/KUPa7rzGXrknifqj9wWwgVogCFxhh4uA
	qaIXACQY=; b=jue/3DDAT6pDkfvhIqUpeWx4adQaJjy893MgSKwjVyBO2YefGp+
	/TpGktAPGWUl4xms7uRBq0u14ef9cUIiQGobl1666L0XQCPVDgj9JX0EmvYp1wD8
	8Ba6onPEeJ9JHe1R0oLzVHQ3rhwDanU29NrX6tFiR66YwXhYhBBMfdYQfl1CQSA5
	mtgwwda4gXAac2TS5ZUv6F8MA7/bqecy+K9wd8rrGieSmM7XG+asnwV23wl2fZFp
	KP6OW36YIaNX7A8tqfDSabzOlvWWh72OJXimeUOUffB8FIjE3Gn+HarIu3ZVvoR+
	zeIxYcwZE4oSRT957iFurf4N0dGQfDgJrSg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797338229; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ie+LEftKWQ0YMfkqow4vwofkFOocMybq7fvMbKSv+Xug+JY
	rEW08SBPSSiCQ6Vk7usgw/xu+WYvQLgSNyxZFDdW5QYIQNmIHSvEMwVGEbsvjLiH
	mTO6QqX00lXM8c1bgAUU2Q1R8AJtlNWaUjQmDPvzoPpAXXo5deCzdq9U5jQgxAlx
	Lx5Ui3FcqIJoWSiyUAvZW42eDKfIDdgbkfXnMwlA0NwWDs1UrmwSI7yid4AgqDU4
	veUtldiAjDYM4nhCzg6jL4u97mdJM4BDMzvtm13Y7kaS/rUG0lIyjVXhNVzxSrPY
	Jv9uJuw8NSgRqliXJNi+RPygmP4iiv7q94B7gRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:6poRe5LKhCvnXHzsVWjxZEjsiK9E5CIBkkojHu2dZe4=:GlppFRrnYzEhbyk16z7heUM1nC7dW7PEm06qGbrTQNU=;
X-ME-Sender: <xms:dTQha7VDodV6c9PvSWzCiSjSbJHHyXDhTNTxt7R9N4-axqlSkK7lNA>
    <xme:dTQhayptw8e_0DE9LOiCoZo84Gze2BrLVGGgA2fN6n5QROxL7vCnEi14wvKIImfnn
    TBn7wHTXmwDiTt9oVNiufXRI-2CR2FzUJd8_xwdnANh-eUr9KbD>
X-ME-Received: <xmr:dTQha9n0jUQ-GKrig7WK0cPtUJC0dFEZU7KvfCa8Uy5d__ocCzNXfQO4F5-C5Xk5u0-Lqu2D9IvpCsU-z2-dlPBZMDq8aIi_gA>
X-ME-Proxy-Cause: dmFkZTEYd3Wv9YgcSu0TMIZQQq1Llb9+6hYVVcuhjq1pbUA7myVEmbBf8NMGos90cqPK7l
    /cX9EdsS/vALbko2YFOC8PaByfpwCgQ1FabFpDpXhiwfD/m5CL7pnI7+uGLhheKIExJwcD
    eJST2JNfa+2C1dQzi2t1wvbPpHIQccKl9lo2o4hFN4g6RYRpODx3h9o0sywP4OaRzqFvwc
    CrNxjvbKbu9zdZwT+pz9ArU238ndYI1IY/udxAafoQ/VY+7xAzIFa1YMIZgfbEitOaAifg
    7sNCbZFUrLDz3wzsIHEQ7xI1QxRRVo1nCOwXDZdfPJJ/HXxmeWgd77e/kANBnxGm/jDzOK
    fnHM3P65M/F2e4Ea95lxkFcq+nSUABih1caFunJpNrbh0tlQHELcImShBZcTcazWxEfLnt
    NaXYFhPRJ3g0HXoWDXzXkSAH+phTcK/n8xJNVAQIbrZ94pwyhY9A4kO4nXR8B3zXWx2OFW
    QvfZYSsxDMq5v/VgQX7ST1XfG+mQV8fHiQQT0Reh7iEabRUclFiSjreYox0a/bAMyJqVep
    o8hPv+8bZTXToWT/koJKjODuvW6M9h43gDgFyrc9dkwMaCx8/WrSU18d0+R5wC9uCKh0fj
    6bXh9C2eigW6Y3O3CbOisZa7Jikx4g7yl7DpwLF0/hr3VBVxOHmILZZjOuwQ
X-ME-Proxy: <xmx:dTQhay1UYRXnSJux6y1rA5ehjDdvg26xQW9U9kK_O_q-B_F7aikvUA>
    <xmx:dTQha6TTy1MLp5Iu9_rb9NtPPqe7Vn9fCXYjDtjPeXzpLSKXo2uWSw>
    <xmx:dTQha7xy1gETAXhpWrZ4RUjqcFhWgAhmsYtL9dg5Gm5r6sy7cDYkMQ>
    <xmx:dTQha6ASd8OiP0KJG_3QDZsS7d168GZcIMR_wtuuFwQE5oVWx2xekQ>
    <xmx:dTQhaz6gu_RCw6qckLwFobQ60Br9b50isAR2tUIg0Md1Xae_Bm7U2f_H>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:37:08 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elijah Newren <newren@gmail.com>
Cc: Derrick Stolee <stolee@gmail.com>,  Patrick =?utf-8?Q?L=C3=BChne?= via
 GitGitGadget
 <gitgitgadget@gmail.com>,  git@vger.kernel.org,  Patrick Steinhardt
 <ps@pks.im>,  Taylor Blau <me@ttaylorr.com>,  Patrick =?utf-8?Q?L=C3=BChn?=
 =?utf-8?Q?e?=
 <patrick@luehne.de>
Subject: Re: [PATCH 0/3] commit-graph: fail instead of writing wrong parents
 when merging layers
In-Reply-To: <CABPp-BG=+JYFO8iBc5aRFzY8BFH4C03=YHOnXn80x44M_Gc4sA@mail.gmail.com>
	(Elijah Newren's message of "Mon, 14 Dec 2026 20:10:31 -0800")
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<dacc1f49-23f8-4742-bc8e-08a93e89da1f@gmail.com>
	<CABPp-BG=+JYFO8iBc5aRFzY8BFH4C03=YHOnXn80x44M_Gc4sA@mail.gmail.com>
Date: Tue, 15 Dec 2026 21:37:07 +0900
Message-ID: <xmqq33ry4t58.fsf@gitster.g>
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

Elijah Newren <newren@gmail.com> writes:

> Junio: these are _not_ regressions in the 2.98 cycle; they are issues
> that are at least several months old, and thus can wait until after
> next week's 2.98 release.  (Which I probably should have told Patrick
> to point out, but forgot.)

Thanks for the clarification.

As far as I know, there isn't anything cooking in either 'next' or
'seen' that needs fast-tracking before the final at this moment.  If you
or anybody else knows some urgent one(s) I overlooked, please holler.
