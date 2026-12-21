Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887887;
	b=f1lnhkQkA6TcGXtv5Loy9aYIlm8fnuRJtORYoOyHqCcsK8GRKTvOjXRLZ6SOJTxzEytd
	 jgDfy5YFCESvEuLgatEenAjaP6OEoJIO4BXEJtmcaxPK34mDaqux4fTKZu3W4Xo4k8J4l
	 cuGbwvs/xDN8bc6GPGTLMxRSN5YOZGcQQpmY8yAtm67vYtzKxJZE2WCvGKrUjF6yPiGId
	 +w5BeLdW4SR0S7XfzMFfv3XOLQX43S4tN/MMb1zoaQttqHbb4lyQIZ9itZ1hI6rrM06Ru
	 4g5LswdoiCL/9SFf/duaRwLnNtg/KgU8WCrkT3vhfB9FeQxKeFYplsZJM96/fskUpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=nT+zL+G3IHSB8XbnyiXaNGMd11ZepomGaPy0PHvSKGI=;
	b=l9bIADFAioJpXdInx9wbmTDubWlsYdxigxWbGWVd9EITLs5LZm/KAeFiWVy+D0y8lWWQ
	 5V12pZRfhgKXd5fDPfn55LP4GidcWYBe9K5nNXpqS9nukVhruZYQjvyzVx2SY/6SPRvsr
	 sFmR7Wk/1XZmJmhzth+8kTefj6fnGAX3TP4qdiJkVsuhpZ/WWYjmmGOWGXFr5vTwX8uIJ
	 epL5lsQVR6JS4l7mxqQ0GHyImpwGwCqjDKdg8HkE+BsHORQqI5ciTgeZNeixEHXXjXhGD
	 agImG0J1v2dtgIvRgeI5TUpoIhS4OBwzSxNH54FtG3NFzSioiDWr7gEAOH5TehBxIqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=C1557HRJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CSRHl6Y+;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1E1606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=C1557HRJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CSRHl6Y+
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 4FA6A7A00C9
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:18:06 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 16:18:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797887885; x=1797974285; bh=nT+zL+G3IH
	SB8XbnyiXaNGMd11ZepomGaPy0PHvSKGI=; b=C1557HRJ4o+lUIrRvnBD68Gpui
	TrBc3FBSSecN73zuTVXtA2g3ZcOodsG5vmWJ8xIpZ3nUdjtEhkT+90AQq9W+8xyJ
	6va8cAabFrMAAnItKz22hiVVeXdqTjQ3i6FxBLEikeCoDEUOe0DWxH2NaDgLDW6u
	oXaRmXNLILYOjFLP66CQYCAJiyfNTNL6XN11N5K2XbPoI50p+L2zV0qVzjVAZc1O
	saslo7moS+/fS/DqUs8W1z9mSglj29ufiGi0EX8AZLelrU2VK7u1/dDRaH6KKHVj
	N0rWu1HJV9619vGNTwen9vIj+hwPQVtb/qNP5+P+zXV/t8NIz80/Tgtfq2/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797887885; x=1797974285; bh=nT+zL+G3IHSB8XbnyiXaNGMd11ZepomGaPy
	0PHvSKGI=; b=CSRHl6Y+sRQY88UPcppu0CDsFuE4asYJlt8VauAZ7DLouD4MQka
	uGYjmcogaCdJgXYe5ULR53OyrxsDLZ7ZT19Jazc9HlWP+CrJ8H7fXdWjJhbURhsd
	1UFvt2odmjxmpRgE1mnZtUyT5fww8dPYL05OwzJa7fedqeYHgsZzXtqEOD+PfJMj
	uBH8eUt3ILxBlQgMU+UCZopMfJwzzcYGaInTg37vAXdrNgiMubiOlUx1ROgsrflT
	JJFb1HI0nYPTYPrbiX5gG8UqWpSrvIYJ5w0afVhMpFvdv30LjKwSLSgBUcwMVnB2
	OzoSw1nmwp8+UXjA0L9NSshliFmCaDfXJ5A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797887885; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NJ6nmEdBq0ZANCL5x+XhTpDx24K5Y5XVWhaaEyDLgehXMea
	KV6IXfMNufhUZn5s73En6kQCZH/vQej/FuworTZYph5oc73Y7yt0YNlFap3C0rL3
	cicDf6Nyt4GyIB72kCC95eo3qs289Upj+dUqyoEqChY8jpzwPcXMxXm9aATeai94
	BDrPX52f4YYBLbrT+Qe+Q5jDB/KGAESGNfKJiejcLSzgsdABuGfvAM0eIq46nhha
	XHDGHAZZLcOMLorCw4iPXKTk+IwxMpKQ+PryBZXGz80qeheGLy5bWtCh4gGyGH2q
	qdvcGfkJeJD3trmoAhKLuWLfdDx9VOLMElX2q0w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:fp3oyGIye/2DJZ+uGcwofJcZQFdYaf1492Mzz+HvrJ8=:potI52gBXLVxR5IzPctMPraDBtwXi5wtyv2lYckWWdo=;
X-ME-Sender: <xms:jZcpa4BeguhCnWUALDhL40H0ECterPkfBqk5Hsv9bwE0GQAIncJTUw>
    <xme:jZcpaxj9l6GmYv64l-pxC3xRisUK4SDhMZ3wY4LQe54me0EpmVBbCt_BbXBp-mbgF
    Ad33KFgqxwYCe6cbOCn4aUtFn2kUapByO2eeQRYjIZnK3pwNXbFbLo>
X-ME-Received: <xmr:jZcpawlhJOvZo5xXvufuNlIpTWdiLquqzHNBibuZDroicHASSAEirD7PgUez1dGuunO2VKqYf5pknTSBMtxh2ryeNqxXw49_og>
X-ME-Proxy-Cause: dmFkZTGafzLddKUXQcbuO2clshZZLDX1vSONAWNLWcp9Xci/gQRE6SWFkdL21fAn21sGv5
    Ym4BwSjhIlkpPOcTeuiALrOHBKAIC6piXabAMzezlyaHa8KTzkVK/DPUu7ew4yTYvDRg3R
    kpC/fZIzTEUow8iRC3AoGhLhNWhpOg1YFz0aeYPIFoPjCsMZM/MoGhkm6o/NiwK2aJ9eTX
    fsA2IfPLrUTVUpPNpuAZ5T+tgB8Hybc7huDcyyRK1hen7SVDph3la99Idu0iAxvte5EvLV
    CiVgJ9BwQt+AfO9w6OMjOVJ8j4HZpcN7V/EtuKPDhBKZDBHMQNknHNxyuJXlNZTZhrtCLX
    EjPGgFzdyI3eqj4LE5Pcot34nN8a/xEMixLjN5oNVmLyJE4aL6BDpu8aEKwlEMcQTV9YTy
    NLM8pDmH2PVjylpesNsx6jaTLCn7PFEbL4gfBPUFWQqtZurRU+n/S7Ct5z3sRrzEe9IInH
    ti2PA0I4k7BzsBCcL7pKmYBJxk3sSFRLMuLoeCWyrAOHo+I3qKil6pey5ynpOG4FSP49Vw
    RChtGwoaWMCwjz3qGxdK+DN8vgzFgIDQlLdm7rSIOSYRMUvu1fgpgKwJ4dl4W7WCrvwT6/
    71EpJrV9Etq3y8bXG3w6zEtCnxRGCe86APDD/j4632nftJFiiesNee4KOnkA
X-ME-Proxy: <xmx:jZcpa9p0F-mtI2-9o7zDOEk_HDNwPJqr3NZ1uIWNj0MxXSKYA0tU9A>
    <xmx:jZcpa5HSMcS_WNERLmL9q2ujEk7GsVibnwTRwVE0MZ3nyZ8BFkkaJw>
    <xmx:jZcpa5w7p3YAlbY6aSzx6sGgtnT4G1Y-5qFpvjYAclCMRl4o1UGdlA>
    <xmx:jZcpa-qcfYi7mCxpjy2E6SP87H1GbkXUfs-jZZ_mgShCsjkN8W-GTw>
    <xmx:jZcpa4jdDgf9nT2Lso6np8Z7Fi-RAfegfPR3jdIU5I6IzqJRc7jlwpvi>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 16:18:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Toon Claes <toon@iotcl.com>,  git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
In-Reply-To: <aykPLulGKJhs2usy@pks.im> (Patrick Steinhardt's message of "Mon,
	21 Dec 2026 12:36:14 +0100")
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
	<87wlp6ponz.fsf@dev.null.iotcl.com.invalid>
	<xmqq33rup7qe.fsf@gitster.g> <aykPLulGKJhs2usy@pks.im>
Date: Tue, 22 Dec 2026 06:18:03 +0900
Message-ID: <xmqqwlp28h9w.fsf@gitster.g>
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
Content-Type: text/plain

Patrick Steinhardt <ps@pks.im> writes:

>  Contributors would often benefit more from AI by using it to guide and
>  help them step by step towards producing a solution by themselves
>  rather than by asking for a full solution that they would then mostly
> +copy-paste. They can also use AI to help with debugging or reviewing
> +their own patch series before submitting them to the mailing list.

Good.
