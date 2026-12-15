Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339930;
	b=bgwoFdzEOK5gn4rCFYA/Qcaulwf0OOBm0vH/5kuYuep2PFLhwhUdSg7e6KV0HRUKLLOs
	 OPLpZrDvNmWzchDnoeLWSbttTaN1oQbp2327+f51I35cpCtyimEgQr1f+HZkt35K5O+A1
	 8s9hdnmG2jXtvbgSVTVhcdk65Y35wC4xW+JTldMH/NKZjEfFMwGPhuJdDsNoWC0fA7TLV
	 G3iHU1b2LadP0yHvwT53g0m9tASdNrP/kyVBnB3YaUhB8IGVVwsTG73dzyBxDzAwM7YRm
	 INvWp3izvkhL78bFwRKsmugu3qOjZmyqRd/tF8Nf79BLpQHofrz9bC7UW6F83XdgMUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PWo36hDMunuzNn31fG1dLhOSPrY/eg8/JdpGQnds1Vc=;
	b=IcpmteOZSc7TZMduZ82fqYUjQnyApORPddFgjpsyniORckbGzHl39url+3mYUQOjIkzj
	 x1vgU5z3UnFmOBOn6uKo76ekOvmqAOilnSS1TiZYqEo0nSU4uwGjuyZrNWBD1y+1jE5AQ
	 tVJQPRgAr6irYlfnjMqOJNVgSw0z7QsMVzSI4RnaH9yJN82FbFdibZC+D12RglsHzUlG+
	 417Ev70sAhb5W1yt4knWtqeyfTrL866loLou/F6VH6Jhkaxxi3LztBnHp5qF1n5e8tjMg
	 zf+JZbzH0rFPSQOrGiiZ++xt7QhXgdJ/iFoNLKFZTImQV30nHZa9i/F8CUyX9llR6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=di0HVXf2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C07606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 13:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=di0HVXf2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so6395995e9.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339928; x=1797944728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWo36hDMunuzNn31fG1dLhOSPrY/eg8/JdpGQnds1Vc=;
        b=di0HVXf2rvRtLotYuZyL/pxo2SvTkTGDlD9y2UkriqbOZ9CFfiXVIGr69Klpg7GAxG
         tpZkHVzbTwwY2b+wvJsJ+3s7SW1miuBIjo2aLWKzipPkM4j84SshNIkwUMBOuDunVTek
         hB4i3YAilS+Du0OmaCXlqytNlKoZU2C+cU4O0WCD+Tn4iN0RadL2xoG8vqCgB33p2Vu9
         /8ZjzocVjj5x+qZpphs3RzOn/2U2e6GqA+zJZ2YuxHf2STZdQesnpftsbI+hvsSR17Dj
         IhTXM8zlYX0d8u7X4HXbvaykPl0eO+tTtCa5njendpb165JZBlrgUCNcIP5rZBbG7Jzj
         C41w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339928; x=1797944728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWo36hDMunuzNn31fG1dLhOSPrY/eg8/JdpGQnds1Vc=;
        b=u12K4/NsFIeBjfA72czfazPGVvU9AG5snvw1KKozc8/MIiw176d/O9vKCCuiQi5Gh4
         KwhN8LSIBT7vWsJf97kDTUlKTvH48SfegYV19hHNR2QyZG/wTKgtIGLACTCsn2VC9lGq
         Uqz2C1p2i0s9BpMJs0EnQBp9NXWQvd7i19L8ABcFbf0aCAsEbgzhmYhv+ukXEbB7zkoz
         NYfI1+VNACEoR7nTQ+Xj80neB9cOWVnni7PCqL1MASIPR+QVKWaNjavomwuvcdhPgkoE
         iR83h7CmA9f23nBk8FK9AgOTEdaPB9py3ACbNJjiNIoFz3IR9SohZDjXQeTv5JK/EM/c
         993Q==
X-Gm-Message-State: AB4q+uHTwGd0Mpk/CVNwXZLHDF5Gt1/JEwd6Y+r0H7XmLX18mcESxwuF
	rGt6tPe/cDsAocPCXEkOvaJOq4zL9M9gwHLpCAlPW3MewNsWZRZZX4WgC6h+lQ==
X-Gm-Gg: AZFdTZdsK8EqQ0ycc5RKfzsUrvy4qaZZJtlyjBdCZQdBERQD9u31UmBlZNbsbM6vwfq
	h870lwcaqEkvcDRsxuFRfjjzp5+PxPUoKcUWehVxapcVhPRvWIoXyaZ660UqK2ODA7MW79hmIh2
	J630KzCOY/Nsiy1MEuK5S32EKOhk/vEskPh4EctHI3fCi3/LSyYzN2gRbUxI+UvnHD3d+Xyp/Vp
	X0ZzfvmedZDxPZh7tXfUS2HsoRXdg5ll+dK21wswrLrKaiciFj9N3qoktH/XVeOAVfdii81oOb2
	MnyfuQx11hbDGNzPFF9ZiO7gC30B9azoQloX5KrTDWRm0944SFQEdqoQlbufn5vWqObyHkwgJAc
	vuBlv3+8wOoudhwkxdIbGmSl2ZtdhRWU/sI+c68P5K0v13Js74NmhR+t/LN/mcVvxKhQCeKexrj
	y8yhZhF/XS+ZwsFzjY6jDdKHoS8fPxrBjx9ZHN7j4hHX794GTAX7S1eeRsJaP8gNrzBvy7TtShh
	8V9zEdYC+vUAp3SNEjFJSqW2JczbO9UmvvpgDMcpcgYrcajZx+YDL4Inp9mKPGGYTszGiEIG8F1
	mYk+7coK4OX4M32crvcpCbO5UB+3dEqvHuyveKEcc+dWXDvBPE6bbT/iAbWFJlI2vhZF0U+zhF0
	cgGbtQuTHmjHBTy2/koL/Htjwc0M0GpFVRgr/RMgost1tunBuE+/4uLvA4n95SNVkl4Zd/bP1Tj
	JZH+8v0rs/ynMoqKxiYfpZ2ail3YaVr82TvymLrn/n6k83kNJavLzPFHHpc5K+ARBVHS/hpjCjb
	Pj2XjLY/w==
X-Received: by 2002:a05:600c:4595:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc3688e1b0mr184389915e9.9.1797339928352;
        Tue, 15 Dec 2026 05:05:28 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm69948785e9.13.2026.12.15.05.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:05:27 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v3 0/3] Allow merges with results over 2 GiB on 64-bit Windows
Date: Tue, 15 Dec 2026 14:05:19 +0100
Message-ID: <20261215130518.2584405-5-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261214165047.2377520-4-christian.couder@gmail.com>
References: <20261214165047.2377520-4-christian.couder@gmail.com>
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

Patch 1/3 also fixes an existing bug: since c6a4629e32 (odb: use
size_t for object_info.sizep and the size APIs, 2026-06-15), a
delete/modify conflict in `git notes merge` on a note of 4 GiB or more
silently writes a truncated note on LLP64 platforms. That patch could
be applied on its own.

## Changes compared to v2

Thanks to Patrick and Tanga for reviewing and testing previous
versions.

  - Patch 2/3 is new. Without it, removing the `LONG_MAX` check would
    let `git apply --3way` silently write a truncated file on LLP64
    platforms when the merge result is 4 GiB or more, as
    `create_file()` in "apply.c" and the functions it calls used an
    `unsigned long` for the size of the file to create.

  - The commit message of patch 3/3 now also mentions `create_file()`
    in "apply.c", and refers to "the previous two commits".

  - As discussed with Patrick, removing the unneeded loop around
    `write_in_full()` in "notes-merge.c", and the `ssize_t` return
    value of `write_in_full()` itself, are left for separate series.

## Base

This series is still based on a merge of `master` at effcdde351 (Merge
branch 'master' of https://github.com/j6t/git-gui, 2026-12-09) and
`ep/size_t-object-and-buffer-sizes` at fbfee293c9 (convert: use size_t
for text statistics and ident counts, 2026-12-08), which is in `next`.

## Overview of the patches

  - Patch 1/3 changes the size argument of `write_buf_to_worktree()`
    in "notes-merge.c" from `unsigned long` to `size_t`.

  - Patch 2/3 is new in this v3. It makes `create_file()` and the
    functions it calls in "apply.c" use `size_t` instead of
    `unsigned long` for the size of the files to be created. This
    prevents `git apply --3way` from silently writing a truncated
    file on LLP64 platforms when the merge result is 4 GiB or more.

  - Patch 3/3 removes the `size > LONG_MAX` check in `xdl_do_merge()`,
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
tests passed with the series applied.

## CI

All the tests passed, except for one macOS job that was cancelled as
no runner picked it up:

https://github.com/chriscool/git/actions/runs/49493945781

Christian Couder (3):
  notes-merge: use size_t in write_buf_to_worktree()
  apply: use size_t for the size of files to create
  xdiff: drop LONG_MAX check on merge result size

 apply.c               |  8 ++++----
 notes-merge.c         |  2 +-
 t/t4300-merge-tree.sh | 13 ++-----------
 xdiff/xmerge.c        |  4 ----
 4 files changed, 7 insertions(+), 20 deletions(-)

Range-diff against v2:
1:  9f4627f8ae = 1:  9f4627f8ae notes-merge: use size_t in write_buf_to_worktree()
-:  ---------- > 2:  57e96fe55a apply: use size_t for the size of files to create
2:  f8c454a397 ! 3:  bb5e60883b xdiff: drop LONG_MAX check on merge result size
    @@ Commit message
         'jk/xdiff-size_t', 2026-10-15) though, `mmbuffer_t` has been replaced
         with `mmfile_t`, which uses `size_t` for its `size` member.
     
    -    That size was still passed to odb_write_object() and
    -    write_buf_to_worktree() that accepted `unsigned long` arguments, but
    -    the 'ep/size_t-object-and-buffer-sizes' topic and the previous commit
    -    have changed the types of those arguments to `size_t`.
    +    That size was still passed to odb_write_object(), to
    +    write_buf_to_worktree() and to create_file() in "apply.c", which used
    +    `unsigned long` for it, but the 'ep/size_t-object-and-buffer-sizes'
    +    topic and the previous two commits have changed these to `size_t`.
         So the `size > LONG_MAX` check in xdl_do_merge() is not preventing any
         truncation anymore.
     

base-commit: e027025c9f47b5f99ac9f5d5f6f8ee597759b008
-- 
2.56.0

