Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619832;
	b=JII9x6cLVYFUL1slmmEVFFRJUtzuF1AlWM1zVCS0/HNKQ9zPpEMuULJhravOuZahM07C
	 YcQTc3ZeqPflulUjexo2rIAWTWUOmGqUR0LVFD8E7o6SpF9zntuj0n3XSzgUlsvNsZcv3
	 g8BXImJmPFtM+synN0+2gtpRDChjxzQtqDUo9po1m3wZt2c1T3J/aEwWuGMReMd2g9VG7
	 Ci9DsipsJjGgAamcj5GvMqVGTKuoYCxCvLYSTtjoZYi/2OfwEH6on7PKdoxYdJNNx9tgz
	 m78OFQP8ZD0GbWfkFthHFRHQPRbZgBRJjtRYGBGnAes6Qre9hI5oLBTXRQpM2tKtogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b5+F3XmPb4qN5gz8tUo3sRrO1D8OU+HNmyz26fvbhV0=;
	b=K3y6IMbGkh7YbcTN9ifE/husg5nmHZZyjaCXeQKz0FfB780S/pB+6ITWqWVsPdu0j1Wv
	 IOjMLKTk8hj8u+UAdeL4UFh33EWxdibS+nsz6xYjkFPGQnxWr+g5pJ98iDGk1OLwHg1e+
	 OWPFPZW9AjztpjXKnsQ24ilNHIiXCTMp/H3vpXe6lela5vJGq4ZWxxJXKun70OQoIreEI
	 33Huv0OZVM1xsEGRQhtNF7jNwoVESaifGcomkEx/3hV98KA4J25Zvk4j8ZFUZFyAH9WU0
	 M+UDgXsAi9ZpurA34p6p0/IIwCHhyh4vY9YVFaNi9KH1++Gi8LUFfDKiDXuXpjaqezQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRBS7m24;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD94606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 05:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRBS7m24
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3182021c88.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 21:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619831; x=1797224631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5+F3XmPb4qN5gz8tUo3sRrO1D8OU+HNmyz26fvbhV0=;
        b=NRBS7m24vhYozBRLpafYFpGWASJ+EudMZ/tmc/ZhR8eWYmp646idEKpEe6r7H9xbdt
         QtKrVfZNDjZzIskx7npBUGjFHjrHl/hN4tWbZUFMPbhmMcUSOGqo7n2OAjSNGzI/nowJ
         ZPUf2LHCQMVHLp54KiW/ZZCIcEuGFrDZVsC9f8ZvoINwW8lIlI2DWsOVzFuNei9ae+rB
         D+FgddkXvQRlXjZpbF6mOYy3q5KMQbqtOCHuwkQZPy6TAoMsks6JL1DHNDKOEtCLP5fF
         CDyG2VNttOxHBA0HtoVbCuMpqGzikHlEVSbkTixUHbLc3/9bnD+PDMX9k+riAJkMP0Sa
         /wUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619831; x=1797224631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5+F3XmPb4qN5gz8tUo3sRrO1D8OU+HNmyz26fvbhV0=;
        b=mFV+v3pLrwQ6VfoxbA+Li1Ra5+O+W6xyizMTLjkUXKosqQWCA2TzpuP4PEItEckHFX
         6hKh7OwjvdZMb/4/mBj2W6qv48pF9wTnQ9lSyTkCSGDpflYVPQC8NY2xiQTsDZg8/mAz
         rm6zoWJESSrWMeS/2vZuMvh1iJfHDjaJ9K+waCa3aP+uYjOyX5vQOKMM4AcRyI3LYKT/
         DDtcLh3Ga7e+M04LzgML1F1yoGgf8oiQfHQwotWuY8xAZQpck7HmhKwo3pdwJvrfr8E6
         5nlVcK98FGZfY2MwK/UbAah1zl4hUWUfymEOUrUpDgPqZSHIKQwX3s/z89iPBikG8/cs
         9B+g==
X-Gm-Message-State: APuU4Z8XUuWfIdf15zvZa+WaqK2E4qLTn1HwZbsZyKplN+Qy+7A+Wk5f
	fQQtM5lyt4NNmmxsnxriJsO7klfzllB1ion+wjw35q2RQ4L/IXHKwztSiMe2UDJB
X-Gm-Gg: AZFdTZeZ2VTNwUSqJpHKyVNPYPCw9fluKy6gkEsF7+iRZtMknc8HeRpSv40KTF9Yw2+
	TUVDq1S8c2SHW3/d0EmjvsEUtrhQuiVK1PeCLMV7/LPsfsP53pW6bp3jUV/NWRVH9d1xN5wWSHE
	4XdTZmLvZZ8IxfwUruUeYDjrWSvhKzigw4y/xB8DUXXu0xgGiyirQNM619yUrjJGkO7BeIjrCFB
	VbixzxmlIV37v4lkHmOJ+gLIu8l1bYz8DttEXerXIQcXHGWLFaAZ/idGhnh2Yj7QrjmsrR7SoQM
	dHRhyfsiBKr9BsU5YjyQJTMls7BvIYS2H53ukeSJFiVU3t1z9c8dZOhoO+wpFPuXp+V0dUogQUD
	TQC4+qkNRgseHUwh5x4YwOHxoBrwGQWuoJWCWb3pjOXhDCN2UWhVFE2+m8of+a2TRkZuW5Sndlj
	rA5tSoLCQsFTMfZiNhw7zvOUAkKK491JTPNfI3llkZp+MHBnCn7a44nyp5oJbTTdrnl1RayQyWX
	g3t7FkuShNJEXkXLlrYCok4ID+RfA9fM8Ju/DL0hG2MaK2Sw/F/e5mrSERAODf6znJSk32tm9sm
	HgOFPzs4dBH/0gwCTXP5fO7SA8Wk8YdhJwSEKFRP3UkQ/9J7RLCEvbYB6gy6TxqBMcSS+qEwDvu
	7pJbN3OhbVR7dNsV7jX4I8rSqtQkMoBq5FyCWQ4tcnDpt
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr9015829c88.29.1796619830660;
        Sun, 06 Dec 2026 21:03:50 -0800 (PST)
Received: from localhost.localdomain ([2601:645:c100:ab8f:e5f7:6eee:f3d8:f368])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm31034806c88.2.2026.12.06.21.03.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:03:50 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v2 2/2] refs/files: sync symbolic refs to disk
Date: Sun,  6 Dec 2026 21:03:25 -0800
Message-Id: <20261207050325.23756-3-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207050325.23756-1-amanganapathy@gmail.com>
References: <xmqqik16f1s3.fsf@gitster.g>
 <20261207050325.23756-1-amanganapathy@gmail.com>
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

With core.fsync=reference, write_ref_to_lockfile() syncs a loose ref to
disk before it is renamed into place. Symbolic refs like HEAD are
written by create_symref_lock() instead, which never syncs them.
gitglossary(7) describes a symbolic ref as a kind of ref, so a user who
sets core.fsync=reference would expect them to be synced as well.

On XFS, a crash shortly after "git checkout" or "git clone" with
core.fsync=all can leave ".git/HEAD" empty. Git then no longer
recognizes the repository and every command fails with "fatal: not a
git repository", which is misleading since only HEAD is broken.

Fix this by flushing and syncing the lock file in create_symref_lock(),
the same way the packed-refs file is synced.

Helped-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 refs/files-backend.c        |  9 +++++++--
 t/t0600-reffiles-backend.sh | 29 +++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/refs/files-backend.c b/refs/files-backend.c
index ae12d61471..b166d4c8e8 100644
--- a/refs/files-backend.c
+++ b/refs/files-backend.c
@@ -2198,13 +2198,18 @@ static int create_ref_symlink(struct ref_lock *lock, const char *target)
 static int create_symref_lock(struct ref_lock *lock, const char *target,
 			      struct strbuf *err)
 {
-	if (!fdopen_lock_file(&lock->lk, "w")) {
+	FILE *fp = fdopen_lock_file(&lock->lk, "w");
+
+	if (!fp) {
 		strbuf_addf(err, "unable to fdopen %s: %s",
 			     get_lock_file_path(&lock->lk), strerror(errno));
 		return -1;
 	}
 
-	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
+	if (fprintf(fp, "ref: %s\n", target) < 0 ||
+	    fflush(fp) ||
+	    fsync_component(FSYNC_COMPONENT_REFERENCE,
+			    get_lock_file_fd(&lock->lk)) < 0) {
 		strbuf_addf(err, "unable to write to %s: %s",
 			     get_lock_file_path(&lock->lk), strerror(errno));
 		return -1;
diff --git a/t/t0600-reffiles-backend.sh b/t/t0600-reffiles-backend.sh
index 26385aab7d..1aceb19bfb 100755
--- a/t/t0600-reffiles-backend.sh
+++ b/t/t0600-reffiles-backend.sh
@@ -580,4 +580,33 @@ test_expect_success 'deleting root and packed refs in one transaction requires p
 	)
 '
 
+check_fsync_events () {
+	local trace="$1" &&
+	shift &&
+
+	cat >expect &&
+	sed -n \
+		-e '/^{"event":"counter",.*"category":"fsync",/ {
+			s/.*"category":"fsync",//;
+			s/}$//;
+			p;
+		}' \
+		<"$trace" >actual &&
+	test_cmp expect actual
+}
+
+test_expect_success 'symref updates are synced' '
+	test_when_finished "rm -rf repo trace2.txt" &&
+	git init repo &&
+	test_commit -C repo initial &&
+
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -C repo -c core.fsync=reference \
+		-c core.fsyncMethod=fsync symbolic-ref HEAD refs/heads/other &&
+	check_fsync_events trace2.txt <<-EOF
+	"name":"hardware-flush","count":1
+	EOF
+'
+
 test_done
-- 
2.39.5 (Apple Git-154)

