Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036662;
	b=OGGKjJGd04M45kUFZvkE8s3GQrz8SxDXGyLiTusAF9KaF8TdeGBjKNPgaH540S3bRkL6
	 N2nvGGNIVER2PIWOPD3FaoBjT6rj0Io5g9Ys4SPx0OaXif7MrnPCUcgf+mRGEFsHU+Sq5
	 WWG5MEtNevPcIM0Wy/8ZmW+Cg5s+Bo+Ppe0REaKcQr0wGVpaB5wRJwvqEJgSyq6lQYkgv
	 +gP++fNwMF/aEx5hQk+KAqrGZ8kqhFvo2w9zptI9nNPHWJDo4Nobw0bL1ErJ3aDMt0Wc8
	 jaQNXiy4Ug/ayMMqd5pxAh1/ZrJPMs5pLAMMp6A8E+sHaNb7RcwfUiNG1RzsQ5o3gbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036662;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Spampanel-Class;
	bh=y9hdODoLDNzTsNWEhPeZX8WeEDQQ+VBzLniG3X24TdE=;
	b=jdRPD1GP/ulsIDLDdISHQH+i8tJZvNmdjWrgEeTASmsuATo7QF7E9CIwanv9es7Wbv2j
	 rMr8+2e3iTe4RjZxgXcjw/oEoDei1dhkxwPfoPN3brG3q/9XxCrfkZuy1wSbHzdLjwXPG
	 4nx7hdNHgbailB4TLr9LP2A0dCYPg4pcEear8lKxi2MB/uli6mkYELsYrt2XFHCXGY3Yr
	 kuRcr+Kr+riG43emWxmdG6Oh7N3H3VSPc3YeYzTyzWlfAdxdINXXPfKPOxPSTwApM8PkF
	 ToENdViHj7LE7nCIGn38fW3mfImWu6qgzwTi9obmT1DIQgg598BIO0b/hv7hQv0Wemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=sqGNFQ1j;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A02606A338
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A02606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=sqGNFQ1j
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvZMy34wDz1hjm
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvZMy226mzZss;
	Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798036654;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y9hdODoLDNzTsNWEhPeZX8WeEDQQ+VBzLniG3X24TdE=;
	b=sqGNFQ1jGDOgPuzl/04VgFVJl3iP4H/LcDAVnOupW9ZExQxlIgqSJt7RHcF/WIl2Wcz1Zf
	KzcGtVZSeAzY3I7cXhQmFiT9t+sUePYtlLpfnHmxKHuqbGidnhav+xsNShiC+dnse0aTX/
	f+iw7lnGeSu+tbd15OZBmoejY4UgChDHFsLDXQmA/UpWD3jJgIYf47PwrFI/vxNnAuhgW3
	0rHI/LonwDtqz09bC8cj8Iv92OI3KV3z71pPAwUR2T7UaaoIfswtTh/rXvd4dxTsS7KMtP
	TAecMFQh2cChDysb8fWgB201BdRH4ynBjJQpx94dIAqkUM+kDv+kNdBzgpGvRQ==
X-CM-Envelope: MS4xfCN8J9/9jc170ktGhSKgr/l72y0pLktgszzGCCAcerq3AcdV6Q5WwpO9E9j8mwk/7c7yX4T+JQuXXEU4v05vYL7030pchLAze9vb2lR0HralG7iZzr0T FNi9FpsDoxiCnJ6JKj96djhUSooFoi/+wC25rWk2YwoNCS01CsYtm0UzewQ0J42+y0MeqctowhhJZXF2wHzKzBO9/2i634FWZAbzedjqIIiBhiYm2yejxSkf YGVd6Zx8VUXNFvMdvMi6V0uCa4THwJf4BdmO9sknyQHfjUkb77av74qBt0H8G9+PI3MkcAQWtCQhg+frEm3Wwg==
X-Soverin-Id: 01a2a356-07b0-7a97-936b-860abc689828
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id A3D071800469;
	Wed, 23 Dec 2026 15:37:33 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
Date: Wed, 23 Dec 2026 15:37:36 +0100
Subject: [PATCH v3 10/20] t9300: make the ref update tests self-contained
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
Message-Id: <20261223-kn-fast-import-tests-1-v3-10-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
To: git@vger.kernel.org
Cc: kaartic.sivaraam@gmail.com, Karthik Nayak <karthik@nayak.im>, 
 Karthik Nayak <karthik@nayak.im>
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

Similar to the previous commits, modify the reference update tests in
series 'F', 'G', 'J' and 'K' to make them independent of state from
previous tests. Add a 'setup_two_commit_repo()' function which creates
a repository with two commits on 'main', so each test can invoke it.

Fold the tests which only check the result of an import into the tests
performing it, as they can't run on their own. As
'fastimport.unpackLimit' is no longer set by an earlier test, set it for
the 'F' and 'G' imports so that a pack is written, and verify it with an
inline loop in place of 'verify_packs()'.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 214 +++++++++++++++++++++++++++----------------------
 1 file changed, 119 insertions(+), 95 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 2231e1bdab..446cf0c51a 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -865,43 +865,53 @@ test_expect_success 'E: verify commit' '
 ### series F
 ###
 
+setup_two_commit_repo () {
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo one &&
+	test_commit -C repo two
+}
+
 test_expect_success 'F: non-fast-forward update skips' '
-	old_branch=$(git rev-parse --verify branch^0) &&
-	test_tick &&
-	cat >input <<-INPUT_END &&
-	commit refs/heads/branch
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	losing things already?
-	COMMIT
+	setup_two_commit_repo &&
+	(
+		cd repo &&
+		old_branch=$(git rev-parse --verify main^0) &&
+		test_tick &&
+		cat >input <<-INPUT_END &&
+		commit refs/heads/main
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		losing things already?
+		COMMIT
 
-	from refs/heads/branch~1
+		from refs/heads/main~1
 
-	reset refs/heads/other
-	from refs/heads/branch
+		reset refs/heads/other
+		from refs/heads/main
 
-	INPUT_END
+		INPUT_END
 
-	test_must_fail git fast-import <input &&
-	# branch must remain unaffected
-	test $old_branch = $(git rev-parse --verify branch^0)
-'
+		test_must_fail git -c fastimport.unpackLimit=0 fast-import <input &&
+		# branch must remain unaffected
+		test $old_branch = $(git rev-parse --verify main^0) &&
 
-test_expect_success 'F: verify pack' '
-	verify_packs
-'
+		for p in .git/objects/pack/*.pack
+		do
+			git verify-pack "$p" || return 1
+		done &&
 
-test_expect_success 'F: verify other commit' '
-	cat >expect <<-EOF &&
-	tree $(git rev-parse branch~1^{tree})
-	parent $(git rev-parse branch~1)
-	author $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		cat >expect <<-EOF &&
+		tree $(git rev-parse main~1^{tree})
+		parent $(git rev-parse main~1)
+		author $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
 
-	losing things already?
-	EOF
-	git cat-file commit other >actual &&
-	test_cmp expect actual
+		losing things already?
+		EOF
+		git cat-file commit other >actual &&
+		test_cmp expect actual
+	)
 '
 
 ###
@@ -909,28 +919,31 @@ test_expect_success 'F: verify other commit' '
 ###
 
 test_expect_success 'G: non-fast-forward update forced' '
-	old_branch=$(git rev-parse --verify branch^0) &&
-	test_tick &&
-	cat >input <<-INPUT_END &&
-	commit refs/heads/branch
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	losing things already?
-	COMMIT
+	setup_two_commit_repo &&
+	(
+		cd repo &&
+		old_branch=$(git rev-parse --verify main^0) &&
+		test_tick &&
+		cat >input <<-INPUT_END &&
+		commit refs/heads/main
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		losing things already?
+		COMMIT
 
-	from refs/heads/branch~1
+		from refs/heads/main~1
 
-	INPUT_END
-	git fast-import --force <input
-'
+		INPUT_END
+		git -c fastimport.unpackLimit=0 fast-import --force <input &&
+		# branch changed, but logged
+		test $old_branch != $(git rev-parse --verify main^0) &&
+		test $old_branch = $(git rev-parse --verify main@{1}) &&
 
-test_expect_success 'G: verify pack' '
-	verify_packs
-'
-
-test_expect_success 'G: branch changed, but logged' '
-	test $old_branch != $(git rev-parse --verify branch^0) &&
-	test $old_branch = $(git rev-parse --verify branch@{1})
+		for p in .git/objects/pack/*.pack
+		do
+			git verify-pack "$p" || return 1
+		done
+	)
 '
 
 ###
@@ -1042,42 +1055,50 @@ test_expect_success 'I: export-pack-edges via stdin' '
 ###
 
 test_expect_success 'J: reset existing branch creates empty commit' '
-	cat >input <<-INPUT_END &&
-	commit refs/heads/J
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	create J
-	COMMIT
+	setup_two_commit_repo &&
+	(
+		cd repo &&
+		cat >input <<-INPUT_END &&
+		commit refs/heads/J
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		create J
+		COMMIT
 
-	from refs/heads/branch
+		from refs/heads/main
 
-	reset refs/heads/J
+		reset refs/heads/J
 
-	commit refs/heads/J
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	initialize J
-	COMMIT
+		commit refs/heads/J
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		initialize J
+		COMMIT
 
-	INPUT_END
-	git fast-import <input
-'
-test_expect_success 'J: branch has 1 commit, empty tree' '
-	test 1 = $(git rev-list J | wc -l) &&
-	test 0 = $(git ls-tree J | wc -l)
+		INPUT_END
+		git fast-import <input &&
+		# branch has 1 commit, empty tree
+		test 1 = $(git rev-list J | wc -l) &&
+		test 0 = $(git ls-tree J | wc -l)
+	)
 '
 
 test_expect_success 'J: tag must fail on empty branch' '
-	cat >input <<-INPUT_END &&
-	reset refs/heads/J2
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		cat >input <<-INPUT_END &&
+		reset refs/heads/J2
 
-	tag wrong_tag
-	from refs/heads/J2
-	data <<EOF
-	Tag branch that was reset.
-	EOF
-	INPUT_END
-	test_must_fail git fast-import <input
+		tag wrong_tag
+		from refs/heads/J2
+		data <<EOF
+		Tag branch that was reset.
+		EOF
+		INPUT_END
+		test_must_fail git fast-import <input
+	)
 '
 
 ###
@@ -1085,29 +1106,32 @@ test_expect_success 'J: tag must fail on empty branch' '
 ###
 
 test_expect_success 'K: reinit branch with from' '
-	cat >input <<-INPUT_END &&
-	commit refs/heads/K
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	create K
-	COMMIT
+	setup_two_commit_repo &&
+	(
+		cd repo &&
+		cat >input <<-INPUT_END &&
+		commit refs/heads/K
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		create K
+		COMMIT
 
-	from refs/heads/branch
+		from refs/heads/main
 
-	commit refs/heads/K
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	redo K
-	COMMIT
+		commit refs/heads/K
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		redo K
+		COMMIT
 
-	from refs/heads/branch^1
+		from refs/heads/main^1
 
-	INPUT_END
-	git fast-import <input
-'
-test_expect_success 'K: verify K^1 = branch^1' '
-	test $(git rev-parse --verify branch^1) \
-		= $(git rev-parse --verify K^1)
+		INPUT_END
+		git fast-import <input &&
+		# K^1 = main^1
+		test $(git rev-parse --verify main^1) \
+			= $(git rev-parse --verify K^1)
+	)
 '
 
 ###

-- 
2.98.0-rc2

