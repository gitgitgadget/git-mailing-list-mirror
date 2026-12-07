Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672427;
	b=cAdVVsLp2UctiHiioPstxY/kykbBpdqJWOO7XZxnQuCaQWZknzh5s28+WVT9kDm0m9NR
	 MijQLGJF1wMqjihZ7SlIImOioiDO7vwhaP4wpWpDox5VkehX0ECcx10bfezFa3FfoF5bu
	 yjIdPrh3YbexS53Wu6RL2HmiDQu+X+KFnUMH/NFVrAeSYF7pqzLrK14Eq1iWDD9UmKH95
	 p6Z3cHWMZwtapORQSNOkrPJUj8dGVHQiSNiYQifZjEOHqPGB2JOvczfiOkEtgM/mfMM1K
	 V/dVOiYrbhDBV/cgxmL7GvkP657l8OUwmnhRs6dcd1SVqddADm5YK7Pu4btTlkzLZnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=0aTLTRYSi88+tX5eJGBWMiU2tNGI1qgZMDSbmHRK5Hg=;
	b=AvIuJNqNorgxqRVoY07T/3PX3XjF/mbfDW6iXs3nFzMVzEF00vm2i8K/GIwST3Kc4AhO
	 KHIFDJz1lyrztRSc8GIhJA557CrtR+t20jEBqfQGHQKuuFaK8KYT987QhQTDYopC82T6y
	 BGrZELZVLohMPy7pHKU0PT5T96XPAZkq1UYl5qOM45tEVDaBEmlHZAMznAXJP7xeMijbM
	 7aM584+pn9mtF9d8S57pu7xuaS6p9zqgH6x/xvyMbltUd4CZ5sNfUDwWSuXD4luC7X4Zj
	 gyZ3Cd8Op+ASViGep4Buti+IyB/fLxlKvJjcknur/SjvrnRZChSwc99SfR4bcJd8ngA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOlc4MOM;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDDD606A31C
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDDD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOlc4MOM
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57ed36fe5eeso1696802b6e.3
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672426; x=1797277226; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0aTLTRYSi88+tX5eJGBWMiU2tNGI1qgZMDSbmHRK5Hg=;
        b=OOlc4MOMey/nURSUH260IapvCeGmBERYMYFlV8ZSw32JGGB0ZXAvKqG08tK1VWtqnp
         88rVczNEZmEBhms0CyntBlowshpD7dWI8aWtQuWNOh+TmavasgD/EbwSjCl3/IVcdnP5
         nMpEAVZdOqmMSwTWSCX7v7DqoXvK6/VoPuADIjUfZCdVx64j73MgVnB6Njuwb/1Hjvpu
         d/c1tXaNK4A++oIIs4Zl0vzjBhcQJ341p1FGwvrYFBiw9VvEPBMEf8h5cINHOQiecMlw
         f/l477U5W+NApWF87yenbQPWRLBi4JKrCvjajvSl2nU1IZL7ES0Toz3TUrSWGTjyDDOM
         RHJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672426; x=1797277226;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0aTLTRYSi88+tX5eJGBWMiU2tNGI1qgZMDSbmHRK5Hg=;
        b=RvugphA+tHJET2herud3M5cBjsNhd2WAbPPu5lciJXKTeAeY+nXzIhc8tIcJgqozEO
         wbFx29qcp7eIyxkaqUBUTktv8NH1zmK5wD/nk2488pK9DzxnUO3Ka+5Vt7ZzeTZLe7SX
         JgTZCeWTIZVbHBleFUFq7PSIhl0cCiEZCsTl7qcCczu07gTvh8AUpbDw+jleHsI4I/Ld
         vhwPGF8JjsWCcR/83H3xCpOl/ip+td2T+RS6rO6zOaATRCjhNvfz9a8XLVi06yVozdFD
         WgeB8h+5nvz6iwsSULD0sQardZ97RLUzOfZfh60QokLsllS7g/jvnhIeCGtlLKC7gzvF
         Azdg==
X-Gm-Message-State: APuU4Z9bZKcqdDaLDx7XNvMcAEThPe96jLgXQrrspmwts9asuixH3xOB
	IaaecYwt3RI5ned/mLg9ktMzXHuuTneGAcQfUj++Yky9Cw3LoJEOlMFRxAIw6Q==
X-Gm-Gg: AZFdTZeNpqvNBgGOizKDhYHV4Os0/UsedNA3m+W3YOYztxiCQ+YH+QyK9GTJieLQ01V
	cDOMigHaRBOK2emYPubnDJJY+6rrU82jKjnW7CyVyZVrKMvC725Ou4gD2/lkODW0hdLHO57tFJw
	XZptQ8aQrH09SviRZXxStLN4iqFblx4yFlYxc0uKi5e0bd91wKH9n/wGU2X2CayBSLEqXWYESik
	42FTRcueHGl1N8ibWeO/kIOwwykgLEU9mlsWHIlvhCIByIHi2YXomDHYdftv1ZoW2a4CfCSlntt
	NFcWnSOkmEBtQh6e2EOeA+QIJGYeyh+GqVNUQrr5M4KKX0ZU9XYQrXVXUzooXFUdr4Ror9lpMmk
	4aIgPcJAQR14UMW8Oqv64okmFvqH6wjJ85KD7yndUfppianmzGRh3zC0hVhTF/+OVheFwP0IxbG
	xzhb5fK8/1QgovdFc9MaPiJYVasrWw0qkwkDvjuMAYbautljQv36IOekKlvnGLL2LHDc+bLA/xF
	sYRFY6WT3lYn6ifT4fGB3H1Ar9VcrBmaMBv1gwjHslR4096F3f7a/IgKYdnqLFezZPV5lIrMTj2
	Y27zVT43YjqGvm9iLQTan/+uJdzCEbU=
X-Received: by 2002:a05:6808:1394:b0:574:524d:f242 with SMTP id 5614622812f47-57f207d3c5amr11324391b6e.26.1796672426139;
        Mon, 07 Dec 2026 11:40:26 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65fed6sm8050714b6e.4.2026.12.07.11.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:24 -0800 (PST)
Message-Id: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:15 +0000
Subject: [PATCH 0/7] repack: harden --drop-filtered and support --filter=blob:none
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>,
    Christian Couder <christian.couder@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Ravi Mistry <rmistry@google.com>

This series fixes several safety and usability issues in "git repack
--drop-filtered" and adds support for --filter=blob:none so partial clones
can evict previously fetched promisor blobs.

Patches 1-3 make --drop-filtered safe against data loss and conflicting
options, Patches 4-5 make it usable in non-bare repositories while
preserving HEAD and checked-out files, and Patches 6-7 speed up pack
scanning and enable --filter=blob:none on top of that foundation:

 * Patch 1/7 stops filtering the non-promisor pack so locally created blobs
   matching the filter are not permanently deleted.
 * Patch 2/7 rejects repack options that conflict with --drop-filtered.
 * Patch 3/7 honors kept packs, --local, and preciousObjects consistently,
   and aborts if promisor pack iteration fails.
 * Patch 4/7 adds a read-only index loader flag so callers can inspect
   sparse indices without expanding them or modifying disk state.
 * Patch 5/7 checks all worktrees for in-progress operations, disables lazy
   fetches during pack and worktree inspection, and preserves HEAD and
   worktree index blobs instead of aborting.
 * Patch 6/7 iterates promisor packs in pack order, reading object types
   directly from pack entries and failing fast on iteration errors.
 * Patch 7/7 adds --filter=blob:none support and collects matching promisor
   blobs in a single pass.

Combining --drop-filtered with --geometric repacks or automatic
git-maintenance runs is left for follow-up work.

Ravi Mistry (7):
  repack: do not filter non-promisor pack with --drop-filtered
  repack: reject incompatible options with --drop-filtered
  repack: respect kept packs, --local, and preciousObjects
  read-cache: add read_index_from_ext() with READ_INDEX_READ_ONLY
  repack: preserve HEAD and worktree blobs with --drop-filtered
  repack-filtered: iterate promisor packs in pack order
  repack: support --filter=blob:none with --drop-filtered

 Documentation/git-repack.adoc   |  40 +-
 builtin/repack.c                | 192 +++++----
 read-cache-ll.h                 |  21 +
 read-cache.c                    |  55 ++-
 repack-filtered.c               | 314 ++++++++++++--
 repack-promisor.c               |  15 +-
 repack.c                        |  20 +-
 repack.h                        |  28 +-
 t/t7706-repack-drop-filtered.sh | 738 +++++++++++++++++++++++++++++++-
 9 files changed, 1243 insertions(+), 180 deletions(-)


base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2352%2Frmistry%2Frepack-drop-filtered-fixes-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2352/rmistry/repack-drop-filtered-fixes-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2352
-- 
gitgitgadget
