Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795928464;
	b=VCzJsfylOGeU00nzIeXlGty/nxTIUqVFM9I1bUVljSzHBn/9aLRQk/Z8WKXfjuouOmLL
	 LxWhDGDH326mLPFWP1utT0GxZSDb90GAqXnFRdc6R3fjJb3z6l19Baxookd0pIHDJdfRn
	 oCkuohhwD3/pORJvCEAT1yHyxEdsRuwSWoz566eEEuiHyXNkhts0IhshGZvuXQKqjaXGp
	 h39aB/VTMhZgB/QnDEDq7ycyr7/xeD/mGE1B5aTLkk3ly6oyPYY9YZt0xS+RUvcvN9Eu5
	 9kwBuQ5jwdWfeG7vwEvvexgt8G6AXWwNk+Z3dQup2IPKioDYDn5HSBGhPLjB0/daVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795928464;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=8fog0MGtennwy4WDn2bAC/kki9V0l5RFmFzuvuiJoAs=;
	b=a8agUMHsIZFe/JBX1po1DE6tg17uEVtLYebkyfc16SLv80TtK+B/XgVdjXrTBgQCf+23
	 UXWT/pQMT7UWH2tSuEzm1lnNwIiHQ7IYJoU+Ynu6dLeVazG/4OCvZssfmUyxN7BL/jGx4
	 vPJRHHsi2A362gtQCDvGrcbBsbMv9oYt/0juQ09e4uv2Q7Qpo5Kd7x7XXwbLhZIF3bTGT
	 V5K3Sj886EppVrDlqB7RPesoQ/cx1f10UWsfQAXjPmsZqTl8nXoipkUjWrp0vaulBn3EF
	 Tka/KLVmu0rJyxAPfkgBvD5Uua23AdjaY9s5oltRFO9pbgA0ZkMEBos2IW9y5zbhvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=RU6nKQAN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kCyktHha;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164D3606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 05:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164D3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=RU6nKQAN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kCyktHha
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 09E42EC0A08
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 00:01:03 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 00:01:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795928462; x=1796014862; bh=8fog0MGten
	nwy4WDn2bAC/kki9V0l5RFmFzuvuiJoAs=; b=RU6nKQANzduOAMTe8jp1uSMbOF
	ALechQYXTK7GL73Ol6VUR0LfOlukRlqahdu2+7owly+vBrdHKYO9LfovaM/lkCXG
	vmgp2Hvw2Spgea6aNPSJMPL6QOG43I/Op2izDh0oFwqF6KBGN20HFlDLoCF+EBqc
	9ojntYiMzZsB82sTpX+U1ONAm23bFBv6uadnqzZwm2gsbE6x12W3ZAm/MBqV5875
	9gwVKNouJwfZJXXgh6O1S9nbqh34uQGfjTKMxCM5F39A+gO17ui+FEuoa4tQdb1M
	uph776y3V8ZBKmzX1Ho5U5nN0bbwfhbmjAZMgFhRrM7RA/sBdlDGgcJ78Vvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795928462; x=1796014862; bh=8fog0MGtennwy4WDn2bAC/kki9V0l5RFmFz
	uvuiJoAs=; b=kCyktHhaoIPuzHw8G+ujpg3rjJEnAMM5kJxalP9eo6cGc5FAQHo
	/AS19sLzRmDL39K2lsz/NwhZWBmg6ND3C4XLLsn59s5rQ7ELzGIEkfPsmGZotR4y
	nux5s1JcImeyRNElWcv5vqObMis6OIXkzVKsJrKfCRHT4drYPJL+DIlvGn9LajpV
	ceWgOvgGx4lbBgCgdIpbqyXsu4opZzUtb2z4NH83+Wn8iypuNlM9JlNSXHkiHcpu
	Cq3m39VEX0oA6JIl7cB7qhiVJqiPCoT7OHfkEGiO5INHXT+tHeUoQutvJqXp+H2n
	ZChvmkrDKkYwj3geWXBSXbTBMQ0c1PHAgDQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795928462; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:K7nlqgiQkif4SZL+sFUuckbbiEjy1lXoalIKUq/D5o9qTpR
	fX2jCUx6b8MAJzCaERugU/sgHbv0BK0BVrf1tQi5wTzX4cmx/O5OPmlhPfT3qFUY
	A1UJh8Z2CrCauJOD3cOQDky4hE6rPyddDNIr76cRPWyihZAkzhv73JGGzfye6ifR
	P+X6Lt1bbXH8noPxYXG7a0wlLHNiZkbPgDmmuFuMLJlRyF0p678tuipsewU3KhpQ
	mEbAKBXoycaumukzFdHXrc9m5l/e0ze8mEFnXg6iPqTDvTZ29aQG1lPiajzw5DG6
	exLB3W7z9T4I6RaSF/t1Tm94ObanNy15IUv873Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:W0qyjAUvTSNxUDfQRIx6bip7eKaiM85L8ARaWY8PI3o=:DEzNgw/RQpVqhaUsx/4X2yYcpJhjUUghNDAMsGR9v+s=;
X-ME-Sender: <xms:jrELa7jpy7AxmxXJSoFXO0WvIK9brJtOzbqkwpe0ZcSYqk6kUehZvA>
    <xme:jrELa7sU33dkVs-punlvJyMNtnlZfNleh3ZMX3rvnVWFkC_djyV4op7i-XQNSxWwn
    D7ESX2vZ3cnK6ODgmvczfWNJgE9qfLnsPTLo2KTqOnQYgbFsj7Os1s>
X-ME-Received: <xmr:jrELa04wwwUDzGb5Ns6BhQ7rNvWVeUi_K3hrYAVKD0VjNNxuw29YIGesUZexynDrGXDM2Rj0iuSnPVGkABrbiWQND6pWjNi2X4Yxlnw>
X-ME-Proxy-Cause: dmFkZTEn5RrMEILNG3Xw64o7KCnG6Fb9lHE/eQPARB8lhT3WzX9OcvZNP3H6Ya2HZW39mO
    l+y82mI/ZJiApePmWd/H1ayA/7VaoPE19DzJZOD0LWTHPi2vWwoMUZz+tmluuvk0wNgaVC
    BUlF+uvPpouuSGi9LoVZ3Liavd0qc1zMODVWEerC8zrwLPI4BMsXwf2AoL02VmFDIK1yz0
    4peDsoAbZAN2F5ItFkQOYyue6HrqSRJxgi4OsCWda9Cv7zFywquqCIpOU+5Jk5Gjl1X1J9
    Z+Q3C15ia/qpZQvHd5Jy893xRU2bldn7bWM5B3cKBVct8xDrZwHIwJq7vKEZg/CquqdpEX
    c+OljjXCTyzRM1oDTNCDfCjhtBFeEBKzAqPj5Q2ImVfhtjKcTvCmpEcXowMWSw0Kdx88xn
    ZXt9P6oZO5RI99sWLH48W+vhii4dcGj982mLlFjnRlr57kWv+mSWEPfNyX2WtjAPZtTF4p
    /Ft87mZdtuTCK+QTUa8C8svYx6dOW12lK10VwRdF6e4MV4d7uojeb6DUwdOKFK3HeEyqf5
    W0TpVo2lEYSK60N1ZuUsZ3zjYD+P+xztYpeVhvoaiyxIvah5AqKdotPuEKuSY1/Og6Zoi8
    2FziSbWZsN8No1JoKqqmRqNsVI4HZttqXcP3i5GVtWeZrvWYwniLpSJ3IRKA
X-ME-Proxy: <xmx:jrELa_MUV-H6hcDwNpefnPWdvemSDnJhOVzofJcF-8do6OBomlFjLA>
    <xmx:jrELa6sMYJ_O1IOxehqwqI8EDdumGlN6gVNQMzF1X48te-ANBgFqaA>
    <xmx:jrELa6YlG66oL2wyouXTKg76dm74NxYQq1k4vfjWIHar2TD8i-Lzcg>
    <xmx:jrELa0yicjweDh_dBRlOPYxBJ1AlczRTKGqnffTu_7tuJ7QEsmqgmA>
    <xmx:jrELax901xCten4AuCleij_ykBCn9BVEx-n6XxBweAS8x-z3dXJ793wb>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 00:01:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Maik Riechert via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Eric Sunshine <sunshine@sunshineco.com>,  Patrick
 Steinhardt <ps@pks.im>,  Maik Riechert <letmaik@outlook.com>
Subject: Re: [PATCH] worktree add: skip HEAD reads for destination checks
In-Reply-To: <pull.2339.git.1795907202117.gitgitgadget@gmail.com> (Maik
	Riechert via GitGitGadget's message of "Sat, 28 Nov 2026 23:06:42
	+0000")
References: <pull.2339.git.1795907202117.gitgitgadget@gmail.com>
Date: Sat, 28 Nov 2026 21:01:01 -0800
Message-ID: <xmqqzeusp6ya.fsf@gitster.g>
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

"Maik Riechert via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Maik Riechert <letmaik@outlook.com>
>
> add_worktree() calls get_worktrees() to check whether the destination
> matches a registered worktree. This also resolves HEAD for the
> enumerated worktrees, although check_candidate_path() only needs their
> paths, IDs and lock state.
>
> Use get_worktrees_without_reading_head() for the destination check to
> avoid these unnecessary lookups.
>
> Detached git worktree add --no-checkout with 200 existing linked
> worktrees. Median of seven runs per version, with warm caches:

This is a very minor nit, but the above reads like a note fragment
without a verb.  Something like "Measured with 'git worktree add
--detach --no-checkout' on a repository with 200 existing linked
worktrees (median of seven runs per version, warm caches)" might read a
bit more smoothly.

>               before     after
> files         11.13 ms    6.77 ms
> reftable      18.86 ms    7.60 ms

Nice to see that avoiding extra work yields a simple, straightforward,
and expected payoff ;-)

