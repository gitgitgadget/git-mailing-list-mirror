Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309090;
	b=pop+j/D4n0dMYuY4wuyk+tDHi6o0iSlgdOjMTf8InuPYK3WSqdXsBcTOWChkL0eClCAs
	 rEQZUAVCAbH3vA61Y3kzW3xsi8HeYm6Iedciega25CFSRVh2OcHQv7xHFkStJVAuVjyBx
	 oHHe36eK6il+wO0FLh68LVDChLATRU8KX6FvgdH4WaxgBDmoBqjanaKVvVCnjlmriA20y
	 bLNV+B13u4iabR/cpZ8vTRIJ9LK805FA+/Avb60nghzHcm0IrYBNrBJqYaUekjO9KKKWv
	 VBtsRInhsXtYt7lh5KFTMp2FyTBcpDKYF+M4zi/RE5TZOp8kV0FmRR47HOFeIdRL5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309090;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=38cSxD1eQiANKhNqVxR0Za2lO1qeCwfFupBxZzJ9b3E=;
	b=mV6ArOWUVC+suXg/PzhqRo0yBAKJHEe7OnHvXQlHaQPbG57Oka83lX9J469aJgtnZGUQ
	 soGjVSUuQnkRG4bSWwAXw6sNb+58AZyiX5jRO8LtB2HWlljpb+K/spqs3zrWKc6jqHF/O
	 OFuLWai0R7KkzNlacx/JgywS8JKPzW2r6jt+iv1rWHXnnfGNdeolfpjzmVQTDdmZgHsPl
	 LpDzeop3bnnV2rgKt59rkdtr0n6DlEK7SkYSAyDrx1W3449V599U8OhTbU0fNFBc/O843
	 PwZMLYWZB9z9GxBTnwno5aKCn7Cr7NwNWABAnrowQoH67+wnym+aqoWelCWWMxOviEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RRybFgnj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AvvfCLT9;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9214F606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9214F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RRybFgnj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AvvfCLT9
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id CCF811400253
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 23:31:28 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 23:31:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797309088;
	 x=1797395488; bh=38cSxD1eQiANKhNqVxR0Za2lO1qeCwfFupBxZzJ9b3E=; b=
	RRybFgnjdqTIwAVcWouaZJ1jChJKBCfvy1Ch0LDKgqNOk4RPTO3nl9glvLWHxl/m
	JCNM8e19bRJo7JSNbYW2ChWUD1I/w+opEh3jsY/IFj5BHWFo24/s91DE/u1ZUQ/o
	HCAvRKMFPZTbGqoUSMr777BRW6cafRBZu2dRar+a9I83r3LMjdlGhjhq83x3mHAV
	sieVjj8hGnB7SB3thc4qARv6/7RfpPZn9WvJkS9NEACDVZSoRGQytD9ZcBLtW5CP
	U2yLhRHEyI7c9OTi/wB1SP1pTLND6FV/gmlQ9qDPLK/l6jQe9ZAbGQS9DY+BhVwY
	dcE7fp9KoaKtMWd5Q+PaBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797309088; x=
	1797395488; bh=38cSxD1eQiANKhNqVxR0Za2lO1qeCwfFupBxZzJ9b3E=; b=A
	vvfCLT9AG4VqgS/z7IR5ziGdKNIZUlP52C9NXqmVLD6QDWB5WBycb1pNUlJAai9N
	tabJd9XEcRb44Zo8o33gzVXt+sxff5uBQMPc0aut9saOLJXgYRhrYt2NSV2223Y2
	NoqUc7IoLi0VpL8EmpvXpcf3vMd8vB7WJ0XWWIc0bPWAVIL8cdzf+ds+NoNrzZJ2
	YIY15XZKcG8NDJrkIKdsx8wkHSGxlQFNTHegyF0VL0BDyFvdjcYZtiGMFpcQpLkm
	2R8a0cYaHlJqcabTKHruegL7DLDsBiSymvmHtK5nRoueMsiIL1ilqevUOn+LzXj6
	TWzthdvqa863mAaASZM5Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797309088; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:df02Ncmtic8y7EP6nKvMVs/aA+zgi7V+vSNMhqkuJ9Zx0xi
	38Qg6TeGyvpjS/Upsj4k0cM626Htl4WKITLpMCZ2UgZx5aoL/j9j4pJFWlHQA2Yz
	naUKNcsJ4HucwSEjglOmhgD+12VJtZ/u/ONBV2vzjGupkdBQtm1cFTKv9ccNsIWS
	wx3kX8of6J87xI+gQ+WJqyvPLTuxvV0rZGHsOyF0eGGFDXK8BuMIV6rhrQIpOz/G
	sNkqzqN+B9y4cvgJf17mtybaX2hAt/+HhK//kijJRetjuWugowWl1Gp9u4X3ovs7
	QOYv6LVNJZMLTrszBb972/ugJpoEfEgtz+v+VIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:KtCEX31r3xQOtok5XAy6SEFMMFa4eNrB0ml2QFoKYNA=:ScNsomjK1TdTGT+ka4xnraSW1EvU4/OISQ7NEdZdRUw=;
X-ME-Sender: <xms:oMIgawHHOTKbZDwJGMwvwzjCE-k7MT1ZISWAwW-T5wPzhpYOP_fSRQ>
    <xme:oMIga9DiwZUu9-LnUFZm4i9t4aNwQ_r7NEP2rEyhxLn3CfkkyuEaVkjar0ddjvJZK
    TkuYNL4kRpoOjzfQs2FtdXmBQE7FbV8081lUTW_s_SJ8AJn7w0rPT-X>
X-ME-Received: <xmr:oMIgaz_N17UW9EVwyiKd1B_rXer6yk_UPLxbMqh5_hwk2cJQORIgddcybbBcYd_tzWCB_2vVO41jgGk6FFMIHGnBz_vK8_ctPQ>
X-ME-Proxy-Cause: dmFkZTEr5+8mWIbPd8zxedC0UzWL4Sqth6ouYXNM3o1PWXt2iMwtbffJtvwGJG+0dQVFlp
    wryWwQS6H8y3FjBpOdKqpoj08RslG+dnhq3992/aFQVEB4hq73ORttujE7z7CjEUccPZYz
    RR4KKTo0RVBwLT9AYZMlmiV7jSQoLWyspeF/2FD+G0SLSfWuJRg1fG2I9MQF7bzc96QmcK
    KT60BOWOe7v9jXe8uO/BDOGr8AvTtda33WlLBk7frotAllwm76jmpbbiC74D8u37bdURh2
    ZDe5DfPzV0YyeDuolQ4Ay+aXxyTA9Mf7e0mwilWNKoZG5FxCGJDqArViDCdwAE/2UHt4TD
    BVLDwL87d4dQM0yQLgoBf3/GrAff5Q+vBGr+CUM+Mj2eEaaf447BRJS5Lu/pvI7hahbLVL
    viiA+OUYVEmtYOqTbW1U4ZgQJVLz/r2nfZh2Q1Cml2CSCxpfGaWGZ974WjPiZSx+G/GcSp
    8kTENq0XvW5RDto+IMmr41tsctn6+whjorKM1fPFT/8YLCcliGGsDe09UgsuZYfukKCLhk
    sXWBCmBWwjAb5sRcBFADGwtsVqTCtAZ30alcX1+kRyaE8GFT6rcViHdkMkGA3FxENgJTfO
    tGq4RTtvFHyX51aoM0W0NdX2Zzdr9PL/mdRjRCeAQsIYWHpLB0NbwC3W7Lww
X-ME-Proxy: <xmx:oMIga5BtSgvx6UgrhEzBaMHQyrkll8uQocRPsNS3rjftPF-sZv-IuQ>
    <xmx:oMIga4TVVfThN04NAl6-iyErvsUeF0SQ5RajPeQ2ZHdyzrmz65sVng>
    <xmx:oMIgawugQAMkDK5ikebIJFY-Uszg9kXSvz1XjFlF0qz5N40FOi6qMg>
    <xmx:oMIga019epSHGqC7LLJQXjdcQQonDNMxveTR0u84aigq1NgLYu3f7A>
    <xmx:oMIga6oGrG6M5r5Lmpu9XT4hTLiRpe6SazzJn1hdttNDRpyWPUkBwAWO>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 23:31:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>,  Onur =?utf-8?B?R8O8bmTDvHo=?=
 <ogunduz@gmail.com>
Subject: Re: [PATCH v4] blame: fix theoretical leak of suspects
In-Reply-To: <ax-u4VvkVQxNH8sW@pks.im> (Patrick Steinhardt's message of "Mon,
	14 Dec 2026 09:54:57 +0100")
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
	<pull.2330.v4.git.1796990736543.gitgitgadget@gmail.com>
	<ax-u4VvkVQxNH8sW@pks.im>
Date: Tue, 15 Dec 2026 13:31:27 +0900
Message-ID: <xmqqpkv34128.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

>> Fix the memory leak regardless of that by releasing the global list
>> of suspects in `cleanup_scoreboard()`. A better fix would of course
>> be to move the suspects into the scoreboard, too. But that requires
>> a bigger refactoring and is thus left for the future.
>> 
>> Helped-by: Patrick Steinhardt <ps@pks.im>
>> Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
>> ---
>>     blame: free the suspects slab at scoreboard teardown
>> 
>> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2330%2Ftetsuo%2Fsubmit%2Fblame-lifetime-v4
>> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2330/tetsuo/submit/blame-lifetime-v4
>> Pull-Request: https://github.com/gitgitgadget/git/pull/2330
>> 
>> Range-diff vs v3:
>
> Thanks, I'm happy with this version.

Thanks, both, for writing and reviewing.

Queued, and it seems to merge cleanly to 'seen'.
