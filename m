Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399836;
	b=mauMEo+JNBNqvUPammwWg1N7UcK847mLg5x6s8ZchaH76futI/nAwdxnlzHsJpkh5mp1
	 iWoRCz8+o5Zd4OwuAvj75ap0fffQYw6v21a8ndXoD/5cdp1CN06VH0GDKie0uyBhbWAAq
	 OsTQAsaJjZzK05HYCVYvZdLra9zrCd+5+dZ6ty+P37he/tZnrmggWPuUl1PPQYDC5F4+I
	 r/totzoGbHUBuen4L3DWF2bSmSHL+IhNPYaakdM4jHyORUSnzaGbzrcoQpjdJRzfgiJ29
	 3WLcUwtbcQO/lgX1+nqNAwDcqSRACuk5+IpcgvuCdUZIqxaAoASdiqeQJXLpBLtD/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RB1Qs4sDIaEAhvgs4KDsWHmu/AFr0UFiFdPXZS9ztNw=;
	b=d412V1Dh/kTc/46gt4i9vjcFnGcoW9hzQSTO3jv+tIhvKx7teGXXOigM/M0ROvNaGc19
	 /cVUjmt42oEOOielvAyO54r4UpxPf6KxlrXQlLhA4htW4vZkbVOvOD5b9aBoMji/L5QXK
	 UCRIGnxEO1qvkHYl88GwMUCnIxg2C/ESvkie+dRQtmV66oqHy3X72Mnngt4c2EpG5oFJl
	 QVxW/QjPl4lXcp/cU7dWWmfci7tMUgGi3FX8u4XhHhyLDT2s/YvX+ZP8lwOKD9Dj/Fxj3
	 VKg0kgLLJ11mqjPA9xTLB83qrrfV8W6Fd/uwP7VwB/lD1H+so/C4odNtUlAfK9cCEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGd9Xzlp;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAC4606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 19:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGd9Xzlp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3013334f8f.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 11:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798399835; x=1799004635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB1Qs4sDIaEAhvgs4KDsWHmu/AFr0UFiFdPXZS9ztNw=;
        b=sGd9Xzlp0gWBnjBkURvIbgjpyiFrabRl6zbBfaJrUU29hD6BagU4rox/jbzunibIpw
         kZl77gHrFm0BG07H6WrGHXFibrBY1uYSgwz+zvCqU69BY77tXaYMt/GUHfuVp8aEzr/P
         BnLkqJQJGd/2Xl4YSeo68Sx36RMSgfA3P8k8gKdSWIWGqbRY9paOkxuVuqpI9AnB8FMm
         DZmXnqLLeYBl/gOLCNOYkUzis0khV8p0Qa3zKzL2kOO8+kcZU12YX//rdaYmj+bccQKI
         Lb8lviKAER5bpf9WzK0hxjcwbeN2Eok/YI6N8+MDyFSZAJNkyxMx1LDe6dU909ZO2sel
         IRPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399835; x=1799004635;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB1Qs4sDIaEAhvgs4KDsWHmu/AFr0UFiFdPXZS9ztNw=;
        b=quaf5FhvlnIV99+DqbRZVGwe2oTLXGLdDb7LVZB/f1VPGGhu1g6ZvXPpa9IeiMhcv8
         DEuyw6S91sGXhJA5UqzjfXFogEPBy+4AhimGG3CXCrwHrEa8hu3iX6OnRxZtVZ+GYfr6
         Y+5Uw6Zd9Y1WxZLvYNghagCn0OVMjhwNLk50FN1bd/jZGZ/PuWmmKkuasIYU0QBfb+Js
         /T4n0KeWvYoPBKP1SHgoPS0mLTGcqIqJXFdUeOT139GdN900eay1W7nkOOu+jVe3fUQQ
         0qnODfizvmF99VXjRqTEPB7862pXi2QTSEj9e+JLj6zLLpK9mwovhnP1WqX4c86tRd9W
         auUg==
X-Forwarded-Encrypted: i=1; AL+hErGeKKZNvOW/zLCNvE9MGQgaC18d56D2IQ71drOubTUWTeWtErEHyEGEBmjcEtN1mJqCIuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL8I1G3M17FpUKf0RbMFJxXUoHILrW8hVU18tlN7QCeribmg63
	MciCyh/RVeqk7xLuTo7xw16UOlHwwRtyXhR/5inLMin3VK0+et+/Xblq
X-Gm-Gg: AZFdTZde0e9YqbxoKjtJgPkjWIyX/5yexxWXZZnpBbmo1WlbLcjlUTdy7z8CNM3pUz4
	grws5JFJOqg08feVxBwmON4AFcMNPakLpi0+DBYfEUNzg3fIijQ1eT5CuCLnf5igs1a1WAdf5Ms
	ECUgxTxhGJ+bU3pStyen2LJEBjjol8BEIDy4p962VFWQNxFo1EMHPcLIXJDdbobmgPA7Jm1yN4m
	nH0CMFPlWzlRo+RkRtCKtc0wrDKuB1hBy+SdnE8U/e8/GFegEcCjLhcVEXQlJuyTYNJPcPlmI+R
	WLwOAwvPnihZmB5rH77UBCHNUOKNx5RzfNJdLsMKIO6KIbdm+Oen/32uZDePXr9730Iqm6Y6Azw
	vvByvfwI0kYR//jFMtnb1P/3BjJZLaP7BYuQRTSbX2g6HoVdKJ6jzPmOP00GQwpFsnPcUX+UsAt
	ZAGH1U3/xHXvvE5hh9uZUgMAYkMF31WXEcfbmW9Q4DDCazdQuboE5hQx/9k0yEyPVA7aAVziSBP
	ojkPb8T4XCFSGm62fwz/d1AJVA55LnrJafTe+AvV91SMI2Nj8yC5ypts2j7v+ABCC4dlxgPP33h
	KySIfA83g3iqF2+x+AJGzyRpT/DH61O3ENaRSNp0gbi+3Cqt0AI7CuP7W2Pr4LY=
X-Received: by 2002:a05:6000:2b85:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4eff7c2258dmr18713863f8f.22.1798399834540;
        Sun, 27 Dec 2026 11:30:34 -0800 (PST)
Received: from [192.168.40.98] ([149.13.196.140])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm32436109f8f.18.2026.12.27.11.30.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 11:30:33 -0800 (PST)
Message-ID: <dff58c24-7c86-4c81-a15a-4265007dc410@gmail.com>
Date: Sun, 27 Dec 2026 19:30:31 +0000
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
Subject: Re: [PATCH v2 2/7] status: say when the push branch was rebased
 cleanly
To: Harald Nordgren <haraldnordgren@gmail.com>,
 Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org, Aniket Gupta <aniketgupta3001@gmail.com>,
 Junio C Hamano <gitster@pobox.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
 <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
 <71fe3b4b4c56fb1ccffd18a9380a40a7f846b339.1797980313.git.gitgitgadget@gmail.com>
 <fbb0ee4b-04a3-42b5-b9f0-1206c0b6f8be@gmail.com>
 <20261227161115.24235-1-haraldnordgren@gmail.com>
Content-Language: en-US
In-Reply-To: <20261227161115.24235-1-haraldnordgren@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 16:11, Harald Nordgren wrote:
>> This seems to be based on cherry-pick detection which means that we'll
>> report that a branch has been cleanly rebased even if the commits have
>> been reworded or re-ordered. I'm not sure what the practical benefit of
>> this change is. When I run "git status", what I want to know is whether
>> there are remote changes that I could incorporate into the local branch,
>> or local changes that I could push. If there are changes that could be
>> pushed then I want to know whether I should use "--force-with-lease" and
>> if so, what parameters to use with that option. Knowing whether a branch
>> was cleanly rebased or not does not change any of that.
> 
> The clean rebase is how status tells that the push branch has nothing
> to incorporate, so that it can suggest the force push.

Right, but we should also be suggesting a force push when the local 
branch has been rewriten, or there were conflicts when rebasing, so I 
don't think tying the advice to a clean rebase is a good idea.

> But good point
> about reworded commits. When somebody else rewords the pushed commits
> and I rebase my old copies, status reports a clean rebase as well, and
> the suggested force push throws the new messages away.

If we wanted to detect a clean rebase, I think we could use range-diff, 
but as I said above I don't think it is helpful to do so.

>> We can see if there have been local and/or remote changes since the last
>> push/pull by looking at the reflogs for the local branch and its push
>> ref. We walk the reflogs until we find when they last pointed to the
>> same commit at the same time. Lets call that commit "C".
>>
>> If C matches the push ref then there have been no remote changes and we
>> can recommend "git push". If C is not an ancestor of the local branch
>> then we should recommend pushing with
>> "--force-with-lease=<remote-ref>:C" where <remote-ref> is the name of
>> the ref that gets updated on the remote when we push (i.e. @{push}
>> mapped by the inverse of the fetch refspec).
> 
> Yes, we can use the reflog for this. The hint for a rejected push later
> in this series already looks for the remote tip in the reflog of the
> branch, and status can do the same. With the remote-tracking branch
> still at C, a plain --force-with-lease expects C already.

No, it uses the value of the remote tracking ref when push is run which 
may, or may not, be the same as C. An unqualified "--force-with-lease" 
does not prevent remote changes being overwritten.

>> If C does matches neither the local, nor the push ref, then there are
>> local and remote changes. If C is an ancestor of the local branch then
>> we can recommend
>> [...]
>> <remote-ref>"?). If C is not an ancestor of the local branch then we can
>> recommend the user runs something like
>>
>> 	git range-diff @{upstream}..@{push} @{upstream}..HEAD
> 
> Status suggests "git pull <remote> <branch>" in both of these cases
> today, and that can stay. I would keep the rebase and range-diff
> suggestions out of this series.

So long as there is a formulation of "git pull" that does the same as 
the rebase command that's fine. However, in a triangular workflow, if 
there are remote changes and the local branch has been rewritten then 
"git pull" is likely to create a mess; so I'm not sure we're doing users 
any favors by suggesting it. I that case I don't think there is an easy 
alternative to inspecting the changes and rebasing manually.

Thanks

Phillip


