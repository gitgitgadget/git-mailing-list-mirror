Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083613;
	b=dhtedhxkBWjWKzdPXXJTa63rYHacfJbdE8I7vAuJDm5aHuTbJwD/siecsR3qnEbrU+OY
	 TLSWaWDuugZ735wjhB0TqXfUh8EZ9prNuDN7u/kIY/2bwLTMVKD0xMaSrl1uVjnCrOq94
	 tvKUCSo4WZxkMSBvJic0JveTI0DMt7GOFCmS17MYq4lqw6wQouF8SN5AN1c6eMhc/sZ2n
	 Zsuqt8SxUZkmSYlL83CTSfifQNFEcc4IBS0Ed17Eu+Swi8/OnUAahLzA+mn3K9HeSnii9
	 Nv2eoaMXg7Sg+h2JpHcVncF45mDWvrtESoSUuNjPeV+Qcah8DjUdZQQaJU/D3SOKhcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=A2nnkhotz530F/qRNdtmg79SEw9Bb5MGzhKR1rsS69c=;
	b=v0qBGUbq5r1A4a6ytZ28knSEIzjESRLr6Ol3fddEQW7gguWDWrbxvOZhAMAB2h52WuCd
	 RDFrqBzEcKeqUjwx3B2HiF/3ReoTKl2uN7sRuGk2y3uOuS5v0YotnKDn7Q67/KYwX8/NJ
	 lsXRhwla0IBR5pQU0CxwzIK/k4DDLHlxY2uYkTmehRBnNhSmriLmDOB2CUTwhENiIQDst
	 ifB39Os/gkf8IiwktI6g2r+PyTQvGGkNQaKhr7FMCnuSe8KAI5rcMhMgx5uo5dBh6Poux
	 hrJlIljYEcnPHGEcQR+3/c/r708M8tkD0ayPoqqaVZBAUI7YfNgu6YmDut+axeTbBWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=Zn0Zgdvi;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B8B606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 03:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=Zn0Zgdvi
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-924848e9a9dso27555626d6.0
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 19:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1798083612; x=1798688412; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A2nnkhotz530F/qRNdtmg79SEw9Bb5MGzhKR1rsS69c=;
        b=Zn0ZgdviczFTmaQyfi8zQvENUghE2tt01qR5ze6vUKkMQwZaAszCo5rUwYzbIJRNOR
         nHRdF8aMCYAa3ew2L5VBcl4F8IvVAfNyiiCrr02bqEN1Cu2YS+gmWRuM3WP8LShtRx41
         IlX+qT1q+wgvuCCiejciVnKlbj8iG0TGW23EY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083612; x=1798688412;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2nnkhotz530F/qRNdtmg79SEw9Bb5MGzhKR1rsS69c=;
        b=TmKPLZ24buk3y1AvxbNmmFwzprmokeqxBLe77DwE+/Z+rRls7yvrDIsVIVOPhdHguB
         W9zyW3tiZ6RQLwMEYYLlPDlN17lVijAC2xUAfGC1WOnaZudgjV/c/BErrP0C8p2KQMx5
         H0KXa8kxwDc29YfGH9CsncFdCuPontGdVXxUUgzDSSMjxCRDw+dra2JM7Rlcijozk8Zw
         ufPopkxuwiNsGJJs1PoBtVFmYY3atg/MjvtO6+LXPwXySHD65x96GrNpovreqC5bstC3
         IdhFH1eZvDdKEQpUc//6ARFK106Ycnes2nFX1ow9Z1d0hC1j7SbosXhw1NDlUwObHn5j
         vT4w==
X-Forwarded-Encrypted: i=1; AL+hErHl/3tOcDeKBPC8V1ZdJcRUwwtWXrHXnEb0G+VAYyzGV+cbho06DconHZoUmvojpK5bxoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSrm9Wn6ARKpBxHtj2y7o0O9Z32uFoV9DTVLuThDB7wsd1gJPD
	ECNX7waVv+fsukHBYCsEYXJRptoEhn1CW6xEZ0lvKWL8/UJwiLltmlvK955sEbYyFg==
X-Gm-Gg: AZFdTZeJXfu8uz7RPabk0QuMhrIQPOdlZDVwahSf8On9EOpB5wsaGgY0nfSdPkumJK6
	J7CT5C2XYtMYEu3AX9fVy+OzX1k3P2C/R92CkxyFDRnY3N6ZmSuUrofzsgZDYGo2ggiGI9g+Lnq
	6be3qLHFxmUTko+mUtD6MCCRAqi4QSYyXpwKknvlhlMr7d8rncT8vltnrHaJZBzr50+gOY6PLKs
	NsYY4yj2Kfd3z4WcdRUBi17cJnEnuDjNPQyF5T9daiJGXrbYWOrCPKDCDJPmI6fu8mTdeqYGP0Y
	QVVvyL5IxXqsWpEkN9QZQ6mkXbybsb7koMgyJ7xJezjz/i21DvE2IZFZ0i3b3zjOjbvyD1bGZi+
	wOKuszbeSxOTXiiaROqmNdOnJCbhnzrnKo+AD/4DuMn9oQeaHkAzfXEAPuQIf7ezuf99D0hkB74
	Z1/qybJfFkRhs4gZTNhno1n0tZ8IRsKusSFecyofYsjjLeXukY9pYJ5Vi22JwqlFWvJeSdxhFlj
	P82XIp+5wxqwqz9Lv30p+HGCGzu8ElaZXyqkAKyqNs7o1m8H05FLA5I0u3NhSEcVaSQsdV9Cx4c
	QJjvaEbv691dMAZpzVqmCOwRHcoa1IpN7NCNLiA=
X-Received: by 2002:a05:6214:1944:b0:926:4f71:9094 with SMTP id 6a1803df08f44-9264f719208mr98587196d6.13.1798083612170;
        Wed, 23 Dec 2026 19:40:12 -0800 (PST)
Received: from localhost ([2603:7083:85f0:25f0::1bb2])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm50645966d6.31.2026.12.23.19.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:40:11 -0800 (PST)
Date: Wed, 23 Dec 2026 22:40:04 -0500
From: Ben Boeckel <ben.boeckel@kitware.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Kristofer Karlsson <krka@spotify.com>, git@vger.kernel.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] describe: count the distance correctly when commit dates
 are skewed
Message-ID: <ayyUFK6f5aEngRnG@rotor.lan>
References: <20261031065525.19883-2-torvalds@kernel.org>
 <auiGP4XhObUzC9vD@pks.im>
 <CAHk-=wijLfduoJyOM+AW6FS6c02cuEFRAuQWLE+uf7SGhj8jXA@mail.gmail.com>
 <aumKXUS7_x0i7ZU1@pks.im>
 <xmqq5wyd4epv.fsf@gitster.g>
 <xmqqo6awzgk2.fsf@gitster.g>
 <CAL71e4MwD+OgY156_3NvO8rSeR-_PyXTfKRSj2KR-3BteBXCOg@mail.gmail.com>
 <xmqqtsk4k6mr.fsf@gitster.g>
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
Content-Disposition: inline
In-Reply-To: <xmqqtsk4k6mr.fsf@gitster.g>
User-Agent: Mutt/2.4.3+94 (92af99c1) (2026-12-18)

On Wed, Dec 23, 2026 at 12:39:24 +0900, Junio C Hamano wrote:
> Kristofer Karlsson <krka@spotify.com> writes:
> 
> > I think this is a bug -- we can't have a git option here...
> >
> >>   test_expect_${outcome} "describe $describe_opts" '
> >> + $env_override \
> >>   git ${indir:+ -C "$indir"} describe $describe_opts >raw &&
> >
> > ... because then this expands to "-c core.commitGraph=false git",
> > which fails with "-c: not found", so describe is never actually
> > run.
> > ...
> > the same as one that gives the wrong answer.  I am experimenting
> > with some type of way to improve that, will send as a separate
> > topic if I get anywhere.
> 
> Did anything happen since this exchange?

I made a related patch for this issue:

    https://lore.kernel.org/git/cover.1797912638.git.ben.boeckel@kitware.com/T/#u

It works for v1 and v2 commit graphs (I suspect this patch under
consideration fails with v1, but have not tested it; the patch series
contains test cases for such).

While kicking a `--keep-committers` bot to the curb is fine, if there
are a series of rapid merges (as there are with our bot which does
backport-merging and then `-s ours` "syncup" merges from older into
newer branches), the dates can be within the 1-second resolution Git
stores. See the rest of the patchset's thread for history (first
reported in Aug 2023).

I can adapt it to handle `--exact` and `--no-exact` if desired.

Thanks,

--Ben
