Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796103093;
	b=KYZ38i5Hv8vwXQlwt0gsrTNLa10W+ZOY2MlbuU+CXGZGsMpEH/BO3ie1w4yUb6QE0BQ3
	 6nq/Gtp15mgsvaCWhHEAqOMvgUaFXreRT1QjlsDgybvxhAUyVu/GAeNDZVgLQ0iVQ9HL9
	 XNsYU6sXZoybEami0YtyoCRuma6efudV/zQQVTT6cfKSYU9q8b5Z3TC9rDPCUKkEYGSC9
	 AxDMVGtD45QUNdPsF6Jnc7SUWui9g/wdhD/FhxuaBji/ZbobLFtEGjjvF7c3YTI8vGKx2
	 dek7ZKMY5r3CuLMN6QXlE21F1odEpkYyXLpBQb1OPfI0Qsb8a/dB0Xy2hRGORgd0/jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ABYm0cwCqi3Hc33YNvLNApm4ixTT9nMwBLhaVsL344U=;
	b=OouZcuj4yXqUBk8moRLnoZ9A/wQ7GR6BP4onkk3f0o8Eq+ibMwFfli7nA0VA73MUrs88
	 5BBEAsWpBXuGFsYSLGkvmsiFAIf8qyg7wBrDeEyOHjPnvirOkJNEg23TNmtbsl2HMhVV+
	 01WU8mWkXG2gBsfbvQXxpN+jIKEirra8BqBtXIHleFz9s5xK1B3SrAuMVPbyKJeSGrFog
	 vDKTWUTJjOSsGHJC+QlOISkwnuE9vbuRLMy2G7d8D95I+lOoSn/7lOOE+oUbYQoPI1odn
	 ymljAVqOUyfcrbZhgh+zGMEg07YV02tLW/LqjspDpq5KsIa506K3HUbCq1JzX4LHpvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXptfBZd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94467606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 05:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94467606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXptfBZd
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386a2dc17adso1130884eec.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 21:31:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796103092; cv=none;
        d=google.com; s=arc-20260327;
        b=JDFA6pqRUm8dZFnd4YaYGrJNU5A0pwsUUB75Dqi+8VcnpTlqkv+9j3fjVK9RYYD5ai
         Wrv3eHEQk7U0ZWHn3UcZbnyQPeFLStnOepHGAhqhVEdLmYOt9Khj08ys9UqI7pts1OYL
         dxayVHtsVrKq6Z8XtYIGbzu8EPAI1iki+MlBdDM9nTg2lb/GlxmKhQ61JMVyxSI+yBYG
         9iqs4GGjnli7u3TwirM8VT6wtz6n/N1srvoRGglcelTquZHV3NmoN0l3YL73XsXbM8Aq
         OSqLHCYcM/EuTWMMtmPnG2r1Ijb8wJBa/jFpNJO0fMO+6QB1JRnyLaJNKtrLTCL8XpsD
         jbdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ABYm0cwCqi3Hc33YNvLNApm4ixTT9nMwBLhaVsL344U=;
        fh=CocEs8unc8Vw4TE9EPbIe13nF+3+e250UeTPFTHN9SY=;
        b=tBWFvSrNewZoPq+wjxtGLiaqbsSpIPOWnVt0h/h089nl+VXwHXxdKv0WXb1fl+CjIG
         BLPH3DZgFyDGBzvMj0eGHXz4sGWrQLqexEn1yfH8JUfgQYChnXo+GbtmzRB/kbatK2+s
         M+eeesoQpbS1FB/RELdVVGhtPPyQjm2NlJU8p4uQ+0ns07E4wKoHNAaqPtE5rf4a8tN5
         U+gXRrOyQif9g2EzYA85EZlnTj9YVgvH+f96ascwzPLBpB/SmyhPIjHXeO3C5go6feLx
         3YeZBqpRE/4vXMXMRb8a8w5KYzWabjMGqpNonTqC6bRNavr1sFEgXKV6XfFJjWandWqL
         5Q/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103092; x=1796707892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ABYm0cwCqi3Hc33YNvLNApm4ixTT9nMwBLhaVsL344U=;
        b=iXptfBZdk3zFPsgBYolmadWpx9KYEGsr6/YOm9pPLQUu/M2VkMKdvQIyA3w7t/Q6Ux
         Whyv3CrkLDoNrtpxH3Thgbn44WrTewD5E9qvZ8k6OUYLIH/iqTNySZllKjp/s3iOgDpT
         jKHW4aDV8I2vwb8hzmOaOBVRhTGWIE7L1BEuPnCym2aBjri2Y6ET64XmOVheziztdd7g
         z03y6IERSBiYoFkYcpI3V1bALZikucSe27vuiM+Esc4GPwRa8YJxUGqnkU3NwCHZRW8j
         bph1udZ/Pxbs3J0kzohhm7cbhXlkEWaRdadMSlXYjXd5I9dLH8lekJcPS/1fU04N9vPD
         a3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103092; x=1796707892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ABYm0cwCqi3Hc33YNvLNApm4ixTT9nMwBLhaVsL344U=;
        b=teTmRNuO0MZ/bN7FRtUCB7LjWMevV7AngdPRhAb1F8pI9En44e/D7GpAj/W+BxCNjw
         Z26KoyeWzxSV7m74IK7yZqllBF8LLiPJ19cMultom/6ehymejtZ7ZchaXkNJlP4XSUC5
         +D+7jk0l7a9Qs/2SjS6rwgDFuHjSId8bAOsNOImfjobJnwCZ7/NLNPeF3bpGcVwwz0PN
         yi989L1b5IJI4iqMoiWxXTO/fHQsyP1SsWwJgDUNJoFTT5BnhqcNT4YH57oAtLhyW0Uf
         whFn+rfH1eilS0eR0GCXMkb4T1PDqQM9TN449QSPyvUcudi0fOCAZe0PoWaxd0nUratv
         cZ7A==
X-Forwarded-Encrypted: i=1; AL+hErHFslqoMmAZFFr9BOAOF1YbaQdt2m5oCdquT4PpR+AnSPYDl1nBVseDqFmQnFJaCsDkFyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WqulqVcLNsUPCR8P+ja6dTrQjsAFrM1kz2fpaWm7wB18qbM2G
	bl6JXbC1DGuC9Rp99pMmnNqWFDxo4EtfMLvIjrLemOr+18hgV8Juje0TGmd3gccIG/OF39Pr+Zh
	KN6afyIMLyI+D0S0PU2wLlExd519SMsw=
X-Gm-Gg: AZFdTZdlxxzoy59CU3ArQGhWV9U4p90N9df/HLt31g3sx6KaUsYPGnb421kpRa4P+la
	LQMgL6t2JLAsExajpGyxdGT8aOUI0FQZO2mGjt3tBqTentimnFmVMwm6A6Exh/q/K7Mmrxucbvl
	16B9vjgffqsH7Fvt6JiAzhMSFtJVbQjcn3xGU+XE8EXuMlXukY4XzXm49GNUwsfc5sQ+POKAIr6
	7lWW+rzCdSbe9iVHaCEWTjZsykzDawT4xy8dalPrZ8AJWSaCb7xzQYWjtvP+FJJHmxXnveS2hWc
	zq5UwqZ5Uxrcc7N6tNufNOlGhQUDdSPpXnYeDaxP84brp6U82IMbySu4mE04kH9kHqkVI3lFzd4
	ZE1jwT1fvyulb5Z4vQ0i2M/0ltkZwHPguXqWLxl41ud6rFvW5jY46i6wS86X+u9vcaABLeWgo
X-Received: by 2002:a05:7300:1c24:b0:384:a0cb:a6d0 with SMTP id
 5a478bee46e88-3856de58f7fmr57819832eec.1.1796103091368; Mon, 30 Nov 2026
 21:31:31 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2245.git.1795717517830.gitgitgadget@gmail.com> <CALnO6CAX0hNzQ5t99wTwvbrruH5XCu3mbOAM6vdy4ZLMRHWdcg@mail.gmail.com>
In-Reply-To: <CALnO6CAX0hNzQ5t99wTwvbrruH5XCu3mbOAM6vdy4ZLMRHWdcg@mail.gmail.com>
From: Eric Sunshine <ericsunshine@gmail.com>
Date: Tue, 1 Dec 2026 00:31:20 -0500
X-Gm-Features: Aa3M54qQ8ptiWJ7zT-lrn7rwLRsIwPV5w4KNqPX2tcYuSn3v5ljaHM6Zg_qKLEE
Message-ID: <CAPig+cSLCcMzQGZggOBDnwjveKBqKuhNr5c=HFbnbvox1Fm0oA@mail.gmail.com>
Subject: Re: [PATCH] worktree: allow sharing root files with linked worktrees
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: Bhushan Gaikwad via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Bhushan Gaikwad <bhushan@alfredscholar.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:08=E2=80=AFAM D. Ben Knoble <ben.knoble@gmail.co=
m> wrote:
> On Thu, Nov 26, 2026 at 1:25=E2=80=AFPM Bhushan Gaikwad via GitGitGadget
> <gitgitgadget@gmail.com> wrote:
> > Ignored configuration files such as .env often need to remain identical
> > across linked worktrees. Today users must copy them manually or install=
 a
> > post-checkout hook, which is easy to forget and can create divergent lo=
cal
> > configuration.
> >
> > Add a multi-valued worktree.sharedFile setting. For each configured
> > root-level regular file, worktree add creates an absolute symbolic link
> > from the new worktree to the primary worktree before running the
> > post-checkout hook.
> >
> > Reject nested paths and source symlinks, avoid replacing checkout files=
,
> > and fail cleanly when symbolic links are unavailable.
>
> The limitations and design choices seem odd to me:
>
> =E2=80=A2 On what platforms do we not support symlinks? Wikipedia suggest=
s
> Windows has equivalents, but our mingw compatibility layer says they
> are disabled unless MSYS contains winsymlinks:nativestrict, and of
> course I don't know what other platforms do to customize the build.
> =E2=80=A2 Why reject nested paths? A project at work has api/.env{,.examp=
le}
> which might benefit.
> =E2=80=A2 Why use absolute symlinks? I suppose that might be annoying whe=
n a
> directory might have a different absolute path on different machines
> (due to NFS or something)? Is it a security thing, something about
> relative symlinks becoming a nice target for some kind of exploit?

For what it's worth, these are the exact same questions/oddities which
came to my mind upon reading the commit message.

> I am somewhat negative on making Git do this automatically,
> personally, especially since the example ".env" is typically ignored
> (i.e., not managed by Git at all). But that's just my opinion, so if
> the design is fleshed out and others are positive, ok.

I am similarly negative on this proposal. While I understand that it
addresses a real need, I can't help but feel that it is too
specialized and narrowly focused. It feels quite out of place for the
otherwise generic worktree mechanism. I could imagine having a more
favorable reaction to a proposal for a more generally applicable
solution, however, a very general mechanism already exists in the form
of hooks. (And, yes, I am aware that the commit message mentions the
potential downside of employing a hook for this case.)

Bhushan's alternative proposal[*] of instead documenting a hook recipe
in git-worktree(1), on the other hand, seems reasonable. Adding a
sample hook to .git/hooks/ might be even better.

[*]: https://lore.kernel.org/git/010601a22ff63cd4-ad6646b6-c34d-414e-ad82-1=
338e97b7d96-000000@ap-northeast-1.amazonses.com/
