Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797897743;
	b=23QtslOEhhxUkFepYmis2kTBgHqqX+K45tpcZuMiKhpnJdCBx8x8ySCZematC0RX6Lh5
	 omyU6/R8Jgj6fkSF2ZSsTCw8hcMi+qM+4CtdmAQ0mS0RXnJ2IywmqrLYCe9w2Il09zHbf
	 anRvjDUfxVnWCvq9A581EHG9L0Dg875GAsOy/4KYAf343ZrTirO12Lb09i+VbKLo8Y8Er
	 daOmTiHbMHR3cyDde1GNWORyep+5Ne7SLYQQId7S5z34o2ar9yGAFyrp1YWfRTagmseEE
	 4oA425EQFZU0/E5f3aTaG3lSdKbtkOBiYjI0fb6Z4Yfxmzq2dZ+cI9Bn42vp9FtTM2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cWZtkS6/catsqferl4kLMxFmbAd8EJD/fXKgup5t6K8=;
	b=j9rmde4hvNFu4wqh1/gMiXwGo38Lmq78eLiZRpZIAuGmVCLKiZ3ncuSEB2Axv9Dj89iw
	 g7pQowIUj3yEFOVJcih4aQM6t1q6/U8epAgGq26JnxSRiFdlajoPQy9ntFoCDicH0/vkG
	 3rXnc45fe7ewAhMY5PgAftXBH1R6lgLjfzayjQPu0oVvNLhDnVyJj6z8bdbpHgIgTLRtH
	 cfxxoDkD4F8bEKj0IloETKelYZf4Eu3DdJn58QDPY0HVlKLOKG+nkSv+2pATSVWR8swO9
	 O2cIsYyvo85Mycik4E1EASh3VXHPi9PU0HQ0l9DaqAqc072FwZyGF18hQtht7QJV0Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRch4aAK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18796606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 00:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18796606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRch4aAK
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566b9e2899so48416266b.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:02:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897741; cv=none;
        d=google.com; s=arc-20260327;
        b=Z9/1VBwFWynX3kZTIYYARkA8ltE283k84jNWHnMkF2/w6NgYneIXq1rajgK1ZDRyS/
         otHH6yBpRftzUgo9p59vYRPekiVCC5wokskZFudTKqR8P+bj/UQa0K0DDDfINXdaHmju
         Vq7hxxdlZSfEuR9s3w2c9o59vCM1mjrtY2biPTrPhvG8aYsYB8DDqgqZC5g4ERj/NBv5
         1hbuDM8AnGCULlNrmTgwphV6TgWkajtCUsSJp071fbAuNVFbjH1td5AF/7O27HusTLCS
         waVLJ2+qU8uc5VUGKnrZCoh2U1zCXoKJCNhBFRD1YDs0UuaItDbZs3HQSH3bO4jbZNBU
         E7mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cWZtkS6/catsqferl4kLMxFmbAd8EJD/fXKgup5t6K8=;
        fh=kUFdCYgijH6Jguyml2hmNpV+L7nCXn3igtnzWvaw9CQ=;
        b=ftjeErLPoIsxDCn6VUkwUdkQ7KO7XOR2GEA05qDioffMPDZ11iJ/H7XCUhMOMv4zmO
         pHhAgtfaqQWe2d5wj+XsS1SyT6Oy2yyhPScL7CCd2XC6wdu6xjPtvYJ95Kr9vqjaPB5O
         tMFCTRtur6XTysfdDW15vdKp0l+srGS7f+RA/BNjA+m70wSJXyh91Z8t0E51+ld1wIXE
         6lNUGld/DyY6uR5zob5HtgU/W144skAe78qee6Ibrh9T0tz4kkF1AAqnlxeReOU+lFsM
         WCZ9eWG61bY1r9aWzVXW4IK9mCCnDV8xXnmvPA3Ts/4gV0Vde92M8oCLA9aeeoea/Asr
         oY0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897741; x=1798502541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cWZtkS6/catsqferl4kLMxFmbAd8EJD/fXKgup5t6K8=;
        b=YRch4aAKJESyTo28+98DcSEI3Jn3wyLMpVC5DP1JPHE5APrh5YJX+xuOf4eeyd/58g
         3PoceOkuzOT1DNcT/6sXg9kxCwo9zSLPJkQaUvbE6Ou16/XNlhWAd9eBH19Q2BZI5EDY
         cjN3ZaNbaxU+UTG2I1EWlqJp0m2C/7qcN7t9CIkXPeXofWjfKANo80q5TN78BNJBq2LK
         bFg8xWC/50V9Kk6JUgjEytvW9PdUOuOFHhMCjLI4hIlQsSwmOW4E06P2u7jHuCuyR/5N
         mhlYe7N3EYM9c+gjxPBBxCUvDIxYEYZxMNRUWvhcSYG1db1uKTilc7SoIye5z8+D5BY5
         m5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897741; x=1798502541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cWZtkS6/catsqferl4kLMxFmbAd8EJD/fXKgup5t6K8=;
        b=Ha7Clzb+A8AldoMuqi6bbVNYtXRwD20UZIPj2iKq2NjmH4olsNH5koBwt3T1rKUzGC
         TKBNsi1WgZ9VUyEfZb9g14jXPfElq+KTDG4EC4zvj1W/WOriWGgFolvE0JmgME5bUZMo
         BaJM3C1Gbq89WCP6vO2olDD2GsaPPHrjrKcDX/dDUOe8Jcw5wIivB/a6lwuBIEq2KCmv
         eUVvCGtN+Bjwg0fPMxLaZ1nEvLtpqC2nZ9R2QzhNE3OT63sCM8MPLLXrB2eDvHC4JTSU
         5TqkHLaSFZURcRfDJHBPk1XCB+WvSHsZ9UK/fsz8XTCjLgmN90hDtFrpRd1Pl8AgTAGE
         0CcA==
X-Forwarded-Encrypted: i=1; AL+hErGQhb7v/mVH+lFZic24qoR4RbLDBZ2mbJDs2NoAPEAHenzGT+mfMNnFmrOK/NnT34x7lSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeBir4Plevu8CllGYLp+kKO0gDKaew3bUsbAlRGfXM+k0tGtTO
	XJD1h+2K5EwAPpxsVG2YEUJU7pCU74QKqCHtL9bx1dX7Ulf+y05DOk/RMVa29NQzrKyL3yZYCzB
	E5TD85T6W4TQnTfDgkVA99e5UZmLcfV0=
X-Gm-Gg: AZFdTZev2zxOGYBwJiA2urOLcZ6u7LQm5UdwuHh1+uO7Ya0GZXW3sv7XYySWJ2w/yK8
	ZRV/eVpy2Qg7VUeXeYfI913OcXAP8FD8m9KH3jxhkuuhfxTCV0JMTdNAjIM1Dj0lhcn70nwrIw5
	wMJNorjdBJqMEpyo+HpWP/twjrmyHi4xF+bvfnfVgPBB44DBTHVyrNJRedia7+jxnDHsPjWik0l
	HAVLC9Iirfpa5HVLFrg8CJrDbFDSG1JlamO+r7+c0quW5TNrYpwpDU9fP1jfdTtyxjX7lohbaOM
	Rqo/I2ay6r8cu5VmTlL0EpSsIGM7GeiyaPhO8ysPvrlAwlTWuHhC0Kcm0wxvat7FJlujNKCRRPO
	QCAYOdwOq9eEDvKEqLasaF0PoH5soakCgtv/66Ez//mtmNmqGt7M5MmaA/Q==
X-Received: by 2002:a17:907:6591:b0:c59:dc8a:c7ba with SMTP id
 a640c23a62f3a-c59ea94961fmr7787766b.42.1797897741587; Mon, 21 Dec 2026
 16:02:21 -0800 (PST)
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
 <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <xmqqbj6e8dkk.fsf@gitster.g>
In-Reply-To: <xmqqbj6e8dkk.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Tue, 22 Dec 2026 01:01:44 +0100
X-Gm-Features: Aa3M54ozQYC3sxn7q2HiK4hXLUa1-uepOj2KQp-Zgadl2jh34a1bMHgD41xqrFs
Message-ID: <CAHwyqnV1BxgoBbWOKqKNLj-79hoAZPLnukPFBd0R2JS=tTVfww@mail.gmail.com>
Subject: Re: [PATCH v12 0/8] branch: add --delete-integrated and --remove-worktrees
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Phillip Wood <phillip.wood123@gmail.com>, Jasper Mayone <me@jaspermayone.com>, 
	Tuomas Ahola <taahol@utu.fi>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:38=E2=80=AFPM Junio C Hamano <gitster@pobox.com>=
 wrote:
>
> "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > Changes in v12:
> >
> >  * New commit: --remove-worktrees, with -d, -D, --delete-merged or
> >    --delete-integrated, removes the linked worktree that has a branch
> >    checked out and then deletes the branch. A worktree that git worktre=
e
> >    remove would refuse is kept along with its branch, and so are the ma=
in
> >    worktree, the current one and one in the middle of a rebase or bisec=
t.
> >  * New commit: a merged branch that is checked out in a worktree is rep=
orted
> >    as Skipping 'topic' (checked out in '<path>'). It used to be skipped
> >    without a message. Jasper asked for this in review of v2.
> >  * New commit: --delete-merged and --delete-integrated list the branche=
s
> >    they delete in name order. The order used to depend on a hash table =
and
> >    changed with the set of branches.
>
> It is a bit annoying that the scope of the series is ever extending,
> while nobody seems to be interested enough in the topic to dedicate time
> to review it carefully.

I know.

At this point I'm basically building this for myself, but it has
proven very useful for cleaning up branches.

I created the worktree logic on top of this topic a while back,
expecting the original to move along more by this time, but it didn't.
So I felt it was better to throw it all in here, we also had a lot of
back-and-forth regarding the API, so I thought it would be easier to
gauge the different API ideas on a bigger surface. I'm not planning on
expanding it more now.


Harald
