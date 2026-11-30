Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046337;
	b=QnWEmaevZhU09G0iczNfMLkxCdM+SpLGUEfurwWSIZNsGHkjNbK9HswupLepG1x7Ec+8
	 NtQvy7pOWF/2g6S3hp0w/yCKQZGYhaYZ7q+AxRb8Ou+u8s8w4LlftFxZSqB9gLmFgb1DA
	 vESTiwSX6pzgXNRcqrDeGJkjMIvDGQv6n7oBxctrbl3CfnoQfHooj9LRivVKB8Kw1tB7A
	 HDjMh4xMJvEAni5AIlkcr+NM5rgsFyLos8N6YYjD2FnTIKp7t0Oej69nDhZZOxhT8wAtp
	 nkg1yC+z+lJNhr+SEZS/Fw69O960g08P3J3SGAKOokWYO2rd+njkM7+08GNAqwj1etQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046337;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rOJiKOlcXISyGEIhGuu+f6DYy7WLq1uN4dcCqbQnGGk=;
	b=cpsKsmFwh7tmYtAoxAFAKfSld3eLicmCSR3yog13UvX0a9qi+P8bbJmKPoKI9iDl8M9s
	 90Uw8ui8fGxNgT2RuJAdfl1EnT+q5AZjfxvjDj5ffpIWsfVJtsB5MJtY+H4wabDZK26YZ
	 KAfOW7C6qUEmCrVVpfgq35HGZSyujYeAoieTRLuKMxf6ik22rr6yiojyQxPqmON6oKaFI
	 NEoL6KVbXcIzDv2JTI8JXuf5DvaqZavyrBpgzI1e7dtJ/ZkK5ZZyiFD8Lqvlom/jqDMFU
	 dgLv/NYUOs+m54d+8s4hz04ak/VHCZEkSj80F+8s9LzToma57oP9JS4I9yxGzU6p3Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=hHAHqr6j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69560606A336
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69560606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=hHAHqr6j
ARC-Seal: i=1; a=rsa-sha256; t=1796046324; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=B35N8J8r8XS/eKzBhx9n9YwGe/eOhfRLuTs+Vw5DPEQ5AEOf0ihND7BsSV/6yZ4zYPIL2V7JEw3QZUjTmLARLWTFF8WcrnGa4Zaqn+1ZSnwPDslDBCJcAYRgWgFtxfQXJcBtm9dAg4LQiLqpcXq4DYbWc10JllWr/jIOhRzetY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796046324; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rOJiKOlcXISyGEIhGuu+f6DYy7WLq1uN4dcCqbQnGGk=; 
	b=ae6/he3fXlf1MbzpmQi0ULNHx4YEVs7IFprH/zNnV9nmUzfnLjOsIune1nBcOW7+ZCDVnpi+obv5rzjI2gsOd18yWRL4M4nY15Dj4KiX5qiU6GegeL3ocSKpk6YoGqmYdlqiEGmWHs9UC++/C4rPIRsozX8KUpluxrrapw3CHaQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=hHAHqr6jAFzD0XXwRvViFTkkDJJZpP5kJq1ieU9FyTipQELDza+1tksqscM+/tj4j/qdt5cGSM8tnHcZnhC2q5Ka/tP961PgZMWnRqsnWB7BzkWA0+avqr6yVh1m79GSiKMB2JRAB8MEJ45UoXChkJGIJvSXMdwi7NOdospY7pw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=rOJiKOlcXISyGEIhGuu+f6DYy7WLq1uN4dcCqbQnGGk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796046323695308.3714489471796;
	Mon, 30 Nov 2026 05:45:23 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v3 4/4] object-file-convert: copy unknown commit headers unchanged
Date: Mon, 30 Nov 2026 15:43:25 +0200
Message-ID: <366b8c310dcf1f03046cae422e7ac5c0eb618c9d.1795455594.git.adrian.ratiu@collabora.com>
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

Make convert_commit_object() copy unknown headers and their
continuation lines unchanged, just like convert_commit_extra_headers(),
so both give the same compat object.

The author, committer, encoding and gpgsig headers were already copied
the same, so their separate cases are no longer needed.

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
 object-file-convert.c         | 29 +++++++++++++++++++----------
 t/t1016-compatObjectFormat.sh | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 52 insertions(+), 10 deletions(-)

diff --git a/object-file-convert.c b/object-file-convert.c
index af14cf8300..ae21eedc3d 100644
--- a/object-file-convert.c
+++ b/object-file-convert.c
@@ -223,17 +223,26 @@ static int convert_commit_object(struct repository *repo,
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
+			 * Copy all other headers unchanged. author, committer,
+			 * encoding and gpgsig hold no object IDs. For unknown
+			 * headers we can't tell, so copy them too, like
+			 * convert_commit_extra_headers() does when the commit
+			 * is written. Both must give the same compat object.
+			 *
+			 * This means that a header holding object IDs is
+			 * copied without converting them. Any such header added
+			 * to Git needs its own case above, like parent or
+			 * mergetag, and the same conversion in
+			 * convert_commit_extra_headers().
+			 *
+			 * The cases above match a header by its key alone, as
+			 * read_commit_extra_header_lines() does, so that e.g. a
+			 * "mergetag " line with nothing after the space is
+			 * still handled as a mergetag instead of being copied.
+			 */
+			strbuf_add(out, bufptr, (eol - bufptr) + 1);
 		}
 		/* Consume any trailing continuation lines */
 		bufptr = eol + 1;
diff --git a/t/t1016-compatObjectFormat.sh b/t/t1016-compatObjectFormat.sh
index 9cafcee509..4f5bb814ef 100755
--- a/t/t1016-compatObjectFormat.sh
+++ b/t/t1016-compatObjectFormat.sh
@@ -188,6 +188,37 @@ do
 		eval signedtag4_${hash}_oid=$(git hash-object -t tag -w ../${hash}_signedtag4)
 	'
 
+	test_expect_success "create a $hash commit with an unknown header" '
+		git cat-file commit $(commit2_oid $hash) >../${hash}_commit2 &&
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
+	test_expect_success "reject a $hash commit with an empty mergetag line" '
+		git cat-file tag committag >../${hash}_committag &&
+		{
+			sed -e "/^committer /q" ../${hash}_commit2 &&
+			echo "mergetag " &&
+			sed "s/^/ /" ../${hash}_committag &&
+			echo &&
+			echo message
+		} >../${hash}_emptymergetag &&
+		test_must_fail git hash-object -t commit -w ../${hash}_emptymergetag 2>err &&
+		test_grep "Failed to convert object" err
+	'
+
 	test_expect_success 'rev-parse maps oid of object borrowed from alternate' '
 		for repo in alt borrow
 		do
@@ -298,6 +329,8 @@ compare_oids 'blob' more "$more_sha1_oid" "$more_sha256_oid"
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

