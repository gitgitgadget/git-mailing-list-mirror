Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894106;
	b=IE5mDnWHnUuOcq2FrTh7wj/kEd2Xuh/TQoPsH0N4fvmZVrbIDKoJrt5/NE1oSaISFoM4
	 g/Ql9IMydMyEqpGRrYdRO4zwaISTGwfufQ5ls8smA9ZO9d2esXhCOlfmfnCbPRfbS+9Fx
	 1bCNKsm+CBatnU0CESNn5rXfaSLxeMgjQhs7rO2CgV6CT9QPIbh1zuWDbeKTgU1DbMwQs
	 YjnFKqfVu+yKlojnN/LvRRR/yChYsy2CDokmpNJuVh0Q+86d6ANVDL1xMhNFgkwRnk0tk
	 EFwnGd3I0Eeiv7koSKBdjcKYdWBjKtmeLuOl0UUSfTKiBHcntyvAfHJVHPNfeM2xEmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894106;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ooo9Hu23W1/vubQPltyQwcLKQkxaBtfgqXl0itKqGbM=;
	b=3pFcqR2D6aoUJOFp7H1rouP7QDAvgoYmtQpM4iXd1c5IX1P9q2xgG35KBrX4W6tp/LZj
	 n3K/eE2kTf3RE7L8lTMqnzg3h65bC/IfNP5RoZ2x7kzaK/LWQzIZHNY7jU5vgIHSIWzIR
	 JHcnVSRyZBBNds9rMLTf4WLMmn4S6mmYAUrQTrk7SzCBcPIHG0jlrHPGdAv5mYXRdezwF
	 gKYVjEDnpEN3c2eiZWkv3Lob3pW6XeLeKPEDHFC9ar6xH3vNa1zH01i9oCVWAG9w4n1r3
	 uIZpVlzeCCVlFSYFg21NntbF6XUbZFL25R3XTeeTEYdrqHtUxKVdrflVKNpeXv+hUpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GxFR0jps;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rXqaYI4F;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A661606A323
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A661606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=GxFR0jps;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rXqaYI4F
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4906A14000B3
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 04:15:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 04:15:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796894105; x=1796980505; bh=Ooo9Hu23W1
	/vubQPltyQwcLKQkxaBtfgqXl0itKqGbM=; b=GxFR0jpsZgYSFnkH6dc26AJfzp
	5XWUSmKPia9w3D/3Zkyp/0YL6PMeHKIIGp0QeC/61dmTIIcbl8GRwJldaMSqBARR
	WZ7boZAf2D9nhq+qDIzSu1GUJRb860Dg+bWdnyr2CBrl9X5axpoU1UImiKmlqowo
	UYEpXKg5x1HWXaTxt/nZhQVlXAJsKStFKCaehl6Ra5POF1qW+w/eHZ5z5bzBOILn
	zeVGrHYTFjXBMz7txBSzlTpmIeUH6oSWFE6vtjcbtChMGMUZT8cVf5cwr1keY0rg
	D4TAKm1kHle/nyJ493HU2q2ybrZN756S2J3Ty8rHuG/REclqjzmmj/4qRcjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796894105; x=1796980505; bh=Ooo9Hu23W1/vubQPltyQwcLKQkxaBtfgqXl
	0itKqGbM=; b=rXqaYI4FeNr2QXEj9QrWF30OG9qKuMxZMZkMzdKlQ7SAI8abEeC
	qGMSBOb7HWf6f8f/laFvWGn1aLjwNXj8PC6YuVQq+udf09jUFicyKi9naz/BbzJD
	6ZWsWNLVc+MYaf0bkNBVRNikCfvgxH5sV+AnFWxDI6umyIqp42Q/nyYx4km0yR2z
	Fn189U3JTKVIYJW7iTZlCqlGHsnMII1g9njxyfReQ/Nkk8vZLgYpozHG8n1LVgEH
	1MKoq1dxDhIWo/lWaUJwdFyoene4bgdDAq8iz7aqAtWGEE+wjY6/YgYObSyGoHHl
	/FizyF7NEcuFJqJYVFXeMtlj6pBxQnUC0Eg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796894105; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Kl2ar/COBex5hRU/XTFGS1LCPUN1R9nLOhVm/48i8BeSgpr
	rvbxoQ3K0DLgBj76whtQImjPLPPnodnRyMnA5pb9t1ki6m1qILKEkboj/flsZi54
	mEWdEGZneCJi3bMbjsPtl80H6rESn0mbc/BY8bB1DfCa3TrtN5xRGR/rkfZ30iJX
	MVhjigBSexLfuH5PJkEh+ObJPfOAL6fOGxTDQdpgbbi5ACw2dZBC+zlB9T6eZNMU
	+uPH92BGBvekpaYW8wAhD5RTVrvvZ5THT+K7wcXT2XqLcKqkun/PxxZvNfwS8Jg/
	Cx5xdbamcu3DJl/QVm2x6rIuLuGuVQ1OGBdVYEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+Xdkpp1vMQmNtChe0YDXWpbmqj0KGUfkHiI3iG/IhpU=:OvZrhGT2cf3B75nuc3wFJzuMUtT4O2Cj8gXGdg/zLF4=;
X-ME-Sender: <xms:mW0aawwAwC38wzj41g1TTO9zu7PWt722_FVBojm_a8UZ8sQ50l5eFA>
    <xme:mW0aa7vErB9ihxDt3oJ-odwp1GRY7XwUl0anLLCYDu9D2Nu8sV7Q8qg3VQ3M9fKTX
    p_SMyH-h07pp41sG29Ezqv_u1XuiVZv_IP5_Heh54coQteXGVW-Dw>
X-ME-Received: <xmr:mW0aa_vNMXAjkbZYhnO2GXUuB21H-yZapDo3IuVAevGMYrBCd61LFn9eEYdmPgBV2Wd8GQ>
X-ME-Proxy-Cause: dmFkZTFkWcdqCyw/BvMt718G7bNmjA/38DcmaZ0U/OyrTJJ4aPK8AFzICZJH73zm00cBdb
    sOqCPnqb1g2T03HSWyk0nGHO7iAH6ImZQe151sMfatASDmgsiX+d89Pl29j0DcbHItwpfI
    pfVrMbM0+YOgOdo3Fgv8rttPDwoRCQsL9NvFgi3l2M9EogoUwj2EgqoSS1E5zDaGtzmCI5
    ixRHBfA7ttIE2+q5QNQaSDoAe/oupJqFQWVWy9E6yBUvmGVHCd0pg9N04Ajg4a/aBK85db
    ittZm+tKk9ZwCvmiH2c080gMYgbbDEPoVtlHeUK37isXcgDrqcyv6qKPzhc9Pk3cQH1cLc
    gzPo2dOk1UVQa/fII6/kCKP4ISwI6bWriGpwMpY7nnPHeYCETVGY92/D5XhJ5OCuW/R4kb
    N1FmSyUh3pGcdjavMsOtdb/47xDmu8lzOF8W7r84lFPS6yQzEEAgPKlNJVEgIGgtaCApsz
    Kawan5Ftnpz+n0W1HJan8sIUo/vyD1oVp7nHqBVSxa5+OabWQhSajv6FRw/9z+5c6JT0ri
    GEtFEFSOljDqcCA/z8xBHQobPKQEm6FyjQl36aD64rP0GSLB7ktevQe/IuYCeX7vPz9yWM
    9sLv/oTTz/kyfnP4W+nl95HDSLV0Mn2xVhayMBFhh6b9iAW6Zv3tJWmCT6iw
X-ME-Proxy: <xmx:mW0aa4O5cvqkT9xOsohHiPU39MfTOxb5P-2DLqKZiB3Q8gRwUWtpcQ>
    <xmx:mW0aa10qqr5gJAocm1r_NxJIw1XHRJAq_qng6gVFuewVpFj-9qsShA>
    <xmx:mW0aa8MY0c7PYnsKSQFl5kV54pXQSkmO5EDwaUxyPMg2VHhMIOsspw>
    <xmx:mW0aa93G3UYI0tXkUmpq-7lHHJQNhxZ182fm86gVZjJsslnCmv5OHQ>
    <xmx:mW0aayW_dbt6jmgWPY4Iot3l5yLwhC26UFrjDYWaa0DHDM5ZQWAW21pm>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 04:15:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 339bb491 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 09:15:01 +0000 (UTC)
Date: Thu, 10 Dec 2026 10:14:57 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: ocampeau <ocampeau@proton.me>,
	"git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a
 requested report
Message-ID: <axpthk6CQF14p13H@pks.im>
References: <20261207185818.55404-1-ocampeau@proton.me>
 <xmqq1p7rui2n.fsf@gitster.g>
 <Ng0pV--YdwmeShxyi2Yx3xlUhnc9vGUMO96EcQA722xOCxCpZ-44nPEWFBCXo5XUjCx1VhVI_NrT4PHwuR27GiXJPSWbsjAphaQLmjv0ohU=@proton.me>
 <xmqq5wx1oimu.fsf@gitster.g>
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
In-Reply-To: <xmqq5wx1oimu.fsf@gitster.g>

On Thu, Dec 10, 2026 at 01:38:01PM +0900, Junio C Hamano wrote:
> ocampeau <ocampeau@proton.me> writes:
> 
> > On Wednesday, December 9th, 2026 at 12:41 AM, Junio C Hamano <gitster@pobox.com> wrote:
> >
> >> If you really have to change when and how the receive-report hook is
> >> called, the server operators may thank you if you give their hook a way
> >> to tell if it is invoked even if the caller does not need the result
> >> (i.e., 'push --quiet'), so that they can avoid the cost of generating a
> >> full report, yet still record what the push did.
> >> 
> 
> I usually do not reply to malformatted e-mails, but I'll make an
> exception here.  Next time, please wrap your lines to reasonable length
> just like everybody else does on this list.
> 
> > The issue I want to address here is that `report-status` is a
> > client-requested capability. While default git always advertise it, a
> > third-party client can simply omit it, which means the client
> > effectively decides whether the hook runs. That is problematic for
> > server implementations that need the hook to run on every push, since
> > a client can now cause it to be skipped.
> >
> > What do you think?
> 
> I think our "git push --quiet" implementation is buggy, if I understand
> what you describe happens with the current client of ours and third
> party ones correctly.  If it is a capability that the client can choose
> to ask or not to ask, then our client should allow users not to send
> report-status, no?

We actually need the report even in the case where we perform a quiet
push, as the report is what tells git-push(1) whether the push was
successful in the first place. So it's not necessarily about the
progress report, but rather about which refs were ok and which refs have
been rejected.

So in the end, as far as I can tell, a client that doesn't have this
capability does not have any way to learn whether the push was
successful or not.

Patrick
