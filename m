Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278809;
	b=Ugcs8s12nQNYRgorwV5bNkRwqga0xUns4dlnWebJIrero8qET/J2Xm0YCqeDHorZQUf0
	 K4EjMqbByCWy7QBUJRa/5LTZeK2UrSXR6+kpcEjLW/NK0iESrUpt1KOBo/PtBhl7JfwHn
	 TxJjyofHO+FmeENu0HommveHACHqmuQjnz8zdsnRKvR29jO/yOtfiZv43FK6EOHOGwTCD
	 WBZ37rWSzCSzH6GnP8EsHzo7I+LeVt9QORvpmej9DaXTxIPiPtUVK3Plabgtu+Q53+fkK
	 xhmjFufZG0ylQtvujp1TgTPYOXL5PX9CKJTXPDj0GbsV8BsHaRcC8hAdSYVxgePvG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0hfm/G5aDaOKfHC73lgMHrI94LFQnWMPsnQ1m5/P5HQ=;
	b=e3hLdkDlBjC8xkbsgijlnfCq+1T2DxLcomHyeqs6oDI9GGis51u2lCEsyTL1PnRX9VBh
	 9y8OcodqmS9W45zYpqG+V7wjPqJv9GwiYxeAkIs6eUcQy+weJ07ZAGYfWrGXndmWMBOWG
	 j3WcoMmudBOUXl/ywZuA3/HL0Atr06WGsGhwq2Afi9h81W/zUhh2Qwi0HmBDXDNyTHfsD
	 RhqP/sAsgs+h3M32OSCPYAhmFfEzh5jGv+2YP4kZTgDO2DoS+GT8k8mz9m8/H/Am9Cngc
	 wfAuCbQrt7hxAWkbP2tLhPDOUE6pXhjMNvp8vuXucofjEfNYSP2frRB661u8x57pVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtEmu1un;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106E8606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 20:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtEmu1un
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b0803169eso1337585a.3
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 12:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278808; x=1797883608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hfm/G5aDaOKfHC73lgMHrI94LFQnWMPsnQ1m5/P5HQ=;
        b=vtEmu1unLk2Ux/xDO2ubHabvRv5tzmpJAM9F9GBQkOr1oOjqcUm9Q/g0iW6cKQxIUW
         6E/d056qGN8dSKXV8xbDHJWQdJ2vXDRCQungCuE01pi+5Ug6zbtYg7IxrQ3r6jp173Kg
         R+9DcB2TEq0/u3sOzTCnEThDLzEoOet1/exRodF6Ap2yKFljUKT5Ze5AUlD3ECf9uuBx
         JfeZXzXtNBs89wl5O3i1HJTZZWykUBmGrMcLJVnGT6fHrykw7pkGE0hYiGXnn7lotlna
         1OACTPXkJIuBVqYjqhYTSm1d0WnLyFXhcDvl6WWDN6jkG+0zisCpx6Q0WLQ24f7ubGmN
         Sm+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278808; x=1797883608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hfm/G5aDaOKfHC73lgMHrI94LFQnWMPsnQ1m5/P5HQ=;
        b=lWd5B0RnMg1M0GwjGHkaIb+OhhCLTw8Mjbx/yPytojLkYwV2TWx+Vs3EGEQAZkqnn6
         x4QY3aNUyJptyafNpeDtWhKOD3+IkFUqe/AFqCYWQuOleD+Yror+tCglP0JcXsDmgGPL
         fAmXnR2mwD89YJp7x+YL7ghxBLIrqg8xleLRa8zSKJvEHzlE91q2BS6pVfqKR+7KUPaB
         +7RDcbpzjoLjQmexo8YdJVNkKlTL+uV60kZceo2HSHnkhQw+e944ycDu4Jy3Pkt7Jcda
         0+xVsuwDH/gv/MUu2IbS3bapBavh3ot96v4DKLW4NaTsd9gjts8v5PEIMAs9HVT/AZvf
         Xkcg==
X-Forwarded-Encrypted: i=1; AL+hErFm7xQ+pvtz+JnXWN4B/m2xo5HgicpKONP60jWlG+IaVQAUOJEDmAhBr3sFjT75z5WWfVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1IzymJ070PUfmZ3fszssYAO33WDDPsa2ePJHhVYFC/ERfuPyt
	ZfKRjYuOaDYBO3zcZRg2dr4gNbuA1gWPdNgYtrPfw91sgchY4mKXlI7aeh+uLOWn
X-Gm-Gg: AZFdTZfU3KLgg4wRnlukadrB5S9XPHoswY6/eIPru8rP7HxyvyIITHRi5r873aNyqo1
	lYc481wYzIJlc/N1N7b9MfKBg8nPgYike5v66Wlh+XfXTMnU/l43uoHhOJJZ8jAtf2LiYxtg2YR
	TkCo+HQmtsrA01MkOvwZeCyRq0Eet6u0hEtx8GqMdLWM9ErWCiN7Ec27mttXsuiiRqlO9m1ww4D
	UKgdJjx/NZW55HZzZPNHVOi915mZGfOThOhQZ6+myyn81fCe5ebzVXAWAUgZSg91HpyasNff75+
	EjLeqAzulAMznveM4TKHe3odkAGezBFD5Aa2NPrQP8PlQLx3fW9PWqmvc6FKdCdxsmZb6OxocCi
	wZCC79m12+q5uUJWEd3iGGB+5kH1vJoaLiF2v1o4BE5tm9gVL5bArZx7fK/HRrokLzbSMtcbQoX
	rSfpPLT/MRI0xJTa9jBsfRxvSoNkyNBaYMdHwgAwGlBykzSnIIlgu6roLhn73tsjoJntOHE4J55
	5aC6UktAOTp2Bv/ZLrdxjD12SWm9C5LxVzBXxkQrFqSvYLx6M5BOT14VzPeZy1zg182Gka4xRKZ
	D4svLD0HdF/nfLD1k3IUaQyyDaeW4J5lgGeNjnOCYHMlSXKJyLJaDJ9658CpTEoKeTNsMVdIWjc
	hS/+T38bQzyq1xp3Fm2zoUOLSjd1cOhrxe3NpSBJ8dCtMD4HTdcube2hb+nISZgZLWMZLWZzOJj
	kQMwJwiD+BvE5y7R/aAzd7nk7Yx9rD8ONZTcPHHCelBNaQILAbJQunWfY=
X-Received: by 2002:a05:620a:17a6:b0:94c:96b8:267e with SMTP id af79cd13be357-94c96b830bemr813040785a.0.1797278807858;
        Mon, 14 Dec 2026 12:06:47 -0800 (PST)
Received: from [192.168.1.109] ([136.61.86.144])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad752937sm4393185a.25.2026.12.14.12.06.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:06:47 -0800 (PST)
Message-ID: <dacc1f49-23f8-4742-bc8e-08a93e89da1f@gmail.com>
Date: Mon, 14 Dec 2026 15:06:46 -0500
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
Subject: Re: [PATCH 0/3] commit-graph: fail instead of writing wrong parents
 when merging layers
To: =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>,
 git@vger.kernel.org
Cc: Elijah Newren <newren@gmail.com>, Patrick Steinhardt <ps@pks.im>,
 Taylor Blau <me@ttaylorr.com>, =?UTF-8?Q?Patrick_L=C3=BChne?=
 <patrick@luehne.de>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
Content-Language: en-US
From: Derrick Stolee <stolee@gmail.com>
In-Reply-To: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/14/2026 11:14 AM, Patrick Lühne via GitGitGadget wrote:
> When git commit-graph write --split merges layers and one of the commits in
> them can’t be looked up, Git currently either aborts with a BUG() or, if
> base layers are retained, silently records a wrong parent edge.
> 
> At GitHub, we’ve run into both. The wrong parent edges are particularly
> problematic because later commit graph writes retain them. In some cases
> that we observed, such wrong edges formed cycles, which later made git
> multi-pack-index write --bitmap crash. Wrong edges that don’t form cycles
> can silently cause queries such as git branch --contains to produce wrong
> answers.
> 
> This series makes git commit-graph write fail cleanly in both cases.
> 
>  * Patch 1 replaces the BUG() with die() to prevent a problematic write from
>    dumping core and leaving commit-graph-chain.lock behind.
> 
>  * Patch 2 adds tests that demonstrate the wrong parent edges, one for each
>    code path that writes parent edges, and marks them as known breakages.
> 
>  * Patch 3 then fixes these tests by rejecting cached parent positions that
>    point into the layers being rewritten.
> 
> The series is based on maint. We’re running these patches in production at
> GitHub.
I pre-reviewed these patches to help Patrick be ready for this contribution,
and I reread them in my inbox now. I'm happy with these versions, but I look
forward to learning what others see that I didn't catch.

Thanks,
-Stolee

