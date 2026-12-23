Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018102;
	b=ooh03AxOihrUDaFf7FqfWtRe6z8PP3hPTt90ynfCFP8Id0TrXi/wLwhHTqEKVcL0j9jn
	 iLlnJfWaIQpqRTCyEs3/nxIT9gwl4E9hwy13TrNIyCAdFCbwC898HXv7QP8c9+lmnbaIF
	 WQyW8ZcDTIAjybBBlOq70nrmp9zyb9Vup3Rl11rxrJH0N0F7enDVqJ6o1iePVSeRhIKEN
	 oT48yrhotPwThX7mpPxbyCfhdCMmZpnEulG/BEN6QyJ8PVfkw2bGsaZJM+AyC8I0+9Y3D
	 v2UCu7agsBe7HLLGSPnhiYHGSsBHPdKq+ak3xYU/dFxqT9xAU1jy4NcfIBanVRU1o0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=0w3ecLxIcA5BaCzbuFWTk4nlXARqzGOa7A2/ktMWRJI=;
	b=yhGdbhVS5e9LzcOgVS7xiolHD/AumAfD8ONtEhPruSQ67UT2HpLk0Gk9bxaRyePuXNCS
	 QUT5k1IKwxfuYEHhnTQBtg+fprcKc/WR4RHihB12QNGap/VAZR3WlegfhEXuHoA2RpZCH
	 dHTaHuDsSp3mygRmLxCJRse4NG/izP44A7lOD3YubK/aghuEOhCAtgBV0FTXqUBQLj0sD
	 YJ5rGQpLshge0h652eIp5HjozEgBpJQpJBfLSCG1NRRNGArCVL4GyxDe+iLSK9DVz1/aX
	 d1IZ6A6FKNd0na2EBSlyyxmCld1gF4P4lntWk+8HqKGqhMowHavAYYEH3DcPI035Kjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="mK/8IhZP";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o2wSJ+xG;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0048E606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0048E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mK/8IhZP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o2wSJ+xG
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 09C4FEC03A9
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 04:28:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Wed, 23 Dec 2026 04:28:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798018100; x=1798104500; bh=0w3ecLxIcA
	5BaCzbuFWTk4nlXARqzGOa7A2/ktMWRJI=; b=mK/8IhZPZNf9Umvvz4XUz8saeO
	lQ0C05IKhxkyNMgkRlAwhTPh6O5BY9GHJ6XQlS7CVllh4jukPyCtCdASmZxJg9AZ
	7v8EvI1mpqYkAVmfVJvcglFkDi8FkALpLYTufhXxdFYo75IkiK6bxyfvjV/p4TQ/
	OOxURAWLCVBSbjL7wis9Og/NpLEgmcA613GvnhVOQ9+jQj64cJiQf3/YPsnXuICm
	4gUnQcs9tg3DtIrk37PbdfGH/BPgW+262mSzmhWYqmEQdgcCBpsKJRATr9sGqxJ0
	QdrX6DBfFgtSG3dj3/EybqkfAItPz3JCE9+T0P6D4CNX9O3US1xgmCACtTcg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798018100; x=1798104500; bh=0w3ecLxIcA5BaCzbuFWTk4nlXARqzGOa7A2
	/ktMWRJI=; b=o2wSJ+xG2pNFtSjzKsVUsKzTIRaqtamtvkW6h18b3xJI8cT+66X
	3oxzI+geBFB2FCC4PCVVCdxSkC9IO9ub80DYDjhmzmy9uONLoklbymTfcJL1YUu6
	La1tEsiBCB4TT++Ds2eAeNeIPiqcO18M4syE/LGq/3YHrqEI4e8yZo1hlyRo+Qzb
	XSi2xJbp4hgx6zc4CR8tS+eJZY/tAC+/OP14/PfY3uGjQVX6rOy68aSFskE+hxrj
	3C1RFELGQyzOvmkSCo+ergs9sV4yzHRYuBKDPlzJJ3a8WYAeOMpCPNaZxHqqzal2
	0Dp8ChG6IMPslFOfeMftIRZ+94Px9TUeEBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798018100; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BFmTgfW1D1o1ERf6GveMZXszwEokbRcjQoPp2FoTpIDEcQa
	U4Uysj6Lc1pekM+r96gTrsHX7NAgBrP3dKCEQGJsBOqMv9K7Z3UPUWw3oArOo1Ue
	9QKq1LuaKBxukdVuSrRTUUwXVZUadudtOz2RUv21M3rcmEzIn4nqHtVJ7bNHo77m
	8PxqI6tNzW73rvcMXCVW/VEMaAX+M3aRpfM3qHkvmHHz+0ZvLs8EHRgQLbD4kQ2z
	jltw1I3M/EOSunULD8M8iGItfmtHeeBggiJDx4dBn9C9V+w1cNS9R22IjEKqbHZO
	mDbefOjQLVgK4x4IFxP20HAMwjNr7cXY0qXNG9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:x7XwRDT9unDhI4932LuXHirSizARZkZSuz6LNfBNI9s=:fmXtgwPeDGR/6my7uo2lqyV8/E62/6Dy2jebelpTKEY=;
X-ME-Sender: <xms:NJQra4CxjAWEP6hK1lwMov5_TCJvL4pU5rELBx00yl3N-I13Uhq8AQ>
    <xme:NJQra2Amcwn9zu0nfABS94Dlojo2DWMcofvw2wGmhLEfXqEIwKMInBJBEfiFIy5SB
    LRB_RfHiWM4rhOIBMCN0uHJkjw9HtSZ9iNtHDaQAomp9p0uAV5UCDU>
X-ME-Received: <xmr:NJQrayDBoqBs1FTS4FrRWf9LkfgupKw3SmaiauMaiC_b-BYMSV0dMiWSbZ_Jc8xjGfLPCLEcawT1dtAnVF6K7heodYqGX3zYIg>
X-ME-Proxy-Cause: dmFkZTFq8lYf+60nh+6Zx7z5wre8gBF+WYHFEpiiKrL/grMYnMl0f/jzRM4Q8o3guS/z2d
    uviZVf7WVNG7Unh6D7cdxJAb/QqVWkeS33uE1TM5/RI+qGL6QVV5AyQ/QUxNEnReinrtHA
    2LBjp9QDNftJQZSc3BJLqFpwisaXrHIr1oEDUo7E5IlAIhlP2r/VhcGA1ahEjNU2D29RN+
    6v/JwBSu3i8k0xqvOWbKZxKH4O2ck3oCgmx2A4NPhBrG0ifqXYZd7t5+A61Sso+38lqVwD
    cMEPN1KzaP/NkCI3GSqv1VROtpgoGT7grs9N6WL2Li4Vvbbw5s3Ke41611F5OTQTZPejnb
    Eiujerm/mIIJiktz0sMkDVrPeHcwnzCI9cD2x222s2IGorPAqiXUZ8oG3iUf00udB3gFY7
    PGO8TOwmhAW1rCLyEJi2bgbXbMuBc+cL6HuHyEkmLyi13u1KzYX63LTMNdzBpYQTYDlWHi
    aYHaa4QdJyfrhjOlQJ/EVvhQchrhcMh6UVa8jxOEpxedyf4CII+RSFLwhppYrABfDDvVhF
    Xkc3Iv32G/iWEZ3Hd/TXxImNxwCU7cNlW9WA3+Qnf7UbLIXWb7CuNf/hnqqHcxQzkDFsyd
    2lgcfpB7uOg5qlatk9yCR0W34EzHUsYPj4MqaAU0C/ULOzx86Uw+kkXh4G3A
X-ME-Proxy: <xmx:NJQra5q3ZJ1PnMZik48fDQpkBAHJSEdGoMFskn57gDIicYt-eP_mmQ>
    <xmx:NJQra0niylLH7JfbPBAZ0h1GzmlYi7QoN4hL7EYgKqb6yUvv951uyQ>
    <xmx:NJQraxw3NcclrU8fKgOfaMORgwd92hCgszpII1Du6zV6bYSqvNPR6g>
    <xmx:NJQra0_gbK7OcsDmy9XTXWXNUErxEr0jx9OyPiXB-yXrkY-3o78rLw>
    <xmx:NJQra5C9EAn-AyyrhaneVB91nnWEUs7VYr7Txorg6aIo3zSqflJT_5Jg>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:28:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aniket Gupta <aniketgupta3001@gmail.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v2 0/7] status, push: handle a push branch rebased onto
 a newer upstream
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> (Harald
	Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026 22:58:26
	+0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 18:28:19 +0900
Message-ID: <xmqqecb8firw.fsf@gitster.g>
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

> Changes in v2:
>
>  * New commit: a rejected git push origin other:topic while topic is checked
>    out no longer gets the hints for the current branch.
>  * The hints only offer git push --force-with-lease when the remote-tracking
>    branch is at the tip the remote rejected. A missing or stale
>    remote-tracking branch gets the hint to pull.
>  * The new hints end with the pointer to the 'Note about fast-forwards' in
>    git push --help.
>
> Harald Nordgren (7):
>   status: count push divergence outside the upstream
>   status: say when the push branch was rebased cleanly
>   status: suggest a force push after a clean rebase
>   push: do not take a push of another branch for the current one
>   push: name the branch to pull from when it is not the upstream
>   push: offer a force push after rewriting pushed commits
>   push: suggest a force push after a clean rebase

The v2 reroll addresses all of the edge cases raised in the v1 review
cleanly, and the split into 7 patches (with the new fixup for pushing
another branch to the name of the current branch separated out) makes
the progression easy to follow.

Looking good, but you may want to wait until hn/fetch-refmap is merged
to 'next' and adjust for what it does.

