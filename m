Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666610;
	b=xNvQr19pwJHwrIlSZVKnAbIJRDdHp+Wuo8tUjsiY++1jiMffTeIRvIsfeLUfRjW0NpM9
	 syHcb5fB3ppQGkgFfE7Yev5aXp0wol8viFSYS3lqw8pXQ08KjCY9+Yif2c9OKZO5K2sB0
	 cjTdt7FieME1c+iw7sHMxLMZs+njhVJOPU5L0cscKJQePD5ulqhI+J4maAdKxz37KLH+2
	 ay3C1+L8YXRnvBSBI1kiQNTTqfUSTNkfavpmrSKPt2z6z84gYGecEKvGJtIm/r1L7GjwL
	 ko+ftzt4EffYz0R8iQUoMGFwvFsYzRA6gBlZmzZ55oVwSqm0hftmnN7EzEvGGdKy17A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u5GbOUh6kbrHIsD/yFtLnPzvEbnMnSQ7V8TY+TWunts=;
	b=3Q39sKz5y4sTKUUindpsVsCl1UsDA0YeKQ4yiSD732B8oebix5g47C2Lg05h9zx0VDYJ
	 kLzLdqyRJgsnYLSQPo7l6j2PugyYJ9bzero0GHvT/HZnSuadlzryxty7HS8rHSfAUTHB6
	 TfxTBYN8eAIQIaLUMO68M0beSS/8fyXeRTXzJZB809fIPk3NzTNTViMcS962TE3an5mYJ
	 hTiLTPiV1yoT1ZpT5nUEM29hlTHzc7sKuhoN6IVvmgIQaH08SujINV62QCRzpIflHSPFX
	 GNUsDI0VA4EOMNhLZIiZ78myCKyp7795ctQ7YDu1e3MmdNoasL2NZqxVnVBNsGfIfIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcsMV5O7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BEF606A339
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BEF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcsMV5O7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so7503947eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 10:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666609; x=1797271409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5GbOUh6kbrHIsD/yFtLnPzvEbnMnSQ7V8TY+TWunts=;
        b=dcsMV5O7Oivq9j8ZxvTM4PfEESYp64w2joGKaxV36o78qXGmZtSmJBo9kx/PYReKrz
         hm21zTj8ktNQMlRqBWKbv0KN3lu6zzD+UsYSc5yUYz9/2fJanVeBwXkaR7m2GYH9zbLA
         x9XBa2Qen8f36nLGu1038B+PZuP7OggvTJLHeEdCOT1Y060HhZfA1L1hisx8H8zJ+nAl
         yQSam+M2L+xX18+1HZ58/9rPSqqiONDTfGcwlZOXu3w9HsSWExVhbMguSQcdgwxF0ie2
         IGtJhD8t9C3r8H6SlKek2VVCFJgSAwwjWjCyeArNFEo9wPKOWQSpb9ijSQUqjGQbwuXo
         jMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666609; x=1797271409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5GbOUh6kbrHIsD/yFtLnPzvEbnMnSQ7V8TY+TWunts=;
        b=aoIyrx/xfgdOiswZqO/p1h+k8itvtNBNse6tvfBswx0zQ9hrP+WoQKcuMgrJ4G8dBa
         e72VwUC0gdv/wcmGShZ76gXFxICmy6lOiMbz4++HPxayPGTZWVwdjp1HelkWk4Yf9/WG
         je/pMq4DGjQam8/4Dn9tQNVswc5l9sN1AGdFZP+aWLMjDpSb4LQRSdRxrKM/QKYQnADr
         6B3zqLSJT78NDift37TF4mvr5diFDx9LYdkbDQi3o0a19gjWEnJtk8stKy9VfpzFDj65
         DVeBSMcCV5NPdnRIxgh+a7nMaXEHeC44o8iumyIs6rz54CvJcDWxboJUnC+JhYi0Kj/g
         cCSw==
X-Gm-Message-State: AB4q+uEfZOS4HpTcJ3AFrFhNFmqfZ5FmO2xN5Pu9hKAYQnY3w/7+dxqJ
	kzduTNseKzQc1hbIjmDvRiiBH1/tmAWXGtxzW3BrTMM8o33K5pb3SEr+yr423/XNehY=
X-Gm-Gg: AZFdTZd3nY7hNsTYt3aoUmKhrCF81lF0/C0UXV/j0bz6YdGvmjhZ298nAnByGz0Opc2
	okLP5dO9T9y8Egrj7/ogMQgya/L7s7ye4HGcS43SFOwMH//Ih+RLRb8ERD/jf5fuDnB5XjLOtZ9
	9LB9G5if4YZmKyptVwhkvPajZ7jma9tMKaRTyp+pySA7DEEbaCSjTfEta+4A8NTZW5OYqOYSxRd
	YeslPkpo7HGQre0Amn8DzJX0YsxyaIpCCf1u6yyuSJAsqIFVwt6ITtPHtuyS8nNdzw8c0X1Vg6I
	W/ek2K2UJig1ekAXTtj3fAKjmYWnPQZkWRShMlCIw0k+uuLCSOI+e5oH0Whwjc2mI+eDkuKYrrN
	j8HZqaRjKhW/bfWRF4EVizRj9GG9gUyriLHCj8IH+i9xIGwCyVtBZbxHlzjKFG6KWHov0ixyBKK
	gQbNuaKrfNIFJznVjEH/tgvAQXy2rLxBuLHnFGsiaal+yIVopk0B8xns2Bgtrpb7XscVq/2Y+fj
	0pu4ONuC4P4EZ/WnQWC83QkZsXWcYpxw4Qk5jOPKKdfLVGWjgvIgyQ+8IZOaE5qTz8vus4j0GXl
	fdVNGe4grEHwNKgLfAi6IkGom7cJ6ROke94T8gFhKSnX6v7cYl9dL2wFtVP56mSk240QRfgLMqd
	eYX+bqtlfWzdJgJ1N93iluw==
X-Received: by 2002:a05:693c:8804:20b0:387:5be7:7a7 with SMTP id 5a478bee46e88-3875be70b80mr8940633eec.12.1796666608886;
        Mon, 07 Dec 2026 10:03:28 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm46067817eec.22.2026.12.07.10.03.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 10:03:28 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v3 3/3] refs/files: sync symbolic refs to disk
Date: Mon,  7 Dec 2026 10:03:19 -0800
Message-Id: <20261207180319.75257-4-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207180319.75257-1-amanganapathy@gmail.com>
References: <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207180319.75257-1-amanganapathy@gmail.com>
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
 refs/files-backend.c        |  8 ++++++--
 t/t0600-reffiles-backend.sh | 12 ++++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/refs/files-backend.c b/refs/files-backend.c
index ae12d61471..a87d0ab861 100644
--- a/refs/files-backend.c
+++ b/refs/files-backend.c
@@ -2198,13 +2198,17 @@ static int create_ref_symlink(struct ref_lock *lock, const char *target)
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
+	    fsync_component(FSYNC_COMPONENT_REFERENCE, fileno(fp)) < 0) {
 		strbuf_addf(err, "unable to write to %s: %s",
 			     get_lock_file_path(&lock->lk), strerror(errno));
 		return -1;
diff --git a/t/t0600-reffiles-backend.sh b/t/t0600-reffiles-backend.sh
index 26385aab7d..14c752b9a8 100755
--- a/t/t0600-reffiles-backend.sh
+++ b/t/t0600-reffiles-backend.sh
@@ -580,4 +580,16 @@ test_expect_success 'deleting root and packed refs in one transaction requires p
 	)
 '
 
+test_expect_success 'symref updates are synced' '
+	test_when_finished "rm -rf repo trace2.txt" &&
+	git init repo &&
+	test_commit -C repo initial &&
+
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -C repo -c core.fsync=reference \
+		-c core.fsyncMethod=fsync symbolic-ref HEAD refs/heads/other &&
+	test_trace2_counter fsync hardware-flush 1 <trace2.txt
+'
+
 test_done
-- 
2.39.5 (Apple Git-154)

