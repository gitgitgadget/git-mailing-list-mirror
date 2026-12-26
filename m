Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798266035;
	b=PsvrHLQIvdsQ2sFFQddISYDY1uTsUukzSYqoalmzvi8ELRTfBhZTUjTgKSwR8rwohOwq
	 BmKCfsKXn6eLKLdW7nr3x9FIGPnyQxKGxbleo6dV3CPQf3y1bufK0RfzByXF9y/hmQw4k
	 mnJhkPsqYKIvDOFPpw1RbY8iGC8kpIhVvwgBcthA2gXdUc/tD1nD3X4vzS329V5czoceV
	 tih62rl/OXscKL+30orww+k5zkLd3MBMfnVYyUSlBqPUKiDfICfw0b6jb8ObfoZFUkrbZ
	 XYYdFUjobs1liyWKcw9OCx3m0Nsjee9ds/ajA3BysxSW51pOsqpla30MQHs1V3zVftw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kNo2dihaHGMoRlkehs3WZD1MLTKXB7jilnanqRDlFew=;
	b=SQcJo2vCdLyQTjgZukQXKH+YnIq6rqDkBCQd36hTT4n8NYEw6lRZ0c0xxpa0nu95b5Rz
	 wbfTYyCQQLxySxo+yO8gur0rnD1STTdue2srJy1p1yiMMOE8YaJAwYD9F7InxJFevmiek
	 TZkAIhzHo7BsWlgxLYwwseJF+Jts5PSzV2TL7Pxbf5UU0T71swTwLjMJCHSL1ByK1o4SF
	 +Q11HttsRPBuv2MazrsZt2/yU5wYJ6OE1VhtouWmPYX+/ZqQDvAtiUu+QAFrIcDRuX2dD
	 ZVOou5Z5uqBUmxp4eOEFevcFwyxSrpgL3mKGiUngJZQitE5XKZxGaj1r8ANz1q6VfHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SadPPNCN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D28B606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 06:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D28B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SadPPNCN
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c9d325d1so2097879e87.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 22:20:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798266033; cv=none;
        d=google.com; s=arc-20260327;
        b=ogKeckoES7Kbt2AtQB+3jVrDkhXf0emWj/5YU81VunUlcjpisMnpaPGOZi7e3ss35V
         dFGMB+jcPdj94gaUi4yVd9FWXGPmZw/zcpNwVS3KTToyg1Hb0a5KnLTfg7Wwlfw8PhBq
         kjKfSlqlhDSL6R7xkVVTw9WprgT7eMqO6LARif2D03WHiBROXND5jNTgCa5ar4vKwEKE
         X4B6asxPE0EwJ9ECCr6kE900FCO3iurErML6L3XDjiJvPgzIQDQmp/q1jPA/BbxoHb3k
         Z9xMAuRsGJ8oV3gTqP/D69xjWkzw2gnQETRrTkFDUhAG5Ei5wUldJLAbu6pChyfYA5mu
         vh6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kNo2dihaHGMoRlkehs3WZD1MLTKXB7jilnanqRDlFew=;
        fh=qi7L0xnRFkwOAztM6BxFsw399rpCtPgrQ5CwEm5L0aE=;
        b=ODCh5pPijy4XBwkFRJm61EpiITY5uneGbP/9LkgVE5cFLToPKke/+lMq9+ZwXF9y+h
         cEc+CkiMPhVlkp92tySO5L99XmWa4zqvmhxOY0lTmuzYg0wR7e7/wDXVWZLnoEPy2F5s
         TA9skpB4jtiIfWiWrIw40luFPjZzMNPhLensoR9BuqIG8G7GQYiU70t/cXc6a/i+b8ot
         pS2MmslbG5CRnDIIq4LncDvlf5PymvdlkNnUg2OgboHfDo4Cy6f4CaqGx5UJuuqPmNon
         e+xtXG4OXjKk+6NOI6lN5uoLCUc2+tzc6grCwHfbcLySc3OCURTH3QefcXs9UPYPxFBp
         2b7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798266033; x=1798870833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kNo2dihaHGMoRlkehs3WZD1MLTKXB7jilnanqRDlFew=;
        b=SadPPNCNeChL7OLtiMFu3QnHvbEdSPOVljO1ZF1PBayRP88ijbLmva8ZqpXZrNrNB6
         UXwcrS2eH69SsI0K0nRAzxWtnM/5MDiO/NE3TwqGcFqRKTdk6EwXorsZa8k1myp6TDUH
         6+a+78MdSEMrPVtXcqpnRZf0Kh9vp22Itr/Wx9nUHL3wYDhXZVLRYkeCD3acc6pLJV+M
         n7ywLUHL++R2w74OCudjorALEkMHMdZ5UZ5qWeWDhDeqhktbrfT0r6jjEv5yBQE0Q3gq
         dpQ6tyGdsj/PCQvKcHRXSYYI7WCbhbH7zuNhwngs0jzesJQ44SDcwDrdhkFtK6oFYHOb
         L3iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798266033; x=1798870833;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNo2dihaHGMoRlkehs3WZD1MLTKXB7jilnanqRDlFew=;
        b=SO1sE74D37sSrn89lT5G+VDH4xdKogusezago9+4M3NBEFzaT9n80m1iDyGOl733yy
         HRzHPCHDb9npa5M0fjUuHotvNbVI491OeU2gxwynjWyITq1th7VfIcQ1+h50RBNz34WD
         1jBsxplo3ELphqw9o86I9lDHuscZW4qXVwGNfVX13e4JT46aS+QG2IQHVrcZ8uM5VZp/
         vk41RNAERSo5W5t6BeQq9/a+vgvyTMj+7sBgiY/uATy4d5mkbdIUvpnJpri0ktHLWXos
         uqdOUmOV+V+C0QVkYWPCGPEcH2PpLOWdobiy5c7HKNEXgaKguUkIWX8xWcC+IFiBES9P
         RpBQ==
X-Gm-Message-State: AB4q+uELBU7FdVWqZeGmqxqX53Y6rh/pek4rYgW6FoD6mCdHj/S4vc4k
	5ZqL0nO+t1ayTfk0AzmoUlUuMl4UGihX5jZ+v08KNt0KK7dz50Nhz3ATaVKIeomij/rn8kMrFZ2
	8uloPykPd6gaBDaQw9Wun1nQVQLZK6Mk=
X-Gm-Gg: AZFdTZeCcVvuy3pwuQBtWluydG7o/95oBy9tgygB6Bid3kxoQTs/yMYbI6QgYydpEec
	C3XJDTGl4bKSmIEdjQDHn9tijhZYgmeKZvzg4kXqpggIHe5HrYxFXiNtUg+EWyUHOe1UV9L5ZDy
	T7CLU4AIYEJpX3h5d6HLTcqZ1WpyaMNHMF3pRNz99jmzZI7sRJEbqghzbbA9g2PzXa+xKudLZ+W
	TpPuEJx2GhF/2K4CTFHuHuMts1BBX/RSgpi/YunNP4N7oaAdOh9tJ8z/hZp2MQWfohvisVagc+1
	EVAzwFTGUswbXlhinz81OmppUNdy0EEDiuT9V9JmzYMxRIzwdsN6+WEs637YMC84VsiIx491aYF
	Ca/NU8Az1s2g0n2p9fF54pxZw+WZLLlP1oJ6n3IWEgRMuMP8C3d+YCPMT+EV8ZsbkNomtPm4uwe
	Iybs6GwLPGmeNvz0PBkgjN5zvm58VYG3auXq+z2+meblg2bLb2
X-Received: by 2002:a05:6512:33cf:b0:5c3:a05d:4950 with SMTP id
 2adb3069b0e04-5c5a3d068e2mr2823795e87.38.1798266032983; Fri, 25 Dec 2026
 22:20:32 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225125630.116648-1-divyanshuchandra9027@gmail.com> <4D53744D-49BD-476A-9917-3D3B26C633FB@gmail.com>
In-Reply-To: <4D53744D-49BD-476A-9917-3D3B26C633FB@gmail.com>
From: Divyanshu <divyanshuchandra9027@gmail.com>
Date: Sat, 26 Dec 2026 11:50:21 +0530
X-Gm-Features: Aa3M54rPTo1GewwxocZrtokrgAqdljj5z3Tiv3yyczAG1mrWI4ZBDpVOesYO0x8
Message-ID: <CAHdrLsGbroLShxkRMketEJe+8aWJPNoA_ih4JmzURaPxyjk=Sg@mail.gmail.com>
Subject: Re: [PATCH] generate-cmdlist.sh: handle tabs in category_list
To: Ben Knoble <ben.knoble@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com, aaron.fareed@gmail.com, 
	gitgitgadget@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

> Hm. Sometimes those utilities are faster or slower, depending on
> the system and the case :) I don't find that description compelling
> for why to use shell, even if it is accurate.
>
> OTOH, matching the rest of the script may be a good idea.

Fair point. I'll drop the claim about avoiding external utility
invocations in v2 and focus on your point about matching the rest of
the script.

> Then I figured something like an Awk program might replace all 3:
>
>     !/^$/ { ... gsub on $0 ...; print }

I prefer the POSIX shell loop over awk for that same reason, it stays
consistent with how print_command_list() already splits fields on IFS
and avoids adding a new tool dependency.

Thanks,
Divyanshu

On Sat, Dec 26, 2026 at 12:51=E2=80=AFAM Ben Knoble <ben.knoble@gmail.com> =
wrote:
>
>
> > Le 25 d=C3=A9c. 2026 =C3=A0 07:57, Divyanshu Chandra <divyanshuchandra9=
027@gmail.com> a =C3=A9crit :
> >
> > =EF=BB=BFWhen command-list.txt uses tabs between attributes, category_l=
ist()
> > breaks the generated command-list.h.  Because tr only replaces spaces
> > with newlines, tab-separated categories stay joined in one macro and
> > mixed spaces and tabs can leave a tab-only line that becomes "#define
> > CAT_ ...".  Meanwhile, print_command_list() and every other parser of
> > command-list.txt already accept both spaces and tabs.
> >
> > Replace the "cut | tr | grep" pipeline in category_list() with a POSIX
> > shell loop using "read" and "for", keeping LC_ALL=3DC sort -u.  This
> > matches how the rest of the script splits attributes on IFS and avoids
> > three external utility invocations.
>
> Hm. Sometimes those utilities are faster or slower, depending on
> the system and the case :) I don=E2=80=99t find that description compelli=
ng
> for why to use shell, even if it is accurate.
>
> OTOH, matching the rest of the script may be a good idea.
>
> > Add a regression test in t/t0015-generate-cmdlist.sh.
> >
> > Reported-by: Aaron Fareed <aaron.fareed@gmail.com>
> > Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
> > ---
> > t/meson.build               |  1 +
> > t/t0015-generate-cmdlist.sh | 37 +++++++++++++++++++++++++++++++++++++
> > tools/generate-cmdlist.sh   | 10 +++++++---
> > 3 files changed, 45 insertions(+), 3 deletions(-)
> > create mode 100755 t/t0015-generate-cmdlist.sh
> >
> > diff --git a/t/meson.build b/t/meson.build
> > index 17dc1a044c..73b4a2239d 100644
> > --- a/t/meson.build
> > +++ b/t/meson.build
> > @@ -95,6 +95,7 @@ integration_tests =3D [
> >   't0012-help.sh',
> >   't0013-sha1dc.sh',
> >   't0014-alias.sh',
> > +  't0015-generate-cmdlist.sh',
> >   't0017-env-helper.sh',
> >   't0018-advice.sh',
> >   't0019-json-writer.sh',
> > diff --git a/t/t0015-generate-cmdlist.sh b/t/t0015-generate-cmdlist.sh
> > new file mode 100755
> > index 0000000000..207f313ec6
> > --- /dev/null
> > +++ b/t/t0015-generate-cmdlist.sh
> > @@ -0,0 +1,37 @@
> > +#!/bin/sh
> > +
> > +test_description=3D'tools/generate-cmdlist.sh whitespace handling'
> > +
> > +. ./test-lib.sh
> > +
> > +HT=3D"    "
> > +
> > +test_expect_success 'spaces and tabs produce the same command list' '
> > +    mkdir -p src/Documentation &&
> > +    cat >src/Documentation/git-test.adoc <<-EOF &&
> > +    git-test(1)
> > +    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > +
> > +    NAME
> > +    ----
> > +    git-test - Test command
> > +    EOF
> > +    echo "git-test mainporcelain info" >src/command-list.txt &&
> > +    "$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src expe=
ct &&
> > +    for whitespace in "$HT" " $HT "
> > +    do
> > +        printf "git-test%smainporcelain%sinfo\n" \
> > +            "$whitespace" "$whitespace" >src/command-list.txt &&
> > +        "$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src =
actual &&
> > +        test_cmp expect actual || return 1
> > +    done
> > +'
> > +
> > +test_expect_success 'repeated tabs and surrounding whitespace are igno=
red' '
> > +    printf " ${HT}git-test${HT}${HT}mainporcelain${HT}${HT}info${HT} \=
n" \
> > +        >src/command-list.txt &&
> > +    "$SHELL_PATH" "$GIT_SOURCE_DIR/tools/generate-cmdlist.sh" src actu=
al &&
> > +    test_cmp expect actual
> > +'
> > +
> > +test_done
> > diff --git a/tools/generate-cmdlist.sh b/tools/generate-cmdlist.sh
> > index 0ed39c4c5d..52ece8fbce 100755
> > --- a/tools/generate-cmdlist.sh
> > +++ b/tools/generate-cmdlist.sh
> > @@ -27,9 +27,13 @@ command_list () {
> >
> > category_list () {
> >    echo "$1" |
> > -    cut -d' ' -f2- |
> > -    tr ' ' '\012' |
> > -    grep -v '^$' |
>
> My first thought to fix things was (untested)
>
>     tr '[:space:]' '\012'
>
> but that doesn=E2=80=99t fix the =C2=AB cut =C2=BB part. Then I figured s=
omething like
> an Awk program might replace all 3:
>
>     !/^$/ { =E2=80=A6 gsub on $0 =E2=80=A6; print }
>
> where you=E2=80=99d want to
>
> =E2=80=A2 strip out the first sequence of [^[:space:]]+[[:space:]]
>   (to simulate cut without looping over each field from 1 to NF)
> =E2=80=A2 replace [[:space:]]+ with newlines
>
> Perhaps?
>
> > +    while read cmd rest
> > +    do
> > +        for cat in $rest
> > +        do
> > +            printf '%s\n' "$cat"
> > +        done
> > +    done |
> >    LC_ALL=3DC sort -u
> > }
> >
> > --
> > 2.53.0
> >
> >
