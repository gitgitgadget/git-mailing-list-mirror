Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358209;
	b=rOt6b0kRRE4RmUY4lN5nx9SowjRD7IWvx6tpA1Jy3qCRfdAjO248B8EBgVlgKOFcSVnv
	 TfqS7UK9IOqTOWukVOFYSy22zo+2+G+Km/ihlEf6/czA0Egqy7MVyndAXFHPXNqlprZlk
	 2deU0SzEVhVx2bQtahWxwe9A3QoFtd7lev5jZRu/ig8kZO27lADiDv4+F9+ploVdCcljm
	 lm1OXYCtn5cpjyKJ4YRMiersXUAl8rr4pbim/YyOID+enB/U11c2vZ55hmHefs6673bFQ
	 zTMuiLYTj6oqwODjc6gh00G6EoXNf5IonnIZGUNAZ5LZSGyz/yYG2OCYd9d7np9dbeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=QHVHR+QQtEee2Q55nPtI57ylc4mcjdVzciUKrz/zYvE=;
	b=woI37jPq6k/WmiVqYIjleTVEFoc17tnkdw5cNQ7IAfO1dKAkB0/OHNQVxUZb5GfqxZb2
	 faK2eXRRxIp+yc3CrpxdA0Cr0j1Ec6aBbIbMMJXkRNu+n8F6C8ixZcj7vaEYfHFU2TkII
	 7zfAA+IAlzeSCrkA5jm2TF/423JnSFpY/YHIwJPKshgNt+j//XpxRDk02RlbAJtd48VC6
	 HsQo6enAm7DsghLjZ8ggLOQUjdf1A3XReBMo6K0OIlVgcmNkTGvld6ySs8iib82zYrumH
	 5gLpdnAOvTheyuvLwjWu80HqhqCtzS6/ANVqRsYof2yOUHquWTfAC1sx5hqTvosXr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uE3tDQAY;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A670F606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 07:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A670F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uE3tDQAY
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f720af013eso27895585ad.2
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 23:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798358208; x=1798963008; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QHVHR+QQtEee2Q55nPtI57ylc4mcjdVzciUKrz/zYvE=;
        b=uE3tDQAY6n4IDXGKPqi1QKG2TMzoMsDCICZzJtKtbjWjNrALONQaQp/Qpx7YaINt+U
         SQnuT/Yysfj0vlGl2bxQzNnyI5Bk4+JloqxsduZJkGLyIZjBY8n1QPh4lJ+Y8owIxLHU
         Ojpdgf2CCO6ud+wu0eTY5EWvOe/1UAFllTZUkIJhzYAf+ezkVuaK33caa3lPiwvi2HSs
         uumq7ZWrCPn89+6YdO3KHqwWArluLWLaXZhl9CUtRDSLN0b2anYV1Ggq0mymAZ0NgnbW
         K2aQOEIKC3rFy8Em8ZaDh20Fg+31gWLjlnd2mV+9n1SJry+d2YRAyx/wli+eLL+MgJ4v
         Bu8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798358208; x=1798963008;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QHVHR+QQtEee2Q55nPtI57ylc4mcjdVzciUKrz/zYvE=;
        b=00U1Qsp/ZiGWR5DbDaj7o8AC/h6o2yqTeSaiQet40isKEXn59H3tWjSvWakrwb+MCn
         MJxE4/tDU+5sJz2B5j/ix5MaaKd2cnFZv8vwrhob6dAm1TSv0IUfKkWjK9ycfmi3zH1t
         2J6RiFCEcK6+5srvW3iiIe7Jxy7aT9qrL0xWYXOa4y8voVFlpCHmD9K0moJbl6oNXyLZ
         rPVy03ZVk+MyUj1dbn0UwM1aqfFt2AsTjxHMs3eSLxYso2CHNiQixDlcV5Vjm+iFlr+/
         PMk7Gbv7K575Skkkxccxy7xCRIu5VUncdhQ17fxN+wRdzeN+0MveanbPitgGA4zX3/n8
         ipGQ==
X-Gm-Message-State: AB4q+uHUasbs4yoZ2ndRWs72RFwCKECjJqVle+bCLIAboBbhVUm9dUAK
	NR4VqVKPcjJih4lZ0pCijknLzsmyPyHm3ubZxrJb30q6E7CQNR42LNOdOsf51A==
X-Gm-Gg: AZFdTZeTC019Tx5DkQl+33+eaMNZ3g/s7lBmqgXMoWmFutwy5HmDLFXU7UgEGaXtGwY
	48g6q87OOYIU/jDJRHIb7XzHAJZPCWdkWOuaJSYbs/x1mElkJHn2kNWyfAA1bdQfZxgEB4TzeOn
	X9GLxEq3u89g0qEWxddjZQyI1MG7QuiUrGLbL/34Am/BjzHFIUVfsdQ+xUL7A25Ws8caOVQKF9p
	oHEXRsCtI8y1EFY+vwDuTejZEndzlHGr9HuTRYokbDOsLauOhlQCiuKlSZ9i9FXJJiwVLkpUf30
	q9wx4kWGWR1T8HtbMxzdx9JU9cQo7jKcsNWj7XA/lj+Kh9JlD1upV6apK2w1ng0XLxzvk1uWmMV
	gE/Ur260W3HyOSG7G0iOLxc4IIcAixJAxOMBN4KijFcvYAr2tLLq58b2uA8pt7+Ce53FcnKelgs
	mfApkrOk3I5QSRZCGVF6SBK5Qbnkvr3BX+F1oQ6mALxLw1hN5Vm/n+aE3egYVmgwJfCyVXgPFFv
	cF6gPOK604o22FTTBVYdgksHiqFF7A4S+NKOouZwWGEmzIikFzo/axSx66BLxLZ8hp2UXrq8teV
	0diqqQyCLkavnIbLnvqhhyGSOt2rwPSB8e/Ozf2QxybO/VlYd7o=
X-Received: by 2002:a17:902:f650:b0:2f4:9af5:4b9b with SMTP id d9443c01a7336-2f772148a4emr126535395ad.47.1798358207713;
        Sat, 26 Dec 2026 23:56:47 -0800 (PST)
Received: from [127.0.0.1] ([20.3.239.98])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm138776965ad.12.2026.12.26.23.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:56:46 -0800 (PST)
Message-Id: <pull.2400.git.1798358205679.gitgitgadget@gmail.com>
From: "Roj Carranza via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 27 Dec 2026 07:56:45 +0000
Subject: [PATCH] shallow: do not lazily fetch a remote's shallow commits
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
Cc: Patrick Steinhardt <ps@pks.im>,
    Christian Couder <christian.couder@gmail.com>,
    Roj Carranza <rojjamescarranza@gmail.com>,
    Roj <rojjamescarranza@gmail.com>

From: Roj <rojjamescarranza@gmail.com>

When the remote is shallow, "git fetch" and "git clone" look up each
shallow commit the remote sent to see whether it exists locally. In a
partial clone, looking up a missing object fetches it from the
promisor remote. That is the same shallow remote, so the new fetch
gets the same list, misses the same commit and starts another fetch.

This happens with a plain

    git fetch --filter=blob:none origin main

when "origin" is a shallow clone. It used to go on until the machine
ran out of processes. Since 4360734e90 (promisor-remote: prevent
infinite recursion when lazy fetching, 2026-10-02) it stops after
five nested fetches, but those fetches are still useless, and the user
sees "too many nested lazy fetches" and a "shallow roots are not
allowed to be updated" warning from each of them.

These lookups only ask what we have right now. prepare_shallow_info()
sorts the commits into the ones we have and the ones we do not. After
the pack arrives, remove_nonexistent_theirs_shallow() and the clone
case in update_shallow() drop the ones that did not come with it.
Fetching a missing commit defeats both, so stop asking for it.

prune_shallow() has a similar lookup, but on our own shallow file, when
repacking. That is a separate question, so leave it alone.

Signed-off-by: Roj <rojjamescarranza@gmail.com>
---
    shallow: do not lazily fetch a remote's shallow commits
    
    This patch was prepared with an AI tool. I have reviewed it and can
    explain it.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2400%2Frojcarranza%2Fshallow-no-lazy-fetch-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2400/rojcarranza/shallow-no-lazy-fetch-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2400

 fetch-pack.c             |  2 +-
 shallow.c                |  4 ++--
 t/t5537-fetch-shallow.sh | 42 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index ff14c28f08..103bf88836 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -2059,7 +2059,7 @@ static void update_shallow(struct fetch_pack_args *args,
 		struct object_id *oid = si->shallow->oid;
 		for (i = 0; i < si->shallow->nr; i++)
 			if (odb_has_object(the_repository->objects, &oid[i],
-					   ODB_HAS_OBJECT_RECHECK_PACKED | ODB_HAS_OBJECT_FETCH_PROMISOR))
+					   ODB_HAS_OBJECT_RECHECK_PACKED))
 				oid_array_append(&extra, &oid[i]);
 		if (extra.nr) {
 			setup_alternate_shallow(&shallow_lock,
diff --git a/shallow.c b/shallow.c
index 8e244a5669..7c8426b3b9 100644
--- a/shallow.c
+++ b/shallow.c
@@ -531,7 +531,7 @@ void prepare_shallow_info(struct shallow_info *info, struct oid_array *sa)
 	ALLOC_ARRAY(info->theirs, sa->nr);
 	for (size_t i = 0; i < sa->nr; i++) {
 		if (odb_has_object(the_repository->objects, sa->oid + i,
-				   ODB_HAS_OBJECT_RECHECK_PACKED | ODB_HAS_OBJECT_FETCH_PROMISOR)) {
+				   ODB_HAS_OBJECT_RECHECK_PACKED)) {
 			struct commit_graft *graft;
 			graft = lookup_commit_graft(the_repository,
 						    &sa->oid[i]);
@@ -570,7 +570,7 @@ void remove_nonexistent_theirs_shallow(struct shallow_info *info)
 		if (i != dst)
 			info->theirs[dst] = info->theirs[i];
 		if (odb_has_object(the_repository->objects, oid + info->theirs[i],
-				   ODB_HAS_OBJECT_RECHECK_PACKED | ODB_HAS_OBJECT_FETCH_PROMISOR))
+				   ODB_HAS_OBJECT_RECHECK_PACKED))
 			dst++;
 	}
 	info->nr_theirs = dst;
diff --git a/t/t5537-fetch-shallow.sh b/t/t5537-fetch-shallow.sh
index 16bfaba0f0..f3318cf019 100755
--- a/t/t5537-fetch-shallow.sh
+++ b/t/t5537-fetch-shallow.sh
@@ -283,6 +283,48 @@ test_expect_success 'fetch --deepen does not truncate' '
 	test_cmp expect actual
 '
 
+test_expect_success 'setup shallow clone with an unrelated branch' '
+	test_create_repo filter-origin &&
+	test_commit --no-tag -C filter-origin main-1 &&
+	test_commit --no-tag -C filter-origin main-2 &&
+	git -C filter-origin checkout --orphan other &&
+	test_commit --no-tag -C filter-origin other-1 &&
+	test_commit --no-tag -C filter-origin other-2 &&
+	git clone --no-local --depth=1 --no-single-branch \
+		filter-origin filter-shallow &&
+	test_line_count = 2 filter-shallow/.git/shallow &&
+	git -C filter-shallow branch main origin/main &&
+	git -C filter-shallow config uploadpack.allowFilter true &&
+	git -C filter-shallow config uploadpack.allowAnySHA1InWant true
+'
+
+for version in 0 2
+do
+	test_expect_success "filtered fetch from shallow repo does not lazily fetch (v$version)" '
+		test_when_finished "rm -rf filter-client trace" &&
+		git init filter-client &&
+		git -C filter-client remote add origin \
+			"file://$(pwd)/filter-shallow" &&
+		GIT_TRACE2_EVENT="$(pwd)/trace" \
+			git -C filter-client -c protocol.version=$version \
+			fetch --update-shallow --filter=blob:none origin main &&
+		test_subcommand_flex ! git -c fetch.negotiationAlgorithm=noop fetch <trace &&
+		git -C filter-shallow rev-parse main >expect &&
+		test_cmp expect filter-client/.git/shallow
+	'
+
+	test_expect_success "filtered clone from shallow repo does not lazily fetch (v$version)" '
+		test_when_finished "rm -rf filter-client trace" &&
+		GIT_TRACE2_EVENT="$(pwd)/trace" \
+			git -c protocol.version=$version clone --bare \
+			--single-branch --branch=main --filter=blob:none \
+			"file://$(pwd)/filter-shallow" filter-client &&
+		test_subcommand_flex ! git -c fetch.negotiationAlgorithm=noop fetch <trace &&
+		git -C filter-shallow rev-parse main >expect &&
+		test_cmp expect filter-client/shallow
+	'
+done
+
 . "$TEST_DIRECTORY"/lib-httpd.sh
 start_httpd
 

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
gitgitgadget
