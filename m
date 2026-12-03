Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318195;
	b=DfA/XJWdOFNaxqbWeVodOqNXyTOR/QERtHpetCJyIcpbmxbt4g3SuewGkI8Oaulfy5oR
	 kSSWD1Wdy5ZBgjFlnHdbjCZ1qI7H6Q/ELuX7HoF3mv7tvRvIsKZw+dRGa279/pkST5BIu
	 JqHfIQSWeGkOZLvxrYAMOfWjXImTz2y7IH1p1yAOLBzBt8yGzxb69obo0XaIL7oAHxp0o
	 sleBoiPNduydHEzAkOtNcCg6e+XUwQDHFIE2VTYvHabI//1gPnMo30WbbQeELv0n9Awy6
	 WAjlwddFp17H1dlENmvSgL1F6JmeEO4YpyqhuhQi1/VFhfT/siPoOxPUpGoYoU5m2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318195;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A1xLj754osN+Ni1OirvGHzzFdaJgCUq3iEimphbADP4=;
	b=Hrqe7j51lJBSRR8cNEQR5CUN1NWpHcju0eXibEZZfxZegoE6lIk9dl8zzUzMVCrmPT1J
	 j/ww4G9u2IKlqCLP/+1y36uRlrdjwGBVcuDlzQMvogOTXjcgstJ5XQYOzS0QsyXRuRFGQ
	 WBxkTq8vfje0CclPnfN4r8BjTe2M2Akd67rkXEe2NrpZTsU0Zw65sACrvYwGVGX/fyGu0
	 eBCqTQFQH87Cx6h55nNB5QP/AcFefIvs89RDjw8G1Tgh+cTuBKk70NMIMdN0SMYhlVAqD
	 gQo3z5mVIQ+QyvPXsQ1xyN3lIo9hcRKmfS5/ApM1R+ihWVQKeAXyLvpWwb3tpAN9twA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=iCpUGaZg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=e4SWWoed;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAA1606A338
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 17:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCAA1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=iCpUGaZg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=e4SWWoed
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 9E734EC0315
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 12:16:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 12:16:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796318193; x=1796404593; bh=A1xLj754os
	N+Ni1OirvGHzzFdaJgCUq3iEimphbADP4=; b=iCpUGaZgFXJcwdIZ1bFIbWb2Mf
	Z/V63r/xNbE0WurblGpaXGmGOO5LaiQRE6vluynaJikrDRgFz0ymLvLwcXc032cP
	xQtIP0yKbSsEnDOLe7dQR6MzI8HMo2c7bBv6w/hyKtMAI+xY5FdphbZ5k+F8qvz4
	oM/yU0fHIFOpc6p3ID75lBURP+Q54R9dAmDcM6Kp94PaSWpwY3RhEFqJw5jRcEZC
	VEbVjrmS09CSP+1BcmBaHs8Yl8rSBqgH5HD4QYwTNl8yU9GTRrql0MtFxX5ttdtP
	/K0TiQvpKM9d3tsb83GAsPBBoZB0FWs1BE7tGZNDF/tT9HmB3IjIfwc/q5mg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796318193; x=1796404593; bh=A1xLj754osN+Ni1OirvGHzzFdaJgCUq3iEi
	mphbADP4=; b=e4SWWoedJlJ1IvFPoS6g6RlANd8Wy4Aov4VsllAeeoVPPPp0zwE
	vcX/AGiABapRJc1JpP4Csk4Ox/w2KsXDYdMw6IR/FkGiz4b8JjW6LUtggEVE7xcT
	gUr6i4x8UqRUHRL0f05gLvRy5tGDtQMWhU24MGIi94+rgIoneyDl65VtZN7jVwao
	ReHbnsZLYkLSsPZdqaluvQMFSH1FWqSjd8+vEAyhCMRhpFhYCO4osw6vqXmcvxGY
	T3J3ePBOmMbnfaCiz4NTC0EEWPlNSLFiwx+gtTd/Y7LfvamAy7sMTGcjgYxCVTec
	Frh/m8LpWnx4f8Uw/8hKU4XPBw6VAD0Ct6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796318193; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VKu54vrkMn1Wvx1RkSS5VO9eHJb0qt83Q8rcNjtlbnTcadw
	JNpn4hy4/pAOGiQbZ9ZocYNdtgTZxHuTN17B5iExzgB0dKRP51nr6MVWAl7S0nEF
	pkJeJtcB8uQ8n0l1rXnpMxnpl6XCudIPaHvrBUn/AJ0uPuGPBaL8v9rdLYtt+hD8
	6eKpDOYU38w0q0UzSyB9+n95+TcfwTjjXqp2/RDGfKt8zd9xcUVkg5YGXaEUuZxs
	GXVDcUS8S9RPyW1Xznkk7dThbW0Eh7WHHOua+HcNpm1w8vhyr8csKcx0MNUmGc8R
	2SXrUPqKVJTGvZxIM1EDoZGBP8++9HddmCZ90Lw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mXIBDtZDi9PW5t/F7YaUyAIT4bp2phrb+NMuGxQpSS0=:dKIZpen3SUSmOqrbIV6tZPlBaIxpLRD3PpqoqodlcuE=;
X-ME-Sender: <xms:8aMRayGMMQRICllQjFiiBf7EexhAeCvMnLJilwq2e8in_E5A5fswJw>
    <xme:8aMRa6xHPMvt0p9bgphxRg4I5Pom6TT0nX9q2d2IqyIpTAGGyoXtn8KwJCtDDoMbI
    IEyrmAsYzPLfF-8fpeg-01m7UdAx6JnQtdISsmR5VTOeaON3klZPUk>
X-ME-Received: <xmr:8aMRa5gUHSBI-9ui5S4ZdmfXVdE3Uz4DqRLBNY8aiO6BzT4P_VT0qA>
X-ME-Proxy-Cause: dmFkZTFbNKzO7kIF6Sv6AXQVr9ZCTR76+XvAWvq9SaAAOQhRc2n8uNmGJhPEMfBbVw5Tnf
    q99D7bCKrUJ1grG1Si3HME4lILUX8waROVC43n2k+VszwnPhzEiavZkEoYh7YDs3r89+0m
    xGK6m4P/0oJGZHVbduYvznF2kxtMu3j571gKUKgyPTcizRdeLa694DJl/pLniwOdQW/K9P
    H2aBRPBW/33N6bkk2XCY8qj+I1hwjXcxdpjtZkv6H6DGCcMj2uXLwvQTAK5sQXdEDD1pzR
    1zL2/9UcwcgeyDHZYA5eTuYfUtYusdl426LEERFk8tYiWZK13s3vFHBpw1c8eD5bD5vsdA
    KW4VFo/9C0uYC70/w5J1vTU32pAlI8O99CGfYMf89HBmRf1N8CJ+bRzSdZAXbSyKv3LCc9
    0T2mS+US7nhapWgXNBG1i4LTNArccHQ+r4dNb9AxWBu52E/BACBC4KkQdYOc9IpwZQj8P/
    dGQRuqfQArobhTgzBSrXb3IX/sb8+XWzerHwGMr4lGThheBszChGZRThnaM+tUAunuaxHp
    8+MXVRAh/b71ZU/okyTnLxjS0N0s+Gknlufz4gy/dhzmC1T/hQF46fbMI79KoXt+BHFEzM
    FdxMizWdS31SDgIlfYt2evNrX31EB4MrDyXe77DxklRXIX8XUXuYqkc/1FMg
X-ME-Proxy: <xmx:8aMRa1zYzIGkyv7j8QJ3LkdRCsu-kWV5j--SL6BoHlSEmBirSLzAPA>
    <xmx:8aMRa8JCzPX7rDRG_fDDXfLBLPxyxi32fDDjiKlOqJjpMXLI1CDAQw>
    <xmx:8aMRa8Q5XP0RNAyvksLkxk3scVKfCzmI-UEiZR5EWUNCuXmLS7VxnA>
    <xmx:8aMRa0q6rWLZpGyISFmTb2mtF5d2F4RotegsqBCmitpwceUwtlVqsw>
    <xmx:8aMRa-zAg31uK4WIl-bZGg7ULbSmicSe4HqZmxytuLlHX7B7IzN1bADn>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 12:16:32 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f31f52b5 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 3 Dec 2026 17:16:30 +0000 (UTC)
Date: Thu, 3 Dec 2026 18:16:27 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org
Subject: Re: [PATCH v2 6/7] commit-graph: introduce common exit for
 `write_commit_graph_file()`
Message-ID: <axGj6x-xI0Apn8GB@pks.im>
References: <20261120-pks-odb-pluggable-commit-graphs-v2-0-31f2341a9932@pks.im>
 <20261120-pks-odb-pluggable-commit-graphs-v2-6-31f2341a9932@pks.im>
 <bc5ead96-32dd-49c4-abe2-dca48119e807@gmail.com>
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
In-Reply-To: <bc5ead96-32dd-49c4-abe2-dca48119e807@gmail.com>

On Thu, Dec 03, 2026 at 07:20:00PM +0530, Kaartic Sivaraam wrote:
> On 11/20/26 17:52, Patrick Steinhardt wrote:
> > In the next commit we're going to refactor `write_commit_graph_file()`.
> > As part of that refactoring we'll perform a couple more allocations in
> > this function that need to be cleaned up on exit.
> > 
> > Prepare for this by introducing a common exit path now already, as that
> > will make the diff a tiny bit easier to read.
> > 
> 
> The change itself looks neat. I just wonder if it would be worth mentioning
> in the commit message that we also rollback the lockfile more promptly in
> case of an error. Not a blocker per se.

Makes sense.

Patrick
