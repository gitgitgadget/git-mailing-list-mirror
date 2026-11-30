Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067411;
	b=EPR16rWlmVWoaeUzH2rhkmopRsLGOhoSo9udVYYS3SHnQLauaHsAhQym5C9V0XBhxIUH
	 Dyt8+srO2G66FKJ9NYA9r4e10Hb+dTjz/Z3f3tsoiL3yd5JUoTM00e0BDKxc0iB1qMlkl
	 ntqmqQe+BIjSpZ+09WXCubWL6ECBk/cRWioUP75Fm5WzbfmUQZqtfrxHXW7NOibtP0FLw
	 Kb0XFMfodhmnAoHrCXhTkvmzI33pgU1hqPKMnwy8QzaHXLMWVncu58iBi1jS1lEEqwPPF
	 CEFYDSMFfqTViSiKxm39EE0vtvXC9z+TCkrOikxebizfKplGgATFH5i1trrogc46Z2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067411;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PEaLPAZLTm4v2ym/AAF0091wPWNLXulkXdnFaD8z1Tg=;
	b=ZYiLFddVX5xvGDMDhOIvS/Qg8NTqkGpcOhlzCL4o5cTt7N0oAE4IHRgx4y7VGtzNjvnD
	 KMGen3fKEIS1agQry5423sCoCp+dxOJcye3nfq9tkWbFSu8faoSRG6a6DW/GtG+PDsVwk
	 JP5PCDvvfhccYqW8kcxAAUrpY+H6gDiZeWRZLC7Jjt56lm8CJsHuLt1ahZOPnn5P3rGzB
	 3qeR8mVu3/X78UinNmsK6qlzsCUVJM3EPzehvwWmc+KG4WtfziV/R7KiQoLBMAr8XIaD9
	 ij9zQbiAvuDZo/b38qdhAGqjLNUytfEL6fnKgwIpB94Ru2zF+nwbFkNOPu6/ZX14OHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=JRrKiREB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="W1tt1qP/";
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D6E606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 19:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D6E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=JRrKiREB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=W1tt1qP/
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0D04614008EE
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:36:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 30 Nov 2026 14:36:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796067409;
	 x=1796153809; bh=PEaLPAZLTm4v2ym/AAF0091wPWNLXulkXdnFaD8z1Tg=; b=
	JRrKiREB8cfT9YA+XJzOGCnWLfXkLVoIOqJUNPg7hhcHb03tOAi3IrieYGx5ltrK
	zP0dEyY1sB9XM5JDPQT4RJOLMgYQRqltyXeLwpvh3RWHbHOT7XQX9Jq2fUea/bwo
	MWnzoD7t66QsPEr/CtHnszqnePX/7DDXZrVMh+lLfsu4JpxO/Le8ieKZ3N4nzhru
	VZSgm3k+uEfgzw9RbobvcPqf3O01a/O+T8O5SEyrB9i00a67VlDr9+DXlyiTsINg
	MckGsZgcZPtGeNYbGyMou+gLy4nqGf9S3SecNjZ6hrx57ISkKcZ3pLgZ/V8J5ZIT
	wp1PtSKmXKsdHt02qJ354g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796067409; x=
	1796153809; bh=PEaLPAZLTm4v2ym/AAF0091wPWNLXulkXdnFaD8z1Tg=; b=W
	1tt1qP/iUlHMDrQIT/fUr0w2++2CwC2EMcVjSPiD9LaXNSP6Ims550ljHID8gEIb
	HNQNxU2AP3QnkoK5qh036zl7snbxQQpSnmmKkNEc1QBUcYuSXRTBcEsIAl1SSyhy
	MVZWDM6B7tkH32/seXBRe88jo0//1QgTBsifFqPKLhAcXOp62WSHfbM5zLutJlHJ
	tU+Sit+lWl5yKBQQOFPUwjZGGiVzDMczU2my12FvglJciyQAD7FJxGULDzkHnLNj
	BtWfTNRBBlhjZZjUpOTb+w0g43ei0F0qAa44IP1KpCY8sR4WNu67PBdWxNmQK4uh
	GON6GYP3fdseuXuEuUeOg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796067409; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:I5hE5eZMIuoA+AGKU8T1EKANb+1MJjKBqjvahfpnaBHfulo
	tSh/oVK8QOvJDCVxsOWwBpaBLDUC56prujbk9L9FdA4tDZyki/MNoKV1iEj7dk7n
	+MUscF4tjS5aDVD626fyKrux6e1Rj0cAJQZhT+G4zkLObtNvovJOTB3iVRrasZcu
	k/HJnN8D2NjhvQNEdN5R7nyQfMrzzuyKa426BxHQRCYBchdL+690JwBL+gdSJH6S
	VRW0kcFjLT8u6WV+ZibT4Fhh90Dpre3hO+2i24N9eSvC7gl4r0oGQIoJamXRvh4H
	250qHanSOFf3I7R8xzi9biyvnsgNJyVFCmvkvVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/g3MKfCOZD82S8kxJxfkwvFSmCa7LyXZwk3+GXe9gjU=:bd1qdz3BgK7R6tjesGFNmyJ8GYoeZn6XySf9FxJOTDg=;
X-ME-Sender: <xms:UNANa7DpeDWpQeFDWMGvWQntyS5Wejf7LucmjmfaajHJktrkwX6tmQ>
    <xme:UNANa3g_Q00eNZ5SrREjJuVzNyX8sXl1Xf2oTVJ-302_uL-Mvr18jHaHc7Phn7_79
    2gwOuTgQH8inVEcnh467AjJyAOiLrxktMA3d_UY2KKd8r_hTBKB0v5f>
X-ME-Received: <xmr:UNANa0PMkBdhguticZA4apPSTIhyPBrfG8XzR-UNV-LRsT0ccRWKEZM2t9BGWSAP3sBdzoSbOwnfX8f2jLkaH_wDZgM>
X-ME-Proxy-Cause: dmFkZTFMUD7wAiOL/3xevK/PJjzC9v8e9pfOu1Bv7vwgGdEGkHSBSVSuarUSYfIhwxHFYs
    1lgLB3SSKH0zMjaToENTHqhgQtXwWuoJI0MeV2NirKVZwiLBExojk9ot+rL+yUXHuyci8h
    QVmf7Of+RxRUUyXuFqxOXDhn24qyFo0L8XMrJS5m9cGRKCRwn+7jKPYXZSUuGahoeHnPrq
    8QiYl1OaNO8I4WRg/nlhyKgEes9iuH42OSZ68DTKCLB8c5MyrvYNRP4qP/uK5mY1D3wq98
    yHetHDB5OYAN8iVnXlBzU3C5RPhGasGFQCaBikiUg64BR15sywWTMycZR8HW2B9NlDk7hr
    EVQRgRid2yQGEtJA/McL70nbPox4Ok0Lct62p/rJTRbeybsRfKnb8FhQ4UFm/RSYuDmFlB
    clIombjE9mxPHVE/tdpkcpO+tILSc2Bzo0TQJcs69nth0Nk0d89ogFzABtle8vbOtK0ZL3
    Yf5/OcYmzeCmQeMCuGxr6Z2x4+kgMLczVk/fCi4yv6eMw0iNdmIUTjp8G7716rKi2/cM4P
    snqMFK8iU0QFiVYeLHF9xHJQCb2Waw33EHcDoa40HcK53qFOo5GISVSqt0CkiOrPegeAMe
    3LlMd/9n5jMG94tQesfntAT5GoSMuo1dXCGRbnJMiAI+c1WhmDmR5Ohl7ctA
X-ME-Proxy: <xmx:UNANa45zya9286LcopHtVQkOJ9O2sW7DRf9qvfM1NHqEmCfYyfNl5g>
    <xmx:UNANay1FRmsj7j6H8T_NS1cO0s6GrdL0qmOtKiIDkJWVvm9Ak9a65g>
    <xmx:UNANa5bNJTiLHzfPbOrSD12rfh78EuJIoIfiDbwAoxKlC1JNScyDXg>
    <xmx:UNANa6D_qVSD92O4klbYq_dO22y6MZJLuKbqjParxQVrWeNi_f27ww>
    <xmx:UdANa-aPdEIbV1CqPEybUq1wKC3sC8_30YJkfEoZpBi6RgWCf6SAz0ft>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 14:36:48 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Date: Mon, 30 Nov 2026 14:36:40 -0500
Subject: [PATCH v6 1/2] repo: add level of concern reporting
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-b4-repo-structure-concern-v6-1-9dbf22779c0b@fastmail.com>
References: <20261130-b4-repo-structure-concern-v6-0-9dbf22779c0b@fastmail.com>
In-Reply-To: <20261130-b4-repo-structure-concern-v6-0-9dbf22779c0b@fastmail.com>
To: git@vger.kernel.org
Cc: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=28619;
 i=markchucarroll@fastmail.com; h=from:subject:message-id;
 bh=bd1qdz3BgK7R6tjesGFNmyJ8GYoeZn6XySf9FxJOTDg=;
 b=owGbwMvMwCUWOPFJle/8tn2Mp9WSGLJ5L/gLT5BfZhYXXjMpWSmKmaFOuiN4r+TBhSFszvmfv
 3Z2LJ/UUcrCIMbFICumyPL/n0DjK5YHEn5B7z7BzGFlAhnCwMUpABORDmVkOHM98/6EGwZBb+8n
 C6uIvu5PeP/3sG5L9Optv6fcPpsjuo7hf/wCT7fb4RXn/MKdrxzwfXjqf+67H+tO8GaGdxvuMfi
 1kw8A
X-Developer-Key: i=markchucarroll@fastmail.com; a=openpgp;
 fpr=FFFE1081EA04E0184E52EEF25191E47A4D9F86BE

"git repo structure" computes a set of statistics
that are useful for diagnosing performance issues in
a git repository. But for a typical user who hasn't
encountered any issues yet, it can be difficult to
interpret the data - when should a value be considered
concerning?

Add a new option to "git repo structure" which causes it
to generate an additional column providing a level of concern
for many values.

To select defaults for the thresholds where a value becomes concern,
a (hopefully) representative selection of repositories were analyzed.
Based on empirical exploration of the data, the measurement that seemed
closest to accurately assessing when a repository's structure becomes
concerning was based on the base 2 logarithm of the value. Across all of
the sample repositories, for all of the measurements, the point at which
things become problematic was when a base 2 logarithm of a value was
more than 1 standard deviation from the mean of the log_2 values in
the sample set.

Signed-off-by: Mark C. Chu-Carroll <markchucarroll@fastmail.com>
---
 Documentation/git-repo.adoc |  16 +-
 builtin/repo.c              | 372 +++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 367 insertions(+), 21 deletions(-)

diff --git a/Documentation/git-repo.adoc b/Documentation/git-repo.adoc
index ed7d80c690..dd756309cd 100644
--- a/Documentation/git-repo.adoc
+++ b/Documentation/git-repo.adoc
@@ -10,7 +10,7 @@ SYNOPSIS
 [synopsis]
 git repo info [--format=(lines|nul) | -z] [--all | <key>...]
 git repo info --keys [--format=(lines|nul) | -z]
-git repo structure [--format=(table|lines|nul) | -z]
+git repo structure [--format=(table|lines|nul) | -z] [--[no-]concern]
 
 DESCRIPTION
 -----------
@@ -56,7 +56,7 @@ supported:
 `nul`:::
 	Similar to `lines`, but using a _NUL_ character after each value.
 
-`structure [--format=(table|lines|nul) | -z]`::
+`structure [--format=(table|lines|nul) | -z] [--[no-]concern]`::
 	Retrieve statistics about the current repository structure. The
 	following kinds of information are reported:
 +
@@ -88,6 +88,18 @@ supported:
 	quoted.
 +
 `-z` is an alias for `--format=nul`.
++
+To make it easier to know when one of the values is something that
+users should be concerned about, adding `--concern` will provide a
+level of concern to be added to the output. In `table` mode, this will
+be a table column indicating the level of concern as a number of stars;
+in `lines` or `nul` mode, a `concern_level` line will be added for each
+statistic with a numeric value.
++
+The level of concern for each statistic is computed using the log_2 of the
+statistic value. The value is considered concerning if it exceeds a heuristically
+chosen threshold value; the degree of concern is the difference between the
+log_2 of the value, and the log_2 of the corresponding threshold.
 
 INFO KEYS
 ---------
diff --git a/builtin/repo.c b/builtin/repo.c
index 84e012f83f..699be6a3de 100644
--- a/builtin/repo.c
+++ b/builtin/repo.c
@@ -27,7 +27,7 @@
 	"git repo info --keys [--format=(lines|nul) | -z]"
 
 #define REPO_STRUCTURE_USAGE \
-	"git repo structure [--format=(table|lines|nul) | -z]"
+	"git repo structure [--format=(table|lines|nul) | -z] [--[no-]concern]"
 
 static const char *const repo_usage[] = {
 	REPO_INFO_USAGE,
@@ -348,8 +348,77 @@ struct stats_table {
 	int name_col_width;
 	int value_col_width;
 	int unit_col_width;
+	size_t max_concern_value;
 };
 
+/*
+ * For computing level of concern about a stat, we need to have some
+ * baseline values. For each of these, we define a minimum level
+ * of concern, which will appear as 1 star. Then we scale exponentially:
+ * each time that value doubles, we add another star.
+ *
+ * The threshold values for concern are expressed as log_2 values of the size
+ * at which the statistic becomes concerning. The default values for the
+ * threshold were selected based on observed values from a collection of
+ * representative-ish repositories of varying size, by finding the mean log_2
+ * value and standard deviation (sigma) for each statistic over the collection.
+ * The threshold for each metric is then set at mean(log_2) + sigma.
+ */
+enum concern_stat {
+	CONCERN_STAT_COMMIT_COUNT = 0,
+	CONCERN_STAT_TREE_COUNT,
+	CONCERN_STAT_BLOB_COUNT,
+	CONCERN_STAT_TAG_COUNT,
+	CONCERN_STAT_COMMIT_SIZE,
+	CONCERN_STAT_TREE_SIZE,
+	CONCERN_STAT_BLOB_SIZE,
+	CONCERN_STAT_TAG_SIZE,
+	CONCERN_STAT_COMMIT_LARGEST,
+	CONCERN_STAT_TREE_LARGEST,
+	CONCERN_STAT_BLOB_LARGEST,
+	CONCERN_STAT_TAG_LARGEST,
+	CONCERN_STAT_COMMIT_INFLATED_SIZE,
+	CONCERN_STAT_TREE_INFLATED_SIZE,
+	CONCERN_STAT_BLOB_INFLATED_SIZE,
+	CONCERN_STAT_TAG_INFLATED_SIZE,
+	CONCERN_STAT_NR
+};
+
+static size_t concern_thresholds[CONCERN_STAT_NR] = {
+	[CONCERN_STAT_COMMIT_COUNT] = 19,
+	[CONCERN_STAT_TREE_COUNT] = 21,
+	[CONCERN_STAT_BLOB_COUNT] = 22,
+	[CONCERN_STAT_TAG_COUNT] = 15,
+	[CONCERN_STAT_COMMIT_SIZE] = 28,
+	[CONCERN_STAT_TREE_SIZE] = 27,
+	[CONCERN_STAT_BLOB_SIZE] = 36,
+	[CONCERN_STAT_TAG_SIZE] = 18,
+	[CONCERN_STAT_COMMIT_LARGEST] = 18,
+	[CONCERN_STAT_TREE_LARGEST] = 18,
+	[CONCERN_STAT_BLOB_LARGEST] = 26,
+	[CONCERN_STAT_TAG_LARGEST] = 15,
+	[CONCERN_STAT_COMMIT_INFLATED_SIZE] = 28,
+	[CONCERN_STAT_TREE_INFLATED_SIZE] = 32,
+	[CONCERN_STAT_BLOB_INFLATED_SIZE] = 34,
+	[CONCERN_STAT_TAG_INFLATED_SIZE] = 25,
+};
+
+static size_t repo_structure_concern_level(enum concern_stat stat,
+					   size_t value,
+					   const size_t *thresholds,
+					   bool show_concern)
+{
+	size_t log_value;
+
+	if (!show_concern)
+		return 0;
+
+	log_value = log2u(value);
+	if (log_value > thresholds[stat])
+		return log_value - thresholds[stat];
+	return 0;
+}
+
 /*
  * Holds column data that gets stored for each row.
  */
@@ -358,6 +427,7 @@ struct stats_table_entry {
 	const char *unit;
 	size_t index;
 	struct object_id *oid;
+	size_t concern;
 };
 
 static void stats_table_vaddf(struct stats_table *table,
@@ -391,6 +461,9 @@ static void stats_table_vaddf(struct stats_table *table,
 		if (value_width > table->value_col_width)
 			table->value_col_width = value_width;
 	}
+	if (entry->concern > table->max_concern_value)
+		table->max_concern_value = entry->concern;
+
 	if (entry->unit) {
 		int unit_width = utf8_strwidth(entry->unit);
 		if (unit_width > table->unit_col_width)
@@ -409,14 +482,21 @@ static void stats_table_addf(struct stats_table *table, const char *format, ...)
 	va_end(ap);
 }
 
+/*
+ * Define a symbol for 'no concern value for this stat'; this will
+ * make the code below easier to read.
+ */
+#define CONCERN_STAT_VALUE_NONE 0
+
 static void stats_table_count_addf(struct stats_table *table, size_t value,
-				   const char *format, ...)
+				   size_t concern, const char *format, ...)
 {
 	struct stats_table_entry *entry;
 	va_list ap;
 
 	CALLOC_ARRAY(entry, 1);
 	humanise_count(value, &entry->value, &entry->unit);
+	entry->concern = concern;
 
 	va_start(ap, format);
 	stats_table_vaddf(table, entry, format, ap);
@@ -425,13 +505,14 @@ static void stats_table_count_addf(struct stats_table *table, size_t value,
 
 static void stats_table_object_count_addf(struct stats_table *table,
 					  struct object_id *oid, size_t value,
-					  const char *format, ...)
+					  size_t concern, const char *format, ...)
 {
 	struct stats_table_entry *entry;
 	va_list ap;
 
 	CALLOC_ARRAY(entry, 1);
 	humanise_count(value, &entry->value, &entry->unit);
+	entry->concern = concern;
 
 	/*
 	 * A NULL OID should not have a table annotation.
@@ -445,6 +526,7 @@ static void stats_table_object_count_addf(struct stats_table *table,
 }
 
 static void stats_table_size_addf(struct stats_table *table, size_t value,
+				  size_t concern,
 				  const char *format, ...)
 {
 	struct stats_table_entry *entry;
@@ -452,6 +534,7 @@ static void stats_table_size_addf(struct stats_table *table, size_t value,
 
 	CALLOC_ARRAY(entry, 1);
 	humanise_bytes(value, &entry->value, &entry->unit, HUMANISE_COMPACT);
+	entry->concern = concern;
 
 	va_start(ap, format);
 	stats_table_vaddf(table, entry, format, ap);
@@ -460,6 +543,7 @@ static void stats_table_size_addf(struct stats_table *table, size_t value,
 
 static void stats_table_object_size_addf(struct stats_table *table,
 					 struct object_id *oid, size_t value,
+					 size_t concern,
 					 const char *format, ...)
 {
 	struct stats_table_entry *entry;
@@ -467,6 +551,7 @@ static void stats_table_object_size_addf(struct stats_table *table,
 
 	CALLOC_ARRAY(entry, 1);
 	humanise_bytes(value, &entry->value, &entry->unit, HUMANISE_COMPACT);
+	entry->concern = concern;
 
 	/*
 	 * A NULL OID should not have a table annotation.
@@ -490,7 +575,8 @@ static inline size_t get_total_object_values(struct object_values *values)
 }
 
 static void stats_table_setup_structure(struct stats_table *table,
-					struct repo_structure *stats)
+					struct repo_structure *stats,
+					bool show_concern)
 {
 	struct object_stats *objects = &stats->objects;
 	struct ref_stats *refs = &stats->refs;
@@ -501,47 +587,113 @@ static void stats_table_setup_structure(struct stats_table *table,
 
 	ref_total = get_total_reference_count(refs);
 	stats_table_addf(table, "* %s", _("References"));
-	stats_table_count_addf(table, ref_total, "  * %s", _("Count"));
-	stats_table_count_addf(table, refs->branches, "    * %s", _("Branches"));
-	stats_table_count_addf(table, refs->tags, "    * %s", _("Tags"));
-	stats_table_count_addf(table, refs->remotes, "    * %s", _("Remotes"));
-	stats_table_count_addf(table, refs->others, "    * %s", _("Others"));
+	stats_table_count_addf(table, ref_total, CONCERN_STAT_VALUE_NONE,
+			       "  * %s", _("Count"));
+	stats_table_count_addf(table, refs->branches, CONCERN_STAT_VALUE_NONE,
+			       "    * %s", _("Branches"));
+	stats_table_count_addf(table, refs->tags, CONCERN_STAT_VALUE_NONE,
+			       "    * %s", _("Tags"));
+	stats_table_count_addf(table, refs->remotes, CONCERN_STAT_VALUE_NONE,
+			       "    * %s", _("Remotes"));
+	stats_table_count_addf(table, refs->others, CONCERN_STAT_VALUE_NONE,
+			       "    * %s", _("Others"));
 
 	object_count_total = get_total_object_values(&objects->type_counts);
 	stats_table_addf(table, "");
 	stats_table_addf(table, "* %s", _("Reachable objects"));
-	stats_table_count_addf(table, object_count_total, "  * %s", _("Count"));
+	stats_table_count_addf(table, object_count_total, CONCERN_STAT_VALUE_NONE,
+			       "  * %s", _("Count"));
 	stats_table_count_addf(table, objects->type_counts.commits,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_COMMIT_COUNT,
+				       objects->type_counts.commits,
+				       concern_thresholds,
+				       show_concern),
 			       "    * %s", _("Commits"));
 	stats_table_count_addf(table, objects->type_counts.trees,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TREE_COUNT,
+				       objects->type_counts.trees,
+				       concern_thresholds,
+				       show_concern),
 			       "    * %s", _("Trees"));
 	stats_table_count_addf(table, objects->type_counts.blobs,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_BLOB_COUNT,
+				       objects->type_counts.blobs,
+				       concern_thresholds,
+				       show_concern),
 			       "    * %s", _("Blobs"));
 	stats_table_count_addf(table, objects->type_counts.tags,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TAG_COUNT,
+				       objects->type_counts.tags,
+				       concern_thresholds,
+				       show_concern),
 			       "    * %s", _("Tags"));
 
 	inflated_object_total = get_total_object_values(&objects->inflated_sizes);
-	stats_table_size_addf(table, inflated_object_total,
+	stats_table_size_addf(table, inflated_object_total, CONCERN_STAT_VALUE_NONE,
 			      "  * %s", _("Inflated size"));
 	stats_table_size_addf(table, objects->inflated_sizes.commits,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_COMMIT_INFLATED_SIZE,
+				      objects->inflated_sizes.commits,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Commits"));
 	stats_table_size_addf(table, objects->inflated_sizes.trees,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_TREE_INFLATED_SIZE,
+				      objects->inflated_sizes.trees,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Trees"));
 	stats_table_size_addf(table, objects->inflated_sizes.blobs,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_BLOB_INFLATED_SIZE,
+				      objects->inflated_sizes.blobs,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Blobs"));
 	stats_table_size_addf(table, objects->inflated_sizes.tags,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_TAG_INFLATED_SIZE,
+				      objects->inflated_sizes.tags,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Tags"));
 
 	disk_object_total = get_total_object_values(&objects->disk_sizes);
-	stats_table_size_addf(table, disk_object_total,
+	stats_table_size_addf(table, disk_object_total, CONCERN_STAT_VALUE_NONE,
 			      "  * %s", _("Disk size"));
 	stats_table_size_addf(table, objects->disk_sizes.commits,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_COMMIT_SIZE,
+				      objects->disk_sizes.commits,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Commits"));
 	stats_table_size_addf(table, objects->disk_sizes.trees,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_TREE_SIZE,
+				      objects->disk_sizes.trees,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Trees"));
 	stats_table_size_addf(table, objects->disk_sizes.blobs,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_BLOB_SIZE,
+				      objects->disk_sizes.blobs,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Blobs"));
 	stats_table_size_addf(table, objects->disk_sizes.tags,
+			      repo_structure_concern_level(
+				      CONCERN_STAT_TAG_SIZE,
+				      objects->disk_sizes.tags,
+				      concern_thresholds,
+				      show_concern),
 			      "    * %s", _("Tags"));
 
 	stats_table_addf(table, "");
@@ -550,35 +702,58 @@ static void stats_table_setup_structure(struct stats_table *table,
 	stats_table_object_size_addf(table,
 				     &objects->largest.commit_size.oid,
 				     objects->largest.commit_size.value,
+				     repo_structure_concern_level(
+					     CONCERN_STAT_COMMIT_LARGEST,
+					     objects->largest.commit_size.value,
+					     concern_thresholds,
+					     show_concern),
 				     "    * %s", _("Maximum size"));
 	stats_table_object_count_addf(table,
 				      &objects->largest.parent_count.oid,
 				      objects->largest.parent_count.value,
+				      CONCERN_STAT_VALUE_NONE,
 				      "    * %s", _("Maximum parents"));
 	stats_table_addf(table, "  * %s", _("Trees"));
 	stats_table_object_size_addf(table,
 				     &objects->largest.tree_size.oid,
 				     objects->largest.tree_size.value,
+				     repo_structure_concern_level(
+					     CONCERN_STAT_TREE_LARGEST,
+					     objects->largest.tree_size.value,
+					     concern_thresholds,
+					     show_concern),
 				     "    * %s", _("Maximum size"));
 	stats_table_object_count_addf(table,
 				      &objects->largest.tree_entries.oid,
 				      objects->largest.tree_entries.value,
+				      CONCERN_STAT_VALUE_NONE,
 				      "    * %s", _("Maximum entries"));
 	stats_table_addf(table, "  * %s", _("Blobs"));
 	stats_table_object_size_addf(table,
 				     &objects->largest.blob_size.oid,
 				     objects->largest.blob_size.value,
+				     repo_structure_concern_level(
+					     CONCERN_STAT_BLOB_LARGEST,
+					     objects->largest.blob_size.value,
+					     concern_thresholds,
+					     show_concern),
 				     "    * %s", _("Maximum size"));
 	stats_table_addf(table, "  * %s", _("Tags"));
 	stats_table_object_size_addf(table,
 				     &objects->largest.tag_size.oid,
 				     objects->largest.tag_size.value,
+				     repo_structure_concern_level(
+					     CONCERN_STAT_TAG_LARGEST,
+					     objects->largest.tag_size.value,
+					     concern_thresholds,
+					     show_concern),
 				     "    * %s", _("Maximum size"));
 }
 
 #define INDEX_WIDTH 4
 
-static void stats_table_print_structure(const struct stats_table *table)
+static void stats_table_print_structure(const struct stats_table *table,
+					bool show_concern)
 {
 	const char *name_col_title = _("Repository structure");
 	const char *value_col_title = _("Value");
@@ -587,13 +762,18 @@ static void stats_table_print_structure(const struct stats_table *table)
 	int name_col_width = table->name_col_width;
 	int value_col_width = table->value_col_width;
 	int unit_col_width = table->unit_col_width;
+	const char *concern_col_title = _("Concern");
+	size_t concern_col_width = utf8_strwidth(concern_col_title);
 	struct string_list_item *item;
 	struct strbuf buf = STRBUF_INIT;
+	struct strbuf concern_str = STRBUF_INIT;
 
 	if (title_name_width > name_col_width)
 		name_col_width = title_name_width;
 	if (title_value_width > value_col_width + unit_col_width + 1)
 		value_col_width = title_value_width - unit_col_width;
+	if (table->max_concern_value > concern_col_width)
+		concern_col_width = table->max_concern_value;
 
 	strbuf_addstr(&buf, "| ");
 	strbuf_utf8_align(&buf, ALIGN_LEFT, name_col_width + INDEX_WIDTH,
@@ -602,6 +782,12 @@ static void stats_table_print_structure(const struct stats_table *table)
 	strbuf_utf8_align(&buf, ALIGN_LEFT,
 			  value_col_width + unit_col_width + 1, value_col_title);
 	strbuf_addstr(&buf, " |");
+	if (show_concern) {
+		strbuf_addch(&buf, ' ');
+		strbuf_utf8_align(&buf, ALIGN_LEFT, concern_col_width,
+				  concern_col_title);
+		strbuf_addstr(&buf, " |");
+	}
 	printf("%s\n", buf.buf);
 
 	printf("| ");
@@ -610,17 +796,27 @@ static void stats_table_print_structure(const struct stats_table *table)
 	printf(" | ");
 	for (int i = 0; i < value_col_width + unit_col_width + 1; i++)
 		putchar('-');
-	printf(" |\n");
+	printf(" |");
+	if (show_concern) {
+		putchar(' ');
+		for (size_t i = 0; i < concern_col_width; i++)
+			putchar('-');
+		printf(" |");
+	}
+	putchar('\n');
 
 	for_each_string_list_item(item, &table->rows) {
 		struct stats_table_entry *entry = item->util;
 		const char *value = "";
 		const char *unit = "";
+		strbuf_reset(&concern_str);
 
 		if (entry) {
 			value = entry->value;
 			if (entry->unit)
 				unit = entry->unit;
+			if (entry->concern > 0)
+				strbuf_addchars(&concern_str, '*', entry->concern);
 		}
 
 		strbuf_reset(&buf);
@@ -638,6 +834,12 @@ static void stats_table_print_structure(const struct stats_table *table)
 		strbuf_addch(&buf, ' ');
 		strbuf_utf8_align(&buf, ALIGN_LEFT, unit_col_width, unit);
 		strbuf_addstr(&buf, " |");
+		if (show_concern) {
+			strbuf_addch(&buf, ' ');
+			strbuf_utf8_align(&buf, ALIGN_LEFT, concern_col_width,
+					  concern_str.buf);
+			strbuf_addstr(&buf, " |");
+		}
 		printf("%s\n", buf.buf);
 	}
 
@@ -647,6 +849,7 @@ static void stats_table_print_structure(const struct stats_table *table)
 			printf("%s\n", item->string);
 	}
 
+	strbuf_release(&concern_str);
 	strbuf_release(&buf);
 }
 
@@ -681,7 +884,8 @@ static void print_object_data(const char *key, char key_delim,
 }
 
 static void structure_keyvalue_print(struct repo_structure *stats,
-				     char key_delim, char value_delim)
+				     char key_delim, char value_delim,
+				     bool show_concern)
 {
 	print_keyvalue("references.branches.count", key_delim,
 		       stats->refs.branches, value_delim);
@@ -694,39 +898,167 @@ static void structure_keyvalue_print(struct repo_structure *stats,
 
 	print_keyvalue("objects.commits.count", key_delim,
 		       stats->objects.type_counts.commits, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.commits.count.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_COMMIT_COUNT,
+				       stats->objects.type_counts.commits,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.trees.count", key_delim,
 		       stats->objects.type_counts.trees, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.trees.count.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TREE_COUNT,
+				       stats->objects.type_counts.trees,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.blobs.count", key_delim,
 		       stats->objects.type_counts.blobs, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.blobs.count.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_BLOB_COUNT,
+				       stats->objects.type_counts.blobs,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.tags.count", key_delim,
 		       stats->objects.type_counts.tags, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.tags.count.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TAG_COUNT,
+				       stats->objects.type_counts.tags,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 
 	print_keyvalue("objects.commits.inflated_size", key_delim,
 		       stats->objects.inflated_sizes.commits, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.commits.inflated_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_COMMIT_INFLATED_SIZE,
+				       stats->objects.inflated_sizes.commits,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.trees.inflated_size", key_delim,
 		       stats->objects.inflated_sizes.trees, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.trees.inflated_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TREE_INFLATED_SIZE,
+				       stats->objects.inflated_sizes.trees,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.blobs.inflated_size", key_delim,
 		       stats->objects.inflated_sizes.blobs, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.blobs.inflated_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_BLOB_INFLATED_SIZE,
+				       stats->objects.inflated_sizes.blobs,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.tags.inflated_size", key_delim,
 		       stats->objects.inflated_sizes.tags, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.tags.inflated_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TAG_INFLATED_SIZE,
+				       stats->objects.inflated_sizes.tags,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 
 	print_keyvalue("objects.commits.disk_size", key_delim,
 		       stats->objects.disk_sizes.commits, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.commits.disk_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_COMMIT_SIZE,
+				       stats->objects.disk_sizes.commits,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.trees.disk_size", key_delim,
 		       stats->objects.disk_sizes.trees, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.trees.disk_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TREE_SIZE,
+				       stats->objects.disk_sizes.trees,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.blobs.disk_size", key_delim,
 		       stats->objects.disk_sizes.blobs, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.blobs.disk_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_BLOB_SIZE,
+				       stats->objects.disk_sizes.blobs,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_keyvalue("objects.tags.disk_size", key_delim,
 		       stats->objects.disk_sizes.tags, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.tags.disk_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TAG_SIZE,
+				       stats->objects.disk_sizes.tags,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 
 	print_object_data("objects.commits.max_size", key_delim,
 			  &stats->objects.largest.commit_size, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.commits.max_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_COMMIT_LARGEST,
+				       stats->objects.largest.commit_size.value,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_object_data("objects.trees.max_size", key_delim,
 			  &stats->objects.largest.tree_size, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.trees.max_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TREE_LARGEST,
+				       stats->objects.largest.tree_size.value,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_object_data("objects.blobs.max_size", key_delim,
 			  &stats->objects.largest.blob_size, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.blobs.max_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_BLOB_LARGEST,
+				       stats->objects.largest.blob_size.value,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 	print_object_data("objects.tags.max_size", key_delim,
 			  &stats->objects.largest.tag_size, value_delim);
+	if (show_concern)
+		print_keyvalue("objects.tags.max_size.concern_level", key_delim,
+			       repo_structure_concern_level(
+				       CONCERN_STAT_TAG_LARGEST,
+				       stats->objects.largest.tag_size.value,
+				       concern_thresholds,
+				       show_concern),
+			       value_delim);
 
 	print_object_data("objects.commits.max_parents", key_delim,
 			  &stats->objects.largest.parent_count, value_delim);
@@ -935,6 +1267,7 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 	struct repo_structure stats = { 0 };
 	struct rev_info revs;
 	int show_progress = -1;
+	int show_concern = 0;
 	struct option options[] = {
 		OPT_CALLBACK_F(0, "format", &format, N_("format"),
 			       N_("output format"),
@@ -944,6 +1277,7 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 			       PARSE_OPT_NONEG | PARSE_OPT_NOARG,
 			       parse_format_cb),
 		OPT_BOOL(0, "progress", &show_progress, N_("show progress")),
+		OPT_BOOL(0, "concern", &show_concern, N_("show level of concern")),
 		OPT_END()
 	};
 
@@ -961,14 +1295,14 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 
 	switch (format) {
 	case FORMAT_TABLE:
-		stats_table_setup_structure(&table, &stats);
-		stats_table_print_structure(&table);
+		stats_table_setup_structure(&table, &stats, show_concern);
+		stats_table_print_structure(&table, show_concern);
 		break;
 	case FORMAT_NEWLINE_TERMINATED:
-		structure_keyvalue_print(&stats, '=', '\n');
+		structure_keyvalue_print(&stats, '=', '\n', show_concern);
 		break;
 	case FORMAT_NUL_TERMINATED:
-		structure_keyvalue_print(&stats, '\n', '\0');
+		structure_keyvalue_print(&stats, '\n', '\0', show_concern);
 		break;
 	default:
 		BUG("invalid output format");

-- 
2.53.0

