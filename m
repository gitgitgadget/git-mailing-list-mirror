Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650000;
	b=VMBVO8AwlOaJJ6FpRCYUocsT+t1WhYPrPm90jVjZyWX0ZFh2KWHhAUW+27JpajCfA9O2
	 clFifyUIgRG07PY9S4t9bN1K7iQifOWEaTqR63xmtHA+Esey01pn8QDWhGyHXNSqmML/q
	 aaL+ON7dHty1oGwMdLxckhBpCbNqMkTWLVWXELRKZ3hXk5VAcpn2AoiGPPWJUf0cToJMw
	 tkzoYSl/h8fe/h6qjpCXq1UAXvx1H6NMKKoWKFSVhJUVkfQEAFVVQP8NSh072czFVId3h
	 OHZKJTgHlksR9dC42LvKPCfSyFgJffNKcdh1u1J4SviNpQf/u9cxGV/7mHyBq/vFd7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QbywkVrHX2prAwQV71G1vOPcTCgIRDJIGJcsYhtIjnU=;
	b=4ZFzZZ1FZ89Hi0onuVeYES9BkdLYlAXZhLtSX4J83SCY108KA5FnGvbDcmReNO534LtS
	 53rUY4l9rcJdVAsQMKj1DUZry3HHxoK2Aby71tkUGt7K+zI27dtGMNfW+91F+hZBNgvAf
	 Mca05YhmK5Ma1fZs2xeIWdzIW7V2gdYxSTJQugKCoDpCP2ANNrqoBUbw5CLUZeU75AzxQ
	 FK2aRXpi31bCUJbpuWmqA/3vIx1J62pgTslJL6y5SQcdhfeDs11Fg3i+MmUjaOsy/qYCv
	 to+3L3urD9vtkj7l3ycWuLDcMRoAZEVnJtq5qPBsUkSIU115DHSzHAJRfJqy5fkOTEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWJudkmP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33A8606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 16:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWJudkmP
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f715bcb8fcso44052445ad.0
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 08:59:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798649999; cv=none;
        d=google.com; s=arc-20260327;
        b=Ev6p/pcwRwuVOdx/0giBMuATTqhI7+tI48Qxirn7G6ndC2AZBjHXYOvvahNztx0qAy
         NbFXlCVubr2fmtiYVHpwiD8KgScgRDjAzZI4Ixo+w1UXXao95+EjAhqX3fLNDa0HD0XA
         cQy3WcCu9tP+TY65iaBVlMPDraxaSsnBikko5qRzmg0Lq6fFWXYUj/+WBtk8sM/6wjlt
         S5bk8I+ajNexY1Lg3XXOw9yAg0gs1sLXt+ekYoFuMh3QMpzUHp6o0TLm7KMeRyGZJafb
         ND0P0pBvXVXXyIHqZL3ZHtNlhTvVslzqnOgyEYrBDQJ3hgImX1vhqCNZLo66fluw9svl
         hdEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QbywkVrHX2prAwQV71G1vOPcTCgIRDJIGJcsYhtIjnU=;
        fh=rGU4OGDzPKn4gePYbzUuYiPEpiZMzrs9b0XE47T71XI=;
        b=EH5oM/oMU1zv231g7yOvdnpsyRXAoZj5pUTzwfTFYSlq88RR9DnDa8QQVVSWn6sdtM
         L38OZTmO1jaKff7+0v+cxnqTg5JiYlWlImDj3mL5fpKvv1zwfD2AOC7cYL2SYXWi3/lO
         NSbHRvysQsV2jX+UIyaIMgORacV6mIDSQO4MQebZnaoOpA0nMgE/lPl42ltNgfrHz0Dm
         qLkCfqfC+96v+5/FJo0sBf0pF+tha4ULXdhGGhun/T88gCMFd5YNA4BqfcOM98b4hgXM
         F55wTKs8wy1beVjipkTxQRn7dSU7scAznS8UZN36gOPH4E8VOlifFzZ+FRMaHmKriaZw
         xd2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649999; x=1799254799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QbywkVrHX2prAwQV71G1vOPcTCgIRDJIGJcsYhtIjnU=;
        b=UWJudkmPWOB+4rJMV7kpryd8jECbSGeeulnGX5uSnNHkX9GJ2FfqbAWlKhb2WD18cd
         Myt+L47mm/x2EYTQauYTEHxnaE1OlieUK+ZSFwXqyaLpAUoBvWkBL8C/zhpy51FCRhv6
         vj5k4AKimuj6g57ygRRJ3V1huRvWBZ6IbcsgpdpyCrxh7Apivpg1KVZkTpK0Yk5Lj+Gm
         kXMyqYAOYo4jCvokdPKjc+2iPMh5FJZceFqlFExcM10UjuncxMABJ9R8SnVzfId4n9Rn
         M3uDIBRl75D6jUZ0fDMv1U4s/+NTVUrMKTp7XqwD+yEGaeU4/TU2KRo2LQ/M0GDrmPAG
         612w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649999; x=1799254799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbywkVrHX2prAwQV71G1vOPcTCgIRDJIGJcsYhtIjnU=;
        b=kYarWhIFwKF4mZhlkXNsqImFtIaPvhoLGDtsHdGEmYjEsaUnIzoD+VAYssy0dUL0t1
         LUilZizwQ8zhMdcZouwueCgruZG4ajuWNKra5IwyvUKmGlTDRaaYTzlw6hXJfwriQmH7
         bWLwrzLYCPRhbk1IwJETz/597Y0PnjH9bvoEHA0CprCiZwGC3rRdMzIAf3pCeHhD/ZO2
         lBy0EwIsqQXRiq2EDMqGN1APEzfNVicMP9B3lOsFwEBz61eF5NJN1ynQcnWoLZDO1Jk3
         mZ/CimWhSsbvan3OA4VfYWR5hG/QUhC4p7h6VzGHTm7ZBj+H+zkZEzdpm/0aUmj7CMUw
         g3JQ==
X-Forwarded-Encrypted: i=1; AL+hErEDu0++gZfPU3GX4/L68gVLAP/s9UownPPR6xPI797lMuokqgbBTuRlmQ8B2ieGb+4vgKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAxdd5potHnqpV3ximC8P49YPi19bho1QiDqNzzYbyM6tHCBk2
	9f15ftYzxJtS6bR5XAHZ9XWPO5cGHtbczyE4w8/RvCLzw0+z+zafm9rQIYbk8yvRfWeen4397bk
	vE6GPZMHmu/b61UG8wOCwTORY7HqYQQ4=
X-Gm-Gg: AZFdTZdM0kGJpp5kcuexPAEqcblkFhuZZ5IrwRp85TcQSUAEIWZvq6kE7VmabSyQ1rJ
	Z2LoY9sVKf3jOCx7RGIVBYt0JETVNdD4Ux1dCFivP4kpq9TtyHBQmN7WzInW39sDWiKMqgYiCdB
	ee+0gSN1Nbfz99qNX5p7ZWTpl99YTcFc4smmpz+jI9oJh4u57mfmr5AAiJdX06NurxoRv2LYmRw
	rsQQkTGBwptROpZzCOI0bSkLgNTYoV5FaRAHgkLaBJWAFGnl5khUHW6z3BaCAY8cre3fbdknVWm
	eOgF54YA4e4lyCX0Xc0EUiVlsjFemlXRdL+PGlkF1bZoV40kJnoGOTJTKxmR8PgWmo67HxXiX56
	DxMwgQW02KG5jTrYm/2WypcC/nk4DBk6KEaVkGPEHbgYGYlOVlaQ5Fm0CdozrEBh+zovRTIB2D/
	wN7WY42N+r03xifuFLUgw5BhmYuVhSpAHaB2H0vBSuKoGqasCz646wtceAWSPlojyAkxyyLQN0U
	1/iUp7M9uGrGg==
X-Received: by 2002:a17:902:d58a:b0:2f0:6576:2817 with SMTP id
 d9443c01a7336-2f772371768mr186796495ad.54.1798649998884; Wed, 30 Dec 2026
 08:59:58 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2397.git.1798255681328.gitgitgadget@gmail.com>
 <E4BA6859-4617-4446-8FBA-06F8286FB0F2@gmail.com> <CACTEQEmrW35=fUAunMymh8mjvr711Y3y8KRXvO93sPOC3E5GLQ@mail.gmail.com>
 <CALnO6CATTOVqDqgspExSC7HttSGYKXgw3-ZTKpkfcQAqp6Ef+A@mail.gmail.com> <CACTEQEmcpAEnhXZ3c74R6vPtsnCWsd73n20EiFC69-866JGW=g@mail.gmail.com>
In-Reply-To: <CACTEQEmcpAEnhXZ3c74R6vPtsnCWsd73n20EiFC69-866JGW=g@mail.gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 11:59:47 -0500
X-Gm-Features: Aa3M54pHDS0IhXvAj8qtW2PhrXhTM99yoZ_5l7QXiPEa_OaVsbwmelyaPJk2ZS8
Message-ID: <CALnO6CCq0GLWT3t2peKC0zS0bLY_Rw-1SxR4WH0QOdFFaLy6wg@mail.gmail.com>
Subject: Re: [PATCH] rm: avoid rereading trees for every path
To: Sumit Kumar <sumitkanpur2005@gmail.com>
Cc: Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 4:32=E2=80=AFAM Sumit Kumar <sumitkanpur2005@gmail.=
com> wrote:
>
> Hi Ben,
>
> Congratulations on the newborn!
>
> > we repeat those reads for each of the 100 files?
>
> Yes. Under strace, "git rm 'a/b/*'" reads each of those three
> trees 100 times before the patch, and once after it. I'll use your
> example in v2.
>
> > But I may not have understood the original sequence?
>
> It already checks all the files first and then deletes them all, so
> there is no read/delete/read/delete today either.
>
> > In that case, wouldn't the gap between reading the "c" tree and the
> > last "c" file be even longer?
>
> It can be, but a tree object never changes, and HEAD is only looked up
> once, so that gap is harmless.

Well, I don't think we were talking about HEAD ;)

> What can change is the file on disk, and
> that check still happens at the same point as before.

Great, sounds like (a) the current sequence is all reads + all
deletes, so (b) this series just removes some duplicate reads. I
wonder if we can make that clearer in the log message?

> > So perhaps the concern is that "git rm conflicted" must work in this
> > case, but the diff-index check would say we can't throw away the
> > changes?
>
> Yes, that's what I meant. If both sides of a merge changed "f",
> "git rm f" works today, but diff-index lists "f" as "U", so we would
> have to handle that case specially. And you're right that our side
> normally matches HEAD there, my wording was confusing.

Well the wording was confusing because there was no mention of a
merge! Sudden changes in topicality are hard for humans to follow,
ahem.

Rather than make me play 20 questions and put on my "guess what you
mean" hat, you should try to spell things out ahead of time from front
to back :)

> I'll change the commit message in v2 to drop the diff-index part. The
> code stays the same.

I don't think you should necessarily drop it; it sounds like you
considered the previously-suggested fix and rejected it for such and
such reasons. Since the same idea may occur to others, it is a good
idea to explain that, as I said, you considered such and such idea,
but it has such and such flaws, and so you went with this other
approach.

> About the manual: the text below that example says the null side is the
> one from the index, and here the left side comes from HEAD.

I was referring to (from git-diff-index(1)):

     An output line is formatted this way:

         in-place edit  :100644 100644 bcd1234 0123456 M file0
         copy-edit      :100644 100644 abcd123 1234567 C68 file1 file2
         rename-edit    :100644 100644 abcd123 1234567 R86 file1 file3
         create         :000000 100644 0000000 1234567 A file4
         delete         :100644 000000 1234567 0000000 D file5
         unmerged       :000000 000000 0000000 0000000 U file6

and:

       6. sha1  for "src"; 0{40} if creation, or if "src" is from the index=
 and
         is unmerged.

    =E2=80=A6

      8. sha1 for "dst"; 0{40} if deletion, if "dst" is from the index  and=
  is
         unmerged,  or  if  "dst" is from the work tree and is out of sync =
with
         the index.

. Since the blob is from the index and unmerged, I would have expected
0{40} in my example, I *think*.


--=20
D. Ben Knoble
