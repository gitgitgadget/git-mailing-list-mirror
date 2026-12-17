Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519639;
	b=uER1/z/fBrIt4Crl6foq44bFgA3ff6FHLpqbCwa1IXzQ+ISKGzi38IYquOYM75L3rGVR
	 9fXyEPp6YkNwwxyPQpWFHb3i6j2uUgQALPcbc8q11+jkaf4Wg37v3OpzysRxkjJbSIYx8
	 AZJ/fPPhXJqABHvg7d7a32X3J03zADsb0FVEd0JPyCx3MiOH1Zt/n+zhUPGMbHjpYgcoV
	 U7UoPtgJ6yicwf40BuY2JspQ0rtL+BeyNYXyCH3UopoG6jmZvQMU5WMb2HYA1U+u1zNyR
	 3CjI5OH6MsyoaQaFknf2xEU20LjGiw2QhU4XQZVLslFUqWcw4HAG2QonIZrbYHhGkzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519639;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=woObl92xlolZlE/ITBkAK8HguU7GAreY+lnnqUi98Ig=;
	b=XG+TXAUwRlnu2tKORYVb2GCd6zUub2idhFozgirx20EgA9cgXqGnFn3pNUktOxyE3DXn
	 iPXILaeLg1OF8/MR+YHYhUsezmGWhZ05cGZmabnuQJ7FkAdDnXhOuOGY0JlWwJqGqgXsF
	 ha1uLNh16P3gd6VpnTurRmVrvNm/mDUVBhsV/hb2NmJXuqx3c9jA2QSHkK0VkJrwAxR9M
	 ZiVKwR2LrZ5zkusq0pKmQuxLcCzKH6AitFjSfbL8wEUQFU08Vv92wUgudAGjsqge+TAUz
	 Mkrl+az1eVLi6BcqhJXoo7EjNubWX7ynZULDb8DogdOzpso1GF7WVd9HPfl9HG1F0Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SRrfljnG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Fb/92AB+";
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF40E606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF40E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SRrfljnG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Fb/92AB+
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 06EE07A0148
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:00:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 10:00:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797519637; x=1797606037; bh=woObl92xlo
	lZlE/ITBkAK8HguU7GAreY+lnnqUi98Ig=; b=SRrfljnGV5UYes1ZFHn6lGECqK
	bjaB38xSKxL/PtWdIFSwTkBgKJMehh3PVOH3I7zsH9pLAd0sFGwMkGTFSNKRCR0v
	3vSJTzRf4CpqThgM4115lJhvXnA8Q/CR1TjwoKw4akcyN8Fxi5ZEKKxGpvWhtYUp
	O4Sw+qznIt01wDyBd8s1xBEJOtA9gmNKXW1HK3AHy8AgLzlTWb1KFZAOf3J5eZWS
	MJespu6JnqxyDo5KBIVpeqVgF3K6NEDLpNTNYudQcSBF0T9MU1HxR6oJpFg72Es1
	JJJQ1NP3sElVeKfpQ0XkfZM9mrrf/t1+pBN2RgEjhkHQSeOU06FHkVBK88aQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797519637; x=1797606037; bh=woObl92xlolZlE/ITBkAK8HguU7GAreY+ln
	nqUi98Ig=; b=Fb/92AB+XDIJ9BlpGejOKegmzAcqorDGc6Stsw3n026iwOtVa21
	au4SEhI8s4vLqAlXkG1Tl31TPGBDpWgNNLTtepkJZ/7+D4AvGXAzt6gAk57AZlNg
	daHrLAwDbsGUc4nzAq1N6PBtC7fJUVf3VVe9Cykin3M1iDplQ1v+uTpVjZ1zPBTa
	70VPD3JWdzc2yHfYsJQFlDwovJ16OJV5PwHshDNIt7KXIW+qq3+4MUWf8baTi6cF
	14qUU0l8YNZfwzce8eHUm+OJMclz+H3KUpGanXJzZ4PsYcg8qx5Y470Pnm27tcHX
	CiaxT/hJ/Ezsp9Sc/YkI97zCLcfNXG3FAdg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797519637; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:momypkb10G+cqym7pNJRH2CCSlzp+uoEeqDeu3NFda1ZtuA
	shKpPYjFJGr8eoRk4Zj0i7iK9ITj7u9YNtUyYCPR+N0y7DvbbGdg2H7If2+XXZdj
	xQ3PosdtXfgI9WW5q6GUrEMPq/ZUBJqdF0VNNwfaJufNnT7haOp7BU3myibY7f61
	wDdJLdayLcTDI0Seaqrp0hGrLW2dLRm4fuACraueoc4Jh6zh6jYxw0j3JWTTvVwD
	6hEK+jqkd6322/09Fat/LKMxuEnzrgteRnd3kvV++b6Ekg2+w9MTsv+q0nFASpmJ
	F5zyjdg6mRTrYhWJHjkeO7S4yggvApJpz9Ms7ew==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:t1YxCT8SaI6iCviuXNaBRxOumpfa/YUiM2an/Ub+lzY=:XQV6rRkyjutARsf0R7JjFgljpZqf470FmdnGTt/gIlM=;
X-ME-Sender: <xms:Ffkja5ZWzIl_nwu7OJo_lVRPmQlRdZ0YQriMCWM5nnmTwK6Ol5o7IA>
    <xme:Ffkja0HjhB9gRN2ZhWllmgrjAbSNgYq1NgiTubMF8kvt7l95Xm4BR-Q1wOQpBy_gV
    oSFt57-WnBXL2yDEXVWU8j1oJXvVbdMJ8xmJsGJgk9ckt6TE3-q-84>
X-ME-Received: <xmr:Ffkja1yDcPYVifK203NH4MvTITmPxOpcGG7IJiY72zFYah0mZ5f05Z2Mwepc8TfZBqc8p4A>
X-ME-Proxy-Cause: dmFkZTFwCCjAJCdQUaXZ3BD18LQ876RMv5HDHBDO12FjcteUFDBvlA+8zQQQh07HS/Nq4t
    /PAII8/XhasKR99n3xOG/N/fXzN/LRNCUkPKZWaX3AMZ7rLcHSw+aXsCObB/+D2ebA+wLE
    x5DwhRRadNT8y1wVZUC2ZyQEwQUKa3EJlM9/63Ih3g2RlYAAuTM5iGTjl8SB2ob6fUBb4x
    648jNx9ahvkvTQ1qlNOxwtQScqF4pOWDosF63sGYxBR4bPnBSoWDccDHRLhzPPxziRy7yj
    CGOyc/pSP8N8kQV+CmURVnUW94ZqKjGS8j0n+ebFej/iwJ5mF3QeO/Kh44ZMFK5iaT7WBc
    eCzAucxboQkv2/Rl/seDLjVWue4uBj20cqwOsjabm+NOVoFe5kwxP0JrmwCNOAUFP6edNd
    4jcFD5LgnJ2KJdI7cRNvHovublt6NsEkhd2Pm2pLw+iMFDZgPC6xxESup1iQZx3dwxvBe5
    N70QW55uFJYZVbbPCZqcyqTCWcFlFUP/omn2wD0OuqNBEbLSg0ItA0YxCrh8q6lBTR1+2u
    tpj1l4nAd7CXsKnuHYAGzytMqlInHh6DEDs14l0NgZn2epFrtDz8SlQ7BxohpuRGQL/w80
    +rhwQOekPRqnnn0S67yPTUEI/+pnROkQ6PTX5MibyYwE+tJofsgH5IufucVA
X-ME-Proxy: <xmx:Ffkja-kFqsg0ZDRu9Cfwr3oIsXlbSI_oE7kwwlLVMNhj0VJIKQyEBA>
    <xmx:Ffkja2mp9RgYYg7-UVa8K_vadfOwwkPBgOQvCJwu4Eo0zbUWMEjzrw>
    <xmx:Ffkja4yWySDiztyw-McH30tOKLl8MFcHyRkv7GV9RfK7wW9o_4s6Sg>
    <xmx:FfkjazpYL1JDwHPs9jzx1LkN2RRuVelyaJGD5JJXLNgXw_JOXH7Xzg>
    <xmx:FfkjazIH04hZIaVUm5tulYlWfIOOj06WhiNuWHXa5F3XlX3iCH8mCuKc>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 10:00:35 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 2e652552 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 15:00:33 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:00:29 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Orgad Shaneh <orgads@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>, Karthik Nayak <karthik.188@gmail.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 0/2] fetch: document that --prune-tags needs --force
 to update tags
Message-ID: <ayP4_h5Xfm-2gKv7@pks.im>
References: <cover.1797430656.git.orgads@gmail.com>
 <cover.1797497491.git.orgads@gmail.com>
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
In-Reply-To: <cover.1797497491.git.orgads@gmail.com>

On Thu, Dec 17, 2026 at 08:51:43AM +0000, Orgad Shaneh wrote:
> Changes since v3:
> 
> * Renamed check_child1_tag to child1_tag_matches_testrepo.
> 
> * fetch.pruneTags in config/fetch.adoc said it keeps a 1=1 mapping to
>   upstream refs. Added a sentence that changed tags still need
>   --force.

Please make sure to also respond to review feedback individually before
you send out the next version. You may refer to MyFirstContribution.adoc
in the section "Responding to Reviews", where this is documented.

Patrick
