Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673370;
	b=Weo5OywHKwklcyv3a7mCiJz7hsHIuUnqBw1QNNNhVrG92Ztdr+E+nV+lfOZ7yHpSf3/1
	 dzBPt1DWlbcCOAIPHNyNEMqG6P6w+nLCw0REGHyoOjjRkdXJbCjuFQrt3JAV3bs6omtOU
	 TgwKqO7hXjnrmeTD+c7c7bxynGXoV7glw7L+bSN7Xv4ziURPUu5fOnd2fzrAyGP/fbbb4
	 sPVDnpIvB5wBq5euNfqtZmAE2gsjZTqgvnN6GHDpcMh2jBiAzD/9zrZJHiPoLOc06zvUG
	 Z1ZV+TuHib/KlD4ma37H21ixgk5dpJY524IuJxBPPEhPlAPF0bIGQXDzYGYxiYf3BZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NMhRwQI+K685rFfDcxs/RhDzsKyptgDEGbOIDa2z7yw=;
	b=U+JSWLPAhpR6UoCfjZGKgoKWQg5M7CROaJB72B3dhgVPv1viM9lVPwiWlP4YHI7dIDuX
	 ET5cZaxaWugJABdhcFZeZ8PapgwVmfvkkAcp2B9FLeSxg3t7TmXP9jWQmTJItPwV8rpeO
	 vPIKire2DbRCfRq9vijqyKdUI+SXlTNTlE21ltlfsvs6TRi75kW7n7GVlTki36UeUxivk
	 C3xM1bIHOc8P4ygvaJ8KxR7YHJIZE0II0xbICcxn49+vw9xsInk1ss4T/p6o1AxDeT3nf
	 7uKX7FRYuPwVv2wwwrCgEEVzp8PFALx5ZIemH7CHCM2iFc2chOatmVWyjk5pdPLPxhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x09Nbm6H;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8651E606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8651E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x09Nbm6H
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so23529466b.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673369; x=1797278169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NMhRwQI+K685rFfDcxs/RhDzsKyptgDEGbOIDa2z7yw=;
        b=x09Nbm6HKdqwBoVOtEiffcIebA0b8ydOyPe201493idkSRzZiebTi8shAABiMWJVVw
         VnvQJ5nyZN1xBUNEOOvALEne9d0nc92W0jzkXthtU9sykWXJpBMj8tj5q2DHJn0g4Dlc
         MefXnfST7pit13bkcz3cO5tPqwWfmUxRcqhD0u37zJ1MmD4Dsx0t1yWSGIuGu7E/mr3K
         ItaLxKe0lTNfFBLDTJjCG/MLu9loqKTC7dvqM9mvVK/gteXxx5BKN7zvrLOnwXgYgZnD
         9eSwsQ6mhInSuNSlGPeizG57zMCw0maL1ts0kxWHy2n2kSOOse3yngym6wgY6rQZFsG/
         E49A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673369; x=1797278169;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NMhRwQI+K685rFfDcxs/RhDzsKyptgDEGbOIDa2z7yw=;
        b=fL2h8zHMtFxcAu7UblmYksvK+0jhI6m+tE51US+ePr1niC+vke1KiEOpX+yMEea+5q
         Uil7B/r9+XVGj3mTiOEcdvNWGwadu3WJbIHJcA/0JggZOW3ui876RqXqqE+BSbmoQQ2x
         giFHNGD+Yo8t0usElUe5WeuhQ5H/uX7DR2wI9enCBYO6UoT4Yks5MlAp/VcS9bMoXuda
         hyvbKHdV/44P9FsPiEIAZ/Oqll6kGOJHpFuxpgYHCRKk+Oamyxaieg8KqGdGWyi13wgN
         8PV+uEt5/rm/K352oeyWmSCALnRSlpVLiBqidfba3LZCeBWyV7C30G94wPVwYqWJ8xVd
         z6wA==
X-Gm-Message-State: APuU4Z9IE0noCVBwaiYorXLCrt+jx0yIj+2RFNVlkU00wwD7eHPgW1gm
	OLHiEqAxCfiRz8O3grUROiQ4wpJq08OeFJn2GnEsz07AyJj28FtjtAOb
X-Gm-Gg: AZFdTZcOYiuhb2R9CC3mBHAMXVmAVJjW1kXRA3qTmUNxxuLubQJNxXIEEXTss1O4Kdt
	mY1QPbqDvhmrFL8gbFonMsnxaVOBRc2fFN9bUE4TYwniOTE0szH6T+yL7yRsWj/ntS4P13UzAGm
	KGfXrh1l+3Nj9IN07S04wvCfX2lMlI3qer9RL1gbzO7GOqcdOrLwo+Ob0PgaAQ+sIs0yoMe94gD
	//TyJmzxE7z4cWmsljGWmkiQ/w1HtJDNoG0PP3Ivp5vW9+bfHmYtRKP1Pp+6d1bH5MJ31busgkN
	421U4LMAqfrzls1wxU1IGAjuW1+irNaJoLKmkIUh3KpK4l4XM2TclAXY08ZpcWlh74CosVqZbck
	De9+e1ULRDRFO0V8F+WMSCeuZgHBEQSgW58d9tRsQSJoftmXKuR63S6GOE8Bqgl5cOutFH9j5iZ
	gL4FXJj16Qd6c4aQP+PLXnOLSu1OfCffRSi4i7KCA9U2Dw/g2VjK2LXxj4ILi656WDMUDukpadk
	7qiTK1xa7alvJS1l2HBKGYgfIHvgt924p5rF8GQuGpTWIscQmAtSYXwlB+cxtfC9NOb1ZLy0/Kp
	ldaDpUheozSCKS6vwIZJdr7s3wNpv3yW
X-Received: by 2002:a17:907:3e26:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c52624d20c8mr769542566b.18.1796673368573;
        Mon, 07 Dec 2026 11:56:08 -0800 (PST)
Received: from [192.168.0.172] ([217.71.1.73])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5571d1a463sm30177066b.24.2026.12.07.11.56.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:56:08 -0800 (PST)
Message-ID: <9e1a24e3-44c4-4c1e-bdd6-2b9a0f1ebe8c@gmail.com>
Date: Mon, 7 Dec 2026 20:56:07 +0100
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
Subject: Re: [PATCH v3] doc: update-index: update options and section
 formatting
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
References: <20261122152538.107580-1-omri.sarig13@gmail.com>
 <20261129184021.73255-1-omri.sarig13@gmail.com> <xmqqcxrd5tax.fsf@gitster.g>
Content-Language: en-US
From: Omri Sarig <omri.sarig13@gmail.com>
In-Reply-To: <xmqqcxrd5tax.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 07/12/2026 10.33, Junio C Hamano wrote:
> Omri Sarig <omri.sarig13@gmail.com> writes:
>
>> Changes in V3:
>> - The original patch was a small commit, targeting 4 missing formatting for
>>    options. As per the review comments from Junio, V3 is quite bigger -
>>    updating the formatting of the whole document, instead of only these few
>>    options.
> Great to see that this iteration aims to be more complete.
>
>>    The work done in this patch is based on similar work done on other
>>    documentation pages, mainly:
>>    1. For the general formatting: 9a99ef2da (doc: convert git-format-patch
>>       synopsis and options to new style, 2026-07-23) - as was recommended by
>>       Junio.
> Cut-and-paste error?  Meant to refer to e9a99ef2da, probably.  Below
> the three-dash line, this is harmless but you may want to correct if
> you need to reroll.

You're right - I'll update this in the reroll.

>
>> - As part of this change, I've noticed that the "assume unchanged" and
>>    "skip-worktree" references across the whole document were inconsistent -
>>    sometimes they were in quotes, while other times not, sometimes they were
>>    hyphened, while other times had spaces between them.
>>
>>    I've updated them to use the form that seemed to be the most used for each,
>>    though, now they are not consistent with each other.
>>    I also kept them with regular quotes (and not single quotes or backticks).
>>    I'm not sure if this is the correct format for them. Let me know what is the
>>    right thing here, I'll be happy to change accordingly.
> Using regular double quotes here is the right choice, I think.  In
> our AsciiDoc setup, single quotes render as emphasis (italics), and
> backticks are reserved for literal tokens such as commands, options,
> paths, and configuration keys.  Keeping "assume unchanged" with a
> space and "skip-worktree" hyphenated matches the existing usage in
> this page and in git-ls-files(1), so it reads naturally.

Makes good sense, thank you for explaining it to me.

>>   Documentation/git-update-index.adoc | 240 ++++++++++++++--------------
>>   1 file changed, 123 insertions(+), 117 deletions(-)
>>
>> diff --git a/Documentation/git-update-index.adoc b/Documentation/git-update-index.adoc
>> ...
>> +[[USING_ASSUME_ANCHANGED_BIT]]
>>   USING ``ASSUME UNCHANGED'' BIT
>>   ------------------------------
> The anchor identifier is misspelled.  The referring site has the
> same misspelling and they cancel out, but since there is no strong
> reason to avoid saying [[USING_ASSUME_UNCHANGED_BIT]], perhaps
> fix all of them?

Sorry, will fix.
(I've made sure that the anchor is working, but didn't validate that I spelled 
it correctly...)

>
> The title of the next section (skip-worktree bit) is spelled without
> any quoting, which probably is better than the above ``quoted'' style
> that is from older AsciiDoc mark-up practice.

Will do!

>
>>   Many operations in Git depend on your filesystem to have an
>> -efficient `lstat(2)` implementation, so that `st_mtime`
>> +efficient `lstat`(2) implementation, so that `st_mtime`
>>   information for working tree files can be cheaply checked to see
>>   if the file contents have changed from the version recorded in
>>   the index file.  Unfortunately, some filesystems have
>> -inefficient `lstat(2)`.  If your filesystem is one of them, you
>> +inefficient `lstat`(2).  If your filesystem is one of them, you
>>   can set "assume unchanged" bit to paths you have not changed to
>>   cause Git not to do this check.  Note that setting this bit on a
>>   path does not mean Git will check the contents of the file to
> After the above paragraph, there are a few command references inside
> single quotes.
>
>      The command looks at `core.ignorestat` configuration variable.  When
>      this is true, paths updated with `git update-index paths...` and
>      paths updated with other Git commands that update both index and
>      working tree (e.g. 'git apply --index', 'git checkout-index -u',
>      and 'git read-tree -u') are automatically marked as "assume
>      unchanged".  Note that "assume unchanged" bit is *not* set if
>      `git update-index --refresh` finds the working tree file matches
>      the index (use `git update-index --really-refresh` if you want
>      to mark them as "assume unchanged").
>
> The first `git update-index paths...` is fine, but three commands
> after "e.g.," starting "git apply --index" still use single-quotes.

I've tried to catch them all, but I guess it's natural that I missed some.
Thanks for pointing these out, I'll update this paragraph.

>
>>   sparse checkouts (setup by `git sparse-checkout` or by configuring
>> -core.sparseCheckout to true), if a file is marked as skip-worktree in
>> +`core.sparseCheckout` to true), if a file is marked as "skip-worktree" in
> Minor consistency nit.  Later in UNTRACKED CACHE, boolean
> configuration values are backtick-quoted, and in CONFIGURATION
> below, the literal false is converted to backticks, so "true" here
> could use backticks as well.

Makes sense, will do!

>>   The command looks at `core.ignorestat` configuration variable.  See
>> -'Using "assume unchanged" bit' section above.
>> +<<USING_ASSUME_ANCHANGED_BIT,Using "assume unchanged" bit>> section above.
> "ANCHNAGED" -> "UNCHANGED" to match the earlier suggestion.
>
> Thanks.

Thank you for the review!
