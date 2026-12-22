Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980317;
	b=zBwtewGe9kL/5rxyAzWWsR068I0HW6aYYljeojglhXik+FifZ8VfIaHsZo4Xbqq2Fw7k
	 awhnir4xoATl96I1gnGLczBmAco5SPeFJnnUXkWlvpfHAHVCw0sNuNoQKtlCRJtQtkPTs
	 hCcemmYGJOrx30MywBAYS0tSIwzokcCEHmuTdYVTft3Isnszz7y08Cq+DJjzF3Df45zM/
	 BBfT9tyn57bSJ6tuRmksc0IpvnhwXb8xUUmfHFmpO5fP2q31+go/w4j3XHKXmxdGTgR/e
	 n5WCkgVioNb2AQEO5OLlriDUhdvK2pwO7tlubTRyIpNz/PaPv2v80cinEdsrVOmZMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=mhemtkiV+536Yfi6I0HBbosaz4XtBMQ7Q/jJqSwAthI=;
	b=bqwNqgJ0If/dzRvpRW5JOORcX6ooR5l2/QR+oo7xWlyeoubgKl949l2Cxdp4x/rfC3tl
	 BH/MqbxXCWPJUFGLRMnPboBxP3ZrQmZhfAmQ1IAqTlY+/F9X85CO2QyV9m/CcRM54/Bqr
	 2TsG0oW34qEPbZYB9ZWNvuJS/JoI5FiZjwAFOJMPMLFPY6/HHArWPFQeaRiuyLnN1I/ZZ
	 /hMHG5A2qB7QYqmQ5+bPXednqEQHGpmurPu4i/auFKReVfwQTyoB5cGj7Jyq42I99YJxU
	 3uP5KrsEb2OSPc69KVOPOIVxiYA8CMjUF7vucYynCLC87pKiQpLuGn8Zo5h6uzXFifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQBZ4JVS;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54DD606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQBZ4JVS
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5603e0fe3bcso13082601cf.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980316; x=1798585116; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mhemtkiV+536Yfi6I0HBbosaz4XtBMQ7Q/jJqSwAthI=;
        b=LQBZ4JVSS7ggoNR7gLCm8vnd6RK6U3bg53TfE7v1CkbjKhudt34lHzQAtPFR9Xl61m
         n+96k9mwO0TiehFVWz/cuwXzCelm8SQLF+AeB/nHgnxnySs4B5lPUQyuW6a2KhJ7UXqI
         00h0ZomBjcx/KgqlWb6UQmMxNamYKeeOvF9Z5wvoXrxvHkPexdBtjJJv1AE8i5lj5VYF
         HxgH9iLvfZ4dHJ2UgeVBklhUcUGl25dhA0DnxkW2RjW0oQhxPb8WAbsMHwNgE8ycKhQQ
         dQTTemU14t7V+YAiFMEM5aNJASjJf9xB9nkn6DnrVjPNAWTuDciWa/sZQ40+aJ4ajsjL
         TetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980316; x=1798585116;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mhemtkiV+536Yfi6I0HBbosaz4XtBMQ7Q/jJqSwAthI=;
        b=ECCZOM1KQaMqizuM9UkytI+WsLyQl7S7DRUtBLZU5m86kPyKBiWEP728/3oB4HnipB
         ONCbP0Vm0ItscCHtBTGPLmVL2fzFVF0um+Q96ragvnA79Ky4mIyPq5GNxSH5Rj4ypu7/
         50FRIRU+SGM2Zi/ApB4XKf99fsL6iqruRTmy8Z0gyd8Oht8pOgN9PcPPc8uUJHNLzX36
         sJxefdA9VO1zdg0on2JwSg4CBQd/Vd2fcXlVFyW7PbUrkoX+WjVL1tNPAHUbQcxMZX+D
         l3J+u3Bq+nJ6QQT2aLuengiBqS5Utd616iiOuokCP8RzOTedxc0ad9KXo7CZTXkJLMFx
         Hz/g==
X-Gm-Message-State: AB4q+uFoZnaoNjWqHAI8NTGvE+GkVACfd8Q2t6Qis0Q10LeSPPssGTi0
	MJuCmoDR4u0F0gepsRB3KjWoKzdWLjIX+ZbDiPYxibIcdM/09cF/GhauqRFBfw==
X-Gm-Gg: AZFdTZfcIDZLvsMOzHmtJaTllYhWDnooQG7iTQy4MCUPdgp3WzfizZ4vrsERtMlyez7
	KqzmgYN39gKcMcORk9fuPO/2V3crjeqzSL6XkQWNmZPL4GCJIS5c4KsDKD095j1LrqtaJBc/AV5
	RIYoLNam/QxmZlhZWrkEHhKH8sGla1NEbUDN+xzYHah1Qo3V9FcO5NhpUfj3u4jNZawUxoSfN2N
	8U35bS/FYKdalNXTnSpDnl1cMfa8DLoUnWfZp5UFGq3bPn39xApZDgziUTVtdJ7Ii/bgvbPhSGD
	3XnzrlsrU8C+0QPNPm0zb/xXE1VLW1kJmvEyFlNgGWAR/NcXiy+68x3mq3SMLR0VDPvQvpFj52s
	j7aCUsOfk3GAycqZYSjkkR6n/He8+luGn+x+jL840pyJSLLFNtgyqaQT5vuhYy8QABuffIIwKNY
	Pi9xkGPtypiothSBOk8JwG8j4axbbtNxx500oIBw93sb3sCnoD93gyfM6IeeFEwJO4RCAtIzcoT
	sQ3ccHQ8IZdo3AoHR0JktkOmBGf+8XIR/+bmfir872MdZJ4JTgQyN43Kn86t0qu532r4uIoS/jG
	Pqe2cmMULXzDaQ8IxuOFuDYHgshN9oBvdOGZCRQDTjtX772Fk2ULeMgLZWjGicWUlD1qfiDUBjk
	=
X-Received: by 2002:a05:622a:14cc:b0:560:8c33:7413 with SMTP id d75a77b69052e-5608f3be8cemr67421461cf.5.1797980315434;
        Tue, 22 Dec 2026 14:58:35 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5608e253e1dsm32391921cf.5.2026.12.22.14.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:34 -0800 (PST)
Message-Id: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:26 +0000
Subject: [PATCH v2 0/7] status, push: handle a push branch rebased onto a newer upstream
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
    Harald Nordgren <haraldnordgren@gmail.com>

git status now tells when the push branch only differs because your work was
rebased onto a newer upstream.

With status.compareBranches including @{push}, when your branch and the push
branch have diverged:

 * commits from @{upstream} are counted apart: (1 and 1 not in
   'upstream/main')
 * if the rest carry the same changes on both sides: (rebased cleanly on
   'upstream/main'), with a hint to git push --force-with-lease
 * if nothing came from @{upstream}, the message is unchanged

When git push is rejected because the branch it updates has diverged:

 * if someone else updated your upstream branch, the hint still says git
   pull
 * if you amended or rebased commits you already pushed, the hint offers git
   pull and git push --force-with-lease
 * if they were rebased cleanly, the hint offers git push --force-with-lease

Changes in v2:

 * New commit: a rejected git push origin other:topic while topic is checked
   out no longer gets the hints for the current branch.
 * The hints only offer git push --force-with-lease when the remote-tracking
   branch is at the tip the remote rejected. A missing or stale
   remote-tracking branch gets the hint to pull.
 * The new hints end with the pointer to the 'Note about fast-forwards' in
   git push --help.

Harald Nordgren (7):
  status: count push divergence outside the upstream
  status: say when the push branch was rebased cleanly
  status: suggest a force push after a clean rebase
  push: do not take a push of another branch for the current one
  push: name the branch to pull from when it is not the upstream
  push: offer a force push after rewriting pushed commits
  push: suggest a force push after a clean rebase

 builtin/push.c           |  68 ++++++++++-
 builtin/send-pack.c      |   3 +-
 remote.c                 | 132 ++++++++++++++++++---
 remote.h                 |   6 +
 t/t6040-tracking-info.sh | 248 +++++++++++++++++++++++++++++++++++++++
 transport.c              |  83 ++++++++++++-
 transport.h              |  19 +--
 7 files changed, 527 insertions(+), 32 deletions(-)


base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2437%2FHaraldNordgren%2Fstatus-push-not-in-upstream-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2437/HaraldNordgren/status-push-not-in-upstream-v2
Pull-Request: https://github.com/git/git/pull/2437

Range-diff vs v1:

 1:  e1651568b1 = 1:  d4153b004e status: count push divergence outside the upstream
 2:  dc0efefa0e = 2:  71fe3b4b4c status: say when the push branch was rebased cleanly
 3:  46f98796e7 = 3:  e910b9e868 status: suggest a force push after a clean rebase
 -:  ---------- > 4:  8ebc1b2cba push: do not take a push of another branch for the current one
 4:  b44f4cdeaf ! 5:  ba9286377c push: name the branch to pull from when it is not the upstream
     @@ Commit message
            hint: Updates were rejected because 'origin/topic' has diverged
            hint: from your current branch. Use 'git pull origin topic'
            hint: to integrate the remote changes.
     +      hint: See the 'Note about fast-forwards' in 'git push --help' for details.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     @@ builtin/push.c: static const char message_advice_pull_before_push[] =
      +static const char message_advice_pull_from_branch_before_push[] =
      +	N_("Updates were rejected because '%s' has diverged\n"
      +	   "from your current branch. Use 'git pull %s %s'\n"
     -+	   "to integrate the remote changes.");
     ++	   "to integrate the remote changes.\n"
     ++	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
      +
       static const char message_advice_checkout_pull_push[] =
       	N_("Updates were rejected because a pushed branch tip is behind its remote\n"
     @@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after a cl
      +	hint: Updates were rejected because ${SQ}origin/feature20${SQ} has diverged
      +	hint: from your current branch. Use ${SQ}git pull origin feature20${SQ}
      +	hint: to integrate the remote changes.
     ++	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
      +	EOF
      +	test_cmp expect actual
      +'
     @@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after a cl
      +	test_cmp expect actual
      +'
      +
     - test_done
     + test_expect_success 'push of another branch to the name of the current branch' '
     + 	(
     + 		cd test &&
 5:  740bf17e13 ! 6:  1761d4d525 push: offer a force push after rewriting pushed commits
     @@ Commit message
            hint: from your current branch. Use 'git pull origin topic'
            hint: to integrate the remote changes, or replace them with
            hint: 'git push --force-with-lease origin topic'.
     +      hint: See the 'Note about fast-forwards' in 'git push --help' for details.
     +
     +    Offer the force push only when the remote-tracking branch is at that
     +    tip as well. With a missing or stale remote-tracking branch
     +    "git push --force-with-lease" is rejected with "stale info", so the
     +    hint to pull stays as it is.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## builtin/push.c ##
      @@ builtin/push.c: static const char message_advice_pull_from_branch_before_push[] =
     - 	   "from your current branch. Use 'git pull %s %s'\n"
     - 	   "to integrate the remote changes.");
     + 	   "to integrate the remote changes.\n"
     + 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
       
      +static const char message_advice_pull_or_force_before_push[] =
      +	N_("Updates were rejected because '%s' has diverged\n"
      +	   "from your current branch. Use 'git pull %s %s'\n"
      +	   "to integrate the remote changes, or replace them with\n"
     -+	   "'git push --force-with-lease %s %s'.");
     ++	   "'git push --force-with-lease %s %s'.\n"
     ++	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
      +
       static const char message_advice_checkout_pull_push[] =
       	N_("Updates were rejected because a pushed branch tip is behind its remote\n"
     @@ builtin/push.c: static const char message_advice_ref_needs_update[] =
       {
       	struct branch *branch = branch_get(NULL);
       	struct remote *remote = NULL;
     + 	const char *upstream = NULL;
     + 	char *tracking = NULL;
     + 	char *tracking_name = NULL;
     ++	bool lease_holds = reject_reasons & REJECT_NON_FF_HEAD_TRACKED;
     + 
     + 	if (!advice_enabled(ADVICE_PUSH_NON_FF_CURRENT) || !advice_enabled(ADVICE_PUSH_UPDATE_REJECTED))
     + 		return;
      @@ builtin/push.c: static void advise_pull_before_push(struct remote *push_remote)
       		tracking_name = refs_shorten_unambiguous_ref(
       			get_main_ref_store(the_repository), tracking, 0);
       
      -	if (tracking && (!upstream || strcmp(tracking, upstream)))
     -+	if (tracking && (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
     ++	if (tracking && lease_holds &&
     ++	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
      +		advise(_(message_advice_pull_or_force_before_push),
      +		       tracking_name, remote->name, branch->name,
      +		       remote->name, branch->name);
     @@ builtin/push.c: static int push_with_options(struct transport *transport, struct
       		advise_checkout_pull_push();
       	} else if (reject_reasons & REJECT_ALREADY_EXISTS) {
      
     + ## builtin/send-pack.c ##
     +@@ builtin/send-pack.c: int cmd_send_pack(int argc,
     + 	ret |= finish_connect(conn);
     + 
     + 	if (!helper_status)
     +-		transport_print_push_status(dest, remote_refs, args.verbose, 0, &reject_reasons);
     ++		transport_print_push_status(remote, dest, remote_refs,
     ++					    args.verbose, 0, &reject_reasons);
     + 
     + 	if (!args.dry_run && remote) {
     + 		struct ref *ref;
     +
       ## t/t6040-tracking-info.sh ##
      @@ t/t6040-tracking-info.sh: test_expect_success 'push to the upstream branch' '
       	hint: use ${SQ}git pull${SQ} before pushing again.
     @@ t/t6040-tracking-info.sh: test_expect_success 'push to the upstream branch' '
      +	hint: from your current branch. Use ${SQ}git pull origin feature21${SQ}
      +	hint: to integrate the remote changes, or replace them with
      +	hint: ${SQ}git push --force-with-lease origin feature21${SQ}.
     ++	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
      +	EOF
       	test_cmp expect actual
       '
       
     +@@ t/t6040-tracking-info.sh: test_expect_success 'push of another branch to the name of the current branch' '
     + 	test_cmp expect actual
     + '
     + 
     ++test_expect_success 'push after rewriting pushed commits without the remote-tracking branch' '
     ++	(
     ++		cd test &&
     ++		git checkout -b feature23 origin/main &&
     ++		advance work23 &&
     ++		git push -u origin feature23 &&
     ++		echo amended >work23 &&
     ++		git commit -a --amend --no-edit &&
     ++		git branch -dr origin/feature23 &&
     ++		test_must_fail git push 2>../actual
     ++	) &&
     ++	url=$(git -C test config remote.origin.url) &&
     ++	cat >expect <<-EOF &&
     ++	To $url
     ++	 ! [rejected]        feature23 -> feature23 (non-fast-forward)
     ++	error: failed to push some refs to ${SQ}$url${SQ}
     ++	hint: Updates were rejected because the tip of your current branch is behind
     ++	hint: its remote counterpart. If you want to integrate the remote changes,
     ++	hint: use ${SQ}git pull${SQ} before pushing again.
     ++	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
     ++	EOF
     ++	test_cmp expect actual
     ++'
     ++
     + test_done
      
       ## transport.c ##
     -@@ transport.c: int transport_summary_width(const struct ref *refs)
     - 	return (2 * maxw + 3);
     +@@ transport.c: static bool is_push_of_head(const struct ref *ref, const char *head)
     + 				 !strcmp(ref->peer_ref->name, head));
       }
       
     +-void transport_print_push_status(const char *dest, struct ref *refs,
     +-				  int verbose, int porcelain, unsigned int *reject_reasons)
      +struct reflog_has_tip_cb_data {
      +	const struct object_id *target;
      +	int found;
     @@ transport.c: int transport_summary_width(const struct ref *refs)
      +	return cb.found;
      +}
      +
     - void transport_print_push_status(const char *dest, struct ref *refs,
     - 				  int verbose, int porcelain, unsigned int *reject_reasons)
     ++/*
     ++ * Is the remote-tracking branch of "ref" at the tip the remote has?
     ++ * If not, 'git push --force-with-lease' is rejected as stale.
     ++ */
     ++static bool tracking_ref_is_current(struct remote *remote,
     ++				    const struct ref *ref)
     ++{
     ++	struct object_id oid;
     ++	char *tracking;
     ++	bool current;
     ++
     ++	if (!remote)
     ++		return false;
     ++	remote = repo_remote_for_push_tracking(the_repository, remote);
     ++	tracking = apply_refspecs(&remote->fetch, ref->name);
     ++	current = tracking &&
     ++		  !refs_read_ref(get_main_ref_store(the_repository),
     ++				 tracking, &oid) &&
     ++		  oideq(&oid, &ref->old_oid);
     ++	free(tracking);
     ++	return current;
     ++}
     ++
     ++void transport_print_push_status(struct remote *remote, const char *dest,
     ++				  struct ref *refs, int verbose, int porcelain,
     ++				  unsigned int *reject_reasons)
       {
     + 	struct ref *ref;
     + 	int n = 0;
      @@ transport.c: void transport_print_push_status(const char *dest, struct ref *refs,
     - 			n += print_one_push_status(ref, dest, n,
       						   porcelain, summary_width);
       		if (ref->status == REF_STATUS_REJECT_NONFASTFORWARD) {
     --			if (head != NULL && !strcmp(head, ref->name))
     -+			if (head != NULL && !strcmp(head, ref->name)) {
     + 			if (head != NULL && !strcmp(head, ref->name) &&
     +-			    is_push_of_head(ref, head))
     ++			    is_push_of_head(ref, head)) {
       				*reject_reasons |= REJECT_NON_FF_HEAD;
      -			else
      +				if (local_ref_used_to_be_at(head, &ref->old_oid))
      +					*reject_reasons |= REJECT_NON_FF_HEAD_REWRITE;
     ++				if (tracking_ref_is_current(remote, ref))
     ++					*reject_reasons |= REJECT_NON_FF_HEAD_TRACKED;
      +			} else
       				*reject_reasons |= REJECT_NON_FF_OTHER;
       		} else if (ref->status == REF_STATUS_REJECT_ALREADY_EXISTS) {
       			*reject_reasons |= REJECT_ALREADY_EXISTS;
     +@@ transport.c: int transport_push(struct repository *r,
     + 	ret = push_ret | err;
     + 
     + 	if (!quiet || err)
     +-		transport_print_push_status(transport->url, remote_refs,
     +-				verbose | porcelain, porcelain,
     ++		transport_print_push_status(transport->remote, transport->url,
     ++				remote_refs, verbose | porcelain, porcelain,
     + 				reject_reasons);
     + 
     + 	if (flags & TRANSPORT_PUSH_SET_UPSTREAM)
      
       ## transport.h ##
      @@ transport.h: int transport_set_option(struct transport *transport, const char *name,
     @@ transport.h: int transport_set_option(struct transport *transport, const char *n
      +#define REJECT_NEEDS_FORCE         0x10
      +#define REJECT_REF_NEEDS_UPDATE    0x20
      +#define REJECT_NON_FF_HEAD_REWRITE 0x40
     ++#define REJECT_NON_FF_HEAD_TRACKED 0x80
       
       int transport_push(struct repository *repo,
       		   struct transport *connection,
     +@@ transport.h: void transport_update_tracking_ref(struct remote *remote, struct ref *ref, int v
     + 
     + int transport_refs_pushed(struct ref *ref);
     + 
     +-void transport_print_push_status(const char *dest, struct ref *refs,
     +-		  int verbose, int porcelain, unsigned int *reject_reasons);
     ++void transport_print_push_status(struct remote *remote, const char *dest,
     ++		  struct ref *refs, int verbose, int porcelain,
     ++		  unsigned int *reject_reasons);
     + 
     + /* common method used by transport-helper.c and send-pack.c */
     + void reject_atomic_push(struct ref *refs, int mirror_mode);
 6:  78571ebf5f ! 7:  0f16e8e8ad push: suggest a force push after a clean rebase
     @@ Commit message
            hint: Updates were rejected because 'origin/topic' has diverged
            hint: from your current branch, which was rebased cleanly on 'upstream/main'.
            hint: Use 'git push --force-with-lease origin topic' to replace it.
     +      hint: See the 'Note about fast-forwards' in 'git push --help' for details.
     +
     +    The comparison uses the remote-tracking branch, so it is only made
     +    when that branch is at the tip the remote rejected. If someone else
     +    updated the push branch since the last fetch, the hint to pull stays.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## builtin/push.c ##
      @@ builtin/push.c: static const char message_advice_pull_from_branch_before_push[] =
     - 	   "from your current branch. Use 'git pull %s %s'\n"
     - 	   "to integrate the remote changes.");
     + 	   "to integrate the remote changes.\n"
     + 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
       
      +static const char message_advice_force_after_clean_rebase[] =
      +	N_("Updates were rejected because '%s' has diverged\n"
      +	   "from your current branch, which was rebased cleanly on '%s'.\n"
     -+	   "Use 'git push --force-with-lease %s %s' to replace it.");
     ++	   "Use 'git push --force-with-lease %s %s' to replace it.\n"
     ++	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
      +
       static const char message_advice_pull_or_force_before_push[] =
       	N_("Updates were rejected because '%s' has diverged\n"
       	   "from your current branch. Use 'git pull %s %s'\n"
      @@ builtin/push.c: static void advise_pull_before_push(struct remote *push_remote,
     - 		tracking_name = refs_shorten_unambiguous_ref(
       			get_main_ref_store(the_repository), tracking, 0);
       
     --	if (tracking && (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
     -+	if (tracking && branch_rebased_cleanly(branch, tracking)) {
     + 	if (tracking && lease_holds &&
     +-	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
     ++	    branch_rebased_cleanly(branch, tracking)) {
      +		char *upstream_name = refs_shorten_unambiguous_ref(
      +			get_main_ref_store(the_repository), upstream, 0);
      +
     @@ builtin/push.c: static void advise_pull_before_push(struct remote *push_remote,
      +		       tracking_name, upstream_name,
      +		       remote->name, branch->name);
      +		free(upstream_name);
     -+	} else if (tracking && (reject_reasons & REJECT_NON_FF_HEAD_REWRITE)) {
     ++	} else if (tracking && lease_holds &&
     ++		   (reject_reasons & REJECT_NON_FF_HEAD_REWRITE)) {
       		advise(_(message_advice_pull_or_force_before_push),
       		       tracking_name, remote->name, branch->name,
       		       remote->name, branch->name);
     @@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after a cl
      +	hint: Updates were rejected because ${SQ}origin/feature19${SQ} has diverged
      +	hint: from your current branch, which was rebased cleanly on ${SQ}origin/main${SQ}.
      +	hint: Use ${SQ}git push --force-with-lease origin feature19${SQ} to replace it.
     ++	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
      +	EOF
      +	test_cmp expect push.err &&
      +	cat >expect <<-EOF &&
     @@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after a cl
       	nothing to commit, working tree clean
       	EOF
       	test_cmp expect actual
     +@@ t/t6040-tracking-info.sh: test_expect_success 'push after rewriting pushed commits without the remote-trac
     + 	test_cmp expect actual
     + '
     + 
     ++test_expect_success 'push after a clean rebase with a stale remote-tracking branch' '
     ++	test_config -C test push.default current &&
     ++	(
     ++		cd test &&
     ++		git checkout -b feature24 origin/main &&
     ++		advance work24 &&
     ++		git push
     ++	) &&
     ++	git checkout main &&
     ++	advance main24 &&
     ++	git checkout - &&
     ++	git checkout feature24 &&
     ++	advance other24 &&
     ++	git branch other24 &&
     ++	git checkout - &&
     ++	(
     ++		cd test &&
     ++		git fetch origin main other24 &&
     ++		git rebase origin/main &&
     ++		test_must_fail git push 2>../actual
     ++	) &&
     ++	url=$(git -C test config remote.origin.url) &&
     ++	cat >expect <<-EOF &&
     ++	To $url
     ++	 ! [rejected]        feature24 -> feature24 (non-fast-forward)
     ++	error: failed to push some refs to ${SQ}$url${SQ}
     ++	hint: Updates were rejected because ${SQ}origin/feature24${SQ} has diverged
     ++	hint: from your current branch. Use ${SQ}git pull origin feature24${SQ}
     ++	hint: to integrate the remote changes.
     ++	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
     ++	EOF
     ++	test_cmp expect actual
     ++'
     ++
     + test_done

-- 
gitgitgadget
