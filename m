Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796483737;
	b=oYpJ2o+U68HND3qgvKDRQE3S0iA1hJVRALNjHirfVQ3IIR+l9dLyEJzLLjpV31Nl9Hj1
	 qZEFPKJibtNFew01MOIxicIHrl4ZHVi3DRGMuUuXTSzwanAaDc27/oK7tFaUQV1HG0eAi
	 mVwF2K1qLy2WpK6qA6zOeZqoF2BoNFwhrwPofhW54k1s3bUgfwA8bjH7hMY5LrvqRbEGP
	 mh6r33ed1Mv8gWe++lrXb4NbkVlJLp5Bb43L0SOGDfKtR7I48JP+KaLT/2sz8EJub+/9R
	 /3V+mLTVYcf0SmgR5kgaU9BM/7SOAkM5QOAfHhACfQwv1skjUtakwRszj9MnDLXMT1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uefePMlobCgDh2cUS6oeLZ4pHV6VlATqNoaIhA5arWg=;
	b=rTSEMeLu88tS2RwEhiSHpaP+xInDJw2deUKB7bDo8JEuY2R3gfxjr2xTOgjO+9jQwHHJ
	 QygxoriFEhfKD2RmJ/qnC/hfDx4zuepyfIeT3sJ5PmyT/jZSN7IFwIAjztVxGbYMDMb9s
	 BBUVbvAuhiiFM3Oiat88QCpl4y3UIZS1O0QNQVN9N7LMDELs2dqaV7Sjdd6dRFeOPBWTa
	 +Elenc011Qmje1sXnL6+wNmYQVxRRW5WbCDe3HZV/uwmCpQp33f4PeG8+wMG6yGwcjhhG
	 RSxeYCo56E7ba7cqEmDQPXUEa2xxiumJ+4Fofqab4T0ArXg+UtNXmJVrvffCtgdH+mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpaAgJ4p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F48606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 15:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F48606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpaAgJ4p
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cddac941ed1so843162a12.2
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 07:15:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796483737; cv=none;
        d=google.com; s=arc-20260327;
        b=G1Hylp/JM8vTRa+8mumUh9wioaju6StIcDxPpRw4dQjImuG+rZ7udgay2fwIvZQwA7
         vUDUaoh01LVrp+xoxpCVIJf+liekdkMq7Rv85MbuQ53e/joYduvCaR3IXg3m3u3v+Vw8
         0mmuy/zRRLbKluN/dY/7y27sf6D6y4WbMH6ztXYxk1IdfFZh0cM1kW2fwmloK+k8C3sF
         3WD/Phz5rllWdzb5uFi9axMrAveCkaPx1nR4kXcoLC15nSN3eJEfEqUnunOe/TNfqCvB
         hz0fPHW0vPCPBvGJ2DcUNZ3JNsMPEYWSgRjPsuQzJ7LxAbBH82FgsxqoND7OBuR1eMLT
         Haww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uefePMlobCgDh2cUS6oeLZ4pHV6VlATqNoaIhA5arWg=;
        fh=fj9YZPKUCNF/ODwLcCAkNWYqocYH1Bd2XnzDBZmcyn0=;
        b=c8ucn3f4UkKN9bXHi2GUFI53GvMNn94lZOm0l3aWG6QBeNdnurH6GB5jshIsjT8AlL
         I84XO21O440YD+b3iOwTP1T2eIsueGnoOX6pc+wvz2c4hwhfs1yJxnc7BhqOj3+NK9g8
         G3X3ItjsLvbr6SzMN/028E/43RayY0dFz4uZRiekH6r5IiY5R1ko4+VNJCbKfIXRlez7
         x20eQd3Uop/wej9na+DoZNKElb3gw657KWFPybnpBwDULRj6wqreZIoMVIHpzLrPnMYK
         LwpfLnNlUM9mo3RCGxFz+vTiaA129dRpITLY7/at2xK8zXPfUO7lO6F+m+ZUOnS4Gh7F
         uj1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796483737; x=1797088537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uefePMlobCgDh2cUS6oeLZ4pHV6VlATqNoaIhA5arWg=;
        b=PpaAgJ4pjQ9fdO5vj4XCXNVGX6u4vlDs1MerK8jmaN67lr0kIDWLQ8zcHp672fLPww
         kLBF8/C319oE15rAd0wpHATAgHAQlZPmZ3v+gmyIEArqv2yHT70Y47GJqfD5bdB3kAnv
         8dszNTcHBmfStsWYm+bS6K7oNwsjVJIkhexFEu5rhpzQeivgATvU3n2xYvLxdR0QGASI
         mnD0ynTi7m1fi9EolEtgCDSJcUdBnCZME3cXyclAU8xtxTBenrizxkuZpDJYkmTo+xNX
         xFfmrn6tGUdmxREY2pWr9SjP/0T0JS4gKMCRVg+o8F95eH70qhZVY1FNYwdpAgNp4O01
         jylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483737; x=1797088537;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uefePMlobCgDh2cUS6oeLZ4pHV6VlATqNoaIhA5arWg=;
        b=orQYcuiv+u96WP+k+QpSneqFIFsNnMFrihgvb+ZCX6CW+v3y6FSmWt5AaniTu/HvBb
         APTOm9+vHv0krugxMdogSFUhrqmvDUjI1J9M3dmLy2xEkAeoomB4DODKwbz5l+hI5rhD
         iMPdnCTJzJsRWxXo0ukZCb+1s+Toi9N35LoMKQyYNFnDrdCFIkaA3VvR6UyK3GMIj3yq
         9HUvsjfJN+ReEB3RgyqW69bx58oR5Eks1fmCPUMfwC+fkyWQyuKgA877NA/ZdD8kDBLJ
         m4O/W4ntiMsRyxdVl6LNotS/WWRKwN7sFuajJk2+Lq5NvUGIQGdKqYfRu6QUtsGmBIa4
         Z+iA==
X-Gm-Message-State: AB4q+uHz4/reyr8FztKn8ix2egFaXndR53k1Qhl+bYVtqRHm+ed1RSKq
	EaLSvqw0B6tWYLC7Vh2yeRPRJlc7vGC8MBgp5NQskhR1NwMQx/wIxt5IM9G5M484cyOWZEfPGUV
	SS5LHS69Gpr7Ge1Zk5XIDUtXqHAOvnagD/w==
X-Gm-Gg: AZFdTZeopsAgxyrL92SqCnhmJNtiuKUvMc/EHf88bapHw0WT28kwTzVXKxUFL8hH0kD
	JUqamicwzrRb7vNJqJwMWuoYfrm40YZLq3aXSuhG8TPwu/IMgGs1FGBWxWLvzL/LDmv+TXZwbOz
	64IePT1ZkPjo/DC7bVPPBL3Ji0TdvYXAGUW3bxDW08naNNTuW+SRup06ZNfjfEpCMQhMtqkJYO9
	1nqCCPkbbpuqptydFXQbwSaqB7KNFVu6pRrX3ZIcxE4Nym8NeYld/6psCCXGwd+Ks3OUQfkuPi5
	fZhuMUFAKuvcn+d/sUlUBO8ynykOvN2BLblXaqqrg0RgvPjbA/7dajxbhfanpAJwBo8zy7DyUpL
	LenXEBXgPA68oZaaOdBOunmBS7483HFwjUt6uCy7DQ+ziMY+SILjnsVGOHnJyyPNtCzVaaKSbMA
	p6TLtTvUt2SHBC20V0PUu1b+YYptUTUi2NY42UlfN+Y2NCCHQkk3363hLgA7dm8aZ0
X-Received: by 2002:a17:90b:1e42:b0:3b0:ad59:7199 with SMTP id
 98e67ed59e1d1-3b5e06538b0mr4878476a91.32.1796483736692; Sat, 05 Dec 2026
 07:15:36 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2349.git.1796455144.gitgitgadget@gmail.com>
In-Reply-To: <pull.2349.git.1796455144.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Sat, 5 Dec 2026 10:15:25 -0500
X-Gm-Features: Aa3M54ruHpMrlPHW2As_R3rjthGqVEehqLx66qJjoHn2aZuBZuQxdyOuGkCHjZ0
Message-ID: <CALnO6CBiRa4JWCf1mox3qTjPJhUQb4FepdLhATMA0SPz4GsgmQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] rm: revisiting --staged and --worktree
To: Adam T via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Elijah Newren <newren@gmail.com>, =?UTF-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41jIER1eQ==?= <pclouds@gmail.com>, 
	Adam T <admr0805@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 2:19=E2=80=AFAM Adam T via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> RFC: I'd like feedback on some design choices below.
>
> rm uses --cached while some (newer) commands like restore use --staged. I=
n
> [1], a discussion raised this confusion, advocating for an alias. Junio
> objected, saying it adds nothing unless rm gets a working-tree-only targe=
t.
> This series introduces a working-tree-only target for rm and aims to rest=
art
> conversations about a wider push to --staged in user-facing commands (see
> question #2 below). It also makes --cached an alias for --staged & preser=
ves
> existing default behaviors.

"git rm --worktree" is likely to sound like "git worktree remove"---we
probably want a different name? The concepts are similar, but very
distinct I think. And yet: restore already uses --worktree, so I guess
we're going to go that route.

I'll enjoy the consistency, and I don't know what *other* name we
could have used :shrug:

> Open questions:
>
>  1. How to handle git rm --worktree attempts? There are three approaches:

(This must mean "git rm --worktree <submodule> attempts" based on
[1/2]; better to be clear.)

>     (1) remove the working tree & keep .gitmodules; (2) remove the workin=
g
>     tree & remove the .gitmodules entry; (3) refuse the request. (1) coul=
d
>     work but it duplicates git submodule deinit, (2) modifies the index,
>     which is probably wrong for a flag that aims to be "worktree-only." I
>     chose (3) and added a hint to use git submodule deinit instead since
>     that's the more explicit command.

(3) sounds right to me; it's convenient that git-mv, git-rm work on
submodules, but sometimes I wonder if it's too much magic ;)

>  2. In [2], Duy stated:
>
>     >  * The patch 'rm --staged' is dropped. It could come back. But if i=
t
>     >    does, it should be in a series where commands that take
>     >    --cached/--index will now take both --staged/--worktree. Those a=
re
>     >    'rm', 'apply', 'check-attr', 'grep', 'diff' and maybe 'ls-files'=
.
>
>     While this series only introduces the feature for rm, I generally agr=
ee
>     with this. It makes --worktree and --staged the standard, which reduc=
es
>     the friction you'd expect while using Git. I have the bandwidth to pi=
ck
>     them up, but I wanted to draw some feedback before attempting it.
>
> [1] https://lore.kernel.org/git/xmqq4l73ztxf.fsf@gitster-ct.c.googlers.co=
m/
> [2] https://lore.kernel.org/git/20190425094600.15673-1-pclouds@gmail.com/
>
> adam torres encarnacion (2):
>   rm: add --staged and --worktree
>   rm: relax --worktree-only restrictions

Small comment on [2/2]: "--worktree-only" in the subject looks like an
option which doesn't exist, even though it's really a hyphenated
"--worktree" and "only". Maybe "relax worktree-only restrictions"
avoids that confusion?

>  Documentation/git-rm.adoc | 41 ++++++++++++--------
>  builtin/rm.c              | 71 ++++++++++++++++++++++++-----------
>  t/t3600-rm.sh             | 79 +++++++++++++++++++++++++++++++++++++--
>  3 files changed, 150 insertions(+), 41 deletions(-)
>
>
> base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2349%2F=
0xABAN%2Frm-staged-worktree-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2349/0xABA=
N/rm-staged-worktree-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2349
> --
> gitgitgadget
>


--=20
D. Ben Knoble
