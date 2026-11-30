Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.107
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046333;
	b=xZp0UrfxzGBrXs7F7/s1hJ6DrhssHXhO9ZQrCVdKdn+37p1asXzQNOMYIlKdFSPPYb5O
	 1ybxE9JWKugnv+IDuDY3bXQkvnqDW9nwKlTIyDs8pGWwG6OFpdcCJH2IRxNicmFO/Hvyy
	 rdBTqVERmmetLeLBa33VjLyDpjTfKKP/IndgFX33kVD3MX0L43K+XTCvXlReGxQzf+3mH
	 +WCIVevozLZFzl8Sdsi+PmkbG8M8sxq3qQXgW190tZ/DjZJbJ8vLJCR3jBt3ouhOwt1Ux
	 uWVnOXJjexiBv66rJfYvLOiHjVfo6tQhkXh7OC5FhDpSsEk/7dC3hgOsuF3eoM1KJkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046333;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2VktqosAOuVNNroXKrI12mRiPOvyuOkvKTXqIdN1TlQ=;
	b=KGJBC0Y3SEgEptisAehr91Dz61pPd531Ry5p5yRbK7LP6yT6RMGJJXeNYmUw3pGvqXKS
	 p5c9+9uPylu7478qhZT1k1wWT5BYqEYTi6OcWEft2YAUKjMCxrzn3+mXG9iJCDsNWwoza
	 4hv1egGBWgL7xLGDAzw5GTDbtdBDDFcbBezc2HyrcK6XUzgGTtR2/1oi5lZSrdwGPfPFM
	 mCwbSMFOnwekUBbKbkTUYOZA5n40vmc3yZbBJG3a81Jt71KKFgx9tjIMap28sgU97aPqr
	 Rd6KKmXQa6OhPEttM7YoGOBU+IN6BHf/rNWNjMtszVw/Dg6E6zUPjgER3VPKINz3uPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZoaflrfA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.107
Received: from sender6-pp-e107.zoho.com (sender6-pp-e107.zoho.com [165.173.180.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DA7606A32A
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DA7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZoaflrfA
ARC-Seal: i=1; a=rsa-sha256; t=1796046320; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Zbw4l1OK9eGmP0E07DGtNvD5NnP7PrOyGVDTZkHFa5UNzaPtN//QkxrLN+SefdY2x1+f2OOvKmI40YwUQ227tO6eE4+Z6vFTqsyOZD1m0qIkHl6h9KysA046I65jCp+xuaAIJwoezNK9AtovITsIlC395ZLK8ng0qmldsjtiIrM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796046320; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2VktqosAOuVNNroXKrI12mRiPOvyuOkvKTXqIdN1TlQ=; 
	b=VGoJ27FgYNHcnmVX/QEQBroVv2hz9kiORUCTAnp88kzm2CRbY9tedzpRRHFouehbnSGY5THSeOelPmqlvWsfJYTiuRSO6QNQ//T8Q8jVyw38ozhq+P4RaiIiBPlXW4PKjAFrRnpvlKOIexnvozZase6oVnzrncGCeKKmvnt4ZW0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=ZoaflrfA8ryKDthEF3CUc1e5XMYfPRvanitHoIGb72ddo9qX0up2XH0qAUEK8i9JA3RYdSgo59HtCOTNc6gRExB4dgj3HPx3xGR5X4URkHFbfQQGHLH0UPRTnaoyxt43uK2PmkkSX1SrA8ZRhaBT4D0iT8cE9spZNq0yErgtRzY=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=2VktqosAOuVNNroXKrI12mRiPOvyuOkvKTXqIdN1TlQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179604631870236.53849377290226;
	Mon, 30 Nov 2026 05:45:18 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v3 2/4] rev-parse: die when --output-object-format cannot map an object
Date: Mon, 30 Nov 2026 15:43:23 +0200
Message-ID: <5d5527aa404ecf02017dcc132c0a2879f8718c39.1795455594.git.adrian.ratiu@collabora.com>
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

"git rev-parse --output-object-format=<compat-format>" should print
the compat ID of an object when extensions.compatObjectFormat is
enabled.

Git however doesn't record a compat ID for every object, e.g. for
objects received by a fetch that goes through index-pack.
For such objects, rev-parse silently prints the wrong ID: it prints
the storage ID where the compat ID is expected and exits with 0.

This happens because rev-parse ignores the repo_oid_to_algop() return
value. When no mapping is found, that function fails and leaves the
ID unchanged, so the storage ID is what gets printed.

Fix it to die with the same message as pack-objects. The other callers
of repo_oid_to_algop() already check its result.

Note that this covers every argument that names a single object,
e.g. "git rev-parse --output-object-format=sha1 main next".
Arguments that rev-parse expands into several objects, like the
"A..B" and "A...B" ranges or the "rev^!", "rev^@" and "rev^-"
shorthands, are printed by code that ignores the output format, so
they still print storage IDs. Fixing that would be a bigger change,
so it is left for a future series.

Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
---
 builtin/rev-parse.c  |  8 +++++---
 t/t1500-rev-parse.sh | 14 ++++++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/builtin/rev-parse.c b/builtin/rev-parse.c
index d2154eac8d..f4b5a31aff 100644
--- a/builtin/rev-parse.c
+++ b/builtin/rev-parse.c
@@ -1171,9 +1171,11 @@ int cmd_rev_parse(int argc,
 		}
 		if (!repo_get_oid_with_flags(the_repository, name, &oid,
 					     flags)) {
-			if (output_algo)
-				repo_oid_to_algop(the_repository, &oid,
-						  output_algo, &oid);
+			if (output_algo &&
+			    repo_oid_to_algop(the_repository, &oid,
+					      output_algo, &oid) < 0)
+				die(_("cannot map object %s to %s"),
+				    oid_to_hex(&oid), output_algo->name);
 			if (verify)
 				revs_count++;
 			else
diff --git a/t/t1500-rev-parse.sh b/t/t1500-rev-parse.sh
index 30bf8a4d0a..a945f421da 100755
--- a/t/t1500-rev-parse.sh
+++ b/t/t1500-rev-parse.sh
@@ -241,6 +241,20 @@ test_expect_success RUST 'rev-parse --show-object-format in repo with compat mod
 	)
 '
 
+test_expect_success RUST 'rev-parse --output-object-format with unmapped object' '
+	test_when_finished "rm -rf unmapped" &&
+	git init --object-format=sha256 unmapped &&
+	# write the object before enabling compat, so it gets no compat mapping
+	oid=$(echo unmapped | git -C unmapped hash-object -w --stdin) &&
+	git -C unmapped config set extensions.compatObjectFormat sha1 &&
+	echo $oid >expect &&
+	git -C unmapped rev-parse --output-object-format=sha256 $oid >actual &&
+	test_cmp expect actual &&
+	test_must_fail git -C unmapped rev-parse --output-object-format=sha1 $oid >actual 2>err &&
+	test_must_be_empty actual &&
+	test_grep "cannot map object $oid to sha1" err
+'
+
 test_expect_success 'rev-parse --show-ref-storage-format' '
 	test_detect_ref_format >expect &&
 	git rev-parse --show-ref-storage-format >actual &&
-- 
2.56.1

