Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918445;
	b=mcrjTE86pB2eBAIQmVqh8/3flOPYwQt/JEA2fIydEVcf7uFtV6/We4gjeWB2rKVlBGrN
	 RJbKwqzE2/eoW/zWccl5WYiruUPIxOlyHS7X+X89eQoe5/y2gcfL+veZGVk11YDUb4zRv
	 Wt7ACOSSOpdgsjkoaZRaPcoUC9VNuGbWmmuwcBccX6QbDjtJR9tYr2Sg3tBYh9KAhgkhV
	 XTV0S1QGOgoWkbGQEOzLEd45uJE8Kp2xfKKfuAA8qOvuWlu+BWJ5sGJneyXcAx/t+DYtw
	 sBYVS7EEtSkL5/OLM1FfrGZ0MthFdQ96imWCMh1T+/+B7UNyMZame831Sa7x8DQrQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vOZ81oR+Cy2+gRjul+hsfIUpdnlp5hoswj98grRc2ic=;
	b=wx+//P//+uIwVkT+dext8ozeV6K10GPJnDgcPBdwK1hWADrlmxsm/whegq1Dr1L8rps5
	 5v8UPXLpCeJEdYjnfQF8p16uC8UtbK/TbaHfBtxbq5nN/TQrlg08nqKPOHWwDmKk7G6RC
	 w8SsuJpIM6nJuiJEBCoJBsy7BS00wgs9TV3GaaErRcGrSs7sEM9awXzlVWsp1IMaqkmOf
	 gltOAC5aDoYJWvack7fF0pQC2Iygtn9FRS0nMOrTY3MrZrYm9NhYf+wJjGtPJlPhzYxAd
	 zZaPgPWt65QFiEaWDm/7xmDEnZcp77nLmlw+bL2oDj0RTDMogn9cv2Zzfar9fn3+EKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=XbqXtZlE;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B29606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=XbqXtZlE
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95460a4e78cso38637785a.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1797918444; x=1798523244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOZ81oR+Cy2+gRjul+hsfIUpdnlp5hoswj98grRc2ic=;
        b=XbqXtZlEJ+PFfSZrNfeuL53sEGuNCs4ZSEkQzHirTjfyc65fs2mU8glxQ9wn5kCzos
         lSbKo0l0c/0DcPfXb+dXN0zmCRUvRxWs9uC5Y9DT4qNRP1ocEAuLfWB/Il2RWQ/gmzsG
         pL6hkIbigKREotWOTkZpWnYzv3C0OdXcz6kkE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918444; x=1798523244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOZ81oR+Cy2+gRjul+hsfIUpdnlp5hoswj98grRc2ic=;
        b=u5v3ybleGmUK2bGv4FZlMvKeXrINm68xUmZTba8tns5vNUjJRhKjfmqppB4xRffvC/
         H4R8Agcy3Q06uIZ5S4G9DOaDJ4lPvEC5LXPL8edAmjTV5cojtAr0xELF0L353eY7MNY2
         7Zsa3hmQx2DJ5Hb7x+dQfWuOYQXpwMJ58PLzX/OTl5hoDWwK8+aARaytHFMSB+pxngpv
         C0014GQ2P5HX9xjyxOMfS6ufB6e75ld2P9QiiqLOnOlnLZYiK2s86IIM2tqWPpMmZhCs
         zm/E5+mvpfR675+yf3AbccYzLArGgqNUtIUiC9LnGcuMSbSyOOR+Kp/HukQUrldvqKyy
         5bSQ==
X-Gm-Message-State: AB4q+uGsu4mztTiNbx1Ygn+aS69AXzwKSWFrATQYYYCIPMex6PgzNU++
	92j50ZOImeyIE05UzxuOXI7CUDwZt5j7KITjMQ7A6S/CeXbuHMIhnUR7hapn3WtgBwzlTpytGWd
	2yNVRrg==
X-Gm-Gg: AZFdTZeaoN94ZbrJuYQWoprl3q+4YbG0dDsk8KZcPT4VIgBKBNDCS3x0b7Tp4piiiyT
	1BHMB5g6ww2IWTYFGU7uPi+mf05M3/haWK3HrsF5XNVSSbwqip9RobeOk5nF2Xv4gq7rjsnHGhL
	ki/tZhv6gk8FX1ojkX3tF7WQaOwjbknV3wrQ3vXIvJu1PnRfwV8PCrhY+wS3nRmdO3z8JCwIgqu
	BncZsVvErepJHsGukxmaec4PFF/bm6859lPdTCqepCgCYwB9kGKMSXz27u3po/EiVmc6zrNqt7e
	Et1azKCaR395D70JPu6wci0GvRAjHLcWX718IarNO4ZFSJhh4T+9EixLrAiYXuuQcpRvX1qDJXi
	tEyzXMy0X35hQvbsKptXzZs3ur9OFcH7ybbHY9XN6yQrV1H7EVaMSXJymcUx9g3z4xuscbLl9PV
	LnJjYdAfxameyaWzNkIn1KlYkghyvUZ/yKF754+cQieNPvABT23Nx64Y9YTLy0sEGX2Mzni+fkS
	70WD1gJaMz+Ytz5SUPDfDf0NNZ3X0IJsJvHb2MdrH9c3cSegzlSd3H8PJXXhHnRHFRQzKctAB/K
	XccLF9eD2VFKYefUJbOwp0ARAjcoRAIVKJDnRw==
X-Received: by 2002:a05:620a:7001:b0:954:4012:4d4d with SMTP id af79cd13be357-9562c4d9717mr120660585a.68.1797918443815;
        Mon, 21 Dec 2026 21:47:23 -0800 (PST)
Received: from localhost ([2603:7083:85f0:25f0::1bb2])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm299616385a.0.2026.12.21.21.47.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:47:23 -0800 (PST)
From: Ben Boeckel <ben.boeckel@kitware.com>
To: git@vger.kernel.org
Cc: Ben Boeckel <ben.boeckel@kitware.com>
Subject: [PATCH 3/4] describe: use corrected dates regardless of generationVersion
Date: Tue, 22 Dec 2026 00:46:45 -0500
Message-ID: <6a2aa3817b286bf6a0df581dc7b585277a1ac06d.1797912638.git.ben.boeckel@kitware.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797912638.git.ben.boeckel@kitware.com>
References: <ZNffWAgldUZdpQcr@farprobe> <cover.1797912638.git.ben.boeckel@kitware.com>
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

The describe walk uses the configured generation scheme when it fills
in missing values. Explicitly setting commitGraph.generationVersion=1
can therefore change which tag wins, even with the commit-graph
turned off.

Always use corrected commit dates for queue ordering. Reuse stored v2
values and compute missing ones at the first fork with the existing
generation walk. Keep computed dates in a command-local cache so they
do not overwrite the graph's generation data.

Test that configuring v1 generation numbers does not change the tag
with or without a commit-graph.

Signed-off-by: Ben Boeckel <ben.boeckel@kitware.com>
---
 builtin/describe.c  |  9 ++++--
 commit-graph.c      | 78 +++++++++++++++++++++++++++++++++++++++++++++
 commit-graph.h      | 16 ++++++++++
 t/t6120-describe.sh | 10 ++++++
 4 files changed, 111 insertions(+), 2 deletions(-)

diff --git a/builtin/describe.c b/builtin/describe.c
index 6789f06ecd..2a6f0b85c4 100644
--- a/builtin/describe.c
+++ b/builtin/describe.c
@@ -53,6 +53,7 @@ static struct string_list exclude_patterns = STRING_LIST_INIT_NODUP;
 static int always;
 static const char *suffix, *dirty, *broken;
 static struct commit_names commit_names;
+static struct corrected_commit_date_cache *corrected_dates;
 
 /* diff-index command arguments to check if working tree is dirty. */
 static const char *diff_index_args[] = {
@@ -262,8 +263,10 @@ static void describe_queue_put(struct prio_queue *queue, struct commit *commit)
 	if (!queue->compare && prio_queue_size(queue) == 1) {
 		struct commit *tips[] = { prio_queue_peek(queue), commit };
 
-		ensure_generations_valid(the_repository, tips, ARRAY_SIZE(tips));
-		queue->compare = compare_commits_by_gen_then_commit_date;
+		ensure_corrected_commit_dates(the_repository, tips,
+					      ARRAY_SIZE(tips), &corrected_dates);
+		queue->compare = compare_commits_by_corrected_commit_date;
+		queue->cb_data = corrected_dates;
 	}
 
 	prio_queue_put(queue, commit);
@@ -819,5 +822,7 @@ int cmd_describe(int argc,
 		while (argc-- > 0)
 			describe(*argv++, argc == 0);
 	}
+	free_corrected_commit_date_cache(corrected_dates);
+	corrected_dates = NULL;
 	return 0;
 }
diff --git a/commit-graph.c b/commit-graph.c
index 2b22e2cd24..a2ffa6989f 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -1810,6 +1810,84 @@ void ensure_generations_valid(struct repository *r,
 	compute_reachable_generation_numbers(&info, generation_version);
 }
 
+define_commit_slab(corrected_commit_date_slab, timestamp_t);
+
+struct corrected_commit_date_cache {
+	struct corrected_commit_date_slab computed;
+	bool use_graph_dates;
+};
+
+static timestamp_t get_corrected_commit_date(const struct commit *c, void *data)
+{
+	struct corrected_commit_date_cache *cache = data;
+	const timestamp_t *computed;
+
+	if (cache->use_graph_dates) {
+		timestamp_t generation = commit_graph_generation_from_graph(c);
+
+		if (generation && generation != GENERATION_NUMBER_INFINITY)
+			return generation;
+	}
+
+	computed = corrected_commit_date_slab_peek(&cache->computed, c);
+	return computed ? *computed : GENERATION_NUMBER_ZERO;
+}
+
+static void set_corrected_commit_date(struct commit *c, timestamp_t date,
+				      void *data)
+{
+	struct corrected_commit_date_cache *cache = data;
+
+	*corrected_commit_date_slab_at(&cache->computed, c) = date;
+}
+
+void ensure_corrected_commit_dates(struct repository *r,
+				   struct commit **commits, size_t nr,
+				   struct corrected_commit_date_cache **cache)
+{
+	struct commit_stack list = {
+		.items = commits,
+		.alloc = nr,
+		.nr = nr,
+	};
+	struct compute_generation_info info = {
+		.r = r,
+		.commits = &list,
+		.get_generation = get_corrected_commit_date,
+		.set_generation = set_corrected_commit_date,
+	};
+
+	if (!*cache) {
+		*cache = xmalloc(sizeof(**cache));
+		init_corrected_commit_date_slab(&(*cache)->computed);
+		(*cache)->use_graph_dates = corrected_commit_dates_enabled(r);
+	}
+
+	info.data = *cache;
+	compute_reachable_generation_numbers(&info, 2);
+}
+
+void free_corrected_commit_date_cache(struct corrected_commit_date_cache *cache)
+{
+	if (!cache)
+		return;
+	clear_corrected_commit_date_slab(&cache->computed);
+	free(cache);
+}
+
+int compare_commits_by_corrected_commit_date(const void *a, const void *b,
+					     void *data)
+{
+	timestamp_t date_a = get_corrected_commit_date(a, data);
+	timestamp_t date_b = get_corrected_commit_date(b, data);
+
+	if (date_a < date_b)
+		return 1;
+	if (date_a > date_b)
+		return -1;
+	return compare_commits_by_commit_date(a, b, NULL);
+}
+
 static void trace2_bloom_filter_write_statistics(struct write_commit_graph_context *ctx)
 {
 	trace2_data_intmax("commit-graph", ctx->r, "filter-computed",
diff --git a/commit-graph.h b/commit-graph.h
index 13ca4ff010..71dc940904 100644
--- a/commit-graph.h
+++ b/commit-graph.h
@@ -28,6 +28,7 @@ struct bloom_filter_settings;
 struct repository;
 struct object_database;
 struct string_list;
+struct corrected_commit_date_cache;
 
 char *get_commit_graph_filename(struct odb_source *source);
 char *get_commit_graph_chain_filename(struct odb_source *source);
@@ -212,4 +213,19 @@ uint32_t commit_graph_position(const struct commit *);
 void ensure_generations_valid(struct repository *r,
 			      struct commit **commits, size_t nr);
 
+/*
+ * Ensure corrected commit dates for the given commits and their ancestors.
+ * Reuse v2 values from the graph when available and cache computed values
+ * separately from graph data. Initialize *cache to NULL before the first
+ * call and reuse it only for the same repository.
+ */
+void ensure_corrected_commit_dates(struct repository *r,
+				   struct commit **commits, size_t nr,
+				   struct corrected_commit_date_cache **cache);
+void free_corrected_commit_date_cache(struct corrected_commit_date_cache *cache);
+
+/* Pass the cache as data after ensuring dates for the commits to compare. */
+int compare_commits_by_corrected_commit_date(const void *a, const void *b,
+					     void *data);
+
 #endif
diff --git a/t/t6120-describe.sh b/t/t6120-describe.sh
index 5b8e9d7dfb..0cb1f6e045 100755
--- a/t/t6120-describe.sh
+++ b/t/t6120-describe.sh
@@ -823,6 +823,16 @@ test_expect_success 'describe picks the same tag with a v1 commit-graph' '
 	test_cmp legacy-graph/without-graph legacy-graph/with-v1-graph
 '
 
+test_expect_success 'describe uses corrected dates when configured for v1 generations' '
+	for use_graph in true false
+	do
+		GIT_TEST_COMMIT_GRAPH=0 git -C legacy-graph \
+			-c core.commitGraph="$use_graph" \
+			-c commitGraph.generationVersion=1 describe >actual &&
+		test_cmp legacy-graph/without-graph actual || return 1
+	done
+'
+
 test_expect_success 'setup misleading taggerdates' '
 	GIT_COMMITTER_DATE="2006-12-12 12:31" git tag -a -m "another tag" newer-tag-older-commit unique-file~1
 '
-- 
2.56.1

