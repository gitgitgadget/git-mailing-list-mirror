Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818839;
	b=J2ZdL4/dEJ/soiwjxbDVyLkON6pkPSoXFD6k+l0AFIzWFtB08vdSpQ8u8rF5sAwmFmFb
	 jdX1itb/eV1jGoYCQcdj4oJwCu0qe8VSeY6ZfAlMJYkfY6GoTkYZ3lg7xmDYqwC7H3/Cn
	 edhCf1b5Bw29+UN/LQ+d/pNMwZ9d7CU9yIIUgxknZwj1s1fZFTwI18GtBhZJOA7B6YT+M
	 FYh5jC4YrxTPUfVf9SfAl5T0Jjq+yfMf/dIF4dlYz6ZKSlaPoeTkYzc+FNJhDtSzUPE6b
	 ALbawgdWMf7KaHUhM6qVPUaHEULUiKpusBuBni2ssfZoR28rmPk5iPNrgD4L2uw5kCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nCIwmQawuyPXIMGdPRCI1CkdJ1rAaU5KAw+zAAmp+jY=;
	b=0SQ8ptDUMDW75oEA84c/RzW01nQd8oOSe7COMX75tY7LP4STFUq4uANDnR929gZm4Ujt
	 hqsKL8/3CBEgeaXGCTbGu5U1O7EQma9amhNigLkT8H8iL44V0YQQoFl3rFf2xOovfp85C
	 48ZpXz0k5vAal2WXeR7xeRe+b/YXaPlYAZjB4HptQyFnP+jfIfonSw4OXLMYrQbnhQqWb
	 5aJJ3W6+xKHD0LZ2tuF6U3/5sk46Nk+kD9O3TUEJhon0kxpwb1mJaeZM84kakzE1uJEo7
	 4+roFzlJ2xTlJggsArjt/KAuHrErlC4NwHMT2xhKXuTouHx6i0korSj0wIlHbPTAviw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=NfLZQF79;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39154606A336
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39154606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=NfLZQF79
ARC-Seal: i=1; a=rsa-sha256; t=1796818827; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BB2CoY4560OnFoHINTSDv3Y6V9TwbTt3NX9onWUbSkGO1GMDZat1BPYMdLnhVh2Lh4IQDHIQCsHHFf2lrNf5lGpzMoVqwoncqVqv2ww4HxJIpEq9anPy9oSrzjikD6p16aAGskDIyDVt7l8524nvFaAFqjb8vUOPQSy1C1g7F8g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796818827; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nCIwmQawuyPXIMGdPRCI1CkdJ1rAaU5KAw+zAAmp+jY=; 
	b=L9rxtGygjC+hTI/m2oMKebU5JulLL3jjxRbwMKM4uaW/1JxOrUa27nQ1geSRbk8F2Ku/kfgJUjfQS4wyoJ3jpFlecAPjvNCTfYJdx3nWJvyNDXNMsDst7sc/lPdwQrcn2D9y9++QYXhg+TfbiHLkrnqhs+s1P5cTOIOZK8yyPR8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=NfLZQF79BPW/t569+0+kBfrPhriwGdyedm7qMGlOfJjUPl5jB0Lun7Qje8hHIevGcgJHZONum/qFEqdXfFBqL17pS6C5wQW/nFbbr/mRHBX19RgDmo/ZxFNzSbJnm9LWHcKzNnQ8sQQmmou8/foPd2yJwpKPDhyxxMMovomILzI=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=nCIwmQawuyPXIMGdPRCI1CkdJ1rAaU5KAw+zAAmp+jY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796818826171373.6036304165127;
	Wed, 9 Dec 2026 04:20:26 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org,
	"Eric W . Biederman" <ebiederm@xmission.com>
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v4 4/5] object-file-convert: match tree, parent and mergetag headers by key
Date: Wed,  9 Dec 2026 14:16:43 +0200
Message-ID: <20261209121644.277992-5-adrian.ratiu@collabora.com>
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

convert_commit_object() only enters the "tree ", "parent " and
"mergetag " cases when something follows the space.

A line like "parent \n" falls through to the final "else", which
rejects any line it does not know.

The next commit makes that "else" copy unknown lines unchanged, unless
they look like they hold an object ID. An empty "tree " or "parent "
line holds none, so it would be copied into the compat object instead
of being rejected.

Also, convert_commit_extra_headers() matches headers by their key, so
it handles an empty "mergetag " line, whose tag starts on the next
line, as a mergetag. convert_commit_object() should do the same,
instead of handling it as an unknown header.

Use "<=" instead of "<", so that these lines enter their own case and
are rejected there.

An empty "tree " or "parent " fails the length check before
parse_oid_hex_algop() is reached. An empty "mergetag " leaves a tag
that doesn't start with "object ", which convert_tag_object() rejects.

This doesn't change behaviour: these lines are rejected as before,
only now with an error saying why, e.g. "bad parent in commit".

Add tests that check for these errors. git-hash-object(1) runs fsck on
the commit, which rejects empty "tree " and "parent " lines, so those
tests use --literally to skip fsck and reach the conversion.

Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
---
 object-file-convert.c         |  6 +++---
 t/t1016-compatObjectFormat.sh | 25 +++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/object-file-convert.c b/object-file-convert.c
index 2987c8bbac..41c28caf49 100644
--- a/object-file-convert.c
+++ b/object-file-convert.c
@@ -167,7 +167,7 @@ static int convert_commit_object(struct repository *repo,
 		if (!eol)
 			return error(_("bad %s in commit"), "line");
 
-		if (((bufptr + 5) < eol) && !memcmp(bufptr, "tree ", 5))
+		if (((bufptr + 5) <= eol) && !memcmp(bufptr, "tree ", 5))
 		{
 			if (((bufptr + tree_entry_len) != eol) ||
 			    parse_oid_hex_algop(bufptr + 5, &oid, &p, from) ||
@@ -180,7 +180,7 @@ static int convert_commit_object(struct repository *repo,
 					     "tree", oid_to_hex(&oid));
 			strbuf_addf(out, "tree %s\n", oid_to_hex(&mapped_oid));
 		}
-		else if (((bufptr + 7) < eol) && !memcmp(bufptr, "parent ", 7))
+		else if (((bufptr + 7) <= eol) && !memcmp(bufptr, "parent ", 7))
 		{
 			if (((bufptr + parent_entry_len) != eol) ||
 			    parse_oid_hex_algop(bufptr + 7, &oid, &p, from) ||
@@ -194,7 +194,7 @@ static int convert_commit_object(struct repository *repo,
 
 			strbuf_addf(out, "parent %s\n", oid_to_hex(&mapped_oid));
 		}
-		else if (((bufptr + 9) < eol) && !memcmp(bufptr, "mergetag ", 9))
+		else if (((bufptr + 9) <= eol) && !memcmp(bufptr, "mergetag ", 9))
 		{
 			struct strbuf tag = STRBUF_INIT, new_tag = STRBUF_INIT;
 
diff --git a/t/t1016-compatObjectFormat.sh b/t/t1016-compatObjectFormat.sh
index 115cb47b7f..d090beb37e 100755
--- a/t/t1016-compatObjectFormat.sh
+++ b/t/t1016-compatObjectFormat.sh
@@ -209,6 +209,31 @@ do
 		done
 	'
 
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
+		test_grep "bogus tag object" err
+	'
+
+	# fsck rejects these lines, so skip it with --literally to reach
+	# the conversion.
+	test_expect_success "reject a $hash commit with an empty tree or parent line" '
+		sed -e "1s/^tree .*/tree /" ../${hash}_commit2 >../${hash}_emptytree &&
+		test_must_fail git hash-object --literally -t commit -w ../${hash}_emptytree 2>err &&
+		test_grep "bad tree in commit" err &&
+
+		sed -e "s/^parent .*/parent /" ../${hash}_commit2 >../${hash}_emptyparent &&
+		test_must_fail git hash-object --literally -t commit -w ../${hash}_emptyparent 2>err &&
+		test_grep "bad parent in commit" err
+	'
+
 	test_expect_success 'rev-parse maps oid of object borrowed from alternate' '
 		for repo in alt borrow
 		do
-- 
2.56.1

