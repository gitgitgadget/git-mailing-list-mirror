Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663392;
	b=b73GpMxcqEhNWPcbnMq3J+ovxNVk/X9zUTf0jsc/W/y8Bqaflz+IUQAwB7dzWOAIEf4o
	 EsBu83oRipJ9DRoEIhMNifzEDXGQ2eOdJPETzkGXEzRx0WCDT9WqM3Uquvx3eD85sRog8
	 nledVcezaUc0+TlJu7irZib5s3ssbVAxTfw2PyUklfpQWps3jHtvMRJJvf70OQiwPwxdG
	 8uNR3P8Qm4kDptuOgFKclv3PMEVKLZLVegxpUSfcuxqCjtGyxxgDLmMQeu45mPSgQUzyx
	 OTFd49sIQJNvLsRmo4HAFU0rRkSZNpICxrMJ3BQG7v/WaL/g6BEqMzeFxFvhJK7fsow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ljl2OAI/IxgscvakknFbfQruC8CYCMVCOegVezCAwUM=;
	b=GrAH8Fsbh0oGg+jK0iS58jxOXoWYAW0orPuWqDJyOwz1rZihpESXIxQDcEJMCh/w5Q54
	 QnyL0B8znAqnec+1UyoDTte4BtvL412cMjUud3DPjBlbtLWcJwOiFimfINgwvJfcTkgm5
	 5zX2MCW5QYEsIsX0R4xaLzVhh185FdMeaidPchdE3Cbtlb+4w3BJxRA5bv+PF/lPDLjzq
	 Q3geS2vxG4//UFSlPf8fVdsZgAyJlcw82Dz20Q8GIFK/jqcMqNP9BC8gR2Dv2GiKBp7sC
	 EKmRH3HCcV92B2qujKprpx8vsqhQtNwb7KHNp+Z1TPSuZymyhhsD87gqUqqYBPRqxYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=L+MHG5JM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Uz+vXNwo;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E329606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 17:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E329606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=L+MHG5JM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Uz+vXNwo
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A6A3E14000F5
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:09:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 12:09:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796663390;
	 x=1796749790; bh=ljl2OAI/IxgscvakknFbfQruC8CYCMVCOegVezCAwUM=; b=
	L+MHG5JMxl/ulsxdxPB8XeeGVH9IsNffknNSX6XsKAW0mZgMOANy/kPoe4Y4HbSo
	A0MJlMDiwy1mAqL5LZGfTxHoT5FStCUstj/ytbjK5CPEtVo7SvFLCbqDLGvc6XUL
	9G0nGQZsAS7oUaZvQxfXoBj/WKZhliv0J00lA6rfj5yV1teGdL0oqWZkaLpaBslG
	Ls0unLwBFFD9QiSalKhQF9bGqzqHrWTdFhojtF1NelGqJzTye+3kDXoSfhbe96Pu
	8qP6GN7wfr+Ptl18+btt4nKpbBadLGdHTCGZnbBbsQA7rfMiy5+Gx6E1CvYfXu7+
	2nMnAZdcX6T7KdNFRwM0Ug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796663390; x=
	1796749790; bh=ljl2OAI/IxgscvakknFbfQruC8CYCMVCOegVezCAwUM=; b=U
	z+vXNwoUzSY7BgoQJ4pO/qK7P6yIyvX473oZBr5v0OMPwQL0gMvlDyFVoxTM07xY
	ITZ9e9lpry1Adm3DBEfHVu6b48jKbA1oLZyoEWYuGftGJL6fzwpDzRQaEpjd6b/p
	mYaQDMgfLvUsIRVieSrJ3hAeeMiPRcffA0MOC0cm7uOMD0k5nPnfPBMWzQzGXVLV
	3RzvuoToBvAt2V3B6G5teoio6iTQ9mC1SAtNIcAAoMvdbaLowEy0C6WhWGja2Emd
	xWBtf61HI+2RZIXcYjBjXZqyvsCZ7tf4Pv9H7uuBw93Iyp3HAQOd0lZthAWEZ3hy
	US8Tu/B9NqbLfP7Q2UeIg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796663390; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Vmg95nG1Wh9nt9IFtUAsf/AYWZkfplzB02OHA+wyBC0Cx/B
	O2VLpkjXgLat3aS5Pl2nwKKAlQpe7KA6jSqT8uSsdQoqkCbPzKuw3YRAcRyymtEJ
	CvX/ODJljMPqT3+dMW+E7MCZrLtk7VOnRwbY/ja8YhezbPN193r4ZjCrgdmvVfNH
	RgimL8zBRS8jpNBNpeH8SgvxpvVszrMFMro4i74flfdUJlaGq69WBTG/WDPvOifA
	Arih62lHFLBr4mDTzgXxZUMbQ9rKaeDkdCTcI0hlw9100QrpJItWuBNlkXDTI9Ng
	iDYgWl2SOJ/bJ5/vXDQL/Hf/s8b4/WjDqKPaFhA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3MeMrqyMWHHjP/YDn9MeEZyh6jNEcgVjAiy6xBFOy1s=:y9mWheEOmf+1OqL97q+l2c7l+3z7urWucOJwRzVjo4Y=;
X-ME-Sender: <xms:XugWa7vbI-9eMYwNCDqi0REjFCuTjnLcYu0521-Vlbf2fmVMUxB7aw>
    <xme:XugWazdRQSdBo-KaQcPaFA9n5R-fWTx7TXvCRg58SdlkctJvy9tsvw3DQHqZpbMPz
    Kcp9tljbnueSX4KCVuPB1p-0Lg8FYotsDwmZWzmpge-_Oc_C30JNng>
X-ME-Received: <xmr:XugWazwMZWR1pSzI_6AKwgioWC3NUatnT20oihpGDpck3-0QyAQ3tA>
X-ME-Proxy-Cause: dmFkZTFmXwHfolXx33QYvFuR5Yrso3bxae6MZ/R9ByqyhF+QkIHXigkLyU0g2kO2x9uYJ9
    j/qpb30//5289NN4o7/Xtt3+oeFHSrgdCTIvakQ0oC+lkb0vlYv7tvSlpUA5iITw3DCZrI
    pPhQGUz0VST4EOvUGERuxTSw+k0cGymiwuCJ3ljAMDf7ThLB7LyDQt1RCexAAEOWJ8TJ+e
    QbI6JVwb8BqWuJHhhMMXFYCbx9+EWUANepKflbfW9x/0yTALP6QleL3unjGNuyovqzOrdt
    1bXbAqRvZJgTdESaKgZXD7UhMXWllWTCV0VXk1fYQvwBjdbjHlnBhZb9coxZ9wwKInxJek
    8YoTFM0bUcpAHkPwmIOajNaw91IHIiUwqsQDLar4vosaKmgzVOxnCLt3A7M6ydfiy5lVca
    L4XBvLQKFqnP12/L/qUH9SPM9Mj/AFy/aGmh1EOKQKNvhy267r4jyu/YMiee93sqhWhlva
    LKWLTvlxHpGdEt1mR6Qw3xBhdAaOEtjzX9WJ1WEzt+V0A6mgrAxr61sQdrXohmbVAlGU9j
    q8JhWEtNQ0s9WXct6TEozSwfRWU1HkqTjlBYu7/8QdVzs4RtlTa0e9TbQeXGm522uGBvas
    zgR/2plQHBGsHTqBrSFlcQmr+Vp1rZuInxUfABT2hwiCKd0RypoLxYfUPTKw
X-ME-Proxy: <xmx:XugWa5ErdLBMGVoCuCLfkiINSj0SaCBAePzIDIAHl9gbXW06QKgyZA>
    <xmx:XugWa3wIiBVCS4pe9Ul2LUa3x-ZgLxqAOY-hQwLhDI1Earvqxgj_vg>
    <xmx:XugWa6tScQsrqc9R9FMdFZs1tD-9UoM5TGZrvntAIMhGHI0TeJybVA>
    <xmx:XugWa03oFLcKWFAqsSQb5ghnwE1uQKsMfEjWT7XrkHJFpaThDo5ggQ>
    <xmx:XugWa3RVf6ESxJ68kyTUCQV8f0iAUZvarLKaAbCnLualwZq31BkgePxx>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:09:49 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f3736c3b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 17:09:47 +0000 (UTC)
Date: Mon, 7 Dec 2026 18:09:42 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Cc: Junio C Hamano <gitster@pobox.com>,
	Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
Message-ID: <axboVt8jK6aDNoNE@pks.im>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
 <axafjZuL5afOfrhv@pks.im>
 <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
 <axa8tpQuG4HCM8lJ@pks.im>
 <xmqqfqw92m11.fsf@gitster.g>
 <CAPT+ZcpBzaph-PjNPR3gYe0e261B1i-gZHcspinKeFVVpF8Qag@mail.gmail.com>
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
In-Reply-To: <CAPT+ZcpBzaph-PjNPR3gYe0e261B1i-gZHcspinKeFVVpF8Qag@mail.gmail.com>

On Mon, Dec 07, 2026 at 05:29:52PM +0100, Onur Gündüz wrote:
> Thanks, Junio. I mainly work on private repositories that are intended
> to be used by coding agents as much as by humans, so this level of
> verbosity hasn't bothered me for some time now. I understand that
> commit messages in a project like Git serve a different purpose of
> course. Thank you both for your feedback.
> 
> > Did we make any progress on aligning our acceptable AI use policy?
> 
> This sounds like a broader discussion, but regarding the project-wide
> policy, would it make sense to add an AGENTS.md file that points
> coding agents to the existing contribution guidelines?
> 
> I noticed MLX has taken a similar approach:
> 
> https://github.com/ml-explore/mlx/blob/057cdc9ecf4e21d9dbf2be7489c72985404e5843/AGENTS.md
> 
> It won't enforce the policy, but it might help reduce unwanted
> submissions and remind people like myself that there's a real person
> on the other end who has to review these changes.

I have mixed feelings about introducing an AGENTS.md file. On the one
hand I would hope that it indeed helps us, as it can ask the agent to
review our contributing guidelines and threat model, which might help to
improve to reduce the noise and improve the quality. On the other hand
though it may feel like we're encouraging the use of AI, which I think
doesn't quite align with the project's stance, and it may invite _more_
people to contribute using an agent.

The file you linked to feels quite sensible as a potential starting
point though, as it certainly doesn't encourage the irresponsible use of
AI and rather expects the user to invest their own time. And that would
certainly be a good result, if you ask me.

Maybe we should give it a try and observe the effects thereof?

Patrick
