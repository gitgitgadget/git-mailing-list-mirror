Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479208;
	b=NWvqXJYpWeGlFhEAOKBESDttyOgFpjYRIgDE9/emQEQZwc60WbHOBqvZEyyHHatDjSjW
	 aJllon/2v0vqK1y4U7ouIao9761+4+wr3APO19eFi3qAPWhMLTfSBMo0kvKgMpvZmJQz2
	 8fTk4R6+/yRJkZGeylnHkiDdsnW8jCHbjj3hPzvbxPd9C5enNPK7l7tCuO90QBOco0egn
	 cMy0O9CX2WWdrOfZM/yw3KIQ/mkSWq61LLIXSXv8oEmwBH4GSqZh/JqPHUVw4HKhkTVyQ
	 ByG1fhIFGJyGtr/TLXTbwRgq5nLiQUVr9UE6NjyE6md2TPA7czGEqAnKxJbIf1s9q9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=vmIhhIV6Zq1ruQlgsBkomnnNoIRbEGiJgDb6+p6Sbsw=;
	b=S2aQ+2yfwE9uZjlqdFwZQIsLdf/ejHENnDF4IDD5rH3FpVOByNNb1MtLdTZ5/oshBOnz
	 eD99d9EJ9XZ34uRalDKkZNJWEG/qyAUME7kVMxyOsWgh11gx+RCxxDEnyk/SfQyXw69vE
	 l6TPueK/zwQ9kOFQWzGuYm8e+oOVuGXA0nOrzXYpn6X3PZXB9kY2l89LIl1Rvlqf0D7Mt
	 angaCTL8p4Xpj8sICyvGa2VAKtRMoP8+b3cxiXHL/4b4l5xE2nRlBulCZiqhaQhc6WJ5M
	 G/RU6Hz96wCIS3mdkojCvTUqn+tdnPMVib5gZCZ0dKRD34iHIdH3OHre81/uO7qHD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amqOxxE4;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EC7606A684
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EC7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amqOxxE4
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5607be82928so89236681cf.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479206; x=1799084006; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vmIhhIV6Zq1ruQlgsBkomnnNoIRbEGiJgDb6+p6Sbsw=;
        b=amqOxxE4x18VGl82hQcoZxC1mYn+U20d9mfNBRB6YoJo+bDxvan6AbFFQxvoRoniuH
         dHycc4mZCbSsOussKT+Ba6+/vPu7KxD4/JIk+TxEy2N0/3N/6C77rebdE/anBcduAT5a
         K9S/vY2IjwT53gMh2iC4W7DPt9KaODjGYhPlyQSrCwm83xJdSAFqSckIrxDLC+UBSraX
         dIKdVUqBP9iKwigcQr5nj9B8vNA+3b+GsrRGtuLBjmWTsEYloVZ2J/1JSEG27LJk1taI
         2ILShZk5BEYKoYN/3ZA45kXleTjfm4G6uzOSaXnRnBPHoYqLJT+1JoA8eOTaliigy7Et
         Fehw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479206; x=1799084006;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vmIhhIV6Zq1ruQlgsBkomnnNoIRbEGiJgDb6+p6Sbsw=;
        b=0D5Q9dq88b4LBKli6H1UsmnyKy5KrrVwMddEQwf9z0s9dR0TT2up699JuVo7r4SADI
         Eskw2JS5B2JcskB6OQm8+ZOHEqA6RacbD1VLHVJPXij4oB+4H7Cmk53P1VmCuGv3dH6E
         1ZSnaFZ4f5TsMLgzTyLL5TbDL7zolmV4nYymJJj1r+o+0/zz8eom/xFKHGqKiKEoISBp
         DWFj4WL9Yah6a8kzZd9pCsmrzIhPzjfE1VV9Z49jDg0WJAKKBVj2jyHlW7c+cna+FLXS
         XhTYxs73HGDval0uPRizd6hgQT0vPH84Wnnok/G5mL1kxzkcJYEWqZRLox1QroyTlRoK
         qt/w==
X-Gm-Message-State: AB4q+uHf61KR2AgzljjTADlx/huPwvnNCOUscWZqw289bcXOTlPtpY2L
	4WAnalaoEWRg1XPAaUYpWWMBxxCvFU1+zzb2RqYmGgDhzG82nj02TMJOWnvNqzof
X-Gm-Gg: AZFdTZeTd6kvZ4uq2gfHHpfBw5D0zlE5XxeWLN09Eno2tMYEeNiZxtsqewQObezT9lS
	aoV0HhIfqWIgKR6nRGOYuhcTWgRpRtXiy0iPPlM2EDWCIRXnsym5klwDfN07oqMExeNRfXYBQtg
	UC6Wl0ZES+Lv/Gvg7GWQ/b6a7tAI7W8kUIivy21NQ7bLcnolAOUl6ta6BmpN1duH5DIYv+Qxyr9
	BfoRLAbdFQI4runSCY3V5/8HozW9ChhbOuLyTmdrpTjZ8AJEfWZemp/1OKC9z9Dh7HbhZhWtBrR
	4frD2Fq0YFpqJMemjiLPcwrz4J5OCULeNyrkJ0ppydZljnZooQksZmSoAQtMKBpGJkZjC5oj9Lf
	Jd80uQ6F7tqGwfk5KjOqZYM0uYwgKllsm+J22aW7u9AUQhhHVmv1NPRzDF7BrO4V66lLF55zH+b
	Q0mJP1Voqo57sCXhlm+BYhFXj4Vf7iMq24fTtnii6ZNq7szC2DxyvfVOArJ+OUpVkXOk4dGGUXM
	JiS7npne5TwiYQFjgJfL3DH7ij2/LORLF5odJYWdofxzRRWdG3vM6+XMEmd7S34q7uHZCPd3uF3
	1JxwsjHABBhQbUnT0BUjjRZepWe4HvaS1XMU52kuAQndpkeNt7Tpig==
X-Received: by 2002:a05:622a:8d0e:b0:55f:77ed:ea9a with SMTP id d75a77b69052e-5608f4c391amr304562131cf.27.1798479206120;
        Mon, 28 Dec 2026 09:33:26 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621e9a9b39sm93361511cf.12.2026.12.28.09.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:24 -0800 (PST)
Message-Id: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:16 +0000
Subject: [PATCH v3 0/7] status, push: handle a push branch rebased onto a newer upstream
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
    Harald Nordgren <haraldnordgren@gmail.com>

git status now tells when the push branch only differs because you rebased
or amended commits you already pushed.

With status.compareBranches including @{push}, when your branch and the push
branch have diverged:

 * commits from @{upstream} are counted apart: (1 and 1 not in
   'upstream/main')
 * if both sides hold the same commits on top of @{upstream}, the message
   says (rebased cleanly on 'upstream/main')
 * if nothing came from @{upstream}, the message is unchanged
 * if the push branch is at a commit your branch pointed to before,
   according to its reflog, there is a hint to git push
   --force-with-lease=<branch>:<commit>

When git push is rejected because the branch it updates has diverged:

 * if someone else updated your upstream branch, the hint still says git
   pull
 * if you amended or rebased commits you already pushed, the hint offers git
   pull and git push --force-with-lease=<branch>:<commit>

The first patch copies a minimal part of hn/fetch-refmap, the function
remote_tracking_refname(), while waiting for that topic to be merged. The
push hints use it to find the remote-tracking branch. With it the series
applies to master, and the patch is dropped once that topic is merged.
Merging the two topics conflicts in one place in remote.h, and taking the
side of hn/fetch-refmap there removes the copy.

Changes in v3:

 * git status suggests the force push when the push branch is at a commit
   the local branch pointed to before, according to its reflog. The hint no
   longer depends on a clean rebase, so an amended commit gets it too, and a
   push branch that someone else reworded does not.
 * The force push hints name the commit they expect to replace,
   --force-with-lease=<branch>:<commit>. A plain --force-with-lease
   overwrites commits that a fetch brought in between the hint and the push.
 * (rebased cleanly on ...) is only shown when both sides hold the same
   commits in the same order, with the same changes, messages and authors.
   Reworded or reordered commits no longer count as a clean rebase.
 * Drop the hint of git push for a clean rebase.
 * New first commit: a copy of remote_tracking_refname() from
   hn/fetch-refmap. The push hints look up the remote-tracking branch with
   it, so they also find one that a remote stores through fetchRefmap when
   both topics are merged.
 * local_ref_used_to_be_at() returns bool.
 * The test with a stale remote-tracking branch covers the hint for
   rewritten commits.
 * The tests keep the reflog entries of the test clone from expiring.

Changes in v2:

 * New commit: a rejected git push origin other:topic while topic is checked
   out no longer gets the hints for the current branch.
 * The hints only offer git push --force-with-lease when the remote-tracking
   branch is at the tip the remote rejected. A missing or stale
   remote-tracking branch gets the hint to pull.
 * The new hints end with the pointer to the 'Note about fast-forwards' in
   git push --help.

Harald Nordgren (7):
  remote: copy remote_tracking_refname() from hn/fetch-refmap
  status: count push divergence outside the upstream
  status: say when the push branch was rebased cleanly
  status: suggest a force push after rewriting pushed commits
  push: do not take a push of another branch for the current one
  push: name the branch to pull from when it is not the upstream
  push: offer a force push after rewriting pushed commits

 builtin/push.c           |  58 ++++++-
 builtin/send-pack.c      |   3 +-
 remote.c                 | 208 +++++++++++++++++++++++--
 remote.h                 |  25 +++
 t/t6040-tracking-info.sh | 318 +++++++++++++++++++++++++++++++++++++++
 transport.c              |  44 +++++-
 transport.h              |  19 ++-
 7 files changed, 644 insertions(+), 31 deletions(-)


base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2437%2FHaraldNordgren%2Fstatus-push-not-in-upstream-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2437/HaraldNordgren/status-push-not-in-upstream-v3
Pull-Request: https://github.com/git/git/pull/2437

Range-diff vs v2:

 -:  ---------- > 1:  fcb25ad631 remote: copy remote_tracking_refname() from hn/fetch-refmap
 1:  d4153b004e = 2:  3b4b41ce34 status: count push divergence outside the upstream
 2:  71fe3b4b4c ! 3:  1bb5315b9c status: say when the push branch was rebased cleanly
     @@ Commit message
          "git status" reports the commits outside the upstream on both sides,
          as if the branch and its push branch held different work.
      
     -    When those commits carry the same changes on both sides, say that the
     -    branch was rebased cleanly:
     +    When both sides hold the same commits on top of the upstream, say that
     +    the branch was rebased cleanly:
      
            Your branch and 'origin/topic' have diverged,
            and have 51 and 1 different commits each (rebased cleanly on 'upstream/main').
      
     +    The commits have to match one by one, in the same order, with the same
     +    changes, messages and authors. After rewording, reordering or amending
     +    a commit the branch has changes of its own to publish, and the counts
     +    are shown as before.
     +
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## remote.c ##
     -@@ remote.c: int resolve_remote_symref(struct ref *ref, struct ref *list)
     - 
     - static int stat_branch_pair(const char *branch_name, const char *base,
     - 			     const char *exclude,
     --			     int *num_ours, int *num_theirs,
     -+			     int *num_ours, int *num_theirs, int *num_same,
     - 			     enum ahead_behind_flags abf)
     - {
     - 	struct object_id oid;
     -@@ remote.c: static int stat_branch_pair(const char *branch_name, const char *base,
     - 	}
     - 
     - 	*num_theirs = *num_ours = 0;
     -+	if (num_same)
     -+		*num_same = 0;
     - 
     - 	/* are we the same? */
     - 	if (theirs == ours)
     -@@ remote.c: static int stat_branch_pair(const char *branch_name, const char *base,
     - 	/* Run "rev-list --left-right ours...theirs" internally... */
     - 	strvec_push(&argv, ""); /* ignored */
     - 	strvec_push(&argv, "--left-right");
     -+	if (num_same)
     -+		strvec_push(&argv, "--cherry-mark");
     - 	strvec_pushf(&argv, "%s...%s",
     - 		     oid_to_hex(&ours->object.oid),
     - 		     oid_to_hex(&theirs->object.oid));
     -@@ remote.c: static int stat_branch_pair(const char *branch_name, const char *base,
     - 			(*num_ours)++;
     - 		else
     - 			(*num_theirs)++;
     -+		if (num_same && (c->object.flags & PATCHSAME))
     -+			(*num_same)++;
     - 	}
     - 
     - 	/* clear object flags smudged by the above traversal */
     +@@
     + #include "path.h"
     + #include "commit.h"
     + #include "diff.h"
     ++#include "patch-ids.h"
     + #include "revision.h"
     + #include "dir.h"
     + #include "setup.h"
      @@ remote.c: int stat_tracking_info(struct branch *branch, int *num_ours, int *num_theirs,
     - 		return -1;
     - 
     - 	return stat_branch_pair(branch->refname, base, NULL,
     --				num_ours, num_theirs, abf);
     -+				num_ours, num_theirs, NULL, abf);
     + 				num_ours, num_theirs, abf);
       }
       
     ++static bool same_author_and_message(struct commit *a, struct commit *b)
     ++{
     ++	const char *buf_a = repo_get_commit_buffer(the_repository, a, NULL);
     ++	const char *buf_b = repo_get_commit_buffer(the_repository, b, NULL);
     ++	size_t len_a, len_b;
     ++	const char *author_a = find_commit_header(buf_a, "author", &len_a);
     ++	const char *author_b = find_commit_header(buf_b, "author", &len_b);
     ++	const char *message_a = strstr(buf_a, "\n\n");
     ++	const char *message_b = strstr(buf_b, "\n\n");
     ++	bool same = author_a && author_b && len_a == len_b &&
     ++		    !memcmp(author_a, author_b, len_a) &&
     ++		    message_a && message_b && !strcmp(message_a, message_b);
     ++
     ++	repo_unuse_commit_buffer(the_repository, a, buf_a);
     ++	repo_unuse_commit_buffer(the_repository, b, buf_b);
     ++	return same;
     ++}
     ++
     ++static bool same_patch(struct commit *a, struct commit *b,
     ++		       struct diff_options *diffopts)
     ++{
     ++	struct object_id id_a, id_b;
     ++
     ++	return !commit_patch_id(a, diffopts, &id_a, 0) &&
     ++	       !commit_patch_id(b, diffopts, &id_b, 0) &&
     ++	       oideq(&id_a, &id_b);
     ++}
     ++
     ++/*
     ++ * Do the topmost "nr" commits of both branches match one by one, in the
     ++ * same order, with the same changes, messages and authors?
     ++ */
     ++static bool same_commits_on_top(const char *branch_name, const char *base,
     ++				int nr)
     ++{
     ++	struct commit *ours = lookup_commit_reference_by_name(branch_name);
     ++	struct commit *theirs = lookup_commit_reference_by_name(base);
     ++	struct patch_ids ids;
     ++	bool same = true;
     ++
     ++	init_patch_ids(the_repository, &ids);
     ++	while (same && nr--) {
     ++		same = ours && theirs &&
     ++		       !repo_parse_commit(the_repository, ours) &&
     ++		       !repo_parse_commit(the_repository, theirs) &&
     ++		       same_author_and_message(ours, theirs) &&
     ++		       same_patch(ours, theirs, &ids.diffopts);
     ++		if (same) {
     ++			ours = ours->parents ? ours->parents->item : NULL;
     ++			theirs = theirs->parents ? theirs->parents->item : NULL;
     ++		}
     ++	}
     ++	free_patch_ids(&ids);
     ++	return same;
     ++}
     ++
       /*
        * Count the commits that differ between branch_name and base but are not
        * in upstream. Return false when they cannot be counted or upstream
      - * accounts for none of the ours and theirs commits.
      + * accounts for none of the ours and theirs commits. Otherwise set
     -+ * *same_changes when the remaining commits carry the same changes on
     -+ * both sides.
     ++ * *rebased_cleanly when both sides hold the same commits on top of
     ++ * upstream.
        */
       static bool stat_outside_upstream(const char *branch_name, const char *base,
       				  const char *upstream, int ours, int theirs,
      -				  int *ours_unmerged, int *theirs_unmerged)
      +				  int *ours_unmerged, int *theirs_unmerged,
     -+				  bool *same_changes)
     ++				  bool *rebased_cleanly)
       {
     -+	int same;
     -+
       	if (stat_branch_pair(branch_name, base, upstream, ours_unmerged,
     --			     theirs_unmerged, AHEAD_BEHIND_FULL) < 0)
     -+			     theirs_unmerged, &same, AHEAD_BEHIND_FULL) < 0)
     -+		return false;
     -+	if (*ours_unmerged == ours && *theirs_unmerged == theirs)
     + 			     theirs_unmerged, AHEAD_BEHIND_FULL) < 0)
       		return false;
      -	return *ours_unmerged != ours || *theirs_unmerged != theirs;
     -+	*same_changes = *ours_unmerged &&
     -+		same == *ours_unmerged + *theirs_unmerged;
     ++	if (*ours_unmerged == ours && *theirs_unmerged == theirs)
     ++		return false;
     ++	*rebased_cleanly = *ours_unmerged &&
     ++			   *ours_unmerged == *theirs_unmerged &&
     ++			   same_commits_on_top(branch_name, base,
     ++					       *ours_unmerged);
      +	return true;
       }
       
     @@ remote.c: static void format_branch_comparison(struct strbuf *sb,
       				     const char *push_branch_name,
       				     const char *upstream_name,
       				     int ours_unmerged, int theirs_unmerged,
     -+				     bool same_changes,
     ++				     bool rebased_cleanly,
       				     enum ahead_behind_flags abf,
       				     unsigned flags)
       {
     @@ remote.c: static void format_branch_comparison(struct strbuf *sb,
       		}
       	} else {
      -		if (upstream_name)
     -+		if (same_changes)
     ++		if (rebased_cleanly)
      +			strbuf_addf(sb,
      +				Q_("Your branch and '%s' have diverged,\n"
      +				       "and have %d and %d different commit each "
     @@ remote.c: int format_tracking_info(struct branch *branch, struct strbuf *sb,
       		char *upstream_name = NULL;
       		int ours, theirs, cmp;
       		int ours_unmerged = 0, theirs_unmerged = 0;
     -+		bool same_changes = false;
     ++		bool rebased_cleanly = false;
       		int is_upstream, is_push;
       		unsigned flags = 0;
       		const char *push_remote_name = NULL;
      @@ remote.c: int format_tracking_info(struct branch *branch, struct strbuf *sb,
     - 			is_push = 1;
     - 
     - 		cmp = stat_branch_pair(branch->refname, full_ref, NULL,
     --				       &ours, &theirs, abf);
     -+				       &ours, &theirs, NULL, abf);
     - 
       		if (cmp > 0 && ours && theirs && upstream_ref && !is_upstream &&
       		    stat_outside_upstream(branch->refname, full_ref,
       					  upstream_ref, ours, theirs,
      -					  &ours_unmerged, &theirs_unmerged))
      +					  &ours_unmerged, &theirs_unmerged,
     -+					  &same_changes))
     ++					  &rebased_cleanly))
       			upstream_name = refs_shorten_unambiguous_ref(
       				get_main_ref_store(the_repository),
       				upstream_ref, 0);
     @@ remote.c: int format_tracking_info(struct branch *branch, struct strbuf *sb,
       					 push_remote_name, push_branch_name,
       					 upstream_name, ours_unmerged,
      -					 theirs_unmerged, abf, flags);
     -+					 theirs_unmerged, same_changes,
     ++					 theirs_unmerged, rebased_cleanly,
      +					 abf, flags);
       		reported = 1;
       
     @@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches counts pus
      +	EOF
      +	test_cmp expect actual
      +'
     ++
     ++test_expect_success 'status.compareBranches after rewording a rebased commit' '
     ++	test_config -C test push.default current &&
     ++	test_config -C test status.compareBranches "@{upstream} @{push}" &&
     ++	(
     ++		cd test &&
     ++		git checkout feature19 &&
     ++		git commit --amend -m "work19 reworded" &&
     ++		git status >../actual
     ++	) &&
     ++	cat >expect <<-EOF &&
     ++	On branch feature19
     ++	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
     ++
     ++	Your branch and ${SQ}origin/feature19${SQ} have diverged,
     ++	and have 3 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
     ++
     ++	nothing to commit, working tree clean
     ++	EOF
     ++	test_cmp expect actual
     ++'
     ++
     ++test_expect_success 'status.compareBranches after reordering rebased commits' '
     ++	test_config -C test push.default current &&
     ++	test_config -C test status.compareBranches "@{upstream} @{push}" &&
     ++	(
     ++		cd test &&
     ++		git checkout -b reordered origin/main &&
     ++		advance first &&
     ++		advance second &&
     ++		git push
     ++	) &&
     ++	git checkout main &&
     ++	advance main-reordered &&
     ++	git checkout - &&
     ++	(
     ++		cd test &&
     ++		git fetch &&
     ++		git reset --hard origin/main &&
     ++		git cherry-pick origin/reordered origin/reordered^ &&
     ++		git status >../actual
     ++	) &&
     ++	cat >expect <<-EOF &&
     ++	On branch reordered
     ++	Your branch is ahead of ${SQ}origin/main${SQ} by 2 commits.
     ++
     ++	Your branch and ${SQ}origin/reordered${SQ} have diverged,
     ++	and have 3 and 2 different commits each (2 and 2 not in ${SQ}origin/main${SQ}).
     ++
     ++	nothing to commit, working tree clean
     ++	EOF
     ++	test_cmp expect actual
     ++'
      +
       test_done
 3:  e910b9e868 < -:  ---------- status: suggest a force push after a clean rebase
 7:  0f16e8e8ad ! 4:  7cf68ab9c2 push: suggest a force push after a clean rebase
     @@ Metadata
      Author: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## Commit message ##
     -    push: suggest a force push after a clean rebase
     +    status: suggest a force push after rewriting pushed commits
      
     -    After rebasing pushed work onto a newer upstream without changing it,
     -    "git status" says the branch was rebased cleanly, but a rejected
     -    "git push" still suggests pulling from the push branch, which would
     -    only bring back old copies of the same commits.
     +    After rebasing or amending commits that are already pushed,
     +    "git status" with "@{push}" in status.compareBranches reports that the
     +    branch and its push branch have diverged, but gives no hint on how to
     +    publish the new commits. A plain "git push" is rejected.
      
     -    When the commits outside the upstream carry the same changes on both
     -    sides, say what "git status" says and suggest only the force push:
     +    When the push branch is at a commit the local branch pointed to before,
     +    according to its reflog, it holds no work that was not here already.
     +    Suggest a force push:
      
     -      hint: Updates were rejected because 'origin/topic' has diverged
     -      hint: from your current branch, which was rebased cleanly on 'upstream/main'.
     -      hint: Use 'git push --force-with-lease origin topic' to replace it.
     -      hint: See the 'Note about fast-forwards' in 'git push --help' for details.
     +      Your branch and 'origin/topic' have diverged,
     +      and have 51 and 1 different commits each (1 and 1 not in 'upstream/main').
     +        (use "git push --force-with-lease=topic:1a2b3c4" to publish your local commits)
      
     -    The comparison uses the remote-tracking branch, so it is only made
     -    when that branch is at the tip the remote rejected. If someone else
     -    updated the push branch since the last fetch, the hint to pull stays.
     +    The hint names the commit the push branch is at. A plain
     +    "--force-with-lease" expects whatever the remote-tracking branch points
     +    to when the push runs, so a fetch between the hint and the push would
     +    let it overwrite commits someone else pushed in the meantime.
      
     -    Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
     +    The hint does not depend on how the commits were rewritten. A clean
     +    rebase gets it as well as an amended commit or a rebase with conflicts.
      
     - ## builtin/push.c ##
     -@@ builtin/push.c: static const char message_advice_pull_from_branch_before_push[] =
     - 	   "to integrate the remote changes.\n"
     - 	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
     - 
     -+static const char message_advice_force_after_clean_rebase[] =
     -+	N_("Updates were rejected because '%s' has diverged\n"
     -+	   "from your current branch, which was rebased cleanly on '%s'.\n"
     -+	   "Use 'git push --force-with-lease %s %s' to replace it.\n"
     -+	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
     -+
     - static const char message_advice_pull_or_force_before_push[] =
     - 	N_("Updates were rejected because '%s' has diverged\n"
     - 	   "from your current branch. Use 'git pull %s %s'\n"
     -@@ builtin/push.c: static void advise_pull_before_push(struct remote *push_remote,
     - 			get_main_ref_store(the_repository), tracking, 0);
     - 
     - 	if (tracking && lease_holds &&
     --	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
     -+	    branch_rebased_cleanly(branch, tracking)) {
     -+		char *upstream_name = refs_shorten_unambiguous_ref(
     -+			get_main_ref_store(the_repository), upstream, 0);
     -+
     -+		advise(_(message_advice_force_after_clean_rebase),
     -+		       tracking_name, upstream_name,
     -+		       remote->name, branch->name);
     -+		free(upstream_name);
     -+	} else if (tracking && lease_holds &&
     -+		   (reject_reasons & REJECT_NON_FF_HEAD_REWRITE)) {
     - 		advise(_(message_advice_pull_or_force_before_push),
     - 		       tracking_name, remote->name, branch->name,
     - 		       remote->name, branch->name);
     --	else if (tracking && (!upstream || strcmp(tracking, upstream)))
     -+	} else if (tracking && (!upstream || strcmp(tracking, upstream))) {
     - 		advise(_(message_advice_pull_from_branch_before_push),
     - 		       tracking_name, remote->name, branch->name);
     --	else
     -+	} else {
     - 		advise(_(message_advice_pull_before_push));
     -+	}
     - 
     - 	free(tracking_name);
     - 	free(tracking);
     +    There is no such hint when the push branch has commits the local branch
     +    never pointed to, for example after someone else reworded them. A force
     +    push would throw their work away. A push branch that is also the
     +    upstream keeps its hint to pull.
     +
     +    The test suite dates every reflog entry to 2005, so stop automatic
     +    maintenance from expiring them in the test clone, as a68cca9953 (t5520:
     +    don't expire reflogs where it matters, 2026-10-01) does.
     +
     +    Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## remote.c ##
      @@ remote.c: static bool stat_outside_upstream(const char *branch_name, const char *base,
       	return true;
       }
       
     -+bool branch_rebased_cleanly(struct branch *branch, const char *base)
     ++struct reflog_has_tip_cb_data {
     ++	const struct object_id *target;
     ++	bool found;
     ++};
     ++
     ++static int reflog_has_tip(const char *refname UNUSED,
     ++			  struct object_id *old_oid UNUSED,
     ++			  struct object_id *new_oid,
     ++			  const char *committer UNUSED,
     ++			  timestamp_t timestamp UNUSED,
     ++			  int tz UNUSED, const char *msg UNUSED,
     ++			  void *cb_data)
      +{
     -+	const char *upstream = branch_get_upstream(branch, NULL);
     -+	int ours, theirs, ours_unmerged, theirs_unmerged;
     -+	bool same_changes = false;
     ++	struct reflog_has_tip_cb_data *cb = cb_data;
      +
     -+	if (!upstream || !strcmp(upstream, base))
     -+		return false;
     -+	if (stat_branch_pair(branch->refname, base, NULL, &ours, &theirs,
     -+			     NULL, AHEAD_BEHIND_FULL) <= 0 || !ours || !theirs)
     -+		return false;
     -+	return stat_outside_upstream(branch->refname, base, upstream,
     -+				     ours, theirs, &ours_unmerged,
     -+				     &theirs_unmerged, &same_changes) &&
     -+	       same_changes;
     ++	if (!oideq(new_oid, cb->target))
     ++		return 0;
     ++	cb->found = true;
     ++	return 1;
     ++}
     ++
     ++bool local_ref_used_to_be_at(const char *refname, const struct object_id *oid)
     ++{
     ++	struct reflog_has_tip_cb_data cb = { .target = oid };
     ++
     ++	refs_for_each_reflog_ent_reverse(get_main_ref_store(the_repository),
     ++					 refname, reflog_has_tip, &cb);
     ++	return cb.found;
      +}
      +
       static char *resolve_compare_branch(struct branch *branch, const char *name)
       {
       	const char *resolved = NULL;
     +@@ remote.c: static void format_branch_comparison(struct strbuf *sb,
     + 				     const char *upstream_name,
     + 				     int ours_unmerged, int theirs_unmerged,
     + 				     bool rebased_cleanly,
     ++				     const struct object_id *rewritten_tip,
     + 				     enum ahead_behind_flags abf,
     + 				     unsigned flags)
     + {
     +@@ remote.c: static void format_branch_comparison(struct strbuf *sb,
     + 				       "respectively.\n",
     + 				   ours + theirs),
     + 				branch_name, ours, theirs);
     ++		if (rewritten_tip && push_remote_name && push_branch_name &&
     ++		    use_push_advice && advice_enabled(ADVICE_STATUS_HINTS))
     ++			strbuf_addf(sb,
     ++				_("  (use \"git push --force-with-lease=%s:%s\" to publish your local commits)\n"),
     ++				push_branch_name,
     ++				repo_find_unique_abbrev(the_repository,
     ++							rewritten_tip,
     ++							DEFAULT_ABBREV));
     + 		if (use_divergence_advice && advice_enabled(ADVICE_STATUS_HINTS)) {
     + 			if (push_remote_name && push_branch_name)
     + 				strbuf_addf(sb,
     +@@ remote.c: int format_tracking_info(struct branch *branch, struct strbuf *sb,
     + 		int ours, theirs, cmp;
     + 		int ours_unmerged = 0, theirs_unmerged = 0;
     + 		bool rebased_cleanly = false;
     ++		struct object_id pushed_tip;
     ++		const struct object_id *rewritten_tip = NULL;
     + 		int is_upstream, is_push;
     + 		unsigned flags = 0;
     + 		const char *push_remote_name = NULL;
     +@@ remote.c: int format_tracking_info(struct branch *branch, struct strbuf *sb,
     + 				get_main_ref_store(the_repository),
     + 				upstream_ref, 0);
     + 
     ++		if (cmp > 0 && ours && theirs && is_push && !is_upstream &&
     ++		    !refs_read_ref(get_main_ref_store(the_repository),
     ++				   full_ref, &pushed_tip) &&
     ++		    local_ref_used_to_be_at(branch->refname, &pushed_tip))
     ++			rewritten_tip = &pushed_tip;
     ++
     + 		if (cmp < 0) {
     + 			if (is_upstream) {
     + 				strbuf_addf(sb,
     +@@ remote.c: int format_tracking_info(struct branch *branch, struct strbuf *sb,
     + 					 push_remote_name, push_branch_name,
     + 					 upstream_name, ours_unmerged,
     + 					 theirs_unmerged, rebased_cleanly,
     +-					 abf, flags);
     ++					 rewritten_tip, abf, flags);
     + 		reported = 1;
     + 
     + 		free(full_ref);
      
       ## remote.h ##
      @@ remote.h: int format_tracking_info(struct branch *branch, struct strbuf *sb,
     @@ remote.h: int format_tracking_info(struct branch *branch, struct strbuf *sb,
       			 int show_divergence_advice);
       
      +/*
     -+ * Return true when the branch has diverged from base only because the
     -+ * work on base was rebased cleanly on the upstream of the branch.
     ++ * Was "refname" ever at "oid" according to its reflog? Then a remote
     ++ * branch sitting at "oid" carries no work we have not seen, only
     ++ * commits we have since rewritten, for example with 'commit --amend'
     ++ * or 'rebase'.
      + */
     -+bool branch_rebased_cleanly(struct branch *branch, const char *base);
     ++bool local_ref_used_to_be_at(const char *refname, const struct object_id *oid);
      +
       struct ref *get_local_heads(void);
       
       /*
      
       ## t/t6040-tracking-info.sh ##
     +@@ t/t6040-tracking-info.sh: test_expect_success setup '
     + 	git clone . test &&
     + 	(
     + 		cd test &&
     ++		# Commit dates are hardcoded to 2005, and the reflog entries will have
     ++		# a matching timestamp. Maintenance may thus immediately expire
     ++		# reflogs if it was running.
     ++		git config set gc.reflogExpire never &&
     ++		git config set gc.reflogExpireUnreachable never &&
     + 		git checkout -b b1 origin &&
     + 		git reset --hard HEAD^ &&
     + 		advance d &&
     +@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches with diverged push branch' '
     + 	git -C test reset --hard upstream/main &&
     + 	(cd test && advance work82) &&
     + 	git -C test status >actual &&
     ++	pushed=$(git -C test rev-parse --short origin/feature8) &&
     + 	cat >expect <<-EOF &&
     + 	On branch feature8
     + 	Your branch is ahead of ${SQ}upstream/main${SQ} by 1 commit.
     + 
     + 	Your branch and ${SQ}origin/feature8${SQ} have diverged,
     + 	and have 1 and 1 different commits each, respectively.
     ++	  (use "git push --force-with-lease=feature8:$pushed" to publish your local commits)
     + 
     + 	nothing to commit, working tree clean
     + 	EOF
     +@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches counts push divergence outside upstr
     + 		git pull --rebase &&
     + 		git status >../actual
     + 	) &&
     ++	pushed=$(git -C test rev-parse --short origin/feature18) &&
     + 	cat >expect <<-EOF &&
     + 	On branch feature18
     + 	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
     + 
     + 	Your branch and ${SQ}origin/feature18${SQ} have diverged,
     + 	and have 3 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
     ++	  (use "git push --force-with-lease=feature18:$pushed" to publish your local commits)
     + 
     + 	nothing to commit, working tree clean
     + 	EOF
      @@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after a clean rebase of the push bra
     + 		git pull --rebase &&
     + 		git status >../actual
     + 	) &&
     ++	pushed=$(git -C test rev-parse --short origin/feature19) &&
     + 	cat >expect <<-EOF &&
     + 	On branch feature19
     + 	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
     + 
     + 	Your branch and ${SQ}origin/feature19${SQ} have diverged,
       	and have 3 and 1 different commits each (rebased cleanly on ${SQ}origin/main${SQ}).
     - 	  (use "git push --force-with-lease" to publish your local commits)
     ++	  (use "git push --force-with-lease=feature19:$pushed" to publish your local commits)
       
     -+	nothing to commit, working tree clean
     -+	EOF
     -+	test_cmp expect actual &&
     -+	(
     -+		cd test &&
     -+		test_must_fail git push 2>../push.err &&
     -+		git push --force-with-lease origin feature19 &&
     -+		git status >../actual
     -+	) &&
     -+	url=$(git -C test config remote.origin.url) &&
     -+	cat >expect <<-EOF &&
     -+	To $url
     -+	 ! [rejected]        feature19 -> feature19 (non-fast-forward)
     -+	error: failed to push some refs to ${SQ}$url${SQ}
     -+	hint: Updates were rejected because ${SQ}origin/feature19${SQ} has diverged
     -+	hint: from your current branch, which was rebased cleanly on ${SQ}origin/main${SQ}.
     -+	hint: Use ${SQ}git push --force-with-lease origin feature19${SQ} to replace it.
     -+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
     -+	EOF
     -+	test_cmp expect push.err &&
     -+	cat >expect <<-EOF &&
     -+	On branch feature19
     -+	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
     -+
     -+	Your branch is up to date with ${SQ}origin/feature19${SQ}.
     -+
       	nothing to commit, working tree clean
       	EOF
     - 	test_cmp expect actual
     -@@ t/t6040-tracking-info.sh: test_expect_success 'push after rewriting pushed commits without the remote-trac
     - 	test_cmp expect actual
     - '
     +@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after rewording a rebased commit' '
     + 		git commit --amend -m "work19 reworded" &&
     + 		git status >../actual
     + 	) &&
     ++	pushed=$(git -C test rev-parse --short origin/feature19) &&
     + 	cat >expect <<-EOF &&
     + 	On branch feature19
     + 	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
     + 
     + 	Your branch and ${SQ}origin/feature19${SQ} have diverged,
     + 	and have 3 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
     ++	  (use "git push --force-with-lease=feature19:$pushed" to publish your local commits)
       
     -+test_expect_success 'push after a clean rebase with a stale remote-tracking branch' '
     + 	nothing to commit, working tree clean
     + 	EOF
     +@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after reordering rebased commits' '
     + 		git cherry-pick origin/reordered origin/reordered^ &&
     + 		git status >../actual
     + 	) &&
     ++	pushed=$(git -C test rev-parse --short origin/reordered) &&
     + 	cat >expect <<-EOF &&
     + 	On branch reordered
     + 	Your branch is ahead of ${SQ}origin/main${SQ} by 2 commits.
     + 
     + 	Your branch and ${SQ}origin/reordered${SQ} have diverged,
     + 	and have 3 and 2 different commits each (2 and 2 not in ${SQ}origin/main${SQ}).
     ++	  (use "git push --force-with-lease=reordered:$pushed" to publish your local commits)
     ++
     ++	nothing to commit, working tree clean
     ++	EOF
     ++	test_cmp expect actual
     ++'
     ++
     ++test_expect_success 'status.compareBranches after someone else rewrote the push branch' '
      +	test_config -C test push.default current &&
     ++	test_config -C test status.compareBranches "@{upstream} @{push}" &&
      +	(
      +		cd test &&
     -+		git checkout -b feature24 origin/main &&
     -+		advance work24 &&
     ++		git checkout -b rewritten origin/main &&
     ++		advance theirs &&
      +		git push
      +	) &&
     -+	git checkout main &&
     -+	advance main24 &&
     ++	git checkout rewritten &&
     ++	git commit --amend -m "theirs reworded" &&
      +	git checkout - &&
     -+	git checkout feature24 &&
     -+	advance other24 &&
     -+	git branch other24 &&
     ++	git checkout main &&
     ++	advance main-rewritten &&
      +	git checkout - &&
      +	(
      +		cd test &&
     -+		git fetch origin main other24 &&
     -+		git rebase origin/main &&
     -+		test_must_fail git push 2>../actual
     ++		git pull --rebase &&
     ++		git status >../actual
      +	) &&
     -+	url=$(git -C test config remote.origin.url) &&
      +	cat >expect <<-EOF &&
     -+	To $url
     -+	 ! [rejected]        feature24 -> feature24 (non-fast-forward)
     -+	error: failed to push some refs to ${SQ}$url${SQ}
     -+	hint: Updates were rejected because ${SQ}origin/feature24${SQ} has diverged
     -+	hint: from your current branch. Use ${SQ}git pull origin feature24${SQ}
     -+	hint: to integrate the remote changes.
     -+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
     -+	EOF
     -+	test_cmp expect actual
     -+'
     ++	On branch rewritten
     ++	Your branch is ahead of ${SQ}origin/main${SQ} by 1 commit.
      +
     - test_done
     ++	Your branch and ${SQ}origin/rewritten${SQ} have diverged,
     ++	and have 2 and 1 different commits each (1 and 1 not in ${SQ}origin/main${SQ}).
     + 
     + 	nothing to commit, working tree clean
     + 	EOF
 4:  8ebc1b2cba ! 5:  209bd79db1 push: do not take a push of another branch for the current one
     @@ Commit message
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
       ## t/t6040-tracking-info.sh ##
     -@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after a clean rebase of the push bra
     +@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after someone else rewrote the push
       	test_cmp expect actual
       '
       
 5:  ba9286377c ! 6:  2ec5dce886 push: name the branch to pull from when it is not the upstream
     @@ builtin/push.c: static const char message_advice_ref_needs_update[] =
      +	if (branch) {
      +		remote = repo_remote_for_push_tracking(the_repository,
      +						       push_remote);
     -+		tracking = apply_refspecs(&remote->fetch, branch->refname);
     ++		tracking = remote_tracking_refname(remote, branch->refname);
      +		upstream = branch_get_upstream(branch, NULL);
      +	}
      +	if (tracking)
     @@ builtin/push.c: static int push_with_options(struct transport *transport, struct
       	} else if (reject_reasons & REJECT_ALREADY_EXISTS) {
      
       ## t/t6040-tracking-info.sh ##
     -@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after a clean rebase of the push bra
     +@@ t/t6040-tracking-info.sh: test_expect_success 'status.compareBranches after someone else rewrote the push
       	test_cmp expect actual
       '
       
 6:  1761d4d525 ! 7:  58a9728561 push: offer a force push after rewriting pushed commits
     @@ Commit message
            hint: Updates were rejected because 'origin/topic' has diverged
            hint: from your current branch. Use 'git pull origin topic'
            hint: to integrate the remote changes, or replace them with
     -      hint: 'git push --force-with-lease origin topic'.
     +      hint: 'git push --force-with-lease=topic:1a2b3c4 origin topic'.
            hint: See the 'Note about fast-forwards' in 'git push --help' for details.
      
     -    Offer the force push only when the remote-tracking branch is at that
     -    tip as well. With a missing or stale remote-tracking branch
     -    "git push --force-with-lease" is rejected with "stale info", so the
     -    hint to pull stays as it is.
     +    The force push names the rejected tip as the commit to replace, so it
     +    is refused if someone else pushes to the branch in the meantime, also
     +    after a fetch has brought their commits in.
     +
     +    Offer the force push only when the remote-tracking branch is at the
     +    rejected tip as well. With a missing or stale remote-tracking branch
     +    the hint to pull stays as it is.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     @@ builtin/push.c: static const char message_advice_pull_from_branch_before_push[]
      +	N_("Updates were rejected because '%s' has diverged\n"
      +	   "from your current branch. Use 'git pull %s %s'\n"
      +	   "to integrate the remote changes, or replace them with\n"
     -+	   "'git push --force-with-lease %s %s'.\n"
     ++	   "'git push --force-with-lease=%s:%s %s %s'.\n"
      +	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
      +
       static const char message_advice_checkout_pull_push[] =
     @@ builtin/push.c: static const char message_advice_ref_needs_update[] =
       	const char *upstream = NULL;
       	char *tracking = NULL;
       	char *tracking_name = NULL;
     -+	bool lease_holds = reject_reasons & REJECT_NON_FF_HEAD_TRACKED;
     ++	struct object_id rejected_tip;
     ++	bool tracking_is_current = reject_reasons & REJECT_NON_FF_HEAD_TRACKED;
       
       	if (!advice_enabled(ADVICE_PUSH_NON_FF_CURRENT) || !advice_enabled(ADVICE_PUSH_UPDATE_REJECTED))
       		return;
     @@ builtin/push.c: static void advise_pull_before_push(struct remote *push_remote)
       			get_main_ref_store(the_repository), tracking, 0);
       
      -	if (tracking && (!upstream || strcmp(tracking, upstream)))
     -+	if (tracking && lease_holds &&
     -+	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE))
     ++	if (tracking && tracking_is_current &&
     ++	    (reject_reasons & REJECT_NON_FF_HEAD_REWRITE) &&
     ++	    !refs_read_ref(get_main_ref_store(the_repository), tracking,
     ++			   &rejected_tip))
      +		advise(_(message_advice_pull_or_force_before_push),
      +		       tracking_name, remote->name, branch->name,
     ++		       branch->name,
     ++		       repo_find_unique_abbrev(the_repository, &rejected_tip,
     ++					       DEFAULT_ABBREV),
      +		       remote->name, branch->name);
      +	else if (tracking && (!upstream || strcmp(tracking, upstream)))
       		advise(_(message_advice_pull_from_branch_before_push),
     @@ t/t6040-tracking-info.sh: test_expect_success 'push to the upstream branch' '
      +		git commit -a --amend --no-edit &&
      +		test_must_fail git push 2>../actual
      +	) &&
     ++	pushed=$(git -C test rev-parse --short origin/feature21) &&
      +	cat >expect <<-EOF &&
      +	To $url
      +	 ! [rejected]        feature21 -> feature21 (non-fast-forward)
     @@ t/t6040-tracking-info.sh: test_expect_success 'push to the upstream branch' '
      +	hint: Updates were rejected because ${SQ}origin/feature21${SQ} has diverged
      +	hint: from your current branch. Use ${SQ}git pull origin feature21${SQ}
      +	hint: to integrate the remote changes, or replace them with
     -+	hint: ${SQ}git push --force-with-lease origin feature21${SQ}.
     ++	hint: ${SQ}git push --force-with-lease=feature21:$pushed origin feature21${SQ}.
      +	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
      +	EOF
       	test_cmp expect actual
     @@ t/t6040-tracking-info.sh: test_expect_success 'push of another branch to the nam
      +	EOF
      +	test_cmp expect actual
      +'
     ++
     ++test_expect_success 'push after rewriting pushed commits with a stale remote-tracking branch' '
     ++	(
     ++		cd test &&
     ++		git checkout -b feature24 origin/main &&
     ++		advance work24 &&
     ++		git push -u origin feature24 &&
     ++		advance more24 &&
     ++		git push
     ++	) &&
     ++	git branch -f feature24 feature24^ &&
     ++	(
     ++		cd test &&
     ++		git reset --hard HEAD^ &&
     ++		echo amended >work24 &&
     ++		git commit -a --amend --no-edit &&
     ++		test_must_fail git push 2>../actual
     ++	) &&
     ++	url=$(git -C test config remote.origin.url) &&
     ++	cat >expect <<-EOF &&
     ++	To $url
     ++	 ! [rejected]        feature24 -> feature24 (non-fast-forward)
     ++	error: failed to push some refs to ${SQ}$url${SQ}
     ++	hint: Updates were rejected because the tip of your current branch is behind
     ++	hint: its remote counterpart. If you want to integrate the remote changes,
     ++	hint: use ${SQ}git pull${SQ} before pushing again.
     ++	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
     ++	EOF
     ++	test_cmp expect actual
     ++'
      +
       test_done
      
     @@ transport.c: static bool is_push_of_head(const struct ref *ref, const char *head
       
      -void transport_print_push_status(const char *dest, struct ref *refs,
      -				  int verbose, int porcelain, unsigned int *reject_reasons)
     -+struct reflog_has_tip_cb_data {
     -+	const struct object_id *target;
     -+	int found;
     -+};
     -+
     -+static int reflog_has_tip(const char *refname UNUSED,
     -+			   struct object_id *old_oid UNUSED,
     -+			   struct object_id *new_oid,
     -+			   const char *committer UNUSED,
     -+			   timestamp_t timestamp UNUSED,
     -+			   int tz UNUSED, const char *msg UNUSED,
     -+			   void *cb_data)
     -+{
     -+	struct reflog_has_tip_cb_data *cb = cb_data;
     -+
     -+	if (!oideq(new_oid, cb->target))
     -+		return 0;
     -+	cb->found = 1;
     -+	return 1;
     -+}
     -+
     -+/*
     -+ * Was "refname" ever at "oid" according to its reflog? Then a remote
     -+ * sitting at "oid" carries no work we have not seen, only commits we
     -+ * have since rewritten, for example with 'commit --amend' or 'rebase'.
     -+ */
     -+static int local_ref_used_to_be_at(const char *refname,
     -+				    const struct object_id *oid)
     -+{
     -+	struct reflog_has_tip_cb_data cb = { .target = oid };
     -+
     -+	refs_for_each_reflog_ent_reverse(get_main_ref_store(the_repository),
     -+					 refname, reflog_has_tip, &cb);
     -+	return cb.found;
     -+}
     -+
     -+/*
     -+ * Is the remote-tracking branch of "ref" at the tip the remote has?
     -+ * If not, 'git push --force-with-lease' is rejected as stale.
     -+ */
     ++/* Is the remote-tracking branch of "ref" at the tip the remote has? */
      +static bool tracking_ref_is_current(struct remote *remote,
      +				    const struct ref *ref)
      +{
     @@ transport.c: static bool is_push_of_head(const struct ref *ref, const char *head
      +	if (!remote)
      +		return false;
      +	remote = repo_remote_for_push_tracking(the_repository, remote);
     -+	tracking = apply_refspecs(&remote->fetch, ref->name);
     ++	tracking = remote_tracking_refname(remote, ref->name);
      +	current = tracking &&
      +		  !refs_read_ref(get_main_ref_store(the_repository),
      +				 tracking, &oid) &&

-- 
gitgitgadget
