Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628081;
	b=4LzRskyOyhRaclu0HAPUHXAko4scLdpoXuUAQU1RcVEcT5I7sZ4gqefM7y4v/1VhIjaY
	 uoDEkR4j2JWlUG0pHFy2eHmmYR2jk/eXWuoruW7abJ1AdadcZR1bF+Uv/pmTNdI9VYhlQ
	 TepL9BaclxD6lrqiSD8nxZ7hJWEu675PiTcx/QM+tJn6sDJxZ2JqUnE1ig/altRyp23Z3
	 X0dO6KYEh6jkBA6Wg9ppDQ1GYhf+Khzx0/Mb3BRF91rHoNbwWWU/i8wyzm7nY9hlbH/O5
	 T6h5gSy01t7ySAkpdWHVvwaabvNv8sXJyx58DyHR4cul9S4oGs/VUNtvLDD2zHY6zUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628081;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=klCB/SPfaJsv+FZ+VT1JdFZrWIChWGnyTZYFNVjMY5M=;
	b=2QIfQwERpZKE51GJzUHidpCksdAqUlQ/fmmJT0NhfNtAf4LLEDWtl/Dn06ZfB13Vm1Y3
	 wADxVKXMfZDdDzTMlijXAQtP0oVhNBny7fISyjja0v5hi7L0JKSCam5OTYpMKZsDtbWfI
	 QXeXrls2dEWYLgwvCSuTKfAul4oJQ6h8JQs6hifI1KDGRx3Xsb2rj1TTTVqkztpmyWZxw
	 IQXjbxsvYEe4ZBKrCWy86w6MKSIf66M0OO+k4yVGiVrJldHKYXuZfz+xCxLxGapFkKWW3
	 NqcrhWUBUlI+I21gho3Clv14YldvtApJvNeRZ8tXXoACXJ0Iyh/F7JAw1imzhEHRomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FyayN083;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q2TTAhUw;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2506606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2506606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FyayN083;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q2TTAhUw
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 5472B1D00115
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:21:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 02:21:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796628079; x=1796714479; bh=klCB/SPfaJ
	sv+FZ+VT1JdFZrWIChWGnyTZYFNVjMY5M=; b=FyayN083TSBWmmELNJYIPVyWSg
	tcsxCaxYqALwerzifshMf5slsZxMTUrKkS7U9BQEHpHBnP2ciNJfvRWHqcCYxJEz
	j8JnaczWLySMXH2XodzTB8kV1ZBhnw31e84BPhI16Ruhvhof/lnnsZGc/2rH3Rce
	ewxqaSVzF7UAxt6HLgrzNbhfRDvH3fmh6y/jNnL9zqcuq6lrCnGcfhNGk/OasBSH
	Dwe2RwtcmnAZ8TQpH5VWWTvd2xERLbBgJ5kqZs7aWMUlp3kdhxNb+XzwNweFwpb3
	ZOAjVUp4jqNpuv0xLUa3OOYP7Rt+xX4QX00iNXSG9e7oZSL+kLXvATl7P9KQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796628079; x=1796714479; bh=klCB/SPfaJsv+FZ+VT1JdFZrWIChWGnyTZY
	FNVjMY5M=; b=Q2TTAhUwNPXDb/7LfKj1UfNjPs5eq3oJGS3pUmWMbAkKXkn7i0P
	wX/t1uqRp57efmC98ZNXl0/rbewuHqlz0cygsnEBbx4Y4omUvvnhnp+R9bQWk5xY
	EpGKYZ6051bQ7mCEDVIK/hVjZYj4k3cS/D9iGKnn6N1QoFf1Awi3IwyzfuLDKoZG
	Lt6keqS5Px4I4YzGMp8J040/gOUG5sSVcsPPIfoCHVCnzOA7/YffyY2Y+GyQYY/c
	QnCdGmqhcVUTTPeqXUqFRgs0Q/knrLRk0cQ+dh77ngo1W7E8u0/TiMx+JaP3/7hA
	r91IMd+Zo7TJHihKW964zQWS/j+ceZ/8s4A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628079; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FspSlZ9uJQeDvhy5Q5hWY2NRojfBpECTtdyI2to+uDjNoP3
	pYJh7Ax5+BH3ibGFVPgp9V5hYbtrENI3wa/25zkZCeAqNEBLqPYNPU+dizikiA6n
	jbxFVcsFnHrG9TnKv/cFpgvgi9Jzp30FJa+Vfv6Oru3UH7Ml/FMIolche3saaVpc
	LNG6bNb0k6akPd98w19/3KwfIfbx2TtfIRF3pxVyw3HMYquTG2UKQLtxsURrtcgf
	BvU819FZKpmPUSm17Fb7YjygUN+jU4NV/C6+q2NXZPh2Dfqa56z5YaDMH+y46Hip
	c9qphpk2B8og0rs7OuABs08gQHUaVUL+kIxVEgQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rE9j9MRKjwFOO8RIfWNQ9potoYasmz/uFMAUauLshGY=:Xt5iFg0MRF0xALi3eA8MnUwwts0FhwZgFsTYoY6jKkQ=;
X-ME-Sender: <xms:b14Wa02Du3McFbSb5JYgcAeBRDsBMihuVAWDqwfKD6nWkXYuQOSp_A>
    <xme:b14Wa2gNnEFq9jyG037nxlxnLmnvNgc1EImwR7ft25n9_qu_ccXjqcoaKM2ho-fXY
    nwjPxif6PgLGOAFZzwGadSyPDGKzJggt2McFFOfyV30ZmO6VACV_aE>
X-ME-Received: <xmr:b14Wa6Qt2-ONo-l39OY7xDua389dvhwDuerV79njOqhV2wBUKOAI_0UpNvcAj5wlTVEADtQ>
X-ME-Proxy-Cause: dmFkZTG0ox4x3YKZtdyHzO/M9yhI1nOkgSMHO6yaR9D563crNx/bzHh1vKJ1MUXg6j15d2
    njazcyKCF7sdIbR6J0bXs34KCks2DvVOPGctSDNLST12wI2M5uIcHc9Hs0cfJJehwc6lGC
    2UVXt0/v/+sTLzEC3gFJBtlf7fz+ZbaJH8FMgPIM3KuontIlxJsHcQmz4m+Q56D3pVdCgO
    CfNY1LhzqmfUvHT0jfuWiXB87RjFpceIg/UBBcE5QbVqDN9Z0I0Udn6J3xOOoh/n59mO1C
    wAxVLLPMBUzmbmSZ6oURDZj1IsY2XtZDdCsPNM8ogHX/KeQxZhBbr1AUA0j4Q7z/iK0VSM
    Ibc5dduwTNb1n748n2vI/F4uuC0J7UAfFOFpH4qzIsr9Z4Zyw9ZaDH2+1wO6QhnbR5JQPw
    iKJSkHiXjNU4VVy/UJFrgZlGPUpr7VfqZeLqDNCE9l7a/Mol0uaoMirGKhVC2CA0iUCW8j
    uxajyPEoNnrYSCAo06AbrCXz4j/nqKpPizW2fqa8QmlJIqRbV8IJVvGgg2fSBChUCT6Xqv
    hhBsNNDG0Jh/oyYxPxr+OhmbuMso1dn0RFmJxg/UHRDoesolP9ESgj6NVCwOmgU1MVbzHt
    vNlL8P7ppf84qn67oiaA2mpN2o4S0Zp+UC2jkpyci7K8V8jNzNI6siWvyglw
X-ME-Proxy: <xmx:b14Wa3hKTiOpNvR0xHgnCL4Y10ibxGMKNtx2gyu6lCbWupwF25ISCA>
    <xmx:b14Wa64AP4Be10titzT30pTWlDx3PTtJN_OmhqH8DznrKQXUJzpDyg>
    <xmx:b14Wa0AfacSxa0OdRUYR4U1gJO8xblo2PSjvJs1s55UpHuH_HFxDXQ>
    <xmx:b14WaxbYqM-6VTsYmagq0D1ktRfr1hjTfADHH3gZvBXI6tKmIW6Mhg>
    <xmx:b14Wa6iJ8WsuBk0AhLdufjEAH0B8EOM0VEDIpnXuSgLgvZ6By66IHyDD>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:21:19 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f0b1eef2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:21:18 +0000 (UTC)
Date: Mon, 7 Dec 2026 08:21:14 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Aman Ganapathy <amanganapathy@gmail.com>, git@vger.kernel.org
Subject: Re: [PATCH] mktree, bisect, remote: load the default config
Message-ID: <axZeantrke0miwF5@pks.im>
References: <20261204225641.12294-1-amanganapathy@gmail.com>
 <xmqqwlpmf1ti.fsf@gitster.g>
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
In-Reply-To: <xmqqwlpmf1ti.fsf@gitster.g>

On Mon, Dec 07, 2026 at 08:04:41AM +0900, Junio C Hamano wrote:
> Aman Ganapathy <amanganapathy@gmail.com> writes:
> 
> > When core.fsync is set, the expected result is that whatever components
> > it lists get synced to disk, no matter which command writes them.
> > Implementation wise, core.fsync is only parsed when a command loads the
> > default config with git_default_config(). "git mktree", "git bisect"
> > and "git remote" never do this, so they keep the built-in default,
> > which doesn't sync loose objects or refs. What this means is that even
> > with core.fsync=all, mktree doesn't sync the tree it writes, and bisect
> > and "remote rename" don't sync the refs they write.
> >
> > mktree is where this hurts the most. A script that builds a commit with
> > hash-object, mktree, commit-tree and update-ref would expect all of it
> > to be synced, but the tree isn't. On XFS and ext4, a crash shortly
> > after can leave the branch pointing at a commit whose tree is an empty
> > file, and "git status" then fails with "loose object ... is corrupt".
> >
> > Fix this by loading the default config in all three, like 29c83fc23f
> > (interpret-trailers: load default config, 2019-06-19) did.
> 
> Hmph, I wonder where one-day difference came from.
> 
>     $ git log -1 --pretty=reference 29c83fc23f
>     29c83fc23f (interpret-trailers: load default config, 2019-06-18)
> 
> Is it timezone dependent or something?

My best guess: it's from an LLM that just generated some garbage.

> > These were the only three I found, but I only traced a dozen or so
> > commands, so there could be others. I can also split this into one
> > patch per command if that's preferred!
> 
> Since all three commands share the exact same root cause and fix,
> keeping them in a single patch is fine.  While checking other built-ins
> that write objects or refs, I noticed that there are two more that do
> not load git_default_config().
> 
>  - cmd_replay() in builtin/replay.c
>  - cmd_reflog_write() in builtin/reflog.c
> 
> There is no need to expand this patch to cover them, just mentioning it
> for completeness.  It is OK to leave them for others to fix.  Even more
> challenging #leftoverbits would be to find others, not necessarily
> limited to the ones that touches refs.  Any command that works in a
> repository, unless there is a strong reason not to, should at least read
> the default set of configuration variables and that is the point of
> git_default_config callback.

Yes, agreed. I mention this in my parallel response, but I wonder
whether it might even make sense to unconditionally read the Git default
config. Or at least introduce a central mechanism somewhere that can
verify whether we read the default config and, if not, bug out.

Anyway, nothing that needs to be done as part of this patch here, of
course.

Patrick
