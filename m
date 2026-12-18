Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632254;
	b=2Qg4e4c0eDCDK0b7rSabn6huw5bPQxLKSlMxIbCaRuDqaReN27VRm7sTf4coHlHP/GbA
	 ii3D8hBKMwCD3Jus01bE7KcBkfsozvY01Tv1i4WLckIF7DwtmL05sW7F0CHkmiTotHQ8i
	 YD/84xLkfgdpdkcIUI6ozbTVBzMlLWm9IVl2ku03r8lSwfwRjALKkmcL65T2+TwS/fWe6
	 gvIUSFHKvQtsxKUZhjXU4eNKhoYeehIpZOBTgIvLIa4JI27PgH0Arbbznu5FsQ9mg2ssm
	 rG9ZvZHAZNkNZs/TmJ5JqM+UL3F+APHTeCwO19AxPY2bJab5H2o2OgHdBvDLv2VPf9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632254;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AOaKZSz/nSrEhS63zKH0NExq8/pDy5ol9qmlPxPPR/E=;
	b=sS/3TztPoKz1gb6LX6qRAuub5BG+2MqM/IuMmtb5XNOG2/7DgljLNdT6rQBo5sOaJXsK
	 ViElBeGYbv1im4dx/Vi3c4EyqTEYL4wLksMNELT3To0eQWzaMJpEY5Ufr1ZcujrCXbBI7
	 PXi5CdGO/6pcxIZFIS0WDfkgQIoRftfH5OamGhR76ZIjEN++bwg3XqD8mdQmdpEp+bEF7
	 35wAXLEKmKutpcB1sJBNvXasA1FANqmdWI5trsLN/cB1vPhHWJGZ7ZbKX/qYPe71hRSeT
	 YEuW2UmBdsRKZKJRfIF0TGFdidj9s8H6wBLzI+nQmBXF4V3vYZI7hPHnrXGDCOiBjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iOs1DitW;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6548A606A68F
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 22:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6548A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iOs1DitW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797632250; x=1797891450;
	bh=AOaKZSz/nSrEhS63zKH0NExq8/pDy5ol9qmlPxPPR/E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iOs1DitWi59unUDiDKkW+9K2/ghLWR1fMv5/gvTRXVtnXq8DmoZ5qwmtyRQNlZH5H
	 pylyKEVXn4SpAtC8gubFbAtxJk22UBNNr96gN08//86X2qkwJdEoLkNFleG0uXwgMH
	 53I6y++p+ma9zmp6Jl5twNPJzt2blsOO5BjCOBEvNYz35u1O/yz6PQIZIGbPg0KYs9
	 W4YmRcraxNEZqopZuZnMeX/DqOE5OzH18VJmEJDhK96zRlmyCMovvcp8TJPvAQbV1E
	 U6Fs3LsXMiXatDF6Af6AaVEvGOvFArCIijIMF2g8aQLytOWXb1XwMSPQn6Pi1Cj4TD
	 kYocrqqLJ/nHw==
Date: Fri, 18 Dec 2026 22:17:25 +0000
To: Junio C Hamano <gitster@pobox.com>
From: unlinkedbyte <ygm03@protonmail.com>
Cc: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, M Hickford <mirth.hickford@gmail.com>
Subject: Re: [PATCH] credential-cache: do not return expired credentials
Message-ID: <BeloquXLIMhppcuBdPbtITqe05CfH5kBJDoSjDmcKg49WCPa0lWpRRocE9ahZqLOrXkq1RJM_fsmMUwz-yQ4z_f5uBkoCxeeLn166Bq8uxw=@protonmail.com>
In-Reply-To: <xmqqpkuyp8qt.fsf@gitster.g>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com> <xmqqh5gcttfe.fsf@gitster.g> <2j_1Ic6m08MFJn5FbrxrnH7Ky7sN0N6obz_ETQZ2RMaIaRVHZGcUEOj6uaVCvHGkno5miguP5NerYQ3YWGBMz0VvzP6snPw1zh_uawUi1cE=@protonmail.com> <xmqqpkuyp8qt.fsf@gitster.g>
Feedback-ID: 177953386:user:proton
X-Pm-Message-ID: 040133494b1d716b096b8f6ce12237eee7786422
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
Content-Transfer-Encoding: quoted-printable

Junio C Hamano <gitster@pobox.com> writes:

> I still do not know whom I am talking to, though.

I apologize for the confusion. "ygm" was just the display name set
in my mail client; it is the same person and the same address as
"unlinkedbyte", and I have fixed the display name since.

My name is Pol Acedo Montagut, and it is a pleasure to meet you. I
really enjoyed the way you reasoned through the code in your review.
I have no problem signing the patch with my real name, if you prefer.

Thanks for your time!
