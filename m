Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604343;
	b=b7HIPVxmqT3M3Lr4vVK4Khh2WokfsBZq4GXKMtZBczkNbveO1AAFXYrS8dWwr+0tey1H
	 NrhuFccFdPclIj4zC+6reyVexcb4oSx10dJoVzFqsVZgepfomJVo/qJ3/G/SAQfH6Q5ux
	 U1shhY0I48BTKypFjYC9MxQl+QJGwMMdCvvoLYRtmGfSF/RvEwy1dn5ceqaZmREJAqJLF
	 SPC0L/YUlTeM8r3auspLcO6AB/iBdcOsJZg+WB1pKLkPOwsjRusrSOwVWJlsa3OQrLEwU
	 NteFjwxMSnlRkmNm8l5VVj8JKgpWU+gAHjchDdt2iPyF+DpY6JPIEFo294ycn3U32lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Subject:Message-ID:
	 Date:From:To:Cc:Reply-To:X-WS-Location:References:In-Reply-To:
	 X-Mailer:X-WS-User-Origin:X-WS-User-Mbox:X-WS-LOCALE:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Feedback-ID:
	 X-Infomaniak-Routing;
	bh=nyIV+2ptk08G0GZDm/+O+WtrAPZGO9G91oIEiT2tOhU=;
	b=tmVzLlIBKBpznpXGE8dTGmKlNQCs4XEqYHX5PKctZTLaupZIXM7JZ3boPvTl6ieJBMYB
	 q8oKLvBjh7X8NNbJ5x//ERq0/KTDkpctzV4wYnpyD6SMuH+HVjLcMinnvYpUuWlS/Rnm3
	 0s4BzR05ZHI5VVK/j3iI1mM07I9/yjnvwkMFqyfegimSXjVVgl6jMtwlfxZtOm+UexKL7
	 Tau4ZK55uoz3lK+XBDuRGkblF59HnNRl+Qb63lVzbhVqc4iWBqcRfrDONlOAxuKZHPtYO
	 dBZ34vaSXRPxDUQQnc9rbZfypP/1Ou5f3Pa2XGtnMLYUM8X7dBNMnyqpmFXw+o36bSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ik.me;
	spf=pass smtp.mailfrom=ik.me;
	dkim=pass header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=IW7tTWSp;
	arc=none smtp.remote-ip=45.157.188.14
Received: from smtp-bc0e.mail.infomaniak.ch (smtp-bc0e.mail.infomaniak.ch [45.157.188.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0DB606A331
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0DB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ik.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ik.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=IW7tTWSp
Received: from smtp-3-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246b])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jrVV50JRqz28TJ;
	Fri, 18 Dec 2026 15:32:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ik.me; s=20200325;
	t=1797604332; bh=nyIV+2ptk08G0GZDm/+O+WtrAPZGO9G91oIEiT2tOhU=;
	h=Subject:Date:From:To:Cc:Reply-To:References:In-Reply-To:From;
	b=IW7tTWSpzSfxUIfFH1Y68kEaOYg+QxyU94wf5rj87dMOyewpkUCwsaPafRclNpSh5
	 JlfabR+nrxvf7TM+qqsLxMLFwWhhOo3GvgkbwUFgLVfdnZi7CxFM2Zd/Fnm6o85tqz
	 GESRmYoCcNxDz4Pe2+FsyOqTZtjkmTSBWWOwnu3U=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jrVV35XM9zw2y;
	Fri, 18 Dec 2026 15:32:11 +0100 (CET)
Subject: Re: [PATCH] config: allow inline conditional values
Message-ID: <b0c698d5-b181-4850-b8fe-8c32781e9618@mail.infomaniak.com>
Date: Fri, 18 Dec 2026 15:32:11 +0100
From: Alessio Attilio <aattilio@ik.me>
To: Matt Hunter <m@lfurio.us>
Cc: Ben Knoble <ben.knoble@gmail.com>, Alessio Attilio via GitGitGadget
 <gitgitgadget@gmail.com>, git@vger.kernel.org, Junio C Hamano
 <gitster@pobox.com>, Attilio Alessio <attilio.alessio@protonmail.com>
Reply-To: Alessio Attilio <aattilio@ik.me>
X-WS-Location: eJxzKUpMKykGAAfpAmU-
References: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com>
 <9919BDA3-9A71-4366-A1B3-A06BDDB03772@gmail.com>
 <DNNPM9KENUWV.377YZK2R1KW0H@lfurio.us>
In-Reply-To: <DNNPM9KENUWV.377YZK2R1KW0H@lfurio.us>
X-Mailer: Infomaniak Workspace (1.3.1420)
X-WS-User-Origin: eyJpdiI6ImYxcGhhU0ZHT213QXVyeUdqcG9jSUE9PSIsInZhbHVlIjoiL3pPMDZVVGdQTXVick1pQ2R4b2c3QT09IiwibWFjIjoiMjIyMzVhMDJmNzJkYzVhYzc3NGNkZWUxNzkwNmU3MTgwNTIxYWZkMWVlOTgwOTVkYjM5ZTQyN2E5MGM5MDhiOSIsInRhZyI6IiJ9
X-WS-User-Mbox: eyJpdiI6InZHK0gxODB3c3ZQbXUvZHpTNTM3S3c9PSIsInZhbHVlIjoiSTJxWUJxK2ZxOGthOXFBYkUrRm43UT09IiwibWFjIjoiNThkNmNjZWI1ODU3ZDU3MmZjNGJiNzcyYzgyNjJjMDg0ODdmYjFlZDUxYjM2ZjVhYjgzNjE2OTY5OWI5MjhhNyIsInRhZyI6IiJ9
X-WS-LOCALE: en_GB
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Feedback-ID: :79bf26a4ee2068c:ham:8f527eb4d72d9df
X-Infomaniak-Routing: alpha

Ben Knoble <ben.knoble@gmail.com> writes:

> I do not recall seeing any replies to the feedback on that series;
> it is a good idea to discuss further before sending out more patches.

You're right.  I abandoned the earlier series without closing out its
review thread and sent this one before we had agreed on an approach.
Point taken on Junio's reminder about
MyFirstContribution.adoc:[[reviewing]] as well; I have now replied on
that older thread to close it out, and I won't send further patches
unless we agree on a direction first.

> at the condition's position in the config stream,
>
> Huh?
[...]
> This particular paragraph is probably less helpful than the notes
> below, which give an example...

That wording was clunky: I only meant the same place in the file where
includeIf.<condition>.path would be evaluated, and the paragraph about
key scanning belonged nowhere near the top of the commit message.

Junio C Hamano <gitster@pobox.com> writes:

> What relevance do "project identity rules" have to this patch?  Is the
> new mechanism introduced usable only to set project identity rules and
> no other configuration variables?
>
> What is the point of mentioning "directory and remote URL" here?

Both are fair points.  I blurred my own motivation with the mechanism
itself and needlessly narrowed what includeIf already supports, instead
of keeping the message focused on what the patch changes and giving a
short example.

> Being able to include the same contents stored in another file by
> multiple "includeIf" sections is a _feature_.  If you write them inline
> under one condition, you cannot share them under multiple conditions
> without copying and pasting, which anybody sane would want to avoid.

Of course; I didn't mean to replace includeIf.<condition>.path, which
remains the right tool whenever settings are shared across conditions.
The only goal here was avoiding small single-use config files for a
couple of per-repository overrides like user.name and user.email.

> It is not like this allows "last one wins" location, either.  The
> contents of the included file would be seen at the same location as
> these "config =3D var=3Dval" entries are seen, no?

Yes, the ordering is identical to includeIf.<condition>.path.  I only
meant to say that existing precedence rules stay unchanged.

> Quoted subsection names containing '=3D' (such as config =3D
> branch.\"foo=3Dbar\".remote=3Dupstream) retain literal " characters after
> git_config_parse_key(), producing branch."foo=3Dbar".remote instead of
> branch.foo=3Dbar.remote.  I did not check but does it allow you to
> express the valueless truth?
>
> Real Git lookups (git config --get branch.foo=3Dbar.remote,
> remote.c:handle_config()) fail to match it, and the new tests only pass
> by querying "branch.\"foo=3Dbar\".remote" with literal quotes.
>
> Also, subsections containing an odd number of literal " characters
> (e.g., branch.a\"b.remote) are rejected as unbalanced.

I double-checked all three in the patch:

- Because the outer config parser already unescapes \" into ",
  git_config_parse_key() sees literal '"' characters in the subsection
  and preserves them verbatim (so branch."foo=3Dbar".remote never matches
  branch.foo=3Dbar.remote).  My test hid that by querying with literal
  quotes.
- For the same reason, an odd number of '"' characters in the parsed
  key leaves 'quoted' set in inline_config_key_is_valid(), so valid
  keys like branch.a\"b.remote are rejected.
- Omitting '=3D' leaves inline_value as NULL, so valueless true works for
  plain keys like user.useConfigOnly (while quoted subsections hit the
  same literal-quote bug above).  A bare 'config' with no value at all
  is rejected by config_error_nonbool().

All of these come from packing key=3Dvalue inside a config value string
and layering a second parser on top of Git's own.  I don't think
patching around those bugs is the right move, so I'm dropping the
includeIf.<condition>.config approach.

Matt Hunter <m@lfurio.us> writes:

>     [if "gitdir:~/work/**"]
>         user.name =3D Jane Doe
>         user.email =3D jane@work.example
>         sendemail.from =3D jane@work.example
> ...
> But I find myself agreeing with Junio [1], and am not sure that the
> complexity invited by this is worth the payoff.  Especially if the
> motivation is no more than simplifying the use of multiple identities
> and keeping a self-contained .gitconfig
>
> (Any other specific motivations are not obvious to me from the patch)

There isn't a broader motivation beyond keeping simple one-off
overrides in a single file.  A block syntax like [if "<condition>"]
(or Ben's inlineIncludeIf idea) would avoid the secondary key=3Dvalue
parser, but putting dotted variable names directly inside a section
body would still relax Git's config syntax and break older Git
versions and third-party parsers.

Unless someone sees a stronger use case that warrants that syntax
change, I'm happy to drop this topic and stick with
includeIf.<condition>.path.
