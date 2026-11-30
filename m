Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055040;
	b=xCzSNXpHA4XZdk0wa08xTgulYfzYfZ2HwNkqh10ciwJhZ6NbpWoeqerbIIU4h62/g61U
	 LVUYyrsDuVG8oMAaXyTBkFsaj8PX/wuFMA36Z4iqmw50g+AKbYxdl55SVThOv90azOSmG
	 9PRFyvqw7lGq2YrQ3l8oo+2Zyc2B4gFIp3c2g599OAsQDEU5uHL2dvN6TyW2OVcywhk++
	 V1qPac7CYSnp7iqcKeNMgekyrU3WY/kJ2Byk/NPQ9GRIWdD/QTcMSIvwFbUGntlHLVaPc
	 eiN+fmWbJW98rZlwZiNo6M4bYKOBOE5OrKWtv6Ep7GIs0UANy2YoeIRMUJPAh8iXMDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055040;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rJp6OLIu2H4wQ8r5wLeObOUdeQfszNkKesdeyyD1PUM=;
	b=O7b1MNp0mCjIw6d+e5zmB476iZEmiuE0qQyW3/2lNiJoRnSbpc4w378H22DkdflFbJ19
	 uSjMuCKIUeohmDOyFLE8b4WtSVqrAP64lj/sy3ln/YdFh/l6WWLhe9a3Z/0XYsGKu3Esq
	 w5y8DgI4ZhiFLHMIM0Y2xb0gx+jmzDVeA37unxGD+0OLHyw2K7X2iusGYkG30WaF5+RsK
	 MreNUiTbZAwiMCJlJH9eLg4pGU2SQ2I8e1Ifnhvb5JNl+yZulAgM4A8l5hEfay9X/9yRb
	 PWj4tn7AK2wrKlXpf1mrgV4BUAMSx7hWJwmlyFw1ukHK3w1VKdvnvez87WUKwyY8O5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jvns.ca;
	spf=pass smtp.mailfrom=jvns.ca;
	dkim=pass header.d=jvns.ca header.i=@jvns.ca header.a=rsa-sha256 header.s=fm3 header.b=Dba5P0cG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TTSrGAAm;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D1A606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 16:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D1A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jvns.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jvns.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jvns.ca header.i=@jvns.ca header.a=rsa-sha256 header.s=fm3 header.b=Dba5P0cG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TTSrGAAm
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id C51A71D0045A
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 11:10:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 11:10:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jvns.ca; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796055038;
	 x=1796141438; bh=rJp6OLIu2H4wQ8r5wLeObOUdeQfszNkKesdeyyD1PUM=; b=
	Dba5P0cGwuTku+Uoe52Bci5JUllv5O56vPozqnVJDGmii4fWgRFstHAfSoDeNpXY
	Mi3mfQ0xZNLxON91baoJfVz58T7sdzMzu1OC1Uy9Q8mPDmqXFw4a4ekswhInhcsS
	SSAvoehehy2sJu1urs6FZendKEdHptRxUx6KUOubWjlu5QC8eU6retH6py77CTwn
	o2OGdqVKzL5WigA/80jCN+M7haM7bYL5qCWowTHK5SjCt+tGoi2X+EyhhjRV7Xff
	5nWnpvXp2/7pBT7qt6mODckd1b8yG30S+ipxySzIl0r9WftPr3PtBkfNQuJ7C526
	eJa1PkWCScec7M49cSkssA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796055038; x=
	1796141438; bh=rJp6OLIu2H4wQ8r5wLeObOUdeQfszNkKesdeyyD1PUM=; b=T
	TSrGAAmvJf+MIT1WBcU3VCVFQSR6M+0ouf8l5WnZb+cG7HANVzmBeY5Rf4incj13
	sHMjx10jnlMh90Y51hz1nmiycZWXodz2q8hT+5Sg6HgLrHZONg5R4JQbBwndIHLh
	jicXf92kXWzkiESuKwNLjsVihgDCYDRCI2PCPwtxXW7D0kbqEwvn/L9kpsOd9G+W
	e2gilqcTVzNZ04CyL8lK0HZOH7+UiKjKpC0ZnVfI42Tut1/dnBh8FKIJeN6vGq9a
	/h3/HFZkuxG72gJcPKgJYjgj0C++W015pcb91cedamNn37KZY+aXHQ7ez0VaCUEB
	iIy13tX8iIOCR9YAEoBHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jvns.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796055038; d=jvns.ca;
	mf=PGp1bGlhQGp2bnMuY2E+; rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MqcAaaxPHtPCi040VQ6oA7tKdnThGoH/xwZD+NbmDqgdVsl
	naALnqFON7Hs0MqvhqOgbud7LIxVwrIS/IhRAxt2czLPhZeM4vzvMiIzyfxjxhEX
	msohNWVg1hUI4dTJpUA76dWSxlSLE6pAjHN7UDKQp+JgSxrkP61lmHtUiehM0UXd
	X5DYQdXLhPIeP9MlLTgAPD+d778IPXictjBHGjxa/WeC6olk9XnR937tMi4QROMD
	n15KUZa43GbdmlQmCTjdRzcdqUZbRgOcM43XKc1Q15XhmCIopLfBNDUGOD0juvz4
	QWWANZcSv4SFmpiRJ367Ky8rzqi1gv/Q6gi0mAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Smo3emH8bMRvaYvRuR7p+VR59V9niwXH0rRZqLOmrj4=:tZfT6auiVep/SLyTm+4Djd2/GyFIndrC6IQ5etj3eNs=;
X-ME-Sender: <xms:_p8Na1ptvGwW7cQPQCcXblY2nEuVjLmLPpDGhxi9v7Wus1M6F5DP3g>
    <xme:_p8Na-oroNQwJo1ikPUTEeG10bujA_XhAC7TtDNL09TN14wvmLB-uQAqTnG3gnSSn
    oVhBmKc1_URv2neei7BGUyQ5DyU3KHisLuMeX31jYltvWB4yntrRiWL>
X-ME-Received: <xmr:_p8Na3P8SEVOug287EbYq4Xmz4vKUaLPzMj_Sn4SodgPvabOLeJzexJo0_aW6RoydbdnRj9R2PHm0HWNz_BCj6fp65XL_sijehYLnXeqoD3GlSKkpw>
X-ME-Proxy-Cause: dmFkZTGLeDht3KULWWWD+313s3zFJaAQqTYj7qJSPFlpuxAUStup6HS/aRuqsKalMIhMum
    IZuiomS6cfmMWUsUAt5KKZHEk6V0HdZqStskGTG2HT7f2WsUrZ/6cPUyUMBAwcSE+woyVk
    r+yhbGJmNjmhSAHUYb+4k2OFqEwa32v+OvMKSbwwqnV2GE/rZ2tgxSxDFAr+AXdk5w3A9S
    XMM44poroK0jWEwOJYVzrwWoMsEPa/MpRoyAHolhzh2YCyuFr3G3zHse0W2JoJ6q5Bkmrl
    Fr5OnLcuUcdcI+ZhcWZodTMbFLGu76qPDsKqyIoWvinisHntHb8jX8Gz0I9N18IKA/E0c4
    5byF/ACZvk9NXZaWSJZQtex+KcHsUAWgu4tWHjJ5Gw/u06WGjr4y7cruYvkEFpY0RwSDCo
    0mQmHe1GYZAipr8KhVexyDBhShUeNxpd+7iTdoCuai9olkRk+cTpCXda52J6px3z5gUHED
    E3k3otTEONb7KmMmlIEKCtWqbbsfbMFe03bHflpRl6m18Wh+X+GJXgsfr8V5tQ1XRkiqwL
    xv0HxrXb72lvyMgHj0as54UoMJiDgCShX3S7DfynL+h3JI+evhKk10gBX8dPj17IZ1Rqx0
    fnzU7rQTn6+c0UTgciwLbOSxQU5LG7K8ICoQcK5J3V2Vg6e3WMhrhFhWfTYg
X-ME-Proxy: <xmx:_p8Na_zcBmBNKrt_UxqEMGJIuJ9VTzZTEy2h4CM0xOysOSKPtNNhNw>
    <xmx:_p8Nawu1B_ut0X3WujzP0hghhTP8wVqrqMGmiZfSUICAK1FLg92jUQ>
    <xmx:_p8Na45Fqo096MRJHzeSqvq_gMo34atpyCD2bMe-3O0BD5lL7KregA>
    <xmx:_p8Na_RE0BZflcPkRBGFiTzQZtmmj8a5IaoGvVa-Y4HJe4FTSws7CA>
    <xmx:_p8Na2sQBuygEy5awiRiL5n5kWz3o5noVVJVVITwPDzQPRUWd9kb5EES>
Feedback-ID: i2aa947c3:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 11:10:37 -0500 (EST)
Message-ID: <2c10bb0a-911e-43e7-a889-227eb28c1a03@jvns.ca>
Date: Mon, 30 Nov 2026 11:10:36 -0500
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] doc: add tutorial on branches for beginners
To: "D. Ben Knoble" <ben.knoble@gmail.com>,
 Julia Evans via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Patrick Steinhardt <ps@pks.im>
References: <pull.2307.git.1794259990263.gitgitgadget@gmail.com>
 <pull.2307.v2.git.1795554788715.gitgitgadget@gmail.com>
 <CALnO6CC-yRZ8W6MN7=X=nrP=TDObpY4a31o1jr-g3byfsC1UOg@mail.gmail.com>
Content-Language: en-US
From: Julia Evans <julia@jvns.ca>
In-Reply-To: <CALnO6CC-yRZ8W6MN7=X=nrP=TDObpY4a31o1jr-g3byfsC1UOg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

>> +Step 8: Create another branch
>> +-----------------------------
>> +
>> +Now create a second branch called `add-animals`. We're creating two
>> +branches to show what the process of working on multiple changes at the
>> +same time looks like.
>> +
>> +You'll usually want to start all new branches from the `main` branch
>> +to keep your branches independent from each other. Right now
>> +we're on the `add-fruits` branch, so we need to switch back to the
>> +`main` branch:
>> +
>> +-----
>> +$ git switch main
>> +-----
>> +
>> +Then create a branch called `add-animals`.
>> +
>> +-----
>> +$ git switch -c add-animals
>> +-----
> I assume we are choosing not to teach "git switch -c add-animals main" for some
> reason here?
>
> One reason I can imagine is that, depending on config like branch.autoSetupMerge
> and the shape of the 2nd argument (main with config=inherit, origin/main with
> default config, etc.), we end up configuring an upstream, and you said this
> tutorial intentionally omits that. So while someone following the tutorial who
> has not configured branch.autoSetupMerge away from the default would not have
> any surprising upstream behavior from "git switch -c add-animals main" we cannot
> control what will or won't happen, which might be confusing.
>
> Is that what you were thinking, or something else?

I'd never heard of the syntax 'git switch -c add-animals main' until 
right now! :)

My first reaction upon seeing that is that I'd be quite reluctant to use 
it or recommend it because I very often hear from users that when a 
command has 2 arguments that need to be specified in an order it's hard 
for them to remember the order. For example with 'git checkout main -- 
file.txt' or 'ln -s file1.txt file2.txt'. Personally I don't think I 
could remember the order of the arguments without looking it up (in 'git 
switch branch1 branch2', what does each one mean?).

> (One reason I point it out is that I'm a personal fan of the ways Git helps me
> type *less*, and I think the "multiple commands to achieve one logical thing"
> contributes to the scary/complex reputation---OTOH, avoiding upstream stuff here
> seems like the right way to go.)
I'm not sure if "multiple commands to achieve one logical thing" 
contributes to Git's scary/complex reputation. That could be true! It's 
not something I've ever considered as a factor.
