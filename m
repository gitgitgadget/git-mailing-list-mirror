Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639787;
	b=lbdJy/6SUK1GEbIxE90EUTI2qYnYHNwWuK7Pocpkt7GQIrPmjMslSuJgcCZLrzcy9/B9
	 Di1tEMtzHZkCF4d6WUaqbZ3y/2WXQcqUeOb6DkdytOgVFK2XMRETibeFqHtKpclNE+yQq
	 A9YM2LMjZbGphUZLg0w2GzLqfQgx+K27BI9DrB2wzU+o/m/KUiUe151Srz0HBCEmhY6pX
	 HUAcWZNeI7Ebsso2Niyy8csyb/4TbA44asTfYvJJEhaMXOmFuhqKy9/uMz40dMmUliHHX
	 vc43gwxTLj6P5MefuTgEqaCG6IfBSJ0FOvOeu2vJflav+QxYi2gO9K2AFoudmzeK1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639787;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=wp9Qe3WKvRN76uE+mGRcr0PVEOlnM+nctIX+GMY5Fzc=;
	b=h7thczx2OaFlivwDl5lvQN2cOB0KXtE2NQgpLUKO2xOVtDSNR+aAtFKd4WShKszBlU22
	 kWhRSxXxmrEDhuVKbqhR8QtCTBe2t8jkTlazkjf1/hSLmG8lif0e/G/NR+eXBZECZFWbW
	 bpu77xD1fCd9SqrlVpqJQqCChwXaYarPBwNby3O4z6VXJsEtY1b/+PAHe6rc/9oe6KDOM
	 zZ/RXTMlor7SQktbIQ1he18sY2IztCvUkRWR7chr2sAuJ0GVQT4dBGBz02pVzcnH5+UOH
	 0Sb0q1BbFDRWf57PG1rlhoa4zB0FnL0I9mFBEhHgC5I82uowBpi15s4ccBnGldkP1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=QGGpboW+;
	arc=none smtp.remote-ip=91.218.175.234
Received: from mta0.migadu.com (out-234.mta0.migadu.com [91.218.175.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89CD606A337
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89CD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=QGGpboW+
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nPt4xHr5pS/0BnqJOMrjjdtdlzUT790R1H3Cal9HTmA=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796639785; v=1; x=1797244585;
 b=QGGpboW++R8MaHwYMHD1CRMU4KxuDVeOVpZQAj9OgFmD3eyQKZoLXqx0GPdGk4xypWGjoA6e
 xlzQbtRkBYVS4jLY1MzsaePGLxAP1Cm9ZZFrZqtP8cLN31Oy9PTf1ZGgLuYZcBAtUEVfXiEG5PM
 c/fRpCmFxXa04lWlMXsjxoJ4=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id a82c8fc367f8633c;
	Mon, 07 Dec 2026 10:36:24 +0000
X-Mizu-Trace-ID: a82c8fc367f8633c
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Date: Mon, 07 Dec 2026 11:35:56 +0100
Subject: [PATCH v3 2/2] setup: use SHA-256 when experimental features are
 enabled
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
Message-Id: <20261207-toon-init-experimental-sha256-v3-2-7be0a386bf91@iotcl.com>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
In-Reply-To: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
To: git@vger.kernel.org
Cc: "brian m. carlson" <sandals@crustytoothpaste.net>, 
 Patrick Steinhardt <ps@pks.im>, Toon Claes <toon@iotcl.com>
X-Mailer: b4 0.17-dev-63365

In 793b14e1c8 (setup: use "reftable" format when experimental features
are enabled, 2025-07-04), git-init(1) learned to create new repositories
with the reftable backend when "feature.experimental" is enabled, so
that users can test the format that is planned to become the default in
Git 3.0. The SHA-256 object format is also planned to become the default
in Git 3.0, but "feature.experimental" does not affect the object
format, so new repositories still use SHA-1.

Teach "feature.experimental" to also make SHA-256 the default object
format for new repositories. As with the ref storage format, this
default can still be overridden by setting "init.defaultObjectFormat",
setting the GIT_DEFAULT_HASH environment variable, or passing
"--object-format=".

Existing repositories must keep their object format. This change
builds on "setup: fix hash algorithm detection", which makes sure
re-running git-init(1) in an existing repository does not pick up the
configured default hash. Without that fix, enabling
"feature.experimental" and re-initializing a SHA-1 repository writes
"extensions.objectFormat = sha256" to its config, after which the
repository is broken:

    $ git init --object-format=sha1 repo
    $ git -C repo commit --allow-empty -m initial
    $ git config set --global feature.experimental true
    $ git init repo
    $ git -C repo log
    fatal: your current branch appears to be broken

Add a test for this case. Also add a test that cloning a SHA-1
repository with "feature.experimental" enabled results in a SHA-1
clone. The test suite exports GIT_DEFAULT_HASH, which takes precedence
over the config, so no existing clone test covers this. And add a test
that a later "feature.experimental=false" overrides an earlier "true"
for the hash as well.

Signed-off-by: Toon Claes <toon@iotcl.com>
---
 Documentation/config/feature.adoc |  6 +++
 setup.c                           | 14 ++++---
 t/t0001-init.sh                   | 78 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 93 insertions(+), 5 deletions(-)

diff --git a/Documentation/config/feature.adoc b/Documentation/config/feature.adoc
index e258770591..57e24724b4 100644
--- a/Documentation/config/feature.adoc
+++ b/Documentation/config/feature.adoc
@@ -30,6 +30,12 @@ the reftable format for storing references. This new format solves issues with
 case-insensitive filesystems, compresses better and performs significantly
 better with many use cases. Refer to Documentation/technical/reftable.adoc for
 more information on this new storage format.
++
+* `init.defaultObjectFormat=sha256` causes newly initialized repositories to use
+the SHA-256 object format. SHA-256 is planned to become the default hash
+algorithm in Git 3.0. Note that repositories using SHA-256 cannot interoperate
+with SHA-1 repositories, so some forges and third-party tools may not support
+them yet.
 
 feature.manyFiles::
 	Enable config options that optimize for repos with many files in the
diff --git a/setup.c b/setup.c
index 1e33ffcc00..2e9a498fce 100644
--- a/setup.c
+++ b/setup.c
@@ -2885,14 +2885,18 @@ static void repository_format_configure(struct repository_format *repo_fmt,
 	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
 
 	/*
-	 * Enable the reftable format when "feature.experimental" is enabled.
-	 * "init.defaultRefStorageFormat" takes precedence over this setting.
+	 * Enable the reftable format and the SHA-256 object format when
+	 * "feature.experimental" is enabled. "init.defaultRefStorageFormat"
+	 * and "init.defaultObjectFormat" take precedence over this setting.
 	 * This is only applied after all config has been read, so that the
 	 * last value of "feature.experimental" wins.
 	 */
-	if (cfg.experimental &&
-	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
-		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+	if (cfg.experimental) {
+		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
+			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+		if (cfg.hash == GIT_HASH_UNKNOWN)
+			cfg.hash = GIT_HASH_SHA256;
+	}
 
 	/*
 	 * If the user specified a hash algorithm on the command line, then use
diff --git a/t/t0001-init.sh b/t/t0001-init.sh
index 53374059db..1185c12ba2 100755
--- a/t/t0001-init.sh
+++ b/t/t0001-init.sh
@@ -586,6 +586,84 @@ test_expect_success 'init warns about invalid init.defaultObjectFormat' '
 	test_cmp expected actual
 '
 
+test_expect_success 'init with feature.experimental=true uses sha256' '
+	test_when_finished "rm -rf repo" &&
+	test_config_global feature.experimental true &&
+	(
+		sane_unset GIT_DEFAULT_HASH &&
+		git init repo
+	) &&
+	echo sha256 >expect &&
+	git -C repo rev-parse --show-object-format >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'init.defaultObjectFormat overrides feature.experimental=true' '
+	test_when_finished "rm -rf repo" &&
+	test_config_global feature.experimental true &&
+	test_config_global init.defaultObjectFormat sha1 &&
+	(
+		sane_unset GIT_DEFAULT_HASH &&
+		git init repo
+	) &&
+	echo sha1 >expect &&
+	git -C repo rev-parse --show-object-format >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'GIT_DEFAULT_HASH overrides feature.experimental=true' '
+	test_when_finished "rm -rf repo" &&
+	test_config_global feature.experimental true &&
+	GIT_DEFAULT_HASH=sha1 git init repo &&
+	echo sha1 >expect &&
+	git -C repo rev-parse --show-object-format >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'feature.experimental=false overrides earlier feature.experimental=true for hash' '
+	test_when_finished "rm -rf repo" &&
+	test_config_global feature.experimental true &&
+	(
+		sane_unset GIT_DEFAULT_HASH &&
+		git -c feature.experimental=false init repo
+	) &&
+	echo "$GIT_TEST_BUILTIN_HASH" >expect &&
+	git -C repo rev-parse --show-object-format >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 're-init with feature.experimental=true keeps sha1' '
+	test_when_finished "rm -rf repo" &&
+	git init --object-format=sha1 repo &&
+	test_commit -C repo initial &&
+	test_config_global feature.experimental true &&
+	(
+		sane_unset GIT_DEFAULT_HASH &&
+		git init repo
+	) &&
+	echo sha1 >expect &&
+	git -C repo rev-parse --show-object-format >actual &&
+	test_cmp expect actual &&
+	git -C repo fsck
+'
+
+test_expect_success 'clone of sha1 repository with feature.experimental=true' '
+	test_when_finished "rm -rf src dst" &&
+	git init --object-format=sha1 src &&
+	test_commit -C src initial &&
+	test_config_global feature.experimental true &&
+	(
+		sane_unset GIT_DEFAULT_HASH &&
+		git clone --no-local src dst
+	) &&
+	echo sha1 >expect &&
+	git -C dst rev-parse --show-object-format >actual &&
+	test_cmp expect actual &&
+	git -C src rev-parse HEAD >expect &&
+	git -C dst rev-parse HEAD >actual &&
+	test_cmp expect actual
+'
+
 test_expect_success '--object-format overrides GIT_DEFAULT_HASH' '
 	test_when_finished "rm -rf repo" &&
 	GIT_DEFAULT_HASH=sha1 git init --object-format=sha256 repo &&

-- 
2.56.1.915.g69d5ec7298

