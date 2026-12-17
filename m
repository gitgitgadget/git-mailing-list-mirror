Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520005;
	b=OThAbPAJ8Jn7GDib+wDZbD8QNYKfonQSMP3QoA4Nh5AWJlAbzawgi5U+O7BwHPpoGbV8
	 ACuDVBSQlxvX7k66mDC13waME3yOKShQUfCa8AdvYDwYQOHGk/hLgzjq1wSuOxiAMZyoE
	 Qd7CO23EW3qu93JfF5oqwYS+FzoTDOYlMNdtSuYJL+3rdwZhNem4zbBYU1vt9tScRx2dN
	 E5SFE7etgjIOCPNcumId+AKVjSVL6uwIukOthezjd4+6+o/oNCaSQi33GKWqjCKCj73Mh
	 RWb3Hoj/UKXwtq/pi8gzeP+vljH/x7jwgoovE+AfqcTmX/Ejt6qIUoTk5tD2z5NddqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520005;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7jF/pmVSk6dKyWL12Yw5Ncq58ltuGSnbcdyH0fWSEY0=;
	b=R/j4IpWNHEb/ju46CEVRVCk3IGggYRVt7aNoBJfhTFnXqzxvh3cTZXKyWkg+ua5Zz/AF
	 JwknEhl9Eu3z9GmLux0PYKV1YnN7x5+2dkt8Xj2u4SgD1Smuy8D/g/52/MYdicmWDy1Py
	 Xb2j+3J6dd5j5mPUAcScq03k3CQszgMFqu5hc4JYfTq8ASSfMzUY/rJ4P4ULTi+2UolFg
	 R7dKVS7lx6ysrPQWR7PrzHBnIuGLO1tyPNxCsTJYM7u+DGcRwMwY6r4XkkUXO7GNVJOqe
	 iRFoIW0M8EerIT1RF73qwEg0grCmHLuQIrtjs1HLTXDiDC46KQjlEzq5zgIzfth2xsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=N3iJGoyk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c9LThLJE;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3253606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3253606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=N3iJGoyk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c9LThLJE
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id DBBA81D00137
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 10:06:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 10:06:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797520003; x=1797606403; bh=7jF/pmVSk6
	dKyWL12Yw5Ncq58ltuGSnbcdyH0fWSEY0=; b=N3iJGoykKPQkpkfdm3b8NZw/PA
	TkZvdXMuONTeNJZwmy1HXdcygIp8JgGfd32FxgCi07wLX9PpFowl3Z2Ys5WeecU0
	+2uNXa121r/Yi/rD3UuvQ+m3sMtPxxyJMdfp2k6bhOEdIAcu3qIynLvJ3oF6oU3k
	OYHF2XfmlQHI6+7296FLqiGe47RIIXpFgX0au3TssFpK/xDEVjMF0eFZpPaUvD2c
	kOVnpgwY0/EOv6k2WR19+Dopx1HKzDsILUMQCtlaC/epTjIP0l7WaCvyFzho6rWU
	r0B1pWrEaAiqreqtumALQhx5DpL/nvsXgwkq4IEEhD9xS4Z8aMZn6QeqcWwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797520003; x=1797606403; bh=7jF/pmVSk6dKyWL12Yw5Ncq58ltuGSnbcdy
	H0fWSEY0=; b=c9LThLJEKyHP5VCCHt3JwYG4KF6q7Ompf61AFJ6bob9kwQ5ZMWS
	5BE7ImLEzLOadxFBBMNvx05IZYlZYCueIOckTSCVXpz/kUEKKVuX5brEF6u2MDZi
	SOJJZq3PzBenHlsfWjjKCJEkkqUgA0/7IK7yngWORf64rBOvRKcmxf6ocQ7igNb8
	KmEQULkK7DlEXrk7If5926Tuf4HzQ4y7OCFQX+Oa/4yVnuhVMZmibc9oxQSDidn4
	FHFtgtGTB8aqe94d1XpvOMFgWhOFCLzBd2rbdG81NmeZjqJTo8tK0hBCwig2FfkI
	fXz2vYc5sh5ehA1Nv1MTwcYHh8trbqtt9ZQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797520003; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:cW0lWhs+dOc70oj/4jBmvpaYNztsGGenDqC/JmUrvmr9/XG
	pQNviXYuHtZEmyXzusOdgTl6bH95cPzGq6SVrOvIxgWUO4VLJb4MqW8oxSg3Zsf/
	4G6qB5CITVh7TEVZNuZ2tC1zIT3OoyNV0q6TusPb/IIVYSX21qDSmcA3BItVLcTz
	kBq3yyiZoE/VcJGkrReMCP+oVZEXXdLtxNN6Wh0vVBnxW3M01DpoFobmTKSHe0nV
	Vp3sBkvRWzSOxxF/pJM2mjqyowLDyjqQQkyBLn9NH9Zik5K/LZPduLbMGPUDcJRd
	6/Cynx3MFSYrLtdBW1MxizQFKj1yyl8f+lqZSwg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qSv639ewy0R5YEBQ7J4fgjvyhjjlbGAmwT0TAjwvpCg=:7jF/pmVSk6dKyWL12Yw5Ncq58ltuGSnbcdyH0fWSEY0=;
X-ME-Sender: <xms:g_oja7AMSoI7DFROpzHJqThd5HKzNr8qfWi-X6lKCsxEGCWXJ3HSdg>
    <xme:g_oja3gmwStsp1YU_V61O6dESNAcUCn-3SY7pfVRp971GwfEycQ7DYhKLGxbWay40
    v2-RnEU7wJqq01EwF8hC8DkA-T0H91efiOOKw098G5fDSM6Zo4-9g>
X-ME-Received: <xmr:g_oja0MntuT89o6SeXR7WBaqj7WRM--98Ipd45EwOEucdZGcffv-Hsy_Ecz4K0AUo9qCrVc>
X-ME-Proxy-Cause: dmFkZTFwCCjAJCdQUaXZ3BD18LQ876RMv5HDHBDO12FjcteUFDBvlA+8zQQQh07HS/Nq4t
    /PAII8/XhasKR99n3xOG/N/fXzN/LRNCUkPKZWaX3AMZ7rLcHSw+aXsCObB/+D2ebA+wLE
    x5DwhRRadNT8y1wVZUC2ZyQEwQUKa3EJlM9/63Ih3g2RlYAAuTM5iGTjl8SB2ob6fUBb4x
    648jNx9ahvkvTQ1qlNOxwtQScqF4pOWDosF63sGYxBR4bPnBSoWDccDHRLhzPPxziRy7yj
    CGOyc/pSP8N8kQV+CmURVnUW94ZqKjGS8j0n+ebFej/iwJ5mF3QeO/Kh44ZMFK5iaT7WDw
    LO8EMi54u5CxsZRUFOc7eV311dK1PFWEkGgOrDIf0d2LJpz7XtRTmhVwPjWfmoMEG24nLi
    RPVEpnXvqtyqha5Nn4Bv7flnT4awvGS4rhiY4zJ6vvzzMsQ8xNRQo3SgffYCQHos6PLYmj
    zatnlf8ETNdby/+im6uQOqLinHXCoRpJ4FlIRy7hMdaljKtK5yRBmos/gR0Zv1y6HzLlty
    MJCovnj3xGzI5N59yVRXwD/Zf18koNft9ZKrX4oXhA3HtG8Wvb2M3msGYL05isHM0lATe3
    7mJweV3WLed//hCmc4s9mTGFP2EYby8h5PI1w6JmFdjBar1fnFxmgP2nISOg
X-ME-Proxy: <xmx:g_oja44yc3ycXr7vQW3IoK1pGv6aqYQwwhI_KHRCeF-CYoZLQPb0mw>
    <xmx:g_ojay2YJiW2ute8PvkNw-2f0B37vL2kfHiWbDd7XqG3GbYg_OkuBA>
    <xmx:g_oja5YkO2sXY1dXjcyv4SiTFioC_mh7gpOFV3xcj8GOLeyun9-V2Q>
    <xmx:g_oja6AK6nTuma9z7p0SxPDePRkZABWo_Iu5A0xXL5Eoc-j2DMdITg>
    <xmx:g_oja9NFp2VOR06-47DmySFZngG0AjJaNIq8ay_Mv68pw4__KAtnBnkN>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 10:06:42 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 15004e9c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 15:06:41 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:06:36 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Karthik Nayak <karthik@nayak.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] mailmap: change primary address for Karthik Nayak
Message-ID: <ayP6fAKKKWDEj9D0@pks.im>
References: <20261216-mailmap-email-v1-1-d423aec5127c@nayak.im>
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
In-Reply-To: <20261216-mailmap-email-v1-1-d423aec5127c@nayak.im>

On Wed, Dec 16, 2026 at 02:34:25PM +0100, Karthik Nayak wrote:
> Switching to my own domain, so map the new email.

Karthik also mentioned this to me via other channels, so I can confirm
that this is legit. Thanks!

Patrick
