Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975502;
	b=gCWoDpnlCAbm98sKs9sIikHkTrO3E3DfyzUkIleJhZbN+H3XBmpKkc68QvqZnOT1++bo
	 X5KIX4iv+cDYJ7ynK1ncXf2aNdFJOBn9BNS7KjHYY8K1Xq0OqZMQMoTWhT7vjO63nAMMe
	 Q4uPjtzEmvWazvPuEc80lZTNu4XjxN528vJxV9juhgGpiSM8xyl/cGZNQ+2wD6hokVCA5
	 ssB24oK6mLGkV05UZk31tHSrvsToR0gGTXCQiEO7o44n75id4KZ7rjCrxDyc5B4KfYaKB
	 s5dKbMTmUmNmiOMRBGRmKLDxaWEp5TSj+dkmJrU4pKQloBLzkjAY4xhdbYymE5j02qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2GVkTWgLVWvRARUB8/9e1S0tbyT3LuHPeW+rEyhGb84=;
	b=iH3bIPB/bv7omIN7owdpQLxXC8xY+fdcaGBNxuFjLcHgDHE+Q9pGTg3BgouxWUBE/AEQ
	 pr/1vDm9JjiMfwmtFf9nfHf+iyeIzTD+0VHIi898yAhk0bcI1IlEFDAcELvojMIrg8ai+
	 BwMBcxugVgOSoqqOr485ureGxx05ojXvm9kBcO4dkcyzmwzH/ii7kuayVk9OFdo1ToCwq
	 xxbajQ8XufruiBuhhALUHDLOtV8tspFBzDqpnNpROXQGAhnt2Jw4dSsJ+CNNd5OhHz+vH
	 3oa1eaxhIyDsvD3DfpDL8Kx4jvim1ar8HdfqRNF2oTSAycuWBi8D9zo1dpthyJFhGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Ucuicq6r;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v5yDgF58;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5A1606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Ucuicq6r;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v5yDgF58
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 842A01D00189
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:38:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 16:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797975501;
	 x=1798061901; bh=2GVkTWgLVWvRARUB8/9e1S0tbyT3LuHPeW+rEyhGb84=; b=
	Ucuicq6rHshHPZaNXR0w23mcmSHNMEHa2Ag/p1ndH7H1cjGlUBmhKREIRDO2pbxR
	g6RdJy+U/9LGOMyS4YEgmCoGtfyygwlf3vzjK/MR/iL/MQZD5ipGasvXiXFWr9Ld
	HTPyLEI6ZnkTAgc0isRo/MwxKz9Ob0LSQBvbN9BlfoCQIsG5/zgMdF1fyDH5vQQJ
	GX3LpEURGAlCUGC+rD9OR7CCukcDBb18F1YnX/hhGZjMLGufyS2PgdbTZapnVhOC
	RllziFQbqaflO67CZtjeePnNU4tQMxi24DdXFBrWNCRyZCn/N5p4iTKu6epiRPZR
	2GmSu6v5ueTMaOKU/XLOyA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797975501; x=
	1798061901; bh=2GVkTWgLVWvRARUB8/9e1S0tbyT3LuHPeW+rEyhGb84=; b=v
	5yDgF58wGTCb+CzDuWOZGCLPeqWGaEyUqYARaaOJnaJ68wlkGWPxjmwlHKeh8ZlQ
	ProgaR23r/SF538FmeXSJ+p5cEd9Flo+QcWd2bGgXgl/Nzy9w1fgcb/ZMM9/QkY0
	iGUfttKnUhVvtnjNb7z3k9SeQGujtPjPhnAxIgpRrdUpD0sToUQlyaqDVE5c6PSh
	bda+2AdG4p9EwBFn+8Tss+96UemiQM5WEXfVwemVa9Dzg3VXMnkEesrphkma/oJb
	0n8hI9T1zo3+Sj9iCEvJ6MBH9CJjXVuYG1mJgvDYdhAS6xUqnyMyNHEXj0t+meER
	oJXsbimN0CGKA2FrQ0fuQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797975501; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mk62lBwOzpWIIz9Lqxjwx8SWGZBm8GUR5JwAApe7imKBBEv
	RIjoiM9DqCIAE58Fezs2dlVWtg1Trpq4Md17hYNNHAeHARuXEkIxoo0pXrApkdpX
	vAND+UJoWRRtTODW4US0E0MiEbPPP0tJvs4hv4rVS+z6Ir/KfIe3UwZGDViMmfk2
	8YnaB9CrrCJV1RreneqzU+t4N041aG7ljqf/eoY3MUIn4GDL6+SdKpW13oKSDWjJ
	Iw32AHQKiimnmn9V48rxmBpyxUiMeoR3Y4eDDIzQ9OPFq2P1ZV4X9Ur0irA2mO6u
	jyKcfQDueBvHZmyfZjNHYTL5ogOcvb8vKKrNnog==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:05Ri148QjYZ1Bwl9/SQzqJHRO+Bi28uiM3xkrWx1+s0=:SlqLb4SXyH4RlndgS3JhfvBXRI6INgpBuh0Avuc6ih8=;
X-ME-Sender: <xms:ze0qa8BoVoYaqM5gZ4L7SpG97U9W3miNcGzDn_lcRRRwWhGYoFiAjg>
    <xme:ze0qa18RuZdBOsvVMkpHuXENJOemnIlYP5DmOtW8wBN8K-PmzLBUl_aHUPLJVsmek
    CFlS3HfcH15oL6tbc2wL__Zi-DdAO-u0i2SBOWebAXnbEaoZUgy>
X-ME-Received: <xmr:ze0qa8_HeXnIRZuT90RX063n2X_8jwM58e3QcAb1ZvqnpIslNHonDz_4k9fB_dP-mVDFs6PXNUfQGRrb-uVkXwod5m2WxlaffA>
X-ME-Proxy-Cause: dmFkZTEzo9RNFbts+po9mLBnGMtk0Z6RzCiuJm/S/k9RZIZOokTJug1kCiK/ExW5fziuzq
    Ju1rCfUBV/mktASUaofqermZiczq8fpBKM3WoGxonnx8IVfMN4eMoJ8XmZDNSvnGGdGQfd
    6OuFsAGiA2FoxX8kN/82BetmfRfGIVerD0Cj5uM+XNDZGdfxK/3hN0BiUbajUj7BNKXoC/
    oPHcSGHlyjKSKxo4LjZ+9M57gteNziPA4Rt7fA8LLkxru8GOctCKu2F1dXxAJyY76cMtpb
    58spJGi2F1e8Nco/t1nVl7BKQV79/njhOTRX2quNZX3+MBswIvqGBfFCfQ2Zo4Y4/JsHQy
    P9yabIkOM+EPNwZZA+CZeBwmjSB4a/EV3ODaL+L+8ZMlxjwtkBxIJ0mIHhF/5DoLePG9Ab
    HiFFe2QcaKhLkdB058CscdmVw8hbPbQ6Ww+LLaw8i11HTVdtaedRiRe0I4AbVmsmGxgTW+
    XfUYZzoNX2vm7xR3b2BipLEV3226FMoWE7GBgm9+tPR2yreoESrlA09R7m//92q/oMpV5n
    wSX8dSnak/cR3OKMTtdEquJqyThZ8g+vl6QINHQT1MaaT327/cGnpwhImH9JWJ0ZrLrYX8
    Ykb9/GXEw4Pu0RZnb9zS3qzukjZq+ehXmuzDU0/fSo9rdq5M6tR9l8RZdLvw
X-ME-Proxy: <xmx:ze0qa8eQ_L_gPW1s3k3r9bHrHLTozwikHJjNl7G23V96pRzxyLEhzA>
    <xmx:ze0qa1HqcRzHCfgIjmdlDVOwhXb_jVzWyASFQoBSsuExmt5mY2D1HA>
    <xmx:ze0qa6cLQ8AH79iJ-xu7-4bDYcvclIodntSsa4Cle_rPeYGEjs8_9g>
    <xmx:ze0qa_EJyxYdKOuQ59MRi5xDCr942h_OIf6u47MeV24LRh7r364bBQ>
    <xmx:ze0qa1-Ip5oBHldc5AIOuy1JRL-PB87kDScrc9uEKsvRNPUl2Yvylnut>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 16:38:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Divyanshu <divyanshuchandra9027@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2 2/2] t/lib-submodule-update.sh: use
 test_path_is_missing instead of ! test -e
In-Reply-To: <CAHdrLsFLHZ2khvuEHRMv2Z9D2wxC45qQtKSFHNkyqJ0ikj5ZYQ@mail.gmail.com>
	(Divyanshu's message of "Tue, 22 Dec 2026 12:26:57 +0530")
References: <20261222063429.74690-3-divyanshuchandra9027@gmail.com>
	<CAHdrLsG3UmohsQFiamye4HRuOSJBtfu=d1Zw6v0TApQgv3KZ9w@mail.gmail.com>
	<CAHdrLsFLHZ2khvuEHRMv2Z9D2wxC45qQtKSFHNkyqJ0ikj5ZYQ@mail.gmail.com>
Date: Wed, 23 Dec 2026 06:38:19 +0900
Message-ID: <xmqq5wwlt2r8.fsf@gitster.g>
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

Divyanshu <divyanshuchandra9027@gmail.com> writes:

> Hi Junio,
>
> A quick note on this patch: I accidentally left a blank line between
> the "Suggested-by:" and "Signed-off-by:" trailers. Could you drop it
> while applying? I'm happy to send a v3 if you prefer.
>
> Thanks,
> Divyanshu
>
>
> On Tue, Dec 22, 2026 at 12:20 PM Divyanshu
> <divyanshuchandra9027@gmail.com> wrote:
>>
>> Hi Junio,
>>
>> A quick note on this patch: I accidentally left a blank line between
>> the "Suggested-by:" and "Signed-off-by:" trailers. Could you drop it
>> while applying? I'm happy to send a v3 if you prefer.
>>
>> Thanks,
>> Divyanshu

Sorry, but I do not quite see the point in making them into two separate
patches in the first place.  It would be good to have a single patch
that covers both -f and -e as v3.
