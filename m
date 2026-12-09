Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848253;
	b=vN410BQmQSAXWRfYamnMBky29TWNsFU7HtLnZ2NDGGuEX6qX8LFh+vjMj7FU2zaeEoDI
	 gFgX6lQTpIwJOeig9LlAsBssJQW2D0UvYFcg6sPYWgMaHt9DggaWV4K+AShzb1XpEdflW
	 1oIlFp5vDjMQ8/MCzP0Ie8c5jmCTYp8Q2uWb906sN9XmX6eMdrT5zt1udFAcSQSNEHshO
	 z1ILt+1Y3hUcknVaePJLmiXxX3uPHgdVSmhw1EoyGgxlsss0lrWR3pKzWPauebN4Ph8Ic
	 n5ry9dlJsPkCnjRtWc5xZmHue2C7R5QckaaJa0aBz8tkBIjrkFqHSw0GLvtC61Oh6jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zLLDD8NYipudab7unYeeopwA8KfXiNt5j9XJTy1ED2I=;
	b=2tIysRaEzqKwXFS7tYce4CcNBGiijZiBKjkEfGr8/XWbzul9pO+VAEYtbaR7VDrQhJIN
	 IbtHZ8uUt1KjlIp3mAdNI8w0ug6JPudmDEbI5dxmjUEkwCMpDKshA8Di6PpEbxeHiVlr+
	 K7g2pPj14F8GoPNa8SUg+/MMgMMY0783Sh0UWD6WJ8F4NZ54FADhZj/ZXVeBMI+8TsfrV
	 Ic/i62MPELtfhd/zfegZiUVfgl8FGS4J+aemSIIVb2Mffp3sV7f5HOHubxtsI1/alazrd
	 CuWYV7sgpSJoZd2E4zT/l214d/uBKfmFE8iuukAVjDwdMKWwnHpjhsXB9CfZGEcP7Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XP/IM9hl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347C0606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP/IM9hl
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c527383d51eso47086866b.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:30:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848251; cv=none;
        d=google.com; s=arc-20260327;
        b=kauYgXoJmk680NVknVA7CqWQNTVbU2U+mkVwsf4W9duEjfAJ2GSSK9G9lurYNBBt4s
         bnDGme7tUEU3zVRr8wxxhxhZCxz6/55zkZ2OOyesAKfpsxttb/sj2D7qwAE0C4Yc8eIK
         iCfULWiJyAm/vwuaNX9lY+cmKVEkeSjpdvqRJMF4F5ZIRuIy6+ZAmsNrpL6vVG33jyVd
         Tv0kZfFLwK32mn/DtKDixPcF1NQeJXxXcKWUL9xhEUqmPZxbk33k6Ye9RFDAZ4+yxjHO
         2AKoTcmP+weljDnbV7ioXNeu7ZDm2pP5IwmIKvp6kGKuTMx0otwZYtl1z1VHNN4gh+cE
         P4Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zLLDD8NYipudab7unYeeopwA8KfXiNt5j9XJTy1ED2I=;
        fh=lFKEwrL3jeR+8djEJpREheXCP4nHOm6AgGMJuWAUFIE=;
        b=gMN3qeLoTzcfu7igxsRSljoh5GRnA6o/6lkpbM6F0/InqzxXW803uMBBXewo79Hxms
         /jbhqfM5ghCB/Ub9kp3B3uOPqgkMf8sHRgv7TABwWKaozwrGwgJLCH08uEjyOU7T7OTM
         jeEVnHO6DjcSkMTH+L9yar7YO1e9qRFj1+vjuis0txMbBwV8HA70MQnPabi5giwx5AbN
         87dHn1/KtbUacOYIMPNYIVl3mu1gX26FfaBxUbwi8h+l2fDqX3bDVYqq8Dpwy671XhZd
         +/o9vi0ZgfYxAAIo0qBAaMb3j4/cd6SM2tYqVXSGc/Ez81uyDunbBJdvwvUdGw4p0Lev
         qG8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848251; x=1797453051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLLDD8NYipudab7unYeeopwA8KfXiNt5j9XJTy1ED2I=;
        b=XP/IM9hlobooxW0GaZuZlIW/gG0rNBvNvbRGBr66M2Y/EboXkfRoENKzT8eNVOT0tU
         HvUL9DAVW7S80PDGG+lWunjqJpqlWnM9xjuwr94n/ZFIdw3J+MRxD06VPNHlcLDTDXj5
         n27txztj0seye7i+qBlNE2qRO0KsSp1H7jAN4u6bUkrYKXISJkuUIfD20XIKJ1NmofcF
         hbHZ+043pn7AIbkf2arEdxi/ku5AZL4DmarS9KvubVs+KcU/jNolezdkp+XnZ624ErYh
         2ypB7+PRSTmoj1F67RSCNTdqJstPH6Dx3uuNsEMBC1K4w37mbFrpeOjcpxdxZogxjpD4
         t52w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848251; x=1797453051;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zLLDD8NYipudab7unYeeopwA8KfXiNt5j9XJTy1ED2I=;
        b=n8PAM1851fMYFetpw2aWcVkV+2XkXkItGOqcdxX+2Rd+q7arxIQ0LKkoBcjz87yeev
         u1WYjnJhserAUZLz9T0nMRuFu7a6A7wXiQrqNumEVjlCZR6b9QfyVrGbAF5Xy+z9F/zA
         4srM8nQQfJhtI3896CzWMtviHzaFooFl3iyuZAPNW+PcB3KZ8qPh2BwWCMQFmBwV0Vtu
         un69bAY2e+0dThDA2YohZXKReW6Gso5DCuCqcIf3vt3tBFD+u9f8twgNGhcMTSLcrkGO
         NhKdWuVpbm1td/FBmm7GFpomIb6UrRMKDV0M3yE1kFLZBbUD48LABjUNS/PJx2dITTGG
         acOw==
X-Forwarded-Encrypted: i=1; AL+hErHNHAvYhxIFe0R+j5JRw4ax1fjscwNHBviVxxN/3KJOMRMxRdf5IutFkTbS3Yy+nCOBidw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKStJrQ0oxm2wcGcvUhVT0lyV0hEVx1Bus3v+kKezr+m9gQ3U8
	Hht8Bd2NZt2T2Qn2FPEpg8NLpUuHNGRs3kYwY8hMmoeGEiQkO3RRIohg8R672Xd4iXhBqstvTb4
	lTpL0jQT572HjrbAufwE01V4tbEQ68Js=
X-Gm-Gg: AZFdTZdukph2juhl55dLYOsCORj8IhPJVnDeUInrsVQKxHjxQu9Qdq7Y4i7tkaNvGwU
	l1bc2zjzHWTbxGdKMUYxK+2zfSjMtGjjjXFMpZqLeBy2LehhLGF5o04pyPT9F1B+X3tjemfaSrc
	cPf5FLSVAzWXOkHAMf0NSeblbpXnxHtMSRTasDLBwEaIQEdbvAVB2oxT6TpUuXf7dSaBbnZmOtR
	28VGnPiEE1q5gUhGLO67VrtJ3WG3R/97m8FdwLbVMp5DJc3U2uUrZWfqUnfaf0Lxy9tX33iqnFT
	5dx+23egj9wTE4rrb1oHH+3NO2JAMY+3rB2VAw3Uv1L5Vx+OQE8EALu9BM3ryYqhNeWn4jV2+zn
	gYg40pgok2v+N7KcC7sobecbZJlXHs0P/kgJk
X-Received: by 2002:a17:906:7951:b0:c25:5159:6a25 with SMTP id
 a640c23a62f3a-c55ac46586bmr37632066b.6.1796848251382; Wed, 09 Dec 2026
 12:30:51 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
 <pull.2412.v15.git.git.1795348644.gitgitgadget@gmail.com> <02bffb6b357264afd84ea32ee2717fab8f7ac363.1795348644.git.gitgitgadget@gmail.com>
 <xmqqld6iwaq5.fsf@gitster.g>
In-Reply-To: <xmqqld6iwaq5.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 9 Dec 2026 21:30:13 +0100
X-Gm-Features: Aa3M54qwhF-cd2cpGEHO9jlBNc0hX1h-8ins2d9LLWHKHEi1unmLWBmFYlJZfus
Message-ID: <CAHwyqnUF5b7W5HdHVNG2OctWfgADMNwLiwcTtCzzHW9kn7cahA@mail.gmail.com>
Subject: Re: [PATCH v15 1/7] fetch: do not apply --refmap to a refspec with a destination
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood123@gmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Matt Hunter <m@lfurio.us>, Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Content-Type: text/plain; charset="UTF-8"

> > "git fetch --refmap=<map> <remote> <src>:<dst>" stores the fetched
> > ref twice, once at <dst> and once where <map> sends <src>. That is
> > harmless while --refmap has to be typed on the same command line,
> > but the next commit lets a remote configure a default for --refmap,
>
> Minor nit.  The configuration is added in 3/7, not 2/7.  Rephrasing "the
> next commit" to a looser "a later commit" would be a sufficient fix.

Fixed in v16, it says "a later commit" now.

> > diff --git a/Documentation/fetch-options.adoc b/Documentation/fetch-options.adoc
> > index 47dea1de8e..327169cee7 100644
> > --- a/Documentation/fetch-options.adoc
> > +++ b/Documentation/fetch-options.adoc
> > @@ -239,7 +239,9 @@ endif::git-pull[]
> >       specified refspec (can be given more than once) to map the
> >       refs to remote-tracking branches, instead of the values of
> >       `remote.<name>.fetch` configuration variables for the remote
> > -     repository.  Providing an empty _<refspec>_ to the
> > +     repository.  A ref fetched with a destination of its own
> > +     (`<src>:<dst>`) is stored only there and is not mapped.
>
> Tighten the wording to "A ref fetched with a refspec "<src>:<dst>" with
> non-empty <dst> is stored only there and is not mapped".
>
> With
>
>  $ git fetch '--refmap=refs/heads/*:refs/mapped/*' origin \
>         refs/heads/main \
>         refs/heads/next: \
>         refs/heads/seen:refs/remotes/origin/seen
>
>  - "refs/heads/main" is a shorthand for "refs/heads/main:" so the first
>    two are equivalent, the first one merely uses a shorter syntax.  In
>    general, any refspec element always has <src>:<dst>, even though
>    sometimes <dst> may be empty for fetches, and <src> may be empty in
>    pushes.  That is why "if you have <src>:<dst>" is a bad condition to
>    describe the new behaviour, as you would ALWAYS have <src>:<dst>.
>
>  - "refs/heads/next:" does have <dst> but it is an empty <dst>.
>    'refs/heads/main' and 'refs/heads/next' will be mapped according to
>    the refmap.
>
>  - "refs/heads/seen:refs/remotes/origin/seen" has nonempty <src> and
>    <dst>.  This is stored only the specified <dst> and refmap exempts
>    it.

Agreed, "has <src>:<dst>" was the wrong condition. The documentation
uses your wording since v16, and the commit message says that --refmap
applies only to refspecs with an empty <dst>, which is what a bare
<src> is shorthand for. The test fetches main:refs/remotes/custom/main
together with side: and checks that only side is stored through the
refmap.

> > +static void map_refs_without_dst(const struct ref *ref_map,
> > +                              const struct refspec *refmap,
> > +                              struct ref ***tail)
> > +{
> > +     struct ref *unmapped = NULL, **unmapped_tail = &unmapped;
> > +
> > +     for (const struct ref *rm = ref_map; rm; rm = rm->next) {
> > +             if (rm->peer_ref)
> > +                     continue;
> > +             *unmapped_tail = copy_ref(rm);
> > +             unmapped_tail = &(*unmapped_tail)->next;
> > +     }
> > +     for (int i = 0; i < refmap->nr; i++)
> > +             get_fetch_map(unmapped, &refmap->items[i], tail, 1);
> > +     free_refs(unmapped);
> > +}
>
> Because rm->peer_ref is NULL for every copied element, copy_ref() does
> not recurse into peer_ref, and get_fetch_map() allocates fresh copies
> into *tail before free_refs(unmapped) releases the temporary list.
>
> In parse_refspec() and get_local_ref(), a command-line refspec with an
> explicit empty destination like 'main:' also leaves rm->peer_ref as
> NULL, so map_refs_without_dst() still maps it through --refmap (same as
> before).  It is exactly what we want to happen, if the semantics is "a
> non-empty <dst> bypasses refmap, but an empty <dst> triggers refmap".

Yes, that is the semantics. A non-empty <dst> bypasses the refmap and
an empty <dst> goes through it.


Harald
