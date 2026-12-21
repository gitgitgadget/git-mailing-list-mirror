Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852982;
	b=xz4uBddZtjhPeET4BjRjQlPUfy67XiXXBuu1NFg1b+fLeYGWxk71gcF9y+hd3aDz1n7r
	 zVXbDyk3gtcK82G1ok+gvqG2uueOVmsvT8qTmW3nNfTgOqgFjR4NwZtf18qMzc+XY61dg
	 +97+2bkxu8MzqXrPLzH+nzzWlLrD2nzXWPKyZxU/SvHo5xsV9AUB1b9SRHISl1A8OFmBU
	 EYQKf21pkABAOp8le8t3O14q2nw1z9UOT4XAJSw1hwEc2iazAOGo39EEp77AVDbmhhk3R
	 MLU7Zbe7ICevb2G7htdUtCt0W9x+LhnRjXN3jQo9YqTvXjgn5Hfz7u7kL2KKUUkt1aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852982;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=NEX6a5Wtkb8QjzkJEwRxgYsjjhsH63IEbl66vqjN/YQ=;
	b=VTUNtlFjVHXr3YU55ch0fwQmkZkvsJPXElVzTGTguNO1xah/q1D2l6CriuBdcCsuxwzW
	 lSSlMQHMaeJCElI3y4u6KfKbdAaHCxAkm5JiHa2ssNHoURWJ2nVg+v8XycaGZjhD1O6TC
	 fDYTUqboAbUhl7b9JlriMD5rYp9eGXhoHLdyXloH1lCWNo3Z5OaC5jREMLhlc33dpoNxR
	 Chj3iPFcAewcOjDUcq8XMCK7JbkaXW3W8Dt6kjeVBL7zg1qMjSjZL8jRPRQTKyI7qWmmI
	 fdoD4vwqseGb0UeHX87eA6ooCizi4IaI3qp6SomeY+G7hCPY2MzZezy4CohXU4Bwdtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Drf0oQVB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ot0g75cR;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6E9606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Drf0oQVB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ot0g75cR
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 224027A00DE
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:36:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 06:36:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797852980;
	 x=1797939380; bh=NEX6a5Wtkb8QjzkJEwRxgYsjjhsH63IEbl66vqjN/YQ=; b=
	Drf0oQVBecO6g2U5qtAugr8o9apaSApGxU+nJ9A/n8xDloItEMTf56aqby6kDJq3
	ZJFpTxUbHTO4e3f9X+uVZQNNR1r0/t0qSAakcxApJLqL8Ls4JVe6VjMo2e5zJN4k
	dhUe5JtEH3Dji1GCz7mPqwQAE78vSgEOcG4OXNTmkAv/Ba5xPbkFtySpJzCPejX1
	HngREB6edjtga5WDvt4t1g2xEUlURXO37CpvGI4PvUlEr7tBtYGD03NI+4fKiZAp
	RkC3M1lR6jD9HNxP+wfTZ8q9ccPc7zi1l++6bewl8AOR/5sMrN7V4looUXz77JN4
	H0NsEFVB0Vv4AuY0QCgIKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797852980; x=
	1797939380; bh=NEX6a5Wtkb8QjzkJEwRxgYsjjhsH63IEbl66vqjN/YQ=; b=O
	t0g75cRDp88Dp9QyfYWJEjr/kHuG3dTJkrciYkgmVx/NE2T1/SMsegHRiQ7p+QXa
	igJ/R8cfd/1YLInR/Apf5jGhbqL7L+d5xoqrxc66jAVhPQuqivnAUWEWfIiHtETu
	ZCufJprqy7a0VEdGWFel00hRD8jFcPEr1N94l2FksmcUnh7oFoJjEolKaKZDmrGu
	NFsem7L1kYbG4oekEGw7dqldmy11ONaMkQG85m5zqF1TQbHBm9qr35KDFYBxBOKK
	Gym+YbOM2fKrBraEEb0Aho8UGKDVF0CjJ9TapnHcJet6oSajAAOeqkdIeZ7s/zVm
	MlPiM3blzktZ4NJ5MQ5qw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797852980; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:eJj/chKHo1ujKmfCwCD38p3qvEl3pZm/gzclg/Z1EQehhlt
	cM/bv7aFuEDXObvhQPUbCHJRgg1zQC1MpGSBjdf8IK3GDYxPFIMuz9LHU+KYzJmt
	bFZW4zZ9f9BjCKKnlZYlmH6QXQXpOSAhNUWLWnSOfi8D0DAO+gQaGC3Ud98m0UM6
	qqe14sDPY8qwvanuuxQQh3Q1Il5JvhFayWiOqM6H6uuad73wRMR0bMJUsUTaJy1f
	ll+n6SVe9u/4d4AYF0GQQKPN/rhUCHt8vU2G5vR//YNfJ78Qw7ol2aYN9L6g9P0A
	DWA4m6lCUWo/dZuxbXajPYFoHg1n1dcNqfHwSJg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RunrxbsN4Yg+XvSshMrsrWpfMtZvmkighjJdjcry/2c=:bUiKwOoawr/F7GddUrNPsBmwaBC4NEa98/q3FLlSLL4=;
X-ME-Sender: <xms:NA8pa7W0ucmEp4OvA1lz3EtLSjTNHkfsfaJAKA5g6TkSKegsDfaVwA>
    <xme:NA8pa7CGGvvqzD-EvhkZrThg-9Yr2ECHEODHEBFmQ6QS3dttyPHzKaY9VUJjeq1z8
    GHQH1CQkFEmjmP9S6CvHLZP6NDdUIBzkW0rfLyQ5LvvzO14TEVCyw>
X-ME-Received: <xmr:NA8pa0yBC75BcjHyNE01hyj3TJ--TcZyCVFtFPkeAEzCQMsm5AwTHw>
X-ME-Proxy-Cause: dmFkZTFwdF8XzWxgDwXldPT2Ys3VCCHLUnCav962M5cVJn7m9JBZLLSSydGgpKFa99f4w/
    Nw5nksYGFdCaYVI3KNHKbbjweg1vF8yZbLeu+jyUpvy+8ObaRsb+iMRFLOBAp/G2yj4nSF
    mfMYYjAYam7tvxdXV7MD+BOzG8lV0TTC8XyT4TJY0XqpJpoL36XoTpBUi4YzKXccun9HNV
    yurw+QpzHbCeSy4nIOzDM+V5YPGxOWbQh3mX6vZEI5U5kkOj993+mj3CBWF8ktYAginc15
    A0Gp9+UwzkyKB3UllkWoKGW2IuWq1DWrIFN999znzl4l2ytIM0T5vvMuNTklRJjJVnfCXZ
    RmeVeCPZxhpivg7ENbffLvZgDDw945IGhdUiS/qxwOjT0tAh5aqcZz6GkUbuPCGkjqvtsS
    yjlSf2OudDXkff6DQJJyX38r2ZUEarJlh9p7b+pUm5y3b5rQfpNEPZOmo8eHwLA8p9XstO
    Ha+fXqZSgYxWrbdRJohOmqXdD+xU2MGgcuvlCeSIuWebrKNs9cLUaasV2EM/4pibLOdRqE
    XgrzMX96r1oZzHZMrukNcpWSoAp6Ml7gvSIeuu9ecYgMZs7cZEczlx87pQoxdXhqAldsut
    oltm/vWZ+LeFRTianaCIuYm/Oqlx5DTqMcQwULZfPR4GXYvEE+VsjYSJ1jbQ
X-ME-Proxy: <xmx:NA8pawDZ6kMSSA7GPvyretADcyaDfmzLglVLb6JPkQm3tAocFLMkNA>
    <xmx:NA8pa5bgVWBe02thRwLTnEk4ol6P9HVThLazCDZw9ReKyPkx6UmbBA>
    <xmx:NA8pawjlMFXgJ4D2hnVlcrcFxuGL0NZqAG2xL4dwQy6uaa4YYbkKqw>
    <xmx:NA8paz6-ybR0RTDumg0ex2gfn2hZIPxB7l_EpEACXtsuQqTJ4Ukmyg>
    <xmx:NA8pa4rF_WdiQrcQrG371VuWISoPguJXmk4bELXyQKpB_WbOasGsrmny>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:36:19 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 17676fe5 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 11:36:18 +0000 (UTC)
Date: Mon, 21 Dec 2026 12:36:14 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Toon Claes <toon@iotcl.com>, git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
Message-ID: <aykPLulGKJhs2usy@pks.im>
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
 <87wlp6ponz.fsf@dev.null.iotcl.com.invalid>
 <xmqq33rup7qe.fsf@gitster.g>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <xmqq33rup7qe.fsf@gitster.g>

On Sat, Dec 19, 2026 at 07:03:05AM +0900, Junio C Hamano wrote:
> Toon Claes <toon@iotcl.com> writes:
> 
> > The "Documentation/SubmittingPatches" document has this sentence:
> >
> >> They can also use AI to help with debugging, or with checking for
> >> obvious mistakes, things that can be improved, things that don’t match
> >> our style, guidelines or our feedback, before sending it to us.
> >
> > Depending on how you read it, the "things that can be improved" might be
> > contradict to what you're adding here. Maybe that phrase should be
> > rewritten to something like "refine the code changes"? (might be
> > considered outside the scope of this patch)

Ah, that's true.

> Very good point.  It is a smaller change that we can make before we
> agree on this new file.  The intent in SubmittingPatches was never about
> allowing people to write "find typos and thinkos in this foreign code
> base I do not understand and I do not bother to" as a prompt.  It was
> intended to allow use of tools to fix typos or thinkos in what _you_ as
> a human wrote, to make it clear that it is not our intention to rob
> non-native speakers of spellcheckers.
> 
>     ... with debugging, or with checking your patch submission you
>     prepared yourself for obvious mistakes, ..., before sending it to
>     us.
> 
> would make our intention clearer.

I think that sentence is becoming quite unwieldy. How about this
instead?

Patrick

diff --git a/Documentation/SubmittingPatches b/Documentation/SubmittingPatches
index 3238a339320..f30a01dcde8 100644
--- a/Documentation/SubmittingPatches
+++ b/Documentation/SubmittingPatches
@@ -600,10 +600,8 @@ We strongly recommend using AI tools carefully and responsibly.
 Contributors would often benefit more from AI by using it to guide and
 help them step by step towards producing a solution by themselves
 rather than by asking for a full solution that they would then mostly
-copy-paste. They can also use AI to help with debugging, or with
-checking for obvious mistakes, things that can be improved, things
-that don’t match our style, guidelines or our feedback, before sending
-it to us.
+copy-paste. They can also use AI to help with debugging or reviewing
+their own patch series before submitting them to the mailing list.
 
 [[git-tools]]
 === Generate your patch using Git tools out of your commits.
