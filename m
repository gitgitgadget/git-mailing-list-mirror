Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483171;
	b=FIPRQjQ1ereYIOeAOo5IJ+k38t64GiMw4L5qJI8cU+ZCsbWjD8Q9bF5Wn7nb9RWjQjy2
	 P2Kg+LwHtvlgWCoG3q4uaSAVX2zXt0skoUsg+Ik4vASti/1auTBgzmR9frnf3l0V9J36E
	 oUfaZBzrcqK/j7LzIcCTwFbbJaybMWSJbyHEQOHxY9CNxa+w8PjpMYYbsPDTSwunSPIbz
	 nmT6wwR152I5rfEdKvhB1EMkqzl3pxhXypSfHXIbgfxYpcs/T7L2+lCJSVMfwc/q/P2K6
	 DdXhBMaoTT9AHZwfC2z2pvvkrTCMExCeN7VSr3nveRWmtKw5L1U6ekrhZ8Uh1A6PJLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483171;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=dSKW6qbvze6olu/6Y9A3S3eFDQFi0xPj0BDY+oPJ8Sk=;
	b=TwGY520Lx8ev05bA5T+by77REI8hX/rdcLrkuGyALq2eAVfZzz7BDUeKtqZF5btMFL+K
	 GapYH3O6CtVb/VmUXXWKCuP9q5dNvyp3UBmumfglIEnjGJ8SmVHFiKsZP36sC41yI4msp
	 ti2xhHhgfOqY7+NR/7DpBnuLcknsz+POH1ZpaYHhUlrxDV/ijuiMBJxaq5z6tIvCkK+kf
	 luWPcxU9WSqd2LNYfB49DKc/sKn3asOSvOg0SJ8XtVUhQ1bC9TFe81NKdeVEAVD3uQdM9
	 ZMBcd6hRuOrJTtj0Lwc4iJmkcf6V0AqlRJVspYuKuZPP18N/i5JdQFz71unfyh8E5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=dvTnOus4;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF43606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 15:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF43606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=dvTnOus4
DKIM2-Signature:  i=1; m=1; t=1796483168;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:h+1vqfW1h0HKy0cYIgwusbsi/6jk
   SoOI5Tn6vlJba/6lCtWtKg66JNdYxSsq73a6GklGtzJ5nCPG0EZOzL7Cz867gYOZxDuRPAJK/TN
   MkUiPQqUQDpK6bbMS+GodVMe0QfWtaxEjSpN2HLBGC3SAiKDWCTL9RhZsZu+g11EXslwbEYqzI/
   7jj16BRvEpIIvVJkJ0YLuq+hkDxH5yRkX9VRC1OltxU4FVL6onR63tDqWyQfNbKr4+9HF7j2x/g
   xwhCOFNprdnL/52M1csEeA7DXFS8E17+Ju7IVZVbjkfaC5VTFfELZ///BT3GnYJUkoOGG4DByx0
   CEPM1NU4PGatUg==;
Message-Instance:  m=1;
 h=sha256:
   xZPqFiGfaoNw0hf+LsCYgJo1Pzh+EBtg8CGXRWtMZA8=:
   SnBAYzub6wbG62rosg+bedQO5JdP0+gf5t5N38ars0c=,
  sha512:
   UNm4gh1wHey3pB05aghl0UP/c4V0lx0erzk8WFnGKVuAFnIcwDIhqECV3cohfvXpuPGdsPpHVsZ5iXn5JIO/Vw==:
   nXJLTm/38pWM03nLdkZFIOUZPvHOccnRNTbizxJ6B2vt1J/RLmM3Zkmhf+hqu1FxR5buLJq9Y+bzjdDhX2PbUA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796483160; x=1797087960;
	i=johannes.schindelin@gmx.de;
	bh=dSKW6qbvze6olu/6Y9A3S3eFDQFi0xPj0BDY+oPJ8Sk=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=dvTnOus4I/tC6PpyiRLo3ZKQus/ZbaybjqnCgIgGWSuLYt3yV/AwF9ssv86RYEr/
	 5i6XmpXIyVLm77tw6hQyit5GfEpcbu0Vx8vXDouzNXvpB5C5M+8Dv/+HleDhvJanh
	 FaV7DHWRwaVNejvTgsw0N2H78dXYIWMJlCQjHcNLWZpVfENUCs3XoIbJg8Lv/vVeL
	 UQrutf8eZpBGlXPK6qlfjnOyx54vCJux9bfy4GwKIxNnKGs26pJtRlAVB6t0yb21u
	 VIv9UXGOkmFtU5D2QW2w6C9zHqldiUPFKLSltJ75hRVRLR8zyefH2kFVrlbE/xTTt
	 O6L0e6y4RQEN6rle0g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N5VHM-1yXzL019vG-00xKWm; Sat, 05
 Dec 2026 16:06:00 +0100
Date: Sat, 5 Dec 2026 16:05:59 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Junio C Hamano <gitster@pobox.com>
cc: Johannes Schindelin via GitGitGadget <gitgitgadget@gmail.com>, 
    git@vger.kernel.org, Phillip Wood <phillip.wood123@gmail.com>, 
    Patrick Steinhardt <ps@pks.im>, Harald Nordgren <haraldnordgren@gmail.com>, 
    Simon Richter <Simon.Richter@hogyros.de>, 
    Aniket Gupta <aniketgupta3001@gmail.com>
Subject: Re: [PATCH v4 5/5] date: avoid overflow in approxidate relative-time
 multiplication
In-Reply-To: <xmqq8q24nvez.fsf@gitster.g>
Message-ID: <b26ff80b-539c-9db7-7c72-9434ac7f364a@gmx.de>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com> <pull.2253.v4.git.1796394942.gitgitgadget@gmail.com> <cb693161ca138d0d50cbb2e4f816fb985af2409e.1796394942.git.gitgitgadget@gmail.com> <xmqq8q24nvez.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Provags-ID: V03:K1:9XzT5Cg9P96XYdT0br16DLN6Hb9Au8CSEUBoirNYiDVC6MR2HRJ
 ZHSbQ2CmFiXxzYG2y/7POoDsji9zJ5tXNmTWcbs5qaCePfcuw3NKMYIcYApcO+xFGOYwPF2
 r7xyQAz5rsMV3BMjYxZocu1aiMOcaeJT0dw84w8+efshmwJogOTdeCg8o4o6K7FW8gqkN4t
 PiceHZ3EyHRylrUfJf/nA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:kYj814o1fVY=;uCwiIyMk5ynxYUQtinRGdcnmiC1
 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
 c9LJfho0iGoKDg7
Content-Transfer-Encoding: quoted-printable

Hi Junio,

On Sat, 5 Dec 2026, Junio C Hamano wrote:

> "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes:
>=20
> > @@ -1318,15 +1325,27 @@ static const char *approxidate_alpha(const cha=
r *date, struct tm *tm, struct tm
> >  	for (i =3D 0; i < 7; i++) {
> >  		int match =3D match_string(date, weekday_names[i]);
> >  		if (match >=3D 3) {
> > -			int diff, n =3D *num -1;
> > +			int diff;
> > +			uintmax_t n =3D *num -1;
> >  			*num =3D 0;
> > =20
> >  			diff =3D tm->tm_wday - i;
> >  			if (diff <=3D 0)
> >  				n++;
> > -			diff +=3D 7*n;
> > =20
> > -			update_tm(tm, now, diff * 24 * 60 * 60);
> > +			if (unsigned_mult_overflows(7, n))
> > +				return NULL;
> > +			n *=3D 7;
> > +
> > +			if (n > INT_MAX - diff)
> > +				return NULL;
> > +			diff +=3D n;
> > +
> > +			if (diff > INT_MAX / (24 * 60 * 60) ||
> > +			    diff < INT_MIN / (24 * 60 * 60))
> > +				return NULL;
> > +
> > +			update_tm(tm, now, (time_t)(diff * 24 * 60 * 60));
>=20
> The typelen loop and approxidate_digit() changes above look solid.
>=20
> the new overflow guards in the weekday branch introduce both undefined
> behavior on ordinary inputs and a bypass on large counts, though.
>=20
> First, unsigned_mult_overflows(a, b) requires matching unsigned types
> for both arguments, because maximum_unsigned_value_of_type(a) derives
> its bit width from 'a'.  Passing signed int '7' as the first argument
> makes the macro check against UINT_MAX (4294967295) instead of
> UINTMAX_MAX.
>=20
> Second, and worse, diff is tm->tm_wday - i, which is negative whenever
> tm->tm_wday < i (for example, on Sunday with "last Friday", diff is -5).
> Evaluating INT_MAX - diff in signed int arithmetic when diff is negative
> overflows int, triggering undefined behavior even on existing tests such
> as "last Friday at noon" in t0006-date.sh.
>=20
> Under two's complement wraparound on 32-bit int, those two issues also
> let an oversized weekday multiplier slip past every check.  For
> example, with GIT_TEST_DATE_NOW=3D1251660000 (Sunday 2009-08-30 UTC) and
> "1 second 613566756 Friday" ("1 second " keeps parse_date_basic() from
> treating the bare number as an epoch timestamp):
>=20
>   - approxidate_digit() accepts 613566756 <=3D INT_MAX.
>=20
>   - n becomes 613566755, diff =3D 0 - 5 =3D -5 <=3D 0 increments n to
>     613566756.
>=20
>   - unsigned_mult_overflows(7, n) checks 613566756 > UINT_MAX / 7
>     (613566756), which is false, and n becomes 4294967292ULL.
>=20
>   - INT_MAX - (-5) wraps to -2147483644, which converts to uintmax_t
>     18446744071562067972ULL, so n > INT_MAX - diff is false.
>=20
>   - diff +=3D n yields -5 + 4294967292ULL =3D 4294967287ULL, narrowing t=
o
>     int -9.
>=20
>   - -9 is within [INT_MIN / 86400, INT_MAX / 86400], so update_tm()
>     runs with -9 days instead of returning NULL.
>=20
> Since diff is in [-6, 6] and diff <=3D 0 increments n (keeping the final
> day offset positive whenever tm->tm_wday is in [0, 6]), we can avoid
> mixing signed and unsigned overflow arithmetic altogether by checking th=
e
> bound before multiplying, something like:
>=20
>     int diff =3D tm->tm_wday - i;
>     int max_days =3D INT_MAX / (24 * 60 * 60);
>     uintmax_t n =3D *num - 1;
>     *num =3D 0;
>=20
>     if (diff <=3D 0)
>             n++;
>     if (n > (uintmax_t)(max_days - diff) / 7)
>             return NULL;
>     diff +=3D 7 * n;
>     update_tm(tm, now, (time_t)(diff * 24 * 60 * 60));
>=20
> Because max_days is 24855 and diff is in [-6, 6], max_days - diff is
> always in [24849, 24861] with no signed overflow, and any n that passes
> keeps diff + 7 * n within [-6, max_days] so diff * 24 * 60 * 60 cannot
> overflow int.  Alternatively, we can compute seconds in uintmax_t using
> (uintmax_t)7 and check date_overflows(seconds), just like the typelen
> loop.

My apologies, I should have thought about the edge cases better, and
simplify the logic. The most crucial part I had originally missed is that
`*num` can only be positive, which allows `n` not to change type away from
`int`. v5 has that simpler logic.

Thanks,
Johannes
