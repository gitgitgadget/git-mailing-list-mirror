Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798005300;
	b=PqEnhTXWyhnldYJHejEVYwppDaXu2GP6+eT2mTLXUAYp2xwbLj4/Hi0G23RrGDTtbAni
	 /nmvLyS0iQuUL2grFjn3wgAIm4fi/KZj0pujE1U6MEw6/EPY/Vx4h6jeWNDkHMf0CA5ty
	 UeXdDCUorkfBTF5CsbD/MNZ0gd9JN3fEZz7ZMmI4gIRCxKpMTsZgGytcRBOfg+djTHN+l
	 LpTGsmfSR2JDzVb44YA48ZdxCQtVMo/5RcM2iX2yCUi1cOai5DYSFVOaUkyYnHcG6UCJF
	 8VVKFw8N7ucCKHPzMwz6Towo5DfBE0lWg1r+A0Wz0RPijUInKx8+5gt2VkMwTqbqa3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9GJHxZsiOwaxCcWDULIOYY5u+WAF5fzGdKYJYq8cxLA=;
	b=yR0RvaLd+HZx1n5qQ2mF/7LjYPQZas+nHVHSrXkb1qrESEifl8LMlVuZX41HAnq4CDDP
	 Hged1u6uVJchHpQEhDS+849ESXNg69zGIV0UFHCOxutK2NliolfY0hbhfKjyT6hV72Gn9
	 LhkjGsHt8nSD7m/LWJNWIRED30YKl5dZeAASen4Ym0/z/Sfm271M7MKh7Y7lApatPA2m2
	 4sqF5Eaeb4LciGDgbEE/XP0VBi9OEbzOPTkx+Q8wG7USABs7U5wz6ZZAYrVx9Y8teOLVp
	 ayZaLBl/qleIHO/Sg/OzrqL7mGI+qz2OgHKRiEwnVDAT3534F9jiApQ5N0NfYfTi6MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC77l5eJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D6A606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 05:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC77l5eJ
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681f48a0295so1307625d50.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798005299; cv=none;
        d=google.com; s=arc-20260327;
        b=eK47JGPw7YJh2pUrCvHHz06r3NuIhlQ6ekTJDzHRxlQWoRaQje0N9pFGsixwmMBBs8
         C91llYcTJFDBYLpnpe2q2xxSXn7bc/SAQpNTA0COk/fy3yGPPaFiEVPSxHrrPQaPM2Wr
         kosrwugEp5qrUUAExtHW8eTi/ZgJ1xYcfSlp4lFSrUctRrK8U6B7G6ei0svD9aKAKSRk
         XLqhYDyzuY1VvacXP7tSt4CLFiKxvm4wg61cp6qzZCCsIqfB8Y49/bx7ih7IM2jbRpon
         7nUcocZjpsuR01hAszuev1xNJPVaEGgha12QtA0Tm7vAcp6c7oTFKAAd461qpBSpPVNu
         7JFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9GJHxZsiOwaxCcWDULIOYY5u+WAF5fzGdKYJYq8cxLA=;
        fh=ANJKJfErHlm0ufSeE8h9Z7C+p8aNjiiPQ+Oyvt9BOpk=;
        b=nZ9H4/Ncq2ynwCFBdo8tWNEq9rbmz/+cqytn8yUqa4hwDVAJqzdl6jb+iLqlt8uS8h
         SX9Zt3T9cAW9jU8PI2tyHwFii+IyLNEbBk56nUThDZtBQrV1OwyhWb8oC2lDVANtypc8
         moP86Pyy+VFu1Cx3wBM5PzTbVGCMtbmdxR3DteDBerRbjj/4kg4by8gCP/Q1tDA/OOAq
         2/ZY+7fN7ncsQY0U9HQpW2QA/o7aV9i9JHu5APTIIoQGA1KX6S6Z//+OiFbJw9PL/X0o
         Ho25wv7zsP3eVKN7r1bdeQnOM0nuIAJ37LuCqlVzNbFy2Gxy+aBzB5yqd4PsuiIe+IKR
         yU7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005299; x=1798610099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GJHxZsiOwaxCcWDULIOYY5u+WAF5fzGdKYJYq8cxLA=;
        b=YC77l5eJB6UdBhZq98RwMZskc15qmnrLBmz36+jb5MkoC9omh+AymRUwzmOnB7gNgA
         9t9Jzr4YBntguQvwqVFRF4AmbTAEH+X2XpSBXYi+0b6deENepwYhY+qWEsLq294YQngT
         KuLhW+db5d4SNNG2LX409Qv5LwXZo2wPUKIAJ9cCzAEODwEZKaQbygeLnNd9S5RHUlGE
         SZ9yS4+dnec6hEzVbTJOCfoe09jBTEx8Fa49mQVJcmVW5BWIkyEIJ+tSO3JuGF3CZBrt
         voq5Dyoo5Mfy5+3JSfF5qFiX6K1jVxT+LLy6UfC5gVxgpj8QeuCj3hpW1qvsHpECl0t7
         WjYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005299; x=1798610099;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GJHxZsiOwaxCcWDULIOYY5u+WAF5fzGdKYJYq8cxLA=;
        b=u46p/PxHu+NIQe1/FLa669rAecqPr5nhvTsSwNRozT5iy5joiR0c231LnxUbzhaIxH
         etzV5cJco1mZ579aWwlpVnndhaJBfsLqjlj69h1gcIs9MX699UiuMu+80JP4iRPpjJdD
         24iO65ZzomuB4/M5DMru1rNqoxSAQWyOBPKwOOsRrCo5R92SlWDk+IOMsWzMzmCPdWSI
         0mLKzHrvwvOKTweW1cu8khnlnHSxbKrzsyeohPJ1dvp8VJt4wiPBBUWOJqQkrr0IDJ5o
         KwEfmKaRCzvpkQAFXlddvvQ+3QcGJqbn6prNhhzsJjw+oexp6zKNr/ZEbyUgxYKJ1ogO
         aVtA==
X-Forwarded-Encrypted: i=1; AL+hErGLCdYJjrZWpZz8717FZZr+cEs7L0KzjvmgMliiphsQWDH9LKaa+ed61O7UiebiRIoBhlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjR9hNIetCO8mhSIbvfGcle3UFHu+Sp2Oi1lDVGwmW6odN51e0
	K2Ts7ODswUgyPX8gaP0/GCiwmfF8hRIbHK3phKIlOeuMf3yf1SjlShoMtCDclrkCfPUAACn2hot
	0GqtrUcja0BlBH67uJM69Zrki2lpk+X4=
X-Gm-Gg: AZFdTZfI0ykuYMHFZY6P5T8P/5SJssr8U/qaHGHHHUbGjitolaNuUD/NtFtOQSY/tk1
	zCN8KUbGtvGNJ2lSYTbjXI/cg8gKvALAk4KMkC2Vpja5kA2RJpwZhxThA4p7775lYPbgXHZlhip
	7xUvnybG2XDnfIJFmV6tDNKV3vXk9+Go+Sv8sHzTMbUdo0p9tlSN2gTvr2T1VynNGpXKdRRkpfP
	q0T97C3BD+yD4UvyIO1t0522d/lWUuvH7dvHOJdh5LJj/zU28AuCGoZWSqgYLhemgFSuoRlp3P9
	3W7TSybLOU+kkuS5Ex9dhDGS+fMvGc4WRWI7NHbg+SV+vGlHOkfnnUCljZqJhR1de0H34dLHmG3
	pRMfGEowphzOC2S0m8HDkHRNGjArHilK1+cSMuRNeTZ6kvBepr1dj9stCnJ94cY0/qaL8wAbm6X
	RpHJ4Om0RR5bZle68N
X-Received: by 2002:a05:690e:488f:20b0:680:cbe3:6df6 with SMTP id
 956f58d0204a3-6820e9a194emr924831d50.10.1798005299412; Tue, 22 Dec 2026
 21:54:59 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2384.git.1797865631248.gitgitgadget@gmail.com> <xmqqwlp1rm6o.fsf@gitster.g>
In-Reply-To: <xmqqwlp1rm6o.fsf@gitster.g>
From: Aaron Fareed <aaron.fareed@gmail.com>
Date: Wed, 23 Dec 2026 11:24:48 +0530
X-Gm-Features: Aa3M54ppRiPNQwIFjDFmk-Ct3fCoLWo8C7QUQSKNktFlGN7FG_RNiNrQElBf0EI
Message-ID: <CADzKWVr+5=oEbeK+K0YKNQ5FMbn0Rtppu3eGCvT=UeWWg07Z4w@mail.gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix check-docs errors
To: Junio C Hamano <gitster@pobox.com>
Cc: Aaron Fareed via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:51=E2=80=AFAM Junio C Hamano <gitster@pobox.com> =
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
> >
> > 2. `Documentation/lint-manpages.sh` requires every built-in command
> >    to appear in `command-list.txt`, causing `make check-docs` to fail
> >    with `no link: git-psuh` until the reader updates `command-list.txt`
> >    in the following section. Add a note explaining this so readers are
> >    not confused by the expected failure.
>
> Thanks.  I presume that you played a role of guinea-pig first user and
> literally followed along the documentation to find these issues?  Highly
> appreciated.

Yes, I hit both while working through the tutorial verbatim for the first t=
ime!
Glad I could help, and I look forward to further contributing to the commun=
ity.

I am finishing the testing section of the guide now and looking forward
to diving into small C cleanups and bugfixes next.

Thanks,
Aaron
