Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039151;
	b=eZYpWiHdBMVdwQ3SdYokIHbQRZ/RqQ6kJXN7GgYK3UnLtLtPy4LWpHu13dCtg5FYRMtH
	 kd+6gYrYqBbzbZYviJtL/6lH2Wakt2Qqfja5DU0es8FQClk/96irCno+7Pz9BQ7P9F4Z/
	 4WrIhCSfsoziuqxIxgvZvH3+XRG+HSrM6MfEhtOC3YPVEW5QZaXZ2Gb79/1/75GITUFxs
	 n8LJI5l60h25rdSR1DFCiw0vrA1d7z5NOV58MDsyjjggXafc+Ls60s9dEdE4i7CfuK5L/
	 2Cba16s+csCE2aYpT58LX5rE+Sd6I/Jo/4GjNzqiRFwcWA5QmyWNJULUeWQw9AJTG5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039151;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spampanel-Class;
	bh=M6wrKZc3HkSKfnsW8jK80FZw1k+0yZWk1HgeNEqnunE=;
	b=IBrXl+kembb3b0fZzbjF7I4gk2Hn+dpsa2R3aJKR/6xVFXvyWriG92N3Fv4C7CNEwMsN
	 sKFCsJns5u+pe71N7eIm0twkTr5XoIw4YnRhS28aYBaO5a7A6nB016j+cYeTksjug4qvx
	 +RB6h+PUIS+iWoymDXeNK51ls+Zxyx6JUt9dc9Ce/kGugIkxf96oioir6IA7ZnKUlA+PF
	 cJfMwmIu3qiSMfit+hrvwQGiG02ZsMaqC74H9zwNqPofXGBtRxakmVFw5IuTvZa77Ctut
	 Dkp0SU7H5vAORnFV3E+u7nEwlMDBt6ejA9btnireQv/pxx10zF12nG4yFm/B6PVYyLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=FH3bVaZQ;
	arc=none smtp.remote-ip=185.233.34.18
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6D6606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=FH3bVaZQ
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jvbHx1hyhz74
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 15:19:09 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jvbHx0bqgzbd8;
	Wed, 23 Dec 2026 15:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1798039149;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M6wrKZc3HkSKfnsW8jK80FZw1k+0yZWk1HgeNEqnunE=;
	b=FH3bVaZQNiKNRo/eJAqTh4OO/7RS7jb4rdxL2QdWxdeQMKa2xYCIQXyGgw5xanu1A1fUyB
	LWFqrKNWaGjrRJetQPgnItgJ7LBWzanCmWznmvMy1UED44ppKvCNi1jM4qEHX1wqauqu+K
	hwPoy6ONXpZyoK4VAPrN78HBFXW1C6ERNlxbmaMbaDB63GMBjO66CNgnJdGd0MNbOWzQmh
	93hoG2k6BzDfHul4y4MP14+wQcyiUxZc31rFs1C1uOFZUtFKnIDQxgGvyEg06hcqhy6T/I
	pihwdxtVla1mJIRRI7z1XfZI6P/KW5wkAIG86+l2F1BTyd2jA1UwjAedFuuh2g==
X-CM-Envelope: MS4xfNu60XNRw9p2Tjf8PjfUZMXczmlvOMZKlK9+jW2nNvTrXWimQY56B3tjmGiow154pJeMIQvPzFW8nJ8q/QfcFbviLmjEmL+2OEec80fOY8TFBeF0+cun UUiqJ4VMjyzjU0Ln+BIOaJ9bMEpHt9RxAewscai9QoTJ1KA0XkNHtEkG0ywW0sGl5w2Gv1zjYsEVXJLip2Wz/CbaWO9x6Vn4qva19pAIBRYnEi59C84zE0X7 KhyamiU+ooMyEWZvHFHYKA7nzmf8HRhg0z9OPjWC8GN6CuJMYI7DhmjwiGgfO8+wEc2ypCTbERrGMif2CDZz9evPTVb7sDBW1TIWAvZqm7GNkw08G+0Upj+A UjjHc+F9
X-Soverin-Id: 01a2a37c-19c8-7da1-b356-f2ee19b28f4e
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id B5EBB1800030;
	Wed, 23 Dec 2026 16:19:08 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: karthik@nayak.im
Cc: git@vger.kernel.org,
	kaartic.sivaraam@gmail.com,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH v3 11/20] t9300: make the date format tests self-contained
Date: Wed, 23 Dec 2026 16:18:57 +0100
Message-ID: <20261223151906.46956-1-karthik@nayak.im>
In-Reply-To: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
References: <20261223-kn-fast-import-tests-1-v3-0-ce9b6c1dbeb0@nayak.im>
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
X-Spampanel-Class: ham

From: Karthik Nayak <karthik.188@gmail.com>

Similar to the previous commits, modify the date format tests to
make them independent of state from previous tests.

Fold the 'E: verify pack' and 'E: verify commit' tests into the test
performing the import. As 'fastimport.unpackLimit' is no longer set by
an earlier test, set it for the import so that a pack is written, and
verify the pack with an inline loop in place of 'verify_packs()'.

Signed-off-by: Karthik Nayak <karthik@nayak.im>
---
 t/t9300-fast-import.sh | 72 ++++++++++++++++++++++++++++--------------
 1 file changed, 49 insertions(+), 23 deletions(-)

diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 446cf0c51a..54394c892b 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -828,37 +828,63 @@ test_expect_success 'D: verify file6' '
 ###
 
 test_expect_success 'E: rfc2822 date, --date-format=raw' '
-	cat >input <<-INPUT_END &&
-	commit refs/heads/branch
-	author $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL> Tue Feb 6 11:22:18 2007 -0500
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> Tue Feb 6 12:35:02 2007 -0500
-	data <<COMMIT
-	RFC 2822 type date
-	COMMIT
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit one &&
 
-	from refs/heads/branch^0
+		cat >input <<-INPUT_END &&
+		commit refs/heads/main
+		author $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL> Tue Feb 6 11:22:18 2007 -0500
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> Tue Feb 6 12:35:02 2007 -0500
+		data <<COMMIT
+		RFC 2822 type date
+		COMMIT
 
-	INPUT_END
+		from refs/heads/main^0
 
-	test_must_fail git fast-import --date-format=raw <input
+		INPUT_END
+
+		test_must_fail git fast-import --date-format=raw <input
+	)
 '
+
 test_expect_success 'E: rfc2822 date, --date-format=rfc2822' '
-	git fast-import --date-format=rfc2822 <input
-'
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit one &&
 
-test_expect_success 'E: verify pack' '
-	verify_packs
-'
+		cat >input <<-INPUT_END &&
+		commit refs/heads/main
+		author $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL> Tue Feb 6 11:22:18 2007 -0500
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> Tue Feb 6 12:35:02 2007 -0500
+		data <<COMMIT
+		RFC 2822 type date
+		COMMIT
 
-test_expect_success 'E: verify commit' '
-	cat >expect <<-EOF &&
-	author $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL> 1170778938 -0500
-	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> 1170783302 -0500
+		from refs/heads/main^0
 
-	RFC 2822 type date
-	EOF
-	git cat-file commit branch | sed 1,2d >actual &&
-	test_cmp expect actual
+		INPUT_END
+
+		git -c fastimport.unpackLimit=0 fast-import --date-format=rfc2822 <input &&
+
+		cat >expect <<-EOF &&
+		author $GIT_AUTHOR_NAME <$GIT_AUTHOR_EMAIL> 1170778938 -0500
+		committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> 1170783302 -0500
+
+		RFC 2822 type date
+		EOF
+		git cat-file commit main | sed 1,2d >actual &&
+		test_cmp expect actual &&
+
+		for p in .git/objects/pack/*.pack
+		do
+			git verify-pack "$p" || return 1
+		done
+	)
 '
 
 ###
-- 
2.98.0-rc2

