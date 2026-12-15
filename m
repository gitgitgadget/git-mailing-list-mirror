Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353082;
	b=jgxhn8WaAOBUY+tumcgtVXSvohBn9v4YwtHU5ctVXj7MmI5zSM1C89pdRgX7h71KdUFf
	 IxVxuc1C7ALBECb6aEiijD8tim2CVhw6awcE5gzAFPXP542HjmN9BilvoXFUoQhynFDx1
	 XoansJJXXTrukz+I+2UhXshD+PToYJvxnpZvIcWBmUDTi/80dPikIiQ8w4HCG7Pqjz6nM
	 PPUXuhJMMIusbvJ2V+hNKGYbply01TDr2YmUiyByb/V0o8AI5d5TUx7us2pMT8UdVdreY
	 fqO/5kPmZq/W7HRm+dUzu9HdUWYP4chse1YAQu/+JOsL1Nw2ZU4P7Ke+izoZ3SGfBpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353082;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=YRAAuTJk57S2QvbX0DIRj1qJHwQO6eR1wtubAHAilVM=;
	b=4CDXCck7fxkgAQfyaJmKmSZGgE7Mx9qpykB5rb7RSigoLsaBq+dFhxSFTx369acUoJrF
	 A7wNyNaV5EBpGXJV9G8ZHOGMjUpeHC26MXTd7BpNd6y3IttIcUltXnE+3lKgA3aYpHWFi
	 XEDNUUZixndY7sQzjjSIn0aBCELqtBFcPPDY7T7RZVofrPpia+b3fdAFmBoneiUhviyQ2
	 RCY/bpE9+xHP0Qerizwbw8sLfxv/mqfswklGyIiYb3GC2AWIBM+BLhp11iO3vqTo4o32j
	 /mlPVpJl75zRpqbp2B6t9924Zdu0Oa4z20djYyr9s7L7AYw7G2s8HRerIbKrFrmwQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=rQ+fKu8y;
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D92606A32D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=rQ+fKu8y
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wI5YwjQuteY40wDsO4FTi0CiWeVEIBpqVANR/fevGl4=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797353079; v=1; x=1797957879;
 b=rQ+fKu8ySafnRbZSN4Zdb7q79IIRDtEav6U4USRmgUSh+oyN7jJaJ2a8MsL0PXoUHHXkQ8WR
 iJHPORvfTsMGNmst7RHDn8SfcjPGQ72XrOSJrtmFlTUdS+rDL4R2lNvAnY/ziCoIDgzRhLxuKGl
 avZHcgsB948YxgZUEhlunRSk=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 47036869b6826687;
	Tue, 15 Dec 2026 16:44:39 +0000
X-Mizu-Trace-ID: 47036869b6826687
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Date: Tue, 15 Dec 2026 17:44:15 +0100
Subject: [PATCH v4 2/2] setup: use SHA-256 when experimental features are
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
Message-Id: <20261215-toon-init-experimental-sha256-v4-2-78836556858f@iotcl.com>
References: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
In-Reply-To: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
To: git@vger.kernel.org
Cc: "brian m. carlson" <sandals@crustytoothpaste.net>, 
 Patrick Steinhardt <ps@pks.im>, Toon Claes <toon@iotcl.com>, 
 Junio C Hamano <gitster@pobox.com>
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
 setup.c                           |  5 +++
 t/t0001-init.sh                   | 78 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 89 insertions(+)

diff --git a/Documentation/config/feature.adoc b/Documentation/config/feature.adoc
index 9d775bc3a3..14fd84fd73 100644
--- a/Documentation/config/feature.adoc
+++ b/Documentation/config/feature.adoc
@@ -33,6 +33,12 @@ the reftable format for storing references. This new format solves issues with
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
index 1a5644ba5b..7dc72b98e0 100644
--- a/setup.c
+++ b/setup.c
@@ -2891,10 +2891,15 @@ static void repository_format_configure(struct repository_format *repo_fmt,
 	 *
 	 *   - The reftable format is used for new repositories, unless
 	 *     "init.defaultRefStorageFormat" is set.
+	 *
+	 *   - The SHA-256 object format is used for new repositories, unless
+	 *     "init.defaultObjectFormat" is set.
 	 */
 	if (cfg.experimental) {
 		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
 			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+		if (cfg.hash == GIT_HASH_UNKNOWN)
+			cfg.hash = GIT_HASH_SHA256;
 	}
 
 	/*
diff --git a/t/t0001-init.sh b/t/t0001-init.sh
index 25179d7980..723234992d 100755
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

