Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056803;
	b=ylxAoQ5qIBBHwI+VkGqR6carThmtdITMYLt08AypV15sA2e7CA+3kG6eHLqfYeVSGO1A
	 R7KfDV3aU/8LA9xraUyJ7gSpLnIKzwD5LLq9+QkSV92ZUZpPOt+Zj5q5gvau88WRvN0T4
	 yamlr4vf1Sbaxn4QhEAzubN5AhgSZbbp3WOUYVHz5ITeNgLZB4F2ryAq+YhNzlfASn+RH
	 cwtP49kxsm6hGT+KZbfWHAnGBUiGntT8P3jSmTYllAE9COjW/32LB4z34zjZFlGrE0qNg
	 81mMVHZZ05uoR0yP+k9N1lpSPdPGLQuVSqDYIfognfrkJM3XKXs4ouyVxPFAgTLhXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=560rqf8Rjim8ps8bJqjrWZdLfVo0avgM2WjfTZA4ExI=;
	b=xAu7L3g5FIFJ2SbwIZ9vOmgO7JF/0qrNYKkNG1UwoYAbYAvcrK9Xas7GjEy/cSkPn2rS
	 Z5h3iNAUstLQgZu9l1ZYdLijCCw7JRiznOHSOhTm8QulAgidx8SxzlFGuHtyxKJCbIoh3
	 0NbhhT4PweASm+H9RCtmUYuaQHpIM1/p/2s+xt3US7pQql+qv9vaHBpYy5zf5apjR4xAU
	 Z+L/aHkGtPOjdg3UzHp3sWPKCVZB00mRWZXKuktOpmPIO1CpWxJ6uAraACpry8v49HTIw
	 xipROCTwJzTvryC2Y40+hNo4/40J5wxpMU3oQo7AU2Fb1Q/5mZOthSLBk78GcnHfkvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOI2xtdv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B70606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 16:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B70606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOI2xtdv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5837568f8f.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 08:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056801; x=1796661601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=560rqf8Rjim8ps8bJqjrWZdLfVo0avgM2WjfTZA4ExI=;
        b=EOI2xtdvWGIfkObIWoxvmeNFF1MTJ9Nsq869Uh3kigeoHBdpG+BxA/yk/J0nD7b5IK
         1vzlfBv5nFvL4HtBVeFcGKnXJB2mKRSFEVpo0/J0WECK9AjHAqhg5IxkRy6RW4/YQcf5
         PtZqvWNALCcv4kcATC27uRIcrmsWvvyvk2cb8IVNmrgZUYu4lLQa/OBkm4Q51jfIN5Lt
         SNFIXFt7UTH5f/yDm6T/Mp7tWk0/KJ72+B2XAYmd0720TwMfDd9u+SOpq0+lbe+sooUM
         f4P3F9EYi6ecVZ1hEEBS7hUQ0C3LByNlrEFcWQcSeDxgeZh+Cd+yNboJkIRHhjcrYdb2
         HXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056801; x=1796661601;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=560rqf8Rjim8ps8bJqjrWZdLfVo0avgM2WjfTZA4ExI=;
        b=CfQgQf4yRFDBh6HR3xnKfUhoYFsBqFjzXEIHLXdP4bVN93HmoRmPBoZvZiGfFt8Ake
         rpLiXakeL4Carllbx0Ma5a6Fel7WAmnKKrR3BsMx3RRzP/N+AD+VULL+uqa1t/FOaavy
         vxPFLf93G18Qz0G9AW6THmWalcl9J042663CmYG6OTogyxEULKdn2jyXexhTV5Fm90KA
         t9CrxJn455N9pZmSzeR3se2CPJMZXoQNMaBceBLyabo2IYZ6RTnlgPx///rZO6wwSApR
         mLKTpC+5JNiRdoIr08vCfVNUl3EkbOtNZ/zSGyNcVlbfWu9oCzpyFbL/DuIbt4jX6heP
         UWAQ==
X-Gm-Message-State: APuU4Z9g5tKyrJMaItShjFV/m4DtTse6O4JGNFm2y/ycm5hX/2uYUkPp
	VCFszAjwrCFW5vcJp/Opxo6w0qwXwTZ5xpWGukxqPjxE27Sxi9vUWTEX
X-Gm-Gg: AZFdTZfelN0cGFjfgqIYKdKdVMIcRUMN+o+1SM4RUM6mLmbIX3dMJmcAnJfj5Rktb+1
	PSqoLu1mKu6mCTtFPrtKo2kfFwm/q5khCO/GaPKfwokXTPEP1oNSM+xY0gID6TuhJA69wF6EPei
	1Etdn2l3UX9eCLxBsiHDLVrqIATGEMdGuFdpjwxbXtJ8Hc1lKz2cbBFkGYVhTG7kc/0XLbZcl0a
	HurVuvDUXFGoqEUabzQxtsWV+RjGXdUYMoTdufW3gMYvXRNzdDrQQTc2ZQDctRGscLWoNnrFmEH
	U2e5eU5/5uFDfe17CiGoicSfWeNteEYmIc+wAdiSOeUl8Hz/YLIMjuy7Q8+JBZViO5MMR7S00Go
	n6/dz/+QFgsEvglUaFBuwcoVh3W5cg9ZxbWjX9uSWezgyW8Dj1ySFzlZRAonHB0WIcizkG40fDO
	HptfcFHRCRWUTf71m7RrFc5bgPstofkIEj0ogBZCoYPoFLmRE2M48ThSmo8CThd8icGkPMBEChA
	afhFRYWMDbqihiaWzC7BOYEvuCmkQGgwSbS4qgzh6ns5OLaaWp3/3yMMW2780qil73Kewge04K3
	4LJhj9ZKiVdPYJXcxyAZVFGfJGkjA7Of+H4H0TwvuJaBZuFvVd6rm2bnyHv0Nld+rTLpHDap0lE
	r4hTmff8=
X-Received: by 2002:a05:6000:248a:b0:487:b50:101c with SMTP id ffacd0b85a97d-4abaa97702bmr63726441f8f.5.1796056801161;
        Mon, 30 Nov 2026 08:40:01 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm82022176f8f.21.2026.11.30.08.40.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:40:00 -0800 (PST)
Message-ID: <311ab1f8-4d1a-43d7-843b-c19e28e51332@gmail.com>
Date: Mon, 30 Nov 2026 16:40:00 +0000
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
From: Phillip Wood <phillip.wood123@gmail.com>
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [RFC PATCH] quote: make sq_quote_buf_pretty() prettier
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Ben Knoble <ben.knoble@gmail.com>,
 Harald Nordgren <haraldnordgren@gmail.com>,
 MD Nahid Hasan Sagor <nahidhasan141400@gmail.com>
References: <ee7de58093c69fbbab686a68b5b781bc60d90a2b.1795798429.git.phillip.wood@dunelm.org.uk>
 <xmqqmrqt3ior.fsf@gitster.g>
Content-Language: en-US
In-Reply-To: <xmqqmrqt3ior.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/11/2026 00:26, Junio C Hamano wrote:
> Phillip Wood <phillip.wood123@gmail.com> writes:
> 
> I forgot to mention a couple of things.
> 
>> ... It also adds unnecessary pairs
>> of empty quotes when a string starts or ends with a single quote.
> 
> "a single quote or an exclamation point."  We can see the example in the
> table you have below, for the entry for 'danger!'.

I'll add that

>> +	for (q = p; *q; q++) {
>> +		if (need_bs_quote(*q)) {
>> +			if (brace)
>> +				quote_it = true;
>> +			if (quote_it)
>> +				strbuf_addch(dst, '\'');
>> +			strbuf_add(dst, p, q - p);
>> +			p = q + 1;
>> +			if (quote_it)
>> +				strbuf_addch(dst, '\'');
>> +			strbuf_addch(dst, '\\');
>> +			strbuf_addch(dst, *q);
>> +			if (!brace)
>> +				quote_it = false;
> 
> When brace > 0, quote_it stays true after emitting the backslash-escaped
> character.
> 
> If the next character also needs backslash quoting (such as "{a'!b}"),
> or if the string ends right there with an unclosed brace (such as "{!",
> p == q (i.e., an empty segment) but we emit it in a pair of single
> quotes.

Good point

> After the loop, here also is an instance of single quote pair around
> potentially an empty segment.  Perhaps a short helper or macro that does
> an equivalent of
> 
> 	if (p < q) {
> 		if (quote_it)
> 			strbuf_addch(dst, '\'');
> 		strbuf_add(dst, p, q - p);
> 		if (quote_it)
> 			strbuf_addch(dst, '\'');
> 	}		
> 
> and use it twice (the bs-quote code path needs to be slightly rewritten
> if we wanted to share this piece of code that way)?

That's a good idea

Thanks

Phillip

> 
>>   }
>>   
>>   void sq_quotef(struct strbuf *dst, const char *fmt, ...)

