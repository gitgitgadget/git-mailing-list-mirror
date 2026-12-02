Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201163;
	b=0SCANwsO08EBwJ28YdZpgT3hMbQFNx6aOWFWrVumam/ij1Nq20Af+2SOF+17zVxVPkU8
	 riluvBvmyiq4J30OaoKAjdVEvmXedwJ9j8j7g/O3EZAH3Q1SfQKKDqlEsLu8vQyI3da5+
	 4UcdRvWzrRcj2fMH1Cb2QeWkMjbQceNOtMgkgaekVRzOXRTey3oMydw1KZPDpSaRCypwu
	 AKbmNrHJLYKiZSS3ITeJdiQ4OyJZd+gsnHLcAjtTxvnQD2yN8cCdT/w0oKLDfeld7tmMQ
	 1rbGvEypDFAovu1X+qBvvcedmRdX0Hg3N8+nyfXnDgkxGkzsOwOwJ2Bjx4oFSUY6h1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201163;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=HSrC+Jxeqb5QM27DjsyLYL4TcTGEbXpunot1qR3a5MA=;
	b=JnRwM2IIAiCV5CtSzZfqkXycvppdqJ9ft+uv7j/Uh4FDxiKMCwq0YY6caXJQAi8nunpE
	 xXdSk6o/NjngrOK2uzWLJIZrJ/5jpEQgAVkfRC0cofvBfQBugKMiEXT/O1hGGpndUEiLJ
	 SKqaPkb80rj8hL8CPFlrWiCJlplktMVrN/hQ7FglZpihFoVaQL12flLpaUOu1ygBdVpqa
	 lNPOgJZTf/z4fRmThTO07OuxS27gV6To2dZY3U0qHDRmN3pw0s2OOC/db8XtZajj8GSqv
	 A1Fp2FrDbPnXf6UQXtz8QBKnCbajlDGVXqALezxyw1LV91sxbKwHJqI6tttor9856jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=UFFIdwPN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=PRHuWIWa;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5E9606A68C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5E9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=UFFIdwPN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=PRHuWIWa
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 72870EC04AE
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:46:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Wed, 02 Dec 2026 03:46:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796201160;
	 x=1796287560; bh=HSrC+Jxeqb5QM27DjsyLYL4TcTGEbXpunot1qR3a5MA=; b=
	UFFIdwPNOIir+Ytqwcs31zBFJjIEaxfrVdeRKtMo1pspgT1n2MWems2x+Sd+41LW
	A+UlU9n1DxQDOoHOlfQxavUyAh8rSTYluOUJprnNVqmoMIbZmLjE6IwASIxihlTE
	e3bWrhh/bMCrzRZbGC9Uim97sG04z8+03t1iWokiZMi8r/2fGchLaoeAEs7YaNul
	Tu3GE34C29LvEb1gWdq4PwXLauQkAW+Qra1xv6GbhNhp2Y41ogYNy+RHOd2WIdFR
	GvksBmuk2dmEO/GPwwQIeEAE4PJ64Y7QWJGJRkvhy1sqMB2T5xi4I4WC1+hab+Qf
	FrMoMdIErfNLybVsaYG4UQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796201160; x=
	1796287560; bh=HSrC+Jxeqb5QM27DjsyLYL4TcTGEbXpunot1qR3a5MA=; b=P
	RHuWIWajkBgpWpAaMnsTvew5znQ//7nFKfVuUAK4+d66ygoOhS0wWaXXIKfVOwmn
	2j1AZw5RWIVtWl5NjrceHDG9zTrIL/9Ig5Ta63fu+jgCayg+imONPM5TVLucM8XC
	/SS99jHMdoEbHVXCrwrQ1pZmCG0YAKdgf3eJViiqy1sPu7HzAzM86ZW9Gm4LEnnM
	okK5VWN3lSDGCjROEdWtYSwndODIkcT19ewoHVdUYWupxP+OfoZmmSsBlyY/Wg8b
	SiCwUZVACyA92W9T3eKYVyu8k/w6VCKIK3cnuDeQh7/rH8GNzS1VQ51jN3iKJs0b
	Uh4fShekDsY+wnV7DOjCA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796201160; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:B4pFrX6+L70pnrLZViC43L6i4KP/VS3/Y5LA+++RsDLfNpA
	SCjaCcBPiWHSXgy66B3JeSgu+W3S9L1ylXXi3ug3qnZwilsaSqQ3wgySJmkoBmnp
	zwhN7fufhbkU514nqJ6GYsCjrQecwTFhfSQ0RRjxkrmKgNxc35XXvcsRgC1R31eQ
	I3jNAn0169zTEUKSaElptZg4S9HqTybELuRkLpet/qnRlNfDQlRZPy3EWviVnEyf
	wkMjjZ0ZlLkHPtLokYYnh5Ob7+YGCEcmwtdA+lttoz135qiqKuDKRbRkdtFb7erL
	3p19NNfNz5cfvR276REU+aQHC0jNSf+7iadUGhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OFcLCknQumGWbko90zUcIHMKqKV8NC3ki/LP++aspDw=:zeY5Gle2gAiwvFQTnyFkUKoJ50ox/3gG/gXigXeV8rc=;
X-ME-Sender: <xms:yNoPaz-DpRnd8bOEmH_KDrTWJb2Z0KUFkdlmUQQd9JZH9f5lw2nGBw>
    <xme:yNoPa3JzSfFMU_5r3j0Nwtqhk7oyQzPzscn53NfXOXYeTaPGQnn1-MXgbO2VlJhb-
    KSTvm51yM8yfAl15VMj1Vl1ldnXh6GqUc4aht3GZYiRrDBeAPMXRXg>
X-ME-Received: <xmr:yNoPa-ablDcozsrVbBbIelk6YBYQ5k1tEAmPG7lqhHsdWFOoxRUVUQ>
X-ME-Proxy-Cause: dmFkZTGbH2JUNTvz96u59N+DZPM5cjFWwYwQCLLgfcmohSUHgLjba7dmFxGuIbdweqkfFX
    CcSRLH/Vr2q+I5RFr8Ozpu63UUBMuivhlrdI6wIvsj7oN/zIQBCS1A0QGe8ElH3zRgY2aB
    +ZvAZius3kc5iJnyvecMrJmodPI9YQbkjdoKeFf8iNQbdSFWHlZQmHp7KWdQgwpK2H0rpE
    P2d/bgU4+Gc905cZSC7oWNBiimvJ0hFBcQyvekm/84KkuHGwq0eEiDpQfTwQ/vMcKGPCLq
    ZzqXTtJ+Qle4+WY5iVmSuIpeGMZrth30uEVKxbc+soS5O57Ea+CQwRNHhTTxAXEinufBgq
    RHK/2e/n9I5DpUKI7rahmklFMJRjbWP4zKKGiLIc3Poy9XN4sK7AYsqlV8tXISjAp00PWY
    HVeG5TEJDc1zT/KbYCreOtms56pJl75NaA95JFUcUtJLaU+00D56tmGNTjk7RDVxDESTob
    DVyrItvLR4zEKH/tLFfNYbElOdwGpMY9TaQZBCTwgVde6sEGtg1zyuaPnS1bhtzcCByoE5
    WfN9r5XGZOaZEbpog6Tnizc0HUH+Q3YsJqAJDatPJdQy4jreJd61B6AIZUjruG/Lyruzle
    bUVMo3Yev889+bx6bALqkMw8/piLiC0na4mBdSeZ+6mUkTrKNgFWt9M38uNQ
X-ME-Proxy: <xmx:yNoPa5KIKUPivnhYCvTI1nJeIofqUxOw0BGwe1Tg0aTV6kD4uCDpNQ>
    <xmx:yNoPa8DNW9ZG7lHZXaALRVE-H4Wh6zHm-WXNM8fnca_XObI_eMxn1A>
    <xmx:yNoPa-qbgvczH4pfpe6IuZ1oMag1UnCBSiod47NnZa3aGE9QerDpGw>
    <xmx:yNoPa3ioO9AFN0RTihvplMsPd4H34_ThRPIjKs-mlq_ErR2BOT0gjA>
    <xmx:yNoPa6zvj4kGWYaex1SeL-4VKztOM-B--6EZxxHcq6MLq_23GQS5C4x3>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:45:59 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 51212a68 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:45:57 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 0/4] Improve performance of reflog expiration
Date: Wed, 02 Dec 2026 09:45:47 +0100
Message-Id: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr0K6dkynhAZceQ/DouAAo0KbFhsM4
 e4WvIDLl7y8/1cRyDMFcclW4SlyYDslUKdMtIOZegK+JxZKKo2IJbhnAE/dy/ZAi2NP4Mh31o9
 maglIFthUeVdJNCI1XFJ5Ofq3+sfh3TyonffobgwcZus/x4GIu/fvVkSQgLKplM4LrU15Tf6ZR
 1Fv2/YFNhgDytkAAAA=
X-Change-ID: 20261118-pks-reflog-expire-performance-e051b93f901a
In-Reply-To: <20261118-pks-reflog-expire-performance-v1-0-10b9263566a8@pks.im>
References: <20261118-pks-reflog-expire-performance-v1-0-10b9263566a8@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

Hi,

I recently noticed that a bunch of commands started hanging for almost a
second after they're essentially done already. As it turns out, this was
caused by auto-maintenance, which was blocking in the foreground for
~800ms.

The root cause of this is that the auto-condition of "reflog-expire"
doesn't properly evaluate reachability of reflog entries, so it instead
considered every single reflog entry to point to an unreachable commit.
Hence, all entries were evaluated against "gc.reflogExpireUnreachable"
instead of "gc.reflogExpire", and thus the auto-condition significantly
overcounts the number of entries that we'd prune. So every single run of
git-maintenance(1) ultimately ended up spawning `git reflog expire`.

This is fixed by the third patch in this series. But I was a bit
surprised that a no-op `git reflog expire` took this long, so the first
two patches optimize the reftable backend to be more efficient, too.
In my copy of "git.git":

  Benchmark 1: git maintenance run --auto (commit = master) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    853.2 ms  ±    99.9 ms     570.9 ms  …   901.9 ms
    Memory       117.5 MiB ±     0.3 MiB    117.2 MiB …   118.2 MiB

  Benchmark 2: git maintenance run --auto (commit = reftable-optimizations) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    392.3 ms  ±     2.3 ms     388.0 ms  …   396.6 ms           -54.0%  (2.2x faster)
    Memory       117.2 MiB ±     0.2 MiB    116.8 MiB …   117.4 MiB           -0.2%

  Benchmark 3: git maintenance run --auto (commit = auto-condition-optimizations) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time     18.6 ms  ±     1.1 ms      17.4 ms  …    20.9 ms           -97.8%  (45.8x faster)
    Memory        81.2 MiB ±     0.1 MiB     80.9 MiB …    81.4 MiB          -30.9%  (1.4x less)

So yeah, it's a bit more efficient now. :)

Changes in v2:
  - Consistently use `GIT_MAX_RAWSZ` to copy around the old hash.
  - Document that our dry-run write is not a correctness issue.
  - Link to v1: https://patch.msgid.link/20261118-pks-reflog-expire-performance-v1-0-10b9263566a8@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (4):
      refs/reftable: don't write new table on dry-run expire
      refs/reftable: don't write new table when expire is a no-op
      builtin/maintenance: only consider `gc.reflogExpire` for "--auto"
      Documentation/config: fix typo in "maintenance.reflog-expire.auto"

 Documentation/config/maintenance.adoc |  2 +-
 builtin/gc.c                          | 33 +++++++++++++++++++++------------
 refs/reftable-backend.c               | 20 ++++++++++++++++----
 t/t0610-reftable-basics.sh            | 30 ++++++++++++++++++++++++++++++
 4 files changed, 68 insertions(+), 17 deletions(-)

Range-diff versus v1:

1:  1b1cf36b9c5 ! 1:  39bff1bfe99 refs/reftable: don't write new table on dry-run expire
    @@ Commit message
     
         But even though the expectation is that the on-disk state won't change,
         the reftable backend still ends up writing a new reftable to disk that
    -    contains the changes. This is of course rather pointless, as we would
    -    have already printed the entries that we're about to prune at that point
    -    in time.
    +    contains the changes. That table won't get committed of course, and we
    +    unlink it again via `reftable_addition_destroy()`. But it is of course
    +    rather pointless to write the data to disk only to unlink it again.
     
         Skip writing the data, which provides a small speedup:
     
2:  f55ad0fb05a ! 2:  bb9d601edd2 refs/reftable: don't write new table when expire is a no-op
    @@ refs/reftable-backend.c: static int reftable_be_reflog_expire(struct ref_store *
      		} else {
     -			if ((flags & EXPIRE_REFLOGS_REWRITE) && last_hash)
     +			if ((flags & EXPIRE_REFLOGS_REWRITE) && last_hash &&
    -+			    memcmp(dest->value.update.old_hash, last_hash,
    -+				   ref_store->repo->hash_algo->rawsz)) {
    ++			    memcmp(dest->value.update.old_hash, last_hash, GIT_MAX_RAWSZ)) {
      				memcpy(dest->value.update.old_hash, last_hash, GIT_MAX_RAWSZ);
     +				has_changes = true;
     +			}
3:  0f7364044ed = 3:  034f2e540af builtin/maintenance: only consider `gc.reflogExpire` for "--auto"
4:  60bc823f16e = 4:  300657125b5 Documentation/config: fix typo in "maintenance.reflog-expire.auto"

---
base-commit: e1ec09b23c8e0deb21a0b95ac5996422277395d4
change-id: 20261118-pks-reflog-expire-performance-e051b93f901a

