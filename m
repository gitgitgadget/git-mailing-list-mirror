Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822306;
	b=CH1dMV5GZfMDby0AwNISLfD1FLy+WFDryG2HJnT5Zpa2cq2mG2SiypI9GGo0PA5ZGPxz
	 1YkrK6OLfr6M7duqStnWJ+U8WncS8Ob2BFWNZX8f5/Tprv3muzKuga1Axow9hELVYN11u
	 qonoXRVAff/rrXdenqlqv55JFq471VKNembRDK2dTdiv/hTleclw0jqyUutlIetTFeKfT
	 5f4dKgeSMwpTyxk7jbaV/VL7ZQyl4Z8rV91bDodUFh6K5W+7oSk+A96jPO9CX9Q9v/qTY
	 RbazX9S9cPtle9tsjoRAFHi61Em4PJeNFWs1tRftNm7Hk019BPyPNKcSCLMQBWPnnOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822306;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=y/8KNq4O0W/vIdmnZ/vdHjDQ8mMpXmqPeZFwmWCM5Cs=;
	b=MffH7Bw2Wj02P5o8/9wmQZNVzzTGaZdKvDjy401DdSIDrA/dpxeMzsH8mbslNFAp4gT0
	 zBHpoTIKBkqcAV6sMA3U9FqlDbAPisoXmeKObPo0PXsc1IGjfOkcK44c/SHAdIpSBAJyr
	 ShG7J7q8uggKpC7wLYirEqJpSKzOGZNJp733fUASnWT3ET4tY9PT4R8LpkQElYEwkAlxG
	 0qxrLYKUg/zcD9n6wWnOX2QTydl7vAUYE9GDQvYDwmeQAfFTuCHu0TH/auJp2o5/35naw
	 0lWcSkwTRmCH1VdkFwy8/f3lDeLwl/wmX7Hut/2v5+evcRBr2/6Q6TgN9F8D8WyBV5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=gSQUZNdu;
	arc=none smtp.remote-ip=212.27.42.2
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25C8606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 13:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=gSQUZNdu
Received: from [192.168.3.136] (unknown [141.255.129.53])
	(Authenticated sender: jn.avila@free.fr)
	by smtp2-g21.free.fr (Postfix) with ESMTPSA id 6B9292003DA;
	Wed,  9 Dec 2026 14:18:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796822296;
	bh=vigC/5sWGtuw171ixbEDWriuYKiJbDh8Zc11G8QnsMM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=gSQUZNdusOdggRe6coULVwt/6u+6oyggA8eMBZPcsmImKyAjMIipOqDRMAScjIDJy
	 zwW00M/PfKx8xMtrvaeUSTV4GusjWmocWAdNF51VnJNVpVmquHy+xGaseX7HYtOLmL
	 DnlgtE50e1jEh2+QpgUWclEHncG8/0/i6nUl5WYADHHmDuNmDG6PJ/ZfCXC62yAnAU
	 0Xw5F38/Nv/JJI4YDA4Z3IUH66IsvIelUPHq7uEEnIdAMW0D2r5blRSrLe7vlSBvCp
	 x7KZyb7VFDjbLZspDK+syIksT9eGKNdbkIOCyiRc6H8Jd5mUBjdDQdNEcy8MC+RXl1
	 Z9+flXHy46g+A==
Message-ID: <1bec528a-f4d8-4fb5-bebb-0ee5802092fe@free.fr>
Date: Wed, 9 Dec 2026 14:18:13 +0100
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
Subject: Re: [PATCH v2 3/4] doc: convert git-fast-import.adoc to synopsis
 style
To: Junio C Hamano <gitster@pobox.com>,
 =?UTF-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?= <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
 <pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
 <2fb5b7eb26e1b022d3c03251ebd906975b8283dc.1796588791.git.gitgitgadget@gmail.com>
 <xmqqfqw7uk4h.fsf@gitster.g>
From: =?UTF-8?Q?Jean-No=C3=ABl_Avila?= <jn.avila@free.fr>
Content-Language: en-US, fr
In-Reply-To: <xmqqfqw7uk4h.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 09/12/2026 05:57, Junio C Hamano wrote:
> "Jean-Noël Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:
> 
>>  `--signed-commits=<mode>`::
>> -	Specify how to handle signed commits. The following <mode>s
>> +	Specify how to handle signed commits. The following _<mode>_s
>>  	are supported:
> 
> Can a single-underscore "constrained formatting" _<mode>_ come
> immediately before 's'?  Or should we write __<mode>__s (similar to how
> <refspec>s is italicised in fetch-options.adoc) using the unconstrained
> form?

Yes, we should. Unconstrained is safer here.

>> -Here `<name>` is the person's display name (for example
>> -``Com M Itter'') and `<email>` is the person's email address
>> -(``\cm@example.com'').  `LT` and `GT` are the literal less-than (\x3c)
>> +Here _<name>_ is the person's display name (for example
>> +`Com M Itter`) and _<email>_ is the person's email address
>> +(`\cm@example.com`).  `LT` and `GT` are the literal less-than (\x3c)
> 
> Do we need to lose the backslash before "cm@" here?

Ah, yes. The special processing of synopsis text removes the need to
escape e-mail addresses.


> 
>> -where `<count>` is the exact number of bytes appearing within
>> -`<raw>`.  The value of `<count>` is expressed as an ASCII decimal
>> -integer.  The `LF` on either side of `<raw>` is not
>> -included in `<count>` and will not be included in the imported data.
>> +where _<count>_ is the exact number of bytes appearing within
>> +_<raw>_.  The value of _<count>_ is expressed as an ASCII decimal
>> +integer.  The _LF_ on either side of _<raw>_ is not
>> +included in _<count>_ and will not be included in the imported data.
>>  +
>> -The `LF` after `<raw>` is optional (it used to be required) but
>> +The `LF` after _<raw>_ is optional (it used to be required) but
> 
> In the previous paragraph, `LF` was turned into _LF_, but here it still
> is backquoted form.  Intended?
> 
>> -The <feature> part of the command may be any one of the following:
>> +The _<feature>_ part of the command may be any one of the following:
>>  
>> -date-format::
>> -export-marks::
>> -relative-marks::
>> -no-relative-marks::
>> -force::
>> +
>> +`date-format`::
> 
> We have two blank lines before date-format now.  Intended?
> There are a few more double-blank lines added by this patch.

Thank you for spotting it.

Will reroll.

