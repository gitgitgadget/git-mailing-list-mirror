Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798226517;
	b=IF1ykTy1S+DB37tOBiQBl7UYWg3Xpb0EvfEh22GOFi/NXTwOW9wAnYV452A3WdMM3aqh
	 zxmQjCsRdnq90tXegx0voennGqXerPEPSBnYnN7Gf27SUTrSCmlY/lMhbb+KUnK1lbi6w
	 SWfX5qC3CXbCS9yCnI4vezMmrr5nFiJfwfzUQ+PbPxOUv5a4yfiieB2gr14YNRoS5pPe4
	 bUgFMjO3lPQjyTR/3G4nImxXizugH2tMPGYIf+NDvqH2c0umTB1rxLNHb5575X0Emo6OF
	 XD7nAgrumdsErXD3sLAQ+3Ga6jvyrm/onIGAj8eAMJJoBb5uj1VSO8kqoX4QwqRCp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=NDraiHCKhnI7jXhPuY3qqWrNUT54RoQW8GsRixnH89U=;
	b=xjs47WaRbaqEFaJS9my2YxVEZ8oGqFnktGwgHg3MyHZS5iqveu/g1Zq7ZZAEGKNL0Gph
	 5ygyUnGCiUMifD5C1mW9VJFCV1jAYLHkXk1MRj+s+uZB4EBTebjX9W+VWJrOTFEwM2qZH
	 Hj7EOvYfLoYXHBW/INh+HHzwdoI40QLe3OSHO7FfLhJD+NTZ7b2tSBvkG/AC9SFZGKXgL
	 O5z2IteDBcdKCfYpJhzoXHH6v2BP+ln8RLCaQgMhZ3mMJ9zPOtGMQcqHaV3SUT7d+FAGX
	 joEVzit0py/sFfmjMZf7c8/cwxYS3TMw14b6J3egtRcUDVR6qIEdjNQtxHH0J+FbHDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6822PsS;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D796606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D796606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6822PsS
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680956596cbso2558302d50.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 11:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798226515; x=1798831315; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NDraiHCKhnI7jXhPuY3qqWrNUT54RoQW8GsRixnH89U=;
        b=W6822PsSNZqbQp0Tge3tsSs8Wys7+PsFZMIB1GYCrIPv+CdbzuCmHKqPJRkYfohtBY
         K1K2/MdEN6T6aKAyi+xdIXV+FaOIEQ7e6wqRoyb01gZG0CmA8XmHvH3KGFdTP8rKzGA0
         TeKIJwlSaaq1E7v0sSkpQ7XlaVHTeMk2cmWjIPaJxH2vwPQLk9Vw9n5d0uELE3P1U8AY
         HexvLfEFvEAdFcWwWCQEvsJPqVrqKt/fwCe9e13iJMY3QlSauPkanPWFEtBIdxb0ZSlQ
         4ktWSmPuOg3RLYqX6Ciue3Ztd8WUdS5y8nyJ9t0/P92wEP3fF792wxJMci+xv5+V3fKk
         YidQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226515; x=1798831315;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NDraiHCKhnI7jXhPuY3qqWrNUT54RoQW8GsRixnH89U=;
        b=r0LNhAS4jQhT+UQefan3rfvrKNtRuXz9EuvXdDxovCCy6drUgG2ORNzbTAsyEo4hiC
         9v9h5C1QqEq7GA7AVZBkzco/lJ7PH0zA8lOKV15B9LtebhJGAXpfBt5eoHWF4ykuKIV6
         ZtfX4GQV9fslytWRjhkzbqV8w28/MnEwdKvBRgllqHiKvr9N/PLrwZMLLBmtIZEhn2Vo
         djkn+7LKZMW7iJnuPuqYslFtfTk3eOiRwJXom7gLhngII9c7QR2vs8nmw/lD+Dl01T4V
         eonrqloHp5zRupGrPuKfd+cX8Na1hPLl0A9ymflRjwo9C7DuiwTGLe0PO1Z59D6Hs2qS
         cQ5Q==
X-Gm-Message-State: AB4q+uHLGkrHBu95RsxKO/W6A+10FHc6Dq4VrBcb4GyjdUv2qjzowyhr
	ertuii8j+spFL6QTdAgH6H1L9uRteitWqG2+HiHXVXI6FVcWiIlJcVDKV0Khfg==
X-Gm-Gg: AZFdTZdNFV9tPYR9liqLO48TLbFH+T17GG2+BZZliQFgFxwdJQPb595+JTvqwxsU9hR
	kccJKg2QIlqabJAq/7W3uX9kbdrY1q2iMndS0IGR7rNENUlhLLe81LkZZWkbZpcaKTMgq0PQiBD
	pfwqqCLpm1QKXdg92KHCz2q1WW85qESZxsCx1f3DYFD28gaxQ3cBNyu7qA/Fc2u4C9JvsEsKRfu
	xNExR3RVGvGqYlsYzjeaxGp5fjOwDLjoeWKUMZKiCAI2o55Q9qXiQK0tBj20Vpxcnedn4UkUtHT
	OBYJxN24oZH6wVicMDGycDEhvL88xLMNkLH7fkhdZPpx7Oil6L4bP0OHh0mi/ivsADlJR48m/Ye
	jj+Qxj2zX4JNQexq+X42a/1pG2zrg44SSHP+Uj1pjvGkTWkCG4Tcgyi0MwAaiKmK2CBEVL1V4O0
	HdFZjaOZdw8ky062NFZ4+9k5iQcxSIIIhuOKsNe08XpXoLgfO4CvIpmiNDFQAcAZIk+eAcrZgWn
	vgKhVoKpUTx/+9DkoXyHLivTg3r6scT+ynPTnvxzN5On24FhpGP9SEyy/jZpUmLDnU+EvZ+ETWt
	NFTyKTwbXPJcwLsBY/1LBfksFpHGIul02wliJjyzh0qh8j08eYKz+yY7gQI0FZXmXHCqlc3lOD7
	AbiJasLSauT9EFlgU7BrekdrrL6PJb5WkSjnlJ+OSuDR7rHD2pWo/ctlvXJ/rTYG5KqVMk6RCfz
	/1qHIE10oFFs3cTZpRrvg18p8=
X-Received: by 2002:a05:690e:14c8:b0:67d:e460:78a9 with SMTP id 956f58d0204a3-6820eb918a9mr4694994d50.89.1798226515517;
        Fri, 25 Dec 2026 11:21:55 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:6078:1386:9913:d9f3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm8672477d50.15.2026.12.25.11.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:21:55 -0800 (PST)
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
Subject: Re: [PATCH] generate-cmdlist.sh: handle tabs in category_list
Date: Fri, 25 Dec 2026 14:21:43 -0500
Message-Id: <4D53744D-49BD-476A-9917-3D3B26C633FB@gmail.com>
References: <20261225125630.116648-1-divyanshuchandra9027@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com, aaron.fareed@gmail.com,
 gitgitgadget@gmail.com, Divyanshu Chandra <divyanshuchandra9027@gmail.com>
In-Reply-To: <20261225125630.116648-1-divyanshuchandra9027@gmail.com>
To: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 25 d=C3=A9c. 2026 =C3=A0 07:57, Divyanshu Chandra <divyanshuchandra9027=
@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFWhen command-list.txt uses tabs between attributes, category_list=
()
> breaks the generated command-list.h.  Because tr only replaces spaces
> with newlines, tab-separated categories stay joined in one macro and
> mixed spaces and tabs can leave a tab-only line that becomes "#define
> CAT_ ...".  Meanwhile, print_command_list() and every other parser of
> command-list.txt already accept both spaces and tabs.
>=20
> Replace the "cut | tr | grep" pipeline in category_list() with a POSIX
> shell loop using "read" and "for", keeping LC_ALL=3DC sort -u.  This
> matches how the rest of the script splits attributes on IFS and avoids
> three external utility invocations.

Hm. Sometimes those utilities are faster or slower, depending on
the system and the case :) I don=E2=80=99t find that description compelling
for why to use shell, even if it is accurate.

OTOH, matching the rest of the script may be a good idea.=20

> Add a regression test in t/t0015-generate-cmdlist.sh.
>=20
> Reported-by: Aaron Fareed <aaron.fareed@gmail.com>
> Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
> ---
> t/meson.build               |  1 +
> t/t0015-generate-cmdlist.sh | 37 +++++++++++++++++++++++++++++++++++++
> tools/generate-cmdlist.sh   | 10 +++++++---
> 3 files changed, 45 insertions(+), 3 deletions(-)
> create mode 100755 t/t0015-generate-cmdlist.sh
>=20
> diff --git a/t/meson.build b/t/meson.build
> index 17dc1a044c..73b4a2239d 100644
> --- a/t/meson.build
> +++ b/t/meson.build
> @@ -95,6 +95,7 @@ integration_tests =3D [
>   't0012-help.sh',
>   't0013-sha1dc.sh',
>   't0014-alias.sh',
> +  't0015-generate-cmdlist.sh',
>   't0017-env-helper.sh',
>   't0018-advice.sh',
>   't0019-json-writer.sh',
> diff --git a/t/t0015-generate-cmdlist.sh b/t/t0015-generate-cmdlist.sh
> new file mode 100755
> index 0000000000..207f313ec6
> --- /dev/null
> +++ b/t/t0015-generate-cmdlist.sh
> @@ -0,0 +1,37 @@
> +#!/bin/sh
> +
> +test_description=3D'tools/generate-cmdlist.sh whitespace handling'
> +
> +. ./test-lib.sh
> +
> +HT=3D"    "
> +
> +test_expect_success 'spaces and tabs produce the same command list' '
> +    mkdir -p src/Documentation &&
> +    cat >src/Documentation/git-test.adoc <<-EOF &&
> +    git-test(1)
> +    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +    NAME
> +    ----
> +    git-test - Test command
> +    EOF
> +    echo "git-test mainporcelain info" >src/command-list.txt &&
> +    "$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src expect &=
&
> +    for whitespace in "$HT" " $HT "
> +    do
> +        printf "git-test%smainporcelain%sinfo\n" \
> +            "$whitespace" "$whitespace" >src/command-list.txt &&
> +        "$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src act=
ual &&
> +        test_cmp expect actual || return 1
> +    done
> +'
> +
> +test_expect_success 'repeated tabs and surrounding whitespace are ignored=
' '
> +    printf " ${HT}git-test${HT}${HT}mainporcelain${HT}${HT}info${HT} \n" \=

> +        >src/command-list.txt &&
> +    "$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src actual &=
&
> +    test_cmp expect actual
> +'
> +
> +test_done
> diff --git a/tools/generate-cmdlist.sh b/tools/generate-cmdlist.sh
> index 0ed39c4c5d..52ece8fbce 100755
> --- a/tools/generate-cmdlist.sh
> +++ b/tools/generate-cmdlist.sh
> @@ -27,9 +27,13 @@ command_list () {
>=20
> category_list () {
>    echo "$1" |
> -    cut -d' ' -f2- |
> -    tr ' ' '\012' |
> -    grep -v '^$' |

My first thought to fix things was (untested)

    tr '[:space:]' '\012'

but that doesn=E2=80=99t fix the =C2=AB cut =C2=BB part. Then I figured some=
thing like
an Awk program might replace all 3:

    !/^$/ { =E2=80=A6 gsub on $0 =E2=80=A6; print }

where you=E2=80=99d want to

=E2=80=A2 strip out the first sequence of [^[:space:]]+[[:space:]]=20
  (to simulate cut without looping over each field from 1 to NF)
=E2=80=A2 replace [[:space:]]+ with newlines

Perhaps?

> +    while read cmd rest
> +    do
> +        for cat in $rest
> +        do
> +            printf '%s\n' "$cat"
> +        done
> +    done |
>    LC_ALL=3DC sort -u
> }
>=20
> --
> 2.53.0
>=20
>=20
