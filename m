Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916120;
	b=EOz70czSxJ3otNOLoMZAC9iY/xX+8ObCEO+dN51XYCwD0fTOjS0v7gnGffU/UMwOLSIH
	 +6RXzfRskam6d5m828HcR3PTwCZh1BygUO6qIUPsD8Eqnh+n43wEXpssvkHdiLhdexwqs
	 7DpGTHQ1/eBdnnvIJv2oyFnLAUSm2FN5AKTFwE7mRmXihoNOMNlQei9UuvrSv9GL8nSQT
	 ekGNFNkGFJ72MulcVfFbCL34nLOSA/1HUR0aomnzSuIvK/RHEGhl3iajXuo+Myks7U4GB
	 bT8ltOFuby1RPjmqxd0mRAQdRVjASBbiPGrwIMaQyG5E6zpFFzCJq67ALd90wfIUTtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916120;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TeRyAkRODi7PesXv1/qKNr+zjxkXJJzEFmVHbU6Dz5c=;
	b=wj7fLj5eg3tOw+3nFae3uFe1VR/9Y9aDwX7ri0JZit3xdrilcEgSmNCrdqnq2nWYLk+2
	 pY0uoAmvwpROiTH6Ez51pPNg8RB7MdQmpsuxR3RHbjg676V7Bf11C2VJ8gTXxkXvUDfdv
	 YbWq82m5V2n52KB3fMbLEY/DE/Fm1pHqjo1RmcFePsZGUckTtdM/mRhweW+Oj+PvyuUqf
	 QSuf1XR4pXY/lvO14HMCkdSK2XLblAT3BSIPxZauTSEFtCWs3V3AKpyb87/AVuqioJoIn
	 iHvyimgbwUeJ85aDfz23UeSgRVqBPB2VZuL6xkxXJ4X2TjAI/8CeMshN5SuOpr4llww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GFNnE3jK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Wj9mJz5m;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E0E606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 15:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E0E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GFNnE3jK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Wj9mJz5m
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4E8F414001AE
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:21:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 10:21:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796916119; x=1797002519; bh=TeRyAkRODi
	7PesXv1/qKNr+zjxkXJJzEFmVHbU6Dz5c=; b=GFNnE3jKuvgKy7CgGDWtrupIXS
	XtDVwfCfcw9kCXTOpdzGmJfl1ytBTXGh8ket5x5jDHWJJZinGMAOj/xGn+YOjYgA
	EAVu+ZGR19pPl6isPy+z+fL5xXgsO0fzxk879ghv3qIQAMuKPoTSJ2DNYcSXH/Gp
	EofYjkSDxxAquoqk0QYBxe4eV4/6JWn0s7UCr3mP4sQiZoa5uapZ8HLLQDQYXvZd
	uDBRonl/8nejI3hPhq4JNV+6x6uOdieicF9MReEmxolV3d64QGDwUl2torqIgenl
	AuAQmNhzzK1Z2O5w9p+22qyOWBvywPzF8QJDgGlAqpD4CsTdAgoNNCABIFjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796916119; x=1797002519; bh=TeRyAkRODi7PesXv1/qKNr+zjxkXJJzEFmV
	HbU6Dz5c=; b=Wj9mJz5mPVSAqgszZg/0Zi/IyoVVOstkQakIPwN4MCEmjzEMB6u
	8WzrqQlR83Y3kJVAQK/9jwek0Ad1BdGwuh5dPQ/0CdeT7XNh2dXg2Oc4Le6m1lAD
	B7+y1fkDuGjNUBsYiDh8Kg5Y7V9edwS45/wPYj6q4TyJ3pNq9EU3bxU/rXUTpW92
	/A9o899pIu1a1jP2Xl2AA1XWIq/G5mcejFRWPAchyPX28FI7TAdV0y6WbRyXFLbj
	urKeFLewqdnG0ORZisfgwy6at5Udolwno51IN4yb7xB26h81ugGqWrl+zTLbtDEa
	8w1DZx0VuH1qVz7IvjniKc+FSi1j3DT8gAA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796916119; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pXGY6Mi8jhlWHxyXdQ9n/3SBU8l3s+voF629512WxE6224x
	MaYh/SJpCL2/A8gkNq0FjiI4CjeqgMZSDjbBtb0CAoGBxeI/OB9rFw8Vdk+UdU/N
	Mme6FlgkkDxiJtKFA/M7nsJ/PhGHpWELZOw6ON50PYzf+yf0tvbRLQCUCE5yXTEP
	OPjRVS7k76QL01BY4Lm+T/f+ikI49UYDhwOcYfUrFYGA0PNxcb5rFvRxhj9VNbSf
	Uo3dP5mPMQOE6Q/tepgC5N/s6jdXBrsY6IQ3YZM3X4kdfoEFounuVfwqACeMb5Uc
	foIPyLLz8aR2Jh+a5uF+xocOKnddkSnsPLf+Yhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yr9em7ci67QJQK5VV50mAJJt3PqOcYhvB0NNeqSr4sE=:Vsw1ph13ugRH6hG2sr/Vf4/d1xmEvWS5BPRS+SAQ8FI=;
X-ME-Sender: <xms:l8Maa06vZI2oCNZxzNZS87AEx-KyL8jL7lonSa_6QwjfxuPOM__WVQ>
    <xme:l8MaaxZLWYxjxq3oHtTMKpFNLOocHISPnG0C2KhglOoyVLYWuA5A2BAZdvXqc-imE
    4Srb-0cGAmE_6knshnUEnlwm0Ogw8dyDPyHsBw2jL0nfZ51ocFyuEw>
X-ME-Received: <xmr:l8Maa57mY827g3c2WOnPMePhfj-oxfoqrmvWLj7jJj2bm7CYQ43eMM2G6AS75D9I6hgEbA>
X-ME-Proxy-Cause: dmFkZTF8h6mO7T4s6FSyRKtZQ4wVbcgRVhQTv4/vV/kjFR3OC0FiTukDHJKKzS6lyZY55D
    AMJxOYj4L9MbwQgqi/ch5SrzkwnAoOOqQS1qZuL6Ygy1tj+b8i8r8sFPOXBf9XFMAIcGog
    AgoCm4VMHhCKNuaLznSfXDvhT7a7ra5CIxDDt2bf2snNhWdMW6niUxHKOcJLpSfzI55LJN
    BB74I4IKoufTbyZ7PZObEzOrHardXmghNK8LlkHFcv8FniiFciY3u7gdL09fCkvVe0W4fP
    8RV/PPe17Ze8vswwuf6OrTZuK+Q0sI1/yysMqNxjjy3d5jX357ezq064x4E3Bxr0AwhTtM
    kD8WgFJKp7LbJz3/HkOFtec4KjBM15KWS/xuQFcb//GKNMKmY7HVIOkRfYwlcccEnRMuhJ
    RtWrOfTWLlnPORgmA1+wIHg7eYG0fpBCkuC6AEjYXfF4mR6rHxd8fB5pnv/bWe5UAdEAzP
    7bbpMLvO/WnCp6hFH8WJw0VitGg7Qvbb6H0iYaUEbUi6nty8sBIGDdk3GbA7S5ePmZ3zIB
    cWmXOhp4DZRx4Zx3E8mMXZn6m9CKjZTAonSg7HsJ1S7qqRL5+kvV/1a1/AJ59GQyHU8WtC
    nXd8/ic7ip/h/5YczDCSWBpmokgGsqZdobgUvwEj0EdhdqBGc0Yf2aYjBl8Q
X-ME-Proxy: <xmx:l8Maa0DieAdcIogH87vht0ChSeNsPCwk_2X4EUg5uAmlz0f5xDydPw>
    <xmx:l8Maa_cuuuChnCYHfBKyO0UH8eRWoTNLXNxhsuStAakNAnPE37nEIQ>
    <xmx:l8MaazIxZcnFEvqgs5ZMwI7TnLaDb1nUr5hsHUr-k4yr2e0F8CfpfQ>
    <xmx:l8Maa60f0lckPagt6Hy5I93VC4ySqxnax81gX0MaU9PNEcpL_wwN9Q>
    <xmx:l8MaazV0td0xu8i-DxQurIqoEKFEQ_c7ZplDOpJOoerAyIhnf9yXvs0T>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 10:21:58 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id d5dbd093 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 15:21:56 +0000 (UTC)
Date: Thu, 10 Dec 2026 16:21:52 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 4/4] submodule--helper: use OPT_JOBS() for "update
 --jobs"
Message-ID: <axrDkLxsPjJsI-GH@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261210143938.1453845-1-agab0323@gmail.com>
 <20261210143938.1453845-5-agab0323@gmail.com>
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
In-Reply-To: <20261210143938.1453845-5-agab0323@gmail.com>

On Thu, Dec 10, 2026 at 08:09:38PM +0530, Abhishek Agarwal wrote:
> diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
> index e06a724ad9..2bbf2f7797 100644
> --- a/builtin/submodule--helper.c
> +++ b/builtin/submodule--helper.c
> @@ -3050,8 +3050,8 @@ static int module_update(int argc, const char **argv, const char *prefix,
>  		OPT_INTEGER(0, "depth", &opt.depth,
>  			   N_("create a shallow clone truncated to the "
>  			      "specified number of revisions")),
> -		OPT_INTEGER('j', "jobs", &opt.max_jobs,
> -			    N_("parallel jobs")),
> +		OPT_JOBS('j', "jobs", &opt.max_jobs,
> +			 N_("parallel jobs")),
>  		OPT_BOOL(0, "recommend-shallow", &opt.recommend_shallow,
>  			    N_("whether the initial clone should follow the shallow recommendation")),
>  		OPT__QUIET(&opt.quiet, N_("don't print cloning progress")),
> @@ -3080,8 +3080,6 @@ static int module_update(int argc, const char **argv, const char *prefix,
>  	argc = parse_options(argc, argv, prefix, module_update_options,
>  			     git_submodule_helper_usage, 0);
>  
> -	if (opt.max_jobs < 0)
> -		die(_("'%s' cannot be negative"), "--jobs");
>  	if (!opt.max_jobs)
>  		opt.max_jobs = online_cpus();

So with the generic helper, "--no-jobs" would now set `opt.max_jobs` to
0 and thus cause us to use as many jobs as we have CPU cores. That
doesn't feel right.

I just checked, and git-fetch(1) and git-clone(1) also behave this way
now.

Patrick
