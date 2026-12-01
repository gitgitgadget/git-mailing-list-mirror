Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107655;
	b=mmQ7Z/e8p9l1JQ9fslb/iY3/CIPA7F6t3TSTSPL9nQfxh9PpUmjOOZk9gJh6GG3/ugZu
	 FC8VBqxVYbIx0fD28q0odToF//LG8FMuevTQMYJ0AQ/vyc/Uw6PAgh32OzRQ/lyw7SYIB
	 +M18yo23W22mEENjfR3D20I/kcwIQSdaJQC+aRSJa3G5dHNRlFjdzZTdM8NfDPaW8TYIU
	 ZkpTaGxqr2Vj3nTrwshy4gRi9yoADRXuoBXnREtucbXzJjDUNBaO2tiPqJJdq7Q88XPPe
	 prqvFtAZq1DpOeVQvhVzDV+r69cxh1CzFx2dSqqPI6zY+bGMkeqpj06y3W457mrBG6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107655;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=QtfG3v3NauoAtATTp4p2hG5MOX9xLCpsgqWg7UTx5yM=;
	b=4dS2qnCKliKxvt5YrPHdFqMbNwp2bxtyoTdVXDZrCN+n3DcuPfDYwFVv6YwjZfXLQYU6
	 Q/ZfZwKLIYLXS7KKwJUuR9jDrRgKab74eGgL4K08eQ6dHh95RClEpdbwvT4Oz4rkZULQ0
	 Eo384vfNh3jqckKK2fxKjj2cUcbasgunY4pIVqEue0Wt06inLgQjeQDhHPfQNUJ1B5xwc
	 RK3J2SOYvGkbil9BbLlNLmYhdPQrxzgdk4SdODZKXj+ZBPWUbLXmk49Gplm8v4h75bedM
	 42+F91APaCoZXK+6pfyU5yQe4CD/P660giSt9575qC6yHLi47IHbzuBBVcTvNsASARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=hVo0dIEG;
	arc=none smtp.remote-ip=95.215.58.175
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F1C606A327
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 06:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F1C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=hVo0dIEG
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=azBbycmBTGG10fj7fQlEBbMkZrjAMvAWfY5Qo/GXRX8=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796107651; v=1; x=1796712451;
 b=hVo0dIEGzxBHZ8lmaTBA/a6tsoYZzxxPg5hJ4xk8cBB+27+ix3VnXFcRFM9wcPL6wNrjR4IV
 BMmBa3CRdnH3EDCqa62lZh8t1St2ljzAdoFebAAPfQHSaMbfuIVECxP/RUYYjad9u7iJ/i9OSwM
 kqfRcnu+t5ZGq032hYbeui+o=
X-Envelope-To: git@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id ffe4741b8979417c;
	Tue, 01 Dec 2026 06:47:31 +0000
X-Mizu-Trace-ID: ffe4741b8979417c
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Date: Tue, 01 Dec 2026 07:47:09 +0100
Subject: [PATCH] setup: use SHA-256 when experimental features are enabled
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
Message-Id: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtoI070VcRD12UuouloOhmMv
 fuqHr/D/69gnIUNrs0KmT9ikrTCHxqIY9AHo/TVQI5aT85jSUlRVAryMtX2zVrCC20MdGqRz/H
 oOuLB0wXqY8o8yPL73+5/29w9OZbvFLZtB+e+D1eBAAAA
X-Change-ID: 20261201-toon-init-experimental-sha256-e7c30b2ef129
To: git@vger.kernel.org
Cc: "brian m. carlson" <sandals@crustytoothpaste.net>, 
 Toon Claes <toon@iotcl.com>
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

Signed-off-by: Toon Claes <toon@iotcl.com>
---
With the release of Git 3.0 being planned, I noticed SHA-256 isn't
default-selected when "feature.experimental" is set. This small patch
fixes that.

This follows what Patrick did for the reftable backend in [1], which
made "feature.experimental" select the reftable format for new
repositories.

There is a related topic in flight, bc/setup-default-hash-algo [2],
which fixes the default hash algorithm not being applied by git-init(1)
in WITH_BREAKING_CHANGES builds. It touches the same area of setup.c,
but this patch does not depend on it and both merge cleanly together.

[1]: https://lore.kernel.org/git/20250703-pks-reftable-default-backend-v2-0-5a27e72a8c5e@pks.im/
[2]: https://lore.kernel.org/git/20261124225952.1616547-1-sandals@crustytoothpaste.net/

Laters,
Toon
---
 Documentation/config/feature.adoc |  6 ++++++
 setup.c                           | 11 +++++++----
 t/t0001-init.sh                   | 34 ++++++++++++++++++++++++++++++++++
 3 files changed, 47 insertions(+), 4 deletions(-)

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
index f9c03b6c47..d4c263d599 100644
--- a/setup.c
+++ b/setup.c
@@ -2850,13 +2850,16 @@ static int read_default_format_config(const char *key, const char *value,
 	}
 
 	/*
-	 * Enable the reftable format when "features.experimental" is enabled.
-	 * "init.defaultRefStorageFormat" takes precedence over this setting.
+	 * Enable the reftable format and the SHA-256 object format when
+	 * "features.experimental" is enabled. "init.defaultRefStorageFormat"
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
index 9e57a06cea..da73ae7395 100755
--- a/t/t0001-init.sh
+++ b/t/t0001-init.sh
@@ -575,6 +575,40 @@ test_expect_success 'init warns about invalid init.defaultObjectFormat' '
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
 test_expect_success '--object-format overrides GIT_DEFAULT_HASH' '
 	test_when_finished "rm -rf repo" &&
 	GIT_DEFAULT_HASH=sha1 git init --object-format=sha256 repo &&

---
base-commit: 86e79b2795e3ce3b0ad7685edd368574b0c8b9f2
change-id: 20261201-toon-init-experimental-sha256-e7c30b2ef129

