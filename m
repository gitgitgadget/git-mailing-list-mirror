Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267071;
	b=ZpVdvRg3GZr0r6glefVfF7srRvy84M1RZdwMg07ic+05A80KVlLsilRxwlW/rWEIYdG7
	 nO2K9nvi/+qVed6WTcFY4K6QuzY9RnFjetAq16gtVsp12zhrLtnS51x/1Z5RaRx2Ie1wY
	 D0Z0IFsEZyUJPWmkXG5j6rMPIU/39lMWlrTPJuQzbjEA6YJWLSdQITdmNnU3B20EhFduX
	 ImYnXoozDvt0+oXUcP2KAdojR/PD/LgghUTtqCUyZSFrcBdvUV7ellJ7UiBg5M89SR9zZ
	 rtzcNpG6cin4WBiR/BGvBB6FgHZ+4rpozu0E7nSX3v06PtXv2Tgt8ELsb8GfCLmjXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E0N+lPCWgozwO5o8CDAb3/80lem9p2zpFbQxlA+8YxE=;
	b=qxS/xN4Q06L6rtbPKe7t5xUGXl1BRuh/n+k/zm9N1MPI/Vz8D447cUvPPb/Hn3NfnWhx
	 wT2fkQbdxqoZR45HfxSEwTlFPQ6uRV2/OWBYOZKdeKmIIOyJ3jhYx1GHdA24Xal1r4SzR
	 qfg2tP54oedVAODQ0X/GAjL+ejaO/JNi8jch8feTu5rpm1jx9v9fXyz7wtsig/BDd60km
	 apHs541tcOvSiura+R2ZYkpumqxsP+mKpFcjm/1Qnl7NdZmJyoN/dED/fluinGuHvXj+b
	 SbA9LVuyWouPBk8Oh5qegTiufJa1sf18hvdpnWTzOhquNI1RhrsiSuYQRV589Ltijrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9gIW8w5;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08583606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08583606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9gIW8w5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11151595e9.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267069; x=1797871869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0N+lPCWgozwO5o8CDAb3/80lem9p2zpFbQxlA+8YxE=;
        b=h9gIW8w53OiIMpwiiEUBi9N6tqNBoztfJBCoV/++UnipvOTXxAnGwJGFYf4T4puHE6
         WCIFq5JRiH4YuDWJBzRQGsSNGAy6ueVyQGwEnAJ7w1iiq6koz7YBjHyvNEaxK/i3rk/j
         P58oLlSwF0bTTMkUXyqXzxw5IjlfE5o0TURCndT22+9CXSXBCMKwtM7NUDk3owCAGeim
         sN7Kq0RKhq5f2luB1GczpxOhqfC9w9EygxfRgfQTFWWCvUvXChnCXQRwTeKyWpe+Of/Y
         FhhNYghy/stEihSqQBdT66RVcwLnM3dx3UcZozOwt79TIBJrMXI8Qr9zGsRVtAKNbqcf
         QHug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267069; x=1797871869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E0N+lPCWgozwO5o8CDAb3/80lem9p2zpFbQxlA+8YxE=;
        b=Kpw+GyrUoJKxfq82NW1ktkPOIUisN1pdB9TNBt5CY6IWdk2aQuCfv3aJ2zuEN6hDcW
         mFflXkIKBv9kjdWm8sXv2YbhaveCMI+eQBRzTdNBJqtER7ZPBsPwOYJahV0wa5LbqDtJ
         3Fas+ac88PWpsfbmeszoVLu6/BSZc86+Rz7wsqxq62QEpsH1LDXv9DoaWe/p0jfVDSey
         dS9ZrReeGTU0Ltigxs1UqDi+xlFDV0GQKQkfm7CcY3+bywu+D/QHFv7OlwKOReyxmfzd
         FXoTiTnuzR/t6Vb1OWFx4triGOUpsOL7wh3UlUWFNziAlT1TLrw5LyQ9ePhWaEWK6M3p
         JVZw==
X-Gm-Message-State: APuU4Z+i72hb0IEFPDr3K5EUVHqq50cpqweAy1njxLW8YOV/xXldfYpC
	3oEKA74RIAG2OSJdU3p87yDFYknoJMzFMg1TIwB/uJLjYMQSkBK5o65v5Jk8Hw==
X-Gm-Gg: AZFdTZcan9JAatZEmdLYCZ0qmiWF8XD0LYh7EMKlqsHaGk7jIz6wp7CWmpVAUddpF5P
	QMt8c0SlEO6rlfust/n0s9SbvM0kLiWI2+3cEceGPOM1guGxirAE/4T55ZK5i7tsoUChtZlRbvD
	vIpOL6lwTVPl/mSPU/NntEL1gu+vPG+sUOdp/3WArA9jtkR/p1WrxRkZmQe0pWpZ6kfa243N3Ot
	JmDiT4U5EYphg9NRmLw3wQXEjn5YgGCUawGmduS9SXrUIp+xjJwvKrapIV8imhZOsVUElUb2G36
	x4P0dFAkwzQzyKUx/rLxw3556MiU+SWxYxEVVZz0pB2p3nupbNChYuJiGf254SdAGPP0PoY4wPI
	HWGUfgjAJnRiw3ssMXCHEI/AESdboPSWfPO2vDy95wH30AlY4m6NInqUl47DjvWhS5XSnYDiz93
	y9dNpYdmh0ZNAnARFFSJTau9gqELfsQtVXJvUcybar7vYp+0JxAJyH7i0294s9+TN0J6mX6MDqd
	o5h52uuEt1HAiU5uSnkvckCB4Gjm7LgaMli39zTeotustRTBONmPU0AWQLG1I2ugO4nkzZqrDDk
	ozCBR4YMYFpQATRU4ZQ3CjlQMm/HdjDlwyUKs9RZW9C5nD5mjvPftrAemSOPWC+QF8cP7ThFVIK
	4fKTAA4WzLDHJ/mT4NCnlwA9jv42PmgX0sts4dzVacVaIR5/X2ZHmHTYlKgU9Y/pfrDLuPGbLY7
	CrHpO1Aalolz0XlZO9KbHrN7ZLJZynE9gTJAmCl+A=
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bc368dfe08mr130533305e9.32.1797267069064;
        Mon, 14 Dec 2026 08:51:09 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm11134385e9.10.2026.12.14.08.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:51:08 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v2 0/2] Allow merges with results over 2 GiB on 64-bit Windows
Date: Mon, 14 Dec 2026 17:50:48 +0100
Message-ID: <20261214165047.2377520-4-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261117174353.1158905-5-christian.couder@gmail.com>
References: <20261117174353.1158905-5-christian.couder@gmail.com>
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

## Introduction

Two recent series improved how merge results are sized:

  - `jk/xdiff-size_t` (merged by 81db32ddce) replaced `mmbuffer_t`
    with `mmfile_t`, whose size is a `size_t` instead of a `long`.

  - `kn/safer-mem-arithmetic-in-xdiff` (merged by 1c93cc03ea) computes
    the merge buffer size as a `size_t` instead of an `int`, with
    overflow checks.

As the latter targets the `maint` branches, which don't have
`jk/xdiff-size_t`, it also makes `xdl_do_merge()` fail when the result
is bigger than `LONG_MAX`, so that it cannot be silently truncated
when stored into mmbuffer_t's `long` size on LLP64 platforms like
64-bit Windows.

On `master`, that check is not needed for `mmfile_t` anymore, but as
Kaartic pointed out when that series was discussed, merge results were
still passed on to a few functions taking an `unsigned long`. This
series converts those to `size_t`, and then removes the check.

Patch 1/2 also fixes an existing bug: since c6a4629e32 (odb: use
size_t for object_info.sizep and the size APIs, 2026-06-15), a
delete/modify conflict in `git notes merge` on a note of 4 GiB or more
silently writes a truncated note on LLP64 platforms. That patch could
be applied on its own.

## Changes compared to v1

Thanks to Patrick and Tanga for reviewing and testing v1.

  - This series is now based on a merge of `master` at effcdde351
    (Merge branch 'master' of https://github.com/j6t/git-gui,
    2026-12-09) and `ep/size_t-object-and-buffer-sizes` at fbfee293c9
    (convert: use size_t for text statistics and ident counts,
    2026-12-08), which is in `next`.

  - As Patrick suggested, patch 2/3 from v1 has been dropped, as
    Elia's "odb: use size_t for the length of objects to write"
    patch in `ep/size_t-object-and-buffer-sizes` makes the same
    code changes and also adds a test.

  - In patch 2/2, the commit message has been modified to refer to
    `ep/size_t-object-and-buffer-sizes`.

  - In patch 2/2, the following trailers have been added to the commit
    message:

    Helped-by: Patrick Steinhardt <ps@pks.im>
    Tested-by: Tanga Joris <tangajoris@gmail.com>

## Overview of the patches

  - Patch 1/2 changes the size argument of `write_buf_to_worktree()`
    in "notes-merge.c" from `unsigned long` to `size_t`.

  - Patch 2/2 removes the `size > LONG_MAX` check in `xdl_do_merge()`,
    lets the `t4300` tests that expect a successful big merge run on
    LLP64 platforms, and removes the test that expected a failure
    there.

## Testing

The code paths changed here only behave differently where `long` is 32
bits and `size_t` is 64 bits, so Linux and macOS CI cannot exercise
them.

One needs a 64-bit Windows setup to run `t4300` with
`GIT_TEST_LONG=1`. Beware that it needs enough memory and disk for a
merge result just over 4 GiB.

After v1 was sent, Tanga Joris ran `t4300` with `GIT_TEST_LONG=1` on
64-bit Windows, both on GitHub Actions and natively, and the big merge
tests passed with the series applied. (The only code change since v1
is that the patch converting odb_write_object() is now Elia's version,
which has the same code changes.)

## CI

All the tests passed, except for the four macOS jobs that were
cancelled as no runner picked them up:

https://github.com/chriscool/git/actions/runs/49329247607

Christian Couder (2):
  notes-merge: use size_t in write_buf_to_worktree()
  xdiff: drop LONG_MAX check on merge result size

 notes-merge.c         |  2 +-
 t/t4300-merge-tree.sh | 13 ++-----------
 xdiff/xmerge.c        |  4 ----
 3 files changed, 3 insertions(+), 16 deletions(-)

Range-diff against v1:
1:  df315af24e = 1:  9f4627f8ae notes-merge: use size_t in write_buf_to_worktree()
2:  0ea9732e0f < -:  ---------- odb: widen odb_write_object() length to size_t
3:  e2e4ac70b1 ! 2:  f8c454a397 xdiff: drop LONG_MAX check on merge result size
    @@ Commit message
     
         That size was still passed to odb_write_object() and
         write_buf_to_worktree() that accepted `unsigned long` arguments, but
    -    previous commits have changed the types of those arguments to `size_t`.
    +    the 'ep/size_t-object-and-buffer-sizes' topic and the previous commit
    +    have changed the types of those arguments to `size_t`.
         So the `size > LONG_MAX` check in xdl_do_merge() is not preventing any
         truncation anymore.
     
    @@ Commit message
         b1313872ce (xdiff: check for overflow when computing merge buffer size,
         2026-10-16).
     
    +    Helped-by: Patrick Steinhardt <ps@pks.im>
    +    Tested-by: Tanga Joris <tangajoris@gmail.com>
         Signed-off-by: Christian Couder <christian.couder@gmail.com>
     
      ## t/t4300-merge-tree.sh ##

base-commit: e027025c9f47b5f99ac9f5d5f6f8ee597759b008
-- 
2.56.0

