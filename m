Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478295;
	b=T8r1fNoqA+9zJNPrk++R0W5F6qvUJfbNFNIoxH6I4xTSFe/bSTCtZWpgcL0OZp82RBH2
	 Hy2KWBApwtLF3CpYcsDI3JV28JMSMmcJw21tuL5IqQriY0qXgb/VlYtQHlybyfTH9UgqU
	 CUk3B/4Wpj3weDCdzbmsUcIXoBMG52ZFlKr2gdVUR6EPwFjXRsZheYrm7VPlAyUzrfGUB
	 FNlWzRQoPOAXuRKeATig6nfsJetHlSJtB8l9Tjo0DIgmm3R1NjIR7KyLCzHBuRJIMsnu0
	 Xc1jlwkB1Bf6PAaHuHo8pc9LukIjjRJEcke7r5LuNiD1MAhqANpzNwynsSVE+yFbEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478295;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=qtZa4UNYsylVuPAHjmvjxl5N32gInkVpVpjsAiPvmTk=;
	b=QBMFgVNtoKKI7xuoq6X1D0UFTpGYpSDEKYjA2faFQcR+yNAInzsud4/FX56V6qAW857/
	 9tLtWeDCMdx9jue9+phF8v0DPo3vonisz+hDOeZO5K1MOek9xmAXXe/mIpqcdp8mxjukn
	 vVtm7kJt9/VEcEiepbOhF0SPvHNd//5GVZJwAPLeuVL/9+2JM60xNw7jRXODjVR+gYUaW
	 iX9/oVxaalB2RFCnNB+qWdLGaIDGjHCVB1DJuR3WskjHk9Q4KCfsmGB7Whhn4s5So4jxQ
	 JUnG2R2PXzEyH5V5Edh9tNsA5rnLALK2fr3Kl2D6OqKMmjrMeD1qJMcJfFrfpIPiTKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=g5mzCp7u;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ifg8n0G9;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA90606A32E
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 03:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA90606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=g5mzCp7u;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ifg8n0G9
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D2E2A7A0101
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:31:34 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 22:31:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797478294; x=1797564694; bh=qtZa4UNYsy
	lVuPAHjmvjxl5N32gInkVpVpjsAiPvmTk=; b=g5mzCp7uzjGLlaGvExU4I7ZPh8
	ZaRf4zzz1PnQpHeIdggbK/LFTMApBKFr5936ss6KFGR2yyHB93quBDYp3fYOb/9T
	jMkH1j7WF1VWm63u4cUpl1IxaQSGFZKsBOjVKMHW60nhWd3zFGcsE1POTBA1am/J
	OnsKYkVrhIMDyTXbKvFXAoeAWf1Cxq7AvXdnDNEG3Re/Xo8sFIPj9SdYwksBjGym
	J135yzyYgZbsrkU7h/ThT8/UL4fJbddrDs7+ZKVYV/tj/p9eBXbHJti2lc4SXQnx
	Cp+aEgDZdAlGsoOSE/MwR34eaoZckoOtEbaffg5EHlGOxsMtsqVz+l3Kxk9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797478294; x=1797564694; bh=qtZa4UNYsylVuPAHjmvjxl5N32gInkVpVpj
	sAiPvmTk=; b=Ifg8n0G9fQ2uhnHZhKdSBuFXR7i1BOp7dAj3o3R1FetMIgvo2sV
	9cK8feIJ5j2lCgacSuBXbBtj7zCZxF8pNgcQcT+dCestJqq8Q/IYYjfSwXgdPWkt
	nikvFwA9V9th2wl0MN/sdgjDmHlU+PN6yChFCGUKKVR8U/t78l9XvbfPDefyst3e
	nTT/Cb7cv+EsMtnZAuABdnndEcZ+rEgtFbeVEO+P1AL51qbLsmKhC3PkEr/4T5Fd
	Q/hDmXdIhz9kQREO6c6XmD4usNjb4BBt1I2Ir3EBPtxwG7UmHakxHxLY8jxApnRf
	A8nELILUqEmJsaJJLiQl5wu84bcwP3Jkbbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797478294; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KinXdpWC4vIb6E/+QSVCK5HLryWrOKpvYfEgk/nDLZfcadU
	KsuMUo1AuPPVUaPjm+dUiBgbGdoHIdGMr5qE0SgckxEnFDkkjapGOidyHWBWIfuW
	5pYLr6ijDF2aR45h+avMJy6louoqNqV3fniQgo4PmnB/c9LRACLQLGa+2Wy+NyrC
	npRv0eBXGoGhFlO7LPpCbDpn5dRpt6cdySdagSgMfCuHMlYpu5GnKCHVWGe3ewRm
	LEhZa0RyJpgpBMRorX//RvJFKqj5TCOkriu/0igr+JOpak6Rodkk49FPd89RgdJk
	u6bFV2iML0y2lKAQ++C1VR2KyBIzjFntqeh87Ww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Aik/lyRP/E+x+c2efJP1JhphMq+FHvM2Ltw49QMYAxk=:lwwHgdXXiu3TKbxDSow6SJX6mnlKk2v751ahlP/n0/Q=;
X-ME-Sender: <xms:llcjayhAgFkoByUcA-8ihmLVU9lgpGHUpbCHo-_sMKyFsjR3LnP1Nw>
    <xme:llcja1RF7Sh0ef78eCgAIFXjYdynTf0TOzcYMDYyeTt5stLLhET7H61-S_geM_B5d
    F5IKXNPKHuw8ZeZrcTS0t2avm1MDlYcaiLB6iqBOWv2Caw_U6juP44>
X-ME-Received: <xmr:llcja8XYA0aJu7ZDH7R0keI9H0poF0sVIWQMKTIm1inbMiVCCzeFJJXSMUL00abOTnil--1ubYD3t8rUyb90NZmjALwhYPmNPw>
X-ME-Proxy-Cause: dmFkZTGvFiCcD911Y0oIj+3ZwykbFIcLG1pslwikYLlizXMAFWD2WyIdKNa0Ny+Ki00oIl
    favo7W6akhFc9uSmorc1nufZJ2sqKE15nw1CpoqhmzwRiljn0SKFCh9PVZHLyRkNHhDK5z
    hr79TjLnBDFYK1GPwVEr2TlLkJ2gotvEF/if1tM1PQzxM82scJtRqVqqRy5uCM3f6ixvad
    YXBXj/hqOwUT3Ll6drwtAS7apo2v0aJ6oBKnzigeU9L+RJqt9HHU7QZ3kHrFdT+kpBfUHA
    BH/p8YEGk0vDm1fh81+1fKsbyBwN+Tbm+Yd+8RcCHiZOL2cKocajAKx/7enE2QZ1zk1lqk
    CL2A1iePB0rQYcnK1w2htjd1oBJbHZtQj2ixUFYOyI8b5F5eVS4kFGhzPYOFMX5FZEBQAd
    PufjCSwkFqWuQDGBvEnY69CfP2RhTzLKjqqHDtRl73g60v3tXeEY+PpmRu4iDOTg6yvbh0
    QfSmOmxdTLehZcITl7nadfpMC47vUTRhEARx86Cg+QZqjhf7qt6Zwxlrp1FJpPN/C0LIDP
    lFNnXrQXoIecZyveSLBKImMzEqnjzgn/0tijCOvzgj6yRu892YDUoDpyin2bwPWXGMmecR
    CTrKga6hFborHb8F7TKZipsOyT/WnamVDGc4mcB7yq5kwXoY5XLR7gBF8WDw
X-ME-Proxy: <xmx:llcjaxS4r377BY5O1Oowx0h8VfNf9iMARhRUiT_nT7KKB1Zuh3r-5g>
    <xmx:llcja-ksWCJq8zmXpYPtZvCaWIvCpKyWy6hxfEXyvE_cWmGFPrW-tg>
    <xmx:llcja_7U_Z6nrMqqQ4KXypCUGAEoctJWNdaX8ULpWIPbOqvRKYFxhQ>
    <xmx:llcja8g_ctE1xc7qXA5pbRDofNrvfk4UQEvqGTAuFH9eq_Y6abq_1Q>
    <xmx:llcja7XSPwFFZ4jprjGp_TbkkLQGP9-4nZSIKW7EsdIt3ecolrUL6Vbh>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 22:31:33 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Orgad Shaneh <orgads@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Jeff King
 <peff@peff.net>,  Karthik Nayak <karthik.188@gmail.com>,  =?utf-8?B?w4Z2?=
 =?utf-8?B?YXIgQXJuZmrDtnLDsA==?=
 Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v3 2/2] fetch: document that --prune-tags needs --force
 to update tags
In-Reply-To: <ddd16353aa3f67674cbe7d3ed14e9a24e9dcdc8b.1797430656.git.orgads@gmail.com>
	(Orgad Shaneh's message of "Wed, 16 Dec 2026 14:17:48 +0000")
References: <20261121214633.1523706-1-orgads@gmail.com>
	<cover.1797430656.git.orgads@gmail.com>
	<ddd16353aa3f67674cbe7d3ed14e9a24e9dcdc8b.1797430656.git.orgads@gmail.com>
Date: Thu, 17 Dec 2026 12:31:33 +0900
Message-ID: <xmqqh5gcvazu.fsf@gitster.g>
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

Orgad Shaneh <orgads@gmail.com> writes:

>  Since keeping up-to-date with both branches and tags on the remote is
>  a common use-case the `--prune-tags` option can be supplied along with
> -`--prune` to prune local tags that don't exist on the remote, and
> -force-update those tags that differ. Tag pruning can also be enabled
> -with `fetch.pruneTags` or `remote.<name>.pruneTags` in the config. See
> -linkgit:git-config[1].
> +`--prune` to prune local tags that don't exist on the remote. Tags
> +that differ on the remote are not updated unless `--force` is also
> +given. Tag pruning can also be enabled with `fetch.pruneTags` or
> +`remote.<name>.pruneTags` in the config. See linkgit:git-config[1].

This removes the contradiction with the very next paragraph in the
PRUNING section, which already states that --prune-tags is equivalent
to having refs/tags/*:refs/tags/* (without '+') in the remote's
refspecs.

Please double check the description of fetch.pruneTags in
Documentation/config/fetch.adoc and it is consistent with what we are
fixing here.  I _think_ it is OK, but I wasn't ery careful.

>  The `--prune-tags` option is equivalent to having
>  `refs/tags/*:refs/tags/*` declared in the refspecs of the remote. This
> diff --git a/builtin/fetch.c b/builtin/fetch.c
> index c646bc6698..77ffb1e814 100644
> --- a/builtin/fetch.c
> +++ b/builtin/fetch.c
> @@ -2627,7 +2627,7 @@ int cmd_fetch(int argc,
>  		OPT_BOOL('p', "prune", &prune,
>  			 N_("prune remote-tracking branches no longer on remote")),
>  		OPT_BOOL('P', "prune-tags", &prune_tags,
> -			 N_("prune local tags no longer on remote and clobber changed tags")),
> +			 N_("prune local tags no longer on remote")),

Makes sense.
