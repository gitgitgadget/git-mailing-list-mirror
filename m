Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664138;
	b=4igia8h5qA+NISy5LieWiCMA6Kx/YwVWSG3vJiGtrd+2x3/S3jRup1fSzGymzhqzJwnu
	 HwV6ziETgfGlgZk0W33dPQny+jqI4C9Yov1T7K2KMJQVyXoLxz4Xlws4hegXUQNlx4z+u
	 PQiWTvxDFO5tyrEpaahg2ykjPT2/X4Toy2t/cITfjxnxTHfJ4wAX/cz1XnWERXbw6cZKY
	 db8M4US/Cpj9leVktVxHnmjafN8ASHXsg2Hq938CAtpAmSrkDxwEUP0lC7by0r2QMElFZ
	 5a8O3FlwWCMwhNka2YZ5VKNbZiUTwuBFAcXKl5n78V/ILl+oVCrrF+u9GdfbapWhPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gKUdEmnPkxBnLsoSMQAmcriBFUHrIKnGTzTSnbkcxMo=;
	b=hJbxckZOHMKVHOAjbyqA3w8U54xeVz0mV5cJWo+9WHH8o6djEPhPKDlMUqZFuUUaSNsc
	 bH0Q7+UIWomzgBa/G8I9+aO/mri3uwNlSVohBT9PCJ4Jt44HM1FVIwWZFYNnk9SWX9SG+
	 6V1/3F99dOdT1Lbp9s7/fI2VFd88NvXdP/VHlVXLRRRhv0e1BGb4Ah0cr2aA7aIATw0Na
	 epC98B/TbNukxvZqBCZuYYmOj3Wk960EA6t+UBlXXpgVTfGj19UNQdgK9HhahmELyDg1l
	 1gXO3pTL6TxzlRGgp/lzfWcZMu6+UhxJmjQPs2vtA1VeSKf31At0JkKNm/bpzX1vB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bFNxup9;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACC1606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 20:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bFNxup9
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so1171110466b.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 12:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798664136; x=1799268936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKUdEmnPkxBnLsoSMQAmcriBFUHrIKnGTzTSnbkcxMo=;
        b=0bFNxup9XQSlab+uH05JmibOx9bRKR2luWxrEXDmk42w3dSOCDEDtJNLnW2EbzK3nR
         LflmA9GH1P1rso0e5F8RJBSMyoy88ctS1X7JehulW0Bzctcr1ibjHpE75qCa34JZ+Q7Y
         djS4JuUNMAxop11p/zYwCh8phzbUHIr+2I6xTM8hVpLPeasDwuwm5trgA4ooqwnaCBdQ
         O+jX9W3yIdBxahf1KchlIUO4iGh2PQvOWo7qnNPCrPPPb+nvCxNKx7m7tAecEQ/nsmqx
         ycetnIZNwxkp80vB+etxE4EvPBhgQDN40XmLBKjKyrv9Oqh7ajid3rMLoEDYWwb6yptn
         aCBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664136; x=1799268936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKUdEmnPkxBnLsoSMQAmcriBFUHrIKnGTzTSnbkcxMo=;
        b=h1QE8XN4gDbrCf7NIvjSw0xWWgd6FmqfbIa1xzhzaRNLFdF9GZpTSaxEs0G5yGMmnH
         7nDmYTzt7wdZNpBPt35lddlJDB9L59XE7C6yZhG7osbnB8zI2Fv4qyirOsYgG0hOvViE
         AtU6xH/0MwrGwqweG30pwMO816VBk/KQCOpqiIwLCtXRDHH+/hClCVnp7QUnXb/5miXr
         x4Kj3cxsuL/DgokSBoIg7xTb9KHVnv/V5va539mBBR9XRUH7RwcHka5+NEu1jsr0eNWr
         Ps7veIBvnX6GDB+1mw10K4GxDxIxuzwTPRAccaf4o473KwrbeN2fSbz3EqbQEE++vfPd
         t+HQ==
X-Forwarded-Encrypted: i=1; AL+hErEaU2HTd7Ljc04vICD6jjSg+Omi1XpAwDZ4wyAUEKUpTTr41xNcxnAwr2seQleqt4PRIuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBpWp3PxgaaDjHp1OOTecyToJ4y6tPyegs4fZ1WgvGSjw9L7W0
	eqR3K9ye/qmIXKEmC5dRki896Wp5uw3msbg9SL43uDTlQ6XAL4hNTXWC
X-Gm-Gg: AZFdTZcOXmgL6SCPH1kYpXZFZrQiwhGoCqz6EdYdFXp6ueuhfXiNZvH6CJ0t1gAeKFq
	w7kdX8X2SDy8RALZ3gzCoNt0kWpJf33DinfrFZWcLid0dGUI6v+YpTWFzNk1kZxOOBZwL+GhLL3
	/7Oujo8mo0gt45FCxwNsKp3BfYatqce290WuHY8JVP6qH3dC0qNCzJLP0DR9EUHYqNRa1lfbhLj
	eFch1x/U5Lf/1VMPKT7IZ5jfVeKzE9+waaawKUFagH7lF9I+IIsuPO7owlVNjkE8LG8q4K6faDr
	FJW2eqhlJTSdnpRBY/pHgetEnYAp+MtEb8kxjmdfmcFFK4Oi9Ph79zEjpjlYA6pRKVW9H9hChPS
	eXWNptwu7vZRyea7aYSP/tjDr6POLmCXTDn9LyNn3vj2dOE3ISwNLsnXZyems4PGGKEVBL/GJD5
	+79edPjzswBZweGZV+43ruUg7+r00UFra0fOorF9TdMYQ96c/rysBwAbog48TraZvXUkIJ5W/Tt
	yU1JXdwr+XEiAozoIULpVldG5YN7NQ5t1Csciqbclhf4n7GpQqs7cdf/jOGsU5fdQbMt8gkBh9x
	rpMhodTLB/mP5WfFMTW0HlYIKZVRWeXiHyDN253pJyWn4D72rDnlFcI=
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id a640c23a62f3a-c59ea81a87amr1718183766b.29.1798664135910;
        Wed, 30 Dec 2026 12:55:35 -0800 (PST)
Received: from [192.168.0.172] ([217.71.1.73])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a62b8a92bsm305768866b.85.2026.12.30.12.55.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 12:55:35 -0800 (PST)
Message-ID: <32728c59-8db9-4ac4-86a6-e45f9ffae21a@gmail.com>
Date: Wed, 30 Dec 2026 21:55:34 +0100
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
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
To: Alejandro Colomar <alx+git@kernel.org>
Cc: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>, git@vger.kernel.org,
 ben.knoble@gmail.com
References: <azJknePGPM0Bpn3s@devuan> <azJvehatLCvkmvZ4@ugly.lan>
 <azJznXX_mNY7Ql9B@devuan> <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>
 <azURRv5WWu6h6FYP@devuan>
Content-Language: en-US
From: Omri Sarig <omri.sarig13@gmail.com>
In-Reply-To: <azURRv5WWu6h6FYP@devuan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alex,

On 30/12/2026 15.16, Alejandro Colomar wrote:
> Hi Omri,
>
>> Date: 2026-12-30 10:02:38+0100
>> From: Omri Sarig <omri.sarig13@gmail.com>
>>
> [...]
>> As Oswald wrote, it seems that we are replicating the same discussion that was
>> done on
>> https://lore.kernel.org/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79RCNzgg@mail.gmail.com/T/#u
>>
>> To me, it seems that different developers (and workflows) have different
>> preferences regarding the date, and this is what causes the different
>> preferences here.
>>
>> In workflow that consider the author-date as the "relevant metadata", it makes
>> perfect sense to always print this one, and I believe this is why both `git
>> log --pretty=reference`, and `git blame` are showing it.
> What workflow makes the author date relevant at all in git-blame(1)?


The workflow that Peff and Junio mentioned in the other thread, where
the author-date is the date that patch was sent to the mailing list, and
the committer-date is the time the maintainer happened to pick up the
patch.

In this workflow, the author-date is the relevant one (much closer to
the time that someone other than the author looked at the code), while
the committer-date is more arbitrary, and can be less relevant.

When looking at the git-blame output, I might want to know when the
change was created, not necessarily when it was committed.


>
> git-blame(1) is a very specific tool for working on applied patches, and
> not on mailing list patches.  I work with patches on mailing lists, and
> still find the author date irrelevant, and very especially in
> git-blame(1).  


This is fair, but other people do find it as the more relevant one.


> git-blame(1) is meant to work the commit graph linearly,


Can you maybe expand on that point?  I'm not sure I understand where
this is coming from, or why would git-blame be the right tool for this
task.


> and for that we need a commit order, which is represented by the commit
> date.


There isn't any guarantee that committer-date will create a linear list
of changes to the file you're inspecting.  This will work in a
rebase/squash workflow, where your graph is linear, however, this is not
the case when your graph includes merge commits.

An example where your workflow is giving wrong results (using
committer-date) is the git repository itself. If you
run `git blame b8df996a24bc06948c56486b388fbc1434fcb18b --
builtin/add.c` and look at the dates, you'll notice that the 2 most
recent changes to the file were done in:

- ecdda043e0 (odb/transaction: add transaction finalize interface,
  2026-08-21) - line 474, for example
- d0ee845a71 (builtin/add.c: replace run_command() with direct
  apply_all_patches() call, 2026-07-11) - line 28, for example

Going with your original workflow, you'll run `git blame ecdda043e0^ --
builtin/add.c` and expect to see the changes done by d0ee845a71 there.
However, this will not be the case, because d0ee845a71 was actually
applied to the file after ecdda043e0, through their respective merges.

In this case, both committer-date and author-date are not going to
enable your workflow.


The tool that will enable a workflow of walking the commit graph is
git-log, as Ben mentioned.  git-log already contains a lot of filtering
flags (the mentioned `-S`, `-G` as well as `-L` for example), so I
believe it should provide exactly what you're looking for.
Can you maybe elaborate on why you find this workflow inefficient,
compared to the blame workflow?


>
> Please clarify: what is the use of the author date in the git-blame(1)
> output, in any workflow you can imagine?
>
>
> Have a lovely day!
> Alex


I'm all in for discussing the default/available dates that commands
should present, and as I mentioned in the other thread, I personally
also prefer the committer-date everywhere. However, I don't see any
difference between the blame command and the other date-showing
commands, so I don't see a reason to make this change specifically for
this command, while preserving the other commands as-is.



/Omri

