Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075924;
	b=T+2PxOBvvaWAfI57cFzjOWkTB2tPcEmOM2NVLOy7gPN09rTK5aeCmJgAIWjG24G/s+/6
	 nXwvJeiiFMcAL7UrzUSzTkOv6Eqq1eBcftWUqJbDKg106EMqmotOGjyUtGs04RTH58FOO
	 hRtg/Y6mw5/FNVXQmzI4v20HkRI4OGfz8HSnqNtqhFuS+gZVFoxB6K2SrQWR4rtmJEH84
	 Sd6mH5zL/UFhbnOUkYkgfXdfCinNZA0YXc+EmyQ425ZmbeepynJLXl3SNIJFL/aRF1PbK
	 Zy4tk9crrb9xwVUd+jFet24vuYVn/dTQQS4pcgq/B6VBc1Gy+wTpVFFc1UUc1Ce+Fxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WdrftjanAnfSPfncRFznC3Xvnl37LzZQcMvnrpySBl4=;
	b=nGruD9p5IclDjJYYbPvpkNQI3QTJYCSwlZgQRlP69UO6I/tQqGki9KrXGG3Jc9Mb1x7c
	 S8t3RPT4ULz206fe/sucr2xt04qNQS528wTPG3Hj8mgOBab3NRNq8yuIVuOmfJ21ryBUY
	 DmiXK3po4et15G9mAF4rieU4TJ9Phg1z/5eSYGlerhybl0s4DehdQXcu1Xkphzzk6IDvj
	 2omlC7IqcI5xMOejMnAVAmJ0yhAd/3OGwEUy/luA0IiTdUA1P1k/nE/DpCiyGlbe/9b86
	 sCnfn5usoz6/npc2JBZmAEZoyx+w2pCWawBWJenAe+Cmjzui4eOZ9QYPNGR9e4UTSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COQaFsKy;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A05606A32E
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 21:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A05606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COQaFsKy
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-7190d9bdb2cso6719535eaf.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075923; x=1796680723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdrftjanAnfSPfncRFznC3Xvnl37LzZQcMvnrpySBl4=;
        b=COQaFsKyt7pMUfTjeYkLJXtg1Db+inB5CAS0orIkSVY78JvHXnDhBx35oalGUyC2PR
         93KS5YH6pTL1ZyL+QPYyrurmdEGS5LFcFVJoUApzoIIeoEhMQMWI52kScayRYbiSEUHI
         /W8dlIrfYiup5C7q6uvTidWHiFRjLO0ttym0wsvtgm5Q/wub9oJi/+L3UvK2QHvn22NK
         KZ/J5CvgtYuvWX28N5meNohwjYQdzM4DCxEz1AhltSzF1UKTrI7v+O1m4CaYS1ojmLbK
         n3i/BG+HJny4RMKau39GMcZoa4+I8RO61y/thfvat6y+O5nWU/cDhw2/Y8WZwo3JKgma
         kctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075923; x=1796680723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdrftjanAnfSPfncRFznC3Xvnl37LzZQcMvnrpySBl4=;
        b=EW8s1eaXsFJBt2CKj3WQS9vJ6KDhpWPw/UKJD2vx0vyRm7cRiIgUy+dfuYk5rtzGzk
         kBmQckYTJDiwcm03aWSp1yXvDHwKvfekOlKMT2TrkD+k9tLkMUeNOYcLbZZADF0b5FYQ
         KBC/sdn/rdiMBD6IqP+bp3r5h8JR9GLQgAKXyfy+pNAtFR7W1RAjbclYNK7jbU/e7uNo
         RwNd3d5X81+ppdhc7YzcyLM/PoSg4UOBupbsXH1pRFqpY83VVLp0+nqTDQj2FCZZUBUE
         6eHsadpQsoPQ/gs87NpqAp4VI/k8VFV+k5VDqheUhsvWZQGYSUbCQQu2zZAgC4gEm805
         nvPg==
X-Gm-Message-State: APuU4Z9ek03qVrDvJLfcE/ugcIwk2Fjpuq9WalRuFfBGBkoMHeHfjb3T
	jvhYwwRv0E04ozRCu5ZN/eoGL6vHNdYbgGvIu7/GBLXX9g6uJMA2vUoJxO9Pbg==
X-Gm-Gg: AZFdTZfZh+SFCakJQPCNRzcaZyydEdz0TAT+Jr0gLfG9RHaUEkmLL1G+Qrpez4wD6z4
	/J+RIuzLzbVF0gKB37ol2nxbmNYX1DOAXjdpEBzO6hqXpJrLsnDMKOglCNQhU1wdKj31DotDy/3
	lV/sgxEN/5p6CEgiAeeShor3vY30NTMVSzQQOwzcdK0al4Gw6me2u7sJf+EI0iWz32p8oywWRSJ
	wvOHKNsNVYzFv9CjAL0klfskpMDBiDBu9AvRgXWTdbCCHMTUEZHyiipQOXVEqfs3jISZF/rGYAS
	S1gIU4BIngiz4R1ZB+rWGGzQGSJa5chneq1DqRCdfYWU0xv5O/vB2Y2GL5EbKZgqsX1+oca+ke3
	6fVYBcSyamV8aoM0HUOaFo0WuFoci/SVi5i7DNhQL6rcWdrIKoZM+76oW38JI6Sj5zrZa5xQrEV
	mkoHNAZaSZn9kTUnHdw9XT1JsBjVfGlcaW+COiU4IGz33fsCOupnmk8GS3dLKjj96WS3iiGR+OX
	vb++nAQlImKXqIYrEXxVw5RcIry+WOcec4oOrdU39gcVDpiiEjSmEwoGQY/BoZdsfSvEkFxG27T
	B3N2yB1TWBBw5hz3BSkscb55t35K7sOIFnQGWbs4GwGbig/G7Oi3x4IqbvUvz07N/SHEMG4Fmon
	p7JbZwXVKqptGBIF4eamllzMjBAuIqCSD2Q==
X-Received: by 2002:a05:6820:a74b:10b0:71a:fe9a:6e91 with SMTP id 006d021491bc7-71b395fe3d3mr20235652eaf.84.1796075923441;
        Mon, 30 Nov 2026 13:58:43 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b37c52ae6sm23479986eaf.0.2026.11.30.13.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:43 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 2/5] builtin/multi-pack-index: get rid of `the_repository`
Date: Mon, 30 Nov 2026 15:54:58 -0600
Message-ID: <673945d65de346762178b675ad6d0de9606cc6ca.1796075503.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796075503.git.jltobler@gmail.com>
References: <cover.1796075503.git.jltobler@gmail.com>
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

There are a couple of remaining references to `the_repository` in
git-multi-pack-index(1). The command cannot run outside of a repository,
so these references can be trivially replaced with the repository
passed to the subcommands.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 builtin/multi-pack-index.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
index 1a27d523c7ab..8528f4f513ef 100644
--- a/builtin/multi-pack-index.c
+++ b/builtin/multi-pack-index.c
@@ -1,4 +1,3 @@
-#define USE_THE_REPOSITORY_VARIABLE
 #include "builtin.h"
 #include "abspath.h"
 #include "config.h"
@@ -180,7 +179,7 @@ static int cmd_multi_pack_index_write(int argc, const char **argv,
 
 	opts.flags |= MIDX_WRITE_BITMAP_HASH_CACHE;
 
-	repo_config(the_repository, git_multi_pack_index_write_config, NULL);
+	repo_config(repo, git_multi_pack_index_write_config, NULL);
 
 	options = add_common_options(builtin_multi_pack_index_write_options);
 
@@ -286,7 +285,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 				   options);
 	}
 
-	packed_source = handle_object_dir_option(the_repository);
+	packed_source = handle_object_dir_option(repo);
 
 	FREE_AND_NULL(options);
 
@@ -321,7 +320,7 @@ static int cmd_multi_pack_index_compact(int argc, const char **argv,
 
 static int cmd_multi_pack_index_verify(int argc, const char **argv,
 				       const char *prefix,
-				       struct repository *repo UNUSED)
+				       struct repository *repo)
 {
 	struct option *options;
 	static struct option builtin_multi_pack_index_verify_options[] = {
@@ -341,7 +340,7 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_verify_usage,
 				   options);
-	packed_source = handle_object_dir_option(the_repository);
+	packed_source = handle_object_dir_option(repo);
 
 	FREE_AND_NULL(options);
 
@@ -350,7 +349,7 @@ static int cmd_multi_pack_index_verify(int argc, const char **argv,
 
 static int cmd_multi_pack_index_expire(int argc, const char **argv,
 				       const char *prefix,
-				       struct repository *repo UNUSED)
+				       struct repository *repo)
 {
 	struct option *options;
 	static struct option builtin_multi_pack_index_expire_options[] = {
@@ -370,7 +369,7 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_expire_usage,
 				   options);
-	packed_source = handle_object_dir_option(the_repository);
+	packed_source = handle_object_dir_option(repo);
 
 	FREE_AND_NULL(options);
 
@@ -379,7 +378,7 @@ static int cmd_multi_pack_index_expire(int argc, const char **argv,
 
 static int cmd_multi_pack_index_repack(int argc, const char **argv,
 				       const char *prefix,
-				       struct repository *repo UNUSED)
+				       struct repository *repo)
 {
 	struct option *options;
 	static struct option builtin_multi_pack_index_repack_options[] = {
@@ -402,7 +401,7 @@ static int cmd_multi_pack_index_repack(int argc, const char **argv,
 	if (argc)
 		usage_with_options(builtin_multi_pack_index_repack_usage,
 				   options);
-	packed_source = handle_object_dir_option(the_repository);
+	packed_source = handle_object_dir_option(repo);
 
 	FREE_AND_NULL(options);
 
@@ -428,7 +427,7 @@ int cmd_multi_pack_index(int argc,
 
 	disable_replace_refs();
 
-	repo_config(the_repository, git_default_config, NULL);
+	repo_config(repo, git_default_config, NULL);
 
 	argc = parse_options(argc, argv, prefix, options,
 			     builtin_multi_pack_index_usage, 0);
-- 
2.56.0

