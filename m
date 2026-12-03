Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314296;
	b=l5aujV5JTC62YI5pgn1H7+6WQUizlxuLvTda2w304MiepPLGkHK7bqLdaujl1AvY3Nnb
	 FQbSyzUayghGQM99zus2fJN65c662lwRkUWbfKUrkpmd9Ii8t8IMcMMzF+jwGQssqrhq7
	 jR0z3+GXCnEII1Vo3xsMT9cbd1QVhLfnTVnbed5E1Xhuftx2mlQrj1fGY156T2K7BJAjj
	 3YPan6n+2uLfhAN7JPIsRCHTj05N6aS9h1qNGGfzWxkInf/7Dp3jp3HQIk2Enx1csMDUT
	 Y50ibrOQoLI2OZw7bGgB9MyB7hUImrVhRPggqu4ulRN0b9qYPu+hQDWxymibyOIOKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314296;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer;
	bh=ep8bvTAJiIOwIRRonvoPVnrW5A0NW3C9XoMyx9sh8KE=;
	b=ZvR4tGSjUR8LbTi+nLlT9FW1sKVVkaX+lfhyybH73o6jeo4wblpjlxMAKxaEiNXMEwWj
	 sdFxoSZA9LcnshfFGMj2TjSJcxshyWTrcJgoO56w6soCOHh0wWLKxmo1yuKGxR28cqqE6
	 ifcim1mCSK5f4+XlrsHX5EhCk3BCJ3Kc3DLxlDcYzkps8qQlGzh5JR7klCBYMLPCT0Ofl
	 PIkJaXsKXBf0BCKaYSrjtDhxNRjRHjYkcXUjO6SjRDwTdV5Sf0FDcK8fSbnSXllltMONm
	 gvvbYkwCV8BpUeUm8kiXvffsHJKBK80nb6jYopbbkwdiYFZb0DIAN8GJGpZQ4dPTNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=jS1Ox3YF;
	arc=none smtp.remote-ip=95.215.58.216
Received: from mta1.migadu.com (out-216.mta1.migadu.com [95.215.58.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61930606A32F
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 16:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61930606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=jS1Ox3YF
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SOe/gCZGUcfS1uH8ivg2yTGIgqH59PkMNBCFlcUQyb0=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796314291; v=1; x=1796919091;
 b=jS1Ox3YF8RbC4Bw8KYEXuJDlSYodfZBwPMBlkpYVk2ZKDNd8nv9mhCMCejxZCb8YhgMyMkf4
 4b6C5389OacB3FJo+aAllenzFYMyUkNtb7ZskXLKq7B9k2bjSwbXTzpt5n6hlZ3WdYwE0lyxxHh
 Sfd3SjasE/EHzR7mseDLvAoo=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 3892952f8a7f48e4;
	Thu, 03 Dec 2026 16:11:31 +0000
X-Mizu-Trace-ID: 3892952f8a7f48e4
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Date: Thu, 03 Dec 2026 17:11:02 +0100
Subject: [PATCH v2] setup: use SHA-256 when experimental features are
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
Message-Id: <20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PXW6DMBCEr4L8XCO8YMAoqnKPKg/+2RRXYChrU
 KIod6+BC/RpNdLszDcvRrh4JNZlL7bg5slPIQn4yJjtdfhG7l3SDAqoBRSCx2kK3AcfOT7m9Dt
 iiHrg1GuQNcfGloUBvAtQLGXMC97948j/up2aVvODNu6hu6P3FKfleQBsYvf9t2sTXHBE69pKV
 gYVXv0U7ZDbaWS391m24O+aNsWTgI1IpI9NXXY5agRUAFJJyEUtalk1KZN0cHqgq11Wis8EEft
 ZU8Q8YPzcmY0m5Klm9LHL2hobZaBREkuLpSm0a+pWonNlOk1lCtsadYfE9P4DNwirP28BAAA=
X-Change-ID: 20261201-toon-init-experimental-sha256-e7c30b2ef129
In-Reply-To: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
References: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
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
over the config, so no existing clone test covers this.

Signed-off-by: Toon Claes <toon@iotcl.com>
---
With the release of Git 3.0 being planned, I noticed SHA-256 isn't
default-selected when "feature.experimental" is set. This small patch
fixes that.

This follows what Patrick did for the reftable backend in [1], which
made "feature.experimental" select the reftable format for new
repositories.

This patch is built on top of bc/setup-default-hash-algo [2]. Without
that topic, re-running git-init(1) in an existing SHA-1 repository with
"feature.experimental" enabled switches the repository to SHA-256 and
breaks it.

[1]: https://lore.kernel.org/git/20250703-pks-reftable-default-backend-v2-0-5a27e72a8c5e@pks.im/
[2]: https://lore.kernel.org/git/20261124225952.1616547-1-sandals@crustytoothpaste.net/

Laters,
Toon
---
Changes in v2:
- Rebase onto bc/setup-default-hash-algo, so re-initializing an
  existing repository does not change its object format.
- Add a test that re-initializing a SHA-1 repository with
  "feature.experimental" enabled keeps SHA-1.
- Add a test that cloning a SHA-1 repository with "feature.experimental"
  enabled results in a SHA-1 clone.
- Fix the "features.experimental" typo in the comment that is touched.
- Link to v1: https://patch.msgid.link/20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com
---
 Documentation/config/feature.adoc |  6 ++++
 setup.c                           | 11 ++++---
 t/t0001-init.sh                   | 66 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 79 insertions(+), 4 deletions(-)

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
index 6109d2ad52..8be3364466 100644
--- a/setup.c
+++ b/setup.c
@@ -2840,13 +2840,16 @@ static int read_default_format_config(const char *key, const char *value,
 	}
 
 	/*
-	 * Enable the reftable format when "features.experimental" is enabled.
-	 * "init.defaultRefStorageFormat" takes precedence over this setting.
+	 * Enable the reftable format and the SHA-256 object format when
+	 * "feature.experimental" is enabled. "init.defaultRefStorageFormat"
+	 * and "init.defaultObjectFormat" take precedence over this setting.
 	 */
 	if (!strcmp(key, "feature.experimental") &&
-	    cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN &&
 	    git_config_bool(key, value)) {
-		cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+		if (cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
+			cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+		if (cfg->hash == GIT_HASH_UNKNOWN)
+			cfg->hash = GIT_HASH_SHA256;
 		ret = 0;
 		goto out;
 	}
diff --git a/t/t0001-init.sh b/t/t0001-init.sh
index 58271c8fac..38f92a3b7c 100755
--- a/t/t0001-init.sh
+++ b/t/t0001-init.sh
@@ -586,6 +586,72 @@ test_expect_success 'init warns about invalid init.defaultObjectFormat' '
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

---
base-commit: 86e79b2795e3ce3b0ad7685edd368574b0c8b9f2
change-id: 20261201-toon-init-experimental-sha256-e7c30b2ef129
prerequisite-message-id: <20261124225952.1616547-1-sandals@crustytoothpaste.net>
prerequisite-patch-id: 4dd7a75a74ae223c219aa0bb195308b40538d87e

