Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004592;
	b=N2vhlFwTO9UI0c5ptn1I56Ucplbmhhm994LeciXge7MUlMYCC5apL+11mqOzhDFcH2fi
	 1+PBG7D9RFmbJyTpdFque3Gc/V6A6ITA6czzAd9mAlXjRxOxckHXpA8sIyR4xhMo337xt
	 XLlLYhOICdDtS0eheJqpSJf8vAT6Kv7W9dNDYgfaLeC7Amod6rsc2NsXCid7vLIvzR0M+
	 j9sse86F1IevignnJkxir72W1PBW1foGKJJI26GQtttPvQrdZbAAdPcKK64PYaqpp+iDI
	 LCd9HYoGvy1Q0fg4hgl+0uTDpPtP67uq/d4Srk/POcuqcSJ314N+9EZZXrUacl8rkAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZfDkot/dU2G8nxmauCjjUBczc1IFYgS9NuAZDcuaVIY=;
	b=HemO65VlNpGoDEHyY2yU+l0UIZssFDNkpXW92jaJoL4b9vx4tNx7Zw3uW4qoyuerWYaU
	 VOex38MV55QhSwLpt1awJLU0YM5Eswi2UTdTIDVBXEM8fmkzUwvSAYk9XCb81KkH5v9XQ
	 A6S7DqrfgFPeEK1J5phq+ZFgRoid5vwGKK9v1oUDMuFtvxdvHHCa3EAVxcKo3j8iB2vyw
	 5UbTQgXZQ5xE8rVplE+r6YLfPwVJX37o8h/Ksm1Tlae74tbmztqEukXRNRxVr3kpzelYg
	 poZYX5fEdW+ggxtYLyjMdAfaD0gYpRYK+PKp2JgGiUfejEawJttPxaXW7HQEB1EqG2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y8/GZviJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4650E606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4650E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8/GZviJ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1385169c88.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:56:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004591; cv=none;
        d=google.com; s=arc-20260327;
        b=LVo7PJGCrsZhIDlaM3EfS4n6mtoyZrzyswvvpnMWZpLgEFPCzdYr3I+QS4HDH3zc5C
         a4VVw4qLPw3nyKLeGo5gB5kPW4EMJx0cHdkQhLlGydL7ivzfmj4GvO0v+CL2sKDEzL1s
         Lfp9c1QFZlRvZAwMUrBSBUolnThgfms2/IeoDIZizKWnEwG+pKtCeSjwBTK2nuMiegHp
         a574W0tVZunbVa+gfsgsLdslYAqeBiFtX87cKyr2nwS2rqJPpZcR8eET7uou7eG8HoyN
         VTT0IrIiMVapSNboYaezmDraTV6gMukNYmyVwuQWCPvoAfNyMXZhQAIlajm+OYZrO0i2
         tz5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZfDkot/dU2G8nxmauCjjUBczc1IFYgS9NuAZDcuaVIY=;
        fh=yEH4wk8mPbm8ewA15qRpIcdcFQof0QfXnBeB1oM8eKc=;
        b=D5hemkNahgE87aqcmSvu7UND+/E2cy1PHtcnjnO3Nnomfq0ow1t7E3QfOmkUKFGjzg
         lI162mqya3IrHPExxhRFT+Uqi1wlpXJS1Zr5zsaA3fVBkm8YE4NzHfac8NdFCT4lO59L
         oxJyGB09D8ohglol0+0jGkaVV8XHIdFKDQWI2Yyr0WJXyKt0k06grZ08xWDcogpNpqI7
         V6iThdUKM2aIE65S8H3F4vMDjpZsONaFx5xnKLNU63gMrRP20Zxy4jjmktGE0oVQqZQZ
         FtimBbd1wh0HOwHtcceHa97bO8XldvVgfpwsDOfq4ezIEyp5Nhe9QATR+n+rLK+arFAB
         epMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004591; x=1797609391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZfDkot/dU2G8nxmauCjjUBczc1IFYgS9NuAZDcuaVIY=;
        b=y8/GZviJbS5ic/60DA9uo6fYndMju9bWfuU68J/WUzo0ye/PphVSOecj1tZ3zDsRCM
         lCmZcmHq4hpfbB2ig38U68FL8jdDSeu26I50oaoYL6y6MpYM0SyuY+8grRY54IwxrlhG
         i3EVstiXchfYuN0Az8BWcz8zvpffp9pJ0X7wZeuwXwXl+lYLnj+1vSQrUAvoQVXjwTVL
         ItvlV1UDe9f91Skpn1zPagc7rtgZkmDWm3qmIw4jvtsqyhrIqJIZlAlRUWi8m0kiqV/c
         CsbGrVC7Yn3c9or4ONxyMr25vsHR+XRLV1Bqe95h+mJBvf7nsiYw+GO/Z3C48BeHyBbm
         vd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004591; x=1797609391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfDkot/dU2G8nxmauCjjUBczc1IFYgS9NuAZDcuaVIY=;
        b=RSd9/uZFFGFKIocJoS4Mkt5IWFJlD6TyZeT5vNQupcdrPOfINxn/+SbwC6+l0z7085
         x7q/EUTL0PVnJuKt6j/VkPM2tOhLZ57Ls5L08oKB6s6PiXKbOJVbuX/56CnLgvf/QRKC
         VZ5xlhO7os612OnJJxnWfxMffTDhIy00ne4ZthFG9sNFVRdf9DGpvye7deLlPjJbLS38
         VLfDrYaP7tbtCPue1i1trbHvITxfb1L+oB7uFtw3BuiFwUZdm18uicE6GyzjSOSJpray
         +HYkpPJ0a3KBU/3p42EzRIeD3oG7uEqtMeLfyLqvFimlvBhtVvKTgvvFawyvhZ7JySW/
         pqkw==
X-Gm-Message-State: APuU4Z+bkb5+bikK6H9dYtA6D1Qqe1DjIvnooOekJCZUbaZdKvtmrTS5
	9gR+Ywcag4ql6D0KKnmPBKFu9QV+rLF09OUuylbGCKl6zjHIYnvgcxZeSz/nTEKVTqAzgV2ur31
	l/YUErndTq15E0sPw01POGIqCUD7q/Uo=
X-Gm-Gg: AZFdTZde9yMcWRZuA1LhKvghKLtJjS7rEryo0JccXkctZFJCu4luGOQz+OK1/K0iqv8
	nt2ZFaz2Zu7F2ocu1wJfQHZW6MSDR1oPMpoIYIz4/yj4TsQ3vlQfPKojugDxr+g9I4+CSVObLk+
	VgIrVtfUUpDMBqKbn9e+KgkuMoLGFCx0KsWE0A0BLGtZP8k7xGtAr69CaB9P+yO/yaLGzt+Kpem
	JKZLJ4yYBm8TIB6S5XaDq6ycZNDEiBiZLEwk2aIsiN8c3FO7R9shk90tTu0tqayNG0Mizhs0gon
	dEPmnUJLEIlZXqVRxaIiy8gSJsrAUYKYCMTvoq/ibN56CrgY+/CloyFKVDmkQwxnm3WlMOQHdIl
	b/HPPqNQpwX/0djE56HpA6jxBp8yTiJVSrRwcB0jQLRDKNHm3dkCMxVSCOixf93ASO3j9juQkNV
	9XrX3hxENb5c711lRC3GPXkrTp11GOIsMuBuhyQe1LElmh2cmHqSORX97e5AsQ3EHcdHrr14o70
	Lhgu+qmt71IV/iEf0CO1q41
X-Received: by 2002:a05:7022:1716:b0:1b5:c1f1:ddd5 with SMTP id
 a92af1059eb24-1b614d77175mr2584098c88.12.1797004591302; Fri, 11 Dec 2026
 07:56:31 -0800 (PST)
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
 <20261023072559.3204273-6-christian.couder@gmail.com> <aaee3092-c549-4ff0-af98-36b59ff898c5@gmail.com>
In-Reply-To: <aaee3092-c549-4ff0-af98-36b59ff898c5@gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Fri, 11 Dec 2026 16:56:18 +0100
X-Gm-Features: Aa3M54oNuN73LZ4KGtgqllzWFVnw5-sRtrGya15qEBsLGZ0jWa-ujom3_2_vnjQ
Message-ID: <CAP8UFD3YQZu43Ey41wXkAfon8LXRREKqhtcPAgstrJYPAtx8-A@mail.gmail.com>
Subject: Re: [PATCH v2 05/13] object-file-convert: implement mapping in terms
 of object DB
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	"brian m . carlson" <sandals@crustytoothpaste.net>, Patrick Steinhardt <ps@pks.im>, 
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>, 
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:37=E2=80=AFPM Kaartic Sivaraam
<kaartic.sivaraam@gmail.com> wrote:
>
> On 10/23/26 12:55, Christian Couder wrote:
> > From: "brian m. carlson" <sandals@crustytoothpaste.net>
> >
> > Now that we have odb_map_oid, let's implement repo_oid_to_algop in term=
s
> > of it.  We still need the latter because it does some cleanup that need=
s
>
> May be s/latter/repo_oid_to_algop/ for the sake of clarity?

Yeah, "repo_oid_to_algop()" is used in v3 instead. (Parentheses have
also been added after function names.)

> > diff --git a/object-file-convert.c b/object-file-convert.c
> > index 63ee18630b..90a75a6c21 100644
> > --- a/object-file-convert.c
> > +++ b/object-file-convert.c
> > @@ -7,6 +7,7 @@
> >   #include "repository.h"
> >   #include "hash.h"
> >   #include "object.h"
> > +#include "odb.h"
> >   #include "loose.h"
> >   #include "commit.h"
> >   #include "gpg-interface.h"
> > @@ -35,18 +36,7 @@ int repo_oid_to_algop(struct repository *repo, const=
 struct object_id *srcoid,
> >                       oidcpy(dest, src);
> >               return 0;
> >       }
> > -     if (repo_loose_object_map_oid(repo, src, to, dest)) {
> > -             /*
> > -              * We may have loaded the object map at repo initializati=
on but
> > -              * another process (perhaps upstream of a pipe from us) m=
ay have
> > -              * written a new object into the map.  If the object is m=
issing,
> > -              * let's reload the map to see if the object has appeared=
.
> > -              */
> > -             repo_read_loose_object_map(repo);
> > -             if (repo_loose_object_map_oid(repo, src, to, dest))
> > -                     return -1;
> > -     }
> > -     return 0;
> > +     return odb_map_oid(repo->objects, src, to, dest, 0 );
> >   }
>
> I guess repo_loose_object_map_oid and repo_read_loose_object_map are
> dead after this patch. Shall we remove them?

Right. I have added patch 8/10 to remove them in v3.

Thanks.
