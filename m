Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650198;
	b=gvecO33tgxtbMjT5apHBYQTnuDEpaRxLYrbC9q3nYVOBCP3x1niaEnfXGmYN3t2tth0a
	 EQQbOqhccSgX80LJi2NLSQeQpPerSqXnJBCh7DvRdkN7GwpXs/uBTa4b+DTr6PWhKS4vP
	 tHN1dHSOUp3J2xztkJudW5LpstdmcmeYdPAdl4MT+UAC6OP0mJBmAzvwuuu+MuheKptgf
	 TUYMb2b3N4+MdZ198Uv8f/h6GHusNd6RHgT5AZWhqAebCDMx7QZL257WJh2Zcrx52Edf3
	 2/2S965NWrK4h8wChNi/Uy6mQLYtD3BnSBthPpEciNmfr+Cn0MXfXoQBrgRuCoWSGrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DTYns3YYbPMo61hZTBQsvdQJpiTgmnFLY73PkVW1fRY=;
	b=ha5MvRdIjt7SixS2XgnHWVRcVKG2Scg0eo8nBxg+0BJ/UpnmdKYXi8lLrY4HCCOXldPX
	 RFo5wHfIs/UjxE2QxDuLJaceAIGcOa3OP+ViIh4DpMzNvJDT1qPdrj2pT1REUTREDNHgn
	 gf8W4E2NH5mFuoVM1PstsQAjlN0/5TAe0i75cHbcpoMNOOiVVTjPmnEmxgdepU6E89Lom
	 qJfgpDA2l8/0rBaPMKq3E7UjLbDpb9/AJ3MvNoQDzI55WyTmRiE4uh0hsVaX/tcMof1Sj
	 LzJMKAfm+AU1qT0cFL0OeTCCd19Rd8zEw42EM/yBHKzFk+7rBGYlxGYDLr3rG1K4t6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oaw5mTKB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03131606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03131606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oaw5mTKB
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso4584090a91.1
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650197; cv=none;
        d=google.com; s=arc-20260327;
        b=SFlSEcsSt31aNf+GoPkGyaV1Q0qE/rpLHJxbecOtjzSMsAoPzJrgTTvF5kTrUHPEnP
         NTQitSEmdX2REQh54rU46nrdTWxW4B11dEYpmRWFkQQaZAp8WNktDPllkym8WtRYVEh/
         F896QJe/E9P47cxmNxcgIt/4aB3ARiv1Ad84d4tQbDeEn/tWuq4FRpKY5tMuCehGcNXw
         3Q1wmMxee65m4sTOpnla8PIriveTxmJXGHrJdn6WhrbYXL3AaSMYd0DbkaeIKzVXVdyn
         ShbGqzEVqAU7LzgdRCi0KciO0H2a4VgfhkIwIgBQ1Ear/QB3Wxu/wldJFYesBQJOfAJu
         lvlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DTYns3YYbPMo61hZTBQsvdQJpiTgmnFLY73PkVW1fRY=;
        fh=eVK+s8W1B31jsQptZiLbfPDnBsfsMYrVPwas0ktQraY=;
        b=o44jUseuCNKTfis4Et7g8dFgT22I7ZD4eoDPaOLY3nJwLlWtXHV20r7Zh9rCYuIhyE
         a8qp5+QEAR2UHVyrRcFSx8YZhbc2h/UVr6T4jPpFRmSsUgWezmPYZzoCyzAW6skm8gLy
         Dq/PShJV0BP6XrnzJ9FkQtykBrGTfR4oY7Qj/9BfKUpfTtmphgYAdW45M48UCdQpWXmG
         sX1VL/Wm8WG4s1LVVsVStHWGvfczLSEmhEV8TXd7V4mZBwf6iUsvzZLOXwrmQW8bO4o7
         Kg4f40B05wrUzR5+QZGJsxoLqGFCkZHw6rbWBqj6WembUmVOtGmV/PPTN7j6J3TUx9vn
         9LVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650197; x=1799254997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DTYns3YYbPMo61hZTBQsvdQJpiTgmnFLY73PkVW1fRY=;
        b=Oaw5mTKBHIFntjKzMseEuN8UhcwgtZ3eVNkOBnUnmkMPsmn2DnCNJlufTTO41GaZ+q
         ZoHiT+MZD5O+XPtsVNukJpUNRLMmSOh+sR2iHCjnIf55eqg6g2HyI6gu07vf3USIBVpX
         0NSO64u1lN8A3lMemuPdyi4X0pm+rT+eg/B1T6v3oc9yfdVcPibHlOYwrMKCqYmLLmi4
         /kTZoITydleoX55/E6bCyoB/sdyaqIk03spbXLHCUO2UX0uzG5saYpyKl1BjnsE3jdzX
         xBNanFOKrqd5ahfMFEPT15RTamGWIVY/x7qr4eDfS6lLNYNgK/zLHuAfx4FM0sS3LNrB
         GSqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650197; x=1799254997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTYns3YYbPMo61hZTBQsvdQJpiTgmnFLY73PkVW1fRY=;
        b=FfIeYCXysbaS203fTDclqgHt+ZnqybUHGZNPzQo6teDXNmebY4wVngeqomVAPl5hHV
         CJ8v5fCP2OMR4FeSSTh0vRhGUGcx/jhIWVoQg+SmLRo7CvYsQDsQ7zhTaC+b1/0xSDfR
         BjbwevDTrByedCRfA0/QbVUMAFv1/IGq3r+HMKYk5TG+0if51+6+kUsi91i9okv1XjL0
         qn0p5Y50zdfJW//UQwoGz0LDT2O9jsgbNHTO8jwUb8um/WAWY1BYWyZp/sUq19U/EF3Q
         2Zh2zXEPoEDfeQv+3UCA9NYSzuwSBrE2IClE5Ca1+75sH0AlVcHX4yhsa0C5xw81ZvDI
         M1tg==
X-Gm-Message-State: AB4q+uGstIBzY043xP43mMuY/jn9ANJAfWKnhUEhtYa4WmwgpdYI2EKn
	NS/UUf4h9AbweMLi6SrjEVPS/D0YJ7bwRp9vGOiXhq1tohJKE1+xIzLFSutlVYyzRSASfDjS07C
	2XajyI5U0PFJIt1DpiLJoG4bj9fAW/Z6uvA==
X-Gm-Gg: AZFdTZf9Pf12m+WnLOdUP4GZxfO4SSYBPeZn7LRlek3GXRmK2w+LWRLSeXAfzNKFzbE
	m/BMzy1+lWNN8wjkaK+oTWeUHoUy67Wm2O38tcKsW8/XwbPsURgeVwycyM4ZSXxrmxUXaMfrGQK
	USznYp/iskwtkN36UTIG6FmBq9os0NK480w14vX3qtgxAXowmbexw49uTLa+FKcufEYOVfkpgMr
	OeOaTQnR7W+Ks3V/8449XAh/ZZD7S7Ww75AHMNSkwrcrwd9fg+GhHLR/nY0PDn4x5NZeUIit/6u
	m8KlwDWCITHTLhYslZWZJOn7XvctQFUscDQMmI7+nkp+5vg4ai3dn1304t0QQmUDW/HJ/ZVkCtw
	YnAEJUlMzH24nKcN+CUnJbh9sSmYN4g8pn1teKaHmvlvtXTD2gNdEoqld0QfC+jzCs2zdLiiqM1
	SxOwUIKBfkTdgIcmKVjrwnnR/KNhIJfmREVv46gzvJZuoO2fpHkTR3+5KhspcVmS5Lfw1W1MCmT
	hBkgOjbljJWUw==
X-Received: by 2002:a17:90b:4a92:b0:3bb:e6df:b7c with SMTP id
 98e67ed59e1d1-3bbe6df0cefmr18757983a91.24.1798650197023; Wed, 30 Dec 2026
 09:03:17 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAe1NTGzu7aFqY3MGivE54PdbmEcHNBGTd-a6sMNODNpymbBXA@mail.gmail.com>
In-Reply-To: <CAAe1NTGzu7aFqY3MGivE54PdbmEcHNBGTd-a6sMNODNpymbBXA@mail.gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:03:06 -0500
X-Gm-Features: Aa3M54qz6qmlfCBnHgbUkV61FtprwK17gQjC8r1szax-5XdXrnOB7xIqt4Itoso
Message-ID: <CALnO6CAcb+ft=6eSJjpP5f8m+AGAG5Fgu26WV1kxbxZBv=TNWQ@mail.gmail.com>
Subject: Re: [BUG] reftable: writing another worktree's ref stores a name git
 cannot find
To: Dimitri Kurashvili <dimakura@gmail.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 4:04=E2=80=AFAM Dimitri Kurashvili <dimakura@gmail.=
com> wrote:
>
> Subject: [BUG] reftable: writing another worktree's ref stores a name
> git cannot find
> What did you do before the bug happened?
>
>   git init --ref-format=3Dreftable main
>   cd main
>   git commit --allow-empty -m one
>   git worktree add ../linked
>   git update-ref worktrees/linked/refs/bisect/good HEAD

This part sort of feels like messing with internals, which happens to
work with files backend and not with reftables. Do we
document/guarantee that such a reference path is valid and can be used
from the worktree "linked" without the "worktrees/linked" prefix as a
public interface?

(Perhaps we could do better at rejecting non-sense input, if we need to=E2=
=80=A6

>   echo $?
>   git rev-parse --verify worktrees/linked/refs/bisect/good
>   git -C ../linked rev-parse --verify refs/bisect/good
>
> What did you expect to happen?
>
> update-ref exits with 0 and both rev-parse commands print the commit,
> as they do with --ref-format=3Dfiles.
>
> What happened instead?
>
> update-ref exits with 0, so the write looks successful, but the ref
> cannot be read back: both rev-parse commands fail with
> "fatal: Needed a single revision".
>
> Anything else you want to add:
>
> The ref is saved in the right table, the linked worktree's own, but

=E2=80=A6or at least not pretending to save the ref in the worktrees table,=
 if
that's not part of a public interface.)

> under its full name instead of the short one, refs/bisect/good, which
> is what git looks for when reading:
>
>   $ strings .git/worktrees/linked/reftable/*.ref | grep bisect
>   worktrees/linked/refs/bisect/good
>
> In v2.98.0 this happens in write_transaction_table() in
> refs/reftable-backend.c, which writes u->refname as it was given.
>
> The same happens the other way round, when the linked worktree writes
> main-worktree/refs/bisect/bad.
>
> Reproduced with 2.45.4, 2.56.1 and 2.98.0 on Linux. I found no earlier
> report of this on the list.
>
> If you agree this is a bug and nobody is working on it yet, I would
> like to write the fix.
>


--=20
D. Ben Knoble
