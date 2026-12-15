Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330176;
	b=VThv2TvN+Wo+NOv4tuULBZ7tI+XY2V/yoQMdc5+jbtdgqe8qBeehsvC965rtfQhdqDE7
	 ypESRliJwcBQOBVd9o5qUn+MMi3cRp907DlQaGQVZ7fZBvhwlNtySqSbScNiG9iAp4G2t
	 xJGrV/e14E4dAV8pIA1qn3CM5JPPaNoXQVs/rbKbwRtfwGjgwtEkEVCz/uGC0OtRuJNqO
	 FmWNo9voeQblI1jeim/XgMM65WreG12MLouCrtLwO3vR40O7juhyTqVI86F1Gxm/GfMGd
	 kZocVzNGPoCyKmUn+JNLd9Q0VpvO/caALL2yDRPwU8hlc9meb/wZhzn+Gw14HNqufLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CqwFZSeJonIeGPibOh1tOKt3wfVqMMemwP4fPuGd+rY=;
	b=B2IP59RovqvONgL/7zfBtvjbUT3/RtO9y3GAB7RFSlzIxpIMjvVKu7NpK4IX8QwqG3e4
	 wHtJcNV0MJoUH5lUYcZOZgoRMz0mrqtYt2+xnA1+Lb9o+NBZO64PSZnxkMNusSs2MjoZF
	 1fOi+aOe25+4lwQn5nu6mPn8AekQXYOuNOMKNyaLa7jOiYqNVCvFDgH0r+QlVfb8SIuX0
	 Nh/Y6HaWDP3NN+tkNnd6755JrrDPzIuew0x5GnX5HQZFEsCCXOO6MDpJ/sW3wYrTTZx8W
	 EihPFVhgs2IGcAiOuruENa24Dcflp9jLT/gzGPXAAO5I9Ed7t2aDA1LNm3gIEdAi8Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UZ6pV/w/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733FE606A68F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733FE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZ6pV/w/
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso1151009c88.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:22:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797330175; cv=none;
        d=google.com; s=arc-20260327;
        b=Kc9SpktuJxhbAaNaFrSP2oYno1TamPUd1eBsV0mPLLEypEbndhepGyTsc4ST0lvJau
         g4LF7D+7VZz5Y2H5o9ULpY/vHvNcv9INWJGdYU9v2DNEtj27Nb3Wbqs+6QWVLEYYhhKl
         HVR6/CJ8L8c6z5qrCzCdzCzVBoi9YT3H11f13pjdNE3MrP+9mXQI7jZ2VPrP6lkFKIQu
         F2Y8hTLqUFhxbZMlogK5uZKTfm+x+q6mTCgjK663vP1hWRciJimL8seZuXVw3LjpbdzG
         gumFNebfhSmp8lkqSDLP1aGsSfqoMMnq/ZnU/ErevVQhvj6fRm1MGEE9ehtfcozpur8f
         DunA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CqwFZSeJonIeGPibOh1tOKt3wfVqMMemwP4fPuGd+rY=;
        fh=FQcMijnYi2hRIspO7cssGEUXBq6xethFoU7e+3QzbA8=;
        b=KmlP5x6Up4vkYJV6iGLCnZNXwUG+ni3qwsqJ19r6yjTUg3p8CegNbzcXPLLkxBav7b
         H6/pRliR1gn9XNC2N+F9MLMnE6YiQFM7XRzv5VITCpNvBVY+ch4NySVOpW34l8t1jLhj
         dhDlb1ypvIHZ97qhSt+xxX/DXAQerz2DH6/id1QKdql2Y+HquzxyaENWJEwJWpW1tURL
         tpIiDJ2diu0iKlGD1pUVF1xL6EOclQTwlBBG96GfJeABjYGNC+npw8CIB55xNLAhyhNy
         PFhp7JlCDbDs5+ocWPi7fVX5/CD/V9pv1mOSTlcTPitM5l7ZI3RFaLJ1aaNxQ6wcoym8
         9Bgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330175; x=1797934975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CqwFZSeJonIeGPibOh1tOKt3wfVqMMemwP4fPuGd+rY=;
        b=UZ6pV/w/uESjzkNBru95MQwPn0p1Pgp49fSd5mj7xc5+/qpqk6jVqoEPDI8Cqri9eW
         WUPdYOOFKU5bqoCl2xuARRkxaN5Ci7SMF7kgmfeAjOuDN43vZP7cGirneVT9gQqscqJF
         zn39m6dtIsdNyyNxQBP2eIsDnVVx5/30hVbcepyfv70XHu+8bbysIe6dEGk4lFyI062U
         djjTnhl+8e391tuSp7bADUuuCxICQfXERKVI6oVpauQXEIl6AhFpHGoozeVvNw+hZ7vb
         CA2AxfOqfBCNF0tMZj/gBTucpPq/2+zjo89QpygpdH3yTtFhaQsge93Kge4VSMWNCcEp
         uraA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330175; x=1797934975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqwFZSeJonIeGPibOh1tOKt3wfVqMMemwP4fPuGd+rY=;
        b=xzsNmpP8S/bIW1080dsSNQO+BTj76z5nbkmMrLDAmEzCTGZ/nvnXBHRwKnNSBWJ4fu
         DTk63lS1jWFP4V5nmC4HLifxfe4IYisUF0Q4Iyw+XuBgYxYRIzpG3jCbCBfhS2HSibE4
         uc3sy0F6UQxJ9aFhOTJ1/F+qhfpcv5crtPephvOGT7b59wi+h8VuU57Hup3YTxETFCSr
         014czEUsG1oLQiAQgH4k9eFXDXheyydb6ycCGAEXNxqhTxrIMQVc7VvM/N4vE8PiGKUO
         SmzLTyeDhKu8hZvzsV0YqEgtVK0gL3tc+RzsL130Ms2aoB+RuTaW8SMrvn8g+G/0UP9j
         riyw==
X-Gm-Message-State: APuU4Z/wHFGf7NMqmjZylJtp9yQeQ+xyjy5V5XCeq/lOV7AzE1ckS+aL
	Lfv4cYpPJ8ksv/c4pwxIZvELwAsuF+OIDrk5IFN9CnIdtINV77fYVtYuHyEHgr0xRI/AxenO8wU
	Ej8ffTaajyTN7l/wYmlihiAUnvN2SnYM=
X-Gm-Gg: AZFdTZexAdd0Z7F+houVtKGL7i7Bri20eZB/gJgrKCf7CTBEjWT31XXvdP8eX+KW2DK
	au6WesD/2IVs8HkRbNJH0TY2+ie9JedUTn3UU0RiaMStTxaKpqems1eRZBsLAxr/lGiruN2R8Ze
	LXt0wnnRvSOaHDe6lZhRM/4qPYeqW0uYzGlobIhVHskIpT4qJA8mdh/pJheC1gCoMZAn4/HaeqP
	YZ8AbODps0hYAguwXqgJ1ZHQN1M9xwh8I1l7KmRn7vwnuGtKn82+3rqHRX9l1fZCWpOsQdyuZ4J
	sAi3iU49ueFqlMMYu2Q2qSn+sbzpjUj4Jpsh37i6zc/BfkYB/HVn93BodXT78clW8gRrENXDIfJ
	mGQCbMkvot7ORE+LSuPg4Gq4D4v+uuTMBcCqwulfs26PnRNUIohjPEOw809+60R+r2YfUBK7cU5
	hPziFwypDtjcXN8yhI9oEjrBXWy5VIue7iUEgcVU6v9mKMinj6Vtqm/wx7KISTN10NFdRLxhw6N
	Cj3/E5yWa1lXdsh4eGAIoVbYHaN1xyk5I8j5OFLOgzqNgs=
X-Received: by 2002:a05:7023:882:b0:1b2:48db:23dd with SMTP id
 a92af1059eb24-1b783bfc712mr2137734c88.16.1797330175351; Tue, 15 Dec 2026
 02:22:55 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117174353.1158905-5-christian.couder@gmail.com>
 <20261214165047.2377520-4-christian.couder@gmail.com> <20261214165047.2377520-5-christian.couder@gmail.com>
 <ayDiwS3DFPgRHThg@pks.im>
In-Reply-To: <ayDiwS3DFPgRHThg@pks.im>
From: Christian Couder <christian.couder@gmail.com>
Date: Tue, 15 Dec 2026 11:22:44 +0100
X-Gm-Features: Aa3M54qfzAf0XwZEQm0CYEaYsJVLC36OsofaracKb835AHhNlM1zL1SaknocKms
Message-ID: <CAP8UFD1oUANMTodtU7nV+JxnrmTB+tHfEpTz-X-00g+qk5+YVA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] notes-merge: use size_t in write_buf_to_worktree()
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Tanga Joris <tangajoris@gmail.com>, Elia Pinto <gitter.spiros@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:48=E2=80=AFAM Patrick Steinhardt <ps@pks.im> wrot=
e:
>
> On Mon, Dec 14, 2026 at 05:50:49PM +0100, Christian Couder wrote:
> > diff --git a/notes-merge.c b/notes-merge.c
> > index d361e70a48..4b010bcfc0 100644
> > --- a/notes-merge.c
> > +++ b/notes-merge.c
> > @@ -310,7 +310,7 @@ static void check_notes_merge_worktree(struct notes=
_merge_options *o)
> >  }
> >
> >  static void write_buf_to_worktree(const struct object_id *obj,
> > -                               const char *buf, unsigned long size)
> > +                               const char *buf, size_t size)
> >  {
> >       int fd;
> >       char *path =3D repo_git_path(the_repository, NOTES_MERGE_WORKTREE=
 "/%s", oid_to_hex(obj));
>
> Yup, looks obviously good. We pass the size to `write_in_full()`, which
> handles `size_t` just fine.
>
> What's curious though... why do we even loop around `write_in_full()`
> here? The whole purpose of the helper is that callers don't have to loop
> at all.

I agree that the loop around `write_in_full()` is not necessary. Also
it seems that EPIPE can't happen as we write into a regular file we
just created.

This was implemented by 809f38c8ab (git notes merge: Manual conflict
resolution, part 1/2, 2010-11-09) and hasn't changed much since.

We can and should likely fix this in a separate patch or series. Maybe
I could add a NEEDSWORK comment though as part of this series.

> And thinking about that a bit, doesn't this loop in fact cause a bug
> now that we accept `size_t`? The return value of `write_in_full()` is an
> `ssize_t`, so in case where the passed-in size is larger than SSIZE_MAX

This series only changes something on platforms where `unsigned long`
is 32 bits while `size_t` and `ssize_t` are 64 bits, so on LLP64
(64-bit Windows).

There, sizes that become possible with `size_t` (4 GiB or more),
instead of `unsigned long`, are far below SSIZE_MAX (2^63 bytes), so
it's worth allowing them, while a size larger than SSIZE_MAX is just
impossible.

So I don't think this patch introduces any bugs.

On 32-bit platforms, `unsigned long` and `size_t` are the same, so a
buffer over 2 GiB can already overflow `total` in write_in_full()
before this patch. This is a bug in write_in_full() itself, as it
takes a `size_t count` but returns an `ssize_t`. But again, I think we
should fix this in a separate patch or series.

> we would overflow and return a negative value. The caller now thinks
> that we have failed to write the data even though we were successful,
> and consequently we'd now die. So the bug isn't even caused by the loop
> itself, but all of this certainly looks quite fishy to me.

It looks fishy to me, but I don't want to get involved in fixing all
this right now.

> The funny thing is that `write_in_full()` cannot handle that scenario
> with its current behaviour where it returns the written size, so there
> may be other callers that have the same issue. Most callers only check
> for a negative return value though, as there's not much of a point to
> check whether the number of bytes written matches our exectation anyway.
> Well, at least when not considering the above bug.

Yeah, it seems to me that write_in_full() should return a regular
`int` which is just either -1 to mean that an error occurred or 0 to
mean that `count` bytes were written without error.
