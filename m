Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869685;
	b=qBsP9kqg5L4jqZt4sEOnAuZ86G3RHnFFyfRnm/chZkP4ctWzJsEyUGODhuKjLVSTcy25
	 lfaTW6MorLK3tc7Fa9qi3iZTQYOmC1Ib64rnPJ+Kny4m2Mpx1Mr7A8fB+CugUJJKluWyh
	 kXeY4s9+kxRf6FOOjJ+8wbHKMhXolpFLCpF02PZmUHofcnyOlHY5QURmCXtRl6yDdXXvI
	 jWSOvItgMsH1AOFbTrdDkAylSvr2Xvxhu7JXh29n90lf0XMrj9GnYmu6Fby1H0l9eswxC
	 5vrCGE6fe8272hVz5himWMfZspsCkLYmjcYznQsaJC0gDMdD4E13uVKpuSPy8gc1I4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869685;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pX4BIo/2RGsEEJjQQXRlR4ETL0JKdBE4kUC2StAqkJ4=;
	b=fgQ3Ak24grpP8D3wmRiKzhU3Be2oFotzn3SnqGMn66UDz9AIImj1ZkOVBfo5B8DFJasS
	 JcpfBoz5mEtWC38gmxHZk6s1b+SunxodwUZkRJmL1zuBuUIupIFeEOgpgGfAKTHRfMA4P
	 9CapCrat39SnEd00u0CWvAIUpPcNOrlX+MqzeadPDCsCUXRj8oLtARdwDGbguI7AQRkmu
	 RUjHHQy+yZ6R0Pwm+7A5iF5NbQ/1RzsE/lqIxN6bNDClSRvmSDfxxMWBXxRAF99fQvtXs
	 Z84lIjZQ9KFSwFVTiezh3mkSP05NZzD36s3SYq7FZ4SSnC2oFM4Xkokry6vQ/OC2B3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Up92Ox3q;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z14ZS3J3;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1D4606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 02:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1D4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Up92Ox3q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z14ZS3J3
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id E88CA1D0016A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 21:28:03 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Wed, 09 Dec 2026 21:28:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796869683;
	 x=1796956083; bh=pX4BIo/2RGsEEJjQQXRlR4ETL0JKdBE4kUC2StAqkJ4=; b=
	Up92Ox3qBjO4z2xdFV/byX9fTUh1eyaDO4ZpOOz44BAadVmTfBN1OqPjyTzek3zU
	HZYb2oBmjryOamMek7ymBn8cP8zPsjSyJa7qsX5RcneOtxB/vwIgqt5KodLleuiJ
	ZSpIIpMZMhO35plQORw33d/W4HK/j920oBH6UuHW4rMx8yModL85GpdSQyf3CMVu
	RnFmkwvluHWzNM7O46sSwgCx3VrpBia73Z5Tfpdv0xT2DHb00nVHXmLVWHaTYPTC
	x3+XrmF5D7NnO4I9KAI9WNv3A74zp+IXmmpYRhajx6MWWiTStjSBp+27zmNxHCIf
	7cRRJASnUY6RV0UEKFdvIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796869683; x=
	1796956083; bh=pX4BIo/2RGsEEJjQQXRlR4ETL0JKdBE4kUC2StAqkJ4=; b=z
	14ZS3J3/kBx+u72AviWhrUHoFf58oK/fOp4gi1s4LPf4MaCYWgXjjwKIl3hQYwCA
	96TYaxGHsFavH9JDX/ghfb7QFIcUwnCIZ1aiaM+fTD9pLy2TRZ2evjNJX8Uf4axx
	bKBJODv+x3n/l+acWv47o/XCFnjji987E7VlS3VqL/NEZdK2JsVWlSmMI7BgnOWX
	PD+ZoGVxvGFW1WDvZCbXQlJ6BTjfm0re+J2N9PtMZeMibumbhF2DL9Try43y3w6q
	wiH7lHiyLpTXQ8Kd6nxHcR5QIdcF8k81litoWrmntkY/RGYPi1BjWDVNmkownDTF
	RDGaaAvHEI502nxSuQxtA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796869683; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:S6O6h+EkMBlVf7qauepe/vUfaw8CZYfl8xEFX45VQ1p3twI
	nsJ6a12SIzc6oKWtD/g5QEOoF+5BxC5KwGD4uH0G1zf3tk0G06OYgmn2kso0Q4pQ
	ShSMNCZXXEe13IPu+GyJrILTv4dk6RbL8k0DOmmQi/FqlElqMDx6mVCnjXF/m9Kv
	3ttZZewHeMQNM2sK7kPRJszUhpTKoC0bu2ZBTWperS83nOpJsUZaRneb9vEqEzZy
	CYXK/cm7FFM+SMmmWrjk05QjuwyBINZR5uslTMBkfTV9+KeaGpwKp21SmKNrcQFQ
	yXFplSHUXco8tf/uHAsudA5y8DH58A96yav2rLw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:5aloEgdv+NbgrtzMF5vNiit/hvRubIILyB0tL2BhUF0=:8IS9MBonPdJIX0ELpUS38UJbRrhCOnL0g2jV47YMJHY=;
X-ME-Sender: <xms:Mw4aa3yhY6ER7elgqgDu5SyNVze4DhbohBwk68ku3tw6C3J8g0Lnkw>
    <xme:Mw4aa2Tq_wMYuyTF6TI6J2zw9Q1GTo6fiC4ITX32g7BjhxpTCeTHKSXXPCBI8nrHj
    h5goKgYmn7Ku85O2PwIbUVLeDm74Cuga9FkFA54fbURkEq7UAxap4w>
X-ME-Received: <xmr:Mw4aa2WyptrzxgMoxedQTm1_mmyzAlygJ81CBSLWSFdvKNUBgBzGjexTegXgv7HgLcyf4814eXQBILa1-KuoOnN4yQ7Z0AqGTOwG>
X-ME-Proxy-Cause: dmFkZTFBHUGdxibc50KOsDQCVbpMbdOI3o/gfirX5MINLEegOdf+c7hdCeIGAIpIjOvgaN
    0QUN3BHmXbN6bIXgz/nVrcoFgSe8eqkZA/jTt1KzVD8x4Oom5omNrgzbRqfIGOGiZvtsw3
    FVKSju0pN0Mqy8bBaLWAJMWLjZB2mkG87uKql640yx/lmmIjFbQ6DpRiRCl/bsE/51gt56
    SnAZYVJLhW0WprFV8JJSvxp1JEx9LwTlr/H6RTATVeCdL8JMsCSC2mj+ACpJMHLx+z6zGm
    JY7uVAiVPGbvFsTy4HKnROXTQ+G7nzqF5/tm9UoPs/SXiEDnjoz0lWZMEKu53EjUzZCGS8
    2J11u9P/qNeTC6rK7P2BRfqKEUti2HdqXg17Xak48u8/Jxzu89zt8zVjiiJ55MeMqCOV+S
    kVa4F/ejGJIlEax1jHzkbcoQ8bmEB1lfM4CWH90jPKQ8NVWBHpNxjvbtorsF/VYo5/uUQC
    JMp7lFrMLKV84Q7emJgkaIsJp396dZrrlya8yJ5nhEkEFLOENDgGVV1eh+roa6vu74rVD7
    2SbT+3TddnGN5bj8s8BG40WaKvyHb+tacHMyoZxb07mAFP+cAduSvtRwlZt7KnzSZu9cMt
    aAGJAsSwRXEVQoJN83dFkxKp0ubmoZmA5hyBQevGUJ0otI/xoPR1w5XTQ8zw
X-ME-Proxy: <xmx:Mw4aawbBfMG_WjfMaml5iwhfIvHRtZXtByjpFOuu2WjeISWqVU4Axw>
    <xmx:Mw4aa03JUkqrTORJcbw_z_ca4o5Hv-Ka6hHErT8-SVw4ESeDpbU6vQ>
    <xmx:Mw4aa6gxra3qbQdT_fCioKSyxqD2kJu_w1TzDWmSOkmdU4xYnbXDDw>
    <xmx:Mw4aawYoJozzYmHa5xi3WUN3ol-Zo65dPFJISJdrCXyABO9lRaunZQ>
    <xmx:Mw4aa93oNarku9xXF1ip0-fojFtniYZaVq4Gw0mIvG6L224WCtewo6_H>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 21:28:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org
Subject: Re: [PATCH v4 2/4] submodule init: resolve symlinks in
 submodule.<name>.gitdir
In-Reply-To: <CAF5D8-se6+KrRqkw5Ti3FXHhfAOwDh4HQCmg0B98B9Heo_2vdQ@mail.gmail.com>
	(Yoichi NAKAYAMA's message of "Wed, 9 Dec 2026 21:32:34 +0900")
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
	<594eefeceb153141b84585b7a0aa318631fa6dba.1796245612.git.gitgitgadget@gmail.com>
	<xmqqik157h4p.fsf@gitster.g>
	<CAF5D8-se6+KrRqkw5Ti3FXHhfAOwDh4HQCmg0B98B9Heo_2vdQ@mail.gmail.com>
Date: Thu, 10 Dec 2026 11:28:01 +0900
Message-ID: <xmqqbj6tq37y.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Yoichi NAKAYAMA <yoichi.nakayama@gmail.com> writes:

> On Mon, Dec 7, 2026 at 3:13 PM Junio C Hamano <gitster@pobox.com> wrote:
>>
>> "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:
>>
>> > From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
>> >
>> > When GIT_DIR is specified with a path containing symbolic links,
>> > 'git submodule init' generates a non-canonical path for
>> > `submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
>> > resolve the symlinks.
>>
>> So does 'git submodule add' and this patch fixes that subcommand the
>> same way (which is what the new test checks).  I do not know retitling
>> the patch to "submodule init/add: ..." would be helpful.
>
> I’ll simply use "submodule:" for the title line and explain relevant commands
> in the body:
> ...
>> Overlong line?  Perhaps wrap at ',' before worktree_git_path() call?
>
> You're right. I'll wrap the line.
>
> Thanks,


All sounds sensible.  Thanks.
