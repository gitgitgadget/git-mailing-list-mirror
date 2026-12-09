Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818841;
	b=DBns66tECYH8DGLlwHdHaqtL070mELXCpfvmWv09cRvP+iXktabncmEfJg86Nm7hvuM/
	 vdXnGwLO/9vYmGUPUQNiTTZIDU+YZfPcuwqPdSpQcReL7XspKo9WwHrCHTgBhk7zXaUcr
	 5Z22Ke5np400rKD4+hELivpL8qYCQ+yKiy+GePb1uGMmLTgW4KXUPJeD4Q3tw17oKgwNN
	 E6O7Fh5dmg50AvTILRpA1U321MNqpvr8ExuR+6W6SUKpPYTx+Ois9ja+UuVjqKWjmpiO5
	 twDEFMAXoKyoijqp4rjNIBq4K1kdeE+qJMw8aPLL2LWanxTbJEeFBY8OjSyha0kW1wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818841;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UwvQIARRySsVV/IMT4bKL7D7i5y1d9eJDv3FHgCIsGQ=;
	b=tobgYEOeUWF20WycrGZTQ+EEguwIfD2MzU3Ln4+ezHUaYdlpRPuqnMi4b7v0rsxQ1+TG
	 7Ztu1OOLufki6yj8loApdIoTdrh0NrzrdkHo6CkFh+HJIW42NDNd+LyR44thUw92vE3DA
	 hPOb5V3ISTsilWm4Q8xDL+dmQQhZjjJ9pi/kjXfS7W5ak9wq9G7wFkisW+LTb4fut10PZ
	 7f9YhOObyFtqjRvzCiik9xKuxMKpv2raBw/wWOOaq0fRHkoUrzv4Z4R8AcrsKrgLxnRah
	 vV/DhbB268jWKkLmTi4B38YY7Q8TYNS9jeqZdbn6yU7hxEPNMjMZvRPrt5j8DwTfAbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=YPdTNDWT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
Received: from sender6-pp-e109.zoho.com (sender6-pp-e109.zoho.com [165.173.180.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DD3606A689
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DD3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=YPdTNDWT
ARC-Seal: i=1; a=rsa-sha256; t=1796818829; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ksFItix2l1mafkclIvPnzyhWvW5Cc8AUtF891WDTUxxeQaKWeRNOibZ3F43hoTh79/ygjGAcjGNr46NDxKaCqqeWtKaOE+lQdthcMcE723Ah+xXO1XuOEbZzujMjBRboWlfx35AT5ZLQNq3ZTld789NplfOLVXZsIFpzzfH9LPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796818829; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=UwvQIARRySsVV/IMT4bKL7D7i5y1d9eJDv3FHgCIsGQ=; 
	b=aiIBisJ4LMirIDTxJKM3fWIXTDdTldIW7fRrvP7TcUWtiZ4PtO22nc6hgRqLz+eGJ+4xWQgVH6wyAqbV6QYMRPb05nHjkGQupqUAeXHgNaoREsJHApWZNxwCl0cCpbzWr8QG7zRlzwXrPx4I0gx+GrFOMW1ZkmqFK0ZjjAoKhpE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=YPdTNDWTvpNhZa2Cz4xCXBRcd/ba3OHKI7Ot/h5+bHsIHvYWgcS/1iNdUdemOhkvDVIF6IzD1/uiqf5wd/uq8/x57ChMq8cxRYGpnnbFxQCKu3xDdd/aHwXitt76VjJnMZDSPlTJKn7n2ULS0NxAGvZwHjlsA3e8r2iuNZXgKPc=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=UwvQIARRySsVV/IMT4bKL7D7i5y1d9eJDv3FHgCIsGQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796818828516216.04355278520677;
	Wed, 9 Dec 2026 04:20:28 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org,
	"Eric W . Biederman" <ebiederm@xmission.com>
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v4 5/5] object-file-convert: copy unknown commit headers that hold no object ID
Date: Wed,  9 Dec 2026 14:16:44 +0200
Message-ID: <20261209121644.277992-6-adrian.ratiu@collabora.com>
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

In a repo with extensions.compatObjectFormat, Git converts commits
to the compat format in two places which disagree about headers they
don't know:

1. When a commit is created with commit_tree_extended(), as
   git-commit(1) does, convert_commit_extra_headers() copies unknown
   headers unchanged.

2. When an existing commit object is converted (git-hash-object(1) -w)
   or when it's read by its compat ID, convert_commit_object() fails
   on them instead.

So git-hash-object(1) refuses such a commit, while "git commit --amend"
records a compat ID for it that can't be read back:
   "Failed to convert object from sha256 to sha1".

The rejection was added in 08a45903cb (object-file-convert: convert
commits that embed signed tags, 2023-10-01). Git can't know what an
unknown header holds. It might hold an object ID that needs
converting, so convert_commit_object() rejects all of them.

Some tools rely on such headers though. Jujutsu, for example, writes
a "change-id" header in every commit, so none of its commits can be
converted.

Make both functions copy the headers they don't convert unchanged,
but fail on those whose key or value holds a lowercase hex string
exactly as long as an object ID, which would be left unconverted.
Both paths then give the same compat object or both fail.

This still lets jj's "change-id" through. The check can't catch object
IDs that are abbreviated or encoded in some other way, so any header
holding object IDs that is added to Git still needs its own conversion,
like parent and mergetag.

The author, committer, encoding and gpgsig headers hold no object IDs
and are copied without the check, so their separate cases are no
longer needed. Neither is the loop that copied continuation lines, as
every case now handles its own.

The "tree ", "parent " and "mergetag " cases match these headers by
their key alone since the previous commit, so a line with an empty or
bad value is still rejected instead of being copied. A "tree",
"parent" or "mergetag" line without a space is not one of these
headers to Git, so it is copied like any other unknown header, which
is also what convert_commit_extra_headers() does.

Alternatives considered:

 - Reject unknown headers in convert_commit_extra_headers() too.
   Both paths would then agree, but commits from tools that add
   their own headers could not be used in a compat repo.

 - Copy only headers known to hold no object IDs. Every tool would
   first need to get its headers added to that list.

 - Convert values that look like object IDs. Any other hex string
   could be taken for one, and Git shouldn't interpret headers it
   doesn't know.

 - Also reject lines that don't look like "<key> <value>". This would
   make the two paths disagree again, because
   convert_commit_extra_headers() copies such lines, so
   "git commit --amend" would record compat IDs that can't be read
   back.

Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
---
 commit.c                      |  7 +++
 object-file-convert.c         | 98 ++++++++++++++++++++++++++++-------
 object-file-convert.h         | 17 ++++++
 t/t1016-compatObjectFormat.sh | 55 ++++++++++++++++++++
 4 files changed, 159 insertions(+), 18 deletions(-)

diff --git a/commit.c b/commit.c
index c513762419..2c923de14a 100644
--- a/commit.c
+++ b/commit.c
@@ -1420,6 +1420,13 @@ static int convert_commit_extra_headers(const struct commit_extra_header *orig,
 			new->key = xstrdup("mergetag");
 			new->value = strbuf_detach(&out, &new->len);
 		} else {
+			if (check_commit_header_copyable(orig->key, strlen(orig->key),
+							 orig->value, orig->len,
+							 algo)) {
+				free(new);
+				free_commit_extra_headers(extra);
+				return -1;
+			}
 			new->key = xstrdup(orig->key);
 			new->len = orig->len;
 			new->value = xmemdupz(orig->value, orig->len);
diff --git a/object-file-convert.c b/object-file-convert.c
index 41c28caf49..5deb91dafd 100644
--- a/object-file-convert.c
+++ b/object-file-convert.c
@@ -147,6 +147,47 @@ static int convert_tag_object(struct repository *repo,
 	return 0;
 }
 
+/*
+ * Does buf hold a lowercase hex string of exactly "want" digits, like
+ * an object ID? buf must end with a NUL or a byte that isn't a hex
+ * digit, so that strspn() stops there.
+ */
+static int has_hex_string(const char *buf, size_t len, size_t want)
+{
+	const char *end = buf + len;
+
+	for (const char *p = buf; p < end; p++) {
+		size_t n = strspn(p, "0123456789abcdef");
+
+		if (n == want && p + n <= end)
+			return 1;
+		p += n;
+	}
+	return 0;
+}
+
+int check_commit_header_copyable(const char *key, size_t key_len,
+				 const char *value, size_t len,
+				 const struct git_hash_algo *algo)
+{
+	/* Headers that Git knows and that hold no object IDs */
+	static const char *const known[] = {
+		"author", "committer", "encoding", "gpgsig", "gpgsig-sha256",
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(known); i++)
+		if (strlen(known[i]) == key_len &&
+		    !memcmp(key, known[i], key_len))
+			return 0;
+
+	if (has_hex_string(key, key_len, algo->hexsz) ||
+	    has_hex_string(value, len, algo->hexsz))
+		return error(_("cannot convert commit header '%.*s': "
+			       "it looks like it holds an object ID"),
+			     (int)key_len, key);
+	return 0;
+}
+
 static int convert_commit_object(struct repository *repo,
 				 struct strbuf *out,
 				 const struct git_hash_algo *from,
@@ -225,27 +266,48 @@ static int convert_commit_object(struct repository *repo,
 			strbuf_release(&tag);
 			strbuf_release(&new_tag);
 		}
-		else if (((bufptr + 7) < tail) && !memcmp(bufptr, "author ", 7))
-			strbuf_add(out, bufptr, (eol - bufptr) + 1);
-		else if (((bufptr + 10) < tail) && !memcmp(bufptr, "committer ", 10))
-			strbuf_add(out, bufptr, (eol - bufptr) + 1);
-		else if (((bufptr + 9) < tail) && !memcmp(bufptr, "encoding ", 9))
-			strbuf_add(out, bufptr, (eol - bufptr) + 1);
-		else if (((bufptr + 6) < tail) && !memcmp(bufptr, "gpgsig", 6))
-			strbuf_add(out, bufptr, (eol - bufptr) + 1);
 		else {
-			/* Unknown line fail it might embed an oid */
-			return -1;
+			/*
+			 * Copy all other headers unchanged, unless they look
+			 * like they hold an object ID that would be left
+			 * unconverted. convert_commit_extra_headers() does the
+			 * same check when the commit is written, so both give
+			 * the same compat object or both fail.
+			 *
+			 * The check can't catch an object ID that is encoded
+			 * in some other way. Any header holding object IDs
+			 * that is added to Git needs its own case above, like
+			 * parent or mergetag, and the same conversion in
+			 * convert_commit_extra_headers().
+			 *
+			 * The cases above match a header by its key alone, as
+			 * read_commit_extra_header_lines() does, so that e.g. a
+			 * "mergetag " line with nothing after the space is
+			 * still handled as a mergetag instead of being copied.
+			 */
+			const char *key_end = memchr(bufptr, ' ', eol - bufptr);
+			const char *value, *end = eol + 1;
+
+			/* Include the continuation lines in the check */
+			while ((end < tail) && (*end == ' ')) {
+				const char *next = memchr(end, '\n', tail - end);
+				if (!next)
+					return error(_("bad %s in commit"), "continuation");
+				end = next + 1;
+			}
+
+			if (!key_end)
+				key_end = eol;
+			value = key_end < eol ? key_end + 1 : eol;
+			if (check_commit_header_copyable(bufptr, key_end - bufptr,
+							 value, end - value, from))
+				return -1;
+
+			strbuf_add(out, bufptr, end - bufptr);
+			eol = end - 1;
 		}
-		/* Consume any trailing continuation lines */
+		/* The cases above consumed or rejected any continuation lines */
 		bufptr = eol + 1;
-		while ((bufptr < tail) && (*bufptr == ' ')) {
-			eol = memchr(bufptr, '\n', tail - bufptr);
-			if (!eol)
-				return error(_("bad %s in commit"), "continuation");
-			strbuf_add(out, bufptr, (eol - bufptr) + 1);
-			bufptr = eol + 1;
-		}
 	}
 	if (bufptr < tail)
 		strbuf_add(out, bufptr, tail - bufptr);
diff --git a/object-file-convert.h b/object-file-convert.h
index 9b3cc5e533..b5f7a7d245 100644
--- a/object-file-convert.h
+++ b/object-file-convert.h
@@ -10,6 +10,23 @@ struct strbuf;
 int repo_oid_to_algop(struct repository *repo, const struct object_id *src,
 		      const struct git_hash_algo *to, struct object_id *dest);
 
+/*
+ * When a commit is converted to another hash algorithm, the headers
+ * that Git doesn't convert are copied unchanged. Check whether the
+ * header "key" with the given value can be copied like that.
+ *
+ * Return 0 if the header is known to hold no object ID, or if neither
+ * its key nor its value contains a lowercase hex string of exactly
+ * algo->hexsz digits. Otherwise the header looks like it holds an
+ * object ID that would be left unconverted, so return an error.
+ *
+ * The value may hold continuation lines, with or without their leading
+ * space.
+ */
+int check_commit_header_copyable(const char *key, size_t key_len,
+				 const char *value, size_t len,
+				 const struct git_hash_algo *algo);
+
 /*
  * Convert an object file from one hash algorithm to another algorithm.
  * Return -1 on failure, 0 on success.
diff --git a/t/t1016-compatObjectFormat.sh b/t/t1016-compatObjectFormat.sh
index d090beb37e..2bede0e2b0 100755
--- a/t/t1016-compatObjectFormat.sh
+++ b/t/t1016-compatObjectFormat.sh
@@ -234,6 +234,59 @@ do
 		test_grep "bad parent in commit" err
 	'
 
+	test_expect_success "create a $hash commit with an unknown header" '
+		awk "{ print } /^committer / { print \"x-unknown one\"; print \" two\" }" \
+			<../${hash}_commit2 >../${hash}_unknownheader &&
+		oid=$(git hash-object -t commit -w ../${hash}_unknownheader) &&
+		eval unknownheader_${hash}_oid=$oid &&
+		git branch unknownheader $oid
+	'
+
+	test_expect_success "amend a $hash commit with an unknown header" '
+		git checkout unknownheader &&
+		git commit --amend -m "Amend a commit with an unknown header" &&
+		git cat-file commit HEAD >actual &&
+		test_grep "^x-unknown one$" actual &&
+		oid=$(git rev-parse HEAD) &&
+		eval unknownheader2_${hash}_oid=$oid
+	'
+
+	test_expect_success "reject a $hash commit with an unknown header holding an object ID" '
+		oid=$(commit2_oid $hash) &&
+		awk "{ print } /^committer / { print \"x-related $oid\" }" \
+			<../${hash}_commit2 >../${hash}_oidheader &&
+		test_must_fail git hash-object -t commit -w ../${hash}_oidheader 2>err &&
+		test_grep "cannot convert commit header .x-related.: it looks like it holds an object ID" err &&
+
+		awk "{ print } /^committer / { print \"x-related one\"; print \" $oid two\" }" \
+			<../${hash}_commit2 >../${hash}_oidcontinuation &&
+		test_must_fail git hash-object -t commit -w ../${hash}_oidcontinuation 2>err &&
+		test_grep "cannot convert commit header .x-related.: it looks like it holds an object ID" err
+	'
+
+	test_expect_success "copy a $hash commit header holding hex that is not an object ID" '
+		oid=$(commit2_oid $hash) &&
+		short=$(echo $oid | cut -c2-) &&
+		upper=$(echo $oid | tr a-f A-F) &&
+		awk "{ print } /^committer / { print \"x-short $short\"; print \"x-long ${oid}0\"; print \"x-upper $upper\" }" \
+			<../${hash}_commit2 >../${hash}_hexheader &&
+		git hash-object -t commit -w ../${hash}_hexheader
+	'
+
+	test_expect_success "refuse to amend a $hash commit with an unknown header holding an object ID" '
+		test_when_finished "rm -rf ../${hash}_plain" &&
+		git clone --no-local . ../${hash}_plain &&
+		oid=$(git -C ../${hash}_plain hash-object -t commit -w ../${hash}_oidheader) &&
+		git -C ../${hash}_plain branch oidheader $oid &&
+
+		# index-pack does not convert the objects it receives
+		git -c fetch.unpackLimit=1 fetch ../${hash}_plain oidheader:oidheader &&
+		git checkout oidheader &&
+		test_must_fail git commit --amend -m "Amend a commit with an object ID header" 2>err &&
+		test_grep "cannot convert commit header .x-related.: it looks like it holds an object ID" err &&
+		test_cmp_rev oidheader HEAD
+	'
+
 	test_expect_success 'rev-parse maps oid of object borrowed from alternate' '
 		for repo in alt borrow
 		do
@@ -344,6 +397,8 @@ compare_oids 'blob' more "$more_sha1_oid" "$more_sha256_oid"
 compare_oids 'blob' another "$another_sha1_oid" "$another_sha256_oid"
 compare_oids 'tree' tree2 "$tree2_sha1_oid" "$tree2_sha256_oid"
 compare_oids 'commit' commit2 "$commit2_sha1_oid" "$commit2_sha256_oid"
+compare_oids 'commit' unknownheader "$unknownheader_sha1_oid" "$unknownheader_sha256_oid"
+compare_oids 'commit' unknownheader2 "$unknownheader2_sha1_oid" "$unknownheader2_sha256_oid"
 compare_oids GPG2 'tag' signedtag2 "$signedtag2_sha1_oid" "$signedtag2_sha256_oid"
 compare_oids GPG2 'commit' signedcommit2 "$signedcommit2_sha1_oid" "$signedcommit2_sha256_oid"
 compare_oids GPG2 'commit' signedcommit3 "$signedcommit3_sha1_oid" "$signedcommit3_sha256_oid"
-- 
2.56.1

