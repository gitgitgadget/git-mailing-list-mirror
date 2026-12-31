Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703676;
	b=x5ZnXYdtTQVH03/9IFCuGKntBBz1kosKgBWJUgYD3tzhLXE249c2rCPRkfsU0gWXLuCw
	 n1gb8R1VfcD/KDXwKttD+TwrB1G+NCP40BwDuVPmsa7ka7sNRHl0U7o3ww01eoM/gQVuk
	 VYRwruG62TFCOVcb2p0+sH0r02jLeVhQjRXXPR5zDqoktsrcQDOMZf/gAMdTg57HdRSC/
	 HryFBhMNK1L9+u9kcF/4tMcrX5u/3sUqbLTdWPw/a6elvmJ57aWxG90wJ68ododCAFNGP
	 7/+D5mar9Xjygcdu5w8FLrLMot56GIBT79xNY4Ymb60TzfFJkJflXlbmC5dN/nfaHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703676;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Dh6uZrT1erHmGLNOMol0ZNFGQwrYSkweFU1f+0L8IoE=;
	b=eSPXXsRtWmLmSC++CWH5AxwnY9948P/Rne5dcOa1ZafCp4ZySiktQwzBt/YOQKO5kzUY
	 QU8S4t2VqWc9Ituhn0IJ1vgcyVP0hiucX9OC0hzowK2KcNvPmmadakOEwdrPaB3KF42Ja
	 4Eu3g57vyKP0L5rd4IEnbo78Pxtw9rAU/SjXYO8OfBxlPB1oXkuK8cBTsLgFZyX0x+KmK
	 JrOGBFm5qiz58G5PxMIdChDH1pHlaMVIL4C9IqJih7cLFmy69GVu9jCUTxRFHup+y0oy2
	 lRcf1QB/z87vdSOTC9Fft4JDyLOH6F7L/D72jgf18rQWxt9/odsffrZazqMFKtmpA0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aigeus.net;
	spf=pass smtp.mailfrom=aigeus.net;
	dkim=pass header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=QaRRqGqW;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98771606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 07:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98771606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aigeus.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aigeus.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=QaRRqGqW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aigeus.net;
	s=protonmail2; t=1798703673; x=1798962873;
	bh=Dh6uZrT1erHmGLNOMol0ZNFGQwrYSkweFU1f+0L8IoE=;
	h=From:To:Subject:Date:Message-ID:From:To:Cc:Date:Subject:Reply-To:
	 Feedback-ID:Message-ID:BIMI-Selector;
	b=QaRRqGqWUUtcvtMcBy0ge5YYXhVU6e7mA2tnab/XXD5MIJQtA2uIW8f8tihaiKOeW
	 xwtWQtoPqjMJwCWVxENR5c1uNKhEv1kaZ+g6PFggjdLZJlLHvj6fZm0fTt/ZC17LDc
	 8mI6WH1QYWtiphrP6oJE7bYcMzZBo6NNrYwgvMs1IUGcBjloe0ErF8VsOS+M7QGRXJ
	 JKjw107zsDDQlyU1qk3WqnQRMFF45VOrw26kJHayP1nG3epdH5NtmlepJAZJZIAyUc
	 Mr1XuEEcGvWYaeFq/bwSGeaTEmz159qLSwMX0F3+Haw+iOoggukR1N193TxUsjmV84
	 NjpHXBED68ftg==
X-Pm-Submission-Id: 4k0K3C62Y7z1DDLP
From: "Aigeus" <info@aigeus.net>
To: git@vger.kernel.org
Subject: [PATCH] reftable/table: release block on first-key decoding error
Date: Thu, 31 Dec 2026 10:54:09 +0300
Message-ID: <20261231105409.2d08e36f2273@aigeus.net>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

table_iter_seek_linear() copies the iterator and reads the next block
into that copy.  When reftable_block_first_key() then fails to decode
the block's first key, the function jumps to the cleanup label without
releasing the block it just read, leaking the block buffer.  The
success paths below already call table_iter_block_done(); do the same on
the error path.

Add a unit test that writes a two-block ref table, corrupts the first
key of the second block so that decoding it fails, and seeks past it.
With a leak-detecting build (SANITIZE=leak) the test reports the leaked
block before the fix and is clean after it.

Signed-off-by: Aigeus <info@aigeus.net>
---
 reftable/table.c                |  4 ++-
 t/unit-tests/u-reftable-table.c | 50 +++++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/reftable/table.c b/reftable/table.c
index ea1e410684..4d1b868e50 100644
--- a/reftable/table.c
+++ b/reftable/table.c
@@ -325,8 +325,10 @@ static int table_iter_seek_linear(struct table_iter *ti,
 			break;
 
 		err = reftable_block_first_key(&next.block, &got_key);
-		if (err < 0)
+		if (err < 0) {
+			table_iter_block_done(&next);
 			goto done;
+		}
 
 		if (reftable_buf_cmp(&got_key, &want_key) > 0) {
 			table_iter_block_done(&next);
diff --git a/t/unit-tests/u-reftable-table.c b/t/unit-tests/u-reftable-table.c
index 1e4378b2eb..d497d91243 100644
--- a/t/unit-tests/u-reftable-table.c
+++ b/t/unit-tests/u-reftable-table.c
@@ -295,3 +295,53 @@ void test_reftable_table__new_with_truncated_table(void)
 
 	reftable_buf_release(&buf);
 }
+
+void test_reftable_table__seek_invalid_first_key(void)
+{
+	struct reftable_ref_record refs[20] = { 0 };
+	struct reftable_write_options opts = { .block_size = 256 };
+	struct reftable_block_source source = { 0 };
+	struct reftable_ref_record ref = { 0 };
+	struct reftable_iterator it = { 0 };
+	struct reftable_table *table;
+	struct reftable_buf buf = REFTABLE_BUF_INIT;
+	char names[ARRAY_SIZE(refs)][24];
+	size_t off;
+
+	for (size_t i = 0; i < ARRAY_SIZE(refs); i++) {
+		xsnprintf(names[i], sizeof(names[i]), "refs/heads/branch-%02d",
+			  (int)i);
+		refs[i].refname = names[i];
+		refs[i].update_index = i + 1;
+		refs[i].value_type = REFTABLE_REF_VAL1;
+		cl_reftable_set_hash(refs[i].value.val1, i, REFTABLE_HASH_SHA1);
+	}
+
+	cl_reftable_write_to_buf(&buf, refs, ARRAY_SIZE(refs), NULL, 0,
+				 REFTABLE_HASH_SHA1, &opts);
+
+	/*
+	 * The small block size makes the ref section span several blocks.
+	 * Corrupt the prefix length of the first key in the second block so
+	 * that decoding the key of the block that the seek reads fails.
+	 * Seeking past the first block must release that block instead of
+	 * leaking it.
+	 */
+	off = opts.block_size + 4;
+	cl_assert(buf.len > off);
+	cl_assert_equal_i((unsigned char) buf.buf[opts.block_size],
+			  REFTABLE_BLOCK_TYPE_REF);
+	cl_assert_equal_i((unsigned char) buf.buf[off], 0);
+	buf.buf[off] = 1;
+
+	block_source_from_buf(&source, &buf);
+	cl_must_pass(reftable_table_new(&table, &source, "name"));
+
+	cl_assert_equal_i(reftable_table_init_ref_iterator(table, &it), 0);
+	cl_assert(reftable_iterator_seek_ref(&it, "refs/heads/branch-19") < 0);
+
+	reftable_ref_record_release(&ref);
+	reftable_iterator_destroy(&it);
+	reftable_table_decref(table);
+	reftable_buf_release(&buf);
+}
-- 
2.98.0
