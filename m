Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036664;
	b=eykoPMkvSl93+vuSvvL2C5/gXfaQ9m/9YuptH119dKd84/KR6oGSgKt/zL6da6uHFI8b
	 AQH2DHRb3ihkzb4+HrJe0Vffzw3l7UPrk0FwsQskBEC5CgdqScWD21/L99R/hWgO8aVu6
	 ovUZCPeirCZUffaIKNkixiR/uAfnkwdVvwhxgpaNHtIxJBMcZ2nUcif12wuo4Sm46a9Gf
	 W5RJ1imhq/DWEH1oa8Xfnq2KwR2gz9jOhSW4SDxXzaUGOInj78dGPBAvd617qAscyOHuY
	 W6CMOkaVCeoocyVUHPbVFkUPA6L0q5DL2Tc1tRkyCX6cC6fbSxzswNn0JAGDMfOvtDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036664;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Spampanel-Class;
	bh=WvWbtQKTCtIC28BUwqQQ0s7KJq69OaP6GPu9dHDDQoc=;
	b=cDzR13vXHQUQz3riSgkijjSmId9d2I9sbixTMMtfn+StFTwIp0r2M4x5AVVC2Llxf1nU
	 UQycxj+m6PY2WzraZA/lqBly16vTL8iFiMZM6iQF0Tan7tHySAX9Y6uuC+/6/ktG8eC2O
	 DTyGrPDMaGAU/M2bHvnvjsgIYmOC8qqhlNyK4rgXINtd5vfZ9pSMgT90Y5NETmmkP9Pex
	 A0Njib1hJSNP7DfVNL2ia/ZhGDRlnHdrF6u0So3hnfuVJgxF0gicoPWrkl/Q2CzJUFsb+
	 H3tSDsaU3PwqRIqjil7r9WjyLe75fwSiC5lbh78tsrPyZtcUxmlg2sCxJ5vPZT09BTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=MNUN8dzE;
	arc=none smtp.remote-ip=185.233.34.146
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B612606A6A6
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B612606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=MNUN8dzE
Received: from smtp.soverin.net (c03cst-smtp-sov01.int.sover.in [10.103.10.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvZMy3Bp1zDd9
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 4jvZMy1n8VzVQj;
	Wed, 23 Dec 2026 14:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798036654;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WvWbtQKTCtIC28BUwqQQ0s7KJq69OaP6GPu9dHDDQoc=;
	b=MNUN8dzEzXm+gBMk6sp/yF/C7eNlNvTDp/0BZeoj1zK2zKUcRJnbcxa7gm3OgpjsLKk4zR
	SwTw81VGuxqAWHzwFJIjY4uxk6vclpcjy0aQ+pxcYzTZ/y/2T/kZso9l9n8SkynJeMZs14
	UAW/iZJSCd1+wJR0HtpZUJB9GtwUlNCD+gdrkDEj3+Nn6cr45sdsIh0copGW0BUdZU7J47
	QF3dan0vZ46lqqd58B9Vp/7mXjLdcaV2XknnuC3+ibtPhWVyrDsPc6xBJuv/mBYOOz2QFq
	kmQPfp2b+nWygXCj7uiqOCAg00haQ03rDbRFUD2RcRVc9B45ycu6p5pZNniTAQ==
X-CM-Envelope: MS4xfHcqrmoFI++6qNtFp48EWcYFHTcme9o5eoHR34iQmyvFdIURchyxr4J9S4PDYfB8IVPHytR5E51WgyBTegGHsbC4p3Bus1KcwbqL2Jg82CgAFU7LJpDC tGFUHB//1aBLtm2aZ67NGBNaCFWvR6EH9O7zH7gR8DbS2JpN0z1KztxPsec9TRrCLzYHzud52flsvsIQRc3PiuTF70qOHxTEQXRvKc+2C1Xok5va5akuuWqp GvbpEy+6ttH9A40XjorKUnQxV/2hNOTrWSvcUM8yEDVS0sQqyKdrAnWQOsQ49TWWEzX7z3dZ+244c1qt1iV8xA==
X-Soverin-Id: 01a2a356-07b0-763b-a115-cdddc6830074
Received: from smtp.soverin.net (smtp.soverin.net [10.103.10.154]) by soverin.net (Postfix) with ESMTPSA id 8D9BA1800467;
	Wed, 23 Dec 2026 15:37:33 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
Date: Wed, 23 Dec 2026 15:37:34 +0100
Subject: [PATCH v3 08/20] t9300: make the series O tests self-contained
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
Message-Id: <20261223-kn-fast-import-tests-1-v3-8-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
To: git@vger.kernel.org
Cc: kaartic.sivaraam@gmail.com, Karthik Nayak <karthik@nayak.im>, 
 Karthik Nayak <karthik@nayak.im>
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

Similar to the previous commits, modify the tests in 'series O' to make
them independent of state from previous tests.

The tests build on top of series N and uses a branch and commit from it.
Import on top of a commit created by the new 'setup_import_repo()'
function instead, and compare the result against the same commit
imported from a stream without comments and with blank lines, so that
the whole commit is still checked and not just its tree. The function
sets 'fastimport.unpackLimit' to 0, which 'O: blank lines not necessary
after other commands' relies on.

Drop the 'O: repack before next test' test, and repack in the test
which relies on it.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 291 +++++++++++++++++++++++++++++++------------------
 1 file changed, 182 insertions(+), 109 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 920fcd52b5..e0b9663452 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -1748,143 +1748,216 @@ done
 ### series O
 ###
 
-test_expect_success 'O: comments are all skipped' '
-	cat >input <<-INPUT_END &&
-	#we will
-	commit refs/heads/O1
-	# -- ignore all of this text
+setup_import_repo () {
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	git -C repo config fastimport.unpackLimit 0 &&
+	mkdir repo/file2 &&
+	echo abcd >repo/file2/file4 &&
+	git -C repo add file2/file4 &&
+	test_tick &&
+	git -C repo commit -m base
+}
+
+import_reference_commit () {
+	git fast-import <<-INPUT_END
+	commit refs/heads/$1
 	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
 	data <<COMMIT
 	dirty directory copy
 	COMMIT
 
-	# do not forget the import blank line!
-	#
-	# yes, we started from our usual base of branch^0.
-	# i like branch^0.
-	from refs/heads/branch^0
-	# and we need to reuse file2/file5 from N3 above.
+	from refs/heads/main
 	M 644 inline file2/file5
-	# otherwise the tree will be different
 	data <<EOF
-	$file5_data
+	an inline file.
+	  we should see it later.
 	EOF
 
-	# do not forget to copy file2 to file3
 	C file2 file3
-	#
-	# or to delete file5 from file2.
 	D file2/file5
-	# are we done yet?
 
 	INPUT_END
+}
 
-	git fast-import <input &&
-	test $(git rev-parse N3) = $(git rev-parse O1)
+test_expect_success 'O: comments are all skipped' '
+	setup_import_repo &&
+	(
+		cd repo &&
+
+		cat >input <<-INPUT_END &&
+		#we will
+		commit refs/heads/O1
+		# -- ignore all of this text
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		dirty directory copy
+		COMMIT
+
+		# do not forget the import blank line!
+		#
+		# yes, we started from our usual base of main.
+		# i like main.
+		from refs/heads/main
+		# and we need to add file2/file5 to file2.
+		M 644 inline file2/file5
+		# otherwise the tree will be different
+		data <<EOF
+		an inline file.
+		  we should see it later.
+		EOF
+
+		# do not forget to copy file2 to file3
+		C file2 file3
+		#
+		# or to delete file5 from file2.
+		D file2/file5
+		# are we done yet?
+
+		INPUT_END
+
+		git fast-import <input &&
+		blob4=$(echo abcd | git hash-object --stdin) &&
+		blob5=$(printf "an inline file.\n  we should see it later.\n" | git hash-object --stdin) &&
+		cat >expect <<-EOF &&
+		100644 blob $blob4	file2/file4
+		100644 blob $blob4	file3/file4
+		100644 blob $blob5	file3/file5
+		EOF
+		git ls-tree -r O1 >actual &&
+		test_cmp expect actual &&
+
+		import_reference_commit O1-reference &&
+		test_cmp_rev O1-reference O1
+	)
 '
 
 test_expect_success 'O: blank lines not necessary after data commands' '
-	cat >input <<-INPUT_END &&
-	commit refs/heads/O2
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	dirty directory copy
-	COMMIT
-	from refs/heads/branch^0
-	M 644 inline file2/file5
-	data <<EOF
-	$file5_data
-	EOF
-	C file2 file3
-	D file2/file5
+	setup_import_repo &&
+	(
+		cd repo &&
 
-	INPUT_END
+		cat >input <<-INPUT_END &&
+		commit refs/heads/O2
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		dirty directory copy
+		COMMIT
+		from refs/heads/main
+		M 644 inline file2/file5
+		data <<EOF
+		an inline file.
+		  we should see it later.
+		EOF
+		C file2 file3
+		D file2/file5
 
-	git fast-import <input &&
-	test $(git rev-parse N3) = $(git rev-parse O2)
-'
+		INPUT_END
 
-test_expect_success 'O: repack before next test' '
-	git repack -a -d
+		git fast-import <input &&
+		blob4=$(echo abcd | git hash-object --stdin) &&
+		blob5=$(printf "an inline file.\n  we should see it later.\n" | git hash-object --stdin) &&
+		cat >expect <<-EOF &&
+		100644 blob $blob4	file2/file4
+		100644 blob $blob4	file3/file4
+		100644 blob $blob5	file3/file5
+		EOF
+		git ls-tree -r O2 >actual &&
+		test_cmp expect actual &&
+
+		import_reference_commit O2-reference &&
+		test_cmp_rev O2-reference O2
+	)
 '
 
 test_expect_success 'O: blank lines not necessary after other commands' '
-	cat >input <<-INPUT_END &&
-	commit refs/heads/O3
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zstring
-	COMMIT
-	commit refs/heads/O3
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zof
-	COMMIT
-	checkpoint
-	commit refs/heads/O3
-	mark :5
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zempty
-	COMMIT
-	checkpoint
-	commit refs/heads/O3
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zcommits
-	COMMIT
-	reset refs/tags/O3-2nd
-	from :5
-	reset refs/tags/O3-3rd
-	from :5
-	INPUT_END
+	setup_import_repo &&
+	(
+		cd repo &&
+		git repack -a -d &&
 
-	cat >expect <<-INPUT_END &&
-	string
-	of
-	empty
-	commits
-	INPUT_END
+		cat >input <<-INPUT_END &&
+		commit refs/heads/O3
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zstring
+		COMMIT
+		commit refs/heads/O3
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zof
+		COMMIT
+		checkpoint
+		commit refs/heads/O3
+		mark :5
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zempty
+		COMMIT
+		checkpoint
+		commit refs/heads/O3
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zcommits
+		COMMIT
+		reset refs/tags/O3-2nd
+		from :5
+		reset refs/tags/O3-3rd
+		from :5
+		INPUT_END
 
-	git fast-import <input &&
-	ls -la .git/objects/pack/pack-*.pack >packlist &&
-	ls -la .git/objects/pack/pack-*.pack >idxlist &&
-	test_line_count = 4 idxlist &&
-	test_line_count = 4 packlist &&
-	test $(git rev-parse refs/tags/O3-2nd) = $(git rev-parse O3^) &&
-	git log --reverse --pretty=oneline O3 | sed s/^.*z// >actual &&
-	test_cmp expect actual
+		cat >expect <<-INPUT_END &&
+		string
+		of
+		empty
+		commits
+		INPUT_END
+
+		git fast-import <input &&
+		ls -la .git/objects/pack/pack-*.pack >packlist &&
+		ls -la .git/objects/pack/pack-*.pack >idxlist &&
+		test_line_count = 4 idxlist &&
+		test_line_count = 4 packlist &&
+		test $(git rev-parse refs/tags/O3-2nd) = $(git rev-parse O3^) &&
+		git log --reverse --pretty=oneline O3 | sed s/^.*z// >actual &&
+		test_cmp expect actual
+	)
 '
 
 test_expect_success 'O: progress outputs as requested by input' '
-	cat >input <<-INPUT_END &&
-	commit refs/heads/O4
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zstring
-	COMMIT
-	commit refs/heads/O4
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zof
-	COMMIT
-	progress Two commits down, 2 to go!
-	commit refs/heads/O4
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zempty
-	COMMIT
-	progress Three commits down, 1 to go!
-	commit refs/heads/O4
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
-	data <<COMMIT
-	zcommits
-	COMMIT
-	progress done!
-	INPUT_END
-	git fast-import <input >actual &&
-	grep "progress " <input >expect &&
-	test_cmp expect actual
+	setup_import_repo &&
+	(
+		cd repo &&
+
+		cat >input <<-INPUT_END &&
+		commit refs/heads/O4
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zstring
+		COMMIT
+		commit refs/heads/O4
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zof
+		COMMIT
+		progress Two commits down, 2 to go!
+		commit refs/heads/O4
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zempty
+		COMMIT
+		progress Three commits down, 1 to go!
+		commit refs/heads/O4
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+		data <<COMMIT
+		zcommits
+		COMMIT
+		progress done!
+		INPUT_END
+		git fast-import <input >actual &&
+		grep "progress " <input >expect &&
+		test_cmp expect actual
+	)
 '
 
 ###

-- 
2.98.0-rc2

