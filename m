Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912157;
	b=ParyzwEDNe5/mECnLUz4U1HlBpTe8xZ+fRyx++JpbBobAePjW3b5OZj4Agwsn/VEAe7/
	 7caG+WbAZuzGJAnhPrB3E9ZaabqhHU5EkA2TSHj7QWuodvKzlDiUAitzLe3Ltulsd75Ip
	 VCs/RlxR9VIkclwMH7sNOcreXiaj+Wgow3GKGnonZRViXB3fz9LpeWE3xvzX6b1A1f35f
	 c74nXubYymE8+LC7ujnf5OCu2jGiPjgBDqTpN2F4cAu0ukXnlO+p6QSrsz4f4vwiya5UE
	 7+U8MZ1tzYvsYoEEqr8JqQrQnUfs+kDArzygIP5XiHkP4QXrpJ+n5pihV4aQDfhLP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912157;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2Wh3CmHXlI+gMmvpIbf592KHycQKMOyH4RkOUye0qM4=;
	b=CQCFy7dlQXWtr1oVqT7OIWo8KykO5e5EwRcgWbwERwziDGdMAiHLC6zF6KTQIcU+D7c/
	 ofnZXDSO+mLhhk6XKROECXLMxe2r83pcCDfyt7tObkowWseWVZobDF+pxzbgLyNfZCUUX
	 2fpPXb/2Pa7v7kBOyUv9qGCatvyP/+JBCqAkf0GZqymjYr/4P7NLV3AmfDDPx5apLZ/Kn
	 mp6FFtHTdWkDGGVrHR1OnAVUhYKffAAqwygHx4UGaXP8R0HIxnPJ98ZqL0iQhVfn8mwYd
	 uCXosHpzrV018SNCsI6iBRoviKQxEMlsWLaIRNMgsYVvxsFGNz+Hvb/m6Zn9q+MChbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EPRtkASj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I0KEMAEN;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F071606A329
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F071606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=EPRtkASj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I0KEMAEN
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 90D52EC0C03
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:15:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 09:15:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796912156;
	 x=1796998556; bh=2Wh3CmHXlI+gMmvpIbf592KHycQKMOyH4RkOUye0qM4=; b=
	EPRtkASjMcX3dxbmqlRodRq88iG0cGhIcRZCO7OUOmgkBiGtiSujydnVufxMWats
	9/xK66bc6VlgzM7ki4Ob+02RAuJUvBT0G1DMDsFQuiLyomDVIip4sXbWCvCoO+Wv
	8lmRuixPwkfaEQJWtkTlxKCzv4ACJMLcvUzrMaseJvUnSIKS6H2QWN8SOC2LqcnO
	g79YDAsyfVx03BmvllsCxuZL9NNpQZwitIMqVTDqPkU8QRhmyxLeGKlM3Iw1PLWI
	Gw5CNs4er1dxMkUuouQdGMKZoZvuCrIyNzXneeoQgL5LMyEJ9ogAaos90lN6mmFl
	vpITXMLl6VBm81nLApcMgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796912156; x=
	1796998556; bh=2Wh3CmHXlI+gMmvpIbf592KHycQKMOyH4RkOUye0qM4=; b=I
	0KEMAENKoPgHZaPbLmrfdWHP3/6DlzJFua3AFY0obV6w8SEfM2ceHC295a6kgM2m
	4jMqIOJDw8D3WS57OL/q+A2jIYvrkszomUkld6G6KQz2aF0fq0uduE8914aNK0nb
	zYx56gg9TafBOe8mQMRDA7kn7MvcuZaD81mUn5smRj3GkT37JH9HUNuahlP62BdH
	evpl6mdLUMGYcHroVP5ERSTVk14rfQ5OG2dK4560ZOEcELwqcyGVlYgYhnwSS+bj
	y+6A9UMBfvBvj7AM2G2pu9xqTbUBx5iijMyXPiVF3eoCb3M6tTA9eeelkSyJeCM2
	+dQRN4R0JUX5XL4pajZGQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796912156; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:acEJ5acJd+FNXmOCa6LteREebVlo6jnN0rIEspcwRfhZNyu
	8O6RoGZF/Yli/UiLQNCCbJ6Zo/yW6a75yOKaxj9ramRfjAeBF1pqWo95nm4L9CZt
	d9nWIm5n13JS/DwmoV+HbY/rsxZxxcF7UgzVgDSONjT3Dr4JqpEikeK+4HQHAGMZ
	Zcc5npUxODmjoMakLJVTEkGmXrIFoFa9yNtTJrEwKOQCKRnPynpwHrT8qsF9UwIi
	ChTscORexE/PDfQCNpdsk7zDLtfnWG1IOXsBMij6gAEDghxyxAbISMSEocoMx6gJ
	+vOd5xmm53vm+YMUUjVGtqvAXRfH8eRLZkGmGZw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jyachtsiZORn0yirSjwCoZizB76wzig0ORP+geJV38M=:ba5NDUwoFSA5ZREs2PY33LH40dByh3MvutN36QW4zBQ=;
X-ME-Sender: <xms:HLQaawFQUwmIQkFYuToYjtN5w6Z57-YVayvc7gyB0yrbSFsqdeDvoA>
    <xme:HLQaawzuFyPm73RFzfdooSbxXXd4b2_loiMlfjR0HKkP_7uzWwiDEWyu3hKKqXeqC
    R8Q5vPoGfgksFmOaN6es5khpCddJ5FAo46oIzUVOzm_FHcfTOQwcWA>
X-ME-Received: <xmr:HLQaa3grnYBgIHsHH2-XcVfF-eDQs95yqcme03Lwo_t_CvGiBdDZvSYCjHZLG9pNVqEfAA>
X-ME-Proxy-Cause: dmFkZTEKOuqDfbWMcX4XRvR/PdhcgpENL+X97umuBr4w4A8A0teaqk8wm7PdAX92sYnymE
    E2I2/2+YbWZeDGxEbp0lIKnh3Wpi/LdEyE6nGr63wyuGeLwkP9a3kv1O7aZsTcUnKNU7//
    JkHyRmId6ECPavAzEK3jRuLkuee6Z+YT65kwryR+oW9KOB8gCSG6oh/oMCyAufe/lRPFXP
    t/f7l7+9VwEwJkH4qUF5hLewE9T3FvSeGCp5fSscLHxJZ2EFc6TCo8yAGMij571k6ESEl8
    QpuGdUOdAYuGmtnOqphOEfhgb4wa/5gctatsm4qUre0FDsADqSZQElGLzpmORGUOODeiko
    9X3RHdi1Qw4x3ki7lET2KNtjUP8KhCa+/JAsMmN9hPtc6Xb/fqgt5HwRKUeBbSFPapOslL
    GL7/m28i4UXMlrjJRlUX6BD7dqf20pGqGXJMXl3hebjklorNrZkG7/O1f0BvvKVsPYdxjM
    WcggN+5hzc9kaCsCh6r1sGDiOamuqn51x5jxArExZne1cJdOq6E2MwdTpxqnS4+ALkwjup
    UPRkJ5kbEW+ftjKkpnef7nPHrzjIEPl1Bvi+Zs9NcjNcBmvDwp3xJkzOTKnEy6hsOiNlAU
    0vBRddmb9iWo64j574lhrpDwgAYoC+IJQobNie3fRRDH1/WrM9F1R+aqMsIg
X-ME-Proxy: <xmx:HLQaa7zVYwPoJwsCurG0i6Ugg2s3w6XCh2hF8KKCoz2OaCgqkC9fVw>
    <xmx:HLQaa6JkOp9v4S-2u_W0Hlvep4TJrb7Ie1Lsg5HM_vG2kjqUOjki7w>
    <xmx:HLQaayTmL45gQ7lz8RdGQU4u6tb8obFX2NQ8AE4IoUxYO4PyI0HZNA>
    <xmx:HLQaaypfLGJDEYcewdXV35SB6fNGmLsIKg0bAySUmWJecGLTIyszag>
    <xmx:HLQaaxPH2mu3wH2bFux729VdHhLUCJzoUhLqySJaA2GdMRPSF-icsb71>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 09:15:55 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id cc990a7d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 14:15:53 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:15:49 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v3] refs/debug: free the wrapped ref iterator
Message-ID: <axq0Fd_GkGdiSZ20@pks.im>
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
 <pull.2332.v3.git.1796738800205.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2332.v3.git.1796738800205.gitgitgadget@gmail.com>

On Tue, Dec 08, 2026 at 02:06:40PM +0000, Onur Gündüz via GitGitGadget wrote:
> Commit cec2b6f55a (refs/iterator: separate lifecycle from iteration,
> 2025-03-12) moved deallocation of ref iterators from the backend
> callbacks to ref_iterator_free(). However, the debug iterator still
> calls the wrapped iterator's release callback directly. This frees
> its backend-specific resources but leaks the iterator itself.
> 
> Call ref_iterator_free() instead so that both the resources and the
> wrapped iterator are freed.
> 
> Helped-by: Patrick Steinhardt <ps@pks.im>
> Signed-off-by: Onur Gündüz <ogunduz@gmail.com>

Thanks, this version looks ready to me now.

Patrick
