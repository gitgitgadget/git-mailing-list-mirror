Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639782;
	b=4r5qvr1UzWhJvKj/686F3CW+wE4LwGWCxyHMWiwiegPktujPSpQeCQQestrRhgIYBdtW
	 YjrkCXYDNfSoPRY3rNgIn+II3/xNv0MurqmwSXDfEjg0Y/sroNyl/gL60UG2hrL+Rou5B
	 iPm2RTYQR4IoAPR3+OzLYIgSPHH2/Eho8riJimVPxHyVM1RUncH7keqP7OQKFCA68bvz4
	 udfa3hkTQrzzGjVRZGiHYuex9eO9TLMwHi2GlUWxuC4zDWQvB7uRpGurguGjAAYKxNzrH
	 5VsFhpNTi3DGW481YjIEiPqPgnwsBmA3UdliMtkBdWIIFKRqS1Nl3ZkIOMaqDd2+p0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639782;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer;
	bh=uc4TKkAVjtm9HU256kT0k3WpzkQlPF2hszvSOhlXttc=;
	b=TMqoUFDo125D6pzFTPbLJA6XCw0DzpqZ5+EpV4y0teMWQA4e5gGVwqX6tfdj1lcTaKqf
	 3PnNiCKxkRQMd2wHBfW2O4DGAde+z1UgkmSreJtV7SqTSb2hQFUwfD49+eiulkiMNh0vT
	 zAO4P3QC4QsSOAVNI94FUYyoZ9plDoU429YRui+gvBhSq1UVeDlK/BUS5g8lJZpBx/ef6
	 kFXidRqFxI68LkwZKv9humbVXVPTBv0gQL14ifSwzLgrZBDURNwoUQ2sW6+6FcbiohMzW
	 hFKdiUYn4YCWe62VzDggIOri8Sa2cBRI44TdK9D5KPe80ywkwdRJ+6f/Q0P8mpXVRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=EHLB6aJg;
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CA7606A326
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CA7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=EHLB6aJg
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M2IQFr3wJJVxUqX+mqEDlYHCzUwhsd5gkunD8ASS38M=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796639778; v=1; x=1797244578;
 b=EHLB6aJgOUKdUrV5u79nS0xA4ti2DErLTcYbl/FlfsBk4dXd4y7plHn+PrJuU6m0y/Fr7lQQ
 kmSsHxW+xy+wYRu+XZGZICBnX1fnUVSuhD85VNweNuahKsGUijFAINGBFKUwWgl4aJnDpH07fuU
 Y+VcMyLm3r7YVvWbYLAYDnyg=
X-Envelope-To: git@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2327f92128be3d0c;
	Mon, 07 Dec 2026 10:36:17 +0000
X-Mizu-Trace-ID: 2327f92128be3d0c
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
Subject: [PATCH v3 0/2] setup: use SHA-256 when experimental features are
 enabled
Date: Mon, 07 Dec 2026 11:35:54 +0100
Message-Id: <20261207-toon-init-experimental-sha256-v3-0-7be0a386bf91@iotcl.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42QzWrDMBCEX8XoXAVrZVlWCCXvUXrQz7pWieXUq
 5iEkHev7Fxya0/LwO43s3NnhHNEYvvqzmZcIsUpFSHfKuYHm76Qx1A0gxpaAbXgeZoSjylmjtd
 zuR0xZXviNFhQLUftZe0AewGGFcZ5xj5eN/7H51PTxX2jzyt03Rgi5Wm+bQEWse7912sRXHBEH
 7pGNQ4NHuOU/Wnnp5GtXgu80uRfNCg07Uxj6t4FafQr7fGMPuPPpTSUn/+wEYns1tC+Omw2Aho
 AZRTsRCta1ejCJJuCPdHRzxfKtxIiD2dLGXcJ8/vagLOEvNiMMe+rrkVtHGijUHqUrrZBt53CE
 GQZunG175zpoWR6/AKnGgQrvQEAAA==
X-Change-ID: 20261201-toon-init-experimental-sha256-e7c30b2ef129
In-Reply-To: <20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
References: <20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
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

This series is built on top of bc/setup-default-hash-algo [2]. Without
that topic, re-running git-init(1) in an existing SHA-1 repository with
"feature.experimental" enabled switches the repository to SHA-256 and
breaks it. The series applies to master (86e79b2795) with v5 of that
topic applied. On top of the topic branch as queued, which is based on
an older master, the first patch has a trivial conflict in the members
of `struct default_format_config`.

[1]: https://lore.kernel.org/git/20250703-pks-reftable-default-backend-v2-0-5a27e72a8c5e@pks.im/
[2]: https://lore.kernel.org/git/20261124225952.1616547-1-sandals@crustytoothpaste.net/
[3]: https://lore.kernel.org/git/xmqqjylmc7td.fsf@gitster.g/

Laters,
Toon

Signed-off-by: Toon Claes <toon@iotcl.com>
---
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

 Documentation/config/feature.adoc |  6 +++
 setup.c                           | 25 +++++++----
 t/t0001-init.sh                   | 94 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 117 insertions(+), 8 deletions(-)

Range-diff versus v2:

1:  02a08d785a < -:  ---------- setup: fix hash algorithm detection
-:  ---------- > 1:  bd15407889 setup: follow last value of "feature.experimental"
2:  d6f60129e6 ! 2:  be9bc07291 setup: use SHA-256 when experimental features are enabled
    @@ Commit message
         Add a test for this case. Also add a test that cloning a SHA-1
         repository with "feature.experimental" enabled results in a SHA-1
         clone. The test suite exports GIT_DEFAULT_HASH, which takes precedence
    -    over the config, so no existing clone test covers this.
    +    over the config, so no existing clone test covers this. And add a test
    +    that a later "feature.experimental=false" overrides an earlier "true"
    +    for the hash as well.
     
         Signed-off-by: Toon Claes <toon@iotcl.com>
     
    @@ Documentation/config/feature.adoc: the reftable format for storing references. T
      	Enable config options that optimize for repos with many files in the
     
      ## setup.c ##
    -@@ setup.c: static int read_default_format_config(const char *key, const char *value,
    - 	}
    +@@ setup.c: static void repository_format_configure(struct repository_format *repo_fmt,
    + 	config_with_options(read_default_format_config, &cfg, NULL, NULL, &opts);
      
      	/*
    --	 * Enable the reftable format when "features.experimental" is enabled.
    +-	 * Enable the reftable format when "feature.experimental" is enabled.
     -	 * "init.defaultRefStorageFormat" takes precedence over this setting.
     +	 * Enable the reftable format and the SHA-256 object format when
     +	 * "feature.experimental" is enabled. "init.defaultRefStorageFormat"
     +	 * and "init.defaultObjectFormat" take precedence over this setting.
    + 	 * This is only applied after all config has been read, so that the
    + 	 * last value of "feature.experimental" wins.
      	 */
    - 	if (!strcmp(key, "feature.experimental") &&
    --	    cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN &&
    - 	    git_config_bool(key, value)) {
    --		cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    -+		if (cfg->ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    -+			cfg->ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    -+		if (cfg->hash == GIT_HASH_UNKNOWN)
    -+			cfg->hash = GIT_HASH_SHA256;
    - 		ret = 0;
    - 		goto out;
    - 	}
    +-	if (cfg.experimental &&
    +-	    cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    +-		cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    ++	if (cfg.experimental) {
    ++		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
    ++			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
    ++		if (cfg.hash == GIT_HASH_UNKNOWN)
    ++			cfg.hash = GIT_HASH_SHA256;
    ++	}
    + 
    + 	/*
    + 	 * If the user specified a hash algorithm on the command line, then use
     
      ## t/t0001-init.sh ##
     @@ t/t0001-init.sh: test_expect_success 'init warns about invalid init.defaultObjectFormat' '
    @@ t/t0001-init.sh: test_expect_success 'init warns about invalid init.defaultObjec
     +	test_cmp expect actual
     +'
     +
    ++test_expect_success 'feature.experimental=false overrides earlier feature.experimental=true for hash' '
    ++	test_when_finished "rm -rf repo" &&
    ++	test_config_global feature.experimental true &&
    ++	(
    ++		sane_unset GIT_DEFAULT_HASH &&
    ++		git -c feature.experimental=false init repo
    ++	) &&
    ++	echo "$GIT_TEST_BUILTIN_HASH" >expect &&
    ++	git -C repo rev-parse --show-object-format >actual &&
    ++	test_cmp expect actual
    ++'
    ++
     +test_expect_success 're-init with feature.experimental=true keeps sha1' '
     +	test_when_finished "rm -rf repo" &&
     +	git init --object-format=sha1 repo &&


---
base-commit: 86e79b2795e3ce3b0ad7685edd368574b0c8b9f2
change-id: 20261201-toon-init-experimental-sha256-e7c30b2ef129
prerequisite-message-id: <20261124225952.1616547-1-sandals@crustytoothpaste.net>
prerequisite-patch-id: 4dd7a75a74ae223c219aa0bb195308b40538d87e

