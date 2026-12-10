Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915492;
	b=HL4DoPUOPDXbVPU3N+SJ8WJ2o2sEewq77W36JC23zizWqT06mv6fQxy21w2SuJ3exMr0
	 8dwFdf2W76m5YtXwqLhK9EiM0c3KhFJq01P5HguWyn6BFZngDkDh4Ur6s3CJy+jLn93f2
	 t5rqXWdF0Ba5RtIJDD6JTF5BsHT3w2ytMSA/3Q8HUbm2SahX/UfA4feiQLDTXlZSOHPGJ
	 v9/xZX9sp4dTw5DbqJrHDJezcDGyzqC+wlKU5XvrdBJqRQ1o8mV41MDUBsg6oXWFx1oi/
	 RC2mHFGnuvHx08G/cSQLcbovjttpBqGOxAf1L+IR9R+uJqgUg7bx6o+SY3qrEtvLMBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915492;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SeEdMkDgYYOhAzT4Gw93wt19XeDYsmRuEMkNw0ADohw=;
	b=i+lw+UNglnalxPAnURkK/69MeobDKJAOznFZx4OcVL6ilK+SCXt3trDmFJwq9hqV9M6/
	 uj02jcLlvXPdPZvVCMyIJyTl+Uz62Ghh+vMIkMTsrM2W8CNT/cMrO55eDUg1spKAiFIA0
	 OThEoRrM+VPCbGTcEO08LEfTZvxx7ca6hFDMUdFsAi6b9rP6U6SUm8L19gogEBLdWKgsa
	 y71p3Jkb/HlyhCJ+BpGw3wPhlDkS8/fLhN3iXcXvTFqHfdf12h3CXVJim0TbfpgFWPH5y
	 hE5n6GL0NH4SbLaaxGPd6YPXzlvlkX2q9+CuOy82y4Iqfn1v0yslryoNb/1hb8y7zeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=TcfyFdgw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ocFR3IBI;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02DA606A336
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 15:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F02DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=TcfyFdgw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ocFR3IBI
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 16D8B140006B
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:11:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 10:11:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796915491; x=1797001891; bh=SeEdMkDgYY
	OhAzT4Gw93wt19XeDYsmRuEMkNw0ADohw=; b=TcfyFdgwRlWHTK3GFcLIWctFcL
	jO0BZncljzKF/XnowparbYBgurHYwqz++CgqvohrikcgKd8MhmPxL88pHMlwFYFp
	b98gaJQWX//Edu33xWSHYwMOUAfaGHbdsZiLoS8BCYlR5ajmWEOPdnnk6O2e2dXf
	UD50BsIfYf5w3RaL72/eGUdKOCi8eJUE00vjmYQLsmkdEAiVkNQuBwd8+vtp+eaK
	p0w93+OtdtJ7ZejjzvFzeo5Yb05kxr+rDazfl1XhV6XdG8XMfYNTxQF4Dx2dNh3+
	T4MVAUoagqyQvb8lS6YpL2YjuLVquYK8kdsxEQa82Lc4Fe0P1WXi0j6plFDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796915491; x=1797001891; bh=SeEdMkDgYYOhAzT4Gw93wt19XeDYsmRuEMk
	Nw0ADohw=; b=ocFR3IBIbOcpcyJY5POgZZzorHn6SyDjzqE9ilDdfRx/Fw5dEiC
	/7IOWMbjYNbeGx3BwEm0NuAIa6kfLGc5K366ra85e1/v5yKE0ZFdteeTGMy1QS6j
	z0oHODAJc5Trk2WEOT7dLy18bPtAOULkja7+6Loyp5ImwhcRkMcXtx/vphO1K3jz
	cQtbVlyYIu9RV/EAD7ODwY923JJ5MHRAoN1SGb1ZqRYgn5CWvW1/81/2KsVBxXfF
	/8sd+uKENXUhCJTKbOHetAyAU9fsX653ZX/GkJflWiLGNBsxD+iR8f3FkLDpnWU1
	sH0yVIJSYZLllwdcOW6ElJkUdI4sDtxZ3mQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796915491; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pwdosiSbOeVAOw/fy0Bg3BAg/V1+7agLOMBBXjA5zUxmQ/L
	OSODJ4vDW2qkwuktBbfop4YCKAe9MgV4SKyODfSi9FWszGd9MWHOifNJGP7aZQbQ
	5F6SO1VriPJ6IqpMxmx/nycRFWPbxGnOXvuJzfqCx3J5K4yRtXXPImRaEHEs/mu8
	iYqbYkqLBEjcvoPY6jCBzz4K7/DjcMKDjLTbppLsjatyvjBGOvD+SkJk+luEYI1a
	Pv3gsyMM78kcA/KFdFvi0PieUBbQExOKQ1nvn9A1Jg022SdryL/Jpj5C3qNQjViP
	rUXsvStZfi2aySeRK7AMbf1nHIP8WnFJy9zjFIw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:R0Ce7mmTbt8tU5Gx+L1z1wp6lMEF4im+y9fCQksbilw=:oTXqrD2wyDks+xIkDBTdbqIhovLOfj75Fja9Mh7U8gQ=;
X-ME-Sender: <xms:IsEaa1G_fKocuvHeO8h3nQytGOXkRkaitJSQsi8wnwsqKpy32g6pxg>
    <xme:IsEaa-B8HT-cToPghNs3-IoKO7iu-El6pjK5S_usEdgpIes2W_dDjU5MI6w_5PUC8
    Fb1ud54LSpF_05cuE06iKxj99nhE33NpDXIpOcr4Y4Symi0LbZ76qo>
X-ME-Received: <xmr:IsEaaw_GAgXXbIAgrGYxLUnPTFXw7qQt2Ndym3fQl606zMV8h3nwJB-FUn1Tl3aB20wZfA>
X-ME-Proxy-Cause: dmFkZTEMrYGuYu/u4CsyFdM/1o0LKzACUAQk+FxeAt6vNGxahbGzXKcf4kqhyE70zHTYwe
    MNxxq1avvPT037p6GJDDoSXMTgs9UTJKGhDZ/pjFXoDQOpoI0RlCICTFTy/esAPIlkw6N9
    Esb/ZghhwoBq7Yoqu+2jBdInhMQiyQ4+S9WamGcbKWAfrLwbxfsYgV/RRVQSWc5eD/HUfh
    eOmww4zBsEVBBJUzEDhgaRqXGOPFBgtpGh7CSfeswXMt9ODjreRxf+UhPXbjqzKPICW5t8
    JkJ9qLHb+aHirZypUFZ9/AX/XoSZthLEHz776W/igfuDeuTv0cYm29LH2q3OMiVRWxIcB1
    FILiav9pON8JmF1s52ifc8iQGobGtSSS+tNctc7NCknFrSFDz959rQpJQmUNWIf97gLPHh
    u4iu4rlBy5oIIWzKmObAuaw3RDJ0pK8PR086YV9YcTe/ChDNzO+iSftxHR0zIJqO0Hce1M
    hhUyN7oA3X4mG87S4vxehXMuX87FkqO3VrMYDzPZRLyfKh24R9yyCg9ALPIikkajj7uv9a
    LB20M1uMxTtBbCILUBe7TCtGJyifSLdAYZmuwQp+gtrE75ey5eETe5TlTJze+k5I5395wp
    xARAcSyC4itH9dXe3gVkvNHt5V9U45QAO8uGwfYkj1Uj9ci/Regv6sQcybDQ
X-ME-Proxy: <xmx:IsEaayA-4Rur3XffRJHFeMKqNO4eE-LW3u9L6LKY2Ng90xEghk3Oaw>
    <xmx:IsEaa9QCrqjPNUK1uTAcY-8Kmj2Z8NaeOWpVSLzli2LFt4r6K9hYzg>
    <xmx:IsEaaxvLQSuLq6zcBWVcVam0HCPxcDj7p5ODG3WJNj9PNFlP6swqEA>
    <xmx:IsEaax0zajzPhDLRpMrGibbVWhsLTg6lpwXdqSmHXsZKICdmvc3UXQ>
    <xmx:I8Eaa-zbuCLlb0MXeHmsFx2uwMJkJt97IB84QlcUnqqKuVpXxxmpIt3Y>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 10:11:29 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 01f5f2e6 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 15:11:27 +0000 (UTC)
Date: Thu, 10 Dec 2026 16:11:21 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Matt Hunter <m@lfurio.us>, Mike Beaton <mjsbeaton@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [PATCH v4] dir: ignore CRLF-empty and space-only lines in
 pattern files
Message-ID: <axrBGbf8BKgLRrc4@pks.im>
References: <20261106182945.1316297-1-aniketgupta3001@gmail.com>
 <20261129060057.74590-1-aniketgupta3001@gmail.com>
 <20261201080040.47247-1-aniketgupta3001@gmail.com>
 <20261208104229.13217-1-aniketgupta3001@gmail.com>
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
In-Reply-To: <20261208104229.13217-1-aniketgupta3001@gmail.com>

On Tue, Dec 08, 2026 at 04:12:29PM +0530, Aniket Gupta wrote:
> While reading a pattern file like .gitignore, we skip empty lines.
> However, a two byte "\r\n" line in a file with CRLF line endings, or a
> line that holds only spaces, does not look empty yet when we check for
> that. The '\r' and the trailing spaces are only removed afterwards,
> which leaves an empty string that we then pass to add_pattern() as a
> pattern of zero length.
> 
> A pattern like this matches a path argument that ends in a slash since
> its basename is empty. Thus, "git check-ignore foo/" reports an
> untracked foo/ as ignored and, with "-v", names that line as the reason,
> while "git check-ignore foo" does not.
> 
> In a cone-mode sparse-checkout file, such a line makes git warn
> "unrecognized pattern: ''" and "disabling cone pattern matching". The
> sparse index then has to be expanded to a full index, which is slow.
> 
> "git status" and "git add" are not affected by this because the
> directory walk checks a directory before it appends the trailing slash.
> 
> We can skip the line when it is empty after the '\r' and the trailing
> spaces get removed. This matches gitignore(5), where trailing spaces are
> ignored unless they are quoted with backslash, so a file name made of
> spaces can still be matched by quoting the spaces. Let's also mention in
> gitignore(5) that a line of only spaces matches no files, like a blank
> line.

Thanks, this message reads a lot better to me.

> diff --git a/Documentation/gitignore.adoc b/Documentation/gitignore.adoc
> index 7979e50f18..7b5f2ec38a 100644
> --- a/Documentation/gitignore.adoc
> +++ b/Documentation/gitignore.adoc
> @@ -69,8 +69,8 @@ use patterns from the sources specified above.
>  PATTERN FORMAT
>  --------------
>  
> - - A blank line matches no files, so it can serve as a separator
> -   for readability.
> + - A blank line or a line that consists of spaces only matches no
> +   files, so it can serve as a separator for readability.

Good, spelling this out should hopefully help users understand it
better. We could've also pointed out that this can be worked around by
escaping, but I think the current version is good enough.

Thanks!

Patrick
