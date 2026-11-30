Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048922;
	b=h4j5AkxyRbfk4pRRh43U1MPA2xb4MunCzyOd2ez60JekiibftA7aIQ34X1K+l/sqdhX7
	 Ldd5D6r+7qFSHPeKM475C4f8oGPtmsmPjSN7EmcZLEbhqPlixCWYa+CFVBU5gVUdYaDf4
	 GR5NWliYExf95RGDeSfBg/5ea3w3pH3CfXqXOQUi//dgUMWJH8t2Ch/IwBzlZ2wpUnc9U
	 UZjM1J6t8xAX3kOYwvuOjH3vF9bcNKK65e+icziEJdmoRIG1KDIOh78JRaUytvnhkmJCW
	 mQ/3e0SEV8BGJNT0nIWx7UjuR3beaTMFplbfQCWpxT+Yo8J4BJ7NT8YRm0shLZTagDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FP5XOw0Z0GH+FGSLYNo8ZKf4V+yXzAVX/WrF8KoSVX4=;
	b=w/xSpjwh1fgb3faTYWWsgaQqxGn6GS2JisGvyZT+enszwZe+UE3jtcBoO7Ba0+dKVdXx
	 GW8CqNRZ9LW0iQM0WTj9NEi5eiTI27ZbEn8SKX/UpGEFIVfd0x+vy3rbHEGT9qxQ6eaqP
	 zCu4Rum26uR8zlNytAYYmHd70aM9WaPcmb+iBV8mQaADmgZqaiLAH+P0Ut29mNbAhGraF
	 GoehpW0Iwr49lqGnvEYaya2RTJwV1cuEeG1OjVFFf0sLgY3mbmdNA4A9Nv1293gJz0odU
	 DgN+i+x5Mctae0+KSj98zdkYzMbDKo2j7gNGO8K2txm/LjH8DjelzKzf8xuC/oQix5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nczX/xXq";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C752606A334
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C752606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nczX/xXq
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b467581b98so98679035e9.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048920; x=1796653720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FP5XOw0Z0GH+FGSLYNo8ZKf4V+yXzAVX/WrF8KoSVX4=;
        b=nczX/xXqjc61FCsC0FTkjQMDJy4IN09XAzdQfTfUFWIzfVUdUjVG7m+X+d8HWjFWmQ
         S1pWqLgrxfWPsTYyKeyrSLRKszOA+ZaeHQaAy/uTja9scHOLOJY97grisucocXV8lK+f
         8jExDxvpZuQinuMF2apsmPJFJrLu4u2Z2NjfEeZXyD1SbwNkwKOz+B75wxFiGj0iD0ct
         bPkNBVUriVieO84PYM+cB3iVFr6F/irXWTxGfN2zkmEjK93I4ncClL0umdC2k1FRk9Ph
         aKv677p/cf6AeoKFtl1qT6zyiFrH5twJQ0+/Q4KeUuqvhEW6HRD9XRPR9L98NsIOKyXG
         Ix2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048920; x=1796653720;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FP5XOw0Z0GH+FGSLYNo8ZKf4V+yXzAVX/WrF8KoSVX4=;
        b=Ots4I5f+PzjQWYm6hXW2oxZvUlymXLHTgPCfEdh80lUtrlwNMnLvDn4qHfhKNQNA8K
         ac6FdHw/zy+C+/+KYoHnUuVjT70RhjLXMuILEdstI6K1+vi976Gj03DdOFVAIO4tK/7I
         RnVXH7bWKdrd7VtTFGVYHpKOXUVdBr3pm6aXNzZh8pN+TAYWX0yBpdFw8kzY0ARhVFCA
         D1UAnuC/Zk+jLRD7nwbLccGYGp+k5dv+WhrOBn/3KKZAIldMEfvVWH0l1IwaNflfDHCW
         lRmpEWVGLGPfwf2FcVk2H2jt7m7oO7RZY+hbnZ3T1T774GSunxYD7fpW9asUFUDMIurw
         1Lnw==
X-Gm-Message-State: APuU4Z+QokLXn4zGzEoyYLpp3cEqdlYbLhiMpzs3y3zPcz1cxKIiWxiP
	NSx2bTflJPp+NjfVTm7/FZkiACN31n+4RrlpSZI/XP8pVAotLk6GLoOS
X-Gm-Gg: AZFdTZdwrPJ6qSQIwirOCpxR+7Ati0WYdPukIghDMXUeLuwOlpdi+C234KhqozZ7Zsn
	sZulKxbecfHFlZTCfDQmTb02VtYTV3mdmryBh/LUrDFlnmVPxc6tWzuniOhaOkBcB3DXalpfnhs
	2oxiuNnYnMckp98NAJkzLeWwFze8pQnyTqjGRpZt9q7O7J3qOib2oWTuTaSMOuPKAquCTUTChRe
	LKv8V7dF082ECODAcfNJFbMGY9R3lYdPcQyadsnxSpG8MAViIRQP8IuaTne7Xx7/NZGBxkeVYkr
	N7unPnRQ56KeJ63Oelhp/UadC5cA5gbCDhXl71gxkpCeeNT/O8X1XysQwzanzveNBWZrmFN7K6y
	57pfKdPYqscVF9KRJrTiUt5l3Yu8EcH7/WIc1nFtNhdeiXoXw1RPBb4q+vmXjkdt60DtqSBvm0s
	6ojkinUneHHkqTt4BYDPOdQouxK3CCSrYx6ces1EL/+WGvhVvKVAmMJC9Pky4JmsnFd0sh73FBi
	x/JZIiLtV6nydZ1Dv8zlBnIVQ85oOOJ0FXmFqMf/s3CqMWuDneKdeX9Afjf0s/DQ/OHrMaw6cb1
	Tpt6uuaNEyy1987FgwMTDvR/fQhd7p+aFxHGHYO0RuWXhbloAstLdyEx35H2nBXBcoQDnTZJJ0I
	f9GyQdQCVkHECUc2hTf/gPLwrJRz+
X-Received: by 2002:a05:600c:64c8:b0:4a0:1c0e:b057 with SMTP id 5b1f17b1804b1-4bb887e2380mr615594075e9.4.1796048920258;
        Mon, 30 Nov 2026 06:28:40 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624728805e9.2.2026.11.30.06.28.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:28:39 -0800 (PST)
Message-ID: <17b979e8-670d-4fb5-85bd-17a744a4487e@gmail.com>
Date: Mon, 30 Nov 2026 14:28:34 +0000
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
Subject: Re: [PATCH v5 3/3] commit: allow -c/-C for all --fixup variants
To: Junio C Hamano <gitster@pobox.com>, Erik Cervin-Edin <erik@cervined.in>
Cc: git@vger.kernel.org
References: <cover.1795562078.git.erik@cervined.in>
 <cover.1795867565.git.erik@cervined.in>
 <9ab3665cfc381e54b8412c0bb0dae82b72d2d497.1795867565.git.erik@cervined.in>
 <xmqq4iczij0x.fsf@gitster.g>
Content-Language: en-US
In-Reply-To: <xmqq4iczij0x.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 29/11/2026 18:34, Junio C Hamano wrote:
> Erik Cervin-Edin <erik@cervined.in> writes:
> 
>> Plain --fixup turns the editor off.  Keep it on when using -c, so that
>> -c isn't silently treated like -C.
> 
> I believe that this matches what Phillip suggested us doing, and I agree
> that would be a desirable behaviour.
> 
> I however do not see this combination of --fixup and -c covered in new
> tests in t7500.  Should we have one, or is it too trivial?

It would be nice, but I'm not sure it is essential, it seems a pretty 
obscure combination of options.

Thanks

Phillip

> 
>> Helped-by: Junio C Hamano <gitster@pobox.com>
> 
> I do not think I deserve this line as much as others would.
> 
>> Signed-off-by: Erik Cervin-Edin <erik@cervined.in>
> 
>> @@ -1396,7 +1401,8 @@ static int parse_and_validate_options(int argc, const char *argv[],
>>   		} else {
>>   			fixup_commit = fixup_message;
>>   			fixup_prefix = "fixup";
>> -			use_editor = 0;
>> +			if (!edit_message)
>> +				use_editor = 0;
>>   		}
>>   	}
> 
> Tricky but true.  Naively if you do not have a message you would think
> you want to use editor to give the user a chance to supply one, but that
> is not how this part of the world works.  It might deserve a short
> in-code comment why disabling of use_editor is done here and only when
> !edit_message to help future readers.  I dunno.
> 
> Thanks.

