Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974256;
	b=ujzDcPy/p+//TfyF1AwixJ5hj7TUwHcv6hL+rRjKidFL5SfAcxNwan9NnYOE52i6lYzw
	 OBBaQY8IciTgTa4/U0h+3lElN3d7NHkoueA7fX0PBCo1hxwjNsyghLYfw39PeswnSD56i
	 GwBRbWcyNWvmK+HYNKeIH3GvFXILVOdXj4GqoJ7LJqZxOs7EI0XmOr0Py6/ykIzg0prvF
	 XJk+9TdayDV7ISNXjhpHimMsmBmLo4DpsCEgdDWko+XMYGjz4LIdCyCwObfb+CozalX6Y
	 6x/NsJ8Z2gJMt5CA01K/HxZE5lC9tlG49REar/Ob2z2g0QeSe8yZdFmmqks7q98cRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974256;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cDwEBFySPodyJwl88suE8jBw6el+2LyY0z7NQMy2VJA=;
	b=R6mNkw5TbqnC9OCiTMcO5XRBqXQni79Dx8cDDxzYbcgn/UaEhjcnZSmDlfF1NwhT5tBb
	 kMuT3IkTlwJ85LheL9s+Ip1n8OU0N1NmgsnlEb692UOV5BVkrktix0CPagRY7uMijlRI7
	 BYuXTiu76gOevNpLYjxCzNTzuPmWKvyBBobIZcNBxC/9dWzzUwgSAm2jI51l/D/4yxlfX
	 qiIMudyePvoc+oGMZiMenQwefZUp9K+vVzEkluxQHGaCqV9eG2n5ol4P7wFUBrj8uTy9E
	 mREDYMKTrQWppNq8FB29nJ/jpDdZx9WpZ1MEsdn0s1NNwFg30BQxQvovfixcMGB9EVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=IHkRhoe+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Jtx9N61u;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF817606A323
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 17:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF817606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=IHkRhoe+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Jtx9N61u
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id F102C14002FC
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 12:44:14 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Sun, 29 Nov 2026 12:44:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1795974254;
	 x=1796060654; bh=cDwEBFySPodyJwl88suE8jBw6el+2LyY0z7NQMy2VJA=; b=
	IHkRhoe+gY81qKJNmYeEL6ZCMjlO0bi3HPXbwiyRQfyrM1ZH1/9canOGciwTohdx
	G9VCG879dy0/lPTKmmdBnsYsjJpzZ9DVfsTAyVEkid54BEr1JkMMUR0fVn0kX4c8
	DhRYgbuY3L/7g6A+aZFzpDBQQvYDdQzT8p48zYIveeZE3eyF+9syyuNCWc2/y+ca
	wdlEw2r//23jYjw3spjOWpXbD47lKwxHSHG64WwqK3CYataVRWrQD4YwY7oBRJbz
	n3tg7EL1RCSymuwvePeatOyOemG0wCs5WVd3RwTVCIdjBT1ab/lZZ3Keffiwidib
	cFx/GS9HPFqYeFstfEtjOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795974254; x=
	1796060654; bh=cDwEBFySPodyJwl88suE8jBw6el+2LyY0z7NQMy2VJA=; b=J
	tx9N61us2AquGHCX4JdcMpe3Qy2bD3l4IoxoEwcZM0hTWqHZjUN42RDBiROeWhBQ
	e0zRaqRiJsrDR+w1BY15TU4wflKNzo1XoQQa6aD1t+rCiYVKKaeBNnx0ceSMdZ3V
	bVqJue3w4aN9z+aQT/R/u7vI26uLAKWnXzyVCdNNxeOYD94+bdBDWLa+suW/E0qv
	GbjiXqU6afvt+79H6zJ/dsNnE5D+Eu+6bdEv9BxV2Fq6EOml3IX6PCMCXHqm2Ar2
	mC5xzLUO4px51hb5RxCx3TDxxwNLXFte4GMJ8xSVRQcJZc/uRsbx+cY7RswlKcSf
	KwJtWZFQOjYN4nQ9uG7VQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795974254; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:VCBg6caTTJ/hzj9X6c24kZqF/HSVyrU60Lc6FnWuLjfnYLH
	0YwA/DXq89L1/J+I6F8kQQpMUVpCC4OwJxJWARh8RO4dgQXZbLykKtfLJPZ/fjj9
	Rwkcp1bk1203YZyGnzCCd6jJcVVmZCQzD6b3NwC9FRfIFoGp1brhSJ5DND+PjY+N
	uNaeADwbHP1yOmFRi1GuXM2HZkr96mqFWNN8ZySSK5IV2r2MeqU7b4LkSeYNT/yv
	mP7vqEmLLB2TIt7yIeF2qwJPjTpZidxmU/j5BMT42N88oXfBIWZ7jXyII9FTX/Lf
	yy8V5PT2vWFIcd2p2JO/5X6xZsCae81oghDzO/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:v5Tgo9NZYa6t/4M1EGXi7uNN6yObIGFAXBjZaxJ7prE=:SzpbNgtFz0hoHLZwx1XnJH/pbUWK2eAYsqIB109gkV4=;
X-ME-Sender: <xms:bmQMa3iCuHB79lD8AGP4dfkhlAIjQAUQq7lvBIIeQJOoDquSYgOmCQ>
    <xme:bmQMa7Adln2Gt27d4Rl0ba9JTJ-LImGDVUhpVyMX27WskAMzJOiKC68J6oIdtNgZK
    GykZUw7Vcc9rnZ0724ZJeTBKU3tVVoQ35cwf3u34RqNJ0umY4AQqg>
X-ME-Received: <xmr:bmQMa8HRwMONyaVIvmD3MJHyno5fLr01kLumKsBkzVFpsFsPY0tI_V7EhG0OmNi4lF-hDNS6fE0xyRkjot5gVg0mgWuiPYe4Kg>
X-ME-Proxy-Cause: dmFkZTE1FuF9uYjUGhasgYc9AEFqnmz1rEM8tudQ86eEmNwKT469daD667UKfsagxKG56r
    wNDuKucXWE02RrtxTsbSP2J3/7dSB++I/8v1RjnQi/1pA1qdPn/5EbJ0PCzwCZjW5ZmzKh
    v+UUMiVvoHzNGg5CHzs8E6vfGVUf0Ok5Q9zj7IXiK7VEworTTxzpg6vgWmFUmx+f3Cn8Al
    mzokiS+woWPOjH1ljxut4xoEmYvElXHdrSbSZ0u8k/I91BFhIBETHxtXJDbnTJ3c8SaL7o
    721teuv+u2L4rrEx/sZ+0ZC/DUMKRQHekPdhFHgpJdHQiduPysBC2bLUb7Cr9X2QMxvwX8
    zIhNaNIIWLtScC+1n9f+nc0SwuFjIOh5wnkIee4ik/DveU0XyKYP/+sTHSUTqimJz3Kk6f
    w85Ofxz6DENTywPC4tuLY4ZrrfOpoY8wf2gvuWPC7GkgcIRhT7YFSwxMbB9oJVi61Bi3Dw
    ADDV2J0Fl/CFN36rGpsA5geM+ENqtOLiEUx/51GNzbtCCb/YUzGSXLBMS5ASzTrA63kE26
    ZN5r7HKio0KJYPy4pu36dwAbQdgyYl2QXHhT2VeUV+bKbjmg7sKXWK3jlyl2S8qJg5rwmX
    /m6eniKcjX/yy4M97pZ08vh943X0mw6I8HZutDdui+qFmLmSslk2svYlonFw
X-ME-Proxy: <xmx:bmQMazLDmCr-PasLVnbnlbQMBwTGtwmuZ7o3LFYktMj85TAmuHU3vQ>
    <xmx:bmQMawk-w12XsZVgrVJE3wnOXwZffAp3Iun25uMIO7oAtZHrZIjNZg>
    <xmx:bmQMa7TNv6LgAH6Qw_EiM-irv8FNo5HmSEFL6G8U26evLUC56HT2KA>
    <xmx:bmQMayJhVeC_ckmXQhhumY4iBQTDGXqYmP8m612rppvhgAnBiCj-RQ>
    <xmx:bmQMa_ETaHB55tHFYTU_PQVyNrIyB6Hl3oMLZYPWTqN7fXFIQySx4Zrr>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 12:44:14 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Torsten =?utf-8?Q?B=C3=B6gershausen?= <tboegi@web.de>
Cc: git@vger.kernel.org,  curtis.allen.smith@gmail.com
Subject: Re: [PATCH/RESEND v6 1/2] read-cache: do not trust a size change
 when conversion is active
In-Reply-To: <20261128073840.GA23645@tb-raspi4> ("Torsten =?utf-8?Q?B?=
 =?utf-8?Q?=C3=B6gershausen=22's?=
	message of "Sat, 28 Nov 2026 08:38:40 +0100")
References: <xmqqwm1no29m.fsf@gitster.g>
	<20261127194241.10085-1-tboegi@web.de> <xmqq8q2dzlae.fsf@gitster.g>
	<20261128073840.GA23645@tb-raspi4>
Date: Sun, 29 Nov 2026 09:44:13 -0800
Message-ID: <xmqqqzg3ilci.fsf@gitster.g>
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

Torsten Bögershausen <tboegi@web.de> writes:

> On Fri, Nov 27, 2026 at 07:28:57PM -0800, Junio C Hamano wrote:
>> tboegi@web.de writes:
>> 
>> > Helped-by: Torsten Bögershausen <tboegi@web.de>
>> > Signed-off-by: Curtis Allen Smith <curtis.allen.smith@gmail.com>
>> > Signed-off-by: Junio C Hamano <gitster@pobox.com>
>> > Signed-off-by: Torsten Bögershausen <tboegi@web.de>
>> > ---
>> 
>> I would have pretended that the patch was relayed directly from the list
>> message by omitting my sign-off from the list if I were you, but I
>> presume that the above accurately records the chain of custody by
>> stating that you did not pick up Curtis's message from the list but
>> picked up the copy I queued to my tree (and later got timed out).  What
>> we see above is not wrong, but I do not know if the distinction matters.
>> 
>
> As a side note: There was no LLM involved, just an overloaded
> HI (Human Inteligence).

I understand that this [1/2] step were simply relayed without rewriting
what Curtis originally sent.  I did not think it was your LLM, but I do
not know how Cutris came up with the log message.

> While probably the resulting code is in a good shape,
> I take the challange to come up with a good commit message.
>
> Thanks for the review, Junio.

Thanks.  I may have already said, but I am reasonably happy with [1/2].
