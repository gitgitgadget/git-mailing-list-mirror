Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112937;
	b=qEju88XnL9IpO71OP3lk3DSC7nNG3gyjSks0Gwcm5yPXZzKa1txv0eHhWBpmwHGzHhbX
	 p9ZlTp5wmP7FtcwhTQeZw4UGY8vwXM734xGBuCs2aF9RAwvJsEjTwCmwdRQhwMwHnt10P
	 Yi9SoLou5rUYCRANrhvJF0tLAHCIyu7zSHrFoy6EMczT6O1b1aZF8htHt3qDUdlksOfbj
	 x/nOxQWx2Un+6lrO3Pl2N/zJbqXKcVX4x0gk4stELvvNNzPNtnGL2KSWCoZYPkV12ncK6
	 BrhDbO+wL5joj2EQ74dJo476DeliJI47pJODZuMJd1jtLOyFpiM9P3OI+GB+6/x52nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112937;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3s1MHAtl7tOhHNVqjuVSandTqcP+Ft1enqVlq6hLcWg=;
	b=iZuQtZSJy1cHDZpGjN7wyBr47S03BmuUGjAtepyVs4tvUoHvPcCHg9XpvwNA/DFGU/xn
	 H8y4RQBLlZJWPn5srMJKYoxw9alRPhaiY+HMSSBHb0ifRBgpWdVycsvjd5mZx6UoWrD18
	 2MESkCl03TqvXvzHGlbxUah6UPGcGAFFyUi3aYK2l6qQHJFhQHWFawp/rMwKVb1NlzwiF
	 tSKcBOlbCRahUW9OjUkDWOZk2+P2H4Q34dVSwCmInCgtvTU8B/PQivUNQ0buXx4OWKXVI
	 4RDI1h5Ux4OmCSIg4Bvcl8gINretYmDnFgA9fsDLrArFMse/kzQ1v+BJyR1VcAsC9sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=s6LuZsjq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=q0dtz3hW;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEA7606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 08:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEA7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=s6LuZsjq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=q0dtz3hW
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E27BB7A0586
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 03:15:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 03:15:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796112935; x=1796199335; bh=3s1MHAtl7t
	OhHNVqjuVSandTqcP+Ft1enqVlq6hLcWg=; b=s6LuZsjqVJxtpwXGEeR6/h0z2F
	zNDGWMdzAdAhENqkGJNOYZNBavwxTL+vJS7FnkwqVPH32UXFOaPLIvxB/gUdK12D
	HhEzPMAgQfeF1tkvDg9NtHl2gWROsfYop6y0cpyqYf4yH9yDSr+hrFhAD2y+XxCp
	iolJtbSX6AnxXhdhFyuiMucyW4wojVIYNuggwtIbo4NVx5BVuyjCOr+8sUI9Zr0A
	+U+hj4eYAimL8TiMoLJsWoPf9T92BZLeIl+CRLxi6mBp/iGQKRm10ZQX8lRd8QHY
	AasrY0piUGTABcsy7DcYKUoKQaMA0JwXC898Cxls51zAidgdsbRRSma8ssnQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796112935; x=1796199335; bh=3s1MHAtl7tOhHNVqjuVSandTqcP+Ft1enqV
	lq6hLcWg=; b=q0dtz3hWLVMYHZAW+38sSjDJIKBSXnHq7wdJGxxqAs6J1/F2hAh
	C41veiyvvgr32ryQUVg+2cMZavm3Uqb/usZ5IOatkrqEh92z48wQK1xrkncLXXhU
	6mXai2U6a3EwuJFX49eABDGrLC3yJPhTC4RhW80LtP+1Ca6ONc82cedd34LakHq2
	Ej1wUiWglf1vJxMDy950gqMHrFC4RerKN/hTePOABIAax2m8Sw3T7l9qDUyE3gr5
	ShZdoF3OvydH47Kgcnz4ybHn133FTm+6g+S0cuBvy2TWqyQVyrbavVCqTOSZzIe3
	j4e4zjeaOyRk3OHHBrujvaq0D5PacU+Hutg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796112935; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:xJAauBWeAF0CyPFhN37RGLd/3gbxNjj+kWFNyz9EhSKhxt9
	MTV5dVm2Pu7FXzY8M4gunkdBqfM7hK4vwLZRxMgvwWa+VzMhs1SSsQ55CLP+J4Wi
	BFX+fgOgjUcJ44GS8El1yyLEy6hgxs7WRsCRGhpH4dYar7Ldobnn46vcKpeybyWu
	pEgvoS1CUskNiDJMHl6V1wj5fwhRibY8J4tUL6UZr/neJYEclrZwAv0hBp8O0IAk
	JG1qCX0usUG2zPvsI+bKGdsjovPt00LGAqFenBuY4FA1yk94qfp3actSRGBfizPO
	PEEg8Da8fG5stWHMiWYZGwnMrKnBwgcg4kpnZXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oxDPGWmDqmd6ooMbxZwe4dk9EXWEjUjcCEitQ6hmRIE=:RfTVeIUM+fJmJpPdHmWy5I307RKbcpuWXGVo2jbm3is=;
X-ME-Sender: <xms:J4IOa_6XWEHThOFvkz0CLvEUNmKQZTuaJ1noefBo2QhZiIEHEDdwNA>
    <xme:J4IOa7zRm-g_A42xzlHzsrXD8gljELgyljnhTZfq1SH3vqTQ6Jotwo7SRQFQ6YEev
    EfpLhdk2L-i9eEAnBvbhuZciHpl69TokCoR-Yoo1MfhMDo_GL6kOg>
X-ME-Received: <xmr:J4IOa-zHKQ1_OHpZsizrhfEXhd2C_0xYGr2cr1lLXq4Tmdj3GfUtQU7tnhPrlelxs4Ffog>
X-ME-Proxy-Cause: dmFkZTGHOpSnPhwSk9APDYF+xetTL6lPpIKqVRFDfxcgrhAW6nuH56xrpYcf5oImr/U1Vb
    RcUp7VocPAHWIlv0LwV6+0H00OoX8RE1Cn4g68QMLH8vZki30gTcLSxq7FY3wRwdIsMeSe
    94AfRLiPi418GMUcfCimJKEN/W5LFnUyiEtcLLpE5dr4hcGYbMF4xOLTXS7w7tyV4kG8ZN
    MSb2r0wq5MJq+1nR0TQFpkJPR6rPTRJJfgUhU13WLgOyd6P7khUJBI13R39VkhDzw8szPb
    sUqk4i6rfvHY5+sV5cRjlZ1qoDlJ2hKvxPrDa3oxgXdggWO5Q/wIsxm87KYM/thTcVvqVB
    qDcKMWBv96gfQsDUKh0PmlbMxTd7a2m8rgAawQkAgTe/u6mTdu+KPavlOO6IhGTInmD0ca
    IVMzn70NF8yRfI3lP2ErV8lb38DaWXApTmC0HFDqgkIB0h/x3ifZIJVzJ/Ip4KMsA4Tusw
    BBaV/COIQZRaAWtkQQyM8laJ4bNLQGLWyD9SfZZUCFsjJQRckxSjJONeHq9+bFIiEg376x
    clKLXLTCOkvZ47ZsSkZUC4HCmTLXWGgzzxms7w63zaBH6wQqL3sGkMMHIAekiyMC+8vPWJ
    A5+3TU4QJQxI7g9KjVmTt+G9EiH1D/V1h//Mm70PA0+UEvTI5YavuzgU9yLw
X-ME-Proxy: <xmx:J4IOa7xRmZ_chhomlDW-d5a223jL8vxuCvoSEqKaC_MHz_EViAcB3Q>
    <xmx:J4IOawZyHEor4wu3DdctaNeN6tlUJeRgs4WSSkbsesSut1BfGgcnKA>
    <xmx:J4IOa0VKEnLJWgyZa2WC6kDRtpGhnMz8xU9fRASbE6d7J6TZBbM8lQ>
    <xmx:J4IOa2jlWKR8ZpXrHP-CJZxMylMl2iqbXJXAV5ojCIlG-5sH0oxMbw>
    <xmx:J4IOa5n1vswqFuu_mrTPpu2Cm-sbGx62X9hYhCB1gP1OphxEMX_lJw_T>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 03:15:34 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 55df03b3 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 08:15:33 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:15:29 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Adrian Ratiu <adrian.ratiu@collabora.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 3/4] object-file-convert: match tree, parent and
 mergetag headers by key
Message-ID: <aw6CIb_2kc_f2vAP@pks.im>
References: <cover.1794932695.git.adrian.ratiu@collabora.com>
 <cover.1795455594.git.adrian.ratiu@collabora.com>
 <ed6dcdd93dde4294ad940e501b52f44b43d41be9.1795455594.git.adrian.ratiu@collabora.com>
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
In-Reply-To: <ed6dcdd93dde4294ad940e501b52f44b43d41be9.1795455594.git.adrian.ratiu@collabora.com>

On Mon, Nov 30, 2026 at 03:43:24PM +0200, Adrian Ratiu wrote:
> convert_commit_object() only enters the "tree ", "parent " and
> "mergetag " cases when something follows the space.
> 
> A line like "parent \n" falls through to the final "else", which
> rejects any line it does not know.
> 
> The next commit makes that "else" copy unknown lines unchanged. Then
> "parent \n" would be copied into the compat object instead of being
> rejected. Worse, a "mergetag " line whose tag starts on the next line
> would be copied together with the unconverted object ID in that tag.
> 
> Use "<=" instead of "<", so that these lines enter their own case and
> are rejected there.
> 
> An empty "tree " or "parent " fails the length check before
> parse_oid_hex_algop() is reached. An empty "mergetag " leaves a tag
> that doesn't start with "object ", which convert_tag_object() rejects.
> 
> This doesn't change behaviour: these lines are rejected as before,
> only now with an error saying why, e.g. "bad parent in commit".

This almost feels like we could've added some tests to verify the new
behaviour. But on the other hand, I'm not sure it's worth it to verify
that we have a slightly different error message now *shrug*

On the other hand, the mergetag change sounds like a potential
regression that could have been introduced by the next patch. So maybe
we should at least add a test for that particular part?

Patrick
