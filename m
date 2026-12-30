Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621362;
	b=N4YnSr9f6SrnfKCb9A39sNgVeDUOedzpHieWyhI3xRXrA6TE2OHt4VJxfh5SKt+bnkTW
	 3yYS7dwChrYEU1+su0j2BdeW9w5BerVVtd7HJw+yKI4WcGmdfjLpGSTKWto34nVDI12tc
	 k5netd0f1XOu0CNq4Mvf0hgUXlGXQRVX8/qVzX8wUiXS/00CnSxEaqPRRYILbSjUessbO
	 qWMa23LLFWdhCYYPlmC7LuXfR5e6ZBql6VLc5uQo8bg+t2t4QBxEry5j37y9jsah7BbvE
	 nsQxA2rizrPQ0oZ1sLaW6BAfhG6/B9O/s4w57u8QrrSL9/mIrV3mqZIcIn5W9KCY3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q0njlPHQSjwNg3HBjtOulf2Td8wAzM2ZjTl0KANtzr8=;
	b=rf4ng55acGGlznTh3Jf+K//zV7apNnnozE7X3xBp0wevNL6YK3oO+1Z9JtGHUyAR3ZVE
	 gjO8lhT8bx2eC7g5NwctBuVVZPBNtYAcZXtRflFpCKYV+ATUYsieujC0csifRfP8FMsUy
	 OQT71XrQHn/KdwS+KF61Uk1PjppaHZkU9LjTAYmH0aEYBpjhlOeMFfKaxVp3L/GgYVKBO
	 GITmU2YT4ZiI5svzBd1Taih/LCtPJgP9Rbg++DqjOIb0mZ52xa7E+OttkXpn1N23mrxyY
	 B+rikUI7acwngdhJS0d9NZ43KWDGs5hco+QTyXv+JUgXec8xyps85ZXw9N6e5TYO0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g0L/oiRs";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70932606A335
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70932606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0L/oiRs
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso1142626366b.1
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 01:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621361; x=1799226161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0njlPHQSjwNg3HBjtOulf2Td8wAzM2ZjTl0KANtzr8=;
        b=g0L/oiRss5dpkmgfrqYSbjT5UGutBBnxwMIxo+ZPyLXStBIy4vBYp59aokKp8ALrQH
         BRN9i5zoKukpFdJO6p6K4re/C+F3HRgtomVZxPpdMmnuBuheiBgQfvXYarM60gMe50jN
         2qDVIdK9SJVSo5n96/OU0gDJhQpXY4C5OuI3tkQEkYg+nNYVcuGS/W7frmacxLOG8qYc
         Fz6MA75a/uPdsDzVpcCjxqT1k5y/7NCpP7ikQRCjG3DSJpS2Omcf0dbAq7MrgUxPoeuX
         dtBcTczO1/kY9hSA9t1FNlCy9pZFB7f/PK3XAME1tiYhWp+L5qo7oge/lNQzgJwNsXaE
         3lnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621361; x=1799226161;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0njlPHQSjwNg3HBjtOulf2Td8wAzM2ZjTl0KANtzr8=;
        b=i/Ib04iY4RkB0UDqur/MHbrBkAAsg6ckNNW857vy03uzGwCEBWB6a71MKNh9wGaATh
         SNOo27SSJX6qGLgcVJKC1HCSQUo86ouXFgKJc1ibzA7rbZ3svYCKY7tCGK/zeHXLqHZW
         cqJTEdxfEfFJzPDVfd+H6EHXz4SYiESUw18yvuwLl95JkvI8A+mNjsnu/ruUXcy+y+6f
         DW6dmNgYY2QtbgoDjVgJod6jejjt2j7N4l9GynlRAdGrbSIo3GCA9bH/hzigZGXu45hb
         rQl0FtDbnFCX60SRCRVw8rgpeh0+zo8h26bhqOTdoqViFSc958E5S/uyOb6xv97uleAV
         UXEA==
X-Gm-Message-State: AB4q+uGDxE60LWkhygTuZH87URnrDzhEARA0CNQIYtwSW1sj8WZUEUIm
	55o54cH/kfvSbMMNZRIrL7pIC7mt3uHtSOkDCkduIlcLzZj5vLAQeuUO
X-Gm-Gg: AZFdTZc9BnJcN7ypUGj9xpBQsVJ6M5tfFNU/Hww7VYPnSO6bKN/apT3zREsxbgnaQze
	McJh1L23+6gqW9DN9CvTMlGzvoAlEQQuGc6CuhBDHQD7tZuLgMtAp6mGCnvOIMea6TWgx+IKAzj
	NkzN4ZUSHm7SGWMScR2CciKbq5+U55ccooYTBQFbuTb2VAnOlwdOXvBsuVemoHgWpDvSpG8B1wZ
	Pq+PYMPLo4j8BIyGj2oedrYqErjVAMUSXJyimCU8BdN8nx7m8j50v3IfcIs009pytOS+q73plpo
	QdXkRuO6HovRg4hk+X7z5cI8K7fdhw9jcM7UvDO9MKJOLsZZFL96BbHH9NAPPgZ+ZD3/9vyK1l5
	Gv8w+PFau3XfbOkmEXykM4Xy3nsQb05DMKPp+2Bymbd0KDS01zXHzjNAwCXMgufMzrvr5inkmIE
	amxm3Q+SO/8EVZxVAWlrfR4/ekMi/S1As0L/70VXp2D20fwnjoohN3vRIqx4evLPSGnokqBSCC5
	gr1tpPKtWrlU3lf/9IaRDrUqXG3V3EH+F/EKcZi5f66Jc15eFXytAJVovR0kQKomYgE6BCkDxpk
	bM5gvx1iENi5wdPuZwVGRbBuWQLSP7aF5AWg5SgjeXG9KuXyxsSouqg=
X-Received: by 2002:a17:907:7287:b0:c41:6de7:7dee with SMTP id a640c23a62f3a-c59ea5d8951mr1461478866b.7.1798621360429;
        Wed, 30 Dec 2026 01:02:40 -0800 (PST)
Received: from [192.168.0.172] ([217.71.1.73])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ca89sm953097566b.68.2026.12.30.01.02.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:02:39 -0800 (PST)
Message-ID: <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>
Date: Wed, 30 Dec 2026 10:02:38 +0100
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
To: Alejandro Colomar <alx+git@kernel.org>,
 Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
Cc: git@vger.kernel.org
References: <azJknePGPM0Bpn3s@devuan> <azJvehatLCvkmvZ4@ugly.lan>
 <azJznXX_mNY7Ql9B@devuan>
Content-Language: en-US
From: Omri Sarig <omri.sarig13@gmail.com>
In-Reply-To: <azJznXX_mNY7Ql9B@devuan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 28/12/2026 15.49, Alejandro Colomar wrote:
 > Hi Oswald,
 >
 >> Date: 2026-12-28 15:17:30+0100
 >> From: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
 >>
 >> On Mon, Dec 28, 2026 at 02:46:38PM +0100, Alejandro Colomar wrote:
 >>> git-blame(1) should be showing the commit date, as that's the relevant
 >>> date when walking the chain of commits.
 >>>
 >> i would generalize that, and therefore link back to 
https://lore.kernel.org/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79RCNzgg@mail.gmail.com/T/#u
 >> (yes, again).
 >
 > Thanks!  I agree with your point in that discussion you've linked to,
 > except that I'd use 'CommitDate:' as in --pretty=fuller.  That is, by
 > default, I'd show this in git-log(1):
 >
 >     Author:     Alejandro Colomar <alx@kernel.org>
 >     CommitDate: 2026-12-28 15:00:00 +0100
 >
 > And with --pretty=fuller, we'd show everything (as is done now):
 >
 >     Author:     Alejandro Colomar <alx@kernel.org>
 >     AuthorDate: 2026-12-28 15:00:00 +0100
 >     Commit:     Alejandro Colomar <alx@kernel.org>
 >     CommitDate: 2026-12-28 15:01:28 +0100
 >
 > This is consistent and clear.  The fact that it's not very compact
 > shouldn't be a big problem.  git-log(1) is otherwise not very compact.
 >
 > Another related place where the author date is being used and where the
 > commit date would be more useful is --pretty=reference.  I reported that
 > some time ago:
 > <https://lore.kernel.org/git/aYNITpLKCEYFOOsw@devuan/>
 >
 >     $ git log -1 --pretty=reference
 >     3ceb274d1d58 (etc/cpplint/cpplint.cfg: Split exceptions to one per line, 
2026-12-28)
 >
 > That date should also be the commit date.

As Oswald wrote, it seems that we are replicating the same discussion that was
done on
https://lore.kernel.org/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79RCNzgg@mail.gmail.com/T/#u

To me, it seems that different developers (and workflows) have different
preferences regarding the date, and this is what causes the different
preferences here.

In workflow that consider the author-date as the "relevant metadata", it makes
perfect sense to always print this one, and I believe this is why both `git
log --pretty=reference`, and `git blame` are showing it.

 > I'd also reformat that, to quote the commit message (as is usually done
 > in other projects), which will differentiate the date from the commit
 > message better.  Also, since the date has a fixed length, putting it
 > before the commit message would provide better alignment when showing
 > more than one reference.
 >
 > Compare:
 >
 >     $ git log -2 --pretty=reference
 >     3ceb274d1d58 (etc/cpplint/cpplint.cfg: Split exceptions to one per line, 
2026-12-28)
 >     207a2f3457f9 (CONTRIBUTING.d/git: '.man' is another common suffix for 
man(7) files, 2026-12-26)
 >     $ git ref -2
 >     3ceb274d1d58 (2026-12-28; "etc/cpplint/cpplint.cfg: Split exceptions to 
one per line")
 >     207a2f3457f9 (2026-12-26; "CONTRIBUTING.d/git: '.man' is another common 
suffix for man(7) files")
 >
 > (ref is an alias of mine)
 >
 > I still think git-blame(1) is the place where using the author date is
 > the most confusing one, by far, precisely because git-blame(1) is meant
 > to be used for walking the commit chain in a directed way, and the
 > author date is completely irrelevant for that.  In the git-log(1), I
 > could understand (but still disagree with) some argument in favour of
 > the author date.  In git-blame(1), there's no argument in favour of the
 > author date; it's clearly a bug.

I'd personally not consider showing the author-date as a bug - as I see it,
this is a design choice. `git blame` shows the correct commits (that last
touched the given file/line), and it gives you the information that is relevant
for each commit (according to the design decision, of "author date is the
relevant date").

As far as I could see, user facing git commands are showing the author-date by
default. Having some commands that show author-date, while other are showing
commit-date might be more confusing than having information that is less
relevant for some workflows in the git blame output.

Maybe the correct solution here is to teach the git-blame command the --format
option, so it becomes configurable?

 >
 >
 > Have a lovely day!
 > Alex
 >

Thanks,
Omri

