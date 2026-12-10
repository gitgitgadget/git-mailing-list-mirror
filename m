Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911800;
	b=LhjVkQM1z3NtgAZcggLsqPiLudCYbc/aUKv+y3u3OzAWJp77kMcj5hStOx8CWxElcNTc
	 682c1pWeqZomXRy32jEOMiSf04Dq6ICmY5dz/ijf2gfNg3a/A1VkameBeWTXc1a3ALR+l
	 Kms35eeMBtnf7h3psllHoliQUrDtZ1CoaHjiNTN7yr9tV6tz6wSOxMi728/7t7ET+68UV
	 ck90pQllFRcXwiB7K2NP8H/jZKO/iOHoaegC91g5LxUcRS5avXepleWzSj/D357Lko/iy
	 QiNdaeAden4iI/YNET/0sZqPcF/iJsJajxD7xuDnYuS/uvAVUZuuLRx9GTxSE1w+u/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911800;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lv1gfWLJBN0crjst2VWDz9xdHoXWBtCdReUsnD94f70=;
	b=wsr73PtA0L1wgg0IOeYmwaXpVXh6dpwHuVR6LMtr9fGIvJWq5W1gUjJkJPN0+1/Mixs2
	 lln/nDyLuY2UEgQdojvyHpFex0sZ3UsPBxAzoojianPwozm5hAIuRPiSh34clmS7l7Ekq
	 OoyOYAaBmab2yG88S+jPyfyAJFqXh8F9ah6L+ZqB5RG1G+B3ygfX/YqOVyMfYn2oO6VYZ
	 RtWGQmNNm74hyZa0UHnr6bPnMsA0YHqAd7udqhS4wYwWyH1+9lBlRjFNjrtvfnrEO+p3o
	 96wYpWI7OWEqHDR9/rrbBNuSWJoidLmhzYZiAih3w7tlrt2eyrozUVehk5YhllaYE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SeCSq3Nn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b7QPDN6J;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF16606A327
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF16606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=SeCSq3Nn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b7QPDN6J
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 547FF14001F3
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:09:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 09:09:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796911799; x=1796998199; bh=lv1gfWLJBN
	0crjst2VWDz9xdHoXWBtCdReUsnD94f70=; b=SeCSq3NndyU5DAzp0FAnIVKVVV
	DCkLrs7xJbrJGL8lwdCLnMMe5GbmNLH9f5h5eVQKPsnFNM10Xns149VEqHLrDpPL
	lZTnU4DtlACbM4WkjExo7UeITS3pk3thQdirhT89dbYoDqOTHJ426bpUoDvsWClq
	XxrWyBwMPORG9wn5UlmevNDJgV/w9o3C2aJCCjkuiesrHhG0HkS0HrQ/zN4cpgqa
	TO3RdwKYLd4VtMDrcxcjAIF0ooCk9HLM90bFRQ2QzOSlG8lxEMNrbfw1bjqKcDKW
	aFcs2uf1TS/3azw+FkgXhDV3gpWPQMQFzCKtxkodqcEBNagZULcbZ+p5itOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796911799; x=1796998199; bh=lv1gfWLJBN0crjst2VWDz9xdHoXWBtCdReU
	snD94f70=; b=b7QPDN6JroFppt4Nm8NVYYzhqulOPb82fTiaoBgrWDqHwTmHlSC
	i0jzG1ZlKojDpi/GPPTl21fel8B6B4MmA5x+uV4umWP9XOe6UwKN4Q/siq2IPEeP
	A6qCYKfAjn6Wl7omocp6ylgDxmfooQOPaMmfmaRBzTkf+ONBay2sdvhChRungDZC
	yD4YCjag2g5VQwhTaeCGmnUVnrBRqOGJ6DDZajUbGV1GBKLUmURytSILMx9RVK1j
	VekLau6oqa3WDBq1actBRtmCwgkdg8bJJRHp9SVA1ZkbHXBS2Pob8vIb1rj5wlWg
	54lCz8YlcQvS6OXgzp6PjrP255KwV0AzTUA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796911799; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Iqd8t7au5o9Aw0jZIGj2WnH/9K9lDuz4zuBzVYCBsHO9Rs8
	27JE8vGAIKtAgfiIhaiEegM6lY34qOrnVRPJm/wf1RO5R9fwRC1RFGizixwy2oJL
	t76vVCUczQql8WZIYBfQDXZPslb7/S4U5mnersO7U9qy7JFA6fnIugING8l/SV1g
	S77RkVbxz9XKWOQQisp28Z6NlibOpn/5cd8q5t2Oyf9KOhcugzG0tTQuZrrLVpR9
	IJO1R5K5L02bcrU/AfWa91URuM9KZ00maNhPYjzONSGWqkdgA/MHjwvuU+xHPw91
	akYMCNjCyUOPS/vBSwOyZCAr9X/KDbGbgR8U1SQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Alu9E3yULGw6Bd2D/yLWeb2HLfdKdrO/Nze9yCep+/4=:uBOk32DXKHW5LzIK5+0HMDkin4+qRhCubCzEqcsJeac=;
X-ME-Sender: <xms:trIaa1FbCF9uAWg-UorHduDvWAEFvZk8X-D6x_4l2mxshODia3GulA>
    <xme:trIaa4K1ZT6r8GxywduEt70_ec9ogvAX2_IigFaB2zivMp8n7Mkcm-CaanfzMOr-p
    MvKBtI-cx26EXZybXRcgFWOz-V6CBSNcMFZPPXtnZ0lnW808WL9RCAH>
X-ME-Received: <xmr:trIaaxlKeq_z3eVNtixeLSvvqYxUiy6DaUfhh8TFJaCEyX6ap_u8WPT1HvNylyotCa5cCQ>
X-ME-Proxy-Cause: dmFkZTFo8EyJahFk4DrthwpB83uo+qz7Ow+g1ppvrmi1pRX72eG18Oy/PwJ67RfSZmK9rc
    MGO2ceBed6vAHu7zgDNrZ4L/DpK8PjKAjHfHhpGlPUy8yjoBwKUh03eut8J5/2A9WHYLAh
    dckpkSwog2ijS9IlO/xsAalKSFQ8qfCAeaqr2ywXuedlwMaYfjkXLNGCPOQ/66RDNnOvCT
    x9V6xTMNQ+/4ofVK90jicZzHGfbQfSUL7fVu1oAiyV5zQt22APk/lcoRbtHk/abPyf4gDl
    G+n//VfrFwlQkUpPGi8kgTI8SmaufRgKroKq8qWYEml7Lmz2y48nPJ5kkOlSXvx35NhTWj
    B9J/FNBokkKEEur+Vj0KsBalnQq7FvEvAyKNZnMjHTgCZSVWc1a8WUfPk1DyAOJXRmVZ2c
    iDj6ku3zlreejBpjHoKATTcIHjXXAp4hZHCJbtQsoawPTEEy2D3HSo5YyRBLLTWdNL2JJH
    r7HOwaVUOchHBr79C2nWSIfs+tcq/1Y5umF3Gl3+/P1Q3+YCvpV0+VJFU0QO8i9RbkBmHl
    sWyDR6wOrIyCJzoODmUD8Rh0VK6DiVyFSnONN9ISWSKE1MvDfE+f/u6HyqwYrn0wL8AEOy
    70uU93X3SZjVjBNIRAq/ROPvmXcBnT/75l4KOrd34c/sipb126SROfGn4YQw
X-ME-Proxy: <xmx:trIaa4RQRuGz4hi_vsFnsLTSL11tKdrp-Xmei9lXgn2we9mh6wukRg>
    <xmx:trIaa7Lz4VAPa3aHto0gzMRCdigNdW1q9jacHr1tV98aHev8qivRSg>
    <xmx:trIaa2CVa5DXzlxp3f_f6o1SQL71uSJONdbiul6q3VQWLtNi5Vu11g>
    <xmx:trIaa8Bslb0vYNyMtb5FtCCydDX0yv9-U4lDiAJj1Xyh8wGKgzkemA>
    <xmx:t7Iaa7iC4XaiUNdRK8Yng9JJY-0-xIsZltAizjfsVYh-D44kyw_f3LA_>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 09:09:57 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 597dfd90 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 14:09:55 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:09:50 +0100
From: Patrick Steinhardt <ps@pks.im>
To: phillip.wood@dunelm.org.uk
Cc: Harald Nordgren <haraldnordgren@gmail.com>,
	Alessio Attilio <attilio.alessio@protonmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 0/2] ci: make Ubuntu container dependency setup reliable
Message-ID: <axqyrmr5IFwE7Ju2@pks.im>
References: <7b6fda0e-f666-49d0-b1ab-55089c7b4a48@gmail.com>
 <20261209173026.240-1-haraldnordgren@gmail.com>
 <7a1214f5-2dae-47c2-ae12-9ff807beef30@gmail.com>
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
In-Reply-To: <7a1214f5-2dae-47c2-ae12-9ff807beef30@gmail.com>

On Thu, Dec 10, 2026 at 11:07:12AM +0000, Phillip Wood wrote:
> Hi Harald
> 
> On 09/12/2026 17:30, Harald Nordgren wrote:
> > On 09/12/2026 14:39, Phillip Wood wrote:
> > > I'm confused by this. The jobs that use the Ubuntu rolling images seem
> > > to be installing packages just fine (see [1] for example). What problem
> > > is this patch series trying to solve?
> > 
> > Today linux-meson, linux-breaking-changes and linux-feature-testbed failed for me while installing dependencies, with a 404 for libcups2t64 from security.ubuntu.com:
> > 
> > https://github.com/git/git/actions/runs/48330935581
> 
> Thanks for the link. I wonder what happened in the couple of hours between
> the job I linked to and this patch being sent. It is strange that we
> successfully download and install packages from http://archive.ubuntu.com
> but not http://security.ubuntu.com. Looking at the CI runs overnight [1]
> this problem seems to have resolved itself.

Yeah, probably just an infrastructure fluke at GitHub or Ubuntu. In any
case, I'd say it doesn't make sense to add complexity to protect against
such hiccups. But as far as I can see this patch series is basically
superseded anyway by the patches at [1]?

Patrick

[1]: pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com
