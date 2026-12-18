Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558415;
	b=Iyv9r5iLIqaX2Om1CdKdgsKJv0TQmgAo4Ambx9KqivWyEY9QpSj9W8DFxCgGTqeTFfM6
	 IE8LJKcxZdhRhzWP3kZfz+uiR7DulME6ILhUvfr46YcGoQI4stn8/Vwci8vQCbqc/Sr5i
	 5ErRjMxO/Fi5wDXo1Ii+Kpm16FdcpMq/L9qqyGgvFETSMdWQQy4rjEBX9uy5wjKNBwB//
	 gYfHIVnR7ryg5lEtRBTy47gf1+cYCezfauLDa41VyZJ+3IrTsNMhcyI/aNv6wpyuKMa7a
	 1tH+f5Aox0CNmKbC1tMvoxw5HHviiQWQzIvsFe7cFrWXnBw0kZ4vqTrdMhP8GPEtNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=xD98BlgoGdz0hs/mD9grPLUc868TPKVf3D45kErJSN4=;
	b=Dq8GSG34+/M/EbJrk555VWdWZ04a2JyeGtWn2gnjlCEySWGB44FsrqjCuW8mwEKtKqRV
	 KFMVQTf5WscEHz1IJqpgj9grz0P94275YGaFtU+Cpryd6DbtbKn05gd/GUE0iWpeVVjeB
	 YAXGn6CsW8u2pICZFL1e7L8AOy2XViRtR6vUnMxb1ipdE0DgU7UIWYlk5YmHNYdOXXb9t
	 6TzU12fK7f8gcfBSssRsy7sVLydYdELGy/8P5QwrGw6Dcmy7vkF+N3YtQ4JQAd2RcLu4P
	 YteMwLO8MoGplTcod++4u+Qsto3M3MSScSFS0o77p1XaKRmNXnkhE75T39Pyy+soVpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjcA6d9g;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6610606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 01:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6610606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjcA6d9g
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7c85ac7f6so15467757b3.2
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 17:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797558413; x=1798163213; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xD98BlgoGdz0hs/mD9grPLUc868TPKVf3D45kErJSN4=;
        b=fjcA6d9g1mB9LFhas/kJ7ucB8Hfgyw6Yr3R8uug2zPLHzuLtvMnUtXtra8PqCwRLDz
         pApN26RajiEQlzXcKwh9jlKOIvfWd7f1/HXwhVHmOQ8TAvjiK0RhXyw1Us8HNJqi1LCR
         t35UU1cHAAI/fGIsPZ2ZLhm7YjwmQeOOXKc6WiMctInrL5DpCMtTAetT8aoInq2nQi0C
         O83djtXBFVxm+FbNnk7fSbyiQhQof/7FnMNRnm4TAhh/znCu8qVaRyLulfkkJXjYvxsD
         6sXgB7dnsqQHI4QScKhdijWlZp7XAz0VxllC9j1nLXkwapaORpqGM7zVYpUtw8Rrebu6
         jLag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558413; x=1798163213;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xD98BlgoGdz0hs/mD9grPLUc868TPKVf3D45kErJSN4=;
        b=UKBzpVBCZWyrzxKKlV47OQSUfyDyq/pRmYKJsrbRl6N5ZVzKYoWO50L7yIMeGu6PM6
         OJv4/NIpmy1gWbXGNxo4/3cwdsKEtqQ5eElhJoTKmpfSIhrxlFOaOqUvgAsjn3B//Xrq
         /kJM5yv3t0iwInI4eqVGk8TKXM+nippKMHCMzumz6YLA5H2IIQ45QKzrx1kBiFH5h4O6
         lTLpkMd9GEAZoOSassUlyoF2rlGOrnETYt9wjN8VnLl+vnq+Ft+5wO21fFCnJAAwGCUo
         x0+CsTa8QrkgUGqnSGC93iPvylusOsmLNEbbGH17y2iHVIUe4x9xgC5KyymJlvwXikKl
         bMug==
X-Gm-Message-State: AB4q+uGFxSgX5UI/SJD53GH8kKBRJ+HJ5ndnNLBeY/Vr8kcQDoaM35yW
	Hx0DbHD5RY5H5bdvALRhX4vc/6dtG7RTBbsb4j8TehUy07556XSIKq1R8+MloA==
X-Gm-Gg: AZFdTZf7e+lD83dUHOFtjgHFoFNVhfXa6mLQgotDUCyjdieGptdpzEDNwg5pK/+3F8y
	lvvOkrGzu1JsXEoaMYn0RYGTa7BR2PP4Xz3ElhwEk8aGVc6GAzsE5gGW8dlpBFvdycFqBaq6gMy
	y5qaiHo5CcUvvmGzbCLBkFbEvqoe+2JL9xDNbcdFwdPJ3qc7GAwNyc0uk43jQ5djDXTK538Jm1R
	zrXpJzp2tQawImX1Gil8wSRvHVIU7GhEPMINl2UTDlCI1s3QZQYA4UhV395KyDI77eAssO0udqt
	WAjBXCSxE5qyiZXvD62Ixw/1nftLICUcaxdhc3xtIT7YmWf49LcpA8TbhKhmHz7dODQB+6wbtms
	gypar3Me4Az0M8JvH5GLLcL6W1dqq3zsoHsX75tGLSP4+fOBy+peJMgE3g8nkK9Qr1JV0EBsqIG
	bTBT5kv2XdZardLJXblT9CeQNzocQhnOGcEqoj6KIXeb7XlFdMfu8df/ciB8lnT9PkHqMUyxEoR
	01JogF1u85oRP8y9EGhhYojpuMj5bY4b6/uiZuxAm3IrsIc+agnEwISldpNjTi5sG5vqVA/4KVA
	TE1wc/8BeKBIfrubmofgFjdHA09M+IdGarTJfECHZ7GfxYOJOwzdz5v0ADN8S8xxDAH/ClSpXRZ
	cT2FePS9+pC5nVSZKf+nGa+xK0pWFMX72aeJCocmADi/RSVrtSVSSyZEHp9c2/I/QoQmFG2LA7Y
	2/EfbGjpUu2yf7iH0vY08W+yg=
X-Received: by 2002:a05:690c:e650:20b0:8b4:f787:a127 with SMTP id 00721157ae682-8b7d8a327c8mr12037977b3.69.1797558413524;
        Thu, 17 Dec 2026 17:46:53 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:6489:4275:e41d:89c2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7c7b3dd97sm27742567b3.37.2026.12.17.17.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:46:52 -0800 (PST)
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
Subject: Re: [PATCH] config: allow inline conditional values
Date: Thu, 17 Dec 2026 20:46:41 -0500
Message-Id: <9919BDA3-9A71-4366-A1B3-A06BDDB03772@gmail.com>
References: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
 Attilio Alessio <aattilio@ik.me>,
 Attilio Alessio <attilio.alessio@protonmail.com>
In-Reply-To: <pull.2526.git.git.1797533161741.gitgitgadget@gmail.com>
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 17 d=C3=A9c. 2026 =C3=A0 13:46, Alessio Attilio via GitGitGadget <gitgi=
tgadget@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFFrom: Alessio Attilio <aattilio@ik.me>
>=20
> Keep project identity rules and values inside gitconfig itself.
>=20
> Today, includeIf selects repositories by directory and remote URL,
> but loads matching values from another file. This makes gitconfig
> a wrapper around per-project configuration stored elsewhere on disk.
> Let includeIf assign a fully qualified variable inline

That sounds fun!

> at the
> condition's position in the config stream,

Huh?

> preserving the existing
> matching rules and the existing last-config-wins ordering semantics.
>=20
> Find the assignment separator by scanning candidate keys from left
> to right and requiring balanced quotes in subsection names. This
> keeps an '=3D' in a subsection from being mistaken for the separator.
> Validate candidates quietly, then canonicalize the match with
> git_config_parse_key() to avoid diagnostics for rejected candidates.
> Values continue through normal config-file parsing unchanged here.
> Reject inline include directives; preserve the callback context and
> existing restrictions on remote URL values in hasconfig conditions.

This particular paragraph is probably less helpful than the notes below, whi=
ch give an example=E2=80=A6


> Signed-off-by: Alessio Attilio <aattilio@ik.me>
> ---
>    config: allow inline conditional values
>=20
>    This patch lets an includeIf section set ordinary configuration
>    variables inline.
>=20
>    includeIf can select settings by repository, but it can only read the
>    selected values from another file. This splits a short conditional
>    setting between its rule in gitconfig and its value elsewhere. This
>    patch keeps both in gitconfig, at the rule's position in the normal
>    configuration stream.
>=20
>    The implementation uses Git's existing value parser and callback path.
>    It validates candidate key boundaries, including =3D in quoted subsecti=
on
>    names and values. For a subsection name containing =3D, escape its quot=
es
>    in the config value (\"). Existing ordering and the
>    hasconfig:remote.*.url restriction are preserved. Inline include
>    directives are rejected; use the dedicated path variable for files.
>=20
>    For example:
>=20
>    [includeIf "gitdir:~/work/**"]
>        config =3D user.name=3DJane Doe
>        config =3D user.email=3Djane@work.example
>        config =3D sendemail.from=3Djane@work.example

=E2=80=A6although here I=E2=80=99d be tempted to get rid of =C2=AB config =C2=
=BB altogether=20
and just allow =C2=AB key =3D value =C2=BB.

I guess that might have to be =C2=AB inlineIncludeIf =C2=BB or something tho=
ugh,
if it would otherwise be ambiguous with the existing mechanism?

>    The same syntax works with remote URL conditions. These are
>    repository-specific git-send-email defaults, not a separate =46rom addr=
ess
>    for every patch in a series.
>=20
>    I have withdrawn and discarded my earlier identity-specific series:
>    https://lore.kernel.org/git/303A4301-81CE-4B74-AEF1-2364541F66D3@gmail.=
com/T/

I do not recall seeing any replies to the feedback on that series;
it is a good idea to discuss further before sending out more patches.
That also helps reviewers invest time in meaningful ways, and
makes it more likely they will review the eventual code.=
