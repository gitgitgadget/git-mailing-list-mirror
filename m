Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879285;
	b=iCOrX3l74cq38Od/Td6qUAT1CgGupzAAOxlXny0fvmXf2oz1zoiv1+ktv4pHuqQQzKZq
	 aV5PM5x2RQ/zYRDzlrZr/8hueVuBOn0zvvg6/8dshqZsI3HC+hFe7P3D9g7CztdMYgFfW
	 869+dg1+2lovfYwr269Ax9LpA9uoJ8x+j+UQWW2wI6z2cABt1P/lUZffqQ8tmopZvLRMC
	 PQNVzRAXWulov5974aJth/bAWXPcwTdqFR4g+9w0K6u0Iu2WLP1kSoYi7MCeawRPI8Uo9
	 Ne1ZuNEi+L+gXxZJFRc0RzyEK+oNwMuoltAQSYlUnTa5AHVPucahWVPMw2r35/wBhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879285;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kQXi6o0J30tiQpmSgb3+Sdh1hE3Bpo6F29uSLbKy0wQ=;
	b=M9Yb7AFtgcP0AyUpUpDDUv4/zV4DvAYWb5upbchVRdgUOLSp3ts1ckU92T4xSV7o/c2v
	 xlLyywe5csgUjVmGtpQnu3jw2uk1/cuuyWyrHYi9/eZ0uVnw6tz3tqodCKAR11Y0XDTuq
	 IcVzvfRtO7gXLPWBfkKVoFUvMn9VRAoTdCh74CJRj1DAH4o2yY7W4sZ6jYY4sTM2XKKu+
	 fgdhigr5H5T9AZdQ4ZUev3h9WF+VHjzpxLX5zL4WR1UrosIhfoNgbzfoAfU7pEOE4FLAo
	 /IoLUjftT/RftJ4Ghvn23sG38UBgElSLn0iIjWaXmWipqFrIsOa8a9YHjgUk7BaP9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Qs46Il+e;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BlQBSehP;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43302606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43302606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Qs46Il+e;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BlQBSehP
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 909EE1D0015E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 00:08:04 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 00:08:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796879284;
	 x=1796965684; bh=kQXi6o0J30tiQpmSgb3+Sdh1hE3Bpo6F29uSLbKy0wQ=; b=
	Qs46Il+eTfj/NS5NRsir8iBMlshTuzqmLop12NAeGLPDHB13n4E/H3wJM29rZhYL
	wBEYVSyIMzCTH5cnVmWm2uoCCN9hU0kT1bGAqO/3YElYoiQJ5DTv/eT+hmNVYovi
	I60AGg5i+6hEHpP7BtNZjyRbQlFTVqpZUkNAR/n+9/dkMBC7CxB+uXDsaZ89nmqu
	n0wbEcRcZfvn4wJma4PgJfprCPE9RjntWqByR+W8Qh/qk2VN2+2gmPIKRr8E+pLy
	vFzansljNUQNkhoTz/Pm/Jdk57kYBbhqLtWVLI0YW8HXzYGE3eClpF9KcqAts+tZ
	p2+w0VZfxuDZ1mcjKqQv0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796879284; x=
	1796965684; bh=kQXi6o0J30tiQpmSgb3+Sdh1hE3Bpo6F29uSLbKy0wQ=; b=B
	lQBSehPXhqyEATdkZ7snYCtbPBNlXss8NIkpIuiyFlJyGjQSssjc+UBVRi0rCAS9
	FHf4ZPhY0IUk/exwVdXQ3hvSkTN1vUy8+bvfUNlSttdPdS6V+yWtNASagBoHOLF2
	6euyMYJp2PctwD1Tanb71xZW6nIb3cdVTP7BubqgXsrQi1DE7kbI2R/d2Kja5UoJ
	wvyKnOyDGQBxX72MMJJ32VSSyHoG6jDSpbGIJz1XJRMLhERuPCqXeTnubhnJQOvy
	zsSGJonGkhNkHq7q5iXLelq7rtxBJ0Fj428gaFyJiw8WeRSauFzZj78N9qNlQ9gn
	e4JIWMi1e8Fem2wdBMNgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796879284; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rDFNs/8gPKIu+D1ys7ezAu5/9KilC4SBtCX6p8LlsuBofsP
	JBOrQsKK19hb0+XX9zKi/lzFVMaNcuyC1Ek8tW+8GYk8jpsL82hfYsjgC+tDKwHH
	Z7idPx29+j9aqJjZmxSJ2Jiyv2uRaIBM+lq4SufoFNj0kDcrrFaEgZmK8O74+mXO
	PP95Fdv7NYU8nqOCnyJM/TSElH+32lNGP6Yr8WeFsX+smDdlRael7skMM5uFrgCY
	phkhApkTEIyvHPRRN4ka0FmjgpyJL2YlIzY4h4ZU7E2LFqToodVEZal+CFiKwSfF
	XslYIOKeN07hIc/1N71jWutkGJDtp38IfX9avfQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:1Zr0T0I1x8VaGiDzhGLdKuGTqiLf9H4FtB/NqMH1+4M=:x+PIgHeJCAnyW+Vj4Jt915SmqXkOZNbNGPKP51YDCio=;
X-ME-Sender: <xms:szMaa_OPIPuxpHAEGtJpjQMBH1Rcfi2carvsfSALSSgTMGoi-wgJZA>
    <xme:szMaa8h86c6e3zVnJeMLm_j3r5l6x_044wcRsSNf95nLO-SyxJ7xWvmU1ddjA7u0h
    JPMNGQ6J26Xxes5xejYCJ04aqTl4mqkDF1y5Fbn8Ct2YPgQ3Ou->
X-ME-Received: <xmr:szMaax6mA9-A5947-88Asly40wx6hdQANfKe_YwHd_xEfGlaNM_TGWmEBix9F39-Ayprf8u6DYhIVLVvnTlMsjOcfM-gCA_rbKVL>
X-ME-Proxy-Cause: dmFkZTGuo6AOcUm6OWMisoNjFjOCfyfkCcm3oc3C95XoBVBgXOMB15jsj99tayV7qyVvvc
    +cPMpoD/KKXLlhd8MNbTNuy4Ep6jD/XtRDzTFGHEbqO9UG8S7Oe66jbt6uuLVuXfMEeYfy
    yHIPt/QDrKKZdR7xmhGS7Dzg1W/hv6qOVDhL6ErcIbobwpBAp+ZlqDOGvfMXu4Q6YXd9VN
    FyVpYrBstlNkFGSSbrl3OZE16FS65E/Jh+HAe+gXnvBULmiZN8k0y0AkuBS0a8BVVV8BQJ
    ikNHzzxnTylgSC0GRpm0C5y04UAX03ci92JfPGIILLUTrnwnsk7Bianaed4CTNDD+Hitfl
    iHJ0Hiw8TBFLzqO/JKZ7N2e9pFhhPVGZ5/cpLpfnPxJtMOdE6oUwFugtHOXK/cvYL8alSf
    Ao3f5fvip1wBAOJXztk4kWMlZ2+4BZhZpom+g9i+GGWrby0icRdZQ3lGXW0sRgaQG73R6T
    Vz2Dw1gLSig7rlGjKM0VEndZ5Ow503JF0pooyWI3zrG2h5LgqnaCr7Pdr222+KN9ws41Qg
    FSD3R4FUtWvLV7e5NhjzIekJgMA8y9Jblr2xlsX1H53nh2A711GyCjvNeHuN9Ui86C2e6o
    90gLBhMDPFgtS7uLIWbernZMmI0dwdlrpP/tLMKOGvOUogojdl0vzzaxxKyg
X-ME-Proxy: <xmx:szMaaz1kAXFSj2LCLaL5ThnB1JZazujPrHpQdFk94zeBwDRYPtrlsg>
    <xmx:szMaa8urYi1rkDxH44fRppM10HkevffeaPeuSfjtksgldyjtvcHnIQ>
    <xmx:szMaa549IXTwuMaphU_1Jn-mrrK5ayuYguC8nxCSIaTSSnr75KURSw>
    <xmx:szMaa4csMuruTS7L7wEUHek1O39OsoiHu1ZoP_ht4rhiFJ_1gXaUUQ>
    <xmx:tDMaa2VK56BbNsJFsRZN5IImEDXz-rbHi5vICiZoShht37wSbl0EnvWJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 00:08:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  Phillip Wood
 <phillip.wood123@gmail.com>,  Jasper Mayone <me@jaspermayone.com>,  Tuomas
 Ahola <taahol@utu.fi>,  Harald Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v9 2/4] branch: let delete_branches() name where a
 branch landed
In-Reply-To: <CALnO6CB1pj5D=kUi59w_O=kFQmGtAgLxekka_q39Y5ShcNMF3Q@mail.gmail.com>
	(D. Ben Knoble's message of "Mon, 30 Nov 2026 11:18:25 -0500")
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v9.git.git.1795184664.gitgitgadget@gmail.com>
	<c4513f9ec1315c34b7a75b95bf50bba59043c274.1795184664.git.gitgitgadget@gmail.com>
	<xmqqeccfpacc.fsf@gitster.g>
	<CALnO6CB1pj5D=kUi59w_O=kFQmGtAgLxekka_q39Y5ShcNMF3Q@mail.gmail.com>
Date: Thu, 10 Dec 2026 14:08:01 +0900
Message-ID: <xmqqse05n2oe.fsf@gitster.g>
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

"D. Ben Knoble" <ben.knoble@gmail.com> writes:

> I see this approach in subsequent versions, but: doesn't this mean we
> print "deleted…" before actually carrying out the delete? If the
> delete is interrupted midway (or after the print-out but before
> starting the delete), we inform the user of an operation that hasn't
> occurred.
>
> Now, that might be less confusing than deleting and not informing the
> user (if the print is interrupted in a hypothetical reverse-order
> code), I'm not sure. But I find it a bit odd to say we've done
> something we haven't actually done yet. I suppose we could move the
> !dry_run conditional actions *before* the messaging?

That certainly is a thought.  As long as we do not die() for reasons
that we can anticipate ourselves and end up not removing, I am actually
OK if we said "removed" before we remove.  A user who does ^C after we
started working and we said "removed" before we removed it deserves what
they get ;-).
