Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640006;
	b=C37qFompAwY0yStTtGr0NrL9cDJCaxIdQOZ6XKEwYdWLy8lGPyVwavUSo8KeHmzfU17c
	 EKo+1zjRAWN3zTICWyUAkhsB/1x08Xb/HvWTbRTU89PBs8uLB03Gb9F2yB5s3AaVWVFH1
	 SCQ2TRoetqLciRkEsLFWs36//RX8HRqupPy0PWBlWJ03oaLNaXrVXCLjShciX+y2Tr58R
	 vZPagpFQ21f2gtFCAD4fBXoFWoQ9wSKtyebxNwSO6gAzaVerq3AMQh5W9wT1MztuFTxZz
	 IBcwvTpPljfHuccB4Y2a8S4mpvB3HRvkbBo4bv3iL/qBZAgQ1p/n1T8kybc+uNv9wSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=RTaPTMYIBc6O6+03d2LhGnmBJF4iXbGimCzgvhsiHsQ=;
	b=pBIDhcFCYD3+0cSHL2yfuaONOoAn45pI4V48ohTKqbikMld+WvvXXhWHjOLXwxZVtuFw
	 +0dg8O0Kivp3k6Kvvyb70oX3RsjYj9o0CEJG22NkkfcIlj1knMqf0CDj7plxBrCjpYmiS
	 AvGKoyP6ryrrYNLsAfeQYdDZvyDpV4gPcnyw0CWHiT1WuL5EVhntDq5klC1NznwfJ/Z/a
	 jfMsIUiKaKot3LRSEObQZhf0h2jrBlsV9NOblwEa/fFh82hIJzuBA2nE0xrlwkvNBmlOT
	 2IAttS1IyHe/oPhtTq6xMkKAX3MoS4iWOnduPdH4CGrswwST0pEC/HhM5JpdmVY9zZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCbkJyC3;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC3D606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCbkJyC3
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86103aaac12so2318691a34.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 02:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640005; x=1797244805; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RTaPTMYIBc6O6+03d2LhGnmBJF4iXbGimCzgvhsiHsQ=;
        b=OCbkJyC3pjQJJbSlqup3nAgKz0CC81J2KtlAWBjIV3mUgXIJ7q3M5fbNE5Ztl14297
         PT5EoHec9nR9lYOUcQvnctsHEgZqTrD6MPevEokxyuweCNU6dGVNm7b3PMrtCUdgtW+t
         vDTSW6qZhgOCXGO64oOLjF9WeSub1XlscQST3lAAv/NFl/dSA9LApDa8hAeaMifeKqks
         w2Lh6819x9tCojeRoSWIfKPyGJALilWxXfE/zbUMd08kZlRoEPtVlBVO6Rteas3jRVKD
         hWyRZ1n4VOldkGfYwmhNyknRokhHBTXdI0EolKX+ICcF6BNHK4S2SExsSPyINw7Ltu48
         YSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640005; x=1797244805;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTaPTMYIBc6O6+03d2LhGnmBJF4iXbGimCzgvhsiHsQ=;
        b=VnI7PauzDCZiW0xyJSXC/7Aav1U3jvvgSa5zKoMDqawkhS68F1I39MA8sswZdT8suv
         99zXNOgmpHicmUV4su3MwbLMH+61nUDYrL9HA2p/WXI6ReKfnjcqsLPsEebUX/WcUspo
         59kQ3Pm6elbZSa6OxjvcLezCnut1Pspa2kwX8RCsTdx0rMk7FmElqTnyxmI6PonuaoOX
         iLzpMjIUnvVuLQBwDM4xRcNatbZ0wOeHpxUFoBTV98NHCKfUq/i9JdXwKjN+VxoYifts
         uswB+n0ffL/eMuqT05YOIV5VJTbaAS8jOVEXui3nIxrMAQYrA7+g06iZCPJRtee1/Zra
         Nskw==
X-Gm-Message-State: APuU4Z9X0DEVQSoyV9AJXfjNSwh+VTxiD4xKKEA6u7TOBsogPzwM0BjH
	yTIm0D+iAXMB7HcPO63KPg0LjzO/ja2XC81sRbhYNBWF9ukiaxwmbZ581duZTQ==
X-Gm-Gg: AZFdTZc2bgnhPOgTn+F0pprW6vpKt5G8PIM0BtqKRmH9XsEVmYFlRdmDxGfc4q1Lg40
	8q8zvCm8l6vyFoLHMvQ9HWIoYzkzZQCeY2ESXh6GC+T9bqcJqWa3Lg6Ol9nNMflufW1pF6Pk3p7
	pVYk4jomWIN/15Mlf9ZtCkpNc2DLm0FLP3PYguMg9lyy66l4UxfKnrTwGItst5bJOjZFWemoaIB
	MuOOFbNwirrSwRxcQmONXyokrqbWQD/n2VwE09kfOcB1KTDjGrTXb9bFdoQvZEXCtBRw7G53Nao
	gDh+Zdvc+ME3X1Fg142WcETPZND84UKZbRVdoo+fJT+If3JSf4b89MKEu5OleUVX4DBZMKLxUzU
	9+Msyy9ug7H5I4oXw6RDlSC0o2kz3Ny5n3BdBC+AcdgWrJcxuM9nvmOWtvGeMbgQULbl5MtK6AV
	0gAXn+bSGozupgwwD8V8lgC3RBMSoclf0r9Klt9vFMfKWw50tItgrQsH54eXAB9OJf6Z+20k9Rg
	woEulw70k5Hk/6w5HJA+jTKoQ2kq2ketxkghAlJ/fQxB5hrHMzMAnp1SIFjjKhwrIrgueD/Z1SN
	TNOIpTiuRC6q6OwlEctiT0qvMAISgdyB
X-Received: by 2002:a05:6830:3d8f:b0:862:ba03:74ff with SMTP id 46e09a7af769-863ec0d5da3mr9180538a34.8.1796640005073;
        Mon, 07 Dec 2026 02:40:05 -0800 (PST)
Received: from [127.0.0.1] ([135.233.118.0])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm11020189a34.6.2026.12.07.02.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:40:04 -0800 (PST)
Message-Id: <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com>
In-Reply-To: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
From: "Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 10:40:03 +0000
Subject: [PATCH v2] blame: free the suspects slab at scoreboard teardown
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
    Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>,
    =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

setup_scoreboard() initializes the file-static suspects slab each
time it runs, but cleanup_scoreboard() doesn't free the slab. The
only current caller sets up one scoreboard per invocation, so the
slab remains reachable until the process exits. A future caller
that sets up a second scoreboard would overwrite the pointer to
the previous slab and leak its allocations.

Make cleanup symmetric with setup by clearing the global slab in
cleanup_scoreboard(). Each final blame entry holds a reference to
its origin. Freeing those entries without dropping their references
leaves the origins reachable through the slab. Release the entry
references before clearing the slab, as blame_origin_decref() uses
it to unlink origins when their reference counts reach zero.

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
---
    blame: free the suspects slab at scoreboard teardown

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2330%2Ftetsuo%2Fsubmit%2Fblame-lifetime-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2330/tetsuo/submit/blame-lifetime-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2330

Range-diff vs v1:

 1:  c3023b9f23 ! 1:  e2a56e357c blame: free the suspects slab at scoreboard teardown
     @@ Commit message
          blame: free the suspects slab at scoreboard teardown
      
          setup_scoreboard() initializes the file-static suspects slab each
     -    time it runs, but cleanup_scoreboard() doesn't free the slab. A
     -    second setup overwrites the pointer to the previous slab and leaks
     -    its allocations.
     -
     -    Clear the slab during cleanup. Each final blame entry holds a
     -    reference to its origin, so release those references first:
     -    blame_origin_decref() uses the slab to unlink an origin when its
     -    reference count reaches zero.
     -
     -    Add a regression test that sets up and cleans up two scoreboards
     -    in one process. Without the fix, LeakSanitizer reports a leaked
     -    slab; with the fix the test passes for both files and reftable.
     -
     +    time it runs, but cleanup_scoreboard() doesn't free the slab. The
     +    only current caller sets up one scoreboard per invocation, so the
     +    slab remains reachable until the process exits. A future caller
     +    that sets up a second scoreboard would overwrite the pointer to
     +    the previous slab and leak its allocations.
     +
     +    Make cleanup symmetric with setup by clearing the global slab in
     +    cleanup_scoreboard(). Each final blame entry holds a reference to
     +    its origin. Freeing those entries without dropping their references
     +    leaves the origins reachable through the slab. Release the entry
     +    references before clearing the slab, as blame_origin_decref() uses
     +    it to unlink origins when their reference counts reach zero.
     +
     +    Helped-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
      
       ## blame.c ##
     @@ blame.h: void init_scoreboard(struct blame_scoreboard *sb);
       void setup_scoreboard(struct blame_scoreboard *sb,
       		      struct blame_origin **orig);
       void setup_blame_bloom_data(struct blame_scoreboard *sb);
     -+/* Release all entry and caller references to origins before clearing the slab. */
     ++/*
     ++ * Releases the global suspects slab. Callers must release all references to
     ++ * blame origins before calling this function.
     ++ */
       void cleanup_scoreboard(struct blame_scoreboard *sb);
       
       struct blame_entry *blame_entry_prepend(struct blame_entry *head,
     @@ builtin/blame.c: parse_done:
       		free(ent);
       		ent = e;
       	}
     -
     - ## t/helper/test-repository.c ##
     -@@
     - #define USE_THE_REPOSITORY_VARIABLE
     - 
     - #include "test-tool.h"
     -+#include "blame.h"
     - #include "commit-graph.h"
     - #include "commit.h"
     - #include "environment.h"
     - #include "hex.h"
     - #include "object.h"
     - #include "repository.h"
     -+#include "revision.h"
     - #include "setup.h"
     - #include "tree.h"
     - 
     -@@ t/helper/test-repository.c: static void test_get_commit_tree_in_graph(const char *gitdir,
     - 	repo_clear(&r);
     - }
     - 
     -+static void test_blame_scoreboard(const char *path)
     -+{
     -+	struct repository *repo = the_repository;
     -+
     -+	setup_git_directory(repo);
     -+	/* A second setup exposes leaks left by the first scoreboard. */
     -+	for (int i = 0; i < 2; i++) {
     -+		const char *args[] = { "blame", "HEAD", NULL };
     -+		struct blame_scoreboard sb;
     -+		struct blame_origin *origin;
     -+		struct rev_info revs;
     -+
     -+		repo_init_revisions(repo, &revs, NULL);
     -+		setup_revisions(ARRAY_SIZE(args) - 1, args, &revs, NULL);
     -+		init_scoreboard(&sb);
     -+		sb.repo = repo;
     -+		sb.revs = &revs;
     -+		sb.path = path;
     -+		setup_scoreboard(&sb, &origin);
     -+		blame_origin_decref(origin);
     -+		cleanup_scoreboard(&sb);
     -+		release_revisions(&revs);
     -+	}
     -+	repo_clear(repo);
     -+}
     -+
     - int cmd__repository(int argc, const char **argv)
     - {
     - 	if (argc < 2)
     - 		die("must have at least 2 arguments");
     --	if (!strcmp(argv[1], "parse_commit_in_graph")) {
     -+	if (!strcmp(argv[1], "blame-scoreboard")) {
     -+		if (argc != 3)
     -+			die("usage: test-tool repository blame-scoreboard <path>");
     -+		test_blame_scoreboard(argv[2]);
     -+	} else if (!strcmp(argv[1], "parse_commit_in_graph")) {
     - 		struct object_id oid;
     - 		if (argc < 5)
     - 			die("not enough arguments");
     -
     - ## t/meson.build ##
     -@@ t/meson.build: integration_tests = [
     -   't8013-blame-ignore-revs.sh',
     -   't8014-blame-ignore-fuzzy.sh',
     -   't8015-blame-diff-algorithm.sh',
     -+  't8016-blame-scoreboard.sh',
     -   't8020-last-modified.sh',
     -   't9001-send-email.sh',
     -   't9002-column.sh',
     -
     - ## t/t8016-blame-scoreboard.sh (new) ##
     -@@
     -+#!/bin/sh
     -+
     -+test_description='blame scoreboard teardown'
     -+
     -+. ./test-lib.sh
     -+
     -+test_expect_success 'set up and tear down two scoreboards in one process' '
     -+	test_commit one file &&
     -+	test-tool repository blame-scoreboard file
     -+'
     -+
     -+test_done


 blame.c         | 1 +
 blame.h         | 4 ++++
 builtin/blame.c | 1 +
 3 files changed, 6 insertions(+)

diff --git a/blame.c b/blame.c
index 126e232416..61e1a45650 100644
--- a/blame.c
+++ b/blame.c
@@ -2935,6 +2935,7 @@ void setup_blame_bloom_data(struct blame_scoreboard *sb)
 
 void cleanup_scoreboard(struct blame_scoreboard *sb)
 {
+	clear_blame_suspects(&blame_suspects);
 	free(sb->lineno);
 	free(sb->final_buf);
 	clear_prio_queue(&sb->commits);
diff --git a/blame.h b/blame.h
index 3b34be0e5c..9c0d37b432 100644
--- a/blame.h
+++ b/blame.h
@@ -180,6 +180,10 @@ void init_scoreboard(struct blame_scoreboard *sb);
 void setup_scoreboard(struct blame_scoreboard *sb,
 		      struct blame_origin **orig);
 void setup_blame_bloom_data(struct blame_scoreboard *sb);
+/*
+ * Releases the global suspects slab. Callers must release all references to
+ * blame origins before calling this function.
+ */
 void cleanup_scoreboard(struct blame_scoreboard *sb);
 
 struct blame_entry *blame_entry_prepend(struct blame_entry *head,
diff --git a/builtin/blame.c b/builtin/blame.c
index 48d5251c6d..332795d18f 100644
--- a/builtin/blame.c
+++ b/builtin/blame.c
@@ -1323,6 +1323,7 @@ parse_done:
 cleanup:
 	for (ent = sb.ent; ent; ) {
 		struct blame_entry *e = ent->next;
+		blame_origin_decref(ent->suspect);
 		free(ent);
 		ent = e;
 	}

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
