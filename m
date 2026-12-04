Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411615;
	b=Pvad7lk4qqfcHQQxlJeLFQKmydByDt+SpTBFTX4Xz44e2HVbD6tW5FW5xJnZnzsXRKDQ
	 LYhev/pezpzrZNo63m0nmTxFM7Bh2DRgp+iE6cTSQZ43L9UYB8GvyJCoqpHN1THaVJhHw
	 Qc52lRZiOliaveJLvifzc8AufbUFtFpeZv3tmOi9MkOrnJ8NJ8gEhLnBP1QVgv0CGBV74
	 rgYYO3N7tPxjrr5lwaCO03iRuwQdlxd994wznVB0nMXuVNYxoMR88NqcCpMWuidqQOFkO
	 CMUBs+oa6rkC5KRUS64yL2QoSLrJJAEPhjWCvKSycDwhdNUnlC2QjpDpVNoFP5ZN1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7Wb6hf/kwtkLYwR9eU6Gp2k/rYCcygJqgsTYyLGQgH0=;
	b=o3qIr02WPGDyy/NH/baYSxrRAxQqe2vvEdDF3iVdW+bVpgYlFFjNjigC5GLD2ZstvMyI
	 m9PIEZ/5Z+6tqwI8MI3f5RUZUlINrAgffCazonMLQCGyXaL4OBA1la3PSe6zNeKDBFWE1
	 91DAs1F1/Dx+BWRRMtSqfEEfgrtfeitRGRXqLOh3iHDDjJmAQGcbyOyJmEEYRr6MH5eeh
	 s0KAkq+9i1dDFaWtMifLHoKKqyJlrjuHBCgtVAGFBlB29PDWvZjtt+cVPtdlYSEMHtyI8
	 kg2AWMVBYc0VLzcasjYC74jVi1X+4NDwPNjAnVmvhdxYTCqqa4EYRssUTrMWF32aapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZV2J9S+;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BBA606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 19:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BBA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZV2J9S+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so11188135e9.2
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 11:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411613; x=1797016413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Wb6hf/kwtkLYwR9eU6Gp2k/rYCcygJqgsTYyLGQgH0=;
        b=HZV2J9S+DRfHH6DqpbkAG49A7VKFr2SHaGVUHFlorc1paZylsEahcx0BBDx6n2ADlY
         9Gx4N1gn2Rxmk+HXQ8DVYSFgMpkD9HpISLp25Kps6dEAw2y6fQrK1YeBzhp8DaSpfBcg
         5AVY9H9oYWu0Lww+61fk9bSyawVGHULzcAzvX+52xASqLx0WE31LhIgC3OwptFGs5KTk
         rpoYfjaIYk1WqceJ9nWIM4Ea/Z7qP2iz76jEcTtnkExioG9BWo78luJKOsUUnC5+OI2G
         LG71YNQkVDZoPNaw1e1Uo+jcpVIshd2syj5G9odPxQrvEcoDXiaHI9x21petanQkJQLG
         CYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411613; x=1797016413;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Wb6hf/kwtkLYwR9eU6Gp2k/rYCcygJqgsTYyLGQgH0=;
        b=aSO1qK6DcTeRyx3esW5wkqwt0+hentZHtyIKqegyW7geZ31UhmEnYhFXWizYccuQEC
         FhYVshDbXHMLBh9SbM/5MxE/pyFrk1x5TGRUygEq/lrScee32/ym8MgZC499MzS4iPa0
         0xcZQGw9y2vLFa2lPAvTgTfajPTwWIWtdxks9+3MpDlHiPs4t0Y6zDp8h/F+70thXW/K
         hKAF8ph+y5ZYIG7WGvuzoaSuMdDpVPC5Trn9zLRZ+cZ8JGwwqoxOpDcu0taVvlhtD0Ry
         ZP0IxoWQUo8dhHQGvzUQXMdzsFzUUjhIrQAAl3shD1S8Zm2KvqgcvWIoM50/mgWhMI5M
         3FXA==
X-Gm-Message-State: APuU4Z/Dkh4DjpH4rWRyPLcoqmWOwxdHlhasG0vLQy/TkCr8VwCM6L2J
	goYHNN8WHCsDJ2mQ/pAtSXZ1hJWf/SjfoYrBzkErWc2/n/liwWgAf+v0n3Ahfw==
X-Gm-Gg: AZFdTZfGvLQQHEnwbgCAxarXmGVC09szjGY4BwthRHqSwBH8Hq//yC/bRzj0u0m5+Nm
	rI9/dD/LgHYxTnwemWMlJneD5XYARmax1zt4bFYlNL+GfSSLrodPv4QML1MMnoumNOVHTptnB/Y
	LUmjYU3jCdNGPKY6ozqwhakoUMd1xtsGsYtaqUedGpXCOYMpmtKfmD3nJKTHYH9sblCzXMDH42y
	8hL2QiwHMMwvGu7H2NJRa4Hqy2l8rba7Y8FMHVGupkAaHPQfpgbeDl+7BLie0K8UGV74qmOkQmh
	V7Tyqv+codYCXe2mpw63VPAsEE+WPOEdlTctXI71NxatU+IPKeq+HdKamvoTJYtiUpVvO/vc0/z
	Wqc1IeMUb5o3A1I4rcANRqStR/vwtIjsEiolGl1hfCoymQyjpO3ypcfHnGlTy36z6G5KDkpf3f3
	dYxsg71DKp10MmbkeA5lISU+gcHNy9piywJGb5cbCrGil0US3c0i9EUoKGWhaayp7IRqbOJUIK4
	5cO7XLjLOrzfh5Tk31zYWFoBGAFSTtXmuA4Ir4gTzl2Ev5ME8HcJE4Av2GdT3wv9PZy3EMByakQ
	jh7fg1H4bf8gghoS0TaQ05JUY03m62q5QgS+FB5jm44oDqA6Df0SOqPFeVBx9UBGEPhYx1npfmi
	ivPQvbZnoCcAg21Ozx7tmJAYdFsxwZlyX+cmk8MifNA1OZjYkYt1ww9J7WgJY1nGh+ztTOj8ErE
	jWGusYxTAKZeo/KiSxcsao0wByFQHs7q/OML/qX/M7xQxWlT2HPae+Y7VquyAXbBVpTyDZjzL1U
	+fBW89Rc7Eyq+/p0DPz0THpmPg6wRLaP1GfnLT9
X-Received: by 2002:a05:600c:3144:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bbeb84ccdbmr58430145e9.8.1796411613237;
        Fri, 04 Dec 2026 11:13:33 -0800 (PST)
Received: from [192.168.0.214] (watf-14-b2-v4wan-167243-cust699.vm45.cable.virginm.net. [86.19.74.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm7166258f8f.10.2026.12.04.11.13.32
        for <git@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:13:32 -0800 (PST)
Message-ID: <a5d5d7be-9143-4161-8715-31bfe2a442e2@gmail.com>
Date: Fri, 4 Dec 2026 19:13:32 +0000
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
Subject: Re: My summary of the Git Contributors' Summit 2026, was Re: Git v3.0
 timeline, was Re: What's cooking in git.git (Sep 2026, #08)
To: git@vger.kernel.org
References: <xmqqwlsei1pv.fsf@gitster.g>
 <76ac51df-cef8-c6a9-2610-8c21f03c6999@gmx.de> <xmqq4ifhgzvx.fsf@gitster.g>
 <5cc325c6-579e-4fed-7071-a3ff98d51ccb@gmx.de>
 <BEEE94B1-EEFB-48CA-8B45-EEDB10FE244F@gmail.com> <xmqqfqy4b7oq.fsf@gitster.g>
 <xmqqjymkqx9i.fsf@gitster.g> <6572a59d-e2d2-4930-bc32-add248529d48@gmail.com>
 <xmqqld70pg6f.fsf@gitster.g>
Content-Language: en-US
From: Daniele Sassoli <danielesassoli@gmail.com>
In-Reply-To: <xmqqld70pg6f.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 10/11/2026 20:47, Junio C Hamano wrote:
> Daniele Sassoli <danielesassoli@gmail.com> writes:
>
>>>> You forgot to mention that the talk is scheduled for Tuesday,
>>>> November 10th.
>>> And then we no longer see that talk on the Schedule page anymore.
>>> Sigh...
>> Yes, unfortunately the speaker's had a last minute family emergency and
>> couldn't make it
>> to the conference nor present remotely.
>> It's unfortunate that this happened, but we'll try to have this
>> presented at other follow-up
>> events very soon.
> Oh, very sorry to hear that.  Please convey my sympathy to the
> presenter.  And thanks for relaying the news.

Thanks Junio.

Just as an update on this, Xing will now present his sha-256 work 
remotely at the next GerritMeets.
You can follow live at [1], events details at [2]. We'll upload the 
recording to [1] after the talks too.

[1] https://www.youtube.com/gerritforgetv
[2] https://tinyurl.com/gerritmeets-dec26-registration

