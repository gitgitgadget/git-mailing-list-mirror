Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640182;
	b=rSpVOe6b8gRdKsgykWwBGSaortPlBFMZNZR3WBVEa+JEuc1V1OkZOUXEn2gtS9fTE8eE
	 Wx5ZNIynyKWj/djcLsu6qhrzvaAqfeteiluYDRwuDTsiEFBJlplp5waASaNl2RvEts62V
	 K8tO9DY4q5uuZdpe9nCg7/sCRUTm2Ye76AM94d7nJ+oF33YBgyz5tSv5fcQyuBj32AcCt
	 TDCem22IaRBo++jL04Fg6ENoPqy/DWg3jEC7q9ltcPZvlsJ15mEZe0zn265vu3WHtR5Q2
	 dRk2nBdgSifl/IfcAwZVbz52u71L00wClnEYAlIMBMyKnZ8nXDgx9Xyan7CzUVQ2f9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=PQiZo8BgWjopf/XBwJ//KdpWfjAwmlKzAjZfT56iXiQ=;
	b=U9JXF7tTwind1LF2vsYj1L2cbX7dYQkgxtkkvwj4pWBn6vCt073DQkCMUXvEZI4XjPVt
	 yciXqbWy3e4HdwmMIaDgxNjYB3dBjdgqpgbc0aId+Zh6eSky8DsS6lIisC5W5ZPqQcfc+
	 eRjpLFm/6j5H4dD6fB9K2fm8m2Z1SRy05qHF25yXI1+xYXcJrzS1sVeY0aCx50cdqdjbx
	 N42VgUum2Qf/iXDscyvbm7A8hTF+Y7lmnvKwRyQe/dg5HQV2vH38J0RQcFRdpvl8qRugv
	 tKg4eZ2JRwB2UQ8KhftHvJlkzhKdbpxUSs/HjoG61msEPgNnN/5fCASZhcEEytTwniA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OEbrFOX;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89ED1606A69C
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 14:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89ED1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OEbrFOX
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b90daf44d5so68377257b3.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 06:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640181; x=1799244981; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQiZo8BgWjopf/XBwJ//KdpWfjAwmlKzAjZfT56iXiQ=;
        b=0OEbrFOXCWn46rKXfp5LWe55FGwWb5bhobu5cfBQlsdOlvcPFD8FTQWEYHuzgHG5TB
         vEf6nT95wXRCbIDeH1HeVS02BxsUimZtyGUjXP+PFG39u5Easf9pNZdeJsZnjTvDdjH9
         lfUqDDRoa6P8fx6atwa+mQvQdeOgtwBgVii7Wx2cOAcjsjM2VLtl4U13DHeP7JarSgmy
         6EQwY41O2nKSVswp0Q5EeNAVq0wPjx6WvNRc51pZ31Sj9uk4Fkw+pHRL5cT8qUieFsmB
         nVOu+OnIXwQDEGuzxHJ6fnzYuyLgPG21g+DJ95Pmhoe395iYU9Z9YWOW6pl8TMeytA+o
         vF+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640181; x=1799244981;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PQiZo8BgWjopf/XBwJ//KdpWfjAwmlKzAjZfT56iXiQ=;
        b=dAHwgFfwg7Jm79STSRIjCJ8t3m0RkU0Lu8gQZTldLYVAKpBUovPXOHbIU3WJKEdZ85
         LfBDWszGJNCJJJvF5CEjAVaa0c00J9kIML5ngdQUPeD6zJDKq2/7Qqs35N9AMbdSoVaO
         LA4/Ee6KzDK8MFl3drPl3ElVaUONz0IwYOnPadkuUmXKXB8H/4TvelhX5W+jr5jVYtpv
         I6DGT1OdBjOYXDw7GnBTNf+2HqDlAwXYouhQKQ9NpeToE4ntF+kU7fxFwzwcWDgc52Ao
         aLti2+hZxdiQZZnA5Avfn8Gyon5V9JCwpKUj1lRFBypj94M3WyuEWi+ZpUDCkhEJV0+w
         4C+Q==
X-Gm-Message-State: AB4q+uFMMM6oZPmOL1tGfbVzfJyF6V8d4mEqsWHkHZVDJvQR9ID2FsJL
	Jr5/AQmSRRk1AcyowlbsWaKde1V9B2IF/wceS2cb1G10CaNA57NTP12j
X-Gm-Gg: AZFdTZc6GuddPZZk5Oh7vz9iNvktBZbIfoGwLVWZ+xTufTJVpXJzDHhgFWLDUEyQX+7
	C4Pq9IKmrrE3EYTEtt1altUVLheUrhN+g3Hq/Fj2AnP0DR3V8W/Shm94kpqySkQuekEwPsUe8Qk
	XjZDKvxhGrnadAC6Gkd6DwjZK7g1Jyq4Ydk/ZB9l38d/vL0nZmQEjJfKP9TInSwCjW3CB8fHHmh
	JLG4KjV9DJI6V/Gbu+MEptG+ru0Kk5nAYY4gk0HwWh7NtTah0FGBBJkACUqCAdwa8YrviFnirdC
	w05TItoo81WNUkyAuR24HNBP/N4345mRqWfXN4pqr31CR5bm5HbDu198xxNogTIhJ3HaF7TeKmA
	GG/gW93+LtZRU8rt9y8fdIuxAjZGDBj+A8ur1ucurmOA/E5odGNGYoJ1MRHysGI2UySBzdt3qHQ
	amXtBEGWM54u82mvg1Zd1SsYydNgOceouErncT8qhs5merFKodXGbRTGw0nLaKa8LqVlv5jUtGD
	C1wn7osAHoMm+6RlLQv1ooTyEHtWEkozGz2VaKsK16YSHxGbkmFlpzicYjwdZjylP5GL4A26J92
	Zs9cfjcYk1voyP946eco/SrwXdqvofn2G5X56LEFA/5mQEtz/0u8+wXyq0YYxx3mHhSPDk6NbmM
	t15WDXL2kiimYKuDeLk5/F3Vtd5tacwQcfzGCjoTIEXHaJsujuuBE/TOoCTMeX29SVVXS5lQUFM
	P0pYUoDdkVHpl3X0N0TCoAjLs=
X-Received: by 2002:a05:690c:d91:b0:8b9:45d8:e09a with SMTP id 00721157ae682-8b945d8ec61mr48602017b3.7.1798640181406;
        Wed, 30 Dec 2026 06:16:21 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:557e:f1b0:792d:ae0d])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b950888190sm64783067b3.10.2026.12.30.06.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:16:20 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Ben Knoble <ben.knoble@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 0/3] pathspec: index literal pathspecs for dir, tree-walk, ls-tree, and ls-files
Date: Wed, 30 Dec 2026 09:16:09 -0500
Message-Id: <AAA9778E-0D22-46C9-8F37-5E912909AB44@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Silvio Ney <sneycampos@gmail.com>
In-Reply-To: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
To: Silvio Ney via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 30 d=C3=A9c. 2026 =C3=A0 06:19, Silvio Ney via GitGitGadget <gitgitgadg=
et@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFWhen given many literal pathspecs, matching paths against ps->ite=
ms scales
> linearly with ps->nr in both dir.c and tree-walk.c, and in ls-tree's
> show_recursive().
>=20
> This series adds a flat open-addressing hash index for literal pathspecs (=
>=3D
> 16 items, no wildcards, magic within FROMTOP/LITERAL/GLOB, no trailing
> "//"), a lazy thread-safe ancestor directory table for
> tree_entry_interesting(), and wires ls-tree and ls-files -m/-d to reuse it=
.

In 2/3 you wrote the trailing // can=E2=80=99t be normalized; I didn=E2=80=99=
t totally
follow that restriction? I reread the pathspec glossary entry and
couldn=E2=80=99t figure out what a trailing double-slash had to do with anyt=
hing :/

>=20
> Benchmarks on a 50k-file repo (plus a 10k-file depth-8 / 200-commit repo f=
or
> the last two rows), median of 3 runs on macOS arm64, NO_RUST=3D1:
>=20
> ls-files 10k files : 1622.8ms -> 13.6ms ls-files 10k miss : 794.8ms ->
> 12.6ms ls-files -m 5k : 807.2ms -> 14.1ms ls-files 2k dirs : 345.2ms ->
> 11.4ms diff-tree 10k files : 88.5ms -> 17.7ms ls-tree 10k files : 830.8ms -=
>
> 12.1ms ls-tree 2k dirs : 22.3ms -> 7.5ms log 200c 10k deep : 195.3ms ->
> 14.5ms ls-tree 10k deep : 656.5ms -> 15.3ms

Nice speedups, but=E2=80=A6

> Verified with DEVELOPER=3D1, NO_PTHREADS=3D1 (pathspec.o), the new
> t6138-pathspec-literal-index.sh (15 tests), and t3004, t3100, t3101, t3103=
,
> t3600, t6130-t6137.
>=20
> Silvio Ney (3):
>  pathspec: index literal pathspecs in a flat hash table
>  tree-walk: use a lazy ancestor index for literal pathspecs
>  ls-tree, ls-files: reuse literal pathspec index
>=20
> builtin/ls-files.c                |   8 +-
> builtin/ls-tree.c                 |  45 ++++
> dir.c                             | 207 +++++++++++++++++
> pathspec.c                        | 373 ++++++++++++++++++++++++++++++
> pathspec.h                        | 123 ++++++++++
> t/meson.build                     |   1 +
> t/t6138-pathspec-literal-index.sh | 231 ++++++++++++++++++
> tree-walk.c                       | 107 +++++++++
> 8 files changed, 1091 insertions(+), 4 deletions(-)
> create mode 100755 t/t6138-pathspec-literal-index.sh

800 lines of non-test code for this special case? Did you have
real-world workflows in mind that trip over this, or is it fairly synthetic?=


I=E2=80=99m wondering if it=E2=80=99s worth the maintenance cost if very few=

invocations pass so many pathspecs.=20=
