Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004258;
	b=mEA+av22aJnP+wkqBMP481hsBoAhf2Clg+sImALrLd9zWiSmgErR5EhZlN00nqnTMGED
	 hiAPJOuso7yHn75XIU8jcvLyYS3oCpPGaMf8JvJtlAWVoJN/fmDn7IRjnxHIUEDC+eN7L
	 qb6ZA4n3W6UpXXMPk3+iHP4V5u3jzGanfPxMunIaH3KoBKa/TyrE8ve+Dk0JfAzOOr24I
	 8kyzWoLqABG/pSZGsz0m6BHzvlYHzrHRH2TzWx66rZTHeGMUeEq70odnyyx18DF3IhtbI
	 xkplHftenWVI2q8oCLpuqiypAKKarwTpJxKdBHNs31jlX7nlTiUEvPsdETU1HF96giQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kXOr1F+pTUGuLuqPeZ2eLto4rDN7YuKO7yw/zgg9ehI=;
	b=DQLyNVFSM55FHby5BxbC5EhX8ZML7HHNiWkeMZU0kFDiw1vow5KibBZzpYjTVLJWSX9G
	 w15n8CrcS/XKop7THxM67rTyLPjXj2eeFoXrDThWFSREtADJvQ6PRnVEyO2W6xJthBOGg
	 lGz8UWQIS8htqrmycpgBHyfsG9kJNrkrlfydwadUaAUWmK+cCmP5yMl9n0OgyypxRzCE0
	 8FLezHFZL21bZTUT601Z9a8wD4suVPnql//SiDLyhftK8NRjOSjdEoo6oNlqx/FndLIUk
	 ZVNkvv5ANCpVcAipLHlkv2AaRe8R8xeRbQzNXFTZs3zKxgj6H2R2KrtaxaIKDgCHWrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzGKrbfX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DA4606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzGKrbfX
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1637678c88.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:50:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004257; cv=none;
        d=google.com; s=arc-20260327;
        b=ABscUNcD4oKTIBAAF+uqUlYyHUbhbCIFY1Jir+Uk1kG8yNtgIDaIZ4xAcOj2+aSdNF
         tQ3Nqi8CqDXJOP8IhnkiUaOJOjJj5QtRpncYBa77DMCAmlFV28UYZGmof8EHs/1Nrd8T
         NujWm7m4i+9bYEA8cZMxy7TjUYHIegv02ZUpwFaQZB/CTDg0m4oTvncFK0wHzw24HFIK
         5AzTm1SbYNAK8Amgskp9Z6tm6Mq3Syke6s3II5pc3uophfVBYs2HLleA9jE0pVeiam1B
         Vv/p0LhEAl98/orPb7xL+IMq/eylyRFkBBTQn7DvluiWv3b21npqoRSiEuqk2dm1Wa7R
         GfYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kXOr1F+pTUGuLuqPeZ2eLto4rDN7YuKO7yw/zgg9ehI=;
        fh=33Fr157fyZj2ClTLerGSapdtkNHKjdshSc63aSbQCQg=;
        b=UAGmNnQbTc4Gsw+DyWt4cGOhjdvPhUjxYdPHs5tx8ZJvVqBwmZhENd6kOG8/rBVatw
         IJXih6kuAkXPtaNrgGLiHpRYgMPFjwb+snNEpQ2xTLEZtzPYNCTnQDr3Pwp9/a+8Nhxl
         ImvzlPNBShMZlRJ14LQiD1fRiwY19IwL0V//93f2cQ7dle8XEKSbh7tKLsTghOqyK+Pu
         Tyu4ZuE2J+Qgj4lGWe52XdC1SKeqvC3d7bUz9DbSiAOOK7dI3E9OanG4e1Ki0n9zjnQj
         3bnfJjcVqKSzqu+7rNrdKv271ogsqXyPgQTDjmK8YIHRcfllFC3QdX/X9flKlVio5GE0
         Dmhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004257; x=1797609057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kXOr1F+pTUGuLuqPeZ2eLto4rDN7YuKO7yw/zgg9ehI=;
        b=EzGKrbfXmEZqkKzsHQQCEpSXmmg/9upAH+u8zaNlWn0r4DGqorKslfUI/JjBe015qS
         u0xyAq8V2VrWn5R2U/R55eCo/BjKiI95q5NF23KC7M8QeKW8olndr1S5hiRG0cN1mD3D
         qO0En9g2kiDHoXfAXNJGuuJDAxIUzmMSPFNxA0Cm6cAMDUt01l2Hq+AeMdPxP3PtqkBT
         LWR9eUldt++hUlArTp3pyDsomES4L9KqR3jURF3lpxNPFWb9VCTw6OV7juDev1R3Szud
         kSM7YAT2gdLPP5eV1SqUh4pWmzqIzZk5t9SP1CFBHh3OlpMx4NNLfEFpAblXdspSx25m
         dGVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004257; x=1797609057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXOr1F+pTUGuLuqPeZ2eLto4rDN7YuKO7yw/zgg9ehI=;
        b=m6ToSFXzpcH8X87K4IehzbZST4zRpWlxK8sqgBBYNO87FUN3AI/QgCYRxaJ4XIrlRk
         dNRJDbxNFkGL/zZZzGbnFvhyJYB9IHQt56h8fPWHTDf62r+Pzckmre21XvVZ4R1mjiw3
         ya227tDq1iRBIEKUt2dyDKkKR5lj8WSZ0PC/ztQNDMNeCQOsAj72yqcFVzz7u2R0xw/p
         ARFMxrH3nmiXhKlzkwkfAkQQ4QPky5TvR4zfVg+wmi/Rp0GmJ4L0qQtl8jWXMAa7oShA
         wPQ1amPAPdcZgsrYOu10KnUh8hmsK+nOSMwqXX3hsNXGPeeQ34gEFpMjB6FA1m9dc/em
         ihbA==
X-Gm-Message-State: AB4q+uHjbiayREqGgSasj89Lw+RJPT2+wUOXdb89iy+yiXq0w0Un2e/n
	HSaFA+IOn4gqYD+jG4bu2zMd3lzVL8mUVOB4Rf+dpdd3Pl5NcXAEjG5lCLPeGjlACAlTRTa9beD
	ru4qg9HSf3LXw3KoaSo/oz7pREBj97uU=
X-Gm-Gg: AZFdTZfe4xLmnT2gad1lWJxysjJbet8L36nKTAvZQzhRT4YTClHvygKilKha9qRvd5y
	Cf+Tlp7P+zpa2my3TBFY3TD568l7aaVVT+pjf1zjW/a3ee1lgwaJlsh0J4heKORcJawrH7D3xRU
	D14SsnKHFFgpNmqMTlp9emniACycebzwvBBrGodaqVFKU0XvbPrT4nLPE8bM79DIKEq7XljLgvJ
	VBsK/8czdImFF3b+SLnc40XgPPym61HyBtiYxedMjEGKVAaw6p2xU1/oCVCeD3+D/USINnUhXhp
	DryAS6AdUFHGs8iKlTmiHS4lMX/P7xp+mwVPokZCaYYX0EFA1CheI8/P3FdrH3Cs0Yuzf2HEeyN
	Uo2mUDCyu1ld+f1DwCjWtc9sPH/JwzwQVoyuizTzFKdVh2mZ1g5tvpEFLeEghG+KWD75SjJXUpb
	FSE1v5bsHOHxkhvXWyabI3YmcyUjEUPDeqaoKDQPxA5ysehnQ5iCEFdbJGhqy1sVnYBujHBEevG
	9ZCfYCOdE8zmAKEUXUKapu1SX3eYoKuh5DZ39kHCxELLA==
X-Received: by 2002:a05:7300:8cac:b0:387:702a:f166 with SMTP id
 5a478bee46e88-389e3615995mr2985861eec.18.1797004256376; Fri, 11 Dec 2026
 07:50:56 -0800 (PST)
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
 <20261023072559.3204273-5-christian.couder@gmail.com> <axas8IHKLNRK2GjR@pks.im>
In-Reply-To: <axas8IHKLNRK2GjR@pks.im>
From: Christian Couder <christian.couder@gmail.com>
Date: Fri, 11 Dec 2026 16:50:44 +0100
X-Gm-Features: Aa3M54qvurC0bCIdVnTXBe-Vifubaub65rjTY8Udoo3k0tox0GpVpjU28mS7YEw
Message-ID: <CAP8UFD2gTHZFbtrkPeiWG+YgcG7cf=w-_74HN+kbs-gNuWef=A@mail.gmail.com>
Subject: Re: [PATCH v2 04/13] odb: implement interoperability functions
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	"brian m . carlson" <sandals@crustytoothpaste.net>, Elijah Newren <newren@gmail.com>, 
	Jeff King <peff@peff.net>, Johannes Schindelin <Johannes.Schindelin@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:56=E2=80=AFPM Patrick Steinhardt <ps@pks.im> wrote=
:
>
> On Fri, Oct 23, 2026 at 09:25:49AM +0200, Christian Couder wrote:

> > +enum odb_write_oid_map_flags {
> > +     /*
> > +      * Serialize this data to disk instead of persisting it only in m=
emory.
> > +      */
> > +     ODB_WRITE_OID_MAP_WRITE =3D OBJ_MAP_WRITE,
> > +};
>
> Is there a need for remapping this value? In other words, is it possible
> to just have the `enum odb_write_oid_map_flags` and not have the
> `OBJ_MAP_WRITE` definition?

Yes, that's what is done in v3. See my reply to Kaartic about this.

> > diff --git a/odb/source.h b/odb/source.h
> > index 1867347dfc..e1f01359ce 100644
> > --- a/odb/source.h
> > +++ b/odb/source.h
> > @@ -300,6 +300,42 @@ struct odb_source {
> >        */
> >       int (*fsck)(struct odb_source *source,
> >                   struct odb_fsck_options *options);
> > +
> > +     /*
> > +      * This callback is expected to provide the mapping of an object =
from
> > +      * the algorithm specified in src to the algorithm specified in t=
o,
> > +      * leaving the result in dest.  flags is a combination of `enum
> > +      * odb_map_oid_flags` values: with ODB_MAP_OID_RELOAD, the source=
 should
> > +      * reload its mapping data before the lookup, as another process =
may
> > +      * have written new mappings in the meantime.
> > +      *
> > +      * The algo field in src must point to a valid algorithm (specifi=
cally,
> > +      * it must not be zero).  to must likewise point to a valid algor=
ithm;
> > +      * it must be non-NULL.
> > +      *
> > +      * The callback is expected to return 0 on success, -1 if the obj=
ect is
> > +      * not found, and a different negative error code on error.
> > +      */
> > +     int (*map_oid)(struct odb_source *source, const struct object_id =
*src,
> > +                    const struct git_hash_algo *to, struct object_id *=
dest,
> > +                    enum odb_map_oid_flags flags);
> > +
> > +     /*
> > +      * This callback is expected to write a mapping of an object betw=
een oid
> > +      * and compat_oid.  flags is a combination of `enum
> > +      * odb_write_oid_map_flags` values: with ODB_WRITE_OID_MAP_WRITE,=
 the
> > +      * mapping should be persisted to disk; otherwise it may only be =
kept in
> > +      * memory.
> > +      *
> > +      * The algo fields in oid and compat_oid must point to valid algo=
rithms
> > +      * (specifically, they must not be zero).
> > +      *
> > +      * The callback is expected to return 0 on success, and a negativ=
e
> > +      * error code on error.
> > +      */
> > +     int (*write_oid_map)(struct odb_source *source, const struct obje=
ct_id *oid,
> > +                          const struct object_id *compat_oid,
> > +                          enum odb_write_oid_map_flags flags);
> >  };
>
> There's a bit of asymmetry here between these two different functions
> names. Could we maybe call this `write_oid_map()` and `read_oid_map()`
> instead?

Yeah, I have renamed them like that.

> Also, shouldn't this interface also allow for multiple object IDs to be
> written at the same time? I imagine writing those in a loop would be
> quite expensive as we'd have to open at least one file, append to it and
> then flush it to disk. By allowing the ability to batch we could likely
> speed that up quite a bit.

Perhaps, but I think this can be left to a future series. For now I am
not sure it's needed by the rest of brian's work, so I prefer to avoid
implementing features that might not be used.
