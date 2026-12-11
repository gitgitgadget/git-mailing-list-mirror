Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028340;
	b=sfKqz95pKAw24BQVArNHnfHpQyalptyfyl4ZMaaNsPreSTZEK0EvNsNN1m5neunLpNbs
	 OluucHkUciiWT57qNCFA8vwlOGjcLpHJbVa2rVaxVsqflwcCkrpbH6DmxD+T/9wIoxl8q
	 17Nxju6RaDNro32HccDmovtwcpC1VCtHoARfu5Lw1BkdUIq+qNTTP1UDriN8KAaqyyXmt
	 s6Jsjm31tPI5IzD4Yy4zcFxNJSG/ZqqbWCloy4czcAKxEPvsF3iXGE7XUvjfHGuWc+c+f
	 Fr4y/e9zVHcZyuzihVtM9W8HU5+NtpGsQIrFiYno/C6+7UbX6nKuML2UKGF1i/I2gzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028340;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dte5pOLjr1lq/AAx4gV8CSYKE1tayaMpNX99Qo1iCXQ=;
	b=NyS8Crbxm1zVZW1QrpGyLI6D0blbvhQFMTXjmoqeA+36SXvaL9Pve/g7Bkw4HaIJNrhX
	 8lrfgMKz+sWyP3fd7/iUc/ovP/qtH22F2MumlAHcXmrt9DMGiJOCIM6Cc0LwK+nGan2go
	 hPG2AdeHmmnv4OJzm0+wTgczeyAoBC/bVjTtLVRQm0u9ypqLjHvZqwgJ9Wkduc9B5ewq3
	 LrVStMgsNlpyX6ctE7Kzoi79M+WUyJSQLzKvM2sW3lHVFHPS6kXY+2uIsHDPYFow8ODm8
	 gNck9qgv9EPDAcLt5s+nOQt/VPv8wwmem75IzgnomXIepkOv1dGz1d9ocYRL342M3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FmIHmElI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ewF+Mde1;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2285606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 22:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2285606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FmIHmElI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ewF+Mde1
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 53FEB1D0045B
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:32:19 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 17:32:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797028338;
	 x=1797114738; bh=dte5pOLjr1lq/AAx4gV8CSYKE1tayaMpNX99Qo1iCXQ=; b=
	FmIHmElIts7iDf7C+kDmfcK3H9o/x5DJtLJnke5i8TvtzNQ3zYWXCi+Pp5kFmj5J
	gt3iRNlShPf781gEAw5Ywjump2aukprwmecs42Q4WWaNufoWfwlSeIu0mn12mVVZ
	qTmC+TfQ7YxQ1rFte81U7ldFiG+XScMFXI3i3YC9DCiMTkU/ZzTpq09Bl4sDez/z
	xvzO2+qU3cOtxTU+++XNKmdeHaosm9kXSl2HaPSBZL1dOUjocDk9IOCxjMEzoiBr
	pLZAnpopn7RTBdt6DpoeZWQyl5A6Gyz5arY2L9oeM9AQDVDS7B1LQVIeO9zNCkhU
	0Zp7O4LhM6u36xN7wLhvyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797028338; x=
	1797114738; bh=dte5pOLjr1lq/AAx4gV8CSYKE1tayaMpNX99Qo1iCXQ=; b=e
	wF+Mde1zSNTLHVepoi0m7IU51kq+QnOW1Vfdo1de3yoQQk5LYq1CdFkgepX8ux17
	Zsh/e1fZFJS89Ojm/nvn7CvR0AG0mLdjvN5RmM5T9BQixTF1O5npz+khlLAiju6f
	PpTwLB4uaTohEOY/3PfNrHSr5Lcagx4zXiNAuw9AizmYrmagi7nf57N8yzSAMDnZ
	LO/Ej+SCUmKXq7yqdt+XdXrHN0f7i6z3QM/yuQXBdR222r4rvG6psIHt6LgADa4e
	bXO+Kh9rKBoZ6qNGOahRdujOYg9nrr52R/9+NFPuJnSZRNoW8dpaFPc69Yfrb1ls
	Kkypb13gZ9JP2mVkCyZ9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797028338; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nL0EaFok431ZKncOiqIKy8UBN96f0L6OMTVtTNo7p3nrvZk
	YGYsRYqHKjL6ST/HhRJGyXvXzx6kroEFbrxGnDDMf37IrUAaxcr3rsvbKZTHW8s2
	bG9AGW3HqTo2nBc7rBuwG1F88pX2VxUMsJDF4w7ppLAAOsdTmowbYyUl1oosT8zc
	2zsuE0fAOlryAHuIheqJhnbAbKrij+NTuvPT6tchNx4BX992K61q3wkuolcxRlbO
	Ho5pe5mZOzJ9uHNgySyL3ys1d3vuyYtOcMOe9ZtOyvGmEUyvOz0aq5nUxNRHLC1h
	eg5569PBPEwkqTjEXogQXnXT49FFVMdmaaDXzbA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:S5CXrDodh1W18lq4o74/OKmu6b+s5j6/hvSMv757KNk=:rb9xL6Be0VuhKQewP6xwkQRSJJA10twquZMOYooDJ3c=;
X-ME-Sender: <xms:8nkca-UhMz5tgc6VDvnxz42NkB66bhRlwCu9cuCHvZOrqFLCepplog>
    <xme:8nkca9IMCXSkw7owZTF6SjDqGgDJrEEbqU_pvuSspIxa1uuyFhlJs-DXhi6479Bby
    qqkjTIzUtDusz-ICnmhL_-aehCEeDAElp6kXpKYTIg1M3nrjbKYCro>
X-ME-Received: <xmr:8nkca2D2FP49c_r_KAexCsvBFfFA5N2-LWaAM1cD-akqRhSqoRJXcPeW88rsw11fUk0n7eX9TLSWPwzapF0QEt9y0K0gp-AK5lCw>
X-ME-Proxy-Cause: dmFkZTGQdwL4WmEMwBFEz5bGRPEiZT+I9kEMbH5olXOo1NBF2mEXgpT/inQgWqL592mKjf
    YCGTdYL0pr0V5vJcmtnmzcHMTbNxYFUcO283phLOrIj3nQB2HJwcb8O2ThGubgA8jomLnu
    t3nHY2i/UH66RaUi0boXDQ8UffbsXAU0GfJHkYaMDAuS5T2LHQdX/Yp75T03gwqobMKI1+
    frZ1GWSmkXcdL/p3Ye+iSQu+Q3CmJ2K9Le/G2QtfRb5odXaEKZBwIiWzI7FuCtkTk2gm9m
    pP6S0vMCjkzIzhNvV9YLvv5KSc1gnxA83tHOlXpYzzpWlTNRMb3jh3CdwFuSeag1syykBn
    uLS+Jw0l7BHlDmRGIjESqBx4Ruqk1IuEaFA0jEwzshyVyOF5gu4TvCSUNj0WVVty5mxJGI
    ROVKgyNLgvMe+gYu+ibp78bX3oXeEFny5ua7xJyZMM5Es7Pfi9z68rYUbZ85sXSodDuqnh
    YvI0mJ4Hks8xkN7vb0x8d+EM1GC7IsIGkAwBDRmGH6dMiMpCO8DbfGJR22jpNreYAYBQDq
    1msrEbyUrbTtf7kVNKGL+Qcm4V4swOrwuIdtHXkr0LmQGMMa8lqSEXHWsk/5k7pzFpdr6p
    jnGgw13Kmi698I+yq9SInb+k3EuD/z6CNAopJQ/FnaW/yMrXzVhbJoUbjcZQ
X-ME-Proxy: <xmx:8nkca1fcU3LiUAX2ftCUwRZeYbRxN0UzctiiqLJtdvHC4BGDykvi3g>
    <xmx:8nkca90qXxl20iMdv2EUJkDjd8wi6mfTlZ2MbQ00AQdw5qK8Gjs1ag>
    <xmx:8nkca0iEZYlirH2wtcMuTSpN0SYZ3080l5nwMETjogl-9ba_4XC2-A>
    <xmx:8nkca-n-eODtXa9npPA9-I1icHow5Ix5b4WrdkDSq3a4DfFBzbZ1gw>
    <xmx:8nkcayqV73pd_CR4S7_SUPYtNHPY44F7wXfEkPuBbDDLjLvqeZ3sEm-g>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 17:32:17 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Couder <christian.couder@gmail.com>
Cc: "brian m. carlson" <sandals@crustytoothpaste.net>,  Kaartic Sivaraam
 <kaartic.sivaraam@gmail.com>,  git@vger.kernel.org,  Patrick Steinhardt
 <ps@pks.im>,  Elijah Newren <newren@gmail.com>,  Jeff King
 <peff@peff.net>,  Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 03/13] loose: add a flag to control whether we write
 mapped OIDs
In-Reply-To: <CAP8UFD0mJKQS3sGDFTi+1Q22f4szcAnL+LH1hR+iBO94GXfBKA@mail.gmail.com>
	(Christian Couder's message of "Fri, 11 Dec 2026 15:54:48 +0100")
References: <20261023072559.3204273-1-christian.couder@gmail.com>
	<20261023072559.3204273-4-christian.couder@gmail.com>
	<3b70d34b-5dba-48fb-ad5f-137e73c36c78@gmail.com>
	<awiwQoVqW5MJZpml@fruit.crustytoothpaste.net>
	<CAP8UFD0mJKQS3sGDFTi+1Q22f4szcAnL+LH1hR+iBO94GXfBKA@mail.gmail.com>
Date: Sat, 12 Dec 2026 07:32:16 +0900
Message-ID: <xmqqzeub8n4f.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Christian Couder <christian.couder@gmail.com> writes:

> On Thu, Nov 26, 2026 at 11:18 PM brian m. carlson
> <sandals@crustytoothpaste.net> wrote:
>> And Peff has used it in his commit messages without problem (which is
>> where I picked it up from), so I claim that it's okay on that basis.
>> It also sounds a little more informal and approachable, which is why I
>> liked it.
>
> I use it and like it too. I think that it also makes it a bit easier
> to spot what a commit actually does compared to the imperative which
> in English looks in many cases the same as the present tense and the
> infinitive.

Ah, I missed this subthread.  Christian, thanks for reminding me.

I do not know if it is easy to confuse imperative with present and
infinitive, but yes, everything Peff writes is clear and easy to
understand ;-)

A funny thing is that Peff's log messages tend to be more detailed and
longer.  We more and more often complain recently that proposed log
messages written by/with an LLM are overly verbose, major parts of
them miss the point, and are just collections of unrelated facts, all
of which contribute to making them unreadable and unacceptable.  If
one writes a long and detailed log message, I do wish they would
imitate the writing style of Peff, not an LLM's.

