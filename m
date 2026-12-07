Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653941;
	b=HSYWvaZ9boKjhjCwHURYYNGvs/St7ZiGcZd32GbCJW1jMpsRIL9KYFMYG+GwF1BLH+Qd
	 Q/FhT8QbhgRH+cd5ZiNyvk89M8WsTriV+EgaeurnL+NMdKHRtzj9cwzG33s6/lcqSnZ5Y
	 hqgIUKec4xc/YLH0Dck/wBrmWxNqMQmdaIpwc4xkzJqQCZbfcIIqtDgmCbUxMonZvs99b
	 dFFDD5zKOEKWRRNhW/6hW/3s4n1MVTX4dIuFeZ1gvDG3zke6x3Djdg/2HMTmoWE0JlFgm
	 keh9cgHCdx0ucHy0otLLUl5ZFZ+ZjjBxLZP55tEzUnb6D3upiLIRjwEV4Fy07KVhXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653941;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=RE7Gx6i11nY13QvadBNBNXk9m0/M/CDSidKHbBO3/hU=;
	b=R12nAQcM3iR+DGulzcgi2sP4c9iQTBrbmiV8RzMO+igsSXwyamMinu1pAEOXSY4damKr
	 651lWYgOVvHJEY7vpdoib5Qf7dJRkrh9nxMDZTyKBhot73bAoIXPI0JK5byGnRPEKFS63
	 pOoqPXO9czlQkhXgqnApziFsl91DAviBHLwaMmTOeugxOLU+MZ5TwfZbGEcXn4hN0DAm8
	 /6lIxo1uWhSEORsFGYtDXEr+wCLROOgORLYDXoZyjCui2aENRHcRUjukrRx6Ri4FLDP7o
	 BsHUaii/1PoBNavBwjEjkXkrE1oIFVS9DVNCDXCJXvZZZFBSa4udLG9msBpOgnJQiMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Afkc2ftd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0QDevULe;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5E3606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 14:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Afkc2ftd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0QDevULe
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E629B140011F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 09:32:19 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 09:32:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796653939; x=1796740339; bh=RE7Gx6i11n
	Y13QvadBNBNXk9m0/M/CDSidKHbBO3/hU=; b=Afkc2ftd8vRMOfN+wvYzGw/VUG
	rmzSysBXTYvi187tir6ZcpVn8mSDfZJUarFnTxF3+FY64U0VZnS3c9T+bGbOy8R+
	auOAZ8hI3EjnatKgfTgHFBhRDHDXjbWd10P6BkJDo4pqWL68FNDs6ZM4WfOLPWOB
	FbzDp/2LGxHVhdZ3mfBE3cO5ufxyVF8H444gXIQqs6F1FZRUYoZ55eTs+3TZprDX
	TGiEOTOTD+XAFIa59A5sY4Q9vCfKeQvNwH2QKM8R+Usfwy5h4LJb8CsLqZK3Cq/9
	Xhix8EU7WgNXvNm3NnAZbUCIJfTOXy8j/o+BLnb5a9cTv2puDF+Tyl/XQ4Cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796653939; x=1796740339; bh=RE7Gx6i11nY13QvadBNBNXk9m0/M/CDSidK
	HbBO3/hU=; b=0QDevULeqmTy7WI3GWT2A6jMupqi/U6CfAxyPL9lNUQJh3tLxtP
	395IR19IsuuFWMjMDV6DGMkjeHebk/kSbeCHxBNtI9ncYFgAutQAKLG74W0bShY9
	j6HZCpoRxVq0BaICq/iXaj0jBCsxm9JxPxn+23UUd30Vlyz+mKKS3xeLjr0JEIc5
	czHCvlI0rFG1Dpq8FNQPAPimwCmARhLFQaibWGt8wV09wkaiCEWmhFuncPV43czw
	A8I30dwSlWZ+2pKlmy/ErMipw8xBKxmIpHm4wQu142/z5jdvOr4BHPHUbo47ef+0
	I6VxxLeIKaf//7cFG3juI0eBkfEG/k7LV8Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796653939; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NBE8dLOGEsO5o+vDu9aj7xPxYQUKE4SHmKft7G/1G7kFNRj
	g3pxXUgVVnLQ94ZA4ETZ+uucQTPbXM0zMaEDQiQGtB+WTJ6JvUYUvxfEHMx/dDIW
	qsgUyD6/g3Qm70MXr6lKer7DL/B52m8tXLIh+EOo1Py6RWI8ENHaFLWmd/Gh0J01
	wRQd6A5ZopF7QF1+mVosnzbR7yuslqu/37KrRgxIKOYFAoYFsE/pXt5faROFznsd
	kz3tNDnK3lNx6YkcaimMGR3zN87t/k3UT02wdJkeagyDmztPvryi5XZNsltSbPd4
	vqAdUB1ItEYqqWOiC9fX6/WdzN+3l58EUxdVivA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:6r+Xr9r0RQ5Awg8MHpy34LsUik+j7SCPFE59IEBndbQ=:RE7Gx6i11nY13QvadBNBNXk9m0/M/CDSidKHbBO3/hU=;
X-ME-Sender: <xms:c8MWa_bhq_67s4vmaFAg9hI6SQm7QXYFvVBaiGh6dRlHhyOpvlHkMw>
    <xme:c8MWa1b6KOJFd3yZSxd9d2a2_oWjLvGlCdi-jNrMyV_TWd35aM-Y2xHOoLMbwhdmn
    cmZ5vB0o8hIK0DaVCAWv_uy99clII9yVHp5s8BdMoMR17txijdZcHY>
X-ME-Received: <xmr:c8MWa2_ojeU4o_MgTwpszQlv3QwmXhoGM-gm0zzzF-R3z-pUEr4odxnlVAKsCACXpfs1V3K3c308ntNDnXc6lOpxc3hrPLJ-1tJz>
X-ME-Proxy-Cause: dmFkZTGDIu3Sf/XvzCsWMUDJKksYAhlhJYQgWeeo8Bl1fJ0JN39pvkG/cw0V6r4MbPWcBg
    YeaCzTL2+03L8fVOHyPtKBPsWcmy6o9sbRN3VTe+qWevBfbcm8sZFxuMoCxWYkHUKguISa
    wUJ1kZa74RxZ6Ms11mYHQn2jkByciTeuX7gAMXbOo1/uBDp5p+A6P8BzbPIWjELUDiPZ09
    sYOoSDMUZlumSmwHTJi6/4zyOtW2Sly6tz2CO1jaFPvjMUuSSW0YihYd/UaQRJaGXdIPdf
    sL3oO/ZLCgKDWi4af/VVv3ePEYdub7ki0ENvpQt31SGFP9KO0dKc6C70ifrRPCSTqjhvS1
    OQIWHKK86l3AryFFTOSZuyhTPMuq4ExDpea19/lKfQkiIixzXohS0tKa63Lxv1/rnKdJZA
    KGjG/6HtbjMhtSFraD/m2ENguDO7qANuAk8O6VZVuWJWvJz5fj8mSckfD0Z5cjiQDhRVxc
    LMUdbf7J8BS20+uiu8g3WAepZIfhmWYAV3J8yafz21W9vV6xuCKpn35zOSSP8zUf4tVk4b
    asPknqSI9PZFuaWC1EE+ST6exVFh9AXHvkP3ZbVIbPhUlbYkwdIZuMPpbX1F0AWr05V4cU
    yI4NZjddmV+35/winrEJOXHJvezj2+XOgp1911E14OzQlfJqxdCwhrppa8yA
X-ME-Proxy: <xmx:c8MWa0i_s51Re0zs656I_9O2cSlo-2Wo1ZoXHdB60aOZf5GCSGx9Zw>
    <xmx:c8MWa2dXBBdckkOSHO7RNiQ1r0rUw-l3FwqoQQKmFL84Hhz4ChRZDg>
    <xmx:c8MWa7oO6uaF-KRPmw_4QHmaemleguJWZSrrKS4Rw0PE2WCAyrptgw>
    <xmx:c8MWa7B0RgIN92VLrpkW-TWin6JVgrhImxC_-5dz-YViYY-Z2stung>
    <xmx:c8MWa8WRlkpU6baxfK06T7g9vxNgPDr4JDRFeZ8E51dth6vxckMOWdA8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:32:19 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: Re: [PATCH] GIT-VERSION-GEN: document that we're in the v2.98 cycle
 now
In-Reply-To: <pull.2351.git.1796650971270.gitgitgadget@gmail.com> (Johannes
	Schindelin via GitGitGadget's message of "Mon, 07 Dec 2026 13:42:51
	+0000")
References: <pull.2351.git.1796650971270.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 23:32:17 +0900
Message-ID: <xmqqjyll2mby.fsf@gitster.g>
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

"Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Johannes Schindelin <johannes.schindelin@gmx.de>
>
> I just noticed that some VFS for Git validation failed because
> v2.98.0-rc0 did not set `DEF_VER` to `v2.98.0-rc0` but kept it at
> `v2.56.GIT`. There is but a single revision where it should be set to
> `-rc0`, of course, yet the "major" version number should still be
> incremented (by 32, in this instance), to reflect the current version
> cycle.

Thanks, but DEF_VER=x.GIT is used after version x is tagged.

I am preparing the material for Git 2.98-rc1 and redoing the release
exactly because I forgot to update GIT-VERSION-GEN file.

$ git cat-file blob v2.56.0-rc0:GIT-VERSION-GEN | grep '^DEF_V'
DEF_VER=v2.56.0-rc0
$ git cat-file blob v2.98.0-rc1:GIT-VERSION-GEN | grep '^DEF_V'
DEF_VER=v2.98.0-rc1

