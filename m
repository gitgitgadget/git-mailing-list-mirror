Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911159;
	b=Gy1+DXHhxe8hMbrPK6KVjMEv8qf1wxyTjmub6GhoTUSncreSWKkMvrS4MTisoWpdcUxu
	 tHqJ5LEGhYUJtUgQ6DplX3ixqwt155zLiMZIvzpWtmC2i3r5KUvX3UA5W3IyuaKtmiBdV
	 yba7hac0gcY3Ro9TUFLyBY05xJqZEH3QKybsp7CXkah1xCER4BR2wUYpIuSTWniNgHAdI
	 1CQ1l7rc4/+43ybrcALQTBqiaXX/W47N+yX44cDJzO+IUVdbqbilFEDnvllLhQhhxaMOA
	 WdyrYMOKF+fxUAVr7w53VkXfkKMWUHMyoVjNencT67Kgv4CjMs547FxI8cOD5BsG2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911159;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=KJgkYJkNaoJZz6trBTIq+DRtywjVZ4ODLPF9YvphV0Y=;
	b=l5/46GI87OKbfAITUwI2akOrHzjLRTUKB3vTQC2g2reN6u86V/lYFQ8CoSZVEqFn+Sdw
	 7OTZSByfMQRUXJJtE0uFTAW37U6LX0REn4JLADS+8PiP0pBQ3eptb9wgW+7rNZ7cFmq4O
	 zo+du6KwsonmN0XgrN7a+LCgBD5KUczpxiVHGAbxHATP0Cs8E3ySyeg8RZUQccQhsM7Xh
	 B5/rfONGMeRMeE0x9zzosgBWLpNpcC3dgFW9WZaEaHSfnBDR93uLJRjLIirXqiPOYDbl2
	 54MnPUmfl8wVkJTHIUjD/duRMSZLJ0rRjViVXqEGN+3E/WzY+yRui+EaGift7qXvZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AtEBmOWR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uKAF0fvo;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BBE606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 03:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=AtEBmOWR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uKAF0fvo
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 909EB1D000FE
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:45:58 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 22:45:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797911158; x=1797997558; bh=KJgkYJkNao
	JZz6trBTIq+DRtywjVZ4ODLPF9YvphV0Y=; b=AtEBmOWR91LnoVd4yTODbZzlOy
	/NEHhSkxm54Y4nOR2nRkhMZYDHfYLUTJhukgGw10MzUbRJY1t5N1P86GvYCVj6T0
	Lz2kSKAHMmvFtJg7bo2Mf8PWelJOqrQXKR2NcKg8iYjgBzZVAkKQHSmAVpeV3VLI
	8pHJ4zsnERVcAn9wtjRSizble0eTR3cRFqqpJRoEUDNvBR0Q/26mFWZfZsC+ULL1
	92e6O94qStedv/9HMm+PcNPGsJhd/m6MT3MXDGpz2liS+wib/OvGkwYYRtC/xYAL
	lBi7491RWCpcOsMeDdQ4Dm0wvdJZI9huwq0b3PF5KEI+QWEFyQD904zzmE6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797911158; x=1797997558; bh=KJgkYJkNaoJZz6trBTIq+DRtywjVZ4ODLPF
	9YvphV0Y=; b=uKAF0fvoKTqCOCU6eofKun18K7HZ2sxwx6w7U0T0BpFeNt+LlFQ
	jzab6qc7JnyHFQlsuKeIr7axoa6moxk9ArUCooCAI8Rgs7A8d3A1SmvjQXZ8CKMs
	UA1sQiyHjhkuFgOIUuhyNtvgQ2M54oEzRSn+hVr4iGumtDS2rrxTx1B3EoJ611OJ
	ZTt1uFOOxFyQPqyC1KZ5kjt1L9/V2YjLT1qzILfLh45aZPxMrvTACPhFeh9vIFR3
	1xBKn/03EQ3+r78Tyl061kvlz6uk1MiZSMIgBe9BJh1GCRKTOkHPOFzJPK5PD/uT
	UtesQo39HTwfPj/1NWQ7uYQrkf4At2Cwt2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797911158; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:iczSdx1WQU7xjJ5vX4K7tgVjvLwklJqcbz+L3io9nAsyCLk
	8/5ftSiNNYXnpEtd9bX6yy04oDneUyCw0pmUaEBsVWpg0ZaoVKHsFqrv6XzAAkSe
	vvo+cRSIwmwwcShwjrCku/cdZacvZRaCDqdYxHjE2xFsADf4bzO0GuZQUjgi3Vrg
	HBUlJ2ntzxz9wUZvoFYtUFAmQNh73Z9nCn5B1saNNfSET1Pl+8esHaL7KJyz1i/6
	uAz3hhxaogDiw/slM0YgfeIPOKMNuVF0x0mb7suzzhLCC5LQx59xSHb7BiYlj1G1
	K8BrdS/gLw29FNClx6bC8QJWAiWHXhIGUAW2MzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:zCom/Huy1mRy+S3SW8aED/8Rhoxo0OaF1TrT2ZA+APA=:DiZSPDPGc3jnJQelkzHlVFkstw1B7OfqFnp0VqCRqPE=;
X-ME-Sender: <xms:dvIpa7oHqGoQxTbtc9htSApk6dH8T0Le3JSm9cmhZAug4nudwV0yAw>
    <xme:dvIpa5WnZcPZgArNSmP9Zh9tOlYi1MRBR9QklSllxyVe_qMN2RftEW8_te7RPbiJJ
    0UJloukcXgxDt15-c-zRghMamSpN2o2tgyGCIP7sMxckaCEHiseWPc>
X-ME-Received: <xmr:dvIpayCT94J18mOU-PJoH3d1akxtO7pIUXoHqG2EoJob-k2iGaO2x6KMWAGINcrsKMg3KtKc1cE-K1cNFRG2WZB2K-ufYvndXQ>
X-ME-Proxy-Cause: dmFkZTFyKFupue1xUcOXfCAH2BzFmLussGG3hbMZyAE04CBTcWVIR+uDIdbaZUAF14G/xi
    mjZUEsKrcSTB9B9Jk7qlNRFkQw/Mju1ZqGMt6OXKRdHNvh+oDIhDB2G0KTKHLBYtI9Ye4J
    QuFrvFuYBYgP50rLZchDuLMB90A1PKhqOgJfNZjVSAdKx6l7FFt37+FQA3AFzgJxut7iF7
    3x6Zg+7B23kxJ8AMEngNhXOeJK0MetxXDkYOyvCOWxSmUvkt0Tq+kCExOkgOc15G5dgjzu
    ozpXCB1YQVWLLXfPHBERuLrqgUQHjcfBAiMcG1rtx8YvnQ/bP3Y5l1j21bGC4VrjOCvME3
    IZEilXb6C+g5+h7kK7fcSF3RerpKg6QJ3uLHTCvHKQ/NSiNuDFwXMZbzewm9kz6fQ20fWW
    OS0aftNsCpplMUUVnEbaI9imy98g13AI+Hrgn1Pgz1fLT3DaCCecc5kq5x3UqXEP5511ZZ
    k9WqO58hizuwBb1fBqE8A6EpArEBIJbad1ZfPgu13fAgOJtA0vfQ8D/LARFlOvyY86nWXv
    h6cs7P9hs97msPZKd6YBRp9xzN4+vma/b6Dv4zfqVT4wX44WCB0xWSGjH2JH30rngkMEEK
    rvav6nM+FfDrHEEIKShtJzUqtE6EjVs3DsUncWEd6zbjNAArC4KTXqxPQqaw
X-ME-Proxy: <xmx:dvIpa13UBXfEw21s8adQQnvv3qau8HNcfXXbiuQibyVTuC0KGEVQlg>
    <xmx:dvIpa83IeLzIlecfxzEFJOFoL1CSIWRU2ZH3UvBKrGBQwERvQPpQsA>
    <xmx:dvIpayDMATZ-_LT4stTDzMMGimlNY1cNcioeVrZgI1GtNJ8kXtZXPg>
    <xmx:dvIpaz4gsZd_eC3jqFl9AAK_tJiKXHMuXnGenUvK_eQEINL0OVPYuA>
    <xmx:dvIpazOP27FnUue8I6bwWmmvByD84Coy65VCXFNzskufAZQc69NTNmir>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 22:45:57 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Julia Evans via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  "D. Ben Knoble"
 <ben.knoble@gmail.com>,  Julia Evans <julia@jvns.ca>
Subject: Re: [PATCH v8] doc: add new detached HEAD state guide
In-Reply-To: <pull.2250.v8.git.1797866290804.gitgitgadget@gmail.com> (Julia
	Evans via GitGitGadget's message of "Mon, 21 Dec 2026 15:18:10 +0000")
References: <pull.2250.git.1791384721919.gitgitgadget@gmail.com>
	<pull.2250.v8.git.1797866290804.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 12:45:56 +0900
Message-ID: <xmqq8q1i2d1n.fsf@gitster.g>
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

"Julia Evans via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Range-diff vs v7:
>
>  1:  020aac7cc4 ! 1:  8c48e1f606 doc: add new detached HEAD state guide
>      @@ Documentation/detached-head.adoc (new)
>       +
>       +1. `git checkout COMMIT_ID` or `git switch --detach COMMIT_ID`,
>       +   where `COMMIT_ID` is a commit ID.
>      -+2. `git checkout v1.3`, where v1.3 is a tag name
>      ++2. `git checkout v1.3`, where `v1.3` is a tag name
>       +3. `git checkout origin/main`, where `origin/main` is
>       +   a remote-tracking branch
>       +
>       +Checking out a tag puts you in detached HEAD state because `HEAD` can
>       +only be a branch or a commit, not a tag or any other reference.
>      -+So `git checkout TAG` will set HEAD to the tagged commit.
>      ++So `git checkout TAG` will set `HEAD` to the tagged commit.
>       +
>       +The easiest way to avoid accidentally ending up in detached HEAD state
>       +is to use linkgit:git-switch[1] instead of linkgit:git-checkout[1] to
>      @@ Documentation/detached-head.adoc (new)
>       +
>       +If you switch branches after making commits in detached HEAD state, Git
>       +will warn you that you might be about to "lose" those commits and print
>      -+out the commit ID. You can also always find those commits later using
>      -+linkgit:git-reflog[1].
>      ++out the commit ID. If you want to keep that commit, you can use
>      ++`git branch BRANCHNAME COMMIT_ID` to create a new branch at the commit.
>      ++You can also always find those commits later using linkgit:git-reflog[1]
>      ++even if you don't have the commit ID.
>       +
>       +Here's what that warning looks like:
>       +

These do cover points Ben raised during the review on the previous
round.  Looks good to me.
