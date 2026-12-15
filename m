Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353080;
	b=snp4+IT8I/Ny1ileLwC8OEeg2uK4ZVVBzxNlfGpmnCjtOdCLylWfIP2+KiMGSA3f87PS
	 tOBp8hJiBFqFhZDlvs1TyxwmfPedWD8nm1VNGtj8l1WMdCHn6THK0toBn+6QGT/35aL/i
	 Km8UAfZca0LqG9WRBB7cchyX4JVI0mDx1RkFW7SUVxCYlvDgxCoKmPu695Z70ixZNPUhg
	 Vygne5w4yfoLgiuKIgy6Nby7QfRc4OsWd/3ksInRBVkivyKdS/I4uFtRoMZx7SLeqM3ws
	 fbMDId6CadLEw2yFKl4hGsjE3gkII/eohhb8q3luAzsMD2rhP81x8qcxNVLG/06BaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353080;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=gBzoqBSJpR3ari1Y0EOnuNj0xfQ2DaEo5ujSKv74bhs=;
	b=0IvSR6niIIlY6p50hQ0mPg7qzvWqsFQ8tL6hTWcENUOWULbwR89EuADVwszpAf5YYW6N
	 bCyVzgNCgmBfVwMseaJhSg8gWtlG+2GMVC8M8V96VSZhrL8+Xp7pzxFiqyJailmnUlz7W
	 fAEWGO/Xx/+6w92zhzUb73jqQFQ2KAbUkfvNv3n4vQ15iom2IIlwvr01Cq36ZCRxUfS3E
	 Luna+BDZHraczuENK+HjIXNxCrf1u/gT+dkHb8FeOaipyyzO0WnPCFgbe+Q0lkT92MrYL
	 N95oMz1YOD2p7vAqPItRijTgz4B0mqK5Z7qW5Ni1IKHP+42YC9y+Uh2e4BkNS4VAChg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=P+r8+by7;
	arc=none smtp.remote-ip=95.215.58.215
Received: from mta1.migadu.com (out-215.mta1.migadu.com [95.215.58.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F49606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=P+r8+by7
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZEzoRUnA51qSF9qEuRisaugEFtymqjaUCC/1BddFLEE=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797353077; v=1; x=1797957877;
 b=P+r8+by7zU+unXGgCVXGXz3FwcH1puWcvxxVLF/JQNzP1X2CXdNjh0sTcpDZNmm3GOUfFrEb
 ZGzG61m/eJNWdSGb8O810J8iGorNfAiACbvCPGyT8wrOne5VhRKKawIgW25BavfqnYX/dSs38FT
 eM4Q8fyd9lN4vzyDUGAk+KTc=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 871dc3b2699ce4f2;
	Tue, 15 Dec 2026 16:44:37 +0000
X-Mizu-Trace-ID: 871dc3b2699ce4f2
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Date: Tue, 15 Dec 2026 17:44:14 +0100
Subject: [PATCH v4 1/2] setup: follow last value of "feature.experimental"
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
Message-Id: <20261215-toon-init-experimental-sha256-v4-1-78836556858f@iotcl.com>
References: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
In-Reply-To: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
To: git@vger.kernel.org
Cc: "brian m. carlson" <sandals@crustytoothpaste.net>, 
 Patrick Steinhardt <ps@pks.im>, Toon Claes <toon@iotcl.com>, 
 Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.17-dev-63365

In 793b14e1c8 (setup: use "reftable" format when experimental features
are enabled, 2025-07-04), git-init(1) learned to use the reftable
format for new repositories when "feature.experimental" is enabled.
This is done in read_default_format_config(), which is called for each
config entry. As soon as it sees "feature.experimental" set to true, it
selects the reftable format. When a later entry sets
"feature.experimental" to false, nothing undoes this:

    $ git config set --global feature.experimental true
    $ git -c feature.experimental=false init repo
    $ git -C repo rev-parse --show-ref-storage-format
    reftable

This is inconsistent with how "feature.experimental" is handled
elsewhere. In repo-settings.c the last value wins, as is the case for
config in general, and `git config get feature.experimental` reports
"false" here as well.

Fix this by only recording the value of "feature.experimental" in the
config callback, and apply the experimental defaults in
repository_format_configure() after all config has been read. As
before, "init.defaultRefStorageFormat" takes precedence, now
independent of the order in which both are set.

To emphasize the precedence of "init.defaultRefStorageFormat", document
this in git-config(1).

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Toon Claes <toon@iotcl.com>
---
 Documentation/config/feature.adoc |  3 +++
 setup.c                           | 24 ++++++++++++++++--------
 t/t0001-init.sh                   | 29 +++++++++++++++++++++++++++++
 3 files changed, 48 insertions(+), 8 deletions(-)

diff --git a/Documentation/config/feature.adoc b/Documentation/config/feature.adoc
index e258770591..9d775bc3a3 100644
--- a/Documentation/config/feature.adoc
+++ b/Documentation/config/feature.adoc
@@ -3,6 +3,9 @@ feature.*::
 	a group of other config settings. These groups are created by the Git
 	developer community as recommended defaults and are subject to change.
 	In particular, new config options may be added with different defaults.
+	Explicitly setting one of the affected config options takes precedence
+	over the default from a `feature.*` setting, regardless of the order in
+	which they appear in the configuration.
 
 feature.experimental::
 	Enable config options that are new to Git, and are being considered for
diff --git a/setup.c b/setup.c
index b4862369bc..1a5644ba5b 100644
--- a/setup.c
+++ b/setup.c
@@ -2802,6 +2802,7 @@ struct default_format_config {
 	char *ref_storage_payload;
 	enum object_storage_format object_storage_format;
 	char *object_storage_payload;
+	bool experimental;
 };
 
 static int read_default_format_config(const char *key, const char *value,
@@ -2849,14 +2850,8 @@ static int read_default_format_config(const char *key, const char *value,
 		goto out;
 	}
 
-	/*
-	 * Enable the reftable format when "features.experimental" is enabled.
-	 * "init.defaultRefStorageFormat" takes precedence over this setting.
-	 */
-	if (!strcmp(key, "feature.experimental") &&
-	    cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN &&
-	    git_config_bool(key, value)) {
-		cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+	if (!strcmp(key, "feature.experimental")) {
+		cfg->experimental = git_config_bool(key, value);
 		ret = 0;
 		goto out;
 	}
@@ -2889,6 +2884,19 @@ static void repository_format_configure(struct repository_format *repo_fmt,
 
 	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
 
+	/*
+	 * Apply the defaults of "feature.experimental" only after all config
+	 * has been read, so that the last value of "feature.experimental"
+	 * wins. When enabled, it changes these defaults:
+	 *
+	 *   - The reftable format is used for new repositories, unless
+	 *     "init.defaultRefStorageFormat" is set.
+	 */
+	if (cfg.experimental) {
+		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
+			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+	}
+
 	/*
 	 * If the user specified a hash algorithm on the command line, then use
 	 * that.  Otherwise, if the repository exists, use that algorithm; if
diff --git a/t/t0001-init.sh b/t/t0001-init.sh
index 55b5a1d247..25179d7980 100755
--- a/t/t0001-init.sh
+++ b/t/t0001-init.sh
@@ -874,6 +874,19 @@ test_expect_success "init.defaultRefStorageFormat overrides feature.experimental
 	test_cmp expect actual
 '
 
+test_expect_success "init.defaultRefStorageFormat set before feature.experimental=true still wins" '
+	test_when_finished "rm -rf refformat" &&
+	test_config_global init.defaultRefStorageFormat files &&
+	test_config_global feature.experimental true &&
+	(
+		sane_unset GIT_DEFAULT_REF_STORAGE_FORMAT &&
+		git init refformat
+	) &&
+	echo files >expect &&
+	git -C refformat rev-parse --show-ref-storage-format >actual &&
+	test_cmp expect actual
+'
+
 test_expect_success "GIT_DEFAULT_REF_STORAGE_FORMAT= overrides feature.experimental=true" '
 	test_when_finished "rm -rf refformat" &&
 	test_config_global feature.experimental true &&
@@ -883,6 +896,22 @@ test_expect_success "GIT_DEFAULT_REF_STORAGE_FORMAT= overrides feature.experimen
 	test_cmp expect actual
 '
 
+test_expect_success "feature.experimental=false overrides earlier feature.experimental=true" '
+	test_when_finished "rm -rf default refformat" &&
+	(
+		sane_unset GIT_DEFAULT_REF_STORAGE_FORMAT &&
+		git init default
+	) &&
+	test_config_global feature.experimental true &&
+	(
+		sane_unset GIT_DEFAULT_REF_STORAGE_FORMAT &&
+		git -c feature.experimental=false init refformat
+	) &&
+	git -C default rev-parse --show-ref-storage-format >expect &&
+	git -C refformat rev-parse --show-ref-storage-format >actual &&
+	test_cmp expect actual
+'
+
 for from_format in $backends
 do
 	test_expect_success "re-init with same format ($from_format)" '

-- 
2.56.1.915.g69d5ec7298

