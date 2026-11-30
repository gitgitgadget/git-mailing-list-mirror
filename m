Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067411;
	b=GfCANq4uQchNJadAlY8EruWRy+JNj51arXJQR38jSQUh+ebXTtYIf3lqoPH2lanhZ36T
	 nX9OlbVAtC4XrE6UBdxocY1vMn98l624uEaGjs/B5zjou066SPYDvMsXd2TVBObJ/MWnH
	 cTHj0kBfQ6QZg/RE55NlbGmQa5viZOUhEGEVCFlIIWKMN8uTm5ppb/yQF8saZ5dpNWYwI
	 Sepgh81SmTRHZxoFyhWO+3sEvuyuhU1/BmnAxCiJ785yL0zURe5PMuXj57e1JTC4V1Kyj
	 PwjK09T5JJDqc6kC9eTgmzqMCsV9xaH2yIOUkDv+yBkan5ZUob0L/59BeH8Az/ShT7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067411;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h5vdwbrSNbNKVI7xzvk6WQKpf3GGSm7gWfBh8drcm8I=;
	b=sr3rUXMdvYvSoBxqPr/07Ji/jE1SZu8zh4eo+uti2Ojzh1VbrreHv5888G/bcnyOnnkt
	 Ps8fYOkT5yFh+d+i5SiB6wg54J5/KyK+Yr+jvyzyiPJ9DK+3DVpy3rWZPZRBHa2v1XGUR
	 9iqxepwd8QjKuUtjLJomBO4oLRJiKMShT7S/c98Yl/EEmgFG07+I6+JhP+KCNuhRKF2gX
	 RwoZ1dROtf3rjTlED/0vRg59RFwR86H76iRLTtSgI3y9GwS7Mko9WPazsxgrHxjp6Pgae
	 bZG0YxTTQNswdf3nRAVcEZdBk6qn9lfneDBNFSC9NGkK6nJissYjx1fa+ksRxEDab5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=Tc8QK8iY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BJIA8DCv;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82541606A327
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 19:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82541606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=Tc8QK8iY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BJIA8DCv
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6595114008EC
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:36:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 30 Nov 2026 14:36:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796067409;
	 x=1796153809; bh=h5vdwbrSNbNKVI7xzvk6WQKpf3GGSm7gWfBh8drcm8I=; b=
	Tc8QK8iYtGW1D1YL5V7ufhI8bC/i+J6bsbnb6+HyTU+gPIhW4IA153qnfv7DGMrN
	hDlKXNZNMY789zBzA0dY0vkU461I36hBHYNnoLuR2K33lsFAOB+DvLdKj0Q4QcMj
	tPsp5IrAHlGwKzTdCR18Mm9bYnGsbgUG3S7NR21YRU9/vIXoR3yiK/nm1S7KMZqr
	AYnm4oHHwKmenOsmLy9GAp+eBoJc7zKgIvCx41Xe8ysF6Zc6QOoeaA/Tp/PWE2p7
	LDZ3x4S3ueG+jsk2CSNyUSS/32IsFQXiKrhqT85dqx2yIpC9YctnOoXFhNvoIzPS
	Qdcs3h9ZOl4RbIvAilQwFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796067409; x=
	1796153809; bh=h5vdwbrSNbNKVI7xzvk6WQKpf3GGSm7gWfBh8drcm8I=; b=B
	JIA8DCv0OYpxVFYJiqPsxckVC1KWjJQLXbX5Gyj8afKK+pboSh+TsKTnrl18X8hn
	zR3d1WQi2lHJlPJiXon0klcLNK4ZqU2NcVKjfsconaHlUfqpXd9l/AzEL3ZkIKZg
	TQuYOvo+NcE5t7b84LPQtLPA5iCPkeL1eT0XnONG/BlBmb7yLOceanUW7ymSTtKX
	86DfAu6jX/sfygcRfZZGL+SAdEOH8/tzvcTg5pY2b/zq1oicZpgzUcnMj1OVcgP1
	p8U+ctx7eRR2kr4j233cTCA8VsST/dfcegW5DIUALsed+GgsNcxtbj9bDBWSS7g/
	Wyf9xispmsVAjSBbJrhQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796067409; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ANhA+P7pW4fMZ+eDj0w3OfP91YkXDgtNlZXT2/+fi6wmtcR
	Ng//TxazMy6nul7bADvab+M1b6vnX52TxLb1W7lamP0Z8WyByytORtKlL/gwRIUb
	OrUZmF6uC7nHgdhxpUrNMiC4OoRQio5Erity2rmprEzOtwIt/zt0cXXO7EmTzrlk
	gkvBiCLjCfVX02jpTUM4JNzJyrGQ0uXR1yIqpvqiz/co69UJlWrSz3rJjD4U94s2
	NsMB/5jlbC2sq9wNMr4yyr8yxDwpi+E8hOXrgUrERQpLLhCvMn9y9llNb0154JGi
	7GpYfrt2e7u9GQ2wy+lBu1kABnKR5VCak50HVhA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vYXmuSaGHIKdFOgglqJNph7bjMP6iYbkOSAYEIcNm5Y=:Qpl1Nu2G071t57kR4sgw42lytrsHf9dRRy+1VTJ0B0I=;
X-ME-Sender: <xms:UdANayPzSNZmvu1B3xybcBTYYhcUv2Tpwa8TMS1w0kuWPXy0F2zMbg>
    <xme:UdANa2-XWB7lRPpP0zqvsXQmD5uEqfA9eoAVHIgHeN-9KjMUijfMISyQ-TJ9Q0ZO-
    dSQ4G6XigZISnpsw4tAPB_bVgV_AsKP3DWwzjtAEU20346aP7s47-p8>
X-ME-Received: <xmr:UdANa24qY5QP21hdm3FBbpmOi_X-e9v_ouuxUxbGpSR00Fgrvy8Ztzlvihwbrg_M-vXMHEsvgDpZvz0vRpnB8LnWuwI>
X-ME-Proxy-Cause: dmFkZTFok0qwfg98F+Swi6A6I4Q2yqCxgRG7dbIFJxKylCoTWoF3jKiytYipNZw4slDLA7
    GBzYMlUYtNvi9zR6sRuEKYaQuRE4qjPiyPAQ3scX1EUvcYrCMyEwqLvintG/u6lF36ukun
    SOPqIEbfV4uxssoZhXK8JxD9oiO3idPk305tp1Yu2bdUYVp83LgMxeSupy4nm0+I4jHmzB
    ddtceHY8sPOba0ApoIR3RgBqfxQNYKFE1cC+7Yec6XBcgDGtlXqzZ5RA/tg5I0ohlCQ2Mt
    eVoGnJ9cM1EODMghUcoC5yiEA7OKYsXx+D7gLm4FrjjKmq73Sai7GUKKQxBUFot5sgNCWv
    CyoQCe6Md3BBWR7TsdqsQ0UuR1ivj23fTdD5xIEX7pxD4FDEO6ofFLM5OknfBImuv/OOmd
    OM/heLLb8Pm/GbyzsGnh/RFNX4+wA8uggTyOquCIBNxO8RxfVxxzRXzZYDBa4AQ6WiROfk
    mx0noO1q1s3/r1vuvDKO6xIJrKGZ00vQY3GgomvDcdCPVKtmYqHv+R9nkKsdjZm6/5LJe8
    npCFLh2hPKT7UEqeA/AvVDSGpwSdg6tKPJ5TJT3gvE0EZ8bwmIvDf1nVbYxJkuDVye7kow
    Y8dWwanxsHlRsXYFxbi2Mj7ge9IgGY0yqGh5xY8Ir6QLJrFF5lIoEIkX7iAw
X-ME-Proxy: <xmx:UdANa90tmu94ZAY56XuJFIMhNKMflZvTJk5ZdNydHkvC7F1aXXGxdQ>
    <xmx:UdANa9CSXGFzka1f1jwmxztoN6Zmcii_t6r_vg9p56RxmcIaDrPVwQ>
    <xmx:UdANa_1NqfXcwEOetrmiOzw_0KIzo4BZQIJ4Rz6ArZouZxZoehiv8Q>
    <xmx:UdANa3s1-NulCY2XXn60lmoAgeTtec_6th213mdX2GkrmEyBtvf8BQ>
    <xmx:UdANa9lOfQlF30OucEZQSfjM9Dzpuf0pi5u_XeEmYcGPgvKrJBngO3gu>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 14:36:49 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Date: Mon, 30 Nov 2026 14:36:41 -0500
Subject: [PATCH v6 2/2] repo: make concern thresholds configurable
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
Message-Id: <20261130-b4-repo-structure-concern-v6-2-9dbf22779c0b@fastmail.com>
References: <20261130-b4-repo-structure-concern-v6-0-9dbf22779c0b@fastmail.com>
In-Reply-To: <20261130-b4-repo-structure-concern-v6-0-9dbf22779c0b@fastmail.com>
To: git@vger.kernel.org
Cc: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=16027;
 i=markchucarroll@fastmail.com; h=from:subject:message-id;
 bh=Qpl1Nu2G071t57kR4sgw42lytrsHf9dRRy+1VTJ0B0I=;
 b=owGbwMvMwCUWOPFJle/8tn2Mp9WSGLJ5L/h//ZKTrR4k0scfqblu/rHnU50uzeLYf5fxnt+xY
 OnNn8r9O0pZGMS4GGTFFFn+/xNofMXyQMIv6N0nmDmsTCBDGLg4BWAiy04xMmzMVFypLT/N2b3z
 W1W93DKeN2FiB4Re9t5+WK/2Loz7wWyGv3IedyJ2lm472ubVUGVbWvB82wSrtm9f1U3ao2V2ebM
 GswAA
X-Developer-Key: i=markchucarroll@fastmail.com; a=openpgp;
 fpr=FFFE1081EA04E0184E52EEF25191E47A4D9F86BE

The concern reporting mechanism so far provides a
measure of concern based on heuristic values estimated
by analyzing a collection of (hopefully) representative
repositories. But for different projects/usecases, the
thresholds at which a value becomes concerning may vary.

Provide a mechanism using git config to allow users to
configure per-repo concern levels for "git repo structure"
concern reporting.

Signed-off-by: Mark C. Chu-Carroll <markchucarroll@fastmail.com>
---
 Documentation/config.adoc      |   2 +
 Documentation/config/repo.adoc |  65 +++++++++++++++++
 Documentation/git-repo.adoc    |  10 +++
 builtin/repo.c                 |  79 +++++++++++++++++++-
 t/t1901-repo-structure.sh      | 161 +++++++++++++++++++++++++++++++++++++++++
 5 files changed, 316 insertions(+), 1 deletion(-)

diff --git a/Documentation/config.adoc b/Documentation/config.adoc
index f67dcd2f8e..2652cafa41 100644
--- a/Documentation/config.adoc
+++ b/Documentation/config.adoc
@@ -570,6 +570,8 @@ include::config/repack.adoc[]
 
 include::config/replay.adoc[]
 
+include::config/repo.adoc[]
+
 include::config/rerere.adoc[]
 
 include::config/revert.adoc[]
diff --git a/Documentation/config/repo.adoc b/Documentation/config/repo.adoc
new file mode 100644
index 0000000000..dd38a59561
--- /dev/null
+++ b/Documentation/config/repo.adoc
@@ -0,0 +1,65 @@
+`repo.concern.commit-count`::
+	Sets the value of the concern threshold for commit count.
+
+`repo.concern.tree-count`::
+	Sets the value of the concern threshold for tree count.
+
+`repo.concern.blob-count`::
+	Sets the value of the concern threshold for blob count.
+
+`repo.concern.tag-count`::
+	Sets the value of the concern threshold for tag count.
+
+`repo.concern.commit-size`::
+	Sets the value of the concern threshold for total commit size.
+
+`repo.concern.tree-size`::
+	Sets the value of the concern threshold for total tree size.
+
+`repo.concern.blob-size`::
+	Sets the value of the concern threshold for total blob size.
+
+`repo.concern.tag-size`::
+	Sets the value of the concern threshold for total tag size.
+
+`repo.concern.commit-inflated-size`::
+	Sets the value of the concern threshold for total size
+	of all inflated commits.
+
+`repo.concern.tree-inflated-size`::
+	Sets the value of the concern threshold for total size of
+	all inflated trees.
+
+`repo.concern.blob-inflated-size`::
+	Sets the value of the concern threshold for total size of
+	all inflated blobs.
+
+`repo.concern.tag-inflated-size`::
+	Sets the value of the concern threshold for the total size
+	of all inflated tags.
+
+`repo.concern.commit-largest`::
+	Sets the value of the concern threshold for the size of the largest
+	commit.
+
+`repo.concern.tree-largest`::
+	Sets the value of the concern threshold for the size of the
+	largest tree.
+
+`repo.concern.blob-largest`::
+	Sets the value of the concern threshold for the size of the
+	largest blob.
+
+`repo.concern.tag-largest`::
+	Sets the value of the concern threshold for the size of the
+	largest tag.
+
+Thresholds are actually computed using log values. But for human convenience,
+they're set as integer values. If the integer value supplied isn't a power of
+two, the actual value will be rounded to the nearest power of two. For example,
+if the value in the configuration setting is 80,000, the actual threshold will
+be set to 65536; if instead, the value from the configuration was set to
+100,000, the threshold will be set to 131,072.
+
+Setting a threshold to 0 disables concern reporting for the corresponding
+statistic.
diff --git a/Documentation/git-repo.adoc b/Documentation/git-repo.adoc
index dd756309cd..7ada6a5c72 100644
--- a/Documentation/git-repo.adoc
+++ b/Documentation/git-repo.adoc
@@ -100,6 +100,8 @@ The level of concern for each statistic is computed using the log_2 of the
 statistic value. The value is considered concerning if it exceeds a heuristically
 chosen threshold value; the degree of concern is the difference between the
 log_2 of the value, and the log_2 of the corresponding threshold.
++
+The threshold values are configurable; see the CONFIGURATION section below.
 
 INFO KEYS
 ---------
@@ -153,6 +155,14 @@ using the `nul` format:
 git repo info --format=nul layout.bare layout.shallow
 ------------
 
+CONFIGURATION
+-------------
+
+include::includes/cmd-config-section-all.adoc[]
+
+:git-repo: 1
+include::config/repo.adoc[]
+
 SEE ALSO
 --------
 linkgit:git-rev-parse[1]
diff --git a/builtin/repo.c b/builtin/repo.c
index 699be6a3de..5f1d389c1d 100644
--- a/builtin/repo.c
+++ b/builtin/repo.c
@@ -2,6 +2,7 @@
 
 #include "builtin.h"
 #include "commit.h"
+#include "config.h"
 #include "environment.h"
 #include "hash.h"
 #include "hex.h"
@@ -29,6 +30,8 @@
 #define REPO_STRUCTURE_USAGE \
 	"git repo structure [--format=(table|lines|nul) | -z] [--[no-]concern]"
 
+static const char *rs_concern_prefix = "repo.concern.";
+
 static const char *const repo_usage[] = {
 	REPO_INFO_USAGE,
 	REPO_STRUCTURE_USAGE,
@@ -403,6 +406,25 @@ static size_t concern_thresholds[CONCERN_STAT_NR] = {
 	[CONCERN_STAT_TAG_INFLATED_SIZE] = 25,
 };
 
+static const char *concern_stat_names[CONCERN_STAT_NR] = {
+	[CONCERN_STAT_COMMIT_COUNT] = "commit-count",
+	[CONCERN_STAT_TREE_COUNT] = "tree-count",
+	[CONCERN_STAT_BLOB_COUNT] = "blob-count",
+	[CONCERN_STAT_TAG_COUNT] = "tag-count",
+	[CONCERN_STAT_COMMIT_SIZE] = "commit-size",
+	[CONCERN_STAT_TREE_SIZE] = "tree-size",
+	[CONCERN_STAT_BLOB_SIZE] = "blob-size",
+	[CONCERN_STAT_TAG_SIZE] = "tag-size",
+	[CONCERN_STAT_COMMIT_LARGEST] = "commit-largest",
+	[CONCERN_STAT_TREE_LARGEST] = "tree-largest",
+	[CONCERN_STAT_BLOB_LARGEST] = "blob-largest",
+	[CONCERN_STAT_TAG_LARGEST] = "tag-largest",
+	[CONCERN_STAT_COMMIT_INFLATED_SIZE] = "commit-inflated-size",
+	[CONCERN_STAT_TREE_INFLATED_SIZE] = "tree-inflated-size",
+	[CONCERN_STAT_BLOB_INFLATED_SIZE] = "blob-inflated-size",
+	[CONCERN_STAT_TAG_INFLATED_SIZE] = "tag-inflated-size",
+};
+
 static size_t repo_structure_concern_level(enum concern_stat stat,
 					   size_t value,
 					   const size_t *thresholds,
@@ -419,6 +441,57 @@ static size_t repo_structure_concern_level(enum concern_stat stat,
 	return 0;
 }
 
+/*
+ * To make configuring thresholds as intuitive as possible, we set the
+ * internal threshold value to the _nearest_ power of two to the value
+ * the user specified. So if they set a threshold to 500, we should use
+ * a log value of 9, but log2u would return 8.
+ */
+static size_t nearest_log2_value(size_t v)
+{
+	size_t logval, power_of_two_floor, mid;
+
+	if (!v)
+		return 0;
+	logval = log2u(v);
+	power_of_two_floor = (size_t)1 << logval;
+	mid = power_of_two_floor + power_of_two_floor / 2;
+	return v <= mid ? logval : logval + 1;
+}
+
+/*
+ * Concern thresholds aren't universal. We try to set reasonable default
+ * values, but projects may want to set these thresholds differently. To
+ * support that, they can set the thresholds for their project in the
+ * project's git config, in the section "repo.concern".
+ *
+ * A configured threshold of 0 disables concern reporting for that stat.
+ */
+static int config_concern_thresholds(const char *var, const char *value,
+				     const struct config_context *ctx,
+				     void *cb)
+{
+	size_t *thresholds = cb;
+	const char *name;
+
+	if (!skip_prefix(var, rs_concern_prefix, &name))
+		return 0;
+
+	for (size_t i = 0; i < CONCERN_STAT_NR; i++) {
+		size_t threshold;
+
+		if (strcmp(concern_stat_names[i], name))
+			continue;
+
+		threshold = git_config_size_t(var, value, ctx->kvi);
+		thresholds[i] = threshold ? nearest_log2_value(threshold) : SIZE_MAX;
+		return 0;
+	}
+
+	warning(_("invalid concern threshold name: '%s'"), name);
+	return 0;
+}
+
 /*
  * Holds column data that gets stored for each row.
  */
@@ -486,7 +559,7 @@ static void stats_table_addf(struct stats_table *table, const char *format, ...)
  * Define a symbol for 'no concern value for this stat'; this will
  * make the code below easier to read.
  */
-#define CONCERN_STAT_VALUE_NONE 0
+static const size_t CONCERN_STAT_VALUE_NONE = 0;
 
 static void stats_table_count_addf(struct stats_table *table, size_t value,
 				   size_t concern, const char *format, ...)
@@ -1287,6 +1360,10 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 
 	repo_init_revisions(repo, &revs, prefix);
 
+	if (show_concern)
+		repo_config(repo, config_concern_thresholds,
+			    concern_thresholds);
+
 	if (show_progress < 0)
 		show_progress = isatty(2);
 
diff --git a/t/t1901-repo-structure.sh b/t/t1901-repo-structure.sh
index 02cc2b594a..bc440fa1db 100755
--- a/t/t1901-repo-structure.sh
+++ b/t/t1901-repo-structure.sh
@@ -144,6 +144,88 @@ test_expect_success SHA1 'repository with references and objects' '
 	)
 '
 
+test_expect_success SHA1 'concern flagging' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		# differences between zlib and zlib-ng can cause this
+		# test to fail; so we just turn it off.
+		git config core.compression 0 &&
+		# configure thresholds to get concern indications
+		git config repo.concern.commit-count 120 &&
+		git config repo.concern.commit-size 16384 &&
+		git config repo.concern.tree-size 1024 &&
+		git config repo.concern.blob-size 256 &&
+		git config repo.concern.blob-inflated-size 1024 &&
+		git config repo.concern.tag-size 4 &&
+		git config repo.concern.commit-largest 16 &&
+		git config repo.concern.blob-largest 4 &&
+		test_commit_bulk 1005 &&
+		git tag -a foo -m bar &&
+		oid="$(git rev-parse HEAD)" &&
+		git update-ref refs/remotes/origin/foo "$oid" &&
+
+		# Also creates a commit, tree, and blob.
+		git notes add -m foo &&
+
+		# The tags disk size is handled specially due to the
+		# git-rev-list(1) --disk-usage=human option printing the full
+		# "byte/bytes" unit string instead of just "B".
+		cat >expect <<-EOF &&
+		| Repository structure      | Value      | Concern  |
+		| ------------------------- | ---------- | -------- |
+		| * References              |            |          |
+		|   * Count                 |      4     |          |
+		|     * Branches            |      1     |          |
+		|     * Tags                |      1     |          |
+		|     * Remotes             |      1     |          |
+		|     * Others              |      1     |          |
+		|                           |            |          |
+		| * Reachable objects       |            |          |
+		|   * Count                 |   3.02 k   |          |
+		|     * Commits             |   1.01 k   | **       |
+		|     * Trees               |   1.01 k   |          |
+		|     * Blobs               |   1.01 k   |          |
+		|     * Tags                |      1     |          |
+		|   * Inflated size         |  16.03 MiB |          |
+		|     * Commits             | 217.92 KiB |          |
+		|     * Trees               |  15.81 MiB |          |
+		|     * Blobs               |  11.68 KiB | ***      |
+		|     * Tags                |    132 B   |          |
+		|   * Disk size             | $(object_type_disk_usage all true) |          |
+		|     * Commits             | $(object_type_disk_usage commit true) | ***      |
+		|     * Trees               | $(object_type_disk_usage tree true) | ******** |
+		|     * Blobs               |  $(object_type_disk_usage blob true) | ******   |
+		|     * Tags                |    $(object_type_disk_usage tag) B   | *****    |
+		|                           |            |          |
+		| * Largest objects         |            |          |
+		|   * Commits               |            |          |
+		|     * Maximum size    [1] |    223 B   | ***      |
+		|     * Maximum parents [2] |      1     |          |
+		|   * Trees                 |            |          |
+		|     * Maximum size    [3] |  32.29 KiB |          |
+		|     * Maximum entries [4] |   1.01 k   |          |
+		|   * Blobs                 |            |          |
+		|     * Maximum size    [5] |     13 B   | *        |
+		|   * Tags                  |            |          |
+		|     * Maximum size    [6] |    132 B   |          |
+
+		[1] 0dc91eb18580102a3a216c8bfecedeba2b9f9b9a
+		[2] 0dc91eb18580102a3a216c8bfecedeba2b9f9b9a
+		[3] 60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
+		[4] 60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
+		[5] 97d808e45116bf02103490294d3d46dad7a2ac62
+		[6] 4dae4f5954f5e6feb3577cfb1b181daa3fd3afd2
+		EOF
+
+		git repo structure --concern >actual 2>err &&
+
+		test_cmp expect actual &&
+		test_line_count = 0 err
+	)
+'
+
 test_expect_success SHA1 'lines and nul format' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
@@ -204,6 +286,85 @@ test_expect_success SHA1 'lines and nul format' '
 	)
 '
 
+test_expect_success SHA1 'lines format with concerns' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		# configure thresholds to get concern indications
+		git config core.compression 0 &&
+		git config repo.concern.commit-count 100 &&
+		git config repo.concern.commit-size 16384 &&
+		git config repo.concern.tree-size 1024 &&
+		git config repo.concern.blob-size 256 &&
+		git config repo.concern.blob-inflated-size 1024 &&
+		git config repo.concern.tag-size 4 &&
+		git config repo.concern.commit-largest 16 &&
+		git config repo.concern.blob-largest 4 &&
+		test_commit_bulk 1005 &&
+		git tag -a foo -m bar &&
+		oid="$(git rev-parse HEAD)" &&
+		git update-ref refs/remotes/origin/foo "$oid" &&
+
+		# Also creates a commit, tree, and blob.
+		git notes add -m foo &&
+
+		# The tags disk size is handled specially due to the
+		# git-rev-list(1) --disk-usage=human option printing the full
+		# "byte/bytes" unit string instead of just "B".
+		cat >expect <<-EOF &&
+		objects.commits.count.concern_level=2
+		objects.trees.count.concern_level=0
+		objects.blobs.count.concern_level=0
+		objects.tags.count.concern_level=0
+		objects.commits.inflated_size.concern_level=0
+		objects.trees.inflated_size.concern_level=0
+		objects.blobs.inflated_size.concern_level=3
+		objects.tags.inflated_size.concern_level=0
+		objects.commits.disk_size.concern_level=3
+		objects.trees.disk_size.concern_level=8
+		objects.blobs.disk_size.concern_level=6
+		objects.tags.disk_size.concern_level=5
+		objects.commits.max_size.concern_level=3
+		objects.trees.max_size.concern_level=0
+		objects.blobs.max_size.concern_level=1
+		objects.tags.max_size.concern_level=0
+		EOF
+
+		git repo structure --concern --format=lines >actual 2>err &&
+		test_grep "concern_level" actual >actual-concerns &&
+		test_cmp expect actual-concerns &&
+		test_line_count = 0 err
+	)
+'
+
+test_expect_success 'concern threshold of 0 disables concern' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit_bulk 10 &&
+		git config repo.concern.commit-count 2 &&
+		git repo structure --concern --format=lines >actual 2>err &&
+		test_grep "^objects.commits.count.concern_level=2$" actual &&
+		git config repo.concern.commit-count 0 &&
+		git repo structure --concern --format=lines >actual 2>err &&
+		test_grep "^objects.commits.count.concern_level=0$" actual &&
+		test_line_count = 0 err
+	)
+'
+
+test_expect_success 'unknown concern threshold name warns' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		git config repo.concern.no-such-stat 5 &&
+		git repo structure --concern --format=lines >actual 2>err &&
+		test_grep "invalid concern threshold name: .no-such-stat." err
+	)
+'
+
 test_expect_success 'progress meter option' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&

-- 
2.53.0

