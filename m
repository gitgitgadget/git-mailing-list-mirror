Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980324;
	b=uuDOpBcsqPs5rXfscXkDvzo0wxdg9naf4KCamsC6/BfjXh0b3aYdXYdHwAdZnFsWeXyF
	 /pJ1e1tiyatWVqEyQLL9bejTgwrb+fYEeVz7j3z6aej/W4b3AM2X1ho2CZ4DA8h+PpPzb
	 V7ouizfP1pUiLy6myZFl1huWjbSZJL2kjqqNJR2aEGkHF3iPTjcX5qx2qjg0j1slvqWAu
	 gN7beowYXLcAshyWe+pMtFn8demfGbDZkWnJnikBhUuss2H8dbnAwzKLXrwzDTFdnY8/X
	 iyFKs7zScnlhcnWUgEua0Ftm9CKv8kTZWOaAMO2yHyuVmznYBSs62LXVgw6IJ8a2IKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=Jw80m6Sz8BtOz8UtsgRf1S5RMXKQC9Yx9UbOjE1+/Fw=;
	b=4y19Rt+pDuIB/wnjE1osBMQijlP6QDM/1zaOrRtxjkwN2ik39SLDeNAlJT5u/PWR9VvG
	 qcYX138cyZ6ZN93CvTFGQ+vG4K2AfvZ90BFhVSMX6mnMsHbaXr/yQOmR2DooJo2kVhG0+
	 5JCJo7eTDng8eqE/Wrz2Nz7qbg5NIsBWOV+3AB2cxVwzR08V3EBaxyV5/ceh0DPw2x+QD
	 oyeASBkkqK314YhApMJQF1ko2I8KM3XFCf05hNWi1iUPUdH1IskE1ZPECUI3RBjPKgk+R
	 OYAjUhhZRtl9CfCN3mCiA2nclDX+r9nyD11ADwCBCj/7NO/h6K1KoLIvDBcX2oKW5AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+mrg8AG;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE3A606A334
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE3A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+mrg8AG
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7af9a67fso8782176d6.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980323; x=1798585123; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jw80m6Sz8BtOz8UtsgRf1S5RMXKQC9Yx9UbOjE1+/Fw=;
        b=U+mrg8AGPE0bZZ05SYuqq3zfpLqBBFiwXKewiUdwHFK7WsR6xBsJCY2s4qDqjRUVgd
         7xo4jE11c+/3FRh7q1Vle6mH+F+2Xm5J7v2Oi9m8RT3BsBnviuCmEeyoUc0GXDGMPP2d
         /qjmqMhdlAii8jW2SzN35xuGxqPLzV+KZDRRdG1u6JYcXpwQBB0nujGP4HR/7Cr7Y7u0
         z7xZDu0ih9twymD/AxGWbnTH1u79WgDmlXTI8Lb5wYMjjsPA2SIvEKP5wuAb1tLvHKZv
         xUiFC9gvVHP921cMLchl+Hp7DUB70xUpEdbD9WRIUVlJPdP1i4UJK6EfR+U9vgXqIQjZ
         6dbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980323; x=1798585123;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jw80m6Sz8BtOz8UtsgRf1S5RMXKQC9Yx9UbOjE1+/Fw=;
        b=T5+dJ0M8SisclpW5Kp46ch0YpI5RiNq1z8rOxrH2tlbd+ydVR4QKId3JZMteJ9ixF4
         IYdYHA+w5WjD2fYBaZ5WfIwYarc3e6/8ZiCkOhrGkTRRXcsTpdKJlYMBzW1kxm+terU5
         eDVb89RMJwpR/PtKr55sR161Lhn2ntV7vYD38Mr0DAbNgOac3S+fr+tbW+uE1QhNs/N4
         DiZqN2Fs85F+aRNGVgzLcoiYVDLEedI8UU9CkqfWLQU1XZCFjesHkDfIMChZkfJJ079I
         OFJ0vpMitF8UjznN82WV8EeimnsQY2JJ6j9wyrzxxQoG4WJ2iBDf733dkHEuLWwBEKN6
         8DTw==
X-Gm-Message-State: AB4q+uGPpT2SGSgmTa4cDEj/MRgMNRTvPOpvSxxiQzERZXRyL5ltHXHi
	aJnIjTFIeQWkG0MVCIMLhXJfg8l6SwoBtq6LuAPqdHxrhjCTTBjXBSiqLlSX6w==
X-Gm-Gg: AZFdTZcBgKG/o4TUkEWghXaLL+mqoZvmrtK09xUnE28bg5G0w0MPMThnBnrIqQrVkMF
	G2NxMO0U0YZsDDCAyPrFc6LR3b6WWDgTwaLfZvt6UVy3HpeYKGBCz27uekNU18xXL+NKyAcDPm8
	WN1lMdTcYtNBBI6MbHsWHVrGOb/kcNJR+oDZZhr8ntQhiqDrP3xod24pkLSZ29qJlRKRlufj3zA
	lvHcaG5VJeJ69vwSWOaemf6uF3/Tf7tj7SDxLkNOJKwU7l0Yrrc8Q8DAZ3yob3piHtcFrtlsnPA
	SihrWQp1l10rZLZVemW04Jzs2d49VHd9Hnp4sweHKG0nNKKnT+9T0QcCMjHtIByFPpLah9zkH3w
	EhiZqgyFmSaY/SiKyUNl0bLEsDT5l1I7Jq4gqyy/23qNn35FpxUmBdyRu4mBcwQ8lfHLuCd7uyv
	uUq/aeV2T46B4X/7p/MirM4XTrjNvJf2NkpLLNarDnORHPtFE8pZd5gk7AI0Bjumko3MVt69wmb
	s7udgZEPaQ+QKdMW26uE77rLMqc5eYY2dn1Oc9iIWgszm5c6iXFpp8DSeB4H0vpIOgegDcInDLH
	96zx+Ji8WQGGyMQev47SC5LoF85gIxc8RGZXkWnDi1Yr0WC0hb37Yw==
X-Received: by 2002:a05:6214:dce:b0:924:8508:be80 with SMTP id 6a1803df08f44-9249fc2d3a3mr67659776d6.7.1797980322816;
        Tue, 22 Dec 2026 14:58:42 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92650bb840asm2968346d6.30.2026.12.22.14.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:42 -0800 (PST)
Message-Id: <1761d4d525562b71e6586003baf97a86d40b6da4.1797980313.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:32 +0000
Subject: [PATCH v2 6/7] push: offer a force push after rewriting pushed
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
  hint: 'git push --force-with-lease origin topic'.
  hint: See the 'Note about fast-forwards' in 'git push --help' for details.

Offer the force push only when the remote-tracking branch is at that
tip as well. With a missing or stale remote-tracking branch
"git push --force-with-lease" is rejected with "stale info", so the
hint to pull stays as it is.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/push.c           | 20 +++++++++--
 builtin/send-pack.c      |  3 +-
 t/t6040-tracking-info.sh | 43 +++++++++++++++++++++++
 transport.c              | 76 ++++++++++++++++++++++++++++++++++++----
 transport.h              | 19 +++++-----
 5 files changed, 143 insertions(+), 18 deletions(-)

diff --git a/builtin/push.c b/builtin/push.c
index bc0ed04a1e..92c2b5922d 100644
--- a/builtin/push.c
+++ b/builtin/push.c
@@ -302,6 +302,13 @@ static const char message_advice_pull_from_branch_before_push[] =
 	   "to integrate the remote changes.\n"
 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
 
+static const char message_advice_pull_or_force_before_push[] =
+	N_("Updates were rejected because '%s' has diverged\n"
+	   "from your current branch. Use 'git pull %s %s'\n"
+	   "to integrate the remote changes, or replace them with\n"
+	   "'git push --force-with-lease %s %s'.\n"
+	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
+
 static const char message_advice_checkout_pull_push[] =
 	N_("Updates were rejected because a pushed branch tip is behind its remote\n"
 	   "counterpart. If you want to integrate the remote changes, use 'git pull'\n"
@@ -329,13 +336,15 @@ static const char message_advice_ref_needs_update[] =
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
+	bool lease_holds = reject_reasons & REJECT_NON_FF_HEAD_TRACKED;
 
 	if (!advice_enabled(ADVICE_PUSH_NON_FF_CURRENT) || !advice_enabled(ADVICE_PUSH_UPDATE_REJECTED))
 		return;
@@ -350,7 +359,12 @@ static void advise_pull_before_push(struct remote *push_remote)
 		tracking_name = refs_shorten_unambiguous_ref(
 			get_main_ref_store(the_repository), tracking, 0);
 
-	if (tracking && (!upstream || strcmp(tracking, upstream)))
+	if (tracking && lease_holds &&
+	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
+		advise(_(message_advice_pull_or_force_before_push),
+		       tracking_name, remote->name, branch->name,
+		       remote->name, branch->name);
+	else if (tracking && (!upstream || strcmp(tracking, upstream)))
 		advise(_(message_advice_pull_from_branch_before_push),
 		       tracking_name, remote->name, branch->name);
 	else
@@ -436,7 +450,7 @@ static int push_with_options(struct transport *transport, struct refspec *rs,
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
index 8458a87527..82e7f0dd5d 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -864,6 +864,25 @@ test_expect_success 'push to the upstream branch' '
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
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        feature21 -> feature21 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because ${SQ}origin/feature21${SQ} has diverged
+	hint: from your current branch. Use ${SQ}git pull origin feature21${SQ}
+	hint: to integrate the remote changes, or replace them with
+	hint: ${SQ}git push --force-with-lease origin feature21${SQ}.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
 	test_cmp expect actual
 '
 
@@ -891,4 +910,28 @@ test_expect_success 'push of another branch to the name of the current branch' '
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
 test_done
diff --git a/transport.c b/transport.c
index 61dd52cf17..5626dd45ce 100644
--- a/transport.c
+++ b/transport.c
@@ -897,8 +897,68 @@ static bool is_push_of_head(const struct ref *ref, const char *head)
 				 !strcmp(ref->peer_ref->name, head));
 }
 
-void transport_print_push_status(const char *dest, struct ref *refs,
-				  int verbose, int porcelain, unsigned int *reject_reasons)
+struct reflog_has_tip_cb_data {
+	const struct object_id *target;
+	int found;
+};
+
+static int reflog_has_tip(const char *refname UNUSED,
+			   struct object_id *old_oid UNUSED,
+			   struct object_id *new_oid,
+			   const char *committer UNUSED,
+			   timestamp_t timestamp UNUSED,
+			   int tz UNUSED, const char *msg UNUSED,
+			   void *cb_data)
+{
+	struct reflog_has_tip_cb_data *cb = cb_data;
+
+	if (!oideq(new_oid, cb->target))
+		return 0;
+	cb->found = 1;
+	return 1;
+}
+
+/*
+ * Was "refname" ever at "oid" according to its reflog? Then a remote
+ * sitting at "oid" carries no work we have not seen, only commits we
+ * have since rewritten, for example with 'commit --amend' or 'rebase'.
+ */
+static int local_ref_used_to_be_at(const char *refname,
+				    const struct object_id *oid)
+{
+	struct reflog_has_tip_cb_data cb = { .target = oid };
+
+	refs_for_each_reflog_ent_reverse(get_main_ref_store(the_repository),
+					 refname, reflog_has_tip, &cb);
+	return cb.found;
+}
+
+/*
+ * Is the remote-tracking branch of "ref" at the tip the remote has?
+ * If not, 'git push --force-with-lease' is rejected as stale.
+ */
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
+	tracking = apply_refspecs(&remote->fetch, ref->name);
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
@@ -932,9 +992,13 @@ void transport_print_push_status(const char *dest, struct ref *refs,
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
@@ -1600,8 +1664,8 @@ int transport_push(struct repository *r,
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

