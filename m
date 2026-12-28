Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479215;
	b=Nz9TLFt8nnOAkJqFBZBvaOidqjqlftd7/6MQr34PsOR+0AQTLOu4DnIgK2krdORyyo20
	 YadCekh8GviD86euffxfMh3etpDGxwEDLuTtSZ8fYpB8DwzYNivsMSbmd1yvAbY2zycFl
	 rtClF3hyz4UJ0/7DDsUy+WfG4QjTyPU9GTnckpuar/wyyDe7R4gYtw/vcXVeL27uFCiQk
	 1nZTYti8h3jF2yG/aTwvna/NVxKuqoezO53BgRYdDQkyyYIy4evSJvmVVqShK1glhaBlZ
	 h8K/l7sYYagV3ZQYU84DC/wYewpkoIZaK7nwdS4btlKW+efA7Y1EEb8soEDBuYnLl7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=nYYyCA2qHyock71QO3tBQTQw0nuDQszjHWFxLdWQ3xU=;
	b=lEwxEx0BV50VixIbyfzDcrUGKmF5afp3Eg6FRpdMKEg8DMvT+IJiywJyNH6PHWSf43qW
	 WnTwguDmFznpNwqll/u7/bh88FSgtNgfVwKYYr91N2PjfosgcPTycUH5SfXzXXudE7pWC
	 i2L+pA+WTglgORmYXxEiPkPiMwo/DBQOSAfeeI5WE0e34qwneMNUy98aAnWzS4GG2OPS6
	 7e8+xH1yKSIXWOh6ZoN3opnXm4iregTjxFxlRY6KZJ+wNx/TIwSZEYb0d8835HuamUgfw
	 Px9Q0gZLAe8s0P/O14vPbk5Hkl9BYRSTAL8Tz2PtsTbIE5bktiwqmbmphW59c/ECg8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwk01wJx;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACD3606A686
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACD3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwk01wJx
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56074c14164so65226441cf.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479214; x=1799084014; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nYYyCA2qHyock71QO3tBQTQw0nuDQszjHWFxLdWQ3xU=;
        b=fwk01wJxD7HPwv4vAi73x5zx7eF95kwOCdKJGSCYFmffnC74H++silwjIKVo2gQR1L
         pJXgDQh5mQEu4jQRhgj6uW/7UCZrX/0aj7zzy9OyTyUE3N/o4b2wxaHKavWm5l73RRWR
         VRMlsrOT2W2Znz3i1kf4x145xTHAX4iCCDWMQoOElF2LD0WzxS2RUZ7OHUyEVJGodSLz
         vKPuzNVulPMOYkUGYzyMzUMMBAlt1HKzmCqZyeF7oLxlLh83nyPqU4I2emKl/ZmbgcCq
         MMEwLWCOLGa6m0jo2FO0QG2eeZhez1zt0Pmwpq4xcvuhdMWJMTKuMQUfb2vHze6zdiSN
         Rubg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479214; x=1799084014;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nYYyCA2qHyock71QO3tBQTQw0nuDQszjHWFxLdWQ3xU=;
        b=Vb6ftMUUx5JGkd8+f7pmvweZ67YGo1zvsbs1ox8H3ufbzKRDgaQ+gnaFph3GG4Ayq0
         5x3CfDiqLANGlEXAxukqWvG425/wyGzu9JFU4FXtoE2szsasXddIoRqc/vo9hNGyeTTc
         O3Yrin5rYL5/FEB7ASkXn8qDprGAML2P1MbdLmNvveT1NmsRn/BVGXVkrqoTqjDbS+om
         Wi+FoL6oUK0ewywYZueEpiSfQPi91fVoGqXQVpPPi9cxoDFhk41K5XcqscjhShHfGuAr
         Hh7lElAnoHQ+8+ySm8LqG41ffTPiC4cXiUyiqkuW17F0ZvrB6qzp24eDIRuGu8M+vQjz
         uScg==
X-Gm-Message-State: AB4q+uEBvQMRqaEVJgHHWAdFsopgBrAVszcdzH63TpshFxkgI9m0J/5p
	51sfTGTM4GQoORbScmHAkwpaQR3nXecD+f12l1nI461zjRL17ZQjo5PC+8mBODB9
X-Gm-Gg: AZFdTZcK/YeqkIW1TjcUwzHhku9qsjl0WEySUuMY97NMCUuiU7sV4S7y23Q9BfzgXSe
	R7NCk8MM9yisMFC+shysOnUCtyAELhUqt1QAXG9KsFH1oGAjD7KS6FFCtQ9XOb4pF7du+56vuJ/
	b9nsk8gh14IDnGEgfcAlCbS8lB2V6zpzkCtQ1LHwUd8DWDV2ZVKCk/O1JbhCYm6fwBhrJobPv1r
	DHf52iDi5nV1CVb4zgujh4LftlvgYJyoOdxtoKmMPNy0vq93+qGd5+IZ1ChxRB4lVGlJkKFuJyE
	jlOcscSV2YTX/imEH9vqXkoM0jb9mviiCz++R1rIUAx1bXjtTkSig1dDnRZdz3r2dZlro0SXLvT
	imp/CQrS5qoTIamjUtsZj3x7HoHOl+mF08jHXtY3CLtdtbQsD4Yx18ElsDeP06i0ardRoXwgqZs
	w2N6Em8+6aae+yX/+B8Y1SeAjxBP+h/MUdQ0ajtiy1UMc8aECa7CXB9sqYphSb8d9wSA9Uzjzlr
	u757pb/m8YZDUXcmRINpRzZzI9YjT67hZ19V7MlQ6hallUN/tQe3+Ay7CjuVyI1xu7H0aOPOXER
	upywm854mfFg03gGZkVSLtafdfqxQRdZGMjin2sj114k0X2JTmNIkg==
X-Received: by 2002:a05:622a:1649:b0:560:73ed:2807 with SMTP id d75a77b69052e-5608f3d4c47mr333256411cf.9.1798479213682;
        Mon, 28 Dec 2026 09:33:33 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm124256576d6.38.2026.12.28.09.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:33 -0800 (PST)
Message-Id: <58a972856194ec6b3fd7151358a42f8f0b7d386e.1798479203.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:23 +0000
Subject: [PATCH v3 7/7] push: offer a force push after rewriting pushed
 commits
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
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

After amending or rebasing commits you already pushed, "git push" is
rejected with a hint to run "git pull" first. Pulling merges the old
copies of the same work back in.

When the rejected remote tip is a commit your branch pointed to before,
according to its reflog, the remote carries no work you have not seen.
Name the branch and offer a force push next to the pull:

  hint: Updates were rejected because 'origin/topic' has diverged
  hint: from your current branch. Use 'git pull origin topic'
  hint: to integrate the remote changes, or replace them with
  hint: 'git push --force-with-lease=topic:1a2b3c4 origin topic'.
  hint: See the 'Note about fast-forwards' in 'git push --help' for details.

The force push names the rejected tip as the commit to replace, so it
is refused if someone else pushes to the branch in the meantime, also
after a fetch has brought their commits in.

Offer the force push only when the remote-tracking branch is at the
rejected tip as well. With a missing or stale remote-tracking branch
the hint to pull stays as it is.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/push.c           | 26 ++++++++++++--
 builtin/send-pack.c      |  3 +-
 t/t6040-tracking-info.sh | 74 ++++++++++++++++++++++++++++++++++++++++
 transport.c              | 37 ++++++++++++++++----
 transport.h              | 19 ++++++-----
 5 files changed, 141 insertions(+), 18 deletions(-)

diff --git a/builtin/push.c b/builtin/push.c
index fea9a471ab..9805ad0be8 100644
--- a/builtin/push.c
+++ b/builtin/push.c
@@ -324,6 +324,13 @@ static const char message_advice_pull_from_branch_before_push[] =
 	   "to integrate the remote changes.\n"
 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
 
+static const char message_advice_pull_or_force_before_push[] =
+	N_("Updates were rejected because '%s' has diverged\n"
+	   "from your current branch. Use 'git pull %s %s'\n"
+	   "to integrate the remote changes, or replace them with\n"
+	   "'git push --force-with-lease=%s:%s %s %s'.\n"
+	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
+
 static const char message_advice_checkout_pull_push[] =
 	N_("Updates were rejected because a pushed branch tip is behind its remote\n"
 	   "counterpart. If you want to integrate the remote changes, use 'git pull'\n"
@@ -351,13 +358,16 @@ static const char message_advice_ref_needs_update[] =
 	   "remote changes, use 'git pull' before pushing again.\n"
 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
 
-static void advise_pull_before_push(struct remote *push_remote)
+static void advise_pull_before_push(struct remote *push_remote,
+				    unsigned int reject_reasons)
 {
 	struct branch *branch = branch_get(NULL);
 	struct remote *remote = NULL;
 	const char *upstream = NULL;
 	char *tracking = NULL;
 	char *tracking_name = NULL;
+	struct object_id rejected_tip;
+	bool tracking_is_current = reject_reasons & REJECT_NON_FF_HEAD_TRACKED;
 
 	if (!advice_enabled(ADVICE_PUSH_NON_FF_CURRENT) || !advice_enabled(ADVICE_PUSH_UPDATE_REJECTED))
 		return;
@@ -372,7 +382,17 @@ static void advise_pull_before_push(struct remote *push_remote)
 		tracking_name = refs_shorten_unambiguous_ref(
 			get_main_ref_store(the_repository), tracking, 0);
 
-	if (tracking && (!upstream || strcmp(tracking, upstream)))
+	if (tracking && tracking_is_current &&
+	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE) &&
+	    !refs_read_ref(get_main_ref_store(the_repository), tracking,
+			   &rejected_tip))
+		advise(_(message_advice_pull_or_force_before_push),
+		       tracking_name, remote->name, branch->name,
+		       branch->name,
+		       repo_find_unique_abbrev(the_repository, &rejected_tip,
+					       DEFAULT_ABBREV),
+		       remote->name, branch->name);
+	else if (tracking && (!upstream || strcmp(tracking, upstream)))
 		advise(_(message_advice_pull_from_branch_before_push),
 		       tracking_name, remote->name, branch->name);
 	else
@@ -458,7 +478,7 @@ static int push_with_options(struct transport *transport, struct refspec *rs,
 		return 0;
 
 	if (reject_reasons & REJECT_NON_FF_HEAD) {
-		advise_pull_before_push(remote);
+		advise_pull_before_push(remote, reject_reasons);
 	} else if (reject_reasons & REJECT_NON_FF_OTHER) {
 		advise_checkout_pull_push();
 	} else if (reject_reasons & REJECT_ALREADY_EXISTS) {
diff --git a/builtin/send-pack.c b/builtin/send-pack.c
index 4e6a45ba30..89601e3d9d 100644
--- a/builtin/send-pack.c
+++ b/builtin/send-pack.c
@@ -336,7 +336,8 @@ int cmd_send_pack(int argc,
 	ret |= finish_connect(conn);
 
 	if (!helper_status)
-		transport_print_push_status(dest, remote_refs, args.verbose, 0, &reject_reasons);
+		transport_print_push_status(remote, dest, remote_refs,
+					    args.verbose, 0, &reject_reasons);
 
 	if (!args.dry_run && remote) {
 		struct ref *ref;
diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index 88ebc28a13..7837e3c951 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -963,6 +963,26 @@ test_expect_success 'push to the upstream branch' '
 	hint: use ${SQ}git pull${SQ} before pushing again.
 	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
 	EOF
+	test_cmp expect actual &&
+	(
+		cd test &&
+		git pull --rebase &&
+		git push &&
+		echo amended >mine21 &&
+		git commit -a --amend --no-edit &&
+		test_must_fail git push 2>../actual
+	) &&
+	pushed=$(git -C test rev-parse --short origin/feature21) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature21 -> feature21 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because ${SQ}origin/feature21${SQ} has diverged
+	hint: from your current branch. Use ${SQ}git pull origin feature21${SQ}
+	hint: to integrate the remote changes, or replace them with
+	hint: ${SQ}git push --force-with-lease=feature21:$pushed origin feature21${SQ}.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
 	test_cmp expect actual
 '
 
@@ -990,4 +1010,58 @@ test_expect_success 'push of another branch to the name of the current branch' '
 	test_cmp expect actual
 '
 
+test_expect_success 'push after rewriting pushed commits without the remote-tracking branch' '
+	(
+		cd test &&
+		git checkout -b feature23 origin/main &&
+		advance work23 &&
+		git push -u origin feature23 &&
+		echo amended >work23 &&
+		git commit -a --amend --no-edit &&
+		git branch -dr origin/feature23 &&
+		test_must_fail git push 2>../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature23 -> feature23 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because the tip of your current branch is behind
+	hint: its remote counterpart. If you want to integrate the remote changes,
+	hint: use ${SQ}git pull${SQ} before pushing again.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect actual
+'
+
+test_expect_success 'push after rewriting pushed commits with a stale remote-tracking branch' '
+	(
+		cd test &&
+		git checkout -b feature24 origin/main &&
+		advance work24 &&
+		git push -u origin feature24 &&
+		advance more24 &&
+		git push
+	) &&
+	git branch -f feature24 feature24^ &&
+	(
+		cd test &&
+		git reset --hard HEAD^ &&
+		echo amended >work24 &&
+		git commit -a --amend --no-edit &&
+		test_must_fail git push 2>../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature24 -> feature24 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because the tip of your current branch is behind
+	hint: its remote counterpart. If you want to integrate the remote changes,
+	hint: use ${SQ}git pull${SQ} before pushing again.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect actual
+'
+
 test_done
diff --git a/transport.c b/transport.c
index 61dd52cf17..6c77567489 100644
--- a/transport.c
+++ b/transport.c
@@ -897,8 +897,29 @@ static bool is_push_of_head(const struct ref *ref, const char *head)
 				 !strcmp(ref->peer_ref->name, head));
 }
 
-void transport_print_push_status(const char *dest, struct ref *refs,
-				  int verbose, int porcelain, unsigned int *reject_reasons)
+/* Is the remote-tracking branch of "ref" at the tip the remote has? */
+static bool tracking_ref_is_current(struct remote *remote,
+				    const struct ref *ref)
+{
+	struct object_id oid;
+	char *tracking;
+	bool current;
+
+	if (!remote)
+		return false;
+	remote = repo_remote_for_push_tracking(the_repository, remote);
+	tracking = remote_tracking_refname(remote, ref->name);
+	current = tracking &&
+		  !refs_read_ref(get_main_ref_store(the_repository),
+				 tracking, &oid) &&
+		  oideq(&oid, &ref->old_oid);
+	free(tracking);
+	return current;
+}
+
+void transport_print_push_status(struct remote *remote, const char *dest,
+				  struct ref *refs, int verbose, int porcelain,
+				  unsigned int *reject_reasons)
 {
 	struct ref *ref;
 	int n = 0;
@@ -932,9 +953,13 @@ void transport_print_push_status(const char *dest, struct ref *refs,
 						   porcelain, summary_width);
 		if (ref->status == REF_STATUS_REJECT_NONFASTFORWARD) {
 			if (head != NULL && !strcmp(head, ref->name) &&
-			    is_push_of_head(ref, head))
+			    is_push_of_head(ref, head)) {
 				*reject_reasons |= REJECT_NON_FF_HEAD;
-			else
+				if (local_ref_used_to_be_at(head, &ref->old_oid))
+					*reject_reasons |= REJECT_NON_FF_HEAD_REWRITE;
+				if (tracking_ref_is_current(remote, ref))
+					*reject_reasons |= REJECT_NON_FF_HEAD_TRACKED;
+			} else
 				*reject_reasons |= REJECT_NON_FF_OTHER;
 		} else if (ref->status == REF_STATUS_REJECT_ALREADY_EXISTS) {
 			*reject_reasons |= REJECT_ALREADY_EXISTS;
@@ -1600,8 +1625,8 @@ int transport_push(struct repository *r,
 	ret = push_ret | err;
 
 	if (!quiet || err)
-		transport_print_push_status(transport->url, remote_refs,
-				verbose | porcelain, porcelain,
+		transport_print_push_status(transport->remote, transport->url,
+				remote_refs, verbose | porcelain, porcelain,
 				reject_reasons);
 
 	if (flags & TRANSPORT_PUSH_SET_UPSTREAM)
diff --git a/transport.h b/transport.h
index cb262ee3da..e61c3881bb 100644
--- a/transport.h
+++ b/transport.h
@@ -254,12 +254,14 @@ int transport_set_option(struct transport *transport, const char *name,
 void transport_set_verbosity(struct transport *transport, int verbosity,
 	int force_progress);
 
-#define REJECT_NON_FF_HEAD      0x01
-#define REJECT_NON_FF_OTHER     0x02
-#define REJECT_ALREADY_EXISTS   0x04
-#define REJECT_FETCH_FIRST      0x08
-#define REJECT_NEEDS_FORCE      0x10
-#define REJECT_REF_NEEDS_UPDATE 0x20
+#define REJECT_NON_FF_HEAD         0x01
+#define REJECT_NON_FF_OTHER        0x02
+#define REJECT_ALREADY_EXISTS      0x04
+#define REJECT_FETCH_FIRST         0x08
+#define REJECT_NEEDS_FORCE         0x10
+#define REJECT_REF_NEEDS_UPDATE    0x20
+#define REJECT_NON_FF_HEAD_REWRITE 0x40
+#define REJECT_NON_FF_HEAD_TRACKED 0x80
 
 int transport_push(struct repository *repo,
 		   struct transport *connection,
@@ -350,8 +352,9 @@ void transport_update_tracking_ref(struct remote *remote, struct ref *ref, int v
 
 int transport_refs_pushed(struct ref *ref);
 
-void transport_print_push_status(const char *dest, struct ref *refs,
-		  int verbose, int porcelain, unsigned int *reject_reasons);
+void transport_print_push_status(struct remote *remote, const char *dest,
+		  struct ref *refs, int verbose, int porcelain,
+		  unsigned int *reject_reasons);
 
 /* common method used by transport-helper.c and send-pack.c */
 void reject_atomic_push(struct ref *refs, int mirror_mode);
-- 
gitgitgadget
