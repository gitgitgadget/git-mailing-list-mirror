Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003724;
	b=jkb4+axFhj0tyEpHv3V/dvaLd4y7K8dHZQCsRvNpTzDypS5pH/KnlIHDXkUOHaV2bkfZ
	 7QV4bvYUxQ8Jbrh/ROCUzmyUG2/8sje0yeM6NgeGcZTBfNnnnq8l+GFAIbQHZ1CLnpHx1
	 Vh80JjRqnX6/zaKblulGLiGeIB4cqKh3u6KK4X+zVuMjDh/VHX3rNE0dGu8bDO1BfjsSd
	 gYmg+mkgaeU/+BMFS++4yCbxZYyrkZXr9Q5TsideZembaVPdCn1k9n0F2yUAvIOFpiYwC
	 nEQTjkJQba7DRJ4pkAIRB2c+ALfS1GZAxQvJ6926pORoxCZ0vggcZkZWvquG7x/vA4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AaNYQ+BeiqUHrEM9h85NUz6gWiUgWk/tfBAI0+0upMY=;
	b=oazs2yNT1a1bc/SWxOdNwp5djJb27B0KieOetGyK/9nbTBVzcLjzZYh4H+ACoWEoaflk
	 nysEQN1GrA+9XuHVxfnzMJOlrEXZW5UXQpqh3G4Av1IAUY+l+vRh7OLhGUijmHrIZEKNq
	 vN5ilq0RfnUFq0b1nUZZuPDSEwIx14Sykegqb/ZHEVale7dkfUzESe3YeozI6OVcqNp40
	 L4MDjSzczgZ/iBMLsX/A48hxmOuw47Hf5AhRUHutLn0Xo/grWzzqz2ZvIQJO6nmXb7a/W
	 cL09gTkRxRRA7Pt4auPeNIRUIXz1DFqmp/Hutinly1rPt4BlS9IILT/YkyPYEQdUHAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iRgTCJh9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2407F606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2407F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iRgTCJh9
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1091269c88.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003723; cv=none;
        d=google.com; s=arc-20260327;
        b=PllK1XiFFusvAak0KdlHOF5k4iRJbvB6ROrFQwuKi79ZgAVerF8F6WIXA8jgn9yUnk
         MZFnOJFkBph4LbB3rvy1nfa2KliTN/ShI8jCBA81TstyWRMqAZqQ3QPp3ZnVxVXK0R8P
         QGZYNq2jPsl06Kq71qvlbed71CswaUBnTNthKg7OQNdKkS6mcztt7HJEKmuKZW3p85gJ
         0R448qsFpCC0tSaFya0st97zYbrgBIDCdzboKLo9gNNV46CeIp5lFoor8anFPXVAUhTO
         MLL7aE/tICao6+HtbIota7D+O5KQhnHYSOP0LNZxXVWlA+lh1hsF0y7Bb9Ds1mYLajKX
         26tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AaNYQ+BeiqUHrEM9h85NUz6gWiUgWk/tfBAI0+0upMY=;
        fh=yEH4wk8mPbm8ewA15qRpIcdcFQof0QfXnBeB1oM8eKc=;
        b=ZseDv9x2h/4iY6T8U1gpJQxBWjFeGacUD58evBKV4AkUIHkL/TAMJBwuVXxp2g1ErC
         ZpAWbuDyE3yRfoEV5EohWAzfI75DoFH/BS52b20f/1CU9dujMK9m3HOKLGD4KH1jRHSu
         gjiiWWBXMMC/ygpb+piLi80W0bhrWkar7xLYLatMMAxYyAayKTQPzurv2el4c+gT8/1T
         t9s1ahI62Yjddk5xuDX8mSHCRAuzw5oeyACSoYqPNTGFMcLSkKGmbiQ0NSyb+YlYxlu0
         J6e4ZbCutcmt89AylWYszymqN5SAIJZMy8Lpu3Y9+MUyJh+yI1ZnemoAljUzr2ZvbuHh
         Ix0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003723; x=1797608523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AaNYQ+BeiqUHrEM9h85NUz6gWiUgWk/tfBAI0+0upMY=;
        b=iRgTCJh9uxebzjnPMq5LtA/qM6d8VM0Trzpb+5Su7Q/3gMRBComuaDQkQAKVWCbOMo
         4/xcNi+hEX5j9I9u+y94cAiTCdARqaoeD3lybBf2VPmKMcK+CVdBDYrx7msdbjPZt+3z
         Cn5GTuq+wHCKvOHATswEgIuLCUb+W6Ad5cY9jnC5PB357da8Z40oYjVQGuPdcIJtrfwB
         FuWfXYuriM4yMP2n4An0Jj3kyxqlrO6VBLCBuXXfVJstHaPkCEVQomfbYiXswPFn95GC
         nh/LI2LeNatR6buu1L8gmC0wivlYzjf+L4ATJQq9xRBDkenZ8D45beFTPdu6MVWoW2wI
         hMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003723; x=1797608523;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AaNYQ+BeiqUHrEM9h85NUz6gWiUgWk/tfBAI0+0upMY=;
        b=jzQcliAJVJLP+FSN1rb1hfpRWyny+pmxwQ9sanARxwe//jHXdwmvaenPXC1dW9pDlZ
         Auy703VQgtI9c6yjHfROx0l5c5MKKKzSTwPqm5Xnmzdnsrc4+NomI9NBFBgCp0LXzHTi
         ds85MxCZMMoM50Sn4qQaXCbIpU33LObkPXNQmQp/e3XIooecl3YDrZEYQQty9O6QA6Aj
         ykdlYQ7xQ+9szf6eOmJn28u0rnR0MjtmKx3eMV2yrPPM3vxoubr1/B3nG2OHeVEvkomx
         54rQAB/iR/S9ZPAqWFCfgfpjP5sQenT9YkBG7LVIsHiuQ90mOyYqJYZrwae4bvCIOPbP
         1vwQ==
X-Gm-Message-State: APuU4Z+GC1ZhYanZ4IMML+7wl0UppFSfHNG4gkOxG0K1k0ZuaCD9+3xG
	QCe14SO6lU3SaznYJTGEUv1jo3T0FiR+Vmfj4wSpGeLgpiKMQKSthmlPho7/Dfq0YqSVjrR3Cos
	9yuY3E6zZoR2pk/dvoPpWF6BN33TPuPo=
X-Gm-Gg: AZFdTZdIUooZLxhhAlq2AiUAIvYzgbOsxsdtGxBgtzE8oaWBsEwfcN8X5MkT5IXkAT3
	W0hf3bfmP6ujp+XWnxhfJbwr4qj6dtXN0QmTXeYJd5/NsMUnxFm70BI1qvEV2WXzpXKGgIcLcBL
	ehsaXhfixBAsT+VLtSedAoDIXzY3R6j/TC28NkhYoS0Pb3m1gLN+1KrKN20WS2akqgWs5EOFYHJ
	DA+e5qkrlAMM3oNoxCXQFz9U/S3PemHzBqpGd9awtEwwrr1Jxfs2jF9P2I7i9RRZjtwyeufNp0e
	uFCsmjueS0VWrjxDUuU+faspfkKLcN8tl/xsW1uJUwNDBJk9pktB1WzGyo3ZaggoVZfNR5+G8xq
	WC+DTfRmIukk+GVKgeS3wXQxx7Qy7Ht617bGfoAxLlxW5vDJFCedqugJYegVE22SNfvgZNOjcbD
	YcbFqP1wcmFFNh4f18DeOFZDx7oGKH+F0o3O+Bd3a42F5dk8enHLHAtPU/AdyFzTBArYAgkLseL
	YUofFRjE1DKp29aakwweZSH
X-Received: by 2002:a05:7022:3d0c:b0:1b5:3490:d715 with SMTP id
 a92af1059eb24-1b614f1da2amr2862280c88.34.1797003722958; Fri, 11 Dec 2026
 07:42:02 -0800 (PST)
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
 <20261023072559.3204273-5-christian.couder@gmail.com> <178121e9-dd6a-4193-9f3b-d81754a6d448@gmail.com>
In-Reply-To: <178121e9-dd6a-4193-9f3b-d81754a6d448@gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Fri, 11 Dec 2026 16:41:49 +0100
X-Gm-Features: Aa3M54paQyKMdKHmomKEGidbQJZKql1X-mlYoNDEgcu9oO1USiR7hmRwzwgx9SI
Message-ID: <CAP8UFD2QqedmXaDLRVwdB++o5puyYX7GTdo4jj0GqChwnj9gqg@mail.gmail.com>
Subject: Re: [PATCH v2 04/13] odb: implement interoperability functions
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	"brian m . carlson" <sandals@crustytoothpaste.net>, Patrick Steinhardt <ps@pks.im>, 
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>, 
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:30=E2=80=AFPM Kaartic Sivaraam
<kaartic.sivaraam@gmail.com> wrote:

> On 10/23/26 12:55, Christian Couder wrote:
>  >
> > diff --git a/odb.h b/odb.h
> > index 0ccc47ee73..70af2c7c78 100644
> > --- a/odb.h
> > +++ b/odb.h
> > @@ -2,6 +2,7 @@
> >   #define ODB_H
> >
> >   #include "hashmap.h"
> > +#include "loose.h"
>
> This looks weird. I suppose this is creating a dependency on the
> specific loose backend just to pull in the value of OBJ_MAP_WRITE. It
> doesn't seem sensible to me.

You are right, this was not needed, and has been removed from v3.

> > +enum odb_write_oid_map_flags {
> > +     /*
> > +      * Serialize this data to disk instead of persisting it only in m=
emory.
> > +      */
> > +     ODB_WRITE_OID_MAP_WRITE =3D OBJ_MAP_WRITE,
> > +};
> > +
>
> Could we turn this into something like:
>
>    ODB_WRITE_OID_MAP_WRITE =3D (1 << 0).
>
> ... and make loose backend derive its value from this one as it needs?

Yeah, that's better. In v3, ODB_WRITE_OID_MAP_WRITE is defined as (1
<< 0), and "odb.h" doesn't #include "loose.h" anymore.

It actually went a bit further, as OBJ_MAP_WRITE doesn't exist anymore
in v3. v2's "loose: add a flag to control whether we write mapped
OIDs" patch has been dropped, and the code adding a mapping to a loose
source has been moved into a new static loose_add_oid_map() function
in "odb/source-loose.c". That function directly takes an `enum
odb_write_oid_map_flags flags` argument, so there is nothing left to
derive in the loose backend.

See patch 6/10 in v3:

https://lore.kernel.org/git/20261211145301.1583113-18-christian.couder@gmai=
l.com/

Thanks.

> > diff --git a/odb/source-files.c b/odb/source-files.c
> > index 455f409db0..4f4f7f1f87 100644
> > --- a/odb/source-files.c
> > +++ b/odb/source-files.c
> > @@ -6,6 +6,7 @@
> >   #include "gettext.h"
> >   #include "hex.h"
> >   #include "lockfile.h"
> > +#include "loose.h"
>
> I guess this is not necessary actually. Can we drop it?

Yeah, this was not necessary and has been dropped.

> >   #include "object-file.h"
> >   #include "odb.h"
> >   #include "odb/source.h"
> > @@ -1234,6 +1235,41 @@ struct odb_files_dir *odb_source_files_find_dir(=
struct object_database *odb, con
> >       return dir;
> >   }
> >
> > +static int odb_source_files_map_oid(struct odb_source *source,
> > +                                 const struct object_id *src,
> > +                                 const struct git_hash_algo *to,
> > +                                 struct object_id *dest,
> > +                                 enum odb_map_oid_flags flags)
> > +{
> > +     struct odb_source_files *files =3D odb_source_files_downcast(sour=
ce);
> > +
> > +     for (struct odb_files_dir *dir =3D files->dirs; dir; dir =3D dir-=
>next) {
> > +             int ret;
> > +
> > +             ret =3D odb_source_map_oid(&dir->loose->base, src, to, de=
st, flags);
> > +             if (ret !=3D -1)
> > +                     return ret;
> > +             ret =3D odb_source_map_oid(&dir->packed->base, src, to, d=
est, flags);
> > +             if (ret !=3D -1)
> > +                     return ret;
> > +             ret =3D odb_source_map_oid(&dir->loose->base, src, to, de=
st,
> > +                                      flags | ODB_MAP_OID_RELOAD);
>
> This reloading the map per directory seems like a change in behaviour
> when we take the next patch into account. Previously, we reloaded after
> looking up every directory once. Is this change intentional?
>
> Also, there's another problem. If the caller passes ODB_MAP_OID_RELOAD
> themsevles, the first loose lookup reloads, and then the third reloads
> again.

This has been changed to first look up in all directories, and only
then reload the loose maps. Thanks.

By the way, I have started working on a separate series to standardize
the different pieces of code that do such lookups and reloads. I hope
to send it soon after this series is merged.

> > +             if (ret !=3D -1)
> > +                     return ret;
> > +     }
> > +
> > +     return -1;
> > +}
> > +
> > +static inline int odb_source_files_write_oid_map(struct odb_source *so=
urce,
> > +                                              const struct object_id *=
oid,
> > +                                              const struct object_id *=
compat_oid,
> > +                                              enum odb_write_oid_map_f=
lags flags)
> > +{
>
> Nit: static inline does nothing on a function whose only use is having
> its address stored in a vtable. That applies to the files, loose and
> packed write callbacks. The map callbacks right next to them are plain
> static, so make these match.

Right, `inline` has been removed in v3 for such functions.

> > diff --git a/odb/source-packed.c b/odb/source-packed.c
> > index 2226fbd313..ee1edfdb2b 100644
> > --- a/odb/source-packed.c
> > +++ b/odb/source-packed.c
> > @@ -863,6 +863,23 @@ static void odb_source_packed_close(struct odb_sou=
rce *source)
> >       packed->midx =3D NULL;
> >   }
> >
> > +static int odb_source_packed_map_oid(struct odb_source *source UNUSED,
> > +                                  const struct object_id *src UNUSED,
> > +                                  const struct git_hash_algo *to UNUSE=
D,
> > +                                  struct object_id *dest UNUSED,
> > +                                  enum odb_map_oid_flags flags UNUSED)
> > +{
> > +     return -1;
> > +}
> > +
> > +static inline int odb_source_packed_write_oid_map(struct odb_source *s=
ource UNUSED,
> > +                                               const struct object_id =
*oid UNUSED,
> > +                                               const struct object_id =
*compat_oid UNUSED,
> > +                                               enum odb_write_oid_map_=
flags flags UNUSED)
> > +{
> > +     return -1;
>
> The commit message says packed sources "don't write any information",
> meaning the write is deliberately a no-op. Returning -1 means "error" by
> the contract in odb/source.h. Nothing reaches it today, because the
> files backend only writes to the loose source. Still, it should either
> return 0 or carry a BUG()/comment saying it must not be called.

This has been changed to something like:

return error(_(...));

to match what the other unsupported write callbacks do.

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
>
> Nit: algo is an index, not a pointer. "must be set to a valid algorithm"
> would be accurate.

This has been improved in v3.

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
>  > [ ... snip ... ]
>  >
> > +static inline int odb_source_map_oid(struct odb_source *source,
> > +                                 const struct object_id *src,
> > +                                 const struct git_hash_algo *to,
> > +                                 struct object_id *dest,
> > +                                 int flags)> +
> > ...
> > +static inline int odb_source_write_oid_map(struct odb_source *source,
> > +                                        const struct object_id *oid,
> > +                                        const struct object_id *compat=
_oid,
> > +                                        int flags)
>
> Nit: both new wrappers in odb/source.h take int flags. The callbacks
> they call take the enum, and so does every other wrapper in that file,
> like count_objects and write_object. Use the enum types here too.

Yeah, enum types are used in v3. Thanks.
