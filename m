Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046334;
	b=vm8fMn+VS5usJJMSXvmRffkb6XVLfe6mDiwisCLJeQuh/mmBhR9ICx39RUyAVc01VsxQ
	 VWuGscSZ5E5gdvbIG9FK5gaU+fX+XWGbh5AGMYxWs2NxiNIIaFmeCyvpU6c+n+WnzRIvO
	 KNRhCH7CydD/8BMwXnII3M3ULWBRBr+FS5PhmzAFQ1o65bL3Jy0zHPo9/mNkrzt2Uq1lc
	 hQqf0bJhNqbnCOmpWMnw3xokOWQ9EvBkvM915zoHu4U/Q4EJogBMhnuF6VKUfc4SuC5qk
	 2J34Vpsu6MrO/nDe2eY/fh6cf1FWj+VwBav58ZM3we2KNTpx6hu7rzpeYDvQNmGER+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046334;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MEq408TRS3qHhcE9J4TreiAvTkOcDjE6FKyZ8F2Nu7I=;
	b=NoCz865rsuf5jZvhlf3KsvKhXr5smaPapTIWbG9Dux2+/GMOapmBVk0ZScahiAu+VrMg
	 2pQ24Fj5cqlzyxaefeIZ+KfmzkYdViR4aytTTkzFAZcbynXFffyblONpKq4ltaGhrOg+n
	 lZPDMZ464cemUd+zpEwHlGITU0dgsfvd8J783yH1Q/nOpKleSlxDepcjtG+6ah1wn1jIm
	 oFtxJflYTHpAITdpnEymO6jvssK6wYdUB+mny7aQMSttw1f6+1jNHS8v0Z3ZPiBsI/w+9
	 ng2wuQqc8uBCJ3NX5dBCu3yGlB/cnsIeq9qqUXwd7V6V3JeGfbkNmr+DsYgOn1sDyrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=hEhB5RGx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EBA606A335
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EBA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=hEhB5RGx
ARC-Seal: i=1; a=rsa-sha256; t=1796046318; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Q2xljVPI9ujNElOodbl1rr1ISTOpb7GdgzGmXmFIk58RADkkAeTJM3nBF/eX4KhgO6ybBayyE33nsNqbI72m0R8At9TBszYt1SJyUX5evvy2/kfoP1x+NLVuYfFYRiGgQvqYP4/26W4Uq2XpTApTKDuv9T9lHIKOj6Yp6DHw4yU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796046318; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MEq408TRS3qHhcE9J4TreiAvTkOcDjE6FKyZ8F2Nu7I=; 
	b=dabZJ+/LIlwg3Br3BL3Sp1Uq2+6vsplhzer92KYBtrwgM/s0MhIVM10Mp1nILNa9UotLgyuDYSLQzB4pJLJlEIP5A2k4XXnMCBDenfYleMHJEQMJFZdFJZOKlng8FIQsYtzy1hdtCYITSjkdUJIRbZ/OZcXrCUnQ4ypPcSVmF+4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=hEhB5RGx0qpJLasF5DXtMRZwFENhTTbuA+ZZLAPrYZ3TbTcIXAeDtgEckltlFLrN6WVzYsPsr2X79U7TFxZVB3i2kywdskvIsvgMfTkCa7qrdqqccE7HIvuIDUs98z1UGOqW/mCMA1v73AbXI+YvitpssHRuVNuMGCH11a5zZ98=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=MEq408TRS3qHhcE9J4TreiAvTkOcDjE6FKyZ8F2Nu7I=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796046315949900.0597899889333;
	Mon, 30 Nov 2026 05:45:15 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v3 1/4] setup: reject compatObjectFormat == objectFormat
Date: Mon, 30 Nov 2026 15:43:22 +0200
Message-ID: <f74a0fd67af600f45bdb7560253c747aab073c65.1795455594.git.adrian.ratiu@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795455594.git.adrian.ratiu@collabora.com>
References: <cover.1794932695.git.adrian.ratiu@collabora.com> <cover.1795455594.git.adrian.ratiu@collabora.com>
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

