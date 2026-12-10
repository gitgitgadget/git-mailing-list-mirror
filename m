Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918739;
	b=yjhb6jNKWVU5OAzPkXo/prkuJlebEneUPSHkg5JsWwoo9gNRo5rmJJh3Sf3UybxVzYeI
	 i0NFH2fhW62rJUMuuDLV49zECDZecpYD3dFNFBtaatpfJ4qNEi+J4Y9EmeZ8ghKM6Qns7
	 kzg50jPCJcjVG9Ll1w/CdkRZtyesrBV87i730F7fMus8iy7rjtIwrt0+vLBHK2WSxQY3d
	 X2PXh85gFTPpwbVqp90xBmwcA3iafZGFqys4b/rM6tnOPcpGpMQcn/Z2RlwJF+L7fTQJq
	 4uz/n5cjcVMrcqBzgbSyTCw1jkLLizhCYuiCu8y8WGjT5Sl3AjY44ANInG232/deg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=70PVJF0u0i+Uv98rxmylK+Tdr/q0HdKusAbsnOzS9xY=;
	b=OOtRKAhFp3/WO4JLmE4hrWFNlcL2oCYiUv9DKJvvX3z+q47dfNJjYYi0l3QSB7M/FSw2
	 LR3iqprchCK4RcKqHDmycRQ5xv1j5j8VsGm/Yh0I76byDzrniZmszqD4nDtJCgW1mpDsq
	 DsNsg6LwY5yJUueGQM9N7830O96eEhvY6ajBD1EkdiwAtMjumLDaTWkwTC66O5jJicZDN
	 4OgKRwPX8NwIqvea5zIrFZMqbwxe4tF2mg5nTiTu+l/m6Mp9lLQezl1i2whGyKwwtfXcn
	 mdkemJnOUYVH10IeeTJWtrkYHkighMRvbkWSby+f9puGk+6gLtRwY4o46VY5GD8zIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMGgfedR;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88F3606A6A1
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88F3606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMGgfedR
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b76e3c8cso16535a34.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 08:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918738; x=1797523538; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=70PVJF0u0i+Uv98rxmylK+Tdr/q0HdKusAbsnOzS9xY=;
        b=JMGgfedRiX7iX6mDpzXiCP3kzms6i8r8/c7lXssuy3uTa+zq2O2uJfMDbwsgSNhdZE
         L0H5A+S19prEy9oprNT5gPPQ4jfvWJbALS/TEyuGT6CNytZr0Vh5jksX/90NO7gjvUhT
         0jeNMFYnkoGRwuMNW1iscUk0roPsu60YOw0xk5oPr4lw5NCFcGhP4q3MTyP4J+L5RwwU
         ancqdC6eU9e6rzU0U49N4ZItoeXyzyqzUSZv59nQr+qbbmr7cSKEM+MFx7+c+AoA9HF5
         YYG4ZnX16RIwD9qZ0W+zwXDv7K8O0QB6aMYVfTsWQZ5xAQuVl1YYNcMroHcYJ4yyORZS
         hvqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918738; x=1797523538;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70PVJF0u0i+Uv98rxmylK+Tdr/q0HdKusAbsnOzS9xY=;
        b=ADQRqTBOgHPgzwmo0ISuOCrvYekPeD9gtNt0Eo1R3jV5/FndDVcH5W3HbDMpcw2Z4q
         xW/+5MPevUTEpGr04ekGmmPS6JTcbEC1jCgrV0LIaxXAtDEwlQg8MHzHK7dS0RNL53N8
         Sl4egHH1KvZ+twk4HgXT6GsHC+gLbNDdk7pZp3IFNlFOBEWN0+iPHw/3zUSyntQVFvN5
         cq6ULvVd+dWHKfETcomnS1m61a8OFViIZ25H0rCPRr8m4FK8WJw64JD+80Rw6JPZvLJT
         L5JId3W61f4UFJrlmYZ3qbKZHdIQtC85XRK3DUF17ObWCHxc5CaTeJnhtm5PAq8kItef
         +gmw==
X-Gm-Message-State: APuU4Z+Mmh1+dZ+Q5px/P/RiXVVjo+n6k8i8D3jQNViH/Ocw/lrD52rM
	LcVHrczcvlRLFRfoUVB1RQwV+him+ZxEhlt9rVOIZ+WjQb3+4LBjui7HlLfpkw==
X-Gm-Gg: AZFdTZdRWwKBwiUxqEEvI5c/WoaqOarxzNh1Izw9zC5NzvQikGM3pP2yRvpVAPhnbqP
	mYnuDFRDOi8QZjwb4RNXJTE2rvUGK0o7/nGfaaefs5Q4KjgB6riqDgqqhMjEdsQ2WcDcm+OE52r
	DRvO0Uap7S2hAM7iOqwbz20juMX8SYZLavSVF7LTB69os0cchLyJvi/sFa+Zh9Z8JKVtE6Nctgg
	gONs3MEPQzT9VWsPZZ38hKFPpZ6I1LYpluWxnY7LbTHupjlecvom6GBhf+9KLv/J2eMGKQzenXz
	8faXbG2inUd1KMCF7r3LSEnfwhlpwPH0xKsMovNYb0rhl8kQELzf7z7NrkG5zZr+unSHjQ7aUj1
	zz/BkcTew+CPpJEXVrxjsc3lGMAKO/kPe/JP3W3f+BFHmj4sqxBEIWJN7yAB+tf6uFqu+liuTjK
	RZE3lt1wKNfhTctu3KAlmYTc5qYMju53RdZFGu992ySEVz3ji+2JRM6Pj04MiHUKZBIv/oM+6GY
	Tsmt0yePWabwXaA/ReUCoFe5QB6KNtSm8T5kznyCgP+R126DzbW1c7YG4eR655QQMQKF8Y0kBvs
	nAIn/gXoz6JKNBWbWcx+/QvbVJPk085yvZPMzUThWR3ksxMYxlHp9A==
X-Received: by 2002:a05:6830:43a6:b0:864:4d41:1abe with SMTP id 46e09a7af769-8644d411b99mr2788107a34.0.1796918737695;
        Thu, 10 Dec 2026 08:05:37 -0800 (PST)
Received: from [127.0.0.1] ([64.236.201.54])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9365d2sm5667706a34.4.2026.12.10.08.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:05:37 -0800 (PST)
Message-Id: <163aca9f0c914b9539bd43f2fef298744a4a82d9.1796918733.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 16:05:33 +0000
Subject: [PATCH v4 3/3] grep: keep tree name length as size_t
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
Cc: Kristofer Karlsson <krka@spotify.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

grep_tree(), collect_blob_oids_for_tree() and grep_oid() still took
the base path length (tn_len / tree_name_len) as int, truncating
base->len when a directory name is 2^31 bytes or more. Take them as
size_t, matching strbuf's length type, so recursion into such trees
uses the correct prefix length.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
Reviewed-by: Elia Pinto <gitter.spiros@gmail.com>
---
 builtin/grep.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/builtin/grep.c b/builtin/grep.c
index f9f762745f..765438f444 100644
--- a/builtin/grep.c
+++ b/builtin/grep.c
@@ -326,7 +326,7 @@ static int grep_cmd_config(const char *var, const char *value,
 }
 
 static void grep_source_name(struct grep_opt *opt, const char *filename,
-			     int tree_name_len, struct strbuf *out)
+			     size_t tree_name_len, struct strbuf *out)
 {
 	strbuf_reset(out);
 
@@ -358,7 +358,7 @@ static void grep_source_name(struct grep_opt *opt, const char *filename,
 }
 
 static int grep_oid(struct grep_opt *opt, const struct object_id *oid,
-		     const char *filename, int tree_name_len,
+		     const char *filename, size_t tree_name_len,
 		     const char *path)
 {
 	struct strbuf pathbuf = STRBUF_INIT;
@@ -439,7 +439,7 @@ static void run_pager(struct grep_opt *opt, const char *prefix)
 static int grep_cache(struct grep_opt *opt,
 		      const struct pathspec *pathspec, int cached);
 static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
-		     struct tree_desc *tree, struct strbuf *base, int tn_len,
+		     struct tree_desc *tree, struct strbuf *base, size_t tn_len,
 		     int check_attr);
 
 static int grep_submodule(struct grep_opt *opt,
@@ -611,7 +611,7 @@ static int grep_cache(struct grep_opt *opt,
 }
 
 static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
-		     struct tree_desc *tree, struct strbuf *base, int tn_len,
+		     struct tree_desc *tree, struct strbuf *base, size_t tn_len,
 		     int check_attr)
 {
 	struct repository *repo = opt->repo;
@@ -684,7 +684,7 @@ static void collect_blob_oids_for_tree(struct repository *repo,
 				       const struct pathspec *pathspec,
 				       struct tree_desc *tree,
 				       struct strbuf *base,
-				       int tn_len,
+				       size_t tn_len,
 				       struct oidset *blob_oids)
 {
 	struct name_entry entry;
@@ -751,7 +751,7 @@ static void collect_blob_oids_for_treeish(struct grep_opt *opt,
 	void *data;
 	size_t size;
 	struct strbuf base = STRBUF_INIT;
-	int len;
+	size_t len;
 
 	data = odb_read_object_peeled(opt->repo->objects, tree_ish_oid,
 				      OBJ_TREE, &size, NULL);
-- 
gitgitgadget
