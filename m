Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798041563;
	b=lQocfK9hYrK9RcUsfS+r3q4itl0pGS0Bp3mOfWJSVptO2X2IWvArOhwUv+qYgZPynZ/4
	 B5pGqZfTEDRlOZapDNds7LWRZTIaEwIl8A285VowyCnXuWspE5Tn8TubgJpKOvQBQBdce
	 dJGgj5S3jf967QOG/7rW4F3DRuisk05h4lPb/9l5w0Vw/EG0PevF673fs51DWtgeIMuH3
	 0zyHKhVCZiQvNOhVx77zRVjyIEsoqTFkUXBRTYUKlO6NQuDfBuYJ62VKvUf9nTlEDFl05
	 pijqvR/3MTi6uPv8KiMCj+BmrP8MYvXRx3imMvkhJCJzt0d/pqnVZHiXqQ614bD01Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=akDzbKqtMcSlk1dj1lXSM38fM7nwxzqlPQMkPoJViMs=;
	b=iLa8yIhojqhDGk7QeBN+ROSflfeFKnRrxqjCh4a8Atc7t1LwEu+xFYzikrNq/Yj41T9A
	 qBlpwCLEl5QjUs8jl6OkAN/tRFr1Fa4/CqruCQsAV2CNxAjvazBrwSEpF+Jc9UUKAtQG7
	 mOq9/YkcIlyfBXOCsnOmeZp+G0DR4fYXMsjFqO03beHzF3fP/9nbNPsos6qt3VVBzG3Ev
	 tNwPr4FphYjycQx0zLW+RCBJHQwKx4tSxIETYPwz41BJDzcyQ6cx9uAai0acOFdCFIiLP
	 iYP9JDN4aQpgj100NkPzXpwejWV0zvuWf138LaTAVY92+ddoQ5Y1UFCVoUnHfjjWwAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsGhnRyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470E2606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsGhnRyN
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681ea3db2b7so1768837d50.3
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:59:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798041562; cv=none;
        d=google.com; s=arc-20260327;
        b=JCziQCL/fIkmE/aJcZVuWnF6Il1sAcgQPkzYKlzINWm1IzBXszseV6JCFAJQ1Oac6u
         ZQuucYpOu5p4lPZC6Mq6mCfNoT8Jgrg1r10At/JTF9ISoxxlOsWc1KydyuLiGXtmy71t
         bK/iPA286l+Vz3QDgxl69U7lNKTXKM6g6Rfl5SnpW52x+rYrjN92cAOO20V5sY9xZa/0
         AOzLGgxCBJlJaL/FKDtgiD0i0DDNF/BgwFGjjxKfnR4xWwWlM2lOwXVltH7JOYU73H7w
         YBoV/dhBi3CRlKv3I8qr+B1+kNvrGUu/uWB3ghBbRJHSThYM+wrG3Ih8ZW+yYHUpd7pT
         Dbgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=akDzbKqtMcSlk1dj1lXSM38fM7nwxzqlPQMkPoJViMs=;
        fh=I6uZfWyYz9nnWekr64wTr1x+9xO6Ee4g2BLRAsF6KIc=;
        b=o16BhntlbrOGGlLiV4S6g8IOcwp3OeZPYmDYWNesNFKB6Dp8qxGxDwhwz2GWrgaPak
         r6wP5Lp/CaUaVN9P1Aykwn7e8oYu6Q0QFVF13vgRhlkuTpHDJQaR1E+TwrIVdNta5AbB
         HUyIps2PCSaYUmLHSeY83iHUuV7VbLxfMDBPaPY9STp/WUAKZNLLzoLHNaZ+FD7ktMMV
         64ERiGUQMUGUD0ABMF280+b+gOxCECXUuaXZLdfjOrK9ttH1x5TTvdeLL2E4REbsWfAH
         kmJaU7BVRpasDucv20YeZAPg9PhJb14pDbP5BGztnM62cPYElI7+odap7tvnalX82ha7
         8Azw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798041562; x=1798646362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=akDzbKqtMcSlk1dj1lXSM38fM7nwxzqlPQMkPoJViMs=;
        b=DsGhnRyNcY0dmwwhDubq4w7Uk3ultBGd2UoAQWRmX5o1it+I6vPCfXUOpN3gu04v0t
         YKIaM6wDAfSydWMtToQ7ObcfFK3XrlVGv2GvbLUX7lmr6klBVGSaB+ozSJoJOxxuCzLN
         vR369Ii/w6540B1SL0BaFopiFYe1qgt7tBRiLHxmWhaopq6iUn3u6MIe5ffjSWTQ43xj
         l0FBEY65m54RFlE1wExKRZbEtReaPxu4n/BNmLqPRS/Z7y6f3fXCP89JmX4fuyQ/arAv
         buYx0tAN08a/5um12lTP+toJBPUCiApxzyhyoRo3bfQIYmDSn9nyZYOgXjEQv4mdivTy
         vYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041562; x=1798646362;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akDzbKqtMcSlk1dj1lXSM38fM7nwxzqlPQMkPoJViMs=;
        b=YBbDdB5s52TSTDXDdBIpd2a4xAxBsO79YDIsMIVu0pA3NusvKncsg/5Zi3etXiCmaj
         RSc+u2mwdlgPyDFjLufXpr47a0nubq96YCoZTIeZw1oBSlDf8umSAVsWIPjT/xc7v82Q
         Z2zhMdfnW50420/8tdMT2bFqSKQ9h6OY3r8HKCUF+NnXvtmHNrzXMWicklccI5hKtNeC
         TajmMZzE51FSuTznBqiZMAwmRLJjL9/yJpO2RXx9naN6SjKG2Vn957gXTpdmaTBsMnIl
         1qP+pHPs2LXfb+jZTpQbCqgnw4kE9TL+UXDkGEIWgsnzFrfC3LQbhAdn5nUGlmsX3Orb
         gekA==
X-Forwarded-Encrypted: i=1; AL+hErG0KRqtbTyUrln2zIVSv6b90ROsm5mOnILQdbCvre+KnunsK3zLXvl2/lQPhJaeB5C9ync=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU+WvfEo5iw/eQYC2iMPpzaovlfG+7c8nKRrX8Kes7ld+yr3nR
	m4mrkCpIO/MMV8byi6fQHCTGbtK9VP1wFGAI6buFjoSGIeA4oHvLE7JXafRHZdRvAbYlvx/yxK6
	pj8HQvegPz0N4QEmaVj5+/XRSLO6WyOosrR66XNQ=
X-Gm-Gg: AZFdTZdcu/STVLUFBE+H1ZH1NPYZsJ47yI0t1aqUH3QcxhP7sQ3FniKxjC06hzlMMzv
	G9mQR8M2cVlzoTh8D1C5DIA7Ozuh1P8kFc9Hg+RsOK2QQSoKJlkRcobs+b7y9PEttRQum+n8Sop
	LW9O7FJ3rgK3QZv2FAWZHRqT4A5pnTAVZIs+IewsvAcTtxRbu4m0a+bwbdNvJoa5gdzd/vBbS/k
	HaPZRnc0lyU4v2UHgfEb65ouo/wh4loMDJ8TdiYuzsSJEKE325TrFmHbdJO5d1q6E+mx26y8ZdJ
	BZbktRKHiayVlDJqVXABlJWLAd0UseYkiAjhos3kaQXp4OxDzHP3xqbd6fzK7DF2HSj3431KdXj
	8pn6E8gVGnF3OVGqzw4a4cvPBXlc/vf+f5jOyxSvhxAnd2vnhAI6mzap+YqC9J1ZIq0O6biKnur
	uvsWKjiSQW/Po/F/4T
X-Received: by 2002:a05:690e:120e:b0:682:22ad:d7a4 with SMTP id
 956f58d0204a3-68222addd90mr514990d50.18.1798041562238; Wed, 23 Dec 2026
 07:59:22 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2384.git.1797865631248.gitgitgadget@gmail.com> <xmqq4ic4cd50.fsf@gitster.g>
In-Reply-To: <xmqq4ic4cd50.fsf@gitster.g>
From: Aaron Fareed <aaron.fareed@gmail.com>
Date: Wed, 23 Dec 2026 21:29:11 +0530
X-Gm-Features: Aa3M54o8-pTRCbBJJ29qd3BRgP9sYzhExZeFOHTtV2OgndP6x_5zpdwbN3C2S4Q
Message-ID: <CADzKWVoOfE=dmQ3mpiMdvq1AkQR_Z_ua7caS2rZ3xDSUFd=WOw@mail.gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix check-docs errors
To: Junio C Hamano <gitster@pobox.com>
Cc: Aaron Fareed via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 7:28=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> "Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > From: Aaron Fareed <aaron.fareed@gmail.com>
> >
> > Following the "Adding Documentation" section verbatim causes
> > `make check-docs` to fail in two ways:
> >
> > 1. The boilerplate manpage template uses an `OUTPUT` section header,
> >    which is rejected by `Documentation/lint-man-section-order.perl`.
> >    Replace `OUTPUT` with the standard `EXAMPLES` section.
>
> Are you sure about this?
>
> Documentation/lint-man-section-order.perl does not reject OUTPUT (it
> ignores both OUTPUT and EXAMPLES, and 17 existing manpages use OUTPUT
> and pass make check-docs).  Replacing OUTPUT with EXAMPLES fixes no make
> check-docs error.
>
> During your journey to follow the tutorial, you may have gotten a build
> failure or check-docs error, but I am not sure if OUTPUT/EXAMPLES is the
> cause of the issue.

Thank you for verifying this. I ran `make all doc` and `make
check-docs` changing
`EXAMPLES` back to `OUTPUT` but this time with my second point resolved;
registering 'git-psuh.adoc' : 1, in the manpages dictionary so
lint-docs-meson passes
inside Documentation/meson.build and it compiled with no errors!

And you are absolutely right, the other builtins' manpages have
`OUTPUT` inside their `.adoc`.
The issue I ran into stemmed from point 2.

I'll drop the `OUTPUT` to `EXAMPLES` change in v2.

> > 2. `Documentation/lint-manpages.sh` requires every built-in command
> >    to appear in `command-list.txt`, causing `make check-docs` to fail
> >    with `no link: git-psuh` until the reader updates `command-list.txt`
> >    in the following section. Add a note explaining this so readers are
> >    not confused by the expected failure.
>
> Have you built with meson (or "make -C Documentation lint-docs-meson")?
> In addition to command-list.txt, Documentation/meson.build also needs to
> be told about the new command, so the new NOTE: entry is incomplete,
> isn't it?

Yes, this was the exact check that tripped me up =E2=80=94 make check-docs =
failed on
lint-docs-meson because git-psuh.adoc wasn't listed in
Documentation/meson.build then.

I'll update the NOTE (and the commit message) in v2 to mention both
command-list.txt
and Documentation/meson.build.
