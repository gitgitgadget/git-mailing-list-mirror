Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918886;
	b=TtFJaUlYoGsbQDGbOm+S3ZwNEBWf3yOZarRfQzQhv2aE4csqPcKUrKQOZ5Sb63YCards
	 OH1yEsaQ0HUUN4Duf2QshErQMCajjrRJwGUFwHjt8dG95biF8lydDDMG1BF+t/ca9hJ0V
	 Au2A93lvowgDnd8LtzwUGuURAC4EJdTfHjBhRrHFsx/sSoTtYRzvbCms++OOhWLbnUPvF
	 8u/olacRj4EcikmAfB/1vD7so7JU5VBaDRvASvPBikuWoAycNYDmf+uVhbFCfCIExDXUI
	 KZIIEkc8lG11XViITOPK+FIgb5NiGU9g8BpcjDwMbFlHXRLXJSnVfvX9rDnS5CvZyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918886;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=voEWAbgwq5gbqc0ETu5L5pUp4cxjz5BlC6v3xHSiuME=;
	b=2UPnT4gmtGMCYWWhjnQUwXYOe9K+eiN2MkZwkqhwH8Sx/xA/Ho4yudVSX5CLQ1RKi0ZS
	 QNqRmchVEswgMli5rCmwYaZF8H64CbuLcB+UWnSjCMamCn5LjhLzvBFoMUEtjC191KxZ1
	 2f2dl4NvBQWoYuo1u1pRf9DqqJ9homQAr79gmwDpb/tAFPj15S/rHkjkHL1uaHGezzRPh
	 xdkUGBAJreyErfweZjMkthB4prXwm76ubv2BGg4Xd+yvHhWRdLimqFpvPhwB3SaDj8s70
	 sWX2Mi4bRNYXTB1K8ubnotsq/+wHbPfqnBH7WIFdag1dxNa9XU2s3ZtNiHAU+r5rnKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Pb5XuGhx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oKUiP+PX;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7653606A331
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7653606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Pb5XuGhx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oKUiP+PX
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 1E9E3EC02D9
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:08:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 11:08:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796918885; x=1797005285; bh=voEWAbgwq5
	gbqc0ETu5L5pUp4cxjz5BlC6v3xHSiuME=; b=Pb5XuGhxwHvujaXNhSY84Ewl/f
	ix69KwrOC3MdwX03+1LKlcqE9aR2FW1AV6EPZp/r2x3OHZwdAI/GjQ9Ma1SJohi4
	usDmkMDHyVCVJI+eePwfsiSCE6rhM0L2OUgbfNZQdBSk8Da2obOwgmVsFKx6hcfw
	FKEUR2MEDhjDBbYJSCq+plz3dhLYRwR9ABo/Rb15+qBCO0jB8SYWBqZ1aISbIC4F
	0+YBTk2JzfcgNY2Eg+UmHW5YKlEEW2YsW9kD4D858pr+N1G3V40l+9H0L0XVr/sU
	oBkKMKueSltY5sUk4WJL9eANrYvZ5Jc3VpVLKe6mo6YnQN9NVC1l8qyNx3NQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796918885; x=1797005285; bh=voEWAbgwq5gbqc0ETu5L5pUp4cxjz5BlC6v
	3xHSiuME=; b=oKUiP+PXa6sLpzgwYIJ29cOPznC5y3fqeiQ+ioQ2b4iyt+WzeoF
	msyq6P9WXi3vR8H07jCjSW7kPKvAB8BEY1TOqQyCkpNSJvo8hiDIwNR5CFSemvLt
	vlW5pkoiQZJJDXOI3zz8a6wJqZQeUicN68FtSrUYmClVnmngI+PJzLW4oWpmAI0j
	+wSCgxh9S21RhQMjK/EMJn/FRqVirJDU/El20GE1B9qjVK52R2NR9p1HN3WkRlx2
	XpP0YO4lO86A8C3BLg7DZ5XUPTaGawwEe0ocw33E8L7QjpD9Y7WfsRSpyfifOmst
	GojN6V3YZ8gdFaZdpqmm9kGPJm/UKqrltCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796918885; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WcBYNcQ29iovVmP4wTbCg2qTAFYcPbi2tte+3eXP7eMu9xR
	kIsxF7geosc0bxtse3IJG/kvXZQ6eUKJKevCeVfNVlN7cEinsVHY5Wt484O8fWlV
	NPfWfrOSKcV+Vg5paPH8+f4lRghwSTRj3l4f27eacGmiI02vzrBX8IuuzGQaTWMb
	AbrcEJhelHnD+t/ZgpCfIe5dC3vlK9I76ynwQljfCnj6a5HFrlnvPLUAAvkBdSSD
	mF7L2itwFRptXiD2tUjY22Nux102pgH1HalebvzWdIeiNAWxzaPsJicE8wadrE+l
	3cvpaj0OJdi2hm3jNyCuR0OJYow9p0+OArP4DpQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5qlabXQWZhgR2bpYdxM6py+70NKnU7znk4THwcB5WOo=:+IVKF1fVIlqyAaBfJzce6xIX7/FHbTcwAlHM8rCO+jc=;
X-ME-Sender: <xms:ZM4aa2vD2ussLjkZPAiDs2CSQoh8OSTw6iFqGsnjorBmpND-mwbg5w>
    <xme:ZM4aa9taKefpc-TwqrQn2L9MAvt93NUsETaBlg_MwYAQc3xoxqvVRYE9oW0OspGrP
    cJak1JjeN9usWykQoer_4kTHP722GgWdcHMcX96YfjBn_qHVtLGBQ>
X-ME-Received: <xmr:ZM4aa0BNZCuew4nYOd1EY92ult_Y-p7octk6MjXMj7QiGysngtvfsTY8ana6_k05gK-KAA>
X-ME-Proxy-Cause: dmFkZTFGFd58U2X9kAZKaE9cKrm2LLNyAcTlFP8T71j3dkZOV9yPcs0FuOlrPkRNyZGtN3
    GklvOFH75XRghhhvaFulenhG2PS6Hs5xK6ULfIrpvSI5jmSeFEXMBpCiK70EH1hHLQGyCJ
    BGyYwbRknhrcCl3q3vcHtaR3oOdCeYleczrykJlAOYdhv0DoM/o1px/aBJ7Zsgc2KHH7qK
    Wyn6XKLUpI8LVH+y09hcllwmWuTkFNXLYGujbrWfkeV5Y5lpnJtq+EY81dnh7a38Js/Lm8
    R7NYLfM+te73fPgiHIoS3aKjNHxdjqwBtB+GcRVt3sRUxpggaULwWgkYzrgIwvcUUzkbmH
    Sggz4K++0530X0FYFUR3IXsJcM/hU7MNY3wgsM50jdko5qu7XLwuaJj34yCroQh0LaK63p
    cxrgWzORZolZraMecW3NKqZWqiD+s/SFr0Y+JbYuFIc2LIzKvkXQvURXJ0LlfbwjMLA3jk
    WsVIZLC3zGI6K7MR4yKWUOcvZ0X3crNyyETwb7Rv8SCVqB5WRPvbEQIstADim2iu3ziucG
    s7rZYIm15O//BReI4RRn+jKUeLrE05BKmnmpdxqxAP3fgyhHSPX9cLtdGQAHns2bS3sSMZ
    /UGTh/yBOMBOFpJZW7PnbkQPXpBtM/dZxBibJWN7OJEEFB5LHQnd/tCJUEgg
X-ME-Proxy: <xmx:ZM4aa3PSy9wt7yB1HF-1iPK1ipLrMyyJ3HwbRAVvtlEBXHmh944vpg>
    <xmx:ZM4aa1zBlCV9ijRgmZBQqgzplSPbQthk2Id3MJ-NaN1kYwlhtb0beA>
    <xmx:ZM4aa_VbLAH82IgRn8hi3kL_8qpzltoJorw8UO0O4WOCy5twJIHQMQ>
    <xmx:ZM4aa_OgNwrnzeqC-vzkycHwnYMEkYUCveaxqAlwb1-21U8JYdq8CA>
    <xmx:Zc4aa_f0RgAVU9sb6YTyMwgZy8ojLlCp-clXE7T3tJaJUUjoIGv_kEaq>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 11:08:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f47cbbd5 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 16:08:02 +0000 (UTC)
Date: Thu, 10 Dec 2026 17:07:56 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org, Alex Riesen <raa.lkml@gmail.com>,
	Brad Smith <brad@comstyle.com>,
	=?utf-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41j?= Duy <pclouds@gmail.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Chigot <clement.chigot@atos.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH 5/5] meson: enable BSD directory and fileno() workarounds
Message-ID: <axrOXP26OMcZ5ZKH@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
 <09552b0da852aa2b0b1bf81086ab5236a5d6aed9.1796815302.git.gitter.spiros@gmail.com>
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
In-Reply-To: <09552b0da852aa2b0b1bf81086ab5236a5d6aed9.1796815302.git.gitter.spiros@gmail.com>

On Wed, Dec 09, 2026 at 12:25:54PM +0100, Elia Pinto wrote:
> diff --git a/meson.build b/meson.build
> index 678efac5c2..66f4fce97d 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -1303,6 +1303,18 @@ if host_machine.system() == 'darwin'
>    libgit_c_args += '-DOPEN_RETURNS_EINTR'
>  endif
>  
> +# New directories inherit the group of their parent directory, and the
> +# setgid bit cannot be set on them by unprivileged users.
> +if host_machine.system() in ['freebsd', 'openbsd']
> +  libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
> +endif

Okay, this one is probably hard to detect via the compiler, so I guess
this is good enough.

> +# fileno() is a macro that accesses the FILE structure directly.
> +if host_machine.system() in ['aix', 'freebsd', 'openbsd']
> +  compat_sources += 'compat/fileno.c'
> +  libgit_c_args += '-DFILENO_IS_A_MACRO'
> +endif

Can we use `compiler.get_define('fileno', prefix: '#include <stdio.h>')`
instead of hardcoding this?

Patrick
