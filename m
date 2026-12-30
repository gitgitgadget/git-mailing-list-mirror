Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650929;
	b=UO1JzoqY36iD8qJFGrD3OnY21DO9miyHQwZcUcG55uyeOjhhYKtnWiZP0wA66iTBje/3
	 +SK9u4ulL67KoeaCSewKcI/zrxuAX2uKxoxEl0ggtZ7rq2w7+ZfyOI0KT+mNdEN8Dax22
	 9r0GJvC50R/p361GSwT2Ibywy6aCDTW7XEsPREG3fLiN3efXZ6Ls8osQ+yTEBrfdWyCOe
	 diRlFi4Hx+wxTkzGWmk7Kdr9S12pPH+DuT5F+3q6Q5LCM1lRvrWzwOmAjRROKQ7+Ca+WJ
	 sDCxSbeWEL69+zt9907P5hJuyRMvWZOF/2HhWVNXqEr6SHMDEV52rdV+u+2173ytx1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EgsUzBOSCQNN17MUAkkOCpmvx4saGEJyzVjI2ADEv3o=;
	b=XUPnNMvHc9mPiVRrkO2ILGJMnx3XFMcx8Sd1s32WJ9UDaSOLN6ybHsQ/WUHE+kXMcjX2
	 D1SOClhkh0AuRoeOiIuvDpZ1s6oNWD18SEoK+vMx8knVhvbUVH9m5jgYsrIcp86+hyvFh
	 NZClh0UUv6GKSu61LF1kSyWw9jrD0tdquKyu2wQTr/fxqiisl+TsSIgUE6sNUafOirCd0
	 aDk/F1PumAVDWwzx7JtZhuuAkaMsRt+u9YLZ0SDBLJ5ugCtjad5upi0rR0PyXcDrtnW6I
	 hs9jiydm6dkbZspc66Pb5esKd3JMMN9/GMOimcJaEzxzltCqyLdw+phNKiVCJEt0A7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeTvLby5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BDB606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeTvLby5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2754457a91.3
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650928; cv=none;
        d=google.com; s=arc-20260327;
        b=i2naAsFEtBdLo2CpL76rmEOIFnjN1M3NCakvLvtG777JjuN+LNgCXvhVCAi88RMgud
         WC9LxJTjJlZrmy+mhgBn5GYhJsbNj8NkEaaffRTd2pSDKGWFdx2f/wHXcZtJBmQiSYNW
         KAKJgK54WdKbj6HDdV5LwAY2TNkauQcYQpT4JMuwbMa4t3ofL2eTrosuGUvP1hrkVtBM
         tkxE0aXXUuxqh8a0wz1t29k5DsoeMVSr5ZyYfhlLbklGZL66UZOPp78XcEFXixHOs9UE
         E2nL8YsJLinptPkE3QzC8sC6aONwQWZqTsm7SYlfaKy6nliXLECcLwXfbUfGzpXyi15F
         UF1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EgsUzBOSCQNN17MUAkkOCpmvx4saGEJyzVjI2ADEv3o=;
        fh=PAG7FjdpHfdkvp0D2KWNxEcPfLpW7j7HYJ+vcLLE6Gg=;
        b=DS54v4F5VWi0p8PccNgzC5yjbJ01dM5F18ZRKqnPXYi2jD+pKMCn8sAziZUkEhXnV/
         GNxYt8sXNqMmSwKMkLpdaKwXmrA6+gzGORh1XUWw60bCXCQpW0gkmwXYbWTFRLYeKkiy
         7qHyf80OzDezIkX/FRAf+FlAos4NPdnM4hxhFTtQiX9mBt7Kbn0jRaWOttZg1oVeD9g7
         DDz1DOmR0o2y4XSRy1qj5SMsmjpd/EuencvFLIVT7mEsjYHK37375gXuHBcUt9y0PAKS
         wJsoJasN5NqU4sCCkBNBz2WKUS4IS1gIT0+PRv7gDDIifdRjBapCrF5cPxZDQJiOtawS
         7B1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650928; x=1799255728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgsUzBOSCQNN17MUAkkOCpmvx4saGEJyzVjI2ADEv3o=;
        b=YeTvLby5tFonwZa6+USJ7qvAagMboQb+TBBt1CNlzFOQKN0JN75rJzx/fYA8aHn9bv
         cxJ+PrlQfPnlz24vvkl+8zv2CWsFW4tpE0V1gHh6Rno8D8w2dTizMjOI2O4ZprgBsiYd
         4DT+kqnH4jwCc0volcRWv8/YW9u+mTJ5O3dinhu66jRZekHY0tgaE9to48vwTB9iXb2q
         FWfw5fHvvc3acSxRHF5gx0t7uLPkeUFmo0R3mhiKEnt9hFHP1Stl/7TIBFJNI4Vfjiih
         LqaT3PAYYO6mHKQq2gyCmd5IvlCT43I1F2A0VjP2jbTxr7qxUTW7CCKmHuREppVsBrnN
         NLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650928; x=1799255728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgsUzBOSCQNN17MUAkkOCpmvx4saGEJyzVjI2ADEv3o=;
        b=JVQtQhkMYYYph4RzCIQtQzf3I9oSfM6o8ZJqbEp0GX5CsjGX/Wb8PrMANKDXPMiab8
         qneoQsiTLxWWAcfRTmZ7KMLxjiwReNKgJYlR5voq6SL6rmLZpWItlBrDCtPOL4LG669I
         /xNV1yRpFwkxMe0jcgGeoAa0HVhxbxGdpbOBv2JcSUJFKwoFaNXe/ZQk4GMFC7KXdjP4
         hZf9vEJmJB8pK47HPOr+/RLjRMaBg7kgbsJd3rrXNhHM/ngIATl+D0MxYZbwStqtNFed
         1vW0SlcLLlU5drvvGUGmHexSExLnjOtgyWWz9ELN5F4VkCkDk4DYG8uGmgUJi8e7oO4g
         dMcA==
X-Forwarded-Encrypted: i=1; AL+hErF9Zmuv5OlwOblR/aRYeh5sRAnWS/SXURaRqhgctryowMKgmt4hNk5gVZeWI+USoJLaq4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTQimf19BoIRFDSDD3+Mi7Oz25kUYlJMT+Kuh2zgdT2ziq8AJg
	rlHfeLXBGUQ5sN756J4lSNpmKmCDZM+X9J94LmVgl7vTisof91o0ju4om0m5HdTTFF79fRlpjPj
	5ZaocWn/HaeJWzTu0W8BXTiNECfa0NEs=
X-Gm-Gg: AZFdTZe5e5LKOFUPt8LM3YhmTYC8mBsZMDgi3dZtKkJJgX6wp98VHmZZeGzFnwXvEZX
	WwfMO8Dp/GwxLVM5ERjZ9sierCHGiyD2XuD3CyOsoKyXuBz87+6PNfMz5L062jYlnnBSKWUEmSl
	IaoYl/Fyb0tQFxQMDXNtTLVGsZnhx8CkF5qyeEXasjhsyTBKuYS0k+XIg5dZo60PdGpA/sJ9Brp
	xQz3Cl8gE/s8v2FmlK2yxtykV5EP//UPnKNyxZzjW/DkeK76RrbFI7qIOBkXUzaSHyn7C8gbXZX
	T8SVjXVRoj75u2SGJmd0Rx25DsPmO9HGukuFBx0QTa7VntvNh56bzFnNZp1DUlJi3YX5gCbEjRl
	111CsR08+Z1ea5/lmnY4loXgpcb29VuMde/qiuq9sM41xiipDq22Cb5puBwFShkypNs6WquJHhN
	ErhMpZqBrsYhetc6yVrvcboky7UhkxuZ5qwzVr2xQCo60MNbOTJAJju+ot2qwG8rqJ6VTK4HsL9
	8oty1OvDBsxqg==
X-Received: by 2002:a17:90a:e70e:b0:3bb:c3a0:bdf9 with SMTP id
 98e67ed59e1d1-3bbc3a0bf54mr21276646a91.18.1798650928472; Wed, 30 Dec 2026
 09:15:28 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xmqqv74v7ntm.fsf@gitster.g> <CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
 <xmqqa4m60ysw.fsf@gitster.g>
In-Reply-To: <xmqqa4m60ysw.fsf@gitster.g>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:15:17 -0500
X-Gm-Features: Aa3M54o5YKS8XbV7ZGQlDXoR9WSdX_Y8zVDamGLLOfeD3nQ3ACwWiE4Z5rwfKYo
Message-ID: <CALnO6CBWxUTqN9+sF0PsrkzPhQ31+kruXNjJoNac_6pRCLs3xA@mail.gmail.com>
Subject: Re: What's cooking in git.git (Dec 2026, #03)
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren <haraldnordgren@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:01=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> Harald Nordgren <haraldnordgren@gmail.com> writes:

> >> * hn/status-compare-branches-default (2026-10-25) 1 commit
> >>  - status: compare against both upstream and push branch by default
> >>
> >>  The default behavior of 'git status' has been updated to compare
> >>  the current branch against both its upstream and push tracking
> >>  counterparts.  This makes it easier for users with triangular
> >>  workflows to see all relevant comparisons without needing to
> >>  configure 'status.compareBranches'.
> >>
> >>  Needs review.
> >>  cf. <CALnO6CBD2aGg_wDZZsT-mWJ99MXYUycx32JfsK8zJXfcmjTBDw@mail.gmail.c=
om>
> >>  source: <pull.2458.v3.git.git.1792925493844.gitgitgadget@gmail.com>
> >
> > Let's abandon this, there is no support except from me and Ben Knoble.
>
> Considering how much reviewer bandwidth was already invested in these
> topics, it feels rather rude to unilaterally retract a topic like this,
> but that is a sunk-cost fallacy.  The lack of review is a sign that
> other people are not all that interested in these topics, either, so it
> is unlikely that anybody would step up to take them over, so I would
> drop these from my tree.

I would still consider this topic useful, though the lack of
additional reviewers means I'm probably in a minority. Sad, but ok.

> Is there something we can do better from now on?
>
> We want to see topics that attract no interest abandoned at a much
> earlier stage.  An author assisted by AI/LLM can however keep rerolling
> a topic with apparent enthusiasm indefinitely to keep it on the "What's
> cooking" report, once it hits 'seen'.

Rerolls sans interest are still=E2=80=A6 sans interest? I don't recall how =
you
age out unreviewed topics, but if "freshness" of the topic matters,
perhaps a topic lacking reviews should not count the timestamps of
fresh rerolls that also have no reviews?

--=20
D. Ben Knoble
