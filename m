Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353079;
	b=M09lSeheSkZ2i2q7vlEuwgwYf6RfgvKQxNs96rd90za/QbFgLbVrHFraM49SG7mW7g4x
	 3mZaa9nk5xQJj1+tifvZgGqeUPemVfrayrhXqTp0YqRitfY/wk48PnCYUvGFUDZFuxlI/
	 c5NgI7nRSCdeIFEgtxDDdinwy48S+PZlAffwRoZijBD5VDjEsoq50fhArHlBXbuLZYeWU
	 eqOAWbcCSpc4jJ5Xhuw+WiA5CVNwAhxJclnSoCZL1DIBT+/RJSkB5vFUgvUOHvnQj1WrG
	 XimExtZHWXXtYh0fGVKShhLA5WrTHWFhpU9XcHmV+43NIWT0CKcNLPqwsGISLZ+n9gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353079;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer;
	bh=ZnEGdZ7fEb+VZnLN3biLRcNA4dzLckPtr1YxHoi7Xl4=;
	b=DTViPkShT4bxVXMJX6tKD4J1ilJFx7eQF+XmfZFzGdPiPlzW6NX64eSivAKP4tCjZQED
	 Tg0iVFjaqUTcxsfgdFvwxGkO/iDWrczF1xgPy4pB9OtN//FeIXcXoUrVAj9DjPyp7BHEQ
	 NHdJ1CapuW9rZ6FhOVEJPKUteG/aOR9XePUg4q9d2/7TimJswGljlmQR4VfPrzv7TngOZ
	 zdbrtJn00GWKy46xtYm3IPBq7TL1kZoO3eZpF5n9tXgxoYsdnBLXQe9BDCxT/8pg577Ou
	 kRfLj0O45j5KTfoC8tJ+aLkeY6Y21G+1GuNp/QEdi8nk+ixif+QsCdI9IOuJ+BGdiwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=GdCkhvnc;
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EADA606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EADA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=GdCkhvnc
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sUHe4XCY0X8EX8Z9/ycEFDptfm8mlVyx/r6qB4vpad8=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797353076; v=1; x=1797957876;
 b=GdCkhvncouAslU1P8NuujnPbxupRph86wbvM733RRFbntQJltbZ3i0UVHZB1EfJxhK7vt1mz
 ZhY40lu6Q131WCQswE7cO4ZxOTHZ9O/Pjaf8A2XUT2i5vTlBW+FUY0BFHYuSynHYGKgmClAEoSy
 tOtIo5nXRqO6c4E8lpm77AX8=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 0bf87c7390d79522;
	Tue, 15 Dec 2026 16:44:35 +0000
X-Mizu-Trace-ID: 0bf87c7390d79522
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Subject: [PATCH v4 0/2] setup: use SHA-256 when experimental features are
 enabled
Date: Tue, 15 Dec 2026 17:44:13 +0100
Message-Id: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43QPQ7CMAwF4KugzBjlp7SEiXsghiZ1qREkkIQKh
 Hp3UmCoWGB8kv3Zeg8WMRBGtp49WMCeInmXQzGfMdvVbo9ATc5MclkKyQUk7x2QowR4O+fdE7p
 UHyF2tVyWgJVV3EhshdQsG+eALd1e/nb3zvFqDmjTiI4THcXkw/31QC/GuX9v9QIEINpmVSwLg
 xo35JM9Lqw/sfFWL6ea+qXJrFVGF5q3plG6+tbUVKt+aQp41pDXalWaVoupNryLCHi55r7Tp51
 heAIHwo6VjQEAAA==
X-Change-ID: 20261201-toon-init-experimental-sha256-e7c30b2ef129
In-Reply-To: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
References: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
To: git@vger.kernel.org
Cc: "brian m. carlson" <sandals@crustytoothpaste.net>, 
 Patrick Steinhardt <ps@pks.im>, Toon Claes <toon@iotcl.com>, 
 Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.17-dev-63365

With the release of Git 3.0 being planned, I noticed SHA-256 isn't
default-selected when "feature.experimental" is set. This series fixes
that.

The first patch is new in v3. As Junio pointed out[3], git-init(1) does not
honor a later "feature.experimental=false" after an earlier "true", so
`git -c feature.experimental=false init` still creates a reftable
repository when "feature.experimental" is enabled globally. The second
patch would make that worse by also switching the hash, so fix that
first.

This follows what Patrick did for the reftable backend in [1], which
made "feature.experimental" select the reftable format for new
repositories.

This series was built on top of bc/setup-default-hash-algo[2], but that
topic has landed in 'master' in the mean time.

[1]: https://lore.kernel.org/git/20250703-pks-reftable-default-backend-v2-0-5a27e72a8c5e@pks.im/
[2]: https://lore.kernel.org/git/20261124225952.1616547-1-sandals@crustytoothpaste.net/
[3]: https://lore.kernel.org/git/xmqqjylmc7td.fsf@gitster.g/

Laters,
Toon

Signed-off-by: Toon Claes <toon@iotcl.com>
---
Changes in v4:
- Document in git-config(1) that setting an option explicitly wins over
  the default from a `feature.*` setting, no matter the order. And add
  a test where "init.defaultRefStorageFormat" comes before
  "feature.experimental".
- Turn the comment about the experimental defaults into a bulleted
  list. And write the block in the first patch so the second patch
  doesn't need to reflow.
- Link to v3: https://patch.msgid.link/20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com

Changes in v3:
- New preparatory patch so that a later "feature.experimental=false"
  overrides an earlier "true". The experimental defaults are now
  applied after all config has been read.
- Add a test that "feature.experimental=false" overrides an earlier
  "true" for the hash.
- The "features.experimental" typo is now fixed in the first patch,
  because that is where the comment moves.
- Link to v2: https://patch.msgid.link/20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com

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
Toon Claes (2):
      setup: follow last value of "feature.experimental"
      setup: use SHA-256 when experimental features are enabled

 Documentation/config/feature.adoc |   9 ++++
 setup.c                           |  29 ++++++++---
 t/t0001-init.sh                   | 107 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 137 insertions(+), 8 deletions(-)

Range-diff versus v3:

1:  d240792475 < -:  ---------- setup: fix hash algorithm detection
2:  7a68741a4d ! 1:  e5419e406e setup: follow last value of "feature.experimental"
    @@ Commit message
         before, "init.defaultRefStorageFormat" takes precedence, now
         independent of the order in which both are set.
     
    +    To emphasize the precedence of "init.defaultRefStorageFormat", document
    +    this in git-config(1).
    +
         Reported-by: Junio C Hamano <gitster@pobox.com>
         Signed-off-by: Toon Claes <toon@iotcl.com>
     
    + ## Documentation/config/feature.adoc ##
    +@@ Documentation/config/feature.adoc: feature.*::
    + 	a group of other config settings. These groups are created by the Git
    + 	developer community as recommended defaults and are subject to change.
    + 	In particular, new config options may be added with different defaults.
    ++	Explicitly setting one of the affected config options takes precedence
    ++	over the default from a `feature.*` setting, regardless of the order in
    ++	which they appear in the configuration.
    + 
    + feature.experimental::
    + 	Enable config options that are new to Git, and are being considered for
    +
      ## setup.c ##
     @@ setup.c: struct default_format_config {
      	char *ref_storage_payload;
    @@ setup.c: static void repository_format_configure(struct repository_format *repo_
      	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
      
     +	/*
    -+	 * Enable the reftable format when "feature.experimental" is enabled.
    -+	 * "init.defaultRefStorageFormat" takes precedence over this setting.
    -+	 * This is only applied after all config has been read, so that the
    -+	 * last value of "feature.experimental" wins.
    ++	 * Apply the defaults of "feature.experimental" only after all config
    ++	 * has been read, so that the last value of "feature.experimental"
    ++	 * wins. When enabled, it changes these defaults:
    ++	 *
    ++	 *   - The reftable format is used for new repositories, unless
    ++	 *     "init.defaultRefStorageFormat" is set.
     +	 */
    -+	if (cfg.experimental &&
    -+	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    -+		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    ++	if (cfg.experimental) {
    ++		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    ++			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    ++	}
     +
      	/*
      	 * If the user specified a hash algorithm on the command line, then use
      	 * that.  Otherwise, if the repository exists, use that algorithm; if
     
      ## t/t0001-init.sh ##
    +@@ t/t0001-init.sh: test_expect_success "init.defaultRefStorageFormat overrides feature.experimental
    + 	test_cmp expect actual
    + '
    + 
    ++test_expect_success "init.defaultRefStorageFormat set before feature.experimental=true still wins" '
    ++	test_when_finished "rm -rf refformat" &&
    ++	test_config_global init.defaultRefStorageFormat files &&
    ++	test_config_global feature.experimental true &&
    ++	(
    ++		sane_unset GIT_DEFAULT_REF_STORAGE_FORMAT &&
    ++		git init refformat
    ++	) &&
    ++	echo files >expect &&
    ++	git -C refformat rev-parse --show-ref-storage-format >actual &&
    ++	test_cmp expect actual
    ++'
    ++
    + test_expect_success "GIT_DEFAULT_REF_STORAGE_FORMAT= overrides feature.experimental=true" '
    + 	test_when_finished "rm -rf refformat" &&
    + 	test_config_global feature.experimental true &&
     @@ t/t0001-init.sh: test_expect_success "GIT_DEFAULT_REF_STORAGE_FORMAT= overrides feature.experimen
      	test_cmp expect actual
      '
3:  2aa9b85361 ! 2:  1bb43baed3 setup: use SHA-256 when experimental features are enabled
    @@ Documentation/config/feature.adoc: the reftable format for storing references. T
     
      ## setup.c ##
     @@ setup.c: static void repository_format_configure(struct repository_format *repo_fmt,
    - 	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
    - 
    - 	/*
    --	 * Enable the reftable format when "feature.experimental" is enabled.
    --	 * "init.defaultRefStorageFormat" takes precedence over this setting.
    -+	 * Enable the reftable format and the SHA-256 object format when
    -+	 * "feature.experimental" is enabled. "init.defaultRefStorageFormat"
    -+	 * and "init.defaultObjectFormat" take precedence over this setting.
    - 	 * This is only applied after all config has been read, so that the
    - 	 * last value of "feature.experimental" wins.
    + 	 *
    + 	 *   - The reftable format is used for new repositories, unless
    + 	 *     "init.defaultRefStorageFormat" is set.
    ++	 *
    ++	 *   - The SHA-256 object format is used for new repositories, unless
    ++	 *     "init.defaultObjectFormat" is set.
      	 */
    --	if (cfg.experimental &&
    --	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    --		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    -+	if (cfg.experimental) {
    -+		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    -+			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    + 	if (cfg.experimental) {
    + 		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    + 			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
     +		if (cfg.hash == GIT_HASH_UNKNOWN)
     +			cfg.hash = GIT_HASH_SHA256;
    -+	}
    + 	}
      
      	/*
    - 	 * If the user specified a hash algorithm on the command line, then use
     
      ## t/t0001-init.sh ##
     @@ t/t0001-init.sh: test_expect_success 'init warns about invalid init.defaultObjectFormat' '


---
base-commit: 2b8f67cf026274450a444a363100d33b45040298
change-id: 20261201-toon-init-experimental-sha256-e7c30b2ef129

