Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813580;
	b=FR2wv0Q2CdAV3Hc/IcIuD9TTbst+ya+NKpJuzuzHp0Ix59ppXlMhG2lr4Oj9rNBjH4jd
	 gBUuGMmJhUxib2bxknZ0yKXtyYduPaXtO5e5ZFtRGhY8QEeHRfTtFyx5qE/mSPkdMst/F
	 jfvUaygouJn0egLj4U8NEeoxy2Rd01ZH/K38qzo/BLrM5Nslbe01wgI4jJBPW1whs0Rb7
	 dp6uFWRkbMM7LeOJR5MZmhiuom7vHTAU1FtoB3PdH7xzE8l0fR5SHay4/oJy470n4xAGz
	 qYXrDKMq+mOapmzHBrhThWBEFx3DdrvYWWX8fDJmxBQKi8jvTkgCNotBKow68QzdsxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=tpkKX3PwZDripdbJIJg1+6fpScOEMXark8/5sDsOMgw=;
	b=A34+tTKqh+P8XsKxzhn+TtJSfWDPi32dH9w9VjzCA9simWeVFvH6iu9Z2b8fNo1c3U54
	 Z8gk74ww48fhjuqJjxBGYsWnRJ+iGYuP1H9HeRL635vu3RsXLKlVXuOspwplVBPWakp0b
	 5SDNYSPDyMJrU63r9el6wwE19S9+QX0I21cCGVo6hMi/PsbSk1kd0aDXRrXa3KVvReXJc
	 GpSx3nVsvsQ8c9d4/txUaVBSkWJPJdQb0vyyPC779X6zgZwiaTnjlOv48B1Bg1reBAUgo
	 1YY/3kymKI04g1BB0LI0XksKcBfzlb1MAvyIFSzn8N933D1ggdXhxYYVARPWm9Qxcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pq25M5sJ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0380B606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 14:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0380B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pq25M5sJ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so2469188eec.1
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 06:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813579; x=1799418379; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tpkKX3PwZDripdbJIJg1+6fpScOEMXark8/5sDsOMgw=;
        b=Pq25M5sJBYbqOpp/UPCb33IVbAtAdcbiwme4E8t5TzLD4JoVUsx9B4MUiGSkzLv41Q
         lFAOOxg1HOE1iDMtPQSq/VC/bOo5S7s0t44qQ6dMVjnNMPiODg6o+wLJwFyawCNpdlzi
         WQZarMUeHzP3C5xowUII+m6FOsZdpZPS4UBK3ZSxlp/u4aNi48luk1eVTskquJzk0xuQ
         1Z6ykrwEK5Gn2ekgQgZZxP6ema42vlH6mN+sKJK4okiWTzHQVdSkg9TunerS65kxhp04
         0toQ2yxl+cWhAn2MKsE12QtlFsoq7x1ED0Fi8M6HIxRQ+2NtBoJpZWzH83/8D9O09kht
         xaZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813579; x=1799418379;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tpkKX3PwZDripdbJIJg1+6fpScOEMXark8/5sDsOMgw=;
        b=mzipr89PEoTnF9XwO+zGoMPWJYECtga0+6YKpOHh/KGcwMRGR9/kl/NNWIPJMrA5y/
         ZlZNJ6InELIZSZ7lEKwNClwKygEWFpZBdu1IQp6pv8dryhwP//LwOJYH9w9PU2n5qQKr
         L+tEk974J0JtW7hVUVgbW861OqKwZy0Ay8wTXgOKeKv//QkHmvqL5kOrqd1+ANnxrjFH
         FW522lDFFRPG6iLp6NGpiZgl2YI2qkQtIuX3Te4/PF/jUhfq3GR0VfzqX6rPnyqrle7S
         YS8mrUJmlKeiB16S1iN52zL/sg8Mo7P2qTALDKHFeBJJ2SGX/M7kwa/ZB+Tw8KJhr2AP
         fkUA==
X-Gm-Message-State: AB4q+uF+TGllcMV1BIWjEsPKTh+iUMIF7ixmB4Eolg8z9Lm+VDFjNreO
	dfDrv/5ZwlW8QeF9CTMCWB8mzLE+4OceIP+fCvCOEg4qll1kZ8NMlW+zwMoKUg==
X-Gm-Gg: AZFdTZcJGWnXfstSEKFw3+cLYH9YRcqrahRYrbBzlsgnqT/y1mzC63RXEuK6Mp7XKjH
	Ne/h7DuaQzHcqAtY9C2EMZfqulqkFGI0iVvdkhRnx4WYpxzjDlTfhj5PnMUbpf+6Vg65HqU1Esv
	V8qiE9rONGpcu49p45tDAdbnOK2tlK8IZQwmQEiGU7Gr7jQbKmn3QE/uj0P4U8RLjEL1dUREnw/
	sGOXCWSCcoxY6lS1RyaBX8FaX07KxZevzuM/mR2KSUSCtlp/lWRptjvusiYzR3LVSLCwYSiGF1H
	QY3r2pICB57KelNqdlZgEAvuJZ9WZY65ECJHVhtZgrh0/exkyNiFkSj1iYQpEURKlmc8LYHhvcQ
	vCF9wf8/9wZilyNWv/5p1vyNf1HU2hVItGmHMSHzWgSfS19KBBqFJpABGDzj2Hr/lXSpMBVdkg/
	HfurLbv9/hUKOAqp/9O6Y/t00+avWb2PFSs/VceVkLLblFr6sXysYbiau4O2eadRoJqW0hQ0yKm
	JTZ5fdHMTWsDKao0Hqw6sSvPfu81I1+6Qa+ag0EDvFIBM1q9pMtPMBiUombDBEouVjBhrKm1Za/
	iz2y/XvZHkUfZO4GjjRv4DqrIFVMi8rODvCCE3SPhPVBCAyK0MhKkw==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr46856637eec.14.1798813578846;
        Fri, 01 Jan 2027 06:26:18 -0800 (PST)
Received: from [127.0.0.1] ([20.169.113.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm103350424eec.16.2027.01.01.06.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:26:18 -0800 (PST)
Message-Id: <pull.2404.git.1798813577728.gitgitgadget@gmail.com>
From: "Balu Kodeboyina  via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 01 Jan 2027 14:26:17 +0000
Subject: [PATCH] branch: allow renaming a misnamed branch with -m
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Balu Kodeboyina  <kbalaanajaneyashivakumar@gmail.com>,
    Balu <balu.kodeboyina@gmail.com>

From: Balu <balu.kodeboyina@gmail.com>

`copy_or_rename_branch()` already has a `recovery` path intended to
allow renaming a misnamed branch away, which works for names like
`HEAD` or `-dash` that fail branch-name checks but still pass
`check_refname_format()`. However, branches whose names fail
`check_refname_format()` itself (such as `broken...ref`) still fail:

1. `copy_or_rename_branch()` checks `refs_ref_exists()`, which calls
   `refs_resolve_ref_unsafe()` without `RESOLVE_REF_ALLOW_BAD_NAME`,
   causing it to exit with `fatal: invalid branch name`.
2. `files_copy_or_rename_ref()` also calls `refs_resolve_ref_unsafe()`
   without `RESOLVE_REF_ALLOW_BAD_NAME`. Moreover, `refs_resolve_ref_unsafe()`
   clears `*oid` when `REF_BAD_NAME` is set, which would corrupt the
   renamed branch to the zero OID.

Check existence in `copy_or_rename_branch()` using
`refs_resolve_ref_unsafe()` with `RESOLVE_REF_ALLOW_BAD_NAME` (which
still enforces `refname_is_safe()`), skip the redundant `refs_ref_exists()`
check when `recovery` is set, and read the source ref in
`files_copy_or_rename_ref()` with `refs_read_raw_ref()` after verifying
`refname_is_safe()`.

Update `t1430-bad-ref-name.sh` to expect success for `branch -m` on a
bad ref name and add a test ensuring `branch -m` still rejects
path-traversal names outside `refs/`.

Signed-off-by: Balu <balu.kodeboyina@gmail.com>
---
    branch: allow renaming a misnamed branch with -m

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2404%2FBalukodeboyina%2Fbranch-rename-bad-refname-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2404/Balukodeboyina/branch-rename-bad-refname-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2404

 builtin/branch.c        | 10 ++++++++--
 refs/files-backend.c    | 17 +++++++++++++----
 t/t1430-bad-ref-name.sh |  9 ++++++++-
 3 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/builtin/branch.c b/builtin/branch.c
index b536b619bb..fd51a2ab4b 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -621,7 +621,12 @@ static void copy_or_rename_branch(const char *oldname, const char *newname, int
 		 * Bad name --- this could be an attempt to rename a
 		 * ref that we used to allow to be created by accident.
 		 */
-		if (refs_ref_exists(get_main_ref_store(the_repository), oldref.buf))
+		if (refs_resolve_ref_unsafe(get_main_ref_store(the_repository),
+					    oldref.buf,
+					    RESOLVE_REF_READING |
+					    RESOLVE_REF_NO_RECURSE |
+					    RESOLVE_REF_ALLOW_BAD_NAME,
+					    NULL, NULL))
 			recovery = 1;
 		else {
 			int code = die_message(_("invalid branch name: '%s'"), oldname);
@@ -642,7 +647,8 @@ static void copy_or_rename_branch(const char *oldname, const char *newname, int
 		}
 	}
 
-	if ((copy || !(oldref_usage & IS_HEAD)) && !refs_ref_exists(get_main_ref_store(the_repository), oldref.buf)) {
+	if (!recovery && (copy || !(oldref_usage & IS_HEAD)) &&
+	    !refs_ref_exists(get_main_ref_store(the_repository), oldref.buf)) {
 		if (oldref_usage & IS_HEAD)
 			die(_("no commit on branch '%s' yet"), oldname);
 		else
diff --git a/refs/files-backend.c b/refs/files-backend.c
index a87d0ab861..cbc732b3fa 100644
--- a/refs/files-backend.c
+++ b/refs/files-backend.c
@@ -1713,7 +1713,10 @@ static int files_copy_or_rename_ref(struct ref_store *ref_store,
 	struct files_ref_store *refs =
 		files_downcast(ref_store, REF_STORE_WRITE, "rename_ref");
 	struct object_id orig_oid;
-	int flag = 0, logmoved = 0;
+	int logmoved = 0;
+	unsigned int flag = 0;
+	int failure_errno = 0;
+	struct strbuf referent = STRBUF_INIT;
 	struct ref_lock *lock;
 	struct stat loginfo;
 	struct strbuf sb_oldref = STRBUF_INIT;
@@ -1732,9 +1735,14 @@ static int files_copy_or_rename_ref(struct ref_store *ref_store,
 		goto out;
 	}
 
-	if (!refs_resolve_ref_unsafe(&refs->base, oldrefname,
-				     RESOLVE_REF_READING | RESOLVE_REF_NO_RECURSE,
-				     &orig_oid, &flag)) {
+	if (check_refname_format(oldrefname, REFNAME_ALLOW_ONELEVEL) &&
+	    !refname_is_safe(oldrefname)) {
+		ret = error("refname %s not found", oldrefname);
+		goto out;
+	}
+
+	if (refs_read_raw_ref(&refs->base, oldrefname, &orig_oid,
+			      &referent, &flag, &failure_errno)) {
 		ret = error("refname %s not found", oldrefname);
 		goto out;
 	}
@@ -1851,6 +1859,7 @@ static int files_copy_or_rename_ref(struct ref_store *ref_store,
 			oldrefname, strerror(errno));
 	ret = 1;
  out:
+	strbuf_release(&referent);
 	strbuf_release(&sb_newref);
 	strbuf_release(&sb_oldref);
 	strbuf_release(&tmp_renamed_log);
diff --git a/t/t1430-bad-ref-name.sh b/t/t1430-bad-ref-name.sh
index 1ed4c7d2c2..9c1c4733f9 100755
--- a/t/t1430-bad-ref-name.sh
+++ b/t/t1430-bad-ref-name.sh
@@ -108,7 +108,7 @@ test_expect_success 'branch -m cannot rename to a bad ref name' '
 	test_grep ! -e "broken\.\.\.ref" output
 '
 
-test_expect_failure 'branch -m can rename from a bad ref name' '
+test_expect_success 'branch -m can rename from a bad ref name' '
 	test-tool ref-store main update-ref msg "refs/heads/broken...ref" $main_sha1 $ZERO_OID REF_SKIP_REFNAME_VERIFICATION &&
 
 	test_when_finished "test-tool ref-store main delete-refs REF_NO_DEREF msg refs/heads/broken...ref" &&
@@ -119,6 +119,13 @@ test_expect_failure 'branch -m can rename from a bad ref name' '
 	test_grep ! -e "broken\.\.\.ref" output
 '
 
+test_expect_success 'branch -m cannot rename from non-ref in .git dir' '
+	echo precious >.git/my-private-file &&
+	echo precious >expect &&
+	test_must_fail git branch -m ../../my-private-file renamed &&
+	test_cmp expect .git/my-private-file
+'
+
 test_expect_success 'push cannot create a badly named ref' '
 	test_when_finished "test-tool ref-store main delete-refs REF_NO_DEREF msg refs/heads/broken...ref" &&
 	test_must_fail git push "file://$(pwd)" HEAD:refs/heads/broken...ref &&

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
gitgitgadget
