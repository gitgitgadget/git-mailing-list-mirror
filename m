Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001947;
	b=uNLMXoidiE+xQkQQs3jBv0nUgz7IvYRESCl2xZpsgdY9CcdNXUL+0Z5UaA/LAszaozUS
	 n/OTSotzPt9SSRo2UksIkwbfFbNXEOoy7JlMhn/xfqf40cCXj0yazCo6GAL5kTOLHyLq/
	 a2XFmwCQzwLjy1jyT96s6V8l/IMBo0LeOrLtazzUlP116iQuqhCqe/NqlN/r9m46cKxBb
	 Q3IP5jt/aFVMp3hpTIZbVwzX6hcEOJHTknnZGL6MySQpUGh68huNPGIKxgxUyOJP4Ja9L
	 ZU84g5JxmkxZisKDNivfokN88iGD+CGQtjpvws6gflQMZs7S3W+JWIFV55hL38Zcelg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9IDHKCb1yCbX+CAtlKMjwe7v9Pw/t7ftbhGc6Yjtshw=;
	b=a4Er+6FBAXYVcJLGhGKyqxfHZGKzO0qcKZpK74D4C2dHrjt87KIodtjAxL8gZr1Y6twS
	 aRvybd9geORNCX2BopZ+am1byqdZ/zh/NtA2WKYGlS1orxV8jird3pNUjJQOoy0cnWFDV
	 kuVNVJ6gm9k7Fy/N1lPzvznm0bcMtiQL4p872un7zuCN5iSxBQpHphjLlrJ5XgKy1wvqV
	 jSKWjkA50YbueG/A76YdkvXTB2OTvwG77O/n+1crnn0+HO+oUKKMD03Vc7M11vdvESwZk
	 pFmDTuukZHnk41Dc3FMM3mB3TbKqk1Bdm/1KCxV8LwSbRKW5cw23oiZbjZcPNDuOuqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCJgltW1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EED2606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EED2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCJgltW1
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so1372598c88.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001946; cv=none;
        d=google.com; s=arc-20260327;
        b=PpFCxmEFPSGQUmEXwEshrUFWnw5Gbw/MaM85fT6OjPAwiGjU7JF15wITijejYP7t14
         iGzCVWrY9YmO/U+Q0aAv0gio8FvkG2iSNhGZiC4C8mMgXHAR+S4OU1RBB4IfVmkAeO1O
         TejvwDrKZLO/pF/Dd0nERK3hUCtHiD/4WKLBv9yAE6U75L+rpxR9lv+OTCYuo/KHVrFu
         ckm0zcCX7e+Lo4AnkdURJtK1wr12hKyRU+TnUhUs6+O1Td/VamOeFf4I0skCBu8j5Ayz
         f7xoq6fFTqs43+FZKQqvdyROyqcy0XmGJHtnBDA/z/CDtjrJ6eAOe4fAzFZh2TSGv7V8
         wmdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9IDHKCb1yCbX+CAtlKMjwe7v9Pw/t7ftbhGc6Yjtshw=;
        fh=yEH4wk8mPbm8ewA15qRpIcdcFQof0QfXnBeB1oM8eKc=;
        b=BIpka0Fb0E9m7frrahGUIWRbDoW7WJUiYbLuFtDiAJmXfn3xKC5XKl8xnEpBqgx3+D
         v5TuxHvaA9a2jRK+63OWwJjV6GwedXWT1ONd5bzH3V/+VIiTXoioVDSXHfvMncVr06Ma
         5qXWzy4TlfmdnOho5hdvJQ50d3bO5gRWcYC0yAG4w12LVJlvNNVbnS/p/1DsheufyFLM
         qhiNM19U0bwJLrBoNqVwIOmdy8CtlUFfDeVg0vbF+uAVx47CHzmA9OvdF7vFjmR0jOXF
         bmThatcHsdCUzeTgpwi5kzS+PbQIdtnS6k9B0entQ6VkKVp9s5NAl+REnBHIHVuGWV+9
         Zjyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001946; x=1797606746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9IDHKCb1yCbX+CAtlKMjwe7v9Pw/t7ftbhGc6Yjtshw=;
        b=CCJgltW1pWZvlz8LLSQYMVhf3AYvcnR+YVgj0tdbR8ZYNQFb3HXraoldpgCiLde9zH
         3YHPAsnnMk4XypSC95eqGX2lldTb5n5M8VALDiYWrvy44bjTqe+EX223e1ELu6OffTYf
         YlmaAB/tbsyJDkiHm73Jc4QMSXiG+8Eq4C9E0Nl6cs4y5hTRfZ8X5fpMSklUMldW4U/h
         c09ixUNp2bDMnnTe554W/Ole8lLyGPPYPHCrQThhkvsSmXITvyPYWJxUx0rgz99nWFvY
         WAsE1DWVlIq3dE6juxE9dIoKPZGICU3PcaIg6nSUkD01PFXRgr8QyoaK7SxYKCxb2D3q
         Zw+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001946; x=1797606746;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IDHKCb1yCbX+CAtlKMjwe7v9Pw/t7ftbhGc6Yjtshw=;
        b=H4jiMdhDQ2INX2WYdGiFYvDnT2K1wptDTW2RavJkiWUGVq/ywkCUrK/pEVcp+SAqV3
         /d/2AfEJFezFmSdgBXkcO0m4FH0mUGKFm7dD1Q01aCndhUra04hssxg+vQe7IDn+Lj99
         Y+xVo9xbNBX12MEt+Xn7eebv0ua01Be+lwGA1LVohbh6gyhPV4Q993T7bUatOwJ5KgNu
         EB7yFKdrfVaoIAuBcKe1YwxdK94C28MOq5BwzqSqtWWwYX6eyy1v1d9K/8qT5Ctx1iwS
         XG+P39j+uBsyIScdbR3ti9aMr8Zv4KZ9j2kpcOXlGci50WUMDeq8iPm3McwaGhLECPOn
         E/aA==
X-Gm-Message-State: APuU4Z+G5oR3E1vXT9ccnqOMshpIPeu/BFym6v9pZ7YCwJVWXn0U0YvB
	oeefXA4Vc6ES1yV/O/C5o2IqP89i6+oQljzFNYs7p6wlx6DeMu6cSujhJ5bptvkyjgkToNkIUaT
	C+XDZ/702Pslvp2q2Grj5PN6Wih6IUac=
X-Gm-Gg: AZFdTZflkscj30aprtw37yX0SCMmOoJe7t1hwXw4WPLHZiA8WZsLsi+u65xQ55pLOsw
	kStV2ssln7eJUz0/huK0zLB/kVv9SrOTegipHhejNiZL73VMeoSbmSmgcuAtLjNdqUL9MTLBGar
	rH51pUlGWkCpPgEulP6SMYdF1X9yw/ZPnoJyGHMm2Y7FsksCVBVqkttF69J6pD2wMn38yFjpdrt
	ANqEnwPu1PsoWm7DrxoZAdWDI8uyofkj3eKTsFgCepm+oQANANNxAyMvGqOXyzljDbM+gRTw1Rw
	K/urg5fOV7dv9L6Wjv1PX0ztKUliG7TkbSHdPEcnKMPKPVozKS1+phc59H3n4zwAzYHtAYI5/e4
	UVrWvisMrQC+9+MP9CtjiwQI5Oy7aOIZ7GltRmhH9LN5858atqscwYuwZldIs8SOY1V/e1VIwZo
	WCeUhq86iZVmytl9Gj5hvG+gASaKKRAzU1wsWDZ/C0J+hyjvayujWI7HRNKhB8RbewLcFBn/Cs9
	d+ogPj/jvXcxCtLYkhhkfoY
X-Received: by 2002:a05:7022:303:b0:1b2:42db:8a1d with SMTP id
 a92af1059eb24-1b614df3ed9mr3811045c88.29.1797001945613; Fri, 11 Dec 2026
 07:12:25 -0800 (PST)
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
 <20261023072559.3204273-2-christian.couder@gmail.com> <8420f6d5-ae59-4bdc-b795-7187fc29784c@gmail.com>
In-Reply-To: <8420f6d5-ae59-4bdc-b795-7187fc29784c@gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Fri, 11 Dec 2026 16:12:13 +0100
X-Gm-Features: Aa3M54p7b4weIE5c_wPtB737OT95ut3_9btD_hVV0CFCFcWmN0oeNu99FbWYiow
Message-ID: <CAP8UFD0-4XiJSPA3GL3=+++VV7Ybp4T2A8QR70+RCSyp5pHz+g@mail.gmail.com>
Subject: Re: [PATCH v2 01/13] loose: allow looking up in object map with source
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	"brian m . carlson" <sandals@crustytoothpaste.net>, Patrick Steinhardt <ps@pks.im>, 
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>, 
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:28=E2=80=AFPM Kaartic Sivaraam
<kaartic.sivaraam@gmail.com> wrote:
>
> On 10/23/26 12:55, Christian Couder wrote:

> >   int repo_loose_object_map_oid(struct repository *repo,
> >                             const struct object_id *src,
> >                             const struct git_hash_algo *to,
> >                             struct object_id *dest)
> >   {
> >       struct odb_source_files *files =3D odb_source_files_downcast(repo=
->objects->source);
> > -     kh_oid_map_t *map;
> > -     khiter_t pos;
> >
> >       for (struct odb_files_dir *dir =3D files->dirs; dir; dir =3D dir-=
>next) {
> > -             struct loose_object_map *loose_map =3D dir->loose->map;
> > -             if (!loose_map)
> > +             int ret;
> > +
> > +             if (!dir->loose)
> >                       continue;
>
> I'm not sure why we all of a sudden have this additional check ensuring
> dir->loose is non-NULL. I think we could as well loose it.

You are right, `dir->loose` is always non-NULL and the original check
was actually on `dir->loose->map`, not `dir->loose`.

In the v3 I just sent, the `if (!dir->loose)` check is gone. The new
function (now called loose_object_map_lookup(), as it takes a `struct
loose_object_map` following Patrick's suggestion) is called with
`dir->loose->map`, and the loop checks that map, like before this
series:

for (struct odb_files_dir *dir =3D files->dirs; dir; dir =3D dir->next) {
        if (!dir->loose->map)
                continue;
        if (!loose_object_map_lookup(dir->loose->map, src, to, dest))
                return 0;
}

See patch 2/10 in v3:

https://lore.kernel.org/git/20261211145301.1583113-14-christian.couder@gmai=
l.com/

> Or are there
> any cases expected where this may be NULL owing to some future patches
> in this series?

Not in this series. Maybe in future patch series, but I think we can
add the check then.

Thanks for the review.
