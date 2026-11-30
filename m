Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070146;
	b=KkgUDlkNMTlGae4dJJBQ5tt+sxA/0iOD4vULM4Ic00/Uls8c9ZsaHh7PMcXGWcw3lm2o
	 0kMhCzQq0bbSwt7BqI6zwlSLfBaujDP4KfFyekPr7ahFyTQkXAZ3nvxb4psdwuBc+21C7
	 bxzCmOh5UTo9bqzkPeT2hfvVLxeu0QbQdxuZSYELijUdZRJPjaPGo5j0doXFSHi9K469N
	 KgiIS11Ez1hqQawSn/kfs4HM96G7CaZqBDCH0SoBUKDnNfCKJIMq7gL/gvG5T7Ly7vFft
	 uDe2e0XCSW9DnmeTFTf90AnNGh5MV1KG/2U3nKPVO5/b2aV6ScmQNSdLNr7Wwvpaxmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=G9/rXVznNz7W2YDnbkeQYEG1OVgOPY2EJVKjkUy6jAo=;
	b=ZXd/jpxruUVMBkZOveIH/q3sn+QO9N5fXZtrRg+CQZrTygpuASJSjWRrJJG+y9OSMd9g
	 KNU3cvREIduVTq4lcm+evFtGFvFqpmbtWmEg8UUWWbWSOaSgj5kipB6h47l2ghpX2K6bK
	 CxAKHDkG5GPULG51Wynry6YG4+4LOi691awdLu2P2L+T6DaQ/UKHizS4ovd/0U7YF3e1i
	 5Xw4q6wnwKiJqF93QV6SfR+lUgdljnADUbzCwlrEM68G9rbHSJEvvRhNaPW1wF3gklWVk
	 rOAMjoaAZweqS7i8lUkOcG0+zihhdTei0DlnV5uhGV6f8F+PkyR417SLPqDWqQrNM2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqe+MhMS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950B9606A31A
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 20:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqe+MhMS
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso10237417a12.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 12:22:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070144; cv=none;
        d=google.com; s=arc-20260327;
        b=Y7InIAgQPnkLwVLknsZeG8N0HN/eAFD96tz09g2J1KQrScmRABEvcoPa3IaCNH115X
         FrpPVc9vp5tb2pdUQu22+NBT0JmBw6fBEjXVtRqYD8XiSBeLkKyc4zFtP2KtAKWDDk47
         Z/THYhhh8IflptaEZS9DLqne6vox+rlLeFk/8QoULP1+hvRUfZeFYKRqhNmThsQ1pS5h
         CSFaT7tnAJ/r7PkCooeEkDD/t+G/KI0l2K2goNxdKHPIBJEjQRugu/ma/Slb1RCERo9u
         iy2SRaGv49wXqzGwsOIWmpJmbSLX6k5uPdPcAasdJxn7KoN9Y9dqxQq3f7Y5J4YUJMJY
         CQpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G9/rXVznNz7W2YDnbkeQYEG1OVgOPY2EJVKjkUy6jAo=;
        fh=H0BV8gbW+vmlC+A/qLD0wvx92nneZ2sJXlAyqm/wX+s=;
        b=HK1fTClBtTDFfUJgW+JmXWAgU/JHwIkHE4RIJnTIgKjhGCWb5i0Ef/d3zdlJKMohTM
         JgmeCvv0C6Mc4EMd7jXr1P4ojPYtsD/l2NzO1/rtNvK3otxf2WDrGQFQPiLJpfuoboSF
         5/1lOpAyLhRxetYtk58dycEkid22Ev2LD/XdL4fbrpv3NtpirdIfYy6DotE9E7i3X/By
         dL4s627eDx17vwsuUR1B1OpHikdavePcoUXsu8uh1bouYqOuU9AwobckUSSaOaOJRQ7w
         rHtPcPifrZecOCIGVyukTdqpHUrwb/apcOJrjBPRk6URI451b87uIdR3fN+QtXe6YRM3
         YmIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070144; x=1796674944; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G9/rXVznNz7W2YDnbkeQYEG1OVgOPY2EJVKjkUy6jAo=;
        b=uqe+MhMSyM9AenEnC6n/5oWTIYcpY3kBH0+tjPjX1ZFeQlN5cNXzsn+yuE72sX3Tt9
         Vpix3a0rulIXFU5bp2P1Hu8bc7k0UMWoq5kHa9jDJrVW7IMbfcg74yMzX9Ri3SQTPyVE
         AJoHSIgtBClV82SFeGzKyvP4PtEvqsaSJx5FezQl0KEkhzx85mrD8PRPKYSXhuMsoX7e
         s5Y1UmMlTHmc2Hu+7QlogA2UaAO3suyaMk0QrfH/Jz41nsorwkbggqFcLPOaQiyqEkyD
         YPMyu2KkrYbFOSnEYr7vaDsP7DF8tTC3Xvf1OPCh29tQyS9dN4vrO2+Birl1p8A7i3bX
         J60g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070144; x=1796674944;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G9/rXVznNz7W2YDnbkeQYEG1OVgOPY2EJVKjkUy6jAo=;
        b=Up4VM4xTLmYsW4ChJJRJ1imMtUl6pigcnckwIxhjuzoYEOTMYrEW38liEx0bnQT0C8
         jLUrr5kjMqhsUbo2YrsbiI305I3WoWXTTIClIHpCHb9xHkgRGpMT9fh8+74sw+IQoga3
         wXD+O03DUYFmthaufqceCDU9yKoqa/spamZgMIayryhXU279hzbBlZmLlBmWIEnHl/J4
         XQooNiGFWeLP6TTV/xoptFsmkM3d7V0ConRWj0ONf23xV4UWUZT33l4CINJcmSVWFHc8
         oa+AbMhgVasnxw9uGp3Qj9CjDddxumaL3mP99sfLDryh8STXFgX/eqsiP+H2AbcfIdkO
         4z0w==
X-Forwarded-Encrypted: i=1; AL+hErFl+PUy3HJOV2KIYoLN9pQeXe1z3hl6STeRVenOyIEzPO0xo2fDzUPwgVMLHjLtQPWQifc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fzB5fHpY2ZO5M6y1EXYWmNf2UkMnzszKG/O41GntsEtugOTE2
	rcQnAlE72THlOJ7cLpgYW/t4FYdlrfcXPEZ/2D33RYrd5uEDuLPWlviNQoO2O+0KFZoifoeLeRt
	+rL0SPOLiLIWeJXKoc2aicFVGrweO+Xtm6Y2y
X-Gm-Gg: AZFdTZdIrei/N2YE9boxhd7UK/uQIDyDUl3yJyOj5VlgQb4lICnT4fhmOl5MN3K8Rpf
	N0rZtGuvfklapMLtch7W0sNKnYl00QToZXDAzPZq+XjoVs+yyb1jR+k4iad1LFSI4m2R4v1Jd4m
	kDhVVvXmB6t9bhp31XL6nR6gPygzwRRXpcDD/uDzEMZOiZVSLqu6VePhhm+qGB3ICk6llIu1wkC
	+Ao3TFRoHmOwszTcnmYO3GYpn77e8iU1oRa6VGzAcg/YHvyJTeICFowX0pZB4B9JzLt4ZCsm9rg
	mu6HEF92UVtbZj9fJMdaE4ZzWUhy7aJZKKLDFBWF64ut50Cs3UldOFPXPWLDINbwpfsXUhZ2bo8
	PeSJA1Jw+W3VxxSOag3zBJayvDANT1HZkEqE57R74xGN0ZCVtP6/Ot+9ojQ==
X-Received: by 2002:a05:6402:2807:b0:6ba:659c:8cb9 with SMTP id
 4fb4d7f45d1cf-6bb1f5f06aemr14325472a12.8.1796070143819; Mon, 30 Nov 2026
 12:22:23 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
 <pull.2425.v9.git.git.1795184664.gitgitgadget@gmail.com> <1f922a00344f6b86dcc0054b3117f1bbad247810.1795184664.git.gitgitgadget@gmail.com>
 <xmqqzev3nue9.fsf@gitster.g>
In-Reply-To: <xmqqzev3nue9.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Mon, 30 Nov 2026 21:21:46 +0100
X-Gm-Features: Aa3M54rHDCAoGQFggqHJh7QzjqBwhp-b6M9rdWn2NNdHU5I0sFi1UCb06BLH38M
Message-ID: <CAHwyqnUc19VhV-NWu0GdK5Q2YT01u7ufn2CpSaq_mcpyzupMhg@mail.gmail.com>
Subject: Re: [PATCH v9 3/4] branch: add --delete-integrated to delete rebase
 and squash merged branches
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Phillip Wood <phillip.wood123@gmail.com>, Jasper Mayone <me@jaspermayone.com>, 
	Tuomas Ahola <taahol@utu.fi>
Content-Type: text/plain; charset="UTF-8"

> > diff --git a/Documentation/config/branch.adoc b/Documentation/config/branch.adoc
> > index c2acd89c99..be9b296bda 100644
> > --- a/Documentation/config/branch.adoc
> > +++ b/Documentation/config/branch.adoc
> > @@ -106,7 +106,7 @@ for details).
> >
> >  `branch.<name>.deleteMerged`::
> >       If set to `false`, branch _<name>_ is exempt from
> > -     `git branch --delete-merged`.  Useful for a topic branch you
> > -     intend to develop further after an initial round has been
> > -     merged upstream.  Defaults to true.  Explicit deletion via
> > -     `git branch -d` is unaffected.
> > +     `git branch --delete-merged` and `--delete-integrated`.  Useful
> > +     for a topic branch you intend to develop further after an
> > +     initial round has been merged upstream.  Defaults to true.
> > +     Explicit deletion via `git branch -d` is unaffected.
>
> Does the deleteMerged configuration variable affect the behavior of
> the "--delete-integrated" option?  Knowing how the feature evolved,
> it is understandable to me, but I suspect it won't be natural for
> mere mortals.
>
> Perhaps a single .deleteDone variable that governs both would be
> more future-proof, as it anticipates that we may find other ways a
> branch becomes "done", other than by getting merged or otherwise
> integrated, and when that happens this variable will also deal with
> such a new destructive operation.

I thought about this some more, because I'm sketching out a
'--delete-merged --remove-worktrees' follow-up, and realized that this
will need to be added to two places as well, '--delete-merged' and
'--delete-integrated'.

So it seems maybe it's better to not have '--delete-integrated' as a
separate thing? Should we unify it now when we still have the chance?


Harald
