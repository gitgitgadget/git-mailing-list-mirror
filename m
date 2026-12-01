Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140749;
	b=WczE+0bvG8kxRlzPEllQgrLECfZyun6CUkuIfPHYs0HOkLHVu8K3k5fT+q7bmNyAERku
	 nc6R2JQYDbZ8DrrZrxrNbQS8jBKL+agJ5inUTx2sJ69fpzUyDSbdDryyZ4JSJlBGY3Xt5
	 98lKKVw+5oPHLI711RzBOB8dn/atPbDdSEeR8FAmLXpJkRTbfaourGzc6aizhGMmzLJNj
	 1h51y5kn8lk0Tf2gZ8Ar1IvGHahlIir5sVhmCTGXv0GA0RgTZ7mN+lrn/YzNXCJtcHfOb
	 5jsUzfgjB9bN0CeCpbCYuSkgGRvXrqHxJqqhOiLCIlpMGLLfH8PGP2CdPamGOL3aOPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4OFYDSI5TNnDlGD4ircU4rbw/GyThn3HHk3wnk2cytY=;
	b=dGhnuhC77q++iX+etvOZsGbvtMWfoW0+z2IS35fShZelTvTGN79Vdfbw/iBrSHuR4N/q
	 LLeSyMhGuEopjl1X+cXDO6oJxZu5sClwIfjsvGGERthlH64IV6yYoflQ8E4NpxeqUp0cK
	 6PN1qKUGozo0UxsvZ//yEUi6DJ8nNaxEjhciYtRajdNEH7j1DhHLszR/ydsflH0YsQdZN
	 5wi/2IJveEd66FXz7IoOBbD40r3gJklGsQKoxHJYb75v/M/Lzv5d5oTgnIB4ixxx+gmiD
	 SKnf0ajqRLAmImLk+yZ7D53bwNwWPRdXglaya3qBAgGYjy5LX7Z0H9fT88b+7XU/3Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=spotify.com;
	spf=pass smtp.mailfrom=spotify.com;
	dkim=pass header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b="eKsvAhm/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237C6606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 15:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=spotify.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=spotify.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=eKsvAhm/
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5981c4834so42466497b3.2
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 07:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140748; cv=none;
        d=google.com; s=arc-20260327;
        b=PjFBu54rQCsjVuVpbwOcJ7dzRkaipklbmJzUV9Oy92kqaSAn2T9UcKtNoqAc7ujImz
         YjfvCdvxye0x8dWbjr+WzFdZZrchC1wsu44OVYq31q6BHRAIThpnFG1XP6zNFzLHM3gw
         KE4xTnsJ/oNPQMxO63SaOqxdCZy2pbYLdoj6JrYmyaj0nD6Ih6EB0a30dd/Kgix/bI0j
         ceCq0o61fEFh4qrOYGb+vDeJ3jvGxnvS4UDGRMUuI10Gx9NyPxjLPTB3SV/e26pnvhgZ
         96tFve9k+lVibYD1r39d9cFq0Z1/Inqiu5T8MrFgE0z3OQ0FHwH8AjKO/jGI9WvdE+XI
         mDaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4OFYDSI5TNnDlGD4ircU4rbw/GyThn3HHk3wnk2cytY=;
        fh=tveAaYUH4JR7TrPn9HrtSOn1jOj0+7U1PPDERXyMWfQ=;
        b=jw0XF5iY8R31yVMoWbIMC36DUDRv5v3ummVzHWyyG5j5kowIqmhDhC/7wPMkOPXEPM
         atHffR0eYY6o8KVB/W6wGhNm4Z6gBdinZhQaXpx2y3Ct1jXqJ2JzxPMrF43eQj7v0E2p
         Js37xyGeasDfRdLrkOyJfvDxnH9qI2SjJLOqqefimKdbFJ1jJ6bkehQ/XBltyumi9wNj
         XnGTcMMuGXLuEluIlgR7+1o9m/TmcWniLOJxLydBCzMCIlZPsYysAhHR2MgEHYKo/l64
         xdc8Yq+FvhEoRRswMf70XdQ6LnWnklCa20hNBbU/h+9n2As5nPw83wi3dGP/1dXMzUFC
         Hq7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=spotify.com; s=google; t=1796140748; x=1796745548; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OFYDSI5TNnDlGD4ircU4rbw/GyThn3HHk3wnk2cytY=;
        b=eKsvAhm/UnpcR1QyqajdciqXZja/OC852kBu5Ga+wJ/EqdvJtEy4olcqhLnoJPb99t
         9hJLEc8S/O0wcDyz6GUmdt5KA5ljuSB+PuRoEEvDBEP/3SfYfND0E72w949NXZU1fP3p
         8NS+aVc9xlTZpFd8dgpXJup1m84toU8NXHZ2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140748; x=1796745548;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4OFYDSI5TNnDlGD4ircU4rbw/GyThn3HHk3wnk2cytY=;
        b=hZNNe4tBJsMTNAeMknv+y+h/V+Xedxb0GRmzBBlByhxPNbNVEt1tJmKAWoyk+H3xGJ
         ZiQtqtsw63U4SThWQWWKNWiRTUkQ7Q+qQw4VdwXVJom2mEJgDUj9NBo6tIi5lZ55E1A0
         oq/59l/WQEUkogmVdYS5v3/b1iiQyQIqluoxp9opbb986Mw4hZuN5gl1oTA0OsjW+8jF
         wgF4rwUiH3GTzI7HwfQFUL/qMNQRbwNgUhe6nubGrPkVwvTgFJkYDySzBBpCRMT4dTyx
         BS9xft9o0Mc3B7Ip6o0iUtfIFG10aNeLI7qGxBPNoA5H3yG0HPfpwHozARjSLevHc0X3
         GYRw==
X-Forwarded-Encrypted: i=1; AL+hErGt5sCLmi4s7nLFqO6YuQLkkdIDZx278gb0QNQ7ZzepRg+gn1GwAAWkdLM8E/DsQ9yXPIc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sPyRT2KQ8Z80RPPP7q4EP/tIhiwWT5uvsl0alEUC64s7En+tt
	qgZg/dsS0qE597lNKqAttCr/0iYiYZ2dyjtKCqw/6EHmSO6ucsRqlELVRUZrECCA5ECGCOee8ZF
	WGGNlddcTAdAUxLIfLL4vVs7KiYHWDjcXLvA6Fh2wkw==
X-Gm-Gg: AZFdTZe3BMMeRXwLhsyyD0Ev5q5DsoK96cGrJ4OhWdi/rOBe+768XVROjInA8ceybmv
	PwNDs+gd3E5OY2nQ0jZqY09eFfLgfMxGs5ZiEKkQnLQ6PGXKZa5OcUXs3y4YhqYu4N+zyERXU4C
	9pV1zmbSW9KPzkbNTnUtD08eDyyj8tSkYONEkaIsWJxr8GSu3OByZUKXr3L/ajF+pxDHO78l7vS
	ntWp8iNOBK83WYnFmJbk0re0hAGg3oLCn4lBsJgV/jSe6wsDgzzjqkZSgwAIKCvQHxSw9pUR85u
	FigVHR90SjeNdL+QlbbD/2er+rPBiwLNymWj6U93u8XWfvZQp4ByDcRWlrWKY0VYksPK0P6/ZPf
	C8UBigWu1ttdDsPt3DgVE5KEYXgow6jv6+49wVQ==
X-Received: by 2002:a05:690c:3705:b0:8b3:9115:a1b2 with SMTP id
 00721157ae682-8b52051fdfbmr143394227b3.64.1796140748141; Tue, 01 Dec 2026
 07:59:08 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2342.git.1796049772272.gitgitgadget@gmail.com> <aw7jpRvNW53QBXtF@pks.im>
In-Reply-To: <aw7jpRvNW53QBXtF@pks.im>
From: Kristofer Karlsson <krka@spotify.com>
Date: Tue, 1 Dec 2026 16:58:56 +0100
X-Gm-Features: Aa3M54ocmJfjQknsQFLNy34metWtXE2uppEFEyagK39MOHOqSn7c40eQsMkQE-g
Message-ID: <CAL71e4NovJixz3k3yjDyShGtmgLeL5J7Kog0E=a1C=u-CuWr9A@mail.gmail.com>
Subject: Re: [PATCH] tree-walk: reject tree entries whose name length
 overflows an int
To: Patrick Steinhardt <ps@pks.im>
Cc: Kristofer Karlsson via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Elia Pinto <gitter.spiros@gmail.com>, Elijah Newren <newren@gmail.com>, 
	Johannes Schindelin <johannes.schindelin@gmx.de>, Harald Nordgren <haraldnordgren@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 16:11, Patrick Steinhardt <ps@pks.im> wrote:
>
> On Mon, Nov 30, 2026 at 02:42:52PM +0000, Kristofer Karlsson via GitGitGadget wrote:
> > From: Kristofer Karlsson <krka@spotify.com>
> >
> > The tests were added in 89048b48fb (t1600-index: add expensive tests
> > for over-long tree paths, 2026-10-16).  They use a tree with a single
> > entry whose name is 2^32 - 2 bytes long.  decode_tree_entry() stores
> > that length in the "int" pathlen of struct name_entry, where it wraps
> > to -2.  update_tree_entry() then uses it to find the next entry, ends
> > up in the middle of the name, and fails to parse it.
>
> Things like this in central data structures make me wonder whether we
> should be explicit with types. That is, do we really want to have a
> different maximum tree entry length depending on the platform that
> you're on?
>
> I myself don't think that's sensible, so I wonder whether we should
> convert this to e.g. an `uint32_t` (or an `int32_t` in case we need
> negative values). But that's of course outside of the scope of this
> patch series.

Yes, that's a bit awkward.  Ideally we should rework the code to
have the appropriate integer types.  I started exploring that path
and changing the struct too, but the changes spread quickly and
I wanted to focus on making the CI green.  Longer term I think
the type migration is still ongoing and would eventually address
this too.

My first thought was size_t, but paths are never that long in
practice, so a 32-bit type matching real filesystem limits seems
like the better choice.

>
> > diff --git a/tree-walk.c b/tree-walk.c
> > index aaac1fd48d..f4b4d3fed7 100644
> > [...]
> > -     unsigned int len;
> > +     size_t len;
> > [...]
>
> Makes sense to change the type of `len`, as we assign the result of
> `strlen()` to it.
>
> > +     if (len - 1 > INT_MAX) {
> > +             strbuf_addf(err, _("too long filename in tree entry (%"PRIuMAX" bytes)"),
> > +                         (uintmax_t)(len - 1));
> > +             return -1;
> > +     }
>
> So restricting the length makes sense to me. But as mentioned above, do
> we maybe want to check against `INT32_MAX`? I don't think we support any
> platforms (or whether those even exist) with where int is 16 bits, but I
> think it does make a ton of sense to behave the same on all platforms.

First I was thinking that the limit should match the declared
field, which is "int" in this case.  But since INT32_MAX is never
larger than INT_MAX on any supported platform, it is both a safe
limit and gives the same behavior everywhere.

I will change to INT32_MAX for a v2 reroll.

>
> We can then still adapt `struct name_entry::len` at a later point in
> time.
>
> Ideally, we'd also have documentation around this somewhere to spell out
> that tree entries may at most be INT32_MAX.

I am not sure it is worth it.  The filesystem limits of paths
and/or names are much lower than 2^31 anyway so this limit
is unlikely to hit (or even impossible?) for any real users.

I also could not really find any suitable document to put it
in, and I think the other limits that are documented are ones
that are more practically reachable.  One exception may be
index.maxPathLen in config/index.adoc, which mentions the same
limit, but that is documented because it is a config option
and thus needs to say which values are accepted, so it is
not fully comparable.

Thanks for taking a look!
Kristofer
