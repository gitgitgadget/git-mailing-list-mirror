Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108992;
	b=Qye+lfJK8UXyum1G6Jwo/uvueY/jAEEu3BTagJ8DopcMSpQSyp4scESPT1tc3A/zieO5
	 EXnHsG2Mq9DsnA2mgs/8MdCtFZi77C0HNcXuVD+LuWOIuK0YEsLnBRwBVyYlgfSA/TlGU
	 uRf8sh6UG0p948amldhyFFrHdnjSDagn1dM6escpbv+dH9/phPJbRGg41RZ8rLNOSM7iQ
	 91BKS2PFE2eniAocCRwmTtlXZKY1Vs5z8Hnc+sHBKU7iSRJTZKdI21haP/4aRyVpwCYMt
	 MiJZazF9wdqcJdXdV3NqJNcR7sa2pp0T0DB6+DMzVslOW1O3QDV2LA+MHvp/HiTWezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=xlFd/FI0QVCmUCVFKHoPWGC9jbyaCP3v4IVJGmE/D2g=;
	b=ivr5WY4jOuB19YTk4m5U1kwVvK3SI9ADhnwj9NFrt73/Qq6OBIPsHjlsQIqJc2oY090G
	 gi6bjRVwW84dZz7Gdync6FpfwNXodC9gGtHvvDebogXyM0sl+tLXWhlZrjcpE7TSVBrjc
	 fVgHTDOATYMs/rRWFVAoKnASgtPv/B+sL6wuno2wDsAa0W1IeFBNFdqp0iuqbmNMh0Awl
	 N4i0ngTKxUrb0Hfls03+u+1UO8EBDtuvcPPDaJZwxQock1T1uJPexaYivZXkqTCQNDI7F
	 uC+9dlN+mfRDNTj0hy0NxBmqGcPnBrP0ge9Ga643dVwMEZ9F/aOP5bn9NVSz4HjLGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCaCb6uc;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EAA606A682
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EAA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCaCb6uc
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso980066a91.3
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108991; x=1798713791; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xlFd/FI0QVCmUCVFKHoPWGC9jbyaCP3v4IVJGmE/D2g=;
        b=YCaCb6ucRZB8k9Baxp6QHaFODVvrp23tLIo0cqzHBsRQetPChPBSHzMw2rjq9aXMwP
         RPMPGQISk9RjIdm9lEYptuul4OBuD2lopTJG1D9ooYkWzudJzwJ1z+Vs1mNV0tTgkXvS
         tiMHBivd1s01YrEF1ZLA+69OtM8BFYlKDWB2fPeVABll/r1cvHYIbiKPTxWI4l5SAqHX
         TxF66wcdSj2hc4lR2UMQUaNnhhxpNX9F+jcWP9U75ZeuEV6P3MswpK+GJeD3f+jykXu4
         Gx977npHUicczeyksgb3r5nPJAFsHcRl7oX5z8s8JbP2SXYp9RC7LS9ix92SugnBRdLg
         DNQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108991; x=1798713791;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xlFd/FI0QVCmUCVFKHoPWGC9jbyaCP3v4IVJGmE/D2g=;
        b=LgcmWCESvEO5dHYM5GMYfC02wAotpnDeHTThNa6S8jbMRQqN97MgNQoK2Ibz1ZspCM
         hHAm/CEpFXroUvrMWvZ7k+RyscOqeTtS5Mm27kFsW+xWld5vJ4Wd4VEFkCvQG+2FdFRB
         SJ8TzFak2+XReVY+ILpPcTSrIzs9zGt9I5Zfy3kDaihNqSyysv0RhoE8UPfnmCtl7TGf
         hUV/YPCaqD2G0JYMjAt9V11dDPWXj1UCIhm0gkz+PcnQtG2hIb3pVQTnhr47OKqMNzTU
         iTTU/MNpQrK6EfNvaLXBTgHAQDw/cB8ls5QLVcq73JJ6wvUPDUvQyLehZM4jNDfxWEUY
         Ll6g==
X-Gm-Message-State: AB4q+uEdihH+N/wihbFiduF+kjazUdJwW92u1hiYCrV3Olo6yNP7GPG1
	MNU4SxYBAWGGsSZJHdZeHMNPp4TJ/rcFdiM+UMcPtxgxmm2ikmhli+hEiRbtkEfB
X-Gm-Gg: AZFdTZe1/DUuE+Bs8v3GCATGxFu/Mt4Pog/fRVmpSElXeuaE2EN6+N/jHSJXTdnUjeD
	c8tWufmJXWV7Ds9OJVUnGxL7ZKl5CR1Qb86iU9+XjQaNXvnvCTmLAUej5/ppSlMobvDFkcw297G
	j6+NbFjw5IPPLC3oTCDmRXA3q3yOb4PRoSt0qZY75vnyeYYyWmC6FZBvpYKqbsO59mjuOkaTheQ
	/imtIAotTt5waoEXsXp+WPygKyC0W1X5B5lU9ICtqTenN4ZXS+Rc4nO6FiX6/3KzMrL7soNvdLL
	KJ5HExEPblXvvNmNCsUTcCYhlRSCir8OIgmWIQ63/05WoI0t9EltquP0qZSkBGXpspV83qJ3FBU
	rcTCuxaYRWwy3PjX4oKUv9d1kRjB4fcd1dL04WCeFAzKI8GY2Roz6bIF48zH31R+pZcNlUMwolH
	JRo2MVOjvLpSvlcE7PJDS+OTN9rvMCfdZlzhQ6BeBp7NDmFFAfAajuaCF3EwTTMCx4xMmvOzMRV
	paqtGf1zMuekZtXqnDiAQ8GuX8WA7sObDyjWaXSJPBFPgGuGr0a+r50uOVM83aJxP8HeMhZCH/k
	dO7CSQgfI5PKk/EViHH0ZP6hp7LCUZAJCIO9ulugbP8pSDHSMeGgQGoG
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr7770521a91.61.1798108991287;
        Thu, 24 Dec 2026 02:43:11 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm10966270a91.11.2026.12.24.02.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:10 -0800 (PST)
Message-Id: <5c08f1f754c8ceb41ec59742378f3c1d4cd424f4.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:56 +0000
Subject: [PATCH v13 10/13] worktree: let other callers check what blocks a
 removal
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
Cc: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Jasper Mayone <me@jaspermayone.com>,
    Tuomas Ahola <taahol@utu.fi>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

"git worktree remove" refuses a worktree that has submodules, and one
that has modified or untracked files. Both checks are private to it and
end the command when they fail. Removing several worktrees in one go
needs to know which of them have to stay, and why, before it starts.

Make the checks available as worktree_has_submodules() and
worktree_has_changes(). "git worktree remove" and "git worktree move"
refuse the same worktrees with the same messages as before.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/worktree.c | 67 ++-----------------------------------------
 worktree.c         | 71 ++++++++++++++++++++++++++++++++++++++++++++++
 worktree.h         | 11 +++++++
 3 files changed, 84 insertions(+), 65 deletions(-)

diff --git a/builtin/worktree.c b/builtin/worktree.c
index ed71b36e29..5116aaad7d 100644
--- a/builtin/worktree.c
+++ b/builtin/worktree.c
@@ -18,13 +18,11 @@
 #include "strvec.h"
 #include "branch.h"
 #include "ref-filter.h"
-#include "read-cache-ll.h"
 #include "refs.h"
 #include "remote.h"
 #include "run-command.h"
 #include "hook.h"
 #include "sigchain.h"
-#include "submodule.h"
 #include "utf8.h"
 #include "worktree.h"
 #include "quote.h"
@@ -1252,43 +1250,7 @@ static int unlock_worktree(int ac, const char **av, const char *prefix,
 
 static void validate_no_submodules(const struct worktree *wt)
 {
-	struct index_state istate = INDEX_STATE_INIT(the_repository);
-	struct strbuf path = STRBUF_INIT;
-	int i, found_submodules = 0;
-	char *wt_gitdir;
-
-	wt_gitdir = get_worktree_git_dir(wt);
-
-	if (is_directory(worktree_git_path(wt, "modules"))) {
-		/*
-		 * There could be false positives, e.g. the "modules"
-		 * directory exists but is empty. But it's a rare case and
-		 * this simpler check is probably good enough for now.
-		 */
-		found_submodules = 1;
-	} else if (read_index_from(&istate, worktree_git_path(wt, "index"),
-				   wt_gitdir) > 0) {
-		for (i = 0; i < istate.cache_nr; i++) {
-			struct cache_entry *ce = istate.cache[i];
-			int err;
-
-			if (!S_ISGITLINK(ce->ce_mode))
-				continue;
-
-			strbuf_reset(&path);
-			strbuf_addf(&path, "%s/%s", wt->path, ce->name);
-			if (!is_submodule_populated_gently(path.buf, &err))
-				continue;
-
-			found_submodules = 1;
-			break;
-		}
-	}
-	discard_index(&istate);
-	strbuf_release(&path);
-	free(wt_gitdir);
-
-	if (found_submodules)
+	if (worktree_has_submodules(wt))
 		die(_("working trees containing submodules cannot be moved or removed"));
 }
 
@@ -1375,40 +1337,15 @@ static int move_worktree(int ac, const char **av, const char *prefix,
 static void check_clean_worktree(struct worktree *wt,
 				 const char *original_path)
 {
-	struct child_process cp;
-	char buf[1];
-	int ret;
-
 	/*
 	 * Until we sort this out, all submodules are "dirty" and
 	 * will abort this function.
 	 */
 	validate_no_submodules(wt);
 
-	child_process_init(&cp);
-	strvec_pushf(&cp.env, "%s=%s/.git",
-		     GIT_DIR_ENVIRONMENT, wt->path);
-	strvec_pushf(&cp.env, "%s=%s",
-		     GIT_WORK_TREE_ENVIRONMENT, wt->path);
-	strvec_pushl(&cp.args, "status",
-		     "--porcelain", "--ignore-submodules=none",
-		     NULL);
-	cp.git_cmd = 1;
-	cp.dir = wt->path;
-	cp.out = -1;
-	ret = start_command(&cp);
-	if (ret)
-		die_errno(_("failed to run 'git status' on '%s'"),
-			  original_path);
-	ret = xread(cp.out, buf, sizeof(buf));
-	if (ret)
+	if (worktree_has_changes(wt))
 		die(_("'%s' contains modified or untracked files, use --force to delete it"),
 		    original_path);
-	close(cp.out);
-	ret = finish_command(&cp);
-	if (ret)
-		die_errno(_("failed to run 'git status' on '%s', code %d"),
-			  original_path, ret);
 }
 
 static int delete_git_work_tree(struct worktree *wt)
diff --git a/worktree.c b/worktree.c
index 62b866c1a1..81dbe5f68f 100644
--- a/worktree.c
+++ b/worktree.c
@@ -5,10 +5,13 @@
 #include "environment.h"
 #include "gettext.h"
 #include "path.h"
+#include "read-cache-ll.h"
 #include "repository.h"
 #include "refs.h"
+#include "run-command.h"
 #include "setup.h"
 #include "strbuf.h"
+#include "submodule.h"
 #include "worktree.h"
 #include "dir.h"
 #include "wt-status.h"
@@ -431,6 +434,74 @@ done:
 	return ret;
 }
 
+bool worktree_has_submodules(const struct worktree *wt)
+{
+	struct index_state istate = INDEX_STATE_INIT(wt->repo);
+	struct strbuf path = STRBUF_INIT;
+	bool found_submodules = false;
+	char *wt_gitdir;
+
+	wt_gitdir = get_worktree_git_dir(wt);
+
+	if (is_directory(worktree_git_path(wt, "modules"))) {
+		/*
+		 * There could be false positives, e.g. the "modules"
+		 * directory exists but is empty. But it's a rare case and
+		 * this simpler check is probably good enough for now.
+		 */
+		found_submodules = true;
+	} else if (read_index_from(&istate, worktree_git_path(wt, "index"),
+				   wt_gitdir) > 0) {
+		for (unsigned int i = 0; i < istate.cache_nr; i++) {
+			struct cache_entry *ce = istate.cache[i];
+			int err;
+
+			if (!S_ISGITLINK(ce->ce_mode))
+				continue;
+
+			strbuf_reset(&path);
+			strbuf_addf(&path, "%s/%s", wt->path, ce->name);
+			if (!is_submodule_populated_gently(path.buf, &err))
+				continue;
+
+			found_submodules = true;
+			break;
+		}
+	}
+	discard_index(&istate);
+	strbuf_release(&path);
+	free(wt_gitdir);
+	return found_submodules;
+}
+
+bool worktree_has_changes(const struct worktree *wt)
+{
+	struct child_process cp = CHILD_PROCESS_INIT;
+	char buf[1];
+	bool has_changes;
+	int ret;
+
+	strvec_pushf(&cp.env, "%s=%s/.git",
+		     GIT_DIR_ENVIRONMENT, wt->path);
+	strvec_pushf(&cp.env, "%s=%s",
+		     GIT_WORK_TREE_ENVIRONMENT, wt->path);
+	strvec_pushl(&cp.args, "status",
+		     "--porcelain", "--ignore-submodules=none",
+		     NULL);
+	cp.git_cmd = 1;
+	cp.dir = wt->path;
+	cp.out = -1;
+	if (start_command(&cp))
+		die_errno(_("failed to run 'git status' on '%s'"), wt->path);
+	has_changes = xread(cp.out, buf, sizeof(buf)) != 0;
+	close(cp.out);
+	ret = finish_command(&cp);
+	if (ret && !has_changes)
+		die_errno(_("failed to run 'git status' on '%s', code %d"),
+			  wt->path, ret);
+	return has_changes;
+}
+
 void update_worktree_location(struct worktree *wt, const char *path_,
 			      int use_relative_paths)
 {
diff --git a/worktree.h b/worktree.h
index fbb2757f5b..93a3d3c172 100644
--- a/worktree.h
+++ b/worktree.h
@@ -129,6 +129,17 @@ int validate_worktree(const struct worktree *wt,
 		      struct strbuf *errmsg,
 		      unsigned flags);
 
+/*
+ * Return true if the worktree has populated submodules.
+ */
+bool worktree_has_submodules(const struct worktree *wt);
+
+/*
+ * Return true if the worktree has modified or untracked files. Dies if
+ * "git status" cannot be run there.
+ */
+bool worktree_has_changes(const struct worktree *wt);
+
 /*
  * Update worktrees/xxx/gitdir with the new path.
  */
-- 
gitgitgadget

