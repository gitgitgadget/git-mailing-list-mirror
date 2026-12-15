Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350816;
	b=SCvZFgldNzUZCWoZOYQeukL/KrzkWP436aDWgTB9JTtSQbXcUSSSoY9h+O92/QDI1usL
	 EItui1d2WN+VP2ZO1yUp/FGl5Nf0hcd184DnL/IPWKWYjZFui15SPXujEToho32j+qexL
	 2N0grdawBWk8caRf41+Xh63ZkqG4jtONvYi1MxHx20ID11EdfGWa13oqvt/ThX1/cUEB9
	 pZW8HPLIrh8E68fmpiNzr1LFDh0hwH6HooJcE52VPGlfW4WJGKbZ8qpfJax7ZAowldt9P
	 h1d5F8041c4GvIF6N0iQmhrTR5fl43gImPtGj+cWstPxjqHvQZPptb9eTLBxY5zzzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350816;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Tff0uEhDnopZGDozlLLWMLeibBC7Xpmfe7ywVnFw620=;
	b=Mp6E3J8PGT9KDJZkoMLbdGHgD5k28Q8aZO4cd+2Szk9C101HkgEZRWGe47kANcA+eSEK
	 J2O0C+XsRfYrOr6TXrG68Gnq6zqnFvkXOw4vI6LEdldLtpBDcviQ35mR+LfVQkP+Cykym
	 9J+2yuJVpWWb9MGZiNEtoRwEXMS8Rkg25aFYahNzIsMPpxCbTbNl57PxcFBR/sLD3ixxd
	 qAIOQq7xmP7x6Cnw627zaB47e2InMR7OFmq/uG86AmqYrRMZWN2gYU+4PxV9CA88HywUS
	 aj4i3PKSTm3+Crd5GArozfvw8fE6XeaQ/QZcQ40U72HXBmS8KOVnbUkwSj/U9nalwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="bSTs2P/H";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nibP+PI4;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ECF606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7ECF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bSTs2P/H;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nibP+PI4
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 3E9561D000A9
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:06:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 11:06:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797350814; x=1797437214; bh=Tff0uEhDno
	pZGDozlLLWMLeibBC7Xpmfe7ywVnFw620=; b=bSTs2P/HPsMLPtvo+r1Y9IE7lT
	8GWdKKROAxou+HYfKzoFdK21oiP49NXuVCzX6Gfaamn/xFXuDzEv5/mlfrNVb8B1
	mAww5DRaOqxpClr8Zod7HGAQiPv9xOC/z2I/f9pXLU3HXUw+VbezM/uPISwOETj+
	mKI6rQcN4F5ws++MhDXPhODr6b0G9OgVxzOmRBusT0csK33N1DRaA+oApOOmmJmf
	wXaAvXHHU+V4W09RQhRCYFHroAB4awyEbQsihtsOz73WEf/UHuOQIoiAD66zZRFX
	zl5otCXzILxjZqNi29sGKo9zDDhParHzLJ5CSxVBh6sL4JWxcyZSRrSbSYRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797350814; x=1797437214; bh=Tff0uEhDnopZGDozlLLWMLeibBC7Xpmfe7y
	wVnFw620=; b=nibP+PI4qvBdrLdgRMWUS1Ls9icrWafKcUZ0mqc28haw/1ROxj+
	OifNEKI9fPyxA1StxbGNSrFZJHbEBt4X3z529AmobhRHWkoXTWyVB2BqhWS5M8xA
	yztFWW6buzxIlFB6H1PsLz6Uko+l0R1FBeLgtaDyWTWqnmhuCJZxs2f0zQWmBRDi
	lcVBE+TjJar3lsLFdKefgopBFCb/D6x+z4N06GvGPEuW2G9Tlb7l4C4O1D2Kbe9v
	wrdD+7Lx9WWw0pvbkfqXIz32Eu+aHZM42EA2MZeLnnH1YvFia3XZbwXbbM9axTuT
	DGuzuDC/y+ZVEGdMVCINRewHDLBFrSKKYsw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797350814; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NPDm8VKZH5q2j6hprDn8861kF+Is2q6twPwyG4clsa+fprT
	HZ/2LW4VhcNCHjEZw1jAibUbdoE8lXaFyPySkZk0kbTVT6bCZB1enziBKVqPTewu
	Qipj0QefwH8sW1TdfYsPOXMAhK4XF8LcIgp7qaW4Jx1l2vQGcEu8blOamyRp/Mib
	7gZBxn7+rwqjqiKndmvk+x/AXyjgkVTZj9aql3mAbZpojFv0AbGbCMCF3R8gZwYz
	NWyTFscFFv8/93RlyakKcUSJMsYcDNkQFjHcvSR/k+mQq5I+0Px5EKGcS5zkHv44
	leeksxp5z9aM3wq6+b83ICeFaW8wQ5lXmD/rkAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RlIgfhzX/VDe1fYPcb4forBvZHzrBETaIn4qbGm7hu0=:vwtTbpvy0YCTK1YXp8/jyULQbkO7Ts6BUj2jx5K24js=;
X-ME-Sender: <xms:nmUha8v8X984f7OugMooUVuH1aDieZh0tGKzxFkXD_Ze-Bn-rc-wpw>
    <xme:nmUhawfFT9Fs6Y86XCr0FVN8O1u7Dtmvn9xkNfiWtCk3oIztIbLEK0AscwBxWiFDp
    10HFbLGz546eDlrKbDSSIlaxeP1zkWWEv4SpFr_lZuzMmhCHHkKcg>
X-ME-Received: <xmr:nmUha8w7WeyVPWEpDU4i85h7qns47th2NTMbUXItp5ppCXeZVYzNSPW3SM_D6PzRJBTD5w>
X-ME-Proxy-Cause: dmFkZTG17GKDPb6x6J07nM5UX+QnubeH/mw6Kc2PlSYmkInkv8IQt5rD3wduhE0i/BjDy6
    gyXC5bpi0ojERijPDCk3jGJWkG7q8J2XRuY7nOt1l6qyk41WvvdIj08d9mJQVDPbUkIA6a
    GQNnaP7pxbjFDVPdkJoqyTQOF5PSl2hbhDRAfeTOp3W3LY3gUyJXSc5uKDPeEgd0KMwDK2
    CYLVee3hWvxrLSG5msrgFJ9V8Y7nAKMFMsyDaRQOyUmk9b53eXZFTQ1I1q83wxKZVW5QIM
    UoS2/QyfWX7UxUc1DzZb/SSF3rLDuU0Y2vuKFWNp99cD+74Xp0Fout/b7oZXFVLYTFIFro
    uC/eJwru6+nbxPCD04sBcPWIpfJIFO6xDoLxkqncJ9Z64dFCzcyPFsVx/W7SVB36iFRDc8
    83+eRCZQMc0V169TBSCOiMCCJchmVaANF2oNQev9C40MVQfDenHrV3L6DjosWnxcUCXUzB
    ZbztZ4SDffhfCv5PLYNmwdftcT1DvEtMIKEPnDood50Ztec+Okbxlj7D9ZPaQ2G4V4074M
    sY8tMZvlsHARE5nU1NNEGcwlhYkMyn6anJIPp9tYrruhKpTX2eEkgkNOOYqHwEUsJLKrlr
    dlM+haKGCWwrlUf5KK+eoGFCShuPv97GXVNsrw082oLmCtR9fBw+x1EpLPOA
X-ME-Proxy: <xmx:nmUha-HL566KCal-L508tPrNg8L-7R4iUpw3UPfi-MX90pbK4VwspQ>
    <xmx:nmUha4wqi3hD7mHigzl0fa8Mw-PcHMUsUSFRgcGNfWsRANZTNb2r0w>
    <xmx:nmUha3szIUtf-W8G0MpszevhwilR7-WcgUghRzb2n0i_8p_GOrrGqw>
    <xmx:nmUha92AsnjzQ0Aj-MnvpPq7rDbsqljntRYavrBT_h2Ohr-VaFe8Og>
    <xmx:nmUha1DdcF0gvHPOxcvFO0KI6fJZQCw1RuPxW3d-fk9UdRzgslXPSnA4>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 11:06:53 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 28d6867a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 16:06:52 +0000 (UTC)
Date: Tue, 15 Dec 2026 17:06:47 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2 4/7] packfile: fix open file descriptor counter when
 fstat(3p) fails
Message-ID: <ayFll9qwTLgGHX4X@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
 <20261202-pks-packfile-global-statistics-v2-4-bb8be4aa552d@pks.im>
 <87a4m6r2py.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87a4m6r2py.fsf@dev.null.iotcl.com.invalid>

On Tue, Dec 15, 2026 at 04:19:21PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > We keep a counter file descriptors held open for packfiles so that we
> 
> s/counter file/counter of file/
> 
> No further comments on this commit though.

Fixed locally, but I'll refrain from sending a new version just to fix
this.

Patrick
