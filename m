Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052791;
	b=gtuDhKpCdAXSd6jhwRgTg//CWTC92N/vsFM0iC7VzMIBF8s4SaFtGzwQlfA8+MQm0Uxx
	 Vvz/Yebspsm+X52Z3kEMUWIHVxw7Wo+1ss1/UTw0JNSwL8+5BldAUSH09rwRn9orzccxE
	 paAdUP+xEVKUW4rsptdA4uFBtg0ChxsEgBOE4/0tQMEULF8IFrCCyOyM7oKaRe26+yTRK
	 T1hWI04JEk80jH8xcK5jPoU3Lj22dWM/fYgihcNy4+8hbW1nyUp0TrxhKzYgaqdwAaZIq
	 moVrnH3lPGRbI5CqX09FWEKKLbgFuM2N8/Mp/6ZmCwYicm+YM53c/u5ejkd4mop/eKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5tIcmPAcziM6M9MfqsP2gKmtmU3ESvB14KY/flpGwP4=;
	b=ZPMa5TrcC64ELdLdvWiUSK3a1xNlDrbMWp1KXbWPRl79SKSA3rQiR5nNRr7Lq1c7GQRQ
	 3pWjV1gHrnBDyB8HjvhtZr31tTdeew4rFXBe/eUIova9vlBkAmk6oTq+W7VvgLTPKq2OL
	 L78be6rFtg19EO+PpVsPtx3p2ImhPzHzg0rktcnHMttr6cB6td5jXmyB6JvigvsNsC8Tw
	 jfvm4IkkarRSlfxslBWqlCCOpHtvoRt8UR+X0Jh49RmO3Nuc8Nff2Y1hHdLXphv9wjOKf
	 JPWX6bU/8XGiMkMO2/cpPvbat1HDT7KEapX1qRmQtQjLtfotDe1vavlC9as6kqz9x1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp9KsHBT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C58B606A327
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C58B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp9KsHBT
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so7755490b3a.2
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 07:33:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052790; cv=none;
        d=google.com; s=arc-20260327;
        b=kgNd9qXZ6r6Sbu/t1YURT+yB8xLiq4QuomOW7G2qLCoO8te7KBD4aJ0G8j6A+Spe2x
         O7PX4X84DSqNgiyMnyqM6BD4mBOXzJwCEJAR2Xq42MT6vzF50jI5+nSlQpc3ncLCWtBt
         pNguuRJ1rsfC7FQ/7qtfFiBMq/O0M/LwQe3TEHP/9dyYrQ31h9NJpYUUyvoMeNA+cWFa
         tGBCUtBP6pG4fsPQbIlilhO4+RvdVhhhxxsmtKTDU/DJpLT3fCTfbeJOdaGNaq1He8J1
         bt77O8ONIEgIwfVwYfbcQrC8mEFXFKaIQAoq8ZbrQtyLhF8GBpVNLpBwjpO5F3bZq4g6
         X1Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5tIcmPAcziM6M9MfqsP2gKmtmU3ESvB14KY/flpGwP4=;
        fh=jYsmfx1On68GW1xCi/MpzEcFZZFY9NzahGvy2Pkikdg=;
        b=QboJerTKZuVL4mMP64wPY0md7sVP9e3lIb+KXye6KYWb478xSJsiiDZJ3PabjhyWjT
         PKFpAbGmFNkw7Ec9RSSUrRNDnAZXHPhcQ+t3J5cXizeIdca0AY0VekwaaugmjMOEkPV0
         902Sc7a2AvLNl2OIiVeiB2Do7MCCRjiFkX3IgZwlCe2c6oA5UnQDuBqFVFfaBLh8orcZ
         SAEx+Lb0GbZP/xD5mYZAt5HPcW7sJOQvEpSP7IFnbt6qrtsvqGJ+o2joj+aYQFDyeXuM
         kH6nbGzhGsMAPDo5X5e39eagdN1nXzW0iuasmggbPKM6xibcsWBWGy5RgHSa1kn2ItEg
         QWOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052790; x=1796657590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5tIcmPAcziM6M9MfqsP2gKmtmU3ESvB14KY/flpGwP4=;
        b=Wp9KsHBTHWzu3rlqqPZOx9s+j9MDmRboA+NyPhPI0C7QaiEzsHhKUPQ602QOOHb2MC
         Uf1As6X/ez/NcVHV2VHrSgYORHTkQ81vYCoq7ZrOvuW4qHUcFpegqGevFqIJl3hJAbzr
         hmd926s1Y07oyEiQnd44t5fncDRAyOsR1skFzIPIsPv0dnK5jnm1ryvMSNJ0uGvsgMOW
         wtDsGtoL6buZ9kA/TNULKbqVdY9LJFF/NSsozqBslCeStXWvo0dzBundIs2RFxkjzaXZ
         PN9/BkWeFbph44YjLU35kS7x6/bd+3gohkvrF4mG6q+Jppv336ZdoDtZgisrWha1UP6T
         qAcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052790; x=1796657590;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5tIcmPAcziM6M9MfqsP2gKmtmU3ESvB14KY/flpGwP4=;
        b=pksmBumIqPgAzt6nAKMVtGWhysHwXZh4eDapuTV3KNppYM+9yta6pv7uELhxwUowan
         xZXZrL+PCqdMgdBQ7CSXrnl+ePHkp/V7BawrWsINYKkn9x5T7NXA53oVfvO+bSw0R3pY
         v3sOKzYZCZ+WfgBUfY7ykNRZ3u7D2yve+w4wnwLWgbDWXxtpMKc0UzqTFLeFsUImwqPR
         GO7YEdMVIeV+2K9HccBzVd6H5S1KfoY6ytHB/ihXG2XMs796M1ched6DvIIkBtPn8Flk
         e1Jt5qP6ZPpBy52tEnFPtoKHdS7QmHSDRrFZaj/dJlur2/s+rInq71nh3i3zDqNXsbqt
         Wt+A==
X-Gm-Message-State: APuU4Z9Ew0BnIGJCdHjyU9Re+sa2hNDO0GYU7919wbbtWbCuvoxpmqJo
	XNZpza8Lm0WeqkIOkXZcL7KakNWNI0833I7o6hHc15rDji2QG7NhW9yfxjVEmFJxpZQlLZSVoOx
	wZzE3+lZbWw3UbuYtnLI0KTR8xaucRN9BTw==
X-Gm-Gg: AZFdTZd8uU8lWyCilLQQFZ90AG47WwcC+i0LrDjM8rdayUSh0vf7KOdxpW8hPRsGEzr
	hsYSTMqK2y+8zi+bKAgJjManxwzCNz+ILfK2KRMyLDMRWFhaTKKuzjMdI/nBfwunn40iD6OkqX7
	KA4PXXAbtJGuReEqePDJDzJJW4Yg5y8vmDU/SBre89iRVh6/BGOeg+oGUJalKMlP2xG5myZ1o3q
	GKP6iuNTqr/YGUBtIzoW2iOd0eZoE5p5UHvKF8TTbclmg2Ax1aPwUvTJFE6ibNCaNQlUK9E9O0P
	xD9+TA8jmmmKg42ZI37MomVnJNJ7Y0KCmVjftqyzRlafyyR3/7w520GXOLcZuAJGCOE+zfD0+IT
	JeQEVO6EonilHq/Y1UwGpp4hSBcw/zQYF0EWAvy+QEGt6dt6cRLRwQqN3XFd9+1VAxR99MW6Znn
	b3uH8qqWZ7y9Kr2f+dSZ/J7H3UzQdJk6HCucpqCS9LTQV9D9zvRl7LhY6fcvPVb61wQQ==
X-Received: by 2002:a05:6a21:46c5:b0:3e2:b87a:9cf with SMTP id
 adf61e73a8af0-4014d25de06mr34949249637.68.1796052790135; Mon, 30 Nov 2026
 07:33:10 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANUHOw0B3xeCw9TDBDV1n5pkwRLBgYEBuY4ZuBmTpeVgDU09Pw@mail.gmail.com>
In-Reply-To: <CANUHOw0B3xeCw9TDBDV1n5pkwRLBgYEBuY4ZuBmTpeVgDU09Pw@mail.gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 10:32:59 -0500
X-Gm-Features: Aa3M54pnZpfa5gfxuT8INtvdFBK_CfCGW9OJXEAm1CXUsplXJWiA9bz3OzniG1k
Message-ID: <CALnO6CC6dnwsMCSauO=Ky=h2uSqX4_zQ0b+_FNXG=jWTNoTNNw@mail.gmail.com>
Subject: Re: [RFC] stash: interaction between -u and -a
To: =?UTF-8?B?6YeN55Sw5LiA6IGW?= <kazumasa.shigeta@kanamei.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kazumasa,

On Mon, Nov 30, 2026 at 1:12=E2=80=AFAM =E9=87=8D=E7=94=B0=E4=B8=80=E8=81=
=96 <kazumasa.shigeta@kanamei.com> wrote:
>
> Hi,
>
> While preparing an RFC about adding option support to
> `git stash create`, I was looking more closely at `-u` and
> `-a` when I noticed something interesting about how they
> behave in `git stash push` and `git stash save`.
>
> The `-u` option includes untracked files, while `-a` includes
> both untracked and ignored files.
>
> However, when both options are given, their order matters:
>
>     git stash push -u -a
>         untracked and ignored files
>
>     git stash push -a -u
>         untracked files only
>
> Both `--no-include-untracked` and `--no-all` cancel the
> selection of untracked and ignored files, regardless of
> whether `-u` or `-a` was specified earlier:
>
>     git stash push -a --no-include-untracked
>         neither untracked nor ignored files
>
>     git stash push -a --no-include-untracked -u
>         untracked files only
>
> The documentation explains each option separately, but not what
> happens when they are combined. This may be confusing for users.

On the one hand, this is somewhat convenient for aliases that include
one of the two flags but the user wishes to override the choice when
invoking the alias.

OTOH, this seems a bit of a niche corner for such a thing, and while
"last one wins" is clear, it being undocumented is definitely
confusing.

> (A) Make `-a` take precedence over `-u` when both are enabled,
> regardless of order.
>
> Both `-u -a` and `-a -u` would include untracked and ignored
> files. Today, `-a -u` leaves ignored files alone.
>
> (B) Treat `-u` and `-a` as mutually exclusive, as `git add`
> does with `-u` and `-A`.
>
> If both remain enabled after option parsing, this would be an
> error. Both `-u -a` and `-a -u` would then fail, whereas they
> are currently accepted.
>
> For (A) and (B), I'll assume `-u` and `-a` are tracked
> separately, with each negated option canceling only its
> corresponding positive option. This seems easier to
> reason about, so I'll use that assumption here. A
> negated option would not cause an error even if its
> positive option had not been given.
>
> For example, `-a -u --no-all` would leave `-u` enabled,
> selecting untracked files only, whereas it currently
> selects neither class.
>
> Similarly, `-a --no-include-untracked` would leave
> `-a` enabled and select both untracked and ignored files,
> unlike today.
>
> (C) Add `-X` (or `--include-ignored`) for ignored files only,
> similar to `git clean -X`.
>
> For (C), I'll consider `-u` and `-X` as two independent
> flags instead.
>
> Here, `-a` would be an alias for `-u -X`, and `--no-all`
> would be an alias for `--no-include-untracked` and
> `--no-include-ignored` together.
>
> This would allow untracked and ignored files to be selected
> independently. Both `-u -a` and `-a -u` would select both
> classes.
>
> The negated options would also work independently.
> One possible advantage is that each option's effect would
> follow directly from its meaning, even in combinations.
> For example:
>
>     -a --no-include-untracked
>         ignored files only
>
>     -a --no-include-ignored
>         untracked files only
>
>     -a --no-all
>         neither untracked nor ignored files
>
> `-a --no-include-untracked` illustrates the difference:
> unlike (A) and (B), (C) would remove untracked files from
> the selection, as the negated option suggests. This would
> also differ from today's behavior.
>
> To compare some less obvious combinations, I made this
> table. I assume the documentation would describe (B)'s
> conflict error and (C)'s aliases. Each cell shows the
> result and whether I find it intuitive (Yes/No):
>
>     Option sequence                   Current   A         B         C
>     -u -a                             UI/Yes    UI/Yes    Err/Yes   UI/Ye=
s
>     -a -u                             U/No      UI/Yes    Err/Yes   UI/Ye=
s
>     -a --no-include-untracked         -/No      UI/No     UI/No     I/Yes
>     -a -u --no-all                    -/Yes     U/No      U/No      -/Yes
>     -u -a --no-all                    -/Yes     U/No      U/No      -/Yes
>     -a -u --no-include-untracked      -/No      UI/No     UI/No     I/Yes
>     -a --no-include-untracked -u      U/No      UI/Yes    Err/Yes   UI/Ye=
s
>     -a --no-all -u                    U/Yes     U/Yes     U/Yes     U/Yes
>     -a --no-include-ignored           N/A/-     N/A/-     N/A/-     U/Yes
>
> Here, U means untracked files, I ignored files, UI both,
> and "-" neither. Err means an error; N/A means the option
> is not available.
>
> Writing this out, I find (C) more consistent than I had
> expected, and I'm tempted to favor it. But it would change
> the behavior of some existing combinations, so backward
> compatibility is still a concern.
>
> (I'm not sure how difficult (C) would be to implement.)
>
> For now, I think documenting the current behavior would
> be the better step. If needed, we could continue to discuss
> possible changes separately. What do you think?

[editing before sending: I wrote ~95% of the below having skipped the
(C) idea, since it seemed like a lot of words=3Dcomplexity, and then
ended up reinventing it! I've left the whole thing untouched except to
mention that it's equivalent, since it shows there is a somewhat
concise way to lay out the idea.]

All of this suggests to me that "--all" is doing too much. It seems
like what we really want are 2 options "--include-untracked" and
"--include-ignored" (which can be combined/negated independently).
Then "--all" and its negation are typing shortcuts for specifying both
in positive or negative form, and processing the command line in order
explains the results:

    -a --no-include-untracked #=3D> --include-ignored
    -a -u #=3D> -a
    -u -a #=3D> -a
    etc.

I think this is similar (nay, on reread---identical!) to your proposal
(C)? This is also a behavior change, though. I don't think we have any
tests pinning down the behavior of the combined options:

    git grep -e -a t/*stash*
    git grep include-unt t/*stash*
    git grep -e -u t/*stash*

doesn't appear to show any where both are used. And as you point out,
it's not documented.

So, I'd be in favor of simplifying the interaction along these lines
(or making their combined use an error) even if that might hurt some
scripts, but that's just me.

--=20
D. Ben Knoble
