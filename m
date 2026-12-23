Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798041680;
	b=xSnIFm06unKi+5tGs9/r71gW8ovmhfiV8P6VUrnDG8oM1swYlmS/6rrJ1wOZd6WIkyxb
	 72uTvVAFF2Ya3LobAOgNaqWhes6ZtzXyFNKwLGQM1b4OYtiat3WCzhxX7ahDYHYBr7V3x
	 5Mg0PzYdrzRo8lM/PhXpMfUFSGZyPk9dPBYDYLnnbgzN+o2fLrP9UrGGAh439CDFbR5bM
	 A3tz0kzs8OuEyuZb/m5icZ+raKglbYK+a7Iqid6MOoJsseMSN2pa2/EAEb8s2EQYAHEYV
	 bL77GI3bg0QPEVLdFLuD3801Lc9GmAspfed4JnYR8ylC1Ja/cyLO/+gLIE7jYhaFjLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=G41Uy8mJt3A9G1+9SVy6UUqT/QAsR4QwjPLiSYGKDeY=;
	b=z/m82N7CuJ4TMP7kAWhKYnzor32eA4eWYESS8TEAVXKd1oDcTmNVn7VSseeopJzRocNN
	 nhHV9/8mURLXP1eYrD1hV/BNvhPH3SVivd95PWuLwyHESQhZzIqLmUXwQftIZOEILvITc
	 3WjebihBfEfUefu1RjFA3ipG0wYFdEYvNb0Vvh+hkwgcs0OjxEJYyp6HtaqXitcNicBXy
	 dQljgD+pjxrtjF6miLGALkAiiqHuC22HkpqJ2WcPImUIpF0umKs8dUeSakGGbrSoDD2wL
	 VsVZsc10R/5BA6zRrS2IsaChZop/J38Y6JCIazOYCWAskTenj1ngx6J8u11y9ZMeGcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/CwASLb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AB5606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 16:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/CwASLb
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3beff02dd07so14681031fa.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 08:01:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798041678; cv=none;
        d=google.com; s=arc-20260327;
        b=UWG4NGpBXOOdRxxBu5nHJ9Wm37wI9cRqtskuBdM5MW/Ajf2qkn38dPojClJ/QaOvC0
         0+jhWhDEYmDzg78/Gop98giQngK+R6QfCEOnSLiwLn0j5q7lN+d3/Ya/Soq61S53wRqH
         /RkpKnX0TmPvMnxR6omsUasgtBb8wAVrTrHhA4SLVK0/oNMoRDkunhifZU8MdRBvgNm6
         jqqCDDJMWTysYi74WPBAvOenMJqArYj3GAkit+kzZ6hPTbd0CNoWUyBasyiy03tniIEG
         dAYcyJS08TWoyNhGJNG5n1cKRqxv5MmirEgtg4TitNXUAk9NeGxdF7GphynXA4GEmelq
         mP5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G41Uy8mJt3A9G1+9SVy6UUqT/QAsR4QwjPLiSYGKDeY=;
        fh=trV3wso+Fg+3zq7fWygINWeUce3OIH/xNFBQHLchsNY=;
        b=ZZOJb9vVs5CwCVlhe1rPfxcJfBExjPt8Sgk5MZfmA6h8LK2brcTsX7bf+IYq9n7xJH
         YZipZiNXFSiQ0150nEWh1lGifx9G1dyMsboyd+hSQXuvPm/HwhfWqC1RvzUK/znyrisp
         DBzzxBBLo11ZhjfRSc+084Yc08ly+hKIrK0ibaBup7JnHIEVrDtULqtW8LVk2LlWm1pu
         2ecPPS+/CEQlVNa90yyt+f4r6FaSey7JmXxgXa531gF5rPh16tk7Z9l3kxM2qRabyZW9
         9w6yyYZO4TVpood72v/h/jOMVujYRjOaqTbKVrULd4Dl/s4sFiHNJmXZyqxfVspTAEk6
         Y8ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798041678; x=1798646478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G41Uy8mJt3A9G1+9SVy6UUqT/QAsR4QwjPLiSYGKDeY=;
        b=v/CwASLbLlMpLuzRIKJsSxN0R268bFHe9Sbf7mqeov/ovFGNkOCQUgiuZezAeFOdMK
         IamIASeT+6YAVYHy0MHmFKpzWJcMCsNHmxh0M7YDFWLJ3Wjy1REHoZn082cM7ScF1/xr
         NSovveaLeULDIT3OXfR6ESxXjQyBKI0YiRYWDLKvkJK336NSLUwAxnE7s/uouaIJMy3U
         usBUtknI9q0YRru3ncbW4KvFcp9KdE9TLKaxMkrpkdpd8voqOhvSJR+tSXYQDGxYaIRh
         wttWMf2nSeJV+yizcTzqn9BzHe/3qu9z4ehNHi1NR+pJgLbZdu1MmI3LywAPH9UmQqqR
         uUcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041678; x=1798646478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G41Uy8mJt3A9G1+9SVy6UUqT/QAsR4QwjPLiSYGKDeY=;
        b=eN3G2MhDcGEgw2Hv5dHZmprr5XwUvGx1CEJl96pMhdX7wraXpE0BCh/mWl1gU1tusg
         OVxjnA5mXTLEmbqbggXmispAugr44R/fZYLHDMbdyOzPl/vc1hoctOaPXiGI29lJbtk4
         g0oOUUKefXFcteXY7/Msj81JATsRde6qpYf0NmuVCboxYcN+CnwQYf6h8eSRdiJYeedz
         sgZb7QgzQyt2WdQPXVNkd4h5REwtjtDIYFy/5dlXjSP6REMvTsoUlmroi0ycTKpC0BkL
         UJC67ac5lmVviqUoPNcoEnz0l3WadTd9CU9WnCldRZ04dUdVvZ+Hh5y5IQnDyjA/3TXB
         OZrg==
X-Gm-Message-State: AB4q+uEoLsV+9KLFwvCobz1q6dn9mFjE8Lc94zuLFfGTwMNjEeVk5GVr
	9Z5gtoiTn6Cl7gzitYKiUnoUDEAdDlDKzwT4BgdQXAxQfnw+h6Q1fTbLXOorLX0XHK2Gr8/ZF+O
	J0E1L+JCpHJOYdkkDAx20YYSGw7ZOmzj07zo=
X-Gm-Gg: AZFdTZdtiGVIIs1BCmdTxdRnOojO1MDLP/t5+1bKB2d1s0CP7ybR4XEpJD5BRkHQEQ1
	tZnE+91rfUHD5YRxwskPy3neIpMrM8Fbb1z5Alx2VTXGrYqnCav5O//5qiYzdHMG2bBraB7JauW
	/jSef1qaQA61CDt4lgOs094GiEj3dzsu4S8f/UVD307gujpBmcUSIgzdf2mGq/hv4U1d9aOeju1
	0hFpMKFsbSz8r9GdsuTjye58Uk9wshBLIZsTjiXKQn6RAb63tFCq1/pnKf1HkovUkCqRV9Q2ITz
	SuaKbe9ADrZDeWvIVO/qF0wevpzhseM0PhrEgBNNBY5jtz/1YZVF4P9ortskWdTcbQKjkwiX0ID
	dO7kUI0vAk0JreqiTbfx6UhB8RuxtT7F6yREScDA2lr0vyjwnMyBrL3Vh1edy91xLiiRzbWn5Dz
	wlYYswZMQh4k6DaVk1Ul7xdsEIgfsXwRnDIi8h0fsJoyqNo3wBlljmHg==
X-Received: by 2002:a05:6512:3d89:b0:5c3:8fd0:4b1a with SMTP id
 2adb3069b0e04-5c5a3d2c3e4mr1706067e87.48.1798041677951; Wed, 23 Dec 2026
 08:01:17 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222104636.21199-1-star.scattered@gmail.com>
 <8d43b951-78a7-4b74-a1ec-65c7aa1c69ff@kdbg.org> <CANG-pENJPgpF7YEhb0xwx0WtYTHeqx6HgFfbRonCv=2D7rjykA@mail.gmail.com>
 <432e43aa-0cdc-4398-8c65-46c78bc403c0@kdbg.org>
In-Reply-To: <432e43aa-0cdc-4398-8c65-46c78bc403c0@kdbg.org>
From: Star Scattered <star.scattered@gmail.com>
Date: Wed, 23 Dec 2026 17:01:06 +0100
X-Gm-Features: Aa3M54ptVWVWCC2TtXgJZWuiaFpMUGMFYypOadMdv8XzcUJYaJ1Ps2w1Yr6mcsE
Message-ID: <CANG-pEOiemBquWi21Rmwe9CykA7XJsoFvRQW7jV4bM+=r2h9zQ@mail.gmail.com>
Subject: Re: [PATCH] gitk: Accept pixel font sizes in config
To: Johannes Sixt <j6t@kdbg.org>
Cc: Git Mailing List <git@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=C5=9Br., 23 gru 2026 o 15:08 Johannes Sixt <j6t@kdbg.org> napisa=C5=82(a):
>
> [Quoted in full and re-added the list; please use "reply to all" when
> you reply to messages on this mailing list.]
>
> Am 23.12.26 um 13:26 schrieb Star Scattered:
> >> Am 22.12.26 um 11:46 schrieb Tomasz Jamroszczak:
> >>> 0ed1dd3 converted negative sizes (which mean pixels, see
> >>> https://www.tcl-lang.org/man/tcl9.0/TkCmd/font.html#M26) to points in
> >>> order to keep incrfont using positive sizes. The integer rounding bre=
aks
> >>> bitmap fonts when [tk scaling] is not a round number (e.g. 1.3339 on
> >>> macOS: -14 px became 10 pt, rendered at 13.34 px).
> >>>
> >>> Thus:
> >>>
> >>> - parsefont: accept negative size,
> >>> - incrfont: step negative size away from zero, clamp at -1.
> >>>
> >>> [tk fontchooser] returns only point sizes, so pixel sizes (needed for
> >>> bitmap fonts with non-integer [tk scaling]) can be set up in the
> >>> ~/.config/git/gitk config file with [set mainfont {Terminus -14}].
> >>
> >> I am sorry, but I have a hard time understanding what the problem is.
> >> Please describe the user-visible problem at the beginning of the commi=
t
> >> message. Without that it isn't really possible to tell whether the
> >> chosen implementation solves the problem in the right way.
> >>
> >> (And despite being the maintainer of Gitk, I have by no means a firm
> >> grasp of everything that the program can do. So, please do provide som=
e
> >> context that guides beginners-but-not-quite in the direction of where =
to
> >> look and what is going on.)
> >
> > What do you think about following title and preamble to the commit,
> > and then retaining the rest as is?
> >
> > gitk: accept pixel font sizes to fix distorted bitmap fonts
> >
> > When a bitmap font is rendered at a non-integer pixel size, aliasing
> > makes the glyphs look ugly and uneven.  For example, in the Gohu
> > bitmap font the stems of "i" and "j" end up with different widths
> > (3px vs 2px):
> >
> >
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >
> >
> >  ########                #####
> >  ########                #####
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ###                   ##
> >       ########              ##
> >       ########              ##
> >                             ##
> >                             ##
> >                             ##
> >                             ##
> >                             ##
> >                     ########
> >                     ########
>
> Sorry, but this isn't a lot better. How does the combination of "bitmap
> font" and "non-interger pixel size" enter the picture? The problem
> cannot be that a user selected that combination (simply because when
> user doesn't like the outcome, they would select something else).
>
> That is the kind of context that is needed to asses the severity of the
> issue.

OK.  I've expanded the "why" and "where", and context.

gitk: accept pixel font sizes to fix distorted bitmap fonts

Bitmap fonts ship only at a few fixed pixel sizes, for example Gohu has
11 px and 14 px sizes.  Other applications use these sizes directly:
MacVim with "set guifont=3DGohuFont:h14" and VS Code with
"'editor.fontSize':14" both render the native 14 px glyphs.

In gitk the same font looks broken.  Gitk stores font sizes in points,
and Tk converts points to pixels using [tk scaling] (4/3 at 96 DPI
Windows displays, or 1.3339 on macOS).  No integer point size maps to
14 px: on macOS 10 pt gives 13.34 px and 11 pt gives 14.67 px.  The font
renderer then scales the 14 px bitmap to a non-native size, and stems of
equal width come out uneven.  In Gohu the stem of "i" is 3 px wide while
the stem of "j" is 2 px:

      ###          ##

 ########       #####
      ###          ##
      ###          ##
      ########     ##
                   ##
            ########

In gitk the user has no way around this.  [tk fontchooser] returns only
point sizes.  Tk itself accepts negative sizes as pixels (see
https://www.tcl-lang.org/man/tcl9.0/TkCmd/font.html#M26), so a user
could put "set mainfont {Gohu -14}" in ~/.config/git/gitk.  However,
commit 0ed1dd3 ("gitk: Keep track of font attributes ourselves instead
of using font actual") converts negative sizes in `parsefont` to integer
point sizes so that `incrfont` (Ctrl-+/Ctrl-- font resizing) only sees
positive sizes.  That conversion rounds -14 px to the nearest point
size: 10 pt on macOS (13.34 px), 11 pt on Windows (14.67 px).

Thus, keep negative sizes from the config file:

- `parsefont`: accept negative sizes as-is,
- `incrfont`: step negative sizes in pixel units (more negative to
  grow), clamping at -1.

With this change "set mainfont {Gohu -14}" in ~/.config/git/gitk
renders the native 14 px glyphs.

Best Regards,
Tomasz Jamroszczak
