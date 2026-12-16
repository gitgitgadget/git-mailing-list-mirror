Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411400;
	b=mTYIvsAjfolMPX+E6FnzS9FqyYa/u5IZElafVL1pVA3a7FababbjgifunXv7kOYOzKnT
	 J+6OjTkYHQZTF4jJOi6pC8lp4rutDaYw7agGMDML8Q2LuX0yYmkke+fejLGXIPikzOZTK
	 TU8wmFXVfBwxQt5nl7/ABjLXeUts3PHdD+UXYijJEW18Xi01ADUodFOZb3zdgLFN1SJH6
	 7kFgw5BlEv1mNdJpad8vI6hUnJyrz2BfvA0lsa77JVVGm6jt/nh0tg+G6tNojfoJPRG5t
	 qMg12GRC9EXzf8C9HZu+c/4TzFpYDl3NjBheOwfcaKAY6BjVapeojHIsqVikPWhh0Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411400;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Q/9sXtreh1ZaKtuTF3ITp0BVawOaUA2leI1WDaZ8kZ0=;
	b=462KkbrYrK8yfR+4/IfgTf3IIcZNWDSvKnox0tqswfnYObnjFIyw9VfVDVJQw7ZkgFYl
	 J2Kk7RoTeg0Q1lVrFT5j+SmyS7SKH5z5n9QFm1cnGc/c+8qpa1XJZbg40PygQzV3FeWV6
	 OwO8F1uAaTZpTYnnD28RFeTsxpxo0kAXvyZd4SUzXnf8ejeBcqzRAvcm1+fy0bEpAef6d
	 DxhTsI/7LGoREsikqbqat2EyaWoImJaRA2GTycroptECmOYzxNum/6gRjehYsLETZLwKA
	 79vhE2kHBGz/Buez7GABxdAC3A98YaIeMQ1rHjIqxJkBYisIKa4Xj/q1NCkKPj6wRhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Kdwhc7KN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j+CKoyY7;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B667B606A324
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B667B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Kdwhc7KN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j+CKoyY7
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id EB0D4EC021D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 03:56:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 16 Dec 2026 03:56:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797411398;
	 x=1797497798; bh=Q/9sXtreh1ZaKtuTF3ITp0BVawOaUA2leI1WDaZ8kZ0=; b=
	Kdwhc7KNgiCZNGPRdVO98lsbqD6287ozCV3uY4NHF5DC5DYVbnJ/e204LZPAEENo
	9cffyzfwY8/Qez2rmyEGc+4PD13lnCTYHNPm0N88IcPrChigrsLiBsAeo+0y+fFn
	w1Ji1GLkeubRQB4Jx1VTP4HgHaj+b0NBlkkPa9EMnd0DqIgrcVRR1YFckuEuPUEN
	kjZtMiA/kh7cwSFV45hQOh3gk05mvBKWKJrbHu5Uoyjevn2OoMnpPXxyVN/hxydt
	po+n7Z7A/hpZ9ww76Da3++jsS0YDNiUrv/xWGFdApj+v4s3pHEeIlE069JtDEkCs
	KfNIv4jXmvg49MXqMPYsFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797411398; x=
	1797497798; bh=Q/9sXtreh1ZaKtuTF3ITp0BVawOaUA2leI1WDaZ8kZ0=; b=j
	+CKoyY7rfetyPvdB+nq9i+J07aiMe7xYqvOrfTEM7lgCQyrGsrJF4q3SS6VOrrzA
	1kcQbQfzk27tW6NVmGR+aA9lichlKWBXpREVakGztf3vJJ7Wdmm/SWv62+GfDKPb
	f8FG7ifZmT3ns1hU6hIsyPgo8k3AdOSa6CCGeQow7TPx0nYcHB6E+v5UFGAUpG/3
	d4K5r06PegeNMrwZhLeg6nSvwvSjsjTiorB2bDACsnLiGm08DeMvo+JeBjjlNnRY
	QmY5c+XNi+kHeSyfywLuyg6djByyZzy5OjvEk06erBAcDozoTXcsiO4EfgCqDAC6
	fca+Q5RnEvL+vRXhKF1bg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797411398; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:GL2PHaeMHQD2P8nlPeXj7O94bTuQ92wca4SpyJWVbXSxqor
	vehSYNBVWbSAyPKf+EXIdiRdZmAAc6HD98W7d01Un0PsP6Xzfi1KUlklAQ7r3e+R
	oPIsiYm11PYW6Ug7fCgtvYikF1fZFW8o6BmoHtsbhge/SNqhRVPcaFfb4F+CBvt3
	gPor7dTHJw38n0c8IebzWftsBr3PsS8e2PnQuQxIKveLpP81dOj6flGEkZGAsGoT
	5BbCuNLmdw4YIbf+Tidz1odWKSe/GTXXyigiC+IJqEgCIiU8rYvXZ5y0b2gnfNua
	/mROBxCsFpvRAI3Sh55JeDsnLu5NaBH6nBpMqgw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZSdQcWHLoj33Nr7Uc6mjtf5NWFE6oAOpmrO2wB40lCQ=:g+k5ATA8Ev7WQiOqslFk/7I1G7XLpffPY011tn/tm4Q=;
X-ME-Sender: <xms:RlIia3R-ua7ALa1YHZJOwnEYGW44lmJ6lc43TtUOalNmSAidM0ShpQ>
    <xme:RlIia8dQ-C73C5o30vPH5ApEBFSaHrIY527Bk4nulGbUnFfNJDCQCv3gGTRtJvl5w
    oGNxJ2FOY9m-5PLf0pAiwnN7a0ZKLT3zkmDlL56qrDvYbssuh6TUJQ>
X-ME-Received: <xmr:RlIia2qJhGqvt14Nc2WuA9KNP1NtGy66v4506zFXvGSl4vnG0H8gc--UB1TqHLScz1hh-uI>
X-ME-Proxy-Cause: dmFkZTFWjdQBFaAjGGHuGxpCCS60Zp/O3KVkEPYp7Th7vWCkwB/rxkaXyhg6qc1/SkED9m
    9yQfBjyfazUK/WSssy86TkLCxPkusM2MBFmrUKMqnEpxj1gT9YDSTniPneIv5r8M//4D5e
    41tTJKV5NXXAW/TNRmHqYyCwyRPkCMrlbiceM6vTRiY9XoOvaIu5uk5gTiiVXKxjjQ5kL7
    Z3bOFz68ZidaMfUchLQNjJfBq3uAYRxIq6J16xGl7mK7d3r2kcRln8sbbjMezhijW9rQis
    uhmxq+p6O4808qUG3TdQ+Nn4/wRiZyCRRVdO1JPUnGk20sg1uivwm+7DsyjSotc9w+zzLO
    dSB3V5OIwyo5botCOEFP2GuokfOPNslv2uvKGMPz7s5rZnnsMFrsk889WSo0qEIg34Htg4
    vJ1aoyx6twmZDZe1WhDJ+kH8mdQlK8msYuME0FZlgsmGZNywFWsnP/mX96G1YcH/ZGYEd3
    ZYIWAoGhKvm+X1UiNFjGYgiKijfWapvAdSQN1JN8TYoWSy/KcaQ75EWGqIEnto8rqcE1H7
    TklliAq3AnH8iTCkowNSv0aoxlt5SG3TiH1x6v+Ep+A5YOVFdDw56XtkrfHkGHXlSTx0A7
    5XynzbIbKmmyf9KH0rrQe+adsTADjAyWuqrIukwJl+2f8Zt3hPIpJ9+eOVRQ
X-ME-Proxy: <xmx:RlIia98tiesABRewBOAQCybmqxz7-U7hyRxigD-GsyH3lG9l_8AFeA>
    <xmx:RlIiayexqJo-frAf-4q3qkQtf_T-32PlPgD0k_kAdYMG1CmuQgDmcg>
    <xmx:RlIia3KWIBrdoW-FOPecEjo25Hyvi8yiwqpw4dR6urKleAEzl8pA7g>
    <xmx:RlIiayjxKgJRXyTdiY_rik8RhPYXbZAEBom4PqwomaT4e9wonMjX1w>
    <xmx:RlIiazHlHl2IOqLKVXkSkBc_Swvrso-1eFdZXn9tCL6YKURXprnuM4mu>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 03:56:37 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 4150b53d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 08:56:36 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:56:30 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>
Subject: Re: [PATCH 2/3] t5324: demonstrate wrong parent edges after merging
 layers
Message-ID: <ayJSPtIpdTjnE_TA@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>
 <ayEFwNmbhxNDbbS0@pks.im>
 <ea784d3b-d5aa-4550-b6fe-544e261a8477@luehne.de>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ea784d3b-d5aa-4550-b6fe-544e261a8477@luehne.de>

On Wed, Dec 16, 2026 at 12:42:13AM +0100, Patrick Lühne wrote:
> On 2026-12-15, Patrick Steinhardt wrote:
> > > When git commit-graph write --split merges a layer that lists a commit
> >
> > Nit: using backticks to quote the whole command would make this a tiny
> > bit easier to read.
> 
> Understood. I will quote whole commands like these from now on.
> 
> > You say that it records an incorrect parent, but you don't mention which
> > parent that would be. Is that deterministic or do we just record random
> > garbage?
> 
> It’s deterministic. The commit graph stores parents as positions, and
> the children of the dropped parent get the stale position it had in the
> old chain. If that position belongs to a layer that is being rewritten,
> readers later resolve it to whatever commit the new layer now stores
> there or, if the position is beyond the end of the chain, reject it with
> “invalid parent position.” I’ll make this clearer in the commit message.

It became reasonably clear after reading commit messages of the second
and third patch. Which is part of the reason why we tend to introduce
tests and logic in the same commit, because you'll either repeat all
information or end up skipping over details in either of the messages.
And neither option is great.

Patrick
