Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010902;
	b=ssj4rIKlqoGPEU7EBAPOskGmtOddDnKyzYzcag55dHZdbSJIw7nKTX80ps/2Rk91x0ix
	 RU+spJgHBWReILVBBJDSBzLiy9sXPA2qRBervstd9BSqwEjmnM8FD3u2jrjBqKWViN25H
	 UqitMqRhEdfiG5Z9w3+b+2Hdm1MRQnrJUtrxvjkzIGZ7cPaBPGe1D5ca3IRmm0en8HOF1
	 3PxU1/y+MEfqr5Lb7emu4oP0fi/bwgACzCnFNn4scpVneNWjFcz5n0Dqx+1sVcBF5XtOw
	 HAiU25jlqSzJFTj7BX2R8n8lJ1aVqppSxhM8TJcX89yAyApYpLr4D5+OMqCKwNoGsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010902;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=erMg9XNIP3wX1K0vDdZGpdQzm8UF+UrzuWPfOlDz9LE=;
	b=ZTkOfxhgO8QR7vdrazmp1rlu4gBiw/EWAMF98ieTy4iDhuwA+nZl2dbzbEQw2Mxun3Vy
	 01QpSJr/BHfM2NfUlkQIHTNGFM08iDgzcf8BsZcHYLdtRU7cgTMh52MdAUXQP1ymTCdJj
	 ThKTJ2nWh6CZ5wJ6Ftn4SCIk21RCVrprpOkM2+6TntF225teJet4GkmybJC4iXlFDjHBe
	 SNckAqWi1JsCgnEgisOv49f1AT8r/6ucBVmGfAqlgdWjXQNXCyjyaGSK6yuRuJvPlm9T0
	 6pBseQFeaMNOFNEuBhp3T1eKTieUuwbav+h0/R2kekvgSVWrRflQSiqNPoXZuJF72Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eRQ8tdWq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=alFT0Xkg;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FBC606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eRQ8tdWq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=alFT0Xkg
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E479A14002B4
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:28:20 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Wed, 23 Dec 2026 02:28:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798010900; x=1798097300; bh=erMg9XNIP3
	wX1K0vDdZGpdQzm8UF+UrzuWPfOlDz9LE=; b=eRQ8tdWq5dZ3u07j+93Z6BWFTT
	CXX6TZmVPT71rbE5D1Iu0bPjLmqDyN8/mJPIqtaSQ3IptOG+HiuougvTsbjVSLpS
	+W5fOrnKVynDcgaqCmgsxgX4Z+zPOguGZ38udQW2NJgcIgAMe/vAfYVZnoIhaeXc
	V1MN7m5+I8HxvUqtlLj6GZJ8Ap9xBF/rtNGS8LgctNc+OPDNMpWs4uoATjH9ObBW
	ve2TMKzQyco0AKd6p9KXir7PrwM0uUZ//z4O+scoHa+mXiDbkvX01OUZ/JdlriDB
	TbgsKXC+l9+eew7K3AHMqIKXBpu0djwovgxjbPN6ssxkQaO/ZWa8Kp0UaFsw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798010900; x=1798097300; bh=erMg9XNIP3wX1K0vDdZGpdQzm8UF+UrzuWP
	fOlDz9LE=; b=alFT0XkgheJlidpUAn/y4IvjTFK31iDPUsNz8fuT7WCmYuexAQm
	UEcXFxL1wcjud3y5wzfimSENtMVR8PnzLt5C9LixTU8trtLf0ZY1zmSVSpCorSBq
	9b0qjk4KXFTt370F7+Ze4C2i3eH2yvBqVbV0964ogku5plblX/9Qf0AEliqWFHoA
	3fUxF+wgfIYlZYWZDn/yU0FEieKEsj29LMH8hnvVNIFxqI4j3PzZ/JspcL8yHjtD
	A6u0L9CtWYHL3XMJjhZ7hnNdnI33hrYhVSR/gpFPR7UV4tSz2amvelzzL6j65f1/
	czU/CzEUPXgk0t6xMAnzk0ftNazePiIMyyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798010900; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LtH8ZFTrCuPL8BZmSbLTcct4bg1Mija64nxyMhPTuxo0Wwb
	BnKOIirIWPyxZaxIpQPs7KG18AFGaSYdSKOwrcPBGTQx0eEcdF2HOirln0BhkefO
	s/92MRkK1FbfKvz/SBd9hiJ7hRxd3cyne0KuJf8zG31Cn4zTx1VBXRSQBfU6aOg3
	1MCcHMAIt2rtNn9BXUOixEU/y83BU5srMiEYxjE5G9tMgLDc4ebMhRBh19PyGMDn
	2mAseJtawLLbO9vhAR8rmHZGpMd818PH2h3hW+38qbliDhIsykivDd1F9T76/SQO
	EW2zxzh2xNwgWoQS4nnpYxuGUnQD+QCcm6gtCDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:nM1EeHCJ9qCUUvI5sQUnHUGqRbxcIvwuUUNevREnB8c=:Mq5ywCsSIv0SbQ5BFjAOwC42aFmTlVdDOQpJa3IzTQU=;
X-ME-Sender: <xms:FHgra8dMQ5XFd4dgzPkBgWbmAu16KcV79vJ9zD6MlNJKfOPcEdLJmQ>
    <xme:FHgra9R1f-xwgzt6WnkD8tp3hq5Qdz_Z-yUpRfT4NouDVK7-19fBw_VgduPFZqVKT
    zd82ODTmlvkNZf2Lmeq6FDfFmHWkobNv_jhQXsCkmWm3-wRwSXdvj3N>
X-ME-Received: <xmr:FHgrazthHkHXtl1ENH3FX-zNfza-8k_hMlrqHS31Qt8XxJ0vHQ0CXY2KyrNRyse-6-4KETL6wboQ4RbsBQQpNReGOmtHc3vC_A>
X-ME-Proxy-Cause: dmFkZTGutMr1sob/z9hAzXIbksTggEHfKiXWcW5iZD7R/yuKfHBE7jZp9HPWV36x8cRDgP
    3suPJxtMEqH1Ppyt47wQr9i+9ZtE1FJoyGJCzTzVLFXtiMSROW/OL39Qh4SoazHyiLu6Zg
    d6To3jTo/3azrbU6ZtsBJpwCBmvcnlyekmXks/1SsaPg9r2aW9lapTLyCgQIKVsV7ZFE8F
    ttyZgrpvPacVKGK0sFBgMW5ntnqWkeZQHi2VBHMy5STSKdk/oI1H+iFBZN3+safWSRCSBM
    q2cC/z0ldByDYm4iztQkLbN29F7zCDRA+11hjF3OS8iQlGzGovb8W5vpYh/nTajBqoqgjj
    KtRndRUWST3sXYxAweZ9Vrq/h0ZJNOc3lF/L2o+6fZ6hTWDJoeEedSBWgohWhj2NQi8Qtr
    EyUUY5rE88HraPP/WZMTM/RbWL+44rCWFNtlE0y9f2RmvLB5/ACl+A1aMcea8wkeqtpbCI
    /7rsUbbTxttlL2aLl/uSANy1G54pqi444xcAQpoLdLorL5Q/vJ1ay0KxHb484pRpupUshC
    E/Qps27cNcEE2uyDuW3KE2VFYJ058BuGSopU7YQK5RZOaO+0Hd9secxOjMEMEWfbyzxkma
    TSuDAfGNvRXBYaKoBfTKZckVWnDDtq5i7RLdwnfPjq/MQFJZuafozWBhNfBg
X-ME-Proxy: <xmx:FHgra-eFl0ZJC6Qk69-lc5v0KblkXIMWYiLGTTwXYq4qbTRbv0AMkw>
    <xmx:FHgra9YbBBzA6Hei7N5efeLVVyc4HEzFSRvOIwJAbc_IXA2jyqf4zg>
    <xmx:FHgrawYcwryrS7jH648m9v_D9jX4lzsxkz-95LgKGM-Lt7W359cvuQ>
    <xmx:FHgrayKjHlCgpFtr3M8fbJffqTNdII-Q54F0AD7Pmeaa4u3hT1cHaw>
    <xmx:FHgra7IWewUGAjkeq8xqgYgBplYNS-G99oq3JuZcS05hDGpSeyFIvfS0>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 02:28:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Phillip Wood <phillip.wood123@gmail.com>,  "D. Ben
 Knoble" <ben.knoble@gmail.com>,  Matt Hunter <m@lfurio.us>,  Kristoffer
 Haugsbakk <kristofferhaugsbakk@fastmail.com>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH v18 0/7] fetch: avoid fetching every branch of a new
 remote in a shallow repo
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com> (Harald
	Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026 22:59:39
	+0000")
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 16:28:19 +0900
Message-ID: <xmqq33roh2wc.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Changes in v18:
>
>  * git push --force-with-lease now finds the remote-tracking branch of a
>    remote that stores it through fetchRefmap. It was rejected with "stale
>    info".
>  * git branch --delete-merged now keeps a branch that pushes to its own
>    upstream on such a remote.
>  * @{push} no longer resolves for a branch that a negative refspec in
>    remote.<name>.fetch excludes, the same as @{upstream}.
>  * git remote rename now moves the remote-tracking branches stored through
>    fetchRefmap and updates fetchRefmap to the new name. It no longer warns
>    about remote.<name>.fetch entries without a destination.
>  * git remote show <name> now lists the branches stored through fetchRefmap
>    as tracked, as git remote show -n <name> does.

The issues from the v17 review look cleanly addressed.  Unless we hear
otherwise soon, let's mark the topic as ready for 'next'.

Thanks.
