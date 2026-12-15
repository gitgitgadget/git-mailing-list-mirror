Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300096;
	b=wfEsTxhpF81/E41tYKuvjbPDJOKUhouumDu0r7P7t3nSeFifbS5X9ZnNqmHjQlDk8RE1
	 YqA96R0eWEHnDIRyk19akIJL6xmRbZjdn1j5jmRHq76TToH0Wq0ejP7JMH8CGwfXLC3dF
	 7OlhHd857cNWFAL6Y9e9dMPQKw1+adHxk5EgOJhMQABJdB2c/afygOWgtUBn7jRdHVeDb
	 /uRDNqdAUU5SS0p8bneslTEvhFsMNr5TtQe6yP++AqKh00mk3gx2hygFsKtuoQpqNlZ6B
	 8Atn5F4SPwKxMvuOnsZ1uBtKi9TJikDMevTiCPA0hII/HitODc8b3DP1Nzts2c/DUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300096;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=gSc7/0erL6IXScSkfql4/fHueVQbdf27Gx+XeIopFN4=;
	b=bX0IzA564uPBfIa8IbZ8jnm6Ylt1VyWrn6biY6OeB0hgzzpaQ99hNft6l0mqO9HffPWa
	 m7NexKVXVyS9iHbIE/U76JH//Jgu+A6eGuL7MaQEh76UdgYQXGPJaRwfPRwUthlQf+tY+
	 iF0vomk2cO3UCgwzoghemW9rxQQ21Z+PCT1p5q2dNqRoa5RltBIS9t7Ufx00e2k1XHva8
	 CzK1rQuIiXCMAtE1D6IHAflMfqzZXb9jEnNQwLdFju7dtDvst2xQ5mC43RokxydE/eCZW
	 rgcyAdF+wGePbNUB/ZRYByQiMkD7BuUXqCyr6EKM8xYjkeyhbOC0iy7BN6OqiJzGYbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TCadVDB2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uYkNIQbv;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805D5606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 805D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TCadVDB2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uYkNIQbv
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BF6BB14000D4
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 21:01:34 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 21:01:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797300094; x=1797386494; bh=gSc7/0erL6
	IXScSkfql4/fHueVQbdf27Gx+XeIopFN4=; b=TCadVDB2bs13bODtV0a8y44rZ0
	Lhm/T8i4GTvR7z/qAz4KFId05GuAna0tg/+vtnatKlmFi2A46ZeKuPYk2Qx7D864
	cFgXtqxU6c/9lPAmYP3ZONSgQCNKYiVhX7dkZ0CzvbY3nyXHGnvvimylp2D0Qnvv
	+2U9aNSsuM65cP5x77i0vGYvgOqoXyPxJwl6YmRaI6DhT7E11t7Ws9K6HY9v/CUG
	tSv+mBmauElTyPkJGDisAgRt292J3YDIOClRKnSPtqngElu+Nv9re2aFiBQVGwZD
	ule1NjjFYJEdyuSOcKIyjScEYcAuyrO4q7Xq2mtCkpG2rBQK9w/Kcae7IVFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797300094; x=1797386494; bh=gSc7/0erL6IXScSkfql4/fHueVQbdf27Gx+
	XeIopFN4=; b=uYkNIQbvBmgeWXY1q3GZ0JCs8/8Mi4huZUajeWbX5pwjF05xyO9
	KtXxhXEUmz1CR0xJ32tMXxlcsKJfKfLD45590IFRHJBmqt5wAVhKIymFSE8TsYUa
	7+fUwTHS6MQLtERZgCWRBUptyP6BF0RDtSXhMBsxcm63LPKVDrLWHmkQsSULOkHE
	c2OwQZqAE0y7AkGyZ41wSzYsYmRQSSM3KCu+U7qiKkhm4/WKkVPftqtIzztGoi6y
	0+rgnRlsr+3k9/r/xwzWAX1t6OibGLDfiX/Mw319lmu6lClikF4iCg9Rdf1NaBPB
	LbaJaKNIXZvGNZ6wBmDrwbyxU/hvAEh9lww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797300094; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Cz8S3Jb2EXrVUWoa2mWOvOCqJ5J1hR2YCpKhtQ2gqTkrzi4
	u9ca6zjUiyLzDIFOuJZwrmANu6xRAiOZ49w0ikygeXD7I4RSHTTIB1e+xTi3HcUo
	W6E+Eka3lY50IZBVPlJtVrO0mvJ9LxfdsNBbwkJ2/oh2JF13zeqjHRCV3sJ8Gxi5
	eM4Z1YldMLH3u6AQ4/KM9PyoKGH2p/+zITFQAxmVX7RDVF3L+7SEZtLWKa9NvVxk
	3YromxRmZkzQ/2bgemq1A/0CLS/GcbneaqgIuXNNw4yVFos9HSKhVx7VnRmImQwS
	GZYWA09N6t3Iq2uC2VSLcGU9S1HRVMePiP8kBSg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:kjfyBHurHK9+VKH22UD9R7g4FjHR1epaheXVhe9lLJo=:ODsu7mQEmwnUKBX3MtsSib2EoQuKMZOTyOV0ZTrEVPg=;
X-ME-Sender: <xms:fp8ga1-RSlZZiNuSARGo3fVWkS_sdD-HB1AvrTaPMuPOXkJcEB7R5g>
    <xme:fp8gawsAHoXS0drKkSNf9yDoC5REcEXlybKBon44clAz8hWG6TtjGj4y_bN9dKbjl
    f1OrU3fUu_h-fQKXqXl3C46zO11lYGQTvC4UyHi0usXoTCbyfM5>
X-ME-Received: <xmr:fp8ga4D03aOoLLrx40oDiZ_F4ygWxVi8IF2UXC1EMAmRZHd_MFBae_-PXOv9MW5xFICdZkWBacBBczh8gQG_QuvrjGNROwWFLg>
X-ME-Proxy-Cause: dmFkZTGjgqXYT6sB+JFahESVBftCK8Aa/22k6sk3zwMYn9V5k7IsQByrqmNE3NUaO4fIQQ
    Xy1s7ox5rfA/pOc4RpVE0Sd4UX3t7jcNmgDE52B9mrbxskj4RWKsjFnyohO+CQe8kdwWC4
    y9459vPN8rECAm0XeFAyqhuJv42Fl597EFKdmoK0wHTcokh1C+00dwElBAtmCsDf2UJ08c
    dchn716r2eZhXApBvysU07dr57TE1zwcnQqsg9MYmUfVyTXmhcIU9jIApZl0YxyBXUfW8y
    +V1etfxuToR37EoEVUzODr610SFMbI0gyCcEr5644yhMYwvlNSLLh/n7uFdQiWSSUVxRke
    J0qsyRpIvzfM1oLLqApJb/K+IQZsy5Xgx/3/NFi2R8+x6l44WVjjJyVK8Mai7pbXdTI7lc
    AgRtqVvHU5mJSuZzmmKaHKsWj7VmlfsWju80TeyxyQUQwTRjaGgyiyNThMTkJEQhesq56s
    LqDYuhg05kgC3NdiNhK+UxWfCYH4us9cQRtXBoAkOs9piZ/lGvUQjJR1rPBDXwT8dVieWD
    oAYcpab65jblPSpunx28Ol8XPBytIswu80wB1GloGN+/wpYv9w82cu/7bI0k8tdpHwqMsT
    yt5VB+sqCn3TpUjW3DIsjzHS1MVa02srXBCvlJQSZSMRKaZRcY2/sW9B/lPg
X-ME-Proxy: <xmx:fp8ga4UoTG4yTxsPQZEeC5ljlbQzb9t_AmOorHsKlOoxVNQO54i_IQ>
    <xmx:fp8ga2D0scBsS_fK_oiC8iu9HtBhwbLLldvvI3C4uRiINnQyKC3jHA>
    <xmx:fp8ga7-aacSXvWywiMIfOGjV8cBlddn2inTKyrzYPAtEQGgnDJC3Xw>
    <xmx:fp8ga9GQ_VMwzCUYO3N-9S0YsF5JSKe1LVfF2RoYhdbXOrhGNyNT_w>
    <xmx:fp8ga0ATiIa_92gRVB00XIqsSuBxGVj4mXgFPVyAxW4Nbeo2zPwFeu4i>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:01:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 0/4] rm: stage .gitmodules removal on --cached
In-Reply-To: <pull.2365.git.1797243932.gitgitgadget@gmail.com> (Alessio
	Attilio via GitGitGadget's message of "Mon, 14 Dec 2026 10:25:28
	+0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 11:01:33 +0900
Message-ID: <xmqq4icf5mki.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Currently, 'git rm --cached ' removes the gitlink from the index but leaves
> '.gitmodules' untouched, because remove_path_from_gitmodules() modifies
> '.gitmodules' in the working tree.

That is an observation of what happens.  It is left unsaid what you
think about it, e.g., if you consider it a problem, and if so why it is
a problem and what you want to see happen instead.  What is the end-user
visible effect due to the current behaviour?  Would it hurt a further
invocation of that 'git submodule $what' command, and if so in what way?

There is a stray SP in 'git rm --cached ', by the way.

> This series adds remove_path_from_gitmodules_in_index() to rewrite the
> staged '.gitmodules' blob in the index without modifying the working tree
> file, wires it into 'git rm --cached', and updates git-rm(1) and the test
> suite accordingly.

The overall direction and patch split smell alright.  Updating the
.gitmodules blob directly in the index brings 'git rm --cached' in line
with 'git rm' without touching working-tree files.

But the implementation may still have holes.  I'll comment on individual
patches.

> Alessio Attilio (4):
>   t7610: use update-index instead of rm --cached for submodules
>   submodule: extract get_gitmodules_section_for_path() helper
>   submodule: add remove_path_from_gitmodules_in_index()
>   rm: stage .gitmodules removal on --cached
>
>  Documentation/git-rm.adoc |   3 +-
>  builtin/rm.c              |   9 +++-
>  submodule.c               | 111 ++++++++++++++++++++++++++++++++++----
>  submodule.h               |   2 +
>  t/t3600-rm.sh             |   9 +++-
>  t/t7610-mergetool.sh      |   8 +--
>  6 files changed, 124 insertions(+), 18 deletions(-)
>
>
> base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2365%2Faattilio%2Ffix%2Frm-cached-gitmodules-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2365/aattilio/fix/rm-cached-gitmodules-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2365
