Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002485;
	b=BoEYollwlQfRwcZDXxFA9TD60Ba0esBCHi3sHp8wdNrHswIVhfmu0wTFkMVv7Awuja7T
	 clsf5GzPfKsxItIXL5i5b4yXwXEykDkjrYdQbB4MXKeuX97DO531IeNRA8ZYvpawaeP+3
	 bUb+M/Dcyb4i+TV+xO+m3bcudwKjlKZ0hHwDBjG9hD6BiiKrqQ5IkF+Ru9foVE2ME53qF
	 NzeCsWgjAcpOJyAacUdqaRq0KKiqHcqGDHTnxou2DuYkhf/bdmqqAIzQBmlbtFpu0jRes
	 1m8C/qgvYfHYvCrimSke4A0yG/g9iXYxmc+J7nEqkAwxeW4T2mCg+ra522ZNSjoxIxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qU0WmoALGoiFKg7KwsYHuesUrcID7JzPmyYrqVsSpIk=;
	b=IYqBxqJAn59PRh/9G/JzocWksoagC1r0/UD+kova3jaiPME3QRFtTjv6gMaeYlz4Rlxc
	 EoSRxytgaZ/0Cygz8Sm2x5yvUyyKKGOhr0QHO2KxiQWZl11dRuHW5Ubm+bmxwjYOLVKGM
	 EHcO4jYpzhIUOiRnnxgux0tQP5X9rv7WZv8gCs8swmVfQsAVwZsCilFaQTiIAshN6YFcZ
	 oGw5Dyli2GF25YrbTuskCIcYErOkXaPGVBtAJ+e3YyiJ3nrEdprMJI75gIjj2KvwWKVBX
	 AiMA++SvpBT9f2mGGfmTmoxF5uhGURlgLkEHT4aQRccnjyvkG7oLgvdk1vbFZ3yJy8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPiBe+8K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6EB606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPiBe+8K
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so1104328c88.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:21:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002484; cv=none;
        d=google.com; s=arc-20260327;
        b=R76duwgtcYnR8/DzIEkHhf8PeLKZwtCj/LiC9JbmfXrtqUJ6luWERnGMtwbbybtsIZ
         b52AsMHegiyrI3rIDfJLXRNZj0oIUlsAfFIeu8A7QrDK8mRKv5j76ZHldFVEw4cxEqib
         Y/a5x9kqASVhmGYf60xzpuScMXWvkg9sO7ym+AtOjH4eIFMRSTnuY2OnMW6yu4fj3MId
         oKF8uSTj57C+zVj+8ymwhQERpbsioTzBsYpsCY88rtezvfJjC+zpTHMbo9pQTpNzUDjJ
         VMVbueFGWQzh8Q5JRS7aLTXAz78lBuBlbHu9Nk45khWQWsljaZqGA0zN0s/hPLjzQsbW
         evMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qU0WmoALGoiFKg7KwsYHuesUrcID7JzPmyYrqVsSpIk=;
        fh=33Fr157fyZj2ClTLerGSapdtkNHKjdshSc63aSbQCQg=;
        b=bZ0Hxx4QfXmAWvMjGqhOrIvb2L5x9LzwHb2SdKXAAXE7Vp/xtTSZ18uXmzbAC82w0k
         LDP/42sGfuzMRjOzlFUFS5Ng5hTxi90RIejmcYmsj9/aNHDpeJReQovZTeDepJuaUzN7
         15f6dAM/cNGPIhpLldZg4Fpbne3VckGJiHJ97qDLGYh+dslCjiId6ctKbhBX53K33Y1a
         X+XzcairJUKEWhiMiLbUS3UW43t0v/FWeS+oYrn0rH8CrG+anYXRIMhoQ+9EAUHQFHuA
         uqKf7VzC3PQZ0o8G+1OR85hQQOMnCGQW+jjAI0WaY9LCu6QMk6QD7XTNDexkzvpKzomB
         eo+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002484; x=1797607284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qU0WmoALGoiFKg7KwsYHuesUrcID7JzPmyYrqVsSpIk=;
        b=fPiBe+8Kif2jVl1DQzBen+OZJXyeCZdKQErbsyvwe/5qNjcX5WqTuKbiMvWXVpskTy
         nacaFH/Ugduh1ITG/VPOXqkYYkvWGkqwXMI8Bi+ZHWz+u0g8tEu9W7XFXczue9UxXXW7
         oCV+nnpzRCQEwxduKIjFy8KGEDgBgAlULuoaLbs09p/y+vFkAhUZ3d68OTjdn0sb9Ttg
         nrnrjkd32tXE4P20O66CgvgBt0OIHTlHz9NQ7X5kpyBv4dHFInFdUnxFn0zO/EcaZZe+
         rzHEIWPsOA6Gg9NMs0mN6diRbKi3zoJC0jneypOkykoOT6+vdZl5OFyiRKl3+Fgwc4Pi
         paLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002484; x=1797607284;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qU0WmoALGoiFKg7KwsYHuesUrcID7JzPmyYrqVsSpIk=;
        b=iic2X0moeocW1r+s6LghLdlhZ2F+poTvsaeMsoafNpnL29QykKVr/18Hj6+jwKDHOV
         1BBZD9NoduspFdyU9wb+soW14PAtCn5u/Qr2XwUK+vZEWV3BFwClhC/EjltyVO2l+a7+
         3WQ+kifHfoP9qtkFDvhiq+VKsm3YpZxMPwZ2+w5pKd7tnEsy/m6MJ/4tfN6uAdK9ut8B
         gy2WdHWo1L1rmTA7RawQH60sMDkzS7oXRZslaTZd2mFgVVVrcIVt66bl8glezrTh8DcM
         SJF9wCjIvOcnR6e+/fEcdRpivYGg+cx6lv7J7AHXgv6yfHXlyN949r0Q4ldtfck0k/64
         17ww==
X-Gm-Message-State: APuU4Z+ssv1UVKvYvCcij23cIJZN/s9r3ZFnygRTPN1z9VqDa39lOl9f
	Y+zvBWoqEtmILywyoOtgnfC+LTaCIUDPz8mrwmoAvegDdMBtUKwxbwRM+aJ79KGEDI3husp2kuf
	i5A+D36GaVvXTcbUbw820XpAbDGw4jWQ=
X-Gm-Gg: AZFdTZeNkONBIDSWwoXFFymIwLPoPLKfahAI4jBQ15oNjETjzjWQbig9VbjWg33XtQs
	BUWxqmQ17GZ4eKGT5Zax0g2oVgJb8RJ5WI0f3uu5J4M+VsoxKqH3y/yPvQDZh71TJ59RHrZlwi7
	+Y++E0EXDZQhZ+FimBVm23WAP5MPtwskpJv7GVJh6aRn2uYGFuVY3n3Kb15mHpEKjyzDIrkTOOA
	ipUzv7z2JshDCuAIsadeLaWE0AH29urEiVrcJ1lqmuzOFImP3MYmfaI42ptMFMdtcZgv68sdg+x
	1oR2OssL589cvP8uF9hU23Bv8zSmJfQaSZNi71gIcjVdHqLZn7dPitw4ZyoADPIkfkgpspM6dHJ
	uqLERyB3GqWTYDHS42yMr29Cx3u4972H+zYTfimuyayyE/lcaKI9KfkHuuSZD1hsNPXkQ9iVS/I
	fV/AL9JPgf6ORlVYSnfMdzZ9erOOn/UR3+fnjX5ytVj0i+EuIxVOWeh08v5UbpCcyM4FoyDCMUW
	khZy1+GIGvP0M74+FMW6eF2
X-Received: by 2002:a05:7023:a4c:b0:1b5:22fb:848d with SMTP id
 a92af1059eb24-1b614e1cc87mr2431201c88.16.1797002483637; Fri, 11 Dec 2026
 07:21:23 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-4-christian.couder@gmail.com> <axas1zIdXfvuehx5@pks.im>
In-Reply-To: <axas1zIdXfvuehx5@pks.im>
From: Christian Couder <christian.couder@gmail.com>
Date: Fri, 11 Dec 2026 16:21:12 +0100
X-Gm-Features: Aa3M54o-g8vggNRx0fqGA6tU5HmwEtp9beJpLpfTfTjVVgL_TB_KZzoUD1Tq7xI
Message-ID: <CAP8UFD0AfKBkUq1savH3L9KY5mZSbCLRVqcH-Qp-y5fGHt5L8Q@mail.gmail.com>
Subject: Re: [PATCH v2 03/13] loose: add a flag to control whether we write
 mapped OIDs
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	"brian m . carlson" <sandals@crustytoothpaste.net>, Elijah Newren <newren@gmail.com>, 
	Jeff King <peff@peff.net>, Johannes Schindelin <Johannes.Schindelin@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:55=E2=80=AFPM Patrick Steinhardt <ps@pks.im> wrote=
:
>
> On Fri, Oct 23, 2026 at 09:25:48AM +0200, Christian Couder wrote:

> > +/* Should we write this object to disk? */
> > +#define OBJ_MAP_WRITE            (1 << 6)
>
> Nit: modern best practices are to use an enum for this kind of flags.
> So:
>
>         enum loose_object_map_add_flags {
>                 LOOSE_OBJECT_MAP_WRITE,
>         };

This is not needed anymore in the v3 I just sent.

> > @@ -27,6 +30,7 @@ int source_loose_object_map_oid(struct odb_source_loo=
se *loose,
> >                               struct object_id *dest);
> >  int source_add_loose_object_map(struct odb_source_loose *loose,
> >                               const struct object_id *oid,
> > -                             const struct object_id *compat_oid);
> > +                             const struct object_id *compat_oid,
> > +                             int flags);
>
> And this here would should be adjusted accordingly.

Yeah, enum types are now properly used in the series instead of `int`.

Thanks.
