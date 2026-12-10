Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918858;
	b=4tSbAM31iP/lvHZDWb7OoB02JOh3KCtr+ng68fANUCTlk8m2QrJyAiEVqUmuGGW7R/Rp
	 nip62kt8WvP5Qhysu8ND2AyBNA7yEt1lcw0/z+fe7gn6srTg+Xsig84i6h6a+sgTa7beD
	 MHM4C45suO6Lfsv+ky/yDqgQbVxjruF5LwrS47lQXIQ9DZarixDRrIfFncSOzePkIsIn2
	 RsZvD8YrG79R10ygayzZH5J5pU48s1Vpd6DEGRd/Ux4fEaWmnV4lgeAejzJYDKmkifR1j
	 YZlVhN2He4mpFgXnkapcxe9YLHqRq4JT9lo3V/nsvf4Ot6fVkgkI5Ld97cuGmWoIZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918858;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B3fSm1g+/JFDFg6riA/LNxrHMqMWnS5kb5CZ+4XflHQ=;
	b=v+gItqPs7zHd8a1MFD/pqi0unANxL/Tv4osIsg4XD3kVNNGpbnKGoNTkahBqJ4OgKCUm
	 Nb79EKhPoA01vM3mB3AjV81OLKi5OVeej6mPVbuVfKxd0ISmcv6K36yJRE4FWgM2EPOh2
	 DJ75gHtwhMAyNgepDmAUTvfanhlAAxocucssRmT9o+XoSTrvBvmLGpZtmoYMwu4GWw7MK
	 0dyFFoJNlDm4XUOFVDKBcTuZoX1qR+vnlzbTjGXP8/9/TLRHeeMh6D0s6fKvS8zCEtbdZ
	 bR9iYy0aUCE8JCYPPCKV7JdniUuWRLiPw7Jeb0oVWNVUQ/KmW2/6p2b676EnrQpb6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Xct7mHtL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ac3KirZv;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A41606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Xct7mHtL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ac3KirZv
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 7908CEC00DA
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:07:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 11:07:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796918857; x=1797005257; bh=B3fSm1g+/J
	FDFg6riA/LNxrHMqMWnS5kb5CZ+4XflHQ=; b=Xct7mHtLMDiu7+8nEzrYPijr8o
	uaOYM7BkGJ0+TkyNhcLhM4OrYUhwRqwO0ceg01LrJ7oQtxw6m36FUg41+DbKP2x7
	Ho68txzQURQmBmXmByzFE8Oe4MUbMVaLID+8YyrL4iXwavlJ/JWIA89rU0bhFNku
	9Cq/DK2StV7TWSNowhDgHA6bs6HnTcRS2rmbK7JHwXmUPWu5fn+7PLRxkPBji1Sh
	XTB6lwJJwXCNSfqP/CfKxd8FDe8Jecar6YRiy8A2qnFMrEC2FeYCdsAbTbEh1hTe
	IOMr88XdFvJOJaH1fmzE267jysvCqfoTWehlUzJRCaor3vXlMdSUn7YiFWfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796918857; x=1797005257; bh=B3fSm1g+/JFDFg6riA/LNxrHMqMWnS5kb5C
	Z+4XflHQ=; b=ac3KirZvcnh7F0jPlW/avUGI0DFsZpLxvRilz6KwDhpei4+CpBJ
	k9uo8JE4wZ6PaAz0RvRok6e21L2/vfNOfWDimQCNx0QAbTzAPdHh+w80wpotPM75
	ZhTrAZO0w9OHfkPeRHVVG7nPnpvN2fNVTMWPR9zEqQPOkFw+5QaBKXFMK3RBZRwm
	0wr4m3IrniMf/PZXrlHark3p/LwnVF0oWMRszeQXur7eYr1VadfUiZ1sQx7AT85p
	XbrLhnUP36OMx6Rup9ijrS3j34NX/u9bZrSq+AhmzzJ3ECLkX8FrEctT8+o3RGi5
	j04g3qNCJl6l0xonZCCP9gkraRu5vpiGGug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796918857; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TNqzpIXvR3L4boI7Xt2Dw8XfkqhYsH+G2v7n3ljyOgPnVJD
	kiNHJZs+AP46KIdsvbsnjCCSTKPAH/BmJ2ijGL6Htn8NJF/m1dfBZ/HlEx3VmdB1
	qOr7tW6tgfWqnG0Tcz+3r8ce+lhPsRhqakcGBAdU0cAxB6Pjjcn8X+mQeLxxMNf9
	sdKu5iTWBmSU9FCmqbbSZDSCVd3DEvEbKnIMsuL6Fb3y6TggX6/6/4qiqyzj4j2q
	Q6NPIAqBCWLicPgQt9BFs7biTaJjWJh8RBdJAcbD9AjybRygOi0eQY7mIEm+ioG+
	ObqK2Z2FfQAhoyZZ4PiCS2YUQSkK5FHWT70TeLw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xKJx4+kCL2OJ/uWpM+LTUb2OfeRHjrLk+drDiwx8xxw=:3zUG6hjLwhsziVzf+utj0NLuHC0ATDGB7g8KJSZ/7jU=;
X-ME-Sender: <xms:Sc4aaxt6quofpqPJyVtL-TUOIjhVXnDrzdLP9Vtojxr5wqNGTJSpcw>
    <xme:Sc4aax43AMEwD86y96VYI_H1rXvGWbrQpuZ3kWLMijaNN4FMs1dN5gYuDZOMMTvcy
    5vt09TUKA5tgJTGqNhLEhXna_pJuVULhhVRM7Xf9dhKVYV2q6Y73A>
X-ME-Received: <xmr:Sc4aayJ0wmb-uudsjHhaR8hXu573ELQI-2JNcX9Kin6Jwy8R3o_bORdtJKbEgQcU3A26uA>
X-ME-Proxy-Cause: dmFkZTF3Lv5feEVMwQxFsFwUNpLhYg1nulCftEJtKS3gOyeng053+piX3kM0ndKYx8f7CK
    E9225dJqnRxNXY+dHrhVdAxDJc7kca2lAT9+a/0apihYPdV4Dh1+PQ+hH+q+egfRQ7KAr+
    yl0OVVLCpeikrCvwOv9ZGy6oG/F7oKJ27gYNCbUkpEKa9YciaWbuQSUh7CeXR6vLjHvYrk
    PB4EHeJmUXsQGNniU/sKHOdJTW7ydlU/pOdzH6kpDcvzIHRoJieHFhcYB5xu+1qKd9+Db2
    K6rQ43ii63jTnd194s/WMH3O9Z+pavB8RxeNXstWhjjUcxqkNR/CPTlkBVhDS27B2Svvg7
    Ne5uHUL333ZFjL47iRPmTnbk9OT2yRF+x1BTN+mu1FLYTw6GHCH0QSO5u46/UpwrLhxgCW
    5J11RUQMtJFv/mZjX3PC3W9XXomf3X2LPxO5lBNPOAuuU+gQtkPgGXoNRxe+Z/3UeIkJzV
    zjxK7nHryZDa04czfcI1MY5CrJNaGltgmaqHOsSyjSTWK9/RzsIyYGlOMKSRlfC3SDQz5c
    WNR4EjVVRoQqWYzMT327XFNyaaMrpw7jSp52aVBz+ehI3s7Y+JP9kdjswn4pDA0QUD5MEh
    3vsJFoQ933ac1iRHjdl1qCiX+IOU3sDkYfEZywmMrNVdrlptbwu3p1LrNtvw
X-ME-Proxy: <xmx:Sc4aax6CROlfud0qWhNOVnK4BcEhkr7NisTohSOZBWRYbIUYuWqg9Q>
    <xmx:Sc4aa1zWG0EvFP7PbpZTtyLj7_Wk4FVgO4YD48e3sRaPma3IOwTWyQ>
    <xmx:Sc4aa1Zu0ipjErFgGjHWOwYGYYrP8Zdc-MdZZVwAjGtNt6ikSpifkA>
    <xmx:Sc4aa3RI1QMeq3KEk09nhWVmUC4LvkKcGwFeYr8RCi1CcQIN9BUSOg>
    <xmx:Sc4aa96yEJuD3pJfh_8BAQAM3IRlWm55QkNTd_2Cef3l05VokYBg1kq4>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 11:07:36 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 2371b439 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 16:07:35 +0000 (UTC)
Date: Thu, 10 Dec 2026 17:07:32 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH 2/5] meson: fix define for the BSD KERN_PROC_PATHNAME
 sysctl
Message-ID: <axrOROu3tTLu0pIW@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
 <7f6e8ef858f1f9690167d05b11dfa91ef923a798.1796815302.git.gitter.spiros@gmail.com>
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
In-Reply-To: <7f6e8ef858f1f9690167d05b11dfa91ef923a798.1796815302.git.gitter.spiros@gmail.com>

On Wed, Dec 09, 2026 at 12:25:51PM +0100, Elia Pinto wrote:
> diff --git a/meson.build b/meson.build
> index 5ca6bb30a4..f0bc077839 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -1743,7 +1743,7 @@ if get_option('runtime_prefix')
>        KERN_PROC_PATHNAME; KERN_PROC;
>      }
>    ''', name: 'BSD KERN_PROC_PATHNAME')
> -    libgit_c_args += '-DHAVE_NS_GET_EXECUTABLE_PATH'
> +    libgit_c_args += '-DHAVE_BSD_KERN_PROC_SYSCTL'
>    endif

Yup, this looks like an obvious copy-paste error to me.

Patrick
