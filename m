Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818832;
	b=ZNIy4m8BW3tKsAm/W6omHs7VXuvCq8+4OLJSMV2isXSGfEPbpN5Lp321vxUQjxD4MD+C
	 bI7iJPQF2PKUqro4yC1UgzwxZFUuab1Hl0V59pFS+CBsVzmtcS9q2D5zQxyNw9GzuHU2/
	 kN33zHbxTb7ZgbM79jIcvo+HCZGCxRo67kzgP4i338KzGrituP+DX8abf2lxHlt0UHEc+
	 ECNtSTTwJZ8udj9Lxd7DQO29FBvjD492oNNq/z055QMe31KYrP+GkowJRAaaLg1YxEOIn
	 fpmvkEfIUS4NRmONUCY6ETds1lTqS3rZZ6Y/pQhpH6PYuuJqYgvaES8WVLhv244ogiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818832;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MEq408TRS3qHhcE9J4TreiAvTkOcDjE6FKyZ8F2Nu7I=;
	b=XlSnexVmEcwCcGO6pwioKLhLVJRgL/48Ya6DObLySHSFnIm2eq5MhbC2Su6iScyVVG50
	 BGcwugKOqxo2W3pHUB2rweA3M7PpZi1FTahXAkuZM800YKHFjhWT9zaIRLTpb8jcWS33z
	 aKJnOx4cgYSpUaAv51adLsTN5xMDaMPkPdT65dlI8yk/K3bYWjw/BT+1ErwhUDpTz4R8z
	 JKB59K+n1OAcgFyLgbX9FDUphhP5bZWAYdh70UohWExx/F/bIpSIGTatxGQwsbHmKZyRp
	 39BdtzvRL+JnVLHxNKLNnSxUjSpinTLfJG3l0dSXX9oC1FGskQbCVOzoXtFGFf4qBWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Aj3ankQH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BF0606A32F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BF0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Aj3ankQH
ARC-Seal: i=1; a=rsa-sha256; t=1796818821; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=AGdDg1nnY+U/cD+7QVjX6jdkV1B6pNZTO+KTMrh5HQWQgj5a1ajUS+m2L3Vj6TzpwI8KPpHPWm4s/ev1KF37DciVueR17TvK5f3dOEgzIBLU9vXvtG5M/IyJQYPNhy633LcWEFrGhj10//Gju94O0H1+xqeht/O9hOJHE/EOb4g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796818821; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MEq408TRS3qHhcE9J4TreiAvTkOcDjE6FKyZ8F2Nu7I=; 
	b=nV3JeBa8NZBbNb/KcWpfW5k3wg1Ax4uRAPAetF6aYbXxseQR2I2Wrw0asyTgJ1DK/bpD35ajfFNOUwxv6VJFRi/ptbZHgTzrsOT0hx3iuLVxwWFNMplSvNpTV6FYu+Zo4mTJdQcUPScdJInrfFubplMRPAFJBhPN0NnifI4PJzk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Aj3ankQHD64nvNsq4dsth4oq3Vb48NXgqmLJO6hEBMe62AYHQV2RnhWMBcZYGhHuoshO0UQligUlGU5+ZMrMTm827f1HBzDA1Lc5oCbv58mdkoEIDDuqnaehN70Lq8Hpus2CudOIy7/wtwS9MT6AKQTEZHyukC/9tDKHUhvAOoI=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=MEq408TRS3qHhcE9J4TreiAvTkOcDjE6FKyZ8F2Nu7I=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796818818896196.34352368157352;
	Wed, 9 Dec 2026 04:20:18 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org,
	"Eric W . Biederman" <ebiederm@xmission.com>
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v4 1/5] setup: reject compatObjectFormat == objectFormat
Date: Wed,  9 Dec 2026 14:16:40 +0200
Message-ID: <20261209121644.277992-2-adrian.ratiu@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795455594.git.adrian.ratiu@collabora.com>
References: <cover.1795455594.git.adrian.ratiu@collabora.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When extensions.compatObjectFormat sets the same hash as the repo
object format, every command in a build with Rust aborts with:

  BUG: repository.c:204: hash_algo and compat_hash_algo match

This includes "git config", so the bad value can't be removed with
Git. It also happens with no extensions.objectFormat at all, when
compatObjectFormat is set to the default object format.

Check for this in verify_repository_format(), next to the other
repo format checks, and return an error instead.

The check runs before any of the Rust-only code. Builds without
Rust, which so far died because compatObjectFormat requires Rust,
now get the same error, so the test needs no RUST prereq.

Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
---
 setup.c                 |  7 +++++++
 t/t1302-repo-version.sh | 14 ++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/setup.c b/setup.c
index 186815c780..a97280cafe 100644
--- a/setup.c
+++ b/setup.c
@@ -918,6 +918,13 @@ int verify_repository_format(const struct repository_format *format,
 		return -1;
 	}
 
+	if (format->compat_hash_algo == format->hash_algo) {
+		strbuf_addf(err, _("'%s' is '%s', the same as the object format"),
+			    "extensions.compatObjectFormat",
+			    hash_algos[format->hash_algo].name);
+		return -1;
+	}
+
 	return 0;
 }
 
diff --git a/t/t1302-repo-version.sh b/t/t1302-repo-version.sh
index 69723b88ff..718dafc95c 100755
--- a/t/t1302-repo-version.sh
+++ b/t/t1302-repo-version.sh
@@ -98,6 +98,20 @@ abort 0 noop-v1
 allow 1 noop-v1
 EOF
 
+for hash in sha1 sha256
+do
+	test_expect_success "compatObjectFormat equal to objectFormat $hash" "
+		test_when_finished 'rm -rf same' &&
+		git init --object-format=$hash same &&
+		git -C same config set core.repositoryformatversion 1 &&
+		git -C same config set extensions.compatObjectFormat $hash &&
+		test_must_fail git -C same rev-parse --git-dir 2>err &&
+		test_grep \"'extensions.compatObjectFormat' is '$hash', the same as the object format\" err &&
+		git config unset --file=same/.git/config extensions.compatObjectFormat &&
+		git -C same rev-parse --git-dir
+	"
+done
+
 test_expect_success 'precious-objects allowed' '
 	git config core.repositoryFormatVersion 1 &&
 	git config extensions.preciousObjects 1 &&
-- 
2.56.1

