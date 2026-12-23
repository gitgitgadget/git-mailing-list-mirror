Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050698;
	b=UvHoMvLpsxtmpkuIPn4UWskvJgDKgYBTqX6mZ2h+xmalD7edomivdTmfjtpHCGDH0POI
	 4OU4tipPzRST30Az7IZd96nCUShQcYJF6POWfUHabIuJeWebbuxI0z89qrsKpyTkU/B8a
	 tomZuKVo9RlqXs5clDh+a/ZYeewLaUgAlvy0B8Qhb+fQLiGpzBFsCnJ5TP7yZZmZr24de
	 NtlzVkt8NOZ+4KDAx83ZnOQCsEYZjpRe8cUIvIHuqMhlaBOuWQu4iIitLG+CvVwX/56US
	 kFRPH7xNCe6p5mXKKtxm0WraFr9KoxHwS1usu68QH8Jy/tNxT9Wh6cftX1xPXybWY4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QzcHmxb2qE0L+JTfsd44AtWIW5ladQz+YRh+uLaFXrY=;
	b=l+j6bhqb+/5wQ9UWpEOwmX5SIjJkqVdCfmxbqFsjvz50yhFi/fnfNvlzo79s+zmpczxa
	 JipEeU1SrYlm9um+d/Kay6+0Wf29y02eYV3x3L8Ww5L6WAwBgbdV+RWQtubvETB6Q/57s
	 nQJdlZG1B0yG9YlPrSL5mdUhk7fHgdRnWoR8Ci+dwVpXeFZSxGDmtlTotuLJvo9gMangp
	 oOQmGDcoN3ALLg0RdwvSoxPcwmKrm0lfwSal1oXpkz7a929WiC55N3kIVLD2F/RftzR/R
	 zBnJ6mekVjiuo7Xy5MvOo0EInRfrO9l1aMgl7+xqkP+GGavJpUv9PKwsjmT5mZBaB5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Av6poFby;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ECF606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69ECF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Av6poFby
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b586179dso1234405a12.1
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 10:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050698; x=1798655498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzcHmxb2qE0L+JTfsd44AtWIW5ladQz+YRh+uLaFXrY=;
        b=Av6poFbygyV1GdLysXENJjeNcf1MTcp2wvJf1ZeLelqWJPwo06zPYu7pArQeXrCYHa
         SttgjuuDvtDwl5kt/9nwZyXCOWK3gaZBxfk0RneNHB1WbYdAEwMFN87Fr0xaQn1w1NrQ
         k2Q1ndEU1NzzDAqO5ux7c40qmImPLWoZ17Ccn5Icylaj7TJ7Lq6rfk/mk+2+099G80vQ
         TeMSbVBeEHYQI139QQsJYszAV8fQS4WB5FkTEVg9Df+NGFsvQ29EdavFipKZ/dB0VTkx
         yt9Q+pY7psUrPg/36y1dt4ygOliCAO44XIY/4gau1wCdy8Uut69azkQS7GKTlJx1uKjd
         B1Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050698; x=1798655498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzcHmxb2qE0L+JTfsd44AtWIW5ladQz+YRh+uLaFXrY=;
        b=NxSDPctk4kG6Kk3xeU6y213EySc/vbwoDlFgzaQEKitn8Z24cN8jI0deGG4EjbT8uw
         SECGnNqG2Ykacf8KcF6M7z3pguxNsAdB+H2Qs8Aj26PYm2lG+wlTmPEbM61ys38O5rDl
         4vrx2GZEsdB/G/AdhQwSuNXv4HPiR9LItV7xKK66iwUquB/+zjFB3CUu0zWROuwztcgZ
         pVQh+LPUkSMePeoxIGiqOZktzGYEDrUoSASxU9zSlWSvi+tXSSf7Xtka192QMeY2WR5r
         gO5b8HNEYwwi9LTGQqxAZQ7sLSU+nO+XGvTBYe+ZNUzIiFB++jqY9J7tZI6Rb68fTT50
         AKbA==
X-Gm-Message-State: AB4q+uH5K2pGeLawl3Sn9BnvhtlMyQ9Hjcc5zi6pmntkB2p8KeECxz4U
	FujCb6bFDtlEl/eeyUMBiByJlX0PV2NpqqzRl/iaLRuIVpHEyhnr+Ath44CKFA==
X-Gm-Gg: AZFdTZcMhYb+R1Oa6iuWbUqJiIpDk4MKAy4PXNpir4GrDu4MqjGBxIfxjVZ7VHAu44b
	NjmfieVhi8yLkec8zsm/94fkViDUM9hz06Mfmmp8uFljeoYwKEXRcs4ThwXWiIZFM7P4b+XRRFF
	k5upCQDUveVovUdE4j6T9azstUaOIMgBcK+MLldQSxT9W02oXgFSj38B9ieLWEOz2excShjUkHK
	BxV9fdJqB53yQGhDWgcngo4Sp1jBasc4kDckiA55NtX3ZkClpEheYrvzzS4WyerROkXSH8Hc+4X
	RJ9EJFwarFK/9V9BNkK/J6r1gf4UlxC8H14hQ5wEbEHi0ixvvYWi1GTfrggcIlX3xvTtXmDub+4
	3U76AdcDzilXIH0Yh+dCUUZl269ClYrpTZJ5btnh+srnJ0E4kmVEwl0NewXCHTJ1VEpzIXzM2x0
	gN/43MRZdO6RTnVElLtwKZBE0FEp0CkCXWDPvcr4m6scXh3K9f8JR5d4n5CH6MfqdLuC2gLjrVK
	RXpzitnice/7nQrVYejmy3Ca17paqRWJS7AN5D5cNRR7+3Kul0HzbFUuvlsJK3tSOLpf0L9jYS6
	T1BFYL5EEusjsEb3/yoF3PAedTzXIIlw+PATJa3XUYVAOyP3P6lRCBjW8yjEJMfEVwBTCgikJcw
	yy99KsfYjbT2fcIxsEWq48Kui6YO7lIlZq4wMVz0N
X-Received: by 2002:a17:90b:4f44:b0:3bb:6668:32b1 with SMTP id 98e67ed59e1d1-3bbbaeabc73mr3479264a91.5.1798050697622;
        Wed, 23 Dec 2026 10:31:37 -0800 (PST)
Received: from localhost.localdomain ([106.51.119.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm21751747a91.10.2026.12.23.10.31.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 10:31:37 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org,
	Patrick Steinhardt <ps@pks.im>,
	Toon Claes <toon@iotcl.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Nikita Bobko <nikita@nbobko.com>
Subject: Re: [PATCH v3] history: refuse to rewrite branches used by other worktrees
Date: Thu, 24 Dec 2026 00:01:31 +0530
Message-ID: <20261223183131.98078-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <xmqqld5jkyq4.fsf@gitster.g>
References: <20261123103911.98860-1-aniketgupta3001@gmail.com> <20261127173252.7794-1-aniketgupta3001@gmail.com> <20261219133346.87129-1-aniketgupta3001@gmail.com> <xmqqld5jkyq4.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Unlike things in builtin/, "branch.c" is supposed to be a collection of
> library-ish helper functions that are reusable.  You need to think
> things through before piling more and more file scope static variables
> here.  For example, what unit should "own" an enumeration "here is a
> list of checked out branches"?  I _think_ it probably should belong to
> "a repository".

That makes sense. I will add a preparatory patch that moves these
variables into a structure owned by "struct repository" and makes
branch_checked_out() and friends take a repository.

jm/worktree-rebase-bisect-checked-out adds another static strmap in the
same place, so I plan to base v4 on top of that topic. Do you suggest
having it on plain master?

> Imagine HEAD is on 'main' at commit A, and another branch 'other' at
> commit B (not an ancestor of commit A) is checked out in a linked
> worktree.  Running "git history drop B" from 'main' fails because
> 'other' is used elsewhere, and head_mode_would_refuse() returns false,
> so the hint suggests --update-refs=head.  However, running with
> --update-refs=head then fails in setup_revwalk() because B is not an
> ancestor of HEAD.

That makes sense. We should give the hint only when the commit being
rewritten is HEAD or an ancestor of it. The hint that "squash" already
prints on master also has this problem. I will take care of it also in
v4.

While testing this I also found that with v3, the hint from "squash" is
wrong when another worktree uses the branch HEAD points to, or when a
rebase is in progress in the current worktree, because
--update-refs=head refuses then. I will fix that in v4 too.
