Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591386;
	b=qREGnkAGaDsIwuQciBnp0YTtWAbNmeJExquW+ao3qzhJQF4LEzFGG7cT0obn3KyotD7k
	 lFfpw3Z5JxrKOvLKVcDhaE70mNa11qE+qj/m11OmYUn0FthwLbysvdF9B7CKBh0PjMuMW
	 iUm+C5GGRTrkhyI9LvdwnFEF5nKhIGCZ3A2kLXBy6fW5bc84EGhVSzimmF5oDh8PPxOkl
	 65oMiJDcDZPJEEHm2dmfH83XtUkyT9WyXn9V23J7yPUTMiK7TmXPSFF6oSFB7Unfy6h2H
	 /JStZThivq8cC4IZAYXr3AKmIHkrMyHmPjAcit/nCHhM3yxzcX/pqmwzobuHooDJqSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=//iUrg1RmmW6YSmU7XEE+fTLfXZdkfTsWPFTC24TGhY=;
	b=fZV8lkX3IHPlLND/7+ZHz042mlZNCqEPng9Jm2AD+V0fNk+GDTsLKw+2dnl8sSVEIcXl
	 EZAh0ZW/Qc1ca7vEYp1VAcrA36lBcm3gxoZ67q11ZHMRMc1+sMWX6hB6QPNd0E8Y3UUbB
	 dLkFGxzHYDR6RoGXFYM1vAEeI7wEiVgFqeUktX2lm8ah39rYC+bkSFs0tnFWsnVXaQTCp
	 I4aWNRs+P7L0lSIQV4GXynlhmXbPRzC0bQJKfRcULNL0ET4vHkf8l1yXIH3xPmzrVe8FY
	 4b4vY4VyEwD49GK7C3N/3PnfgMvrfBkj+Xvw89Yv0/N615DWu7ahGQJrXTMUEgqdvWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=comune.novara.it;
	spf=pass smtp.mailfrom=comune.novara.it;
	dkim=pass header.d=comune.novara.it header.i=@comune.novara.it header.a=rsa-sha256 header.s=google header.b=VGUqs1rQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58085606A32E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 10:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58085606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=comune.novara.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=comune.novara.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=comune.novara.it header.i=@comune.novara.it header.a=rsa-sha256 header.s=google header.b=VGUqs1rQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so724900a12.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 02:56:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591385; cv=none;
        d=google.com; s=arc-20260327;
        b=gZaMR50i9LWhgmB2lEztI6/oOTxYgYxosFZy+M+1Smke+EHiSW85HJm11vTr33KwYq
         GoWh4KQNW9Np7ec60L26K4J4G0FkPm4Jf+C+m3J5WKPxMJm+uOvACZXgKKmo/wn2rg5H
         h/lnEiIIe7F2gmrrKfxgjLmVJnEhX4tXBBjEtGv2pW3ovbIIF4dpGrCoX2Se4Z8Mrun7
         pzd0cbC9xvwOoC6qRu6mRm35XDht7KXdYL8gG8i6HVfqxiKsTGkAqKkPQ50y/cFOcJ3d
         j5tsGQHg+p0JHpN6HtHKDyIbcERp1B7B0l4EybJQH1GGq1gneHt6B3T3TEWC2FNtWUUj
         x6lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=//iUrg1RmmW6YSmU7XEE+fTLfXZdkfTsWPFTC24TGhY=;
        fh=bm91waY2R7Jico1itg21oev6307KxasPw6i9LYVZkek=;
        b=CbMVBsiQLczGRl+Vh46CCwoGnMnqPUNVJUX5WPmbdX++lTJpOG8Ia0h93A6wZLjbPb
         pJ0LF5y4GV0N+TxpGu0eDrEf6UTfO5aveQVgUEFbEjOhZjqwLa/OjedI66D/65PsM9ik
         BOY9U+rXxI1OKW/cXlVXnWddB2xMrqepE3n2jJc8C5dZ3Cp8LK2/VoYnB+0Vu1mJSDwh
         4kyPD/djQbx+Ewmcbc7fm4EzoH4vMERkMO/1HO44ULIXajbjO5VeTJJEsZTMAV2NG1QK
         N1ky+AzE4BCv+Ad3VkiIWvwwrNLQDnzAfkAOrDRyYX6MMfVHuAUkpnouDL61wGw8fuDK
         K35Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=comune.novara.it; s=google; t=1797591385; x=1798196185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//iUrg1RmmW6YSmU7XEE+fTLfXZdkfTsWPFTC24TGhY=;
        b=VGUqs1rQqrxCPqBAwDH/tqF3Hzpumo/EzCZe/18I1h9Rt5lP21hzQvZUG3oRKZ7pov
         AdhnsEYd55CWOK+lFnJtLYlCxgrn9aBTNBWxvxfDJa0amuF8DNikPCPxoECmrE9ccEDB
         6l9XfoLWCt2MCB9LbB/+tv+yGkDv9YLdmHeFqdX6qwm8iHFdLiRlikRAM0P0C3+BQVfK
         W2gWmSSihRc9ZU62zWrJ5RAH2661LlBChgVTeVwBw5vsTz6Y4ycMGyIHlCNuFTJG+5H8
         458WXpZ+s/ue6+4ElBelncJCMJbAPw3jrtcvhlBQH69I7WfRvpp3ch1a0k/56Krcgzl5
         6rZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591385; x=1798196185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//iUrg1RmmW6YSmU7XEE+fTLfXZdkfTsWPFTC24TGhY=;
        b=a44DjySnKwJ/0bzfFW2fNJhy2UmNfosviuAknmz21beNWh2g7xxLdw+J9WxDxSJ0lE
         d0h4r0ypyubfPt7FSeh+h/7YEX+el0RrB3hl+lJ1m5kElzQm4utADWatoNO4rzhfjwO2
         ffGOUVj8FYRAdx7uny1PBU6QQvlBUXzEdXg+fo7kLUCMQ5zVbwnKQnob7yyy1oC6MnHz
         8CNufefpUt078DT3w6jiK1wqY8xmHq55dPYtZDYCr/Kgc5HOfRIIUSJPIWQ9reFNKxbU
         xdiGbbEpJ+/DDSIGzh10U5Xc4qZDVspGY1xnqs4naJIa8NwFm5wgl3F635aYFQEv3AeT
         tS/Q==
X-Gm-Message-State: AB4q+uGln/5u9Q+/stJ6CBp/pEIiCadI7iSYhjqXVghs8FLwzsuWsJWD
	bggNRGngeIok740ov7oiYyjMGMGTz+2zZoDw+Cr0q8XAz/cZvw/ocYR32O+X0dAIZzuPhmghVjy
	qI69wJm8KIoiXM5tYLp25S6sgDO6Jkw7/SHBvBWkMm7j6Pji9BShm9iaglZOjwsSot7nvdqAibu
	AQIeFERfxDAvrLIPueaF3A
X-Gm-Gg: AZFdTZeHVBlpIGA4aW5d+Q1oQvqMSHZ4E8G6qKg/z3gjS3KhWrEUVZeTAf81dSa+R+q
	eG35WRopKpDJ38iX+URj9rc5/7DtvA4eU+S9ykqQYsAarbSnPzVD1HsGfJD20W4Dlpy1NR13/TK
	UOfhECy8rCaNyK8CnZHyiCgcKmQD08X5lblpwqHv2oxqq524d4SA4ypt2xDEP8Bc6WhOEZTwcTc
	ETXE8tnVBcqVi3aPsivawODbZLkiKMGBsEmuN0Z2aFz1Kn7Yg6Nn7Yr6OQQzDJ/lFYE+1RJlnLu
	7WT7bTfS2K2oBm1oukRRWvTLTrSEqwN81ZMLFZGJNF8kR1fRhjKN9lIWrWhLmf9URiMDyfRWyQs
	elUt1GnBfISt24qQ0Zs8dg4RoFJ+aSzkhUslajjRXvdDgV8jh+rCmLgCE95uve/5SDqVVuVYm4c
	wva3l/pI3nOJm3JnugJ28KlYL62ji2OK1wkxZDg4abYbUxdH8=
X-Received: by 2002:a05:6402:4053:20b0:6ba:668c:ad92 with SMTP id
 4fb4d7f45d1cf-6ca96196ebfmr3296635a12.21.1797591384614; Fri, 18 Dec 2026
 02:56:24 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMqLmU3ziFyQcTEBQy3X5yCw+_7FdCwahrv46XU6JR1fs+o_VQ@mail.gmail.com>
 <xmqqa4m3q770.fsf@gitster.g> <CAMqLmU0g6Gc8YZhNdi3WaS6AFaKeKcyRMsmyhJRYLu3ccTWmpA@mail.gmail.com>
In-Reply-To: <CAMqLmU0g6Gc8YZhNdi3WaS6AFaKeKcyRMsmyhJRYLu3ccTWmpA@mail.gmail.com>
From: Federico Boccaccio <boccaccio.federico@comune.novara.it>
Date: Fri, 18 Dec 2026 11:55:58 +0100
X-Gm-Features: Aa3M54qp_qiYOZNoIWdq8Le0mqdLyEh5DCdelvvZ_rQtoxkoBykoljRzQmxb3yE
Message-ID: <CAMqLmU1tmg+caXp2RqG8HEeF5QMQgPG3Hoi9zYAPaJVt5aYAFw@mail.gmail.com>
Subject: Re: Git does not record the originating branch of commits: report and
 other design problems
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, torvalds@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, I had formatted mode turned on, and I'm not sure if you
received the previous message.

Hello Junio,

thank you for answering. I understand that today Git has no concept of
the branch a commit was created on, and that this is intentional. I am
not asking about the wording but about the design: I consider that
missing information a design flaw, and I ask for it to be added.

The problem is concrete. After a fast-forward merge, after the branch
is deleted, or after a push under another name, nobody can tell which
line of work a commit belonged to, not even the author. Tools that
draw the history can only guess, and they guess wrong after a
fast-forward merge, after a branch deletion and after a push under a
different name. Teams that work with feature branches lose the record
of which feature each commit belonged to.

I am not asking that the name `foo` of a local branch be exposed. I am
asking that the identity of the line of work be recorded. My proposal:

1. When a branch is created, Git assigns it an opaque identifier. Each
commit created on that branch carries the identifier (for example in
an extra commit header, like the ones Git already uses for
signatures).
2. Names are not in the commit. They live in a separate table that
maps identifier to name, and the identifier to its parent branch. The
table is outside the hash, so a branch can be renamed without changing
any commit.
3. Each repository has its own local table. When someone downloads a
repository, the names in their local table replace the names in the
remote table for the same identifier, so everyone sees the branch
under the name they chose. Without a local name, the remote name is
shown.
4. Nothing is published by default beyond what a push needs. When a
branch is pushed, only the part of the local table that concerns that
branch is published. `git push $url foo:main` publishes the entry
under the name `main`. A user who wants to keep the local name private
publishes a placeholder name; the identifier is what matters for
grouping commits into one line of work.
5. A fast-forward merge keeps the identifier, because the commits carry it.

This answers the privacy argument: the local name never leaves the
repository unless the user publishes it, and the different names a
branch has in different repositories are no longer a problem.

Is a design of this kind acceptable in principle? If not, which
concrete reason prevents it?

Some other points of my first letter are related to this proposal, so
I would rather not split them blindly into separate threads. Please
tell me how you prefer to proceed.

Best regards,
Federico Boccaccio


Il giorno ven 18 dic 2026 alle ore 11:47 Federico Boccaccio
<boccaccio.federico@comune.novara.it> ha scritto:
>
> To: git@vger.kernel.org
> Cc: Junio C. Hamano <gitster@pobox.com>
>
> Hello Junio,
>
> thank you for answering. I understand that today Git has no concept of th=
e branch a commit was created on, and that this is intentional. I am not as=
king about the wording but about the design: I consider that missing inform=
ation a design flaw, and I ask for it to be added.
>
> The problem is concrete. After a fast-forward merge, after the branch is =
deleted, or after a push under another name, nobody can tell which line of =
work a commit belonged to, not even the author. Tools that draw the history=
 can only guess, and they guess wrong after a fast-forward merge, after a b=
ranch deletion and after a push under a different name. Teams that work wit=
h feature branches lose the record of which feature each commit belonged to=
.
>
> I am not asking that the name `foo` of a local branch be exposed. I am as=
king that the identity of the line of work be recorded. My proposal:
>
> 1. When a branch is created, Git assigns it an opaque identifier. Each co=
mmit created on that branch carries the identifier (for example in an extra=
 commit header, like the ones Git already uses for signatures).
> 2. Names are not in the commit. They live in a separate table that maps i=
dentifier to name, and the identifier to its parent branch. The table is ou=
tside the hash, so a branch can be renamed without changing any commit.
> 3. Each repository has its own local table. When someone downloads a repo=
sitory, the names in their local table replace the names in the remote tabl=
e for the same identifier, so everyone sees the branch under the name they =
chose. Without a local name, the remote name is shown.
> 4. Nothing is published by default beyond what a push needs. When a branc=
h is pushed, only the part of the local table that concerns that branch is =
published. `git push $url foo:main` publishes the entry under the name `mai=
n`. A user who wants to keep the local name private publishes a placeholder=
 name; the identifier is what matters for grouping commits into one line of=
 work.
> 5. A fast-forward merge keeps the identifier, because the commits carry i=
t.
>
> This answers the privacy argument: the local name never leaves the reposi=
tory unless the user publishes it, and the different names a branch has in =
different repositories are no longer a problem.
>
> Is a design of this kind acceptable in principle? If not, which concrete =
reason prevents it?
>
> Some other points of my first letter are related to this proposal, so I w=
ould rather not split them blindly into separate threads. Please tell me ho=
w you prefer to proceed.
>
> Best regards,
> Federico Boccaccio
>
> Il giorno ven 18 dic 2026 alle ore 10:17 Junio C Hamano <gitster@pobox.co=
m> ha scritto:
>>
>> Federico Boccaccio <boccaccio.federico@comune.novara.it> writes:
>>
>> > Dear Git developers, dear maintainer,
>> >
>> > I tried in vain to develop an extension for VS Code and Visual Studio
>> > that draws the complete graph of Git branches and commits. In doing so
>> > I found some design problems that no tool can work around, because the
>> > data is missing in Git itself. I list them here, afraid that I may
>> > still have forgotten something, with a reproducible case.
>> >
>> > 1. THE ORIGINATING BRANCH IS NOT RECORDED
>>
>> It is not "not recorded"; there is no such concept as "originating
>> branch".
>>
>> I can create a branch foo, make a series on top, and then
>>
>>     $ git push $your_repository_url foo:main
>>
>> and the name 'foo' is totally kept private to me.  You or others who
>> work with your repository have no business knowing it.

--=20

Informativa di Riservatezza / Confidentiality Notice
=C2=A0
Il presente=20
messaggio e i suoi eventuali allegati sono destinati esclusivamente ai=20
destinatari sopra indicati e possono contenere informazioni riservate o=20
protette da segreto d=E2=80=99ufficio. Se avete ricevuto questo messaggio p=
er=20
errore, vi preghiamo di darne immediata comunicazione al mittente e di=20
eliminarlo definitivamente, senza copiarlo o diffonderne il contenuto. Il=
=20
trattamento dei dati avviene nel rispetto del Regolamento UE 2016/679=20
(GDPR). Il titolare del trattamento dei dati =C3=A8 il Comune di Novara.
=C2=A0
This=20
email and any attachments are intended solely for the addressee(s) and may=
=20
contain confidential or legally privileged information. If you have=20
received this message in error, please notify the sender immediately and=20
delete it from your system without copying, distributing, or disclosing its=
=20
contents. Personal data is processed in compliance with EU Regulation=20
2016/679 (GDPR). The Data Controller is the City of Novara (Comune di=20
Novara).
=C2=A0
Prima di stampare questa mail, pensa all'ambiente / Please=20
consider the environment before printing this email
=C2=A0
=20
<https://www.comune.novara.it/>
www.comune.novara.it=20
<https://www.comune.novara.it/> - Servizi online=20
<https://www.comune.novara.it/servizi> - Uffici e contatti=20
<https://www.comune.novara.it/amministrazione/uffici>
Centralino: *0321=20
3701* - Numero verde: *800 668 272*
PEC: archivio@pec.comune.novara.it=20
<mailto:archivio@pec.comune.novara.it>
