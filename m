Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796172721;
	b=3rYZdctwSf3FEa69W/jIgy94nK8ptnZW+kLbGuj6ZnO6USrWTrqX8lz+HKXcdlbA8iBk
	 ZhjA2XEkCFAX1yWu0+OSyJ9NEWh6vGB+UtmkMJi6r4b7bRq7TLQjkDqqGWpOv4Zk3ACIH
	 muU95EuE/nNz68mDMx34pvUXul/54XiQLdcjkioYsNF+exYiFu5wU3hyAjF72RrXrMRsZ
	 VIDZNJLI8nO6RKwxammOGPviX4n9/CKb0TWgza3tdIjLYrd0Ksd4vG/M7GyFHv6cav07T
	 mnrKDWdLf/5jB+e/SzIufMHSi7QCxhlmC5V6yd3CH7hxCGgzr+n6wBh5EdagE8ZAKXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XT1NlmIqMohFAag9GC+RdDc0cRv5xZQjF9dhOIpF1HM=;
	b=Hl/iU/Rhc4w9VgSVnqK4GxeuRLQ8IxjVmPUaBZzTsmHWMrimSoJ4DkMxAY53ukkuml6K
	 bg5Nqf2J+xGyqb9TVvIxDqxsSoEYK5ADrJkFweIHbfKWY3Ao8LtkAKbhIBhvWwzEcG9rz
	 rEef/RJVJQjm2z9p0c9u+xyrU8sfU8McD6M1dNo6KbpDH0mM+pmwlM/9H1PHSZI3SjwQx
	 Z5F6oFz5+uomff/G2/Tg2+w4ysYPgJXYHPP6WaiNp1p/ZTgZs4FMswOhDVTJH8GleT3gY
	 oGj2R6RWQM22Z1kpuAv+Z58h9yjBeFP0osLhNHkBUL/FK1dtLXJ0ZrvhUNsUJ88pinw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kanamei.com;
	spf=pass smtp.mailfrom=kanamei.com;
	dkim=pass header.d=kanamei.com header.i=@kanamei.com header.a=rsa-sha256 header.s=google header.b="r0qLP/+b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964D6606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 00:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kanamei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kanamei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kanamei.com header.i=@kanamei.com header.a=rsa-sha256 header.s=google header.b=r0qLP/+b
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso17361275eec.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 16:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796172719; cv=none;
        d=google.com; s=arc-20260327;
        b=R6e81kkiW7Sa3IGhU9lHIsXGCu/TXcokYF39xuerML6OldyP9mgxLjN7Kci2j6BliZ
         jWqj9KWf062dYr46UibNC+jVa2qdtdQZn6vsKxXIBVleR8PURGndTZpZYj81KNwikm/U
         AP747WWkc/0h3rPnY9XibN9iEZlI+FOl7kAYug4JtcnjyWoXU0aJaXvb5q5HkVoeux4h
         fkdGFub5o3SZruRH4IOuGLnUD0ITmvd5O5ZKHoch12gLq2hLo+/g3v0vWUDjZp1RVcwQ
         4f5b/l4ajvwzwmRFrjDIwW5ZTLcMhxm4kpLJIn5ewrG/4sTXnGV9QI8vt0WD0A71E0bY
         2kig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=XT1NlmIqMohFAag9GC+RdDc0cRv5xZQjF9dhOIpF1HM=;
        fh=wCklcDyQjGjEq5wc9SWqAWKIRtf8u5tvLPVerVg68BU=;
        b=Hi+JUqI5rrRoeWu5x7t2BhjnnQwO8VB5OSwb/kTd9x7jsol74G0xAKPjD1IU57ZP0q
         c9LUauX4vNyQWLtSwoBWUZSDAGJ8jszfMhDIm9DRHCgkkRWkP11a00geiAdgLzGB4LZF
         ExI0I4yLQGEhqgCTDITE9pzd9X+ic6ENCXKn+NMSxtAHHt/EfGCwGosogA/S8UhGut9R
         LcCnEbpWfg6Qt1uGptw48BHEMSULY2yv/EgSrGiyqNyHKjQUva6H8WIxAvxjlTb+KunL
         yNI/J7DPphh8krnNgt5r245suQLHDtsC9KkOgN7SbMZBC4zB0s6tji6x51iZzKbDJSym
         bFSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kanamei.com; s=google; t=1796172719; x=1796777519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XT1NlmIqMohFAag9GC+RdDc0cRv5xZQjF9dhOIpF1HM=;
        b=r0qLP/+bcGvEVBprKgMNSq6742Dr5iWLOwk9XBBo7Vn1UikZ/K+/4CHwyzvP5A72vm
         2sb0h4qnvKckVSc5fb74lm33cN1TZAL/rKDJxsNlAVw/I8yGnCQX0PQPy0X48kEFjc7u
         JuEa2rckS3DyDiBUQucQU+8SE/SDuKm922UXr/45dJAVClZYTHlayphvZM4/ZRz0D0cr
         QKfIcY/tx7OUjL0cNd4xb50sVBln0tnIcRgr0DJkczZDoYUGvrv5mxrpguXtyhvcCemE
         VvR9Y1lw1TM+GU6kXP1r832bMqfIYo+wedJuHE1vEqurwLB3A9xWVegbo80zDO/DwAND
         pFLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172719; x=1796777519;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XT1NlmIqMohFAag9GC+RdDc0cRv5xZQjF9dhOIpF1HM=;
        b=LxvH8skrFw4ftAE54LGg1DFwXl0VyFYVM/HJdsg91KkmY5TNJrAw7w8+4n4HATN44z
         UMGrRAcZqFEwufKRjk5CgGBqFL8L05HJBKv9ABxcf3nw5xZGBwB7zHv4ZKMy/E4Nxkwa
         R6tulNdyOR3hWXnoiIoLd3aiILr2xhfbFg1JoygTsM5Qpc9aShof1bqqeTny7raJWvd/
         wJgEAnUuEXbdLPGcIAG3s0h9oySFtMdIWj8194htQoXetYMgZyOsU+TFrukxVTCqT4zN
         ePzSctK7grcvOTNtUe7tDwoyAr5xyEbP8/ndb2gGkl/F5W5FjeIqLxXgtFSmS+JCtzYL
         zscw==
X-Gm-Message-State: APuU4Z+0Guk6jceON9WMnQWMcIVpSC0W+QrmxQWr0ProaG0zjvSf7hM1
	sLuHl2UqFmKTNVh8zlVbFWRTw8EoxHZ03HlmP+fhaPfQcQCTjcK7G189RCCzAH94JzxhgwgFu9l
	M5bhwWWeB1EhcHDUIcQ4h1ZRlT7qooyJc4w+SdmzDaQ==
X-Gm-Gg: AZFdTZcI5Nc9+6rnMitb4Ibifu2hqSaDS8CobVGl/0HlLgXxRUUCueQiQf3XFT1jjM3
	v6s/L4P1BAcjtVogNr3SKmi3E9gptLHxye9clDPjesD170jNQryaBfq0i9btPiM8S3tXG7r+/O6
	cUsvqPKo619SQvqkO8LUjNhf8XsopW22Ro2yvMXFc3452mmQPK9VJ7AY7XePYwwimY/5CFJ7xJw
	pSAQ/piyVMOXPOSJOWo8Fqhr56EwoPLkYIG71iSj6P5uRdCpWhbk5V02sIPpSu/9C5fiUOdCRzc
	Q9/FK55OPsutWYr60Mf1rL4h4t3rPaSjo2UnLYP27s01iWcPDm6Zagnrpm15msjGXdxa6rjIYIe
	2ZPhZXHpfutxAXNyP6u4hreoALyActQW8H6j8p72z803WNLvDzD+NcqKj
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id
 5a478bee46e88-386a0d136aemr43956418eec.34.1796172719056; Tue, 01 Dec 2026
 16:51:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 19:51:58 -0500
From: kazumasa.shigeta@kanamei.com
In-Reply-To: <CALnO6CC6dnwsMCSauO=Ky=h2uSqX4_zQ0b+_FNXG=jWTNoTNNw@mail.gmail.com>
References: <CANUHOw0B3xeCw9TDBDV1n5pkwRLBgYEBuY4ZuBmTpeVgDU09Pw@mail.gmail.com>
 <CALnO6CC6dnwsMCSauO=Ky=h2uSqX4_zQ0b+_FNXG=jWTNoTNNw@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 19:51:58 -0500
X-Gm-Features: Aa3M54r9ouuXPi6pw2iMokH4yT8u9nHy01AWm-PfyTTfhLYnfgKntUDtmFnBKXk
Message-ID: <CANUHOw0iFxHC-sKmWbTFiTS0A_trgY=4OGpJ3Z8hTDEamTna-w@mail.gmail.com>
Subject: Re: [RFC] stash: interaction between -u and -a
To: ben.knoble@gmail.com
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks for your reply.

> I think this is similar (nay, on reread---identical!) to your proposal
> (C)? This is also a behavior change, though.

It's reassuring to see that you came up with the same idea
independently. I find (C) a little more appealing now.

I still think it would help users to at least document the
current behavior, though.

Let's wait a little longer and see.

Kazumasa Shigeta

On Mon, 30 Nov 2026 10:32:59 -0500, "D. Ben Knoble"
<ben.knoble@gmail.com> wrote:
> Hi Kazumasa,
>
> On Mon, Nov 30, 2026 at 1:12=E2=80=AFAM =E9=87=8D=E7=94=B0=E4=B8=80=E8=81=
=96 <kazumasa.shigeta@kanamei.com> wrote:
> >
> > Hi,
> >
> > While preparing an RFC about adding option support to
> > `git stash create`, I was looking more closely at `-u` and
> > `-a` when I noticed something interesting about how they
> > behave in `git stash push` and `git stash save`.
> >
> > The `-u` option includes untracked files, while `-a` includes
> > both untracked and ignored files.
> >
> > However, when both options are given, their order matters:
> >
> > git stash push -u -a
> > untracked and ignored files
> >
> > git stash push -a -u
> > untracked files only
> >
> > Both `--no-include-untracked` and `--no-all` cancel the
> > selection of untracked and ignored files, regardless of
> > whether `-u` or `-a` was specified earlier:
> >
> > git stash push -a --no-include-untracked
> > neither untracked nor ignored files
> >
> > git stash push -a --no-include-untracked -u
> > untracked files only
> >
> > The documentation explains each option separately, but not what
> > happens when they are combined. This may be confusing for users.
>
> On the one hand, this is somewhat convenient for aliases that include
> one of the two flags but the user wishes to override the choice when
> invoking the alias.
>
> OTOH, this seems a bit of a niche corner for such a thing, and while
> "last one wins" is clear, it being undocumented is definitely
> confusing.
>
> > (A) Make `-a` take precedence over `-u` when both are enabled,
> > regardless of order.
> >
> > Both `-u -a` and `-a -u` would include untracked and ignored
> > files. Today, `-a -u` leaves ignored files alone.
> >
> > (B) Treat `-u` and `-a` as mutually exclusive, as `git add`
> > does with `-u` and `-A`.
> >
> > If both remain enabled after option parsing, this would be an
> > error. Both `-u -a` and `-a -u` would then fail, whereas they
> > are currently accepted.
> >
> > For (A) and (B), I'll assume `-u` and `-a` are tracked
> > separately, with each negated option canceling only its
> > corresponding positive option. This seems easier to
> > reason about, so I'll use that assumption here. A
> > negated option would not cause an error even if its
> > positive option had not been given.
> >
> > For example, `-a -u --no-all` would leave `-u` enabled,
> > selecting untracked files only, whereas it currently
> > selects neither class.
> >
> > Similarly, `-a --no-include-untracked` would leave
> > `-a` enabled and select both untracked and ignored files,
> > unlike today.
> >
> > (C) Add `-X` (or `--include-ignored`) for ignored files only,
> > similar to `git clean -X`.
> >
> > For (C), I'll consider `-u` and `-X` as two independent
> > flags instead.
> >
> > Here, `-a` would be an alias for `-u -X`, and `--no-all`
> > would be an alias for `--no-include-untracked` and
> > `--no-include-ignored` together.
> >
> > This would allow untracked and ignored files to be selected
> > independently. Both `-u -a` and `-a -u` would select both
> > classes.
> >
> > The negated options would also work independently.
> > One possible advantage is that each option's effect would
> > follow directly from its meaning, even in combinations.
> > For example:
> >
> > -a --no-include-untracked
> > ignored files only
> >
> > -a --no-include-ignored
> > untracked files only
> >
> > -a --no-all
> > neither untracked nor ignored files
> >
> > `-a --no-include-untracked` illustrates the difference:
> > unlike (A) and (B), (C) would remove untracked files from
> > the selection, as the negated option suggests. This would
> > also differ from today's behavior.
> >
> > To compare some less obvious combinations, I made this
> > table. I assume the documentation would describe (B)'s
> > conflict error and (C)'s aliases. Each cell shows the
> > result and whether I find it intuitive (Yes/No):
> >
> > Option sequence Current A B C
> > -u -a UI/Yes UI/Yes Err/Yes UI/Yes
> > -a -u U/No UI/Yes Err/Yes UI/Yes
> > -a --no-include-untracked -/No UI/No UI/No I/Yes
> > -a -u --no-all -/Yes U/No U/No -/Yes
> > -u -a --no-all -/Yes U/No U/No -/Yes
> > -a -u --no-include-untracked -/No UI/No UI/No I/Yes
> > -a --no-include-untracked -u U/No UI/Yes Err/Yes UI/Yes
> > -a --no-all -u U/Yes U/Yes U/Yes U/Yes
> > -a --no-include-ignored N/A/- N/A/- N/A/- U/Yes
> >
> > Here, U means untracked files, I ignored files, UI both,
> > and "-" neither. Err means an error; N/A means the option
> > is not available.
> >
> > Writing this out, I find (C) more consistent than I had
> > expected, and I'm tempted to favor it. But it would change
> > the behavior of some existing combinations, so backward
> > compatibility is still a concern.
> >
> > (I'm not sure how difficult (C) would be to implement.)
> >
> > For now, I think documenting the current behavior would
> > be the better step. If needed, we could continue to discuss
> > possible changes separately. What do you think?
>
> [editing before sending: I wrote ~95% of the below having skipped the
> (C) idea, since it seemed like a lot of words=3Dcomplexity, and then
> ended up reinventing it! I've left the whole thing untouched except to
> mention that it's equivalent, since it shows there is a somewhat
> concise way to lay out the idea.]
>
> All of this suggests to me that "--all" is doing too much. It seems
> like what we really want are 2 options "--include-untracked" and
> "--include-ignored" (which can be combined/negated independently).
> Then "--all" and its negation are typing shortcuts for specifying both
> in positive or negative form, and processing the command line in order
> explains the results:
>
> -a --no-include-untracked #=3D> --include-ignored
> -a -u #=3D> -a
> -u -a #=3D> -a
> etc.
>
> I think this is similar (nay, on reread---identical!) to your proposal
> (C)? This is also a behavior change, though. I don't think we have any
> tests pinning down the behavior of the combined options:
>
> git grep -e -a t/*stash*
> git grep include-unt t/*stash*
> git grep -e -u t/*stash*
>
> doesn't appear to show any where both are used. And as you point out,
> it's not documented.
>
> So, I'd be in favor of simplifying the interaction along these lines
> (or making their combined use an error) even if that might hurt some
> scripts, but that's just me.
>
> --
> D. Ben Knoble
