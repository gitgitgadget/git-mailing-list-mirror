Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639786;
	b=P+DvELZEBANDMlxS2UJ/7Kp7X2mIDtdT1CeACLsIqZHbBszfy47JGUtsTcMsfmTDUULA
	 aIr7CKRGkvFQERiafDwTC35HbWn6KpIPkqf6vkmbLmSEYKvjJLhYgJ7yQYGPOd66mKDsU
	 3+Kfpf572dIKVRdltQuwMHenJjZGXhoSa+5AmjaoGBcAQ+1E2IOxBN8MDWr70WcnrKLR9
	 0pcc7lFidQi59a6ZqB/2Sh8w3wstTp7e/xOKgDLy18gM5GObCVg+ScsFh2ESsvMI0OIjm
	 9ZR/m3GMtP78hRkDml4qTfrIFbAg7IFaFgycY/34LJfGx/S4mi+j81PwnTMf/262Oqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639786;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=D5Dgoy5LlXF7eK2pYuDyvxPquPYRtcN5f3PDluH8+LE=;
	b=UaD1NjHDc8gLXcMC5l7gSy9YexJz6GmQXp8kptQI6c0U3rhNgrwPIRJ5Nx4/95Hf4bah
	 EeG+YLv8h+2OJhaBRwTClK/FggTkM8jpd3AOF1MgUEAlSg+EsK60bf8GdYEpgvmCOR8FM
	 D92FFRuZF/7ub78usmNcBQkTOW1WtYZMA/vqf6DRQ6Qd1ZTpkziH6sOw88McDslD//FTy
	 vUNkOAnPBuMzoP36ZNPd8ktJeE5HiKxLNl05aH1gv+rIoXYVH8Be1pIqFFyz9y5O1digX
	 CI/ZaP7KFAuiDcqTYEBM2eIgvZEnRZ2vjL2ZcJu+5vXrmd+6VTgnaZR9ZuaWPAk3Wvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=gX7Bq8Uf;
	arc=none smtp.remote-ip=91.218.175.231
Received: from mta0.migadu.com (out-231.mta0.migadu.com [91.218.175.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EFF606A32D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=gX7Bq8Uf
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RrmE7HGnorC+XpVvQ9wLpVJ1+tdM2cBtKzI6M3MZVeA=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796639783; v=1; x=1797244583;
 b=gX7Bq8UffEXP00CUF8AAT/v5WtD4tK88876Mx6VFegBtAgMcmar3+JxcBEM+gE1iXGWBpZ3y
 OCPdf7LMpPotCMQHFwJ1EH2JhcqYphEDdXl6R6wS1h6hQ+Wvq5jL6IZqyWBoA1JSbRjm+ekX553
 ZsGuPRIIJaF2V420ooHw28r0=
X-Envelope-To: git@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 911f1d430d658d5d;
	Mon, 07 Dec 2026 10:36:23 +0000
X-Mizu-Trace-ID: 911f1d430d658d5d
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Date: Mon, 07 Dec 2026 11:35:55 +0100
Subject: [PATCH v3 1/2] setup: follow last value of "feature.experimental"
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
Message-Id: <20261207-toon-init-experimental-sha256-v3-1-7be0a386bf91@iotcl.com>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
In-Reply-To: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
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

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Toon Claes <toon@iotcl.com>
---
 setup.c         | 21 +++++++++++++--------
 t/t0001-init.sh | 16 ++++++++++++++++
 2 files changed, 29 insertions(+), 8 deletions(-)

diff --git a/setup.c b/setup.c
index b4862369bc..1e33ffcc00 100644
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
@@ -2889,6 +2884,16 @@ static void repository_format_configure(struct repository_format *repo_fmt,
 
 	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
 
+	/*
+	 * Enable the reftable format when "feature.experimental" is enabled.
+	 * "init.defaultRefStorageFormat" takes precedence over this setting.
+	 * This is only applied after all config has been read, so that the
+	 * last value of "feature.experimental" wins.
+	 */
+	if (cfg.experimental &&
+	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
+		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
+
 	/*
 	 * If the user specified a hash algorithm on the command line, then use
 	 * that.  Otherwise, if the repository exists, use that algorithm; if
diff --git a/t/t0001-init.sh b/t/t0001-init.sh
index 55b5a1d247..53374059db 100755
--- a/t/t0001-init.sh
+++ b/t/t0001-init.sh
@@ -883,6 +883,22 @@ test_expect_success "GIT_DEFAULT_REF_STORAGE_FORMAT= overrides feature.experimen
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

