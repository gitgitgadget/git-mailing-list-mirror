Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253781;
	b=Fq+GGJRDdAe3Uap7eFt8jfhzb4kQqr9WfO+FqTeuJ28vUvrVXrYh+yu3cQ8xDz9sHItm
	 NymTl9a8LztUjBbP06zDWrQgph+Ygm4Lv73RbFwkA5IGppCMDGkXaB3LzrzS5BKR+rNQZ
	 8p7HjvviFV4tYf8lzvTc2MJ/K2luJmfIQi2aaKQQ3pq80ydOnI9WBcfhQc7oJul6ulQpG
	 TKdiz8MW6J7tJo7KJhtYKMB0tbsr8i7S3YwTEuK9B+R3p0YmVZswuwR0L77yW0m/ht4hk
	 2YywohZJyqF9+cL3ovwucollTl7+cUEkLnoDBuvN4LGgLCBe0FuTEtEKVxo1117x45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3py+baDM/Sx4J/636Ly17chhKuMJ7c+FqF+jqh6zKhc=;
	b=YvZBtQJTZMFz5G2b3nYqcPjt5SUlbipAgqKNYFP27LjUkvSZ27r6ESNBEHOdpYZnnmS8
	 QFzO1IWy+NN4uo1HXcO3NXFt/7CV1geB/+zz3KmIIG00A8Nj3+KdSOKyb1J0XWQmcqTwg
	 5G9S/oK7rXBiS/dWJ93r8Qzc9WL5iODMsTx+6n0IevbQ9MynkOMpIlynYjuzSGl2xCFut
	 r2s6MH4Rr6hE6KDJpZk2w/akG9AudXfPkCLD3nPKwGKDRma3bvgBZqiLvYOX1QPkETfsj
	 HE42NPKK6/So1R/P21suziPVyD12EPIxq6OmlLHJy7kCSfDDg+WqtdktBsNJd/uzvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feyE5J+6;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04271606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04271606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feyE5J+6
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2155854f8f.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253779; x=1797858579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3py+baDM/Sx4J/636Ly17chhKuMJ7c+FqF+jqh6zKhc=;
        b=feyE5J+616QKxaWs5mhKKs49aEK5k7wXiNwLUER5xfeB7py5O8tYavSKsW+AFJer0F
         dzsr8zXdG4OcpSn/f2drcD9IHuBA9Cvo+dXZklSFN+78vGoqnN4hmnE6V6KD6lePzgVC
         P6FEpiwGajYgK8QSTpywSMXmNd8yyafNfdSwK6WSFB6615jAooTsmJBXBNLy3ALQRKY+
         LnYMKPlOu3ssHy4mRiDDXE9Onc2sq6d5bW4H/kq5MikKPwi7ypdKgZ5uaaJeFxZTN138
         svtRpstseRzuKUMKHGgHavu9yJIbt99vVDQW1bxiu9LLwrC9StJZPvsR6zLPIG8BNO/j
         TxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253779; x=1797858579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3py+baDM/Sx4J/636Ly17chhKuMJ7c+FqF+jqh6zKhc=;
        b=g2UbMtcH+Xpsmz1NmHuXfwdz5ggfSsd0siup5fnKUO5M2qVrxZ98LY9Dp3+O4FK/s5
         SF/BQpqjlwEBbHM31k988VRaFkpNMXobW1DkoCfs8GJQ7+751YDghMHDrPWvRMpMBO+G
         TgUVlOWuQc7FEDj3L3e2NxXIPmCiaFVlCxHnQdXEjy8EIrHeZnE0qrhR61tFfqwaz45o
         qyZlpsdRFu40KYmvjfstUp2fiJAGXMvEKrB/TarHyT0Bu4veYFR+7koHi0VGcBA0dYz4
         ltfTnk6dMcn/byRdO5p20gtKJnbOXMipZzOqV+HMz4C+1P8UPAFd9SNp+GW0vXVid/w4
         zoog==
X-Gm-Message-State: AB4q+uG5LQJf+z0FV3WGHFbwU/4LA8rELCxBt3xGNZYW4SAUSGPMq1/d
	+nG5LPDXOvw6g0JmcASw7FCG/e8Ia3NFhL7v4C5Y0RnWJkYRxFFPl71BdLjA7JUxt+7ZRv8t
X-Gm-Gg: AZFdTZfYM/RTd17am2MwIuERbZUsRpmd3a1DYBibbf+aMeCPZQBLKu+uFwZNbXyXV5f
	7O+81a3lh5a3DoOAvs3qGg+pd3i1q8JkQ6GI6sEWYg6Wh8qkwiEmnpxyzh+tr2vurGwvedKZ/Xj
	2MFIIZAYADvVCKhqqTtT94ATK7X5hiQuUryIqWcpG4fUMzrGOAa53U+Z6dgBp2lMueZykkas9HO
	8QK4IEPIqE2T4QGDaSyHVKKC2UV69DxdliLtEiesEV9VnTPj6DswEtpGs+czV6TFVMcA4/fRPzx
	fBNoEo/Rhenyp3yWp5YKBgqW+psorA9vyBlXFlslrBeXJGyncv4fAUSfKqSzStivSnRzZ3fotOl
	yri9hzyYVGH2YKYfdl+G/mi5RqczsszYxJDrZH+n9+TZeW8kJF7FJT3F5XFDauET1wzIS8HUR+U
	dwxpFUPPcnKi9wSkgZ6e5qH0AMy+Wd9eHSy0aGcy59zoHeDswHTs59qWRwIh5ZexY6Iefm5u9iB
	28Asivmzt86GtShKHad4VKR3ey1ICBJF+4eGeXsBVB1Wigb7xWSu1Gf5ZQYbXViVnbPpBAauJam
	9wvB0uG5ZWCLYJZiIwWdtaL7wz2Ya4ngIgcdefeOf9WB1JviyFs9/d/lX/ZM39Iya0N4v1v8tho
	RmTLYFWUKrzmAarLcwWwBYVGdbl7KJpxLUgwyH0MpMeaPZAs+vQnvai14MUn9tvWFsE478Fu7zp
	8Qqp90ORaeLkQ8TTPRRFa2QMqHALf21Q==
X-Received: by 2002:a05:6000:2482:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4e55823f432mr9511821f8f.27.1797253778941;
        Mon, 14 Dec 2026 05:09:38 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm10757784f8f.22.2026.12.14.05.09.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:09:38 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
	christian.couder@gmail.com,
	ps@pks.im,
	gitster@pobox.com,
	usmanakinyemi202@gmail.com,
	siddharthasthana31@gmail.com,
	kaartic.sivaraam@gmail.com
Subject: [PATCH v8 0/6] notes: start passing the repository through notes.[ch]
Date: Mon, 14 Dec 2026 14:09:20 +0100
Message-ID: <20261214130926.116-1-okhuomonajayi54@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127220445.45639-1-okhuomonajayi54@gmail.com>
References: <20261127220445.45639-1-okhuomonajayi54@gmail.com>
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

This is a preparatory series. It makes the code in notes.[c,h] and its
direct callers work on the repository stored in struct notes_tree instead
of the_repository. It deliberately does not convert the whole notes
subsystem yet; it does the bulk of the work in notes.[c,h] and leaves the
rest for future series.

What it does:
- stores the repository in struct notes_tree;
- uses the tree's repository when reading, writing and pruning notes;
- passes the repository to the ref glob helpers and the combine_notes
  callbacks.

What is left for future series:
- notes.c: the display-notes code keeps its state in globals, and log,
  format-patch, diff-tree and format-rev are given a repository but do
  not pass it on. format_note() still falls back to the global
  default_notes_tree, and expand_loose_notes_ref() only takes a strbuf.
  The hash-size helpers are also still on the global, and the KEY_INDEX
  and SUBTREE_SHA1_PREFIXCMP macros in load_subtree() still derive their
  byte offset from the_hash_algo, so they need to move together with
  those helpers before a notes tree can mix hash algorithms.
- notes-utils.[c,h]: still use the_repository. And the hash-size helpers
  still on the global are reached from here, through create_notes_commit()
  -> write_notes_tree(), so converting notes-utils is tied to converting
  those helpers too.
- notes-merge.[c,h]: still work on the global repository.
- notes-cache.c: notes_cache_init() passes its repository through, but
  notes_cache_match_validity(), notes_cache_write(), notes_cache_get()
  and notes_cache_put() still use the_repository.

Changes since v7:
- Reword the reading patch's (3/6) log message, per review: say that the
  high-level entry points call notes_tree_or_default(), while the
  internal format_note() does its own NULL swap and initializes the tree
  if needed, rather than implying format_note() also calls the helper.
  No code changes.
- Rebase onto current master (Git 2.98-rc1); no code changes.

Changes since v6:
- Reword the reading patch's (3/6) log message, per review: describe the
  notes_tree_or_default() helper that an earlier patch introduced more
  directly, and mark the get_note() -> note_tree_find() call chain as an
  example.

Changes since v5:
- Rewrite the reading patch's log message to give the wider picture
  first (the '.repo' member, the NULL-tree contract, and the entry
  points vs. the leaf helpers) rather than listing functions, per
  review.
- Fix the helper patch's log message to call the function init_notes()
  at that step; the rename to notes_tree_init() lands in the next patch.
- Note the KEY_INDEX and SUBTREE_SHA1_PREFIXCMP macros under what is
  left for a future series.

Okhuomon Ajayi (6):
  notes: add notes_tree_or_default()
  notes: store the repository in struct notes_tree
  notes: use the tree's repository when reading notes
  notes: use the tree's repository when writing and pruning
  notes: pass the repository to the ref glob helpers
  notes: pass the repository to the combine_notes callbacks

 builtin/notes.c |   8 +-
 notes-cache.c   |   3 +-
 notes-utils.c   |   9 ++-
 notes.c         | 205 +++++++++++++++++++++++++++---------------------
 notes.h         |  44 +++++++----
 5 files changed, 159 insertions(+), 110 deletions(-)

Range-diff against v7:
1:  1d17c6b7db = 1:  178f7646a2 notes: add notes_tree_or_default()
2:  124381fdcc = 2:  7a8b241dbd notes: store the repository in struct notes_tree
3:  0dfe9934ce ! 3:  9bda9a2b8b notes: use the tree's repository when reading notes
    @@ Commit message
         tree", so a 't' handed around a call chain may be NULL and 't->repo'
         cannot be dereferenced blindly. A previous commit introduced a
         notes_tree_or_default() helper to cope with this, and ensured all the
    -    high-level entry points (except copy_note(), see below), as well as
    -    the internal format_note(), call this helper. The leaf helpers
    +    high-level entry points (except copy_note(), see below) call this
    +    helper, while the internal format_note() performs the same NULL swap
    +    and initializes the tree if needed. The leaf helpers
         note_tree_find(), add_non_note() and load_subtree() do not check for
         NULL themselves; they rely on being reached only through those entry
         points (for example get_note() -> note_tree_find(), and
4:  494e142cf8 = 4:  4ced0e01b5 notes: use the tree's repository when writing and pruning
5:  2e38f08ca5 = 5:  e9343f636c notes: pass the repository to the ref glob helpers
6:  30e785c788 = 6:  c8e83f8419 notes: pass the repository to the combine_notes callbacks
-- 
2.56.0

