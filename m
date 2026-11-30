Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049757;
	b=vaW8t+NZZnkB2oQ3lQB7knihVquIwOSsrbSfhgFvd0CyoQl6CmAPFxh2maTokxo/in8+
	 h9S3F94OeIIURGifRWPCQItsc8q+pkytlJ+QnQXWlvfg6MkZ0aNcj0IXEQAOP6C65C/AO
	 A+UYgNT8Svu7vTcSV9VORac+aA/FGMxlSX0P6oEwEOI/CDAszVpCKcCrEe5j5XlykDHxk
	 t486JmyWHw16Z0pgjhRJowMJ3XQ6E7HftIm9ZDZZg96ouZln/W8NOkwprcs2DYJM1bGbQ
	 5+fft/WzVhKp5m0zq4+82UoH6PlRv+JTPTtudWWKbkc2FbXZ07D8kPUXc0VfITfZ/uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pjG/YOqfc9DwQrPsSm3Rtc1mNsjaTusCHyb/kBwCljk=;
	b=f8KIB6oB2TH/Rreca6pL5T94yUglu2JSq559dCRmaBWvxFF6/5dd2uJS1SCwcdRin5Go
	 y9O87nHeQPYyo+EvLjQVZ6yHRDwxBGiYle/9eXsrXDeyr4Ot/FRjhKsljrKZMcc7bIArp
	 14fKzfOeBiFRfMAiqfecBBPJVzCSzGITnIUOKdVWCZblFTPDhIIK7ADUfMxDkuswh/jrE
	 Y+JxMkjpRkJlVGJYr4TE5R3kdSO0eOFbOD+r5MNGxt1l45MP2uuOyMfqAfyca88ExFdQc
	 5qW3MGGGvJ5xTrdb/2RSGG044ZljAx+cdj+oTv1LG9yoO3314O2NQS3NibYTIQY+UOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hA2cu3aE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3230C606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3230C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hA2cu3aE
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso7451660a91.2
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:42:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049756; cv=none;
        d=google.com; s=arc-20260327;
        b=R920AqTdKVTt2xcbKzvACZUyk7d0tavg+8sCwk0r+gW6LX+tRZV2arxI8pdGFZadEZ
         ZnBy96dU/Zbgt5P8D4ZRbP34K3WDPk7+JVSIh1shrPilttpIlyIZWZE0h3rlC+25sWmP
         wEmRfMs594plVBiiLBmiRG8AhflAwwCBnFgkZW8pQ5zE7wm7wKXuJCdUX/Mk0MtYpKhu
         RstD2K+/Q1u6ji88QZRHmrsSNEMEgIPfwAuDD3IM9J8EG/78seTsM1cmRq96cSg+brjn
         8U8yVuGwfW78wRHo8kZX9OtZjvlmL/FM9bY5B4ESXCBA3/+8cXNOsdJysygjwCGue5oX
         /MqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pjG/YOqfc9DwQrPsSm3Rtc1mNsjaTusCHyb/kBwCljk=;
        fh=0e16ZAMHDr2sdeKpkbIJiQW+y+IJGwY6DLlNOktRd1Y=;
        b=ZlwVDwpKm+yfQyZGCCDOnQouU+5ZM16LDiwT68NTXWQEu0psZsFzfuAOSRlp7tlcP1
         ZtfRnVbd54QYD8hNJdNthMr1QokqByzlCQKzNRdds64Y2gKtLmRoRd+YIhe6Q9x8I9eK
         S8yGYmqlYIraYM74MghS6xLz3VfhDLw+Yt9PjTHRw8EmQDewNZUzKi2J6Wy8tQzs52c2
         ynYpU7c8Wyh0ZJ5jTK1UqFtXB8JE8GTQcbyV9fDUJCD/uZV3fZ6NtaB3/LOISQRCHz/R
         3/9Qsy3lUqyDInnMjn2t8Wy56un4IbdBN1qcCchn8LX5UqfyQ1JksnX/Qe0Naey7MwUI
         eHcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049756; x=1796654556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pjG/YOqfc9DwQrPsSm3Rtc1mNsjaTusCHyb/kBwCljk=;
        b=hA2cu3aEiyBqxo4rq2WTKlMrhGWkkVbbdYo7mcsQN0aQcBtzwYGrgHwbW7m1WsxLyA
         M3j3axPFH2w0ZyGw8KoE12rR+2aJB9g90UabY+9IlrZewgZAMVgHjF2Ntk24OGG/7JEv
         QSjmpGJIV8+JEJDtW91zbGzc6T/eWEwJmcM5Df7+eaQXyRNV209u1zteafiAgEmdMV88
         AcOjiqFRKqo+tNas2uPZ+3iUNLyFb/rl/4IBRJRCIz5b9FhIgmXV4BV7AO8AL8ItR3HP
         rEgLClcXXP7fzDYsj/XQEE9c/UtdI2+VBNjAnKre9+gqOJhsazvc5kEjURCA1rYXLLSs
         osTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049756; x=1796654556;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pjG/YOqfc9DwQrPsSm3Rtc1mNsjaTusCHyb/kBwCljk=;
        b=p7d7Cv5tml5rAS1InnUpSel8DFMgjVxEGhfdvdf6jvwkegiqLojn5hJYAfvTD8kThJ
         iC2wcZStUyGnR9NZXj2PkmbY0cvWEp4SiHPXoxrn5P4dz+8YqZbJ/39OZ5fCMRinltB5
         lQKmJ/ggqKq2yvYOHsdCHEeObI2KK/HboxCh9B21uGylYYNYEb+UNmNdXDWt4OAkSNOo
         wEr4Z5EZaJSGhdnKKa/y34AF+e+3HEbcZTN5LyV5gLVu1HPyu+CTmMwhX9oCQIBEaJYC
         iFHEZo7MrIVnHefRlHgDHeLFQTR82yb+tIF6psnFV8KORSP0KGzXxPizu7tkxDF1lIai
         zfaA==
X-Forwarded-Encrypted: i=1; AL+hErFf5a8H4nYGieR+mKE3y6WH9ss9AN5OacoaG465JVjJ7DkCfa9thV3/svc4fh2ah0htH+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NBcG8HF0S0KmE/NFmJToI7ddaOs+6Qxa7oUZWsJ/nzXicic7Y
	YwiKgPzCSyCIyExK0rCr3Po+CRCl9AdGNGFpIDp/0Mf30Lse3U4c+VgPW3gdWladcNRVMPsQSFF
	RAUxXF6GBvrDf/5RrZoGk/4Pa+K+UbTk=
X-Gm-Gg: AZFdTZdL9vitDdFi82G5TlFaNqvjXjHIpy1h1aKCtl7GkhPZfdaiTjORyiKuoAphJYg
	NHYGspjDOBA5ZvXxUPqS/8z6PM+1+Cj7QYChu2KTXMMbm1Z0hq7iD2xJwa0jZZczx2glzLeoNdl
	Kh2FGoEaoxM69GWgF5tSbDOBJ4Yo8f8jNMh1vVH206N0RvtFMiq4j1tjs2UUUKqzPgEH+dRZLBn
	22vH4U8BsL1OVnC7bU9A6s1iAFVCq7qZTfK7bGhCqtMKdkVLvuud4QeDh3wg6Pl3Kk0ePVkHLoV
	t93mqA+l2+ZrbdRwJCxqWqShptOENvG8XQMTgZyVz/kdrv74/s7Ztem3smibqfHfaL1xoyP+5Uf
	mBOCAOqu9Ordd4tcU9mKTjKuNBCPX/0j4Y4hUXJDyFxFshbn8z9dzB29fNi2CpBJbRCU+nQMVc7
	G/Rmc20+38rqJaP9qOfvHr25IwoUmAz7aLuB5LTSqjJ08G0VUEHWFR4S8fByJc/Kulo6kWLRH7+
	+VLMwG+UTDGsw==
X-Received: by 2002:a17:90b:2d8a:b0:3ac:450b:164c with SMTP id
 98e67ed59e1d1-3b41c96cde4mr36674455a91.47.1796049756427; Mon, 30 Nov 2026
 06:42:36 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <e6af5d1e-4ca1-48a5-8a84-5e0cefbdbc2b@gmail.com>
 <E50044F1-41F6-4FD8-9A22-A43FF36932F2@gmail.com> <xmqqmrrwywq8.fsf@gitster.g>
 <CALnO6CB5uqHpeJm9QUC-J7n=RBVB+0pXRuMfaSQZt7mHoZbasg@mail.gmail.com> <f0dd8e55-5165-4a28-a623-748bf6c86d76@app.fastmail.com>
In-Reply-To: <f0dd8e55-5165-4a28-a623-748bf6c86d76@app.fastmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 09:42:24 -0500
X-Gm-Features: Aa3M54rSf__es4psC6pdqU-m2MaSm0FIPKZBXb0FLf8hUDIP_x-Dlsu9jDG5PMQ
Message-ID: <CALnO6CAqrt-1JgiUe9QJzwMFuz0U6NqE0LXWJ-=AMtQbTUpMEA@mail.gmail.com>
Subject: Re: Notes, refs, etc. (was: Re: [PATCH v10 1/5] fetch: add remote.<name>.refmap)
To: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Cc: Junio C Hamano <gitster@pobox.com>, Phillip Wood <phillip.wood@dunelm.org.uk>, 
	Thomas Bachem <gitgitgadget@gmail.com>, Git <git@vger.kernel.org>, 
	Harald Nordgren <haraldnordgren@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kristoffer,

On Fri, Nov 20, 2026 at 9:25=E2=80=AFAM Kristoffer Haugsbakk
<kristofferhaugsbakk@fastmail.com> wrote:

> I don=E2=80=99t use multiple computers right now. But I do have both priv=
ate and
> public Git notes. In the work repository I have this
>
>     [remote "o"]
>             [...]
>             # NOTE =E2=80=9Ctracking=E2=80=9D idea came from the Git mail=
ing list
>             # NOTE We cannot use a negative refspec to exclude branch thi=
ngs here
>             #     (what I wanted) because neg. refspecs cannot have
>             #     the destination part
>             fetch =3D +refs/*:refs/tracking/o/refs/*
>
> This is from some email thread(s) about using a namespace for tracking
> all remote refs instead of just branches. Now I have the state of the
> remote notes in case there is a divergence.

Thanks, that's a neat idea. I think where I overcomplicate by trying
to simplifying is fetching the remote notes into the same local ref
that I write notes to ':D

> > The "usual" stuff to make my notes important, but still show amlog
> > notes when browsing history. (The origin remote section is in addition
> > to the normal remote section with it's url and heads->origin/
> > mapping.)
> >
> > [remote]
> >         pushDefault =3D benknoble
> >
> > Push to my remote.
> >
> > [remote "benknoble"]
> >         fetch =3D refs/notes/*:refs/notes/benknoble/*
> >         push =3D refs/heads/*:refs/heads/*
> >         push =3D refs/notes/benknoble/*:refs/notes/*
> >         push =3D ^refs/notes/origin/amlog
> >
> > In addition to the usual config added by "git remote add", fetch
> > remote notes into a local hierarchy, and push them out, but ignore
> > amlog, and don't forget to also be able to push heads. Without the
> > heads map, "git push" will not push branches!
> >
> > Now, maybe I'm holding something in a way it wasn't intended and
> > that's made my life harder, I dunno.
>
> I haven=E2=80=99t tried the above but it doesn=E2=80=99t look like you ha=
ve made it
> harder for yourself than you need to, considering your needs. ;)

What's painful is the extra reconfiguration of the push spec, hence my
interest in refmaps :)

If we omit the heads map, *bare* "git push" won't push a branch (but
being explicit still works). With it, bare "git push" works a bit like
push.default=3Dmatching, which is *also* not what I want :/ I usually
want to push the current branch (push.default=3Dcurrent) + my notes. In
most cases, there's no harm done, but I end up having to be more
explicit than usual.

With a refmap for pushes, I imagine I could say "when pushing, here's
how to rewrite" without having to spell out what the default push
refspec is manually---I might need some additional support to say
"push notes in *addition* to the push.default stuff", but it would get
me closer, I think.

> > When "git fetch"
> > fails to fetch notes because of divergence with local, I end up saying
> >
> >     git fetch benknoble refs/notes/commits
> >     git range-diff refs/notes/benknoble/commits...FETCH_HEAD
> >     git notes merge FETCH_HEAD
> >
> > or something.
> >
> > It's *almost* like we need remote-tracking branches for notes, ahaha=E2=
=80=A6
> > at that point, Scott's git-meta work becomes possibly more appealing
> > to me, even if a part of me wants to "fix" notes so everyone can use
> > them easily.
>
> I don=E2=80=99t know what git-meta is.

https://git-meta.com/ [LLM warning]

> But in any case, I haven=E2=80=99t seen a
> forcing-use case for making Notes simpler to use. Right now they are
> okay-enough for the simple needs that I have seen, which is
> single-author (program or person) or automatic-merge (git-appraise(1)
> uses json-lines so that cat-sort-uniq merge strategy works).
>
> But imagine some kind of collaborative Notes usage, like multiple people
> posting commentaries on commits. In that case one would need better
> tooling, for sure. But collaborative metadata on commits is a bit like
> the ideas like =E2=80=9Chistory of history=E2=80=9D.[1] It=E2=80=99s prob=
ably not going to
> happen.
>
> [1] https://lwn.net/Articles/914041/

I think git-meta is intended for collaboration to be possible.

My case is actually the single-author case, repeated: I'm interested
in multiple author's notes but keep them separate. I read both but
only write one :)

--=20
D. Ben Knoble
