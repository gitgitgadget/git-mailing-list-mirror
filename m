Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247909;
	b=KymgRe1o9FaEsxbVIQELoE9yXNN2qAZc7hW0DoSZZ08BwgQcYVVElVeourLqs/T24QZH
	 TvjYOQao89WE266jbYF2oyLUD9GWp/XoraGrj77BrnUXmTIQL5TbdIRSMfX8j1YR34St9
	 uHJBz+3iR3aNAsW9G55UhkvPUao3p8ay8bMVkzgUtpc8yyALHLjVWNs0J31m7hjuHhELs
	 uJOm8vZiYQrfX4ZkaeOOTfz4FM7Ldc+wvcY3M34FsmxIn6LYTXEZsgsEyh13yZ04utkld
	 oB5u4qWelGN/Rynvk7ab0rLYEaSKX18bcTkDJk5uDJRGaVNlQS+hTgDHg4nD76NeXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247909;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=S1R0vKoqHTQxRTN1ajFXWXLO4KxVVRUHLUme+RfwnbQ=;
	b=UjgVBjBcgV0hQOYXToeWw46P9OUs+4PviyoPPkLfOwhZUICQLbXpXWSxrjLlI3cyWVbJ
	 bHl13fwINnUeqMIMCYR3sn89HXBBw+SQsCAMBmI7WxxJJHsDkhCMlQ/0S+gA6vkiQxNn4
	 diemZGdrazzFS3K6eTc0XY/x7JcwxsPW+R/zV71PMwqSfD9Z3rFT3YZ1kMd0nIyOBYtLq
	 rE1edBcJfKtuUnFAMBsmYMJa5tXbxxjGp5fQictTL8dIy44U+AOjpC816A0PsWSaAvX/6
	 AoYCBuBsdA3WowntmDkE8oIu8x7vS6ljVD3LVbz8VErlVyZDvRgp/TngKt6dkL2F/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b="MXx/GF6O";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="pZbP/ZQQ";
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D50B606A32F
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 21:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D50B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=MXx/GF6O;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=pZbP/ZQQ
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 8FB571D0020C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:45:08 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 16:45:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796247908; x=1796334308; bh=S1R0vKoqHT
	QxRTN1ajFXWXLO4KxVVRUHLUme+RfwnbQ=; b=MXx/GF6OG3WWiGWrIvnlwyxlT5
	YhW/dlpmUwPYOOKVK2meQhZ8YQm1cWnW+sy5lptdd5qG01pgVpW/psD4YXFEzHo5
	yukGcJqdis4HkYYc9GJ18iS9YP5g06oSnrMBDA5+KF8RnIN8TDz1LEvqxzVHXPj6
	abSy1KKgJ69R4lQGg5VzhzC3y+ToD0xCbV3Wzmz9DDy5tc+7UUbuujflyWPHdiIM
	PXqj01UyqLmDrYxEHNuDbbqP1r1uLMStS0rEPD9a91Ejkg67Zy5svWOkSashyokP
	8JWxJtCI8IbhflI535338fQz4vD5nkFPPi/vxBAlF3Es53wlxU565sV0OQyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796247908; x=1796334308; bh=S1R0vKoqHTQxRTN1ajFXWXLO4KxVVRUHLUm
	e+RfwnbQ=; b=pZbP/ZQQnFHKiPFgSem1W1Xah0eP1nFRcDZJ3kQAh/d6tvSWU3b
	Uz3W0O9T6d+AijS7Qtk7lsQz3dQYsP0zY55JMpiTz9JVOoojkuXL1MCpLRPPvbi0
	Tz5ZUvFUXHG44RGxj355XDG3O0lODk9uzyAB6NhP9C/QQClw+B5UVHwR8/UAFyIl
	K4mVUm0BKzhEczE19fAA5sEw+q9/YxvoKGRag2QZAinDwXVD8ZlA73b2Gj3Bbpdz
	NV1lSzKFzFmZaCVCFPCZaA3VKZFekdRQT31ToZ0DP7BXiP3GopJE2DQ44h4wP6Sx
	d2MLIUbsuVPRcmWgkN6KDDc/zL8Fxb69gXg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796247908; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:j4CZcNaHwV4u5hHo4WrtXKe9JjUZoV092Ii1KHjp0sPRm07
	ClFQP24a3RdEuaEq+Tw+ugU1ZgGYkyZhuJ5Gunon4yNpe3zKs5cfxXCgYYsswezb
	Auqut7Jp3k9Z5UZHGabZIuwvDCw7VF3eDlFBREGQAIzwG1wWnm5aoi6i/niCx62R
	XQ/4TuPvdpxJGY1GKP+nH+CqPyOZBeEHqD6yK3JSCmqrkpoesQn1jTyUEiF8HvWC
	UWIEAxieL7a1gC9XIquKt+XrSNHip9KXFvbi8OlxECoDPcK/WgZtlGFYnD0rOBZB
	TlBNqg83WXv4QoiOlZ70V8jfluSihirJYU6kOgw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:RQrNqA5MdfUPSJrwvY/9bC7iwdFCRXTQVYInnRZfkyw=:x6SYsZGPMAV0pd+8sp2EDmjO3Y1SXDKNkEi08IhUxhU=;
X-ME-Sender: <xms:ZJEQa8gIo50avWhP4A1WNwqD40_xvOhyvyr9EWXjjfyseWPwz7-G2A>
    <xme:ZJEQa75T2ztKCVdcEWEcU0sm17WV_m767BsjhCbF1m1dzJMbPmABp9ulyS7Gj_Kjl
    nYhrvkrnZeKlMbTyfndt8juHQkk90MGa-gOhmhXK64PHUtsxlWJRQ>
X-ME-Received: <xmr:ZJEQa8bu2SM67mjwkShI10TAF5QfT0o49Oc1q4E17RbAGU8AH6pDkpFxo4cidk53KPmaFFoHbKE5ZpUvjZF3dDEajlpipIiY1w>
X-ME-Proxy-Cause: dmFkZTF1yO1eaSGTuoP1WqKHeOWP6O/rlCKS3rRUYo+PNrbmsonvKeTa7d+hszN2LKnpBl
    ZnuFUcsSwQxtIGVVDcg+V/OA3+2p7A4lY1ziq5agPq+iT3S0t/QpPK8C5YvgorBtTWPKtZ
    zFSda7j5sELht5aK+lRb86Mdy2Zh8QOUuDZXlJGrDgHxzBGt6nwNlnQwDCl38fWiN/kna/
    hm+WOb1B2UL1vHG91RwpyxuSRsNmAehWqRApFEpJQW4wPvpe1Denkc3di992i7Cc/FmKSH
    72veOvllkgTrX8TaUqn3zS7viegMZpfsnnAqhkWgyEC20Ug9na1SkGxKDfLygcsfY8lrOu
    huavevLFoMMBOfUxHskgCwWlS7L3K7NvwvQ+VZIU1SneOq/bikWHfE2TMlLhP1Fb4IlAGU
    8CKkYYQF5GocJcG8oY1DtzJ93XUNJmhTQfAcevx1xJowDP7Z1mVwtJZ+IEE7ZoGnNMevho
    fQVk3rDGk/KqoPw8e6p+fn2PRL3j6IQP00VZcdvcWHHx1shlOVQ/ogSUdIBuy1QFqtbpp1
    SlzxpunF9BwdaT29hupoYy5ZZNEcBzcB3rFvi0zk4zplkJHUgLNasWg2ejfLWZ/ZRxv8yI
    PYDj3mKCB0ZshOXmaD9EQWFCWD56biEklSzWzGbb9GKPrWgX1S6a2iQliE8A
X-ME-Proxy: <xmx:ZJEQa464eWjcoMm6_CnWYO7Me5l0pvjEuBMhazTMwJEL8x-111XCnA>
    <xmx:ZJEQa3DloFP8VkQiGwE5oQX9WnNbNTFloTELUu5hqWNTymXVSLrVjQ>
    <xmx:ZJEQa2eq4NC4YkZPVYQczgtnLGS4hWC8i4U2lXpvcNF1PDzQzDkCDQ>
    <xmx:ZJEQa-Jf7ofuLg30J64CflahepAooBBcD5bD24jbI_6v5Z0w7Xu2OA>
    <xmx:ZJEQa0IYcWo6sri3tSy8UuaJIPZ-DQRYHtvSBfqeMqFWtxmWC5THp1Yv>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 16:45:07 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Wyatt Holden via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  stolee@gmail.com,  wyattj.holden@gmail.com
Subject: Re: [PATCH 0/3] Make orphaned commit checks configurable
In-Reply-To: <pull.2264.git.1794337920.gitgitgadget@gmail.com> (Wyatt Holden
	via GitGitGadget's message of "Tue, 10 Nov 2026 19:11:57 +0000")
References: <pull.2264.git.1794337920.gitgitgadget@gmail.com>
Date: Thu, 03 Dec 2026 06:45:06 +0900
Message-ID: <xmqqcxrjz7a5.fsf@gitster.g>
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

"Wyatt Holden via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Hi there - my name's Wyatt Holden and I'm a Software Engineer at Microsoft
> :) I've been working with Derrick Stolee over the past few weeks on
> optimizing git in the Office mono-repo. We found some issues around slow
> checkouts on mono-repos in an automated environment:

The context for this topic unfortunately has already paged out of my
brain, but going back to the list archive

  https://lore.kernel.org/git/pull.2264.git.1794337920.gitgitgadget@gmail.com/

tells me that (1) the overall direction was understandable and
agreeable, but (2) there were some unanswered questions to conclude the
review cycle and move things forward.


