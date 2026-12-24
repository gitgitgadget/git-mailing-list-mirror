Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108983;
	b=g0G/UAymJ65aeltT74mVYOU1PV/qNokclLJn/VwXJMutzxaiwepsuYi+VoGWXp3Ghycc
	 FL8LDUxn6cm+Uhn5qqGgmfsaD0IHNb4AtSIqFlhLGXwGiahdVyiZFv5ZNwnae92hgpK8Q
	 QP3+g6R6Pk2CvCTRrT3Rv4llpPsyI/DAX/7ikkXtIvhIsVvNqB0LdcBuRCHqdOHVpKjHx
	 1XaH0KOlgMye712mhDR9ephaDBiMYlXdglFyouw2M9OfDJX3gYln7eEtxazG8HZHWwqO/
	 mc7VTHpY6vY1p7+Hek5RiFLcBMtuCoTlbjeLsNenoq0v5e1G1/KGQ7dUJ0vvSz/E7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=GFD5k5yXgZY3rBiAe+kSyZcKUuCZr6X4yqJNIFIVuMI=;
	b=fFmFeQqvT0wz6bpVMfZ+g3ysPJr55qC9Rdcj6UB/tiMsfybCaZT4IWFbH8NkaAqG+bV9
	 vCwwdR1SZSNVCWIHmVffxmNp+Q76ZICUSzPteaDon+enxDAIRq1FplUdaxeTadUNRsCZ6
	 t92tTh2Tupe2Lxa4h8OwwqwFS78KG6fID6VrxnSoIOGw/3yDEEA3KLHMQ2DK2ueawnIvp
	 eIHxPRAPvZFwkI9kt4IomgmDDHEfuqzjdLFE9BMsKNoSsGDEF/9FeK0wt0JDgZXDavhza
	 vZt3ZiOyUc+jHBpufSGklzhXeziLL7t3ue+ZeYESMPTmR+29KpP2CJVogPyo9muwqnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/ks2vRB";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909C7606A326
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909C7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/ks2vRB
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1728001a12.1
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108982; x=1798713782; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GFD5k5yXgZY3rBiAe+kSyZcKUuCZr6X4yqJNIFIVuMI=;
        b=k/ks2vRBbQ0tP71tIqI9forSyW51b0NBFiZPlnhaKAcypDJCT2gOeXwXC0PxBCPpox
         lvQYjehmlvlZkx33JE3bZI7M3H5hCW7O4MnyE5a5qUO69zK74LRSah5sAQc4e3M5SSYW
         o2YxQe8oIdSMngnNuvfw0jBkeNbKKvkbadnmX7kVYSZxqXyppi0Wg+vKPOqtqX+laM+G
         +0lrvCZ5W0kSfRuE19KCR45y6nKiCS1OrSxiMCotmhrpXY77ZB+yA6agX1tCLTObeWI/
         ABs6NYhf1pNc0/eWQInxNoCVn4DXad/tLe3BRetKrQh2f1YOiUREyga6PlJ5yc+exTpw
         S2/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108982; x=1798713782;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFD5k5yXgZY3rBiAe+kSyZcKUuCZr6X4yqJNIFIVuMI=;
        b=vjizNrwUqsrU180s9jsGu/pudc9oC42Eqz2xjrEH2zuMM3ZFDIV2EA2VjCZz4G/Rt4
         QcSmjO95I1ErhBYBg35L7NUFxvDpAAKSfDk8CnLWwEd9koTg8HZVBop7mPCmGrFd+cFt
         nm8KN+eCKyplSGapfbFUYBcvUMXAoEuBVY6cyUyP92CHrdiH32ZlUCxfFiFRbOU/2r5U
         pnBACddf5B5t7FH4bdlLaKvboR11ErcJ8/rDda2smc46fGYrY3rKcjchfZQInjFwmQpC
         ZG7ZjsTC1ZczrnAXt82gq6U+AXbXzU5cmJuMr/924vN/s7yEvKs38dR1saoEit7DiAr3
         ZxVQ==
X-Gm-Message-State: AB4q+uGCbhAQN/2jFSlhvmAmfrv/PH51JC7eFm3fe382FZLA5l8SdMmD
	0uukMRSBVXA3PJRG1UpHxAzuH/uV/GMsAHSvyXS7slPJ0hjdBn0a9J9HxCTyxj7A
X-Gm-Gg: AZFdTZe/c8/3iKP0pzCZ1NlmBuG5JJRVxn8/6xOYGvZRMGmwy7jq0/mbBp4sUTDIMNO
	W3yLR9yMV5WuQFXTlDr4hIqIJptT2jeeKzYGaogsp2O6B0joWCxZGP06nyfX5VHfihKZkmQRMXl
	6CnDqrlpuEx+GlVeosyb2Cmtjp5gex942Qv1op/g13QOaT4H+KS8dv8A5hMmhLmKQ/ZNWRmnW0Q
	jztgTy05SkgYB0iAIcWidpari0w278oWrQ7yEBMD1fwL8sKpWrPoMtkq2pL156boFWe4jnMiVHx
	zCJK1E7+HpSgeu7xkyCYVqOWgahDRfm0rd95+rumsDs7RpEGJAXP+VlcGaOJ9WQck7WTF9Z7ha3
	XeLSljf2AibO0Q/+Tf0Dwx3J16UIgBHRVVLBotzLVUz8dOZK8uFGEcrpdbhqlRUNB4Cppi9ZZph
	onKWOx3F9gFupYo7iS+CC1UUcmkAeKwD6YbvHWjBklObC8dZLRyyLe1Sk4KBYEleUyH2oSk5ZND
	aPKJic8Efw0VyATWIo3mgqM+kTmUOwzqNhbNDbGtIOFk7jw9nC5N1OcHXW2B4JyGaQI2j4RI4OM
	Om1evdszh/5VlWX7sevSZW0SEJOgMwK4C1gq/qyYAJ7uhqPnNFbuzPUg
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr5835333a91.51.1798108981538;
        Thu, 24 Dec 2026 02:43:01 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm13828987a12.19.2026.12.24.02.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:01 -0800 (PST)
Message-Id: <99ff3b645b1d34277c3e5d6ba253fcc15d557890.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:47 +0000
Subject: [PATCH v13 01/13] branch: move branch deletion to branch.c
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

"git worktree add -b" creates a branch together with its worktree, but
no command takes both away again. "git worktree remove" cannot do it,
because the code that decides whether a branch is merged and then
deletes it is private to "git branch".

Move that code to branch.c so that both commands can use it.
delete_branches() now reads HEAD itself, as the copy that cmd_branch()
has is not available there. Everything else is moved as is.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 branch.c         | 438 +++++++++++++++++++++++++++++++++++++++++++++
 branch.h         |  30 ++++
 builtin/branch.c | 448 +----------------------------------------------
 3 files changed, 469 insertions(+), 447 deletions(-)

diff --git a/branch.c b/branch.c
index e8613d9640..186ef00436 100644
--- a/branch.c
+++ b/branch.c
@@ -4,11 +4,13 @@
 #include "advice.h"
 #include "config.h"
 #include "branch.h"
+#include "commit-reach.h"
 #include "environment.h"
 #include "gettext.h"
 #include "hex.h"
 #include "object-name.h"
 #include "path.h"
+#include "ref-filter.h"
 #include "refs.h"
 #include "refspec.h"
 #include "remote.h"
@@ -911,3 +913,439 @@ void die_if_checked_out(const char *branch, int ignore_current_worktree)
 
 	free_worktrees(worktrees);
 }
+
+static int branch_merged(int kind, const char *name,
+			 struct commit *rev, struct commit *head_rev)
+{
+	/*
+	 * This checks whether the merge bases of branch and HEAD (or
+	 * the other branch this branch builds upon) contains the
+	 * branch, which means that the branch has already been merged
+	 * safely to HEAD (or the other branch).
+	 */
+	struct commit *reference_rev = NULL;
+	const char *reference_name = NULL;
+	void *reference_name_to_free = NULL;
+	int merged;
+
+	if (kind == FILTER_REFS_BRANCHES) {
+		struct branch *branch = branch_get(name);
+		const char *upstream = branch_get_upstream(branch, NULL);
+		struct object_id oid;
+
+		if (upstream &&
+		    (reference_name = reference_name_to_free =
+		     refs_resolve_refdup(get_main_ref_store(the_repository), upstream, RESOLVE_REF_READING,
+					 &oid, NULL)) != NULL)
+			reference_rev = lookup_commit_reference(the_repository,
+								&oid);
+	}
+	if (!reference_rev)
+		reference_rev = head_rev;
+
+	merged = reference_rev ? repo_in_merge_bases(the_repository, rev,
+						     reference_rev) : 0;
+	if (merged < 0)
+		exit(128);
+
+	/*
+	 * After the safety valve is fully redefined to "check with
+	 * upstream, if any, otherwise with HEAD", we should just
+	 * return the result of the repo_in_merge_bases() above without
+	 * any of the following code, but during the transition period,
+	 * a gentle reminder is in order.  Callers that opt out of the
+	 * HEAD fallback by passing head_rev=NULL are not interested in
+	 * the reminder either: they have already established that the
+	 * branch has an upstream, so HEAD is irrelevant to the decision.
+	 */
+	if (head_rev && head_rev != reference_rev) {
+		int expect = repo_in_merge_bases(the_repository, rev, head_rev);
+		if (expect < 0)
+			exit(128);
+		if (expect == merged)
+			; /* okay */
+		else if (merged)
+			warning(_("deleting branch '%s' that has been merged to\n"
+				"         '%s', but not yet merged to HEAD"),
+				name, reference_name);
+		else
+			warning(_("not deleting branch '%s' that is not yet merged to\n"
+				"         '%s', even though it is merged to HEAD"),
+				name, reference_name);
+	}
+	free(reference_name_to_free);
+	return merged;
+}
+
+static int check_branch_commit(const char *branchname, const char *refname,
+			       const struct object_id *oid, struct commit *head_rev,
+			       int kinds, unsigned int flags)
+{
+	struct commit *rev = lookup_commit_reference(the_repository, oid);
+	if (!(flags & DELETE_BRANCH_FORCE) && !rev) {
+		error(_("couldn't look up commit object for '%s'"), refname);
+		return -1;
+	}
+	if (!(flags & DELETE_BRANCH_FORCE) &&
+	    !branch_merged(kinds, branchname, rev, head_rev)) {
+		if (!(flags & DELETE_BRANCH_SKIP_UNMERGED)) {
+			error(_("the branch '%s' is not fully merged"),
+			      branchname);
+			advise_if_enabled(ADVICE_FORCE_DELETE_BRANCH,
+					  _("If you are sure you want to delete it, "
+					  "run 'git branch -D %s'"), branchname);
+		}
+		return -1;
+	}
+	return 0;
+}
+
+static void delete_branch_config(const char *branchname)
+{
+	struct strbuf buf = STRBUF_INIT;
+	strbuf_addf(&buf, "branch.%s", branchname);
+	if (repo_config_rename_section(the_repository, buf.buf, NULL) < 0)
+		warning(_("update of config-file failed"));
+	strbuf_release(&buf);
+}
+
+int delete_branches(int argc, const char **argv, int kinds,
+		    unsigned int flags)
+{
+	struct commit *head_rev = NULL;
+	struct object_id head_oid, oid;
+	char *name = NULL;
+	const char *fmt;
+	int i;
+	int ret = 0;
+	int remote_branch = 0;
+	struct strbuf bname = STRBUF_INIT;
+	enum interpret_branch_kind allowed_interpret;
+	struct string_list refs_to_delete = STRING_LIST_INIT_DUP;
+	struct string_list_item *item;
+	int branch_name_pos;
+	const char *fmt_remotes = "refs/remotes/%s";
+
+	switch (kinds) {
+	case FILTER_REFS_REMOTES:
+		fmt = fmt_remotes;
+		/* For subsequent UI messages */
+		remote_branch = 1;
+		allowed_interpret = INTERPRET_BRANCH_REMOTE;
+
+		flags |= DELETE_BRANCH_FORCE;
+		break;
+	case FILTER_REFS_BRANCHES:
+		fmt = "refs/heads/%s";
+		allowed_interpret = INTERPRET_BRANCH_LOCAL;
+		break;
+	default:
+		die(_("cannot use -a with -d"));
+	}
+	branch_name_pos = strcspn(fmt, "%");
+
+	if (!(flags & DELETE_BRANCH_FORCE) &&
+	    !(flags & DELETE_BRANCH_NO_HEAD_FALLBACK) &&
+	    !refs_read_ref(get_main_ref_store(the_repository), "HEAD", &head_oid))
+		head_rev = lookup_commit_reference(the_repository, &head_oid);
+
+	for (i = 0; i < argc; i++, strbuf_reset(&bname)) {
+		char *target = NULL;
+		int ref_flags = 0;
+
+		copy_branchname(the_repository, &bname,
+				argv[i], allowed_interpret);
+		free(name);
+		name = mkpathdup(fmt, bname.buf);
+
+		if (kinds == FILTER_REFS_BRANCHES) {
+			const char *path;
+			if ((path = branch_bisecting(name))) {
+				error(_("cannot delete branch '%s' "
+					"used by worktree at '%s' for bisect"),
+					      bname.buf, path);
+				ret = 1;
+				continue;
+			}
+			if ((path = branch_checked_out(name))) {
+				error(_("cannot delete branch '%s' "
+					"used by worktree at '%s'"),
+				      bname.buf, path);
+				ret = 1;
+				continue;
+			}
+		}
+
+		target = refs_resolve_refdup(get_main_ref_store(the_repository),
+					     name,
+					     RESOLVE_REF_READING
+					     | RESOLVE_REF_NO_RECURSE
+					     | RESOLVE_REF_ALLOW_BAD_NAME,
+					     &oid, &ref_flags);
+		if (!target) {
+			if (remote_branch) {
+				error(_("remote-tracking branch '%s' not found"), bname.buf);
+			} else {
+				char *virtual_name = mkpathdup(fmt_remotes, bname.buf);
+				char *virtual_target = refs_resolve_refdup(get_main_ref_store(the_repository),
+									   virtual_name,
+									   RESOLVE_REF_READING
+									   | RESOLVE_REF_NO_RECURSE
+									   | RESOLVE_REF_ALLOW_BAD_NAME,
+									   &oid,
+									   &ref_flags);
+				FREE_AND_NULL(virtual_name);
+
+				if (virtual_target)
+					error(_("branch '%s' not found.\n"
+						"Did you forget --remote?"),
+						bname.buf);
+				else
+					error(_("branch '%s' not found"), bname.buf);
+				FREE_AND_NULL(virtual_target);
+			}
+			ret = 1;
+			continue;
+		}
+
+		if (!(ref_flags & (REF_ISSYMREF|REF_ISBROKEN)) &&
+		    check_branch_commit(bname.buf, name, &oid, head_rev, kinds,
+					flags)) {
+			if (!(flags & DELETE_BRANCH_SKIP_UNMERGED))
+				ret = 1;
+			goto next;
+		}
+
+		item = string_list_append(&refs_to_delete, name);
+		item->util = xstrdup((ref_flags & REF_ISBROKEN) ? "broken"
+				    : (ref_flags & REF_ISSYMREF) ? target
+				    : repo_find_unique_abbrev(the_repository, &oid, DEFAULT_ABBREV));
+
+	next:
+		free(target);
+	}
+
+	if (!(flags & DELETE_BRANCH_DRY_RUN) &&
+	    refs_delete_refs(get_main_ref_store(the_repository), NULL, &refs_to_delete, REF_NO_DEREF))
+		ret = 1;
+
+	for_each_string_list_item(item, &refs_to_delete) {
+		char *describe_ref = item->util;
+		char *name = item->string;
+		if (flags & DELETE_BRANCH_DRY_RUN) {
+			if (!(flags & DELETE_BRANCH_QUIET))
+				printf(remote_branch
+					? _("Would delete remote-tracking branch %s (was %s).\n")
+					: _("Would delete branch %s (was %s).\n"),
+					name + branch_name_pos, describe_ref);
+		} else if (!refs_ref_exists(get_main_ref_store(the_repository), name)) {
+			char *refname = name + branch_name_pos;
+			if (!(flags & DELETE_BRANCH_QUIET))
+				printf(remote_branch
+					? _("Deleted remote-tracking branch %s (was %s).\n")
+					: _("Deleted branch %s (was %s).\n"),
+					name + branch_name_pos, describe_ref);
+
+			delete_branch_config(refname);
+		}
+		free(describe_ref);
+	}
+	string_list_clear(&refs_to_delete, 0);
+
+	free(name);
+	strbuf_release(&bname);
+
+	return ret;
+}
+
+struct stacked_branch_data {
+	struct strset *deletable_branch_names;
+	struct strset *protected_branch_names;
+};
+
+static int collect_stacked_branch_base(const struct reference *ref,
+				       void *cb_data)
+{
+	struct stacked_branch_data *data = cb_data;
+	const char *branch_name;
+	struct branch *branch;
+	const char *upstream_refname;
+	const char *upstream_branch_name;
+
+	if (!skip_prefix(ref->name, "refs/heads/", &branch_name))
+		BUG("expected local branch ref, got '%s'", ref->name);
+	if (strset_contains(data->deletable_branch_names, branch_name))
+		return 0;
+
+	branch = branch_get(branch_name);
+	upstream_refname = branch_get_upstream(branch, NULL);
+	if (!upstream_refname ||
+	    !skip_prefix(upstream_refname, "refs/heads/",
+			 &upstream_branch_name) ||
+	    !strset_contains(data->deletable_branch_names,
+			    upstream_branch_name))
+		return 0;
+
+	strset_add(data->protected_branch_names, upstream_branch_name);
+	return 0;
+}
+
+static void protect_stacked_branch_bases(struct ref_store *refs,
+					 struct strset *deletable_branch_names,
+					 struct strset *protected_branch_names)
+{
+	struct stacked_branch_data data = {
+		.deletable_branch_names = deletable_branch_names,
+		.protected_branch_names = protected_branch_names,
+	};
+	struct refs_for_each_ref_options opts = {
+		.prefix = "refs/heads/",
+	};
+	struct hashmap_iter iter;
+	struct strmap_entry *entry;
+
+	refs_for_each_ref_ext(refs, collect_stacked_branch_base, &data, &opts);
+
+	strset_for_each_entry(protected_branch_names, &iter, entry)
+		strset_remove(deletable_branch_names, entry->key);
+}
+
+static void clear_deleted_upstreams(struct strset *protected_branch_names,
+				    struct strset *deletable_branch_names)
+{
+	struct strbuf key = STRBUF_INIT;
+	struct hashmap_iter iter;
+	struct strmap_entry *entry;
+
+	strset_for_each_entry(protected_branch_names, &iter, entry) {
+		struct branch *branch = branch_get(entry->key);
+		const char *upstream_refname = branch_get_upstream(branch, NULL);
+		const char *upstream_branch_name;
+
+		if (!upstream_refname ||
+		    !skip_prefix(upstream_refname, "refs/heads/",
+				 &upstream_branch_name) ||
+		    !strset_contains(deletable_branch_names,
+				    upstream_branch_name))
+			continue;
+
+		strbuf_addf(&key, "branch.%s.merge", branch->name);
+		repo_config_set_gently(the_repository, key.buf, NULL);
+		strbuf_reset(&key);
+		strbuf_addf(&key, "branch.%s.remote", branch->name);
+		repo_config_set_gently(the_repository, key.buf, NULL);
+		strbuf_reset(&key);
+	}
+
+	strbuf_release(&key);
+}
+
+static int branch_pushes_to_upstream(struct branch *branch,
+				     const char *upstream)
+{
+	struct remote *remote = remote_get(remote_for_branch(branch, NULL));
+	char *push_refname = NULL;
+	char *tracking = NULL;
+	int ret = 0;
+
+	if (!remote)
+		return 0;
+	if (remote->push.nr)
+		push_refname = apply_refspecs(&remote->push, branch->refname);
+	else
+		push_refname = xstrdup(branch->refname);
+	if (push_refname)
+		tracking = apply_refspecs(&remote->fetch, push_refname);
+	if (tracking && !strcmp(tracking, upstream))
+		ret = 1;
+
+	free(push_refname);
+	free(tracking);
+	return ret;
+}
+
+int delete_merged_branches(const struct strvec *upstreams,
+			   const char **argv, unsigned int flags)
+{
+	struct ref_store *refs = get_main_ref_store(the_repository);
+	struct ref_filter filter = REF_FILTER_INIT;
+	struct ref_array candidates = { 0 };
+	struct strset deletable_branch_names = STRSET_INIT;
+	struct strset protected_branch_names = STRSET_INIT;
+	struct strvec branches_to_delete = STRVEC_INIT;
+	struct strbuf key = STRBUF_INIT;
+	struct hashmap_iter iter;
+	struct strmap_entry *entry;
+	int ret = 0;
+
+	for (size_t i = 0; i < upstreams->nr; i++)
+		if (ref_filter_forked_add(&filter, upstreams->v[i]) < 0)
+			die(_("'%s' is not a valid branch or pattern"),
+			    upstreams->v[i]);
+
+	filter.kind = FILTER_REFS_BRANCHES;
+	filter.name_patterns = argv;
+	filter_refs(&candidates, &filter, filter.kind);
+
+	for (int i = 0; i < candidates.nr; i++) {
+		const char *branch_refname = candidates.items[i]->refname;
+		const char *branch_name;
+		struct branch *branch;
+		const char *upstream_refname;
+		int opt_out;
+
+		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
+			BUG("filter returned non-branch ref '%s'", branch_refname);
+		if (branch_checked_out(branch_refname))
+			continue;
+
+		branch = branch_get(branch_name);
+		upstream_refname = branch_get_upstream(branch, NULL);
+		if (!upstream_refname || !refs_ref_exists(refs, upstream_refname))
+			continue;
+		if (branch_pushes_to_upstream(branch, upstream_refname))
+			continue;
+		if (check_branch_commit(branch_name, branch_name,
+					&candidates.items[i]->objectname, NULL,
+					FILTER_REFS_BRANCHES, DELETE_BRANCH_SKIP_UNMERGED))
+			continue;
+
+		strbuf_reset(&key);
+		strbuf_addf(&key, "branch.%s.deletemerged", branch_name);
+		if (!repo_config_get_bool(the_repository, key.buf, &opt_out) &&
+		    !opt_out) {
+			if (!(flags & DELETE_BRANCH_QUIET))
+				fprintf(stderr,
+					_("Skipping '%s' (branch.%s.deleteMerged is false)\n"),
+					branch_name, branch_name);
+			continue;
+		}
+
+		strset_add(&deletable_branch_names, branch_name);
+	}
+
+	protect_stacked_branch_bases(refs, &deletable_branch_names,
+				     &protected_branch_names);
+
+	strset_for_each_entry(&deletable_branch_names, &iter, entry)
+		strvec_push(&branches_to_delete, entry->key);
+
+	if (branches_to_delete.nr)
+		ret = delete_branches(branches_to_delete.nr, branches_to_delete.v,
+				      FILTER_REFS_BRANCHES,
+				      DELETE_BRANCH_SKIP_UNMERGED |
+				      DELETE_BRANCH_NO_HEAD_FALLBACK |
+				      flags);
+
+	if (!ret && !(flags & DELETE_BRANCH_DRY_RUN))
+		clear_deleted_upstreams(&protected_branch_names,
+					&deletable_branch_names);
+
+	strbuf_release(&key);
+	strvec_clear(&branches_to_delete);
+	strset_clear(&protected_branch_names);
+	strset_clear(&deletable_branch_names);
+	ref_array_clear(&candidates);
+	ref_filter_clear(&filter);
+	return ret;
+}
diff --git a/branch.h b/branch.h
index 4902ef4821..e9e584e2b9 100644
--- a/branch.h
+++ b/branch.h
@@ -3,6 +3,7 @@
 
 struct repository;
 struct strbuf;
+struct strvec;
 
 enum branch_track {
 	BRANCH_TRACK_UNSPECIFIED = -1,
@@ -166,4 +167,33 @@ int read_branch_desc(struct strbuf *, const char *branch_name);
  */
 void die_if_checked_out(const char *branch, int ignore_current_worktree);
 
+enum delete_branch_flags {
+	DELETE_BRANCH_FORCE = (1 << 0),
+	DELETE_BRANCH_QUIET = (1 << 1),
+	DELETE_BRANCH_SKIP_UNMERGED = (1 << 2),
+	DELETE_BRANCH_NO_HEAD_FALLBACK = (1 << 3),
+	DELETE_BRANCH_DRY_RUN = (1 << 4),
+};
+
+/*
+ * Delete the branches named in 'argv'. 'kinds' says whether they are local
+ * branches (FILTER_REFS_BRANCHES) or remote-tracking ones
+ * (FILTER_REFS_REMOTES). 'flags' is a combination of delete_branch_flags.
+ *
+ * Returns 0 on success, or 1 if any of the branches could not be deleted.
+ */
+int delete_branches(int argc, const char **argv, int kinds,
+		    unsigned int flags);
+
+/*
+ * Delete the local branches that are merged to their upstream, for the
+ * branches whose upstream matches one of the patterns in 'upstreams'. 'argv'
+ * is a NULL-terminated list of patterns that limits which branches are
+ * looked at.
+ *
+ * Returns 0 on success, or 1 if any of the branches could not be deleted.
+ */
+int delete_merged_branches(const struct strvec *upstreams,
+			   const char **argv, unsigned int flags);
+
 #endif
diff --git a/builtin/branch.c b/builtin/branch.c
index b536b619bb..e64d9d7a8a 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -21,14 +21,12 @@
 #include "branch.h"
 #include "path.h"
 #include "string-list.h"
-#include "strmap.h"
 #include "column.h"
 #include "utf8.h"
 #include "ref-filter.h"
 #include "worktree.h"
 #include "help.h"
 #include "advice.h"
-#include "commit-reach.h"
 
 static const char * const builtin_branch_usage[] = {
 	N_("git branch [<options>] [-r | -a] [--merged] [--no-merged] [(--forked <branch>)...]"),
@@ -45,7 +43,6 @@ static const char * const builtin_branch_usage[] = {
 };
 
 static const char *head;
-static struct object_id head_oid;
 static int recurse_submodules = 0;
 static int submodule_propagate_branches = 0;
 
@@ -132,257 +129,6 @@ static const char *branch_get_color(enum color_branch ix)
 	return "";
 }
 
-static int branch_merged(int kind, const char *name,
-			 struct commit *rev, struct commit *head_rev)
-{
-	/*
-	 * This checks whether the merge bases of branch and HEAD (or
-	 * the other branch this branch builds upon) contains the
-	 * branch, which means that the branch has already been merged
-	 * safely to HEAD (or the other branch).
-	 */
-	struct commit *reference_rev = NULL;
-	const char *reference_name = NULL;
-	void *reference_name_to_free = NULL;
-	int merged;
-
-	if (kind == FILTER_REFS_BRANCHES) {
-		struct branch *branch = branch_get(name);
-		const char *upstream = branch_get_upstream(branch, NULL);
-		struct object_id oid;
-
-		if (upstream &&
-		    (reference_name = reference_name_to_free =
-		     refs_resolve_refdup(get_main_ref_store(the_repository), upstream, RESOLVE_REF_READING,
-					 &oid, NULL)) != NULL)
-			reference_rev = lookup_commit_reference(the_repository,
-								&oid);
-	}
-	if (!reference_rev)
-		reference_rev = head_rev;
-
-	merged = reference_rev ? repo_in_merge_bases(the_repository, rev,
-						     reference_rev) : 0;
-	if (merged < 0)
-		exit(128);
-
-	/*
-	 * After the safety valve is fully redefined to "check with
-	 * upstream, if any, otherwise with HEAD", we should just
-	 * return the result of the repo_in_merge_bases() above without
-	 * any of the following code, but during the transition period,
-	 * a gentle reminder is in order.  Callers that opt out of the
-	 * HEAD fallback by passing head_rev=NULL are not interested in
-	 * the reminder either: they have already established that the
-	 * branch has an upstream, so HEAD is irrelevant to the decision.
-	 */
-	if (head_rev && head_rev != reference_rev) {
-		int expect = repo_in_merge_bases(the_repository, rev, head_rev);
-		if (expect < 0)
-			exit(128);
-		if (expect == merged)
-			; /* okay */
-		else if (merged)
-			warning(_("deleting branch '%s' that has been merged to\n"
-				"         '%s', but not yet merged to HEAD"),
-				name, reference_name);
-		else
-			warning(_("not deleting branch '%s' that is not yet merged to\n"
-				"         '%s', even though it is merged to HEAD"),
-				name, reference_name);
-	}
-	free(reference_name_to_free);
-	return merged;
-}
-
-enum delete_branch_flags {
-	DELETE_BRANCH_FORCE = (1 << 0),
-	DELETE_BRANCH_QUIET = (1 << 1),
-	DELETE_BRANCH_SKIP_UNMERGED = (1 << 2),
-	DELETE_BRANCH_NO_HEAD_FALLBACK = (1 << 3),
-	DELETE_BRANCH_DRY_RUN = (1 << 4),
-};
-
-static int check_branch_commit(const char *branchname, const char *refname,
-			       const struct object_id *oid, struct commit *head_rev,
-			       int kinds, unsigned int flags)
-{
-	struct commit *rev = lookup_commit_reference(the_repository, oid);
-	if (!(flags & DELETE_BRANCH_FORCE) && !rev) {
-		error(_("couldn't look up commit object for '%s'"), refname);
-		return -1;
-	}
-	if (!(flags & DELETE_BRANCH_FORCE) &&
-	    !branch_merged(kinds, branchname, rev, head_rev)) {
-		if (!(flags & DELETE_BRANCH_SKIP_UNMERGED)) {
-			error(_("the branch '%s' is not fully merged"),
-			      branchname);
-			advise_if_enabled(ADVICE_FORCE_DELETE_BRANCH,
-					  _("If you are sure you want to delete it, "
-					  "run 'git branch -D %s'"), branchname);
-		}
-		return -1;
-	}
-	return 0;
-}
-
-static void delete_branch_config(const char *branchname)
-{
-	struct strbuf buf = STRBUF_INIT;
-	strbuf_addf(&buf, "branch.%s", branchname);
-	if (repo_config_rename_section(the_repository, buf.buf, NULL) < 0)
-		warning(_("update of config-file failed"));
-	strbuf_release(&buf);
-}
-
-static int delete_branches(int argc, const char **argv, int kinds,
-			   unsigned int flags)
-{
-	struct commit *head_rev = NULL;
-	struct object_id oid;
-	char *name = NULL;
-	const char *fmt;
-	int i;
-	int ret = 0;
-	int remote_branch = 0;
-	struct strbuf bname = STRBUF_INIT;
-	enum interpret_branch_kind allowed_interpret;
-	struct string_list refs_to_delete = STRING_LIST_INIT_DUP;
-	struct string_list_item *item;
-	int branch_name_pos;
-	const char *fmt_remotes = "refs/remotes/%s";
-
-	switch (kinds) {
-	case FILTER_REFS_REMOTES:
-		fmt = fmt_remotes;
-		/* For subsequent UI messages */
-		remote_branch = 1;
-		allowed_interpret = INTERPRET_BRANCH_REMOTE;
-
-		flags |= DELETE_BRANCH_FORCE;
-		break;
-	case FILTER_REFS_BRANCHES:
-		fmt = "refs/heads/%s";
-		allowed_interpret = INTERPRET_BRANCH_LOCAL;
-		break;
-	default:
-		die(_("cannot use -a with -d"));
-	}
-	branch_name_pos = strcspn(fmt, "%");
-
-	if (!(flags & DELETE_BRANCH_FORCE) &&
-	    !(flags & DELETE_BRANCH_NO_HEAD_FALLBACK))
-		head_rev = lookup_commit_reference(the_repository, &head_oid);
-
-	for (i = 0; i < argc; i++, strbuf_reset(&bname)) {
-		char *target = NULL;
-		int ref_flags = 0;
-
-		copy_branchname(the_repository, &bname,
-				argv[i], allowed_interpret);
-		free(name);
-		name = mkpathdup(fmt, bname.buf);
-
-		if (kinds == FILTER_REFS_BRANCHES) {
-			const char *path;
-			if ((path = branch_bisecting(name))) {
-				error(_("cannot delete branch '%s' "
-					"used by worktree at '%s' for bisect"),
-					      bname.buf, path);
-				ret = 1;
-				continue;
-			}
-			if ((path = branch_checked_out(name))) {
-				error(_("cannot delete branch '%s' "
-					"used by worktree at '%s'"),
-				      bname.buf, path);
-				ret = 1;
-				continue;
-			}
-		}
-
-		target = refs_resolve_refdup(get_main_ref_store(the_repository),
-					     name,
-					     RESOLVE_REF_READING
-					     | RESOLVE_REF_NO_RECURSE
-					     | RESOLVE_REF_ALLOW_BAD_NAME,
-					     &oid, &ref_flags);
-		if (!target) {
-			if (remote_branch) {
-				error(_("remote-tracking branch '%s' not found"), bname.buf);
-			} else {
-				char *virtual_name = mkpathdup(fmt_remotes, bname.buf);
-				char *virtual_target = refs_resolve_refdup(get_main_ref_store(the_repository),
-									   virtual_name,
-									   RESOLVE_REF_READING
-									   | RESOLVE_REF_NO_RECURSE
-									   | RESOLVE_REF_ALLOW_BAD_NAME,
-									   &oid,
-									   &ref_flags);
-				FREE_AND_NULL(virtual_name);
-
-				if (virtual_target)
-					error(_("branch '%s' not found.\n"
-						"Did you forget --remote?"),
-						bname.buf);
-				else
-					error(_("branch '%s' not found"), bname.buf);
-				FREE_AND_NULL(virtual_target);
-			}
-			ret = 1;
-			continue;
-		}
-
-		if (!(ref_flags & (REF_ISSYMREF|REF_ISBROKEN)) &&
-		    check_branch_commit(bname.buf, name, &oid, head_rev, kinds,
-					flags)) {
-			if (!(flags & DELETE_BRANCH_SKIP_UNMERGED))
-				ret = 1;
-			goto next;
-		}
-
-		item = string_list_append(&refs_to_delete, name);
-		item->util = xstrdup((ref_flags & REF_ISBROKEN) ? "broken"
-				    : (ref_flags & REF_ISSYMREF) ? target
-				    : repo_find_unique_abbrev(the_repository, &oid, DEFAULT_ABBREV));
-
-	next:
-		free(target);
-	}
-
-	if (!(flags & DELETE_BRANCH_DRY_RUN) &&
-	    refs_delete_refs(get_main_ref_store(the_repository), NULL, &refs_to_delete, REF_NO_DEREF))
-		ret = 1;
-
-	for_each_string_list_item(item, &refs_to_delete) {
-		char *describe_ref = item->util;
-		char *name = item->string;
-		if (flags & DELETE_BRANCH_DRY_RUN) {
-			if (!(flags & DELETE_BRANCH_QUIET))
-				printf(remote_branch
-					? _("Would delete remote-tracking branch %s (was %s).\n")
-					: _("Would delete branch %s (was %s).\n"),
-					name + branch_name_pos, describe_ref);
-		} else if (!refs_ref_exists(get_main_ref_store(the_repository), name)) {
-			char *refname = name + branch_name_pos;
-			if (!(flags & DELETE_BRANCH_QUIET))
-				printf(remote_branch
-					? _("Deleted remote-tracking branch %s (was %s).\n")
-					: _("Deleted branch %s (was %s).\n"),
-					name + branch_name_pos, describe_ref);
-
-			delete_branch_config(refname);
-		}
-		free(describe_ref);
-	}
-	string_list_clear(&refs_to_delete, 0);
-
-	free(name);
-	strbuf_release(&bname);
-
-	return ret;
-}
-
 static int calc_maxwidth(struct ref_array *refs, int remote_bonus)
 {
 	int i, max = 0;
@@ -718,198 +464,6 @@ static int parse_opt_forked(const struct option *opt, const char *arg, int unset
 	return 0;
 }
 
-struct stacked_branch_data {
-	struct strset *deletable_branch_names;
-	struct strset *protected_branch_names;
-};
-
-static int collect_stacked_branch_base(const struct reference *ref,
-				       void *cb_data)
-{
-	struct stacked_branch_data *data = cb_data;
-	const char *branch_name;
-	struct branch *branch;
-	const char *upstream_refname;
-	const char *upstream_branch_name;
-
-	if (!skip_prefix(ref->name, "refs/heads/", &branch_name))
-		BUG("expected local branch ref, got '%s'", ref->name);
-	if (strset_contains(data->deletable_branch_names, branch_name))
-		return 0;
-
-	branch = branch_get(branch_name);
-	upstream_refname = branch_get_upstream(branch, NULL);
-	if (!upstream_refname ||
-	    !skip_prefix(upstream_refname, "refs/heads/",
-			 &upstream_branch_name) ||
-	    !strset_contains(data->deletable_branch_names,
-			    upstream_branch_name))
-		return 0;
-
-	strset_add(data->protected_branch_names, upstream_branch_name);
-	return 0;
-}
-
-static void protect_stacked_branch_bases(struct ref_store *refs,
-					 struct strset *deletable_branch_names,
-					 struct strset *protected_branch_names)
-{
-	struct stacked_branch_data data = {
-		.deletable_branch_names = deletable_branch_names,
-		.protected_branch_names = protected_branch_names,
-	};
-	struct refs_for_each_ref_options opts = {
-		.prefix = "refs/heads/",
-	};
-	struct hashmap_iter iter;
-	struct strmap_entry *entry;
-
-	refs_for_each_ref_ext(refs, collect_stacked_branch_base, &data, &opts);
-
-	strset_for_each_entry(protected_branch_names, &iter, entry)
-		strset_remove(deletable_branch_names, entry->key);
-}
-
-static void clear_deleted_upstreams(struct strset *protected_branch_names,
-				    struct strset *deletable_branch_names)
-{
-	struct strbuf key = STRBUF_INIT;
-	struct hashmap_iter iter;
-	struct strmap_entry *entry;
-
-	strset_for_each_entry(protected_branch_names, &iter, entry) {
-		struct branch *branch = branch_get(entry->key);
-		const char *upstream_refname = branch_get_upstream(branch, NULL);
-		const char *upstream_branch_name;
-
-		if (!upstream_refname ||
-		    !skip_prefix(upstream_refname, "refs/heads/",
-				 &upstream_branch_name) ||
-		    !strset_contains(deletable_branch_names,
-				    upstream_branch_name))
-			continue;
-
-		strbuf_addf(&key, "branch.%s.merge", branch->name);
-		repo_config_set_gently(the_repository, key.buf, NULL);
-		strbuf_reset(&key);
-		strbuf_addf(&key, "branch.%s.remote", branch->name);
-		repo_config_set_gently(the_repository, key.buf, NULL);
-		strbuf_reset(&key);
-	}
-
-	strbuf_release(&key);
-}
-
-static int branch_pushes_to_upstream(struct branch *branch,
-				     const char *upstream)
-{
-	struct remote *remote = remote_get(remote_for_branch(branch, NULL));
-	char *push_refname = NULL;
-	char *tracking = NULL;
-	int ret = 0;
-
-	if (!remote)
-		return 0;
-	if (remote->push.nr)
-		push_refname = apply_refspecs(&remote->push, branch->refname);
-	else
-		push_refname = xstrdup(branch->refname);
-	if (push_refname)
-		tracking = apply_refspecs(&remote->fetch, push_refname);
-	if (tracking && !strcmp(tracking, upstream))
-		ret = 1;
-
-	free(push_refname);
-	free(tracking);
-	return ret;
-}
-
-static int delete_merged_branches(const struct strvec *upstreams,
-				 const char **argv, unsigned int flags)
-{
-	struct ref_store *refs = get_main_ref_store(the_repository);
-	struct ref_filter filter = REF_FILTER_INIT;
-	struct ref_array candidates = { 0 };
-	struct strset deletable_branch_names = STRSET_INIT;
-	struct strset protected_branch_names = STRSET_INIT;
-	struct strvec branches_to_delete = STRVEC_INIT;
-	struct strbuf key = STRBUF_INIT;
-	struct hashmap_iter iter;
-	struct strmap_entry *entry;
-	int ret = 0;
-
-	for (size_t i = 0; i < upstreams->nr; i++)
-		if (ref_filter_forked_add(&filter, upstreams->v[i]) < 0)
-			die(_("'%s' is not a valid branch or pattern"),
-			    upstreams->v[i]);
-
-	filter.kind = FILTER_REFS_BRANCHES;
-	filter.name_patterns = argv;
-	filter_refs(&candidates, &filter, filter.kind);
-
-	for (int i = 0; i < candidates.nr; i++) {
-		const char *branch_refname = candidates.items[i]->refname;
-		const char *branch_name;
-		struct branch *branch;
-		const char *upstream_refname;
-		int opt_out;
-
-		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
-			BUG("filter returned non-branch ref '%s'", branch_refname);
-		if (branch_checked_out(branch_refname))
-			continue;
-
-		branch = branch_get(branch_name);
-		upstream_refname = branch_get_upstream(branch, NULL);
-		if (!upstream_refname || !refs_ref_exists(refs, upstream_refname))
-			continue;
-		if (branch_pushes_to_upstream(branch, upstream_refname))
-			continue;
-		if (check_branch_commit(branch_name, branch_name,
-					&candidates.items[i]->objectname, NULL,
-					FILTER_REFS_BRANCHES, DELETE_BRANCH_SKIP_UNMERGED))
-			continue;
-
-		strbuf_reset(&key);
-		strbuf_addf(&key, "branch.%s.deletemerged", branch_name);
-		if (!repo_config_get_bool(the_repository, key.buf, &opt_out) &&
-		    !opt_out) {
-			if (!(flags & DELETE_BRANCH_QUIET))
-				fprintf(stderr,
-					_("Skipping '%s' (branch.%s.deleteMerged is false)\n"),
-					branch_name, branch_name);
-			continue;
-		}
-
-		strset_add(&deletable_branch_names, branch_name);
-	}
-
-	protect_stacked_branch_bases(refs, &deletable_branch_names,
-				     &protected_branch_names);
-
-	strset_for_each_entry(&deletable_branch_names, &iter, entry)
-		strvec_push(&branches_to_delete, entry->key);
-
-	if (branches_to_delete.nr)
-		ret = delete_branches(branches_to_delete.nr, branches_to_delete.v,
-				      FILTER_REFS_BRANCHES,
-				      DELETE_BRANCH_SKIP_UNMERGED |
-				      DELETE_BRANCH_NO_HEAD_FALLBACK |
-				      flags);
-
-	if (!ret && !(flags & DELETE_BRANCH_DRY_RUN))
-		clear_deleted_upstreams(&protected_branch_names,
-					&deletable_branch_names);
-
-	strbuf_release(&key);
-	strvec_clear(&branches_to_delete);
-	strset_clear(&protected_branch_names);
-	strset_clear(&deletable_branch_names);
-	ref_array_clear(&candidates);
-	ref_filter_clear(&filter);
-	return ret;
-}
-
 static GIT_PATH_FUNC(edit_description, "EDIT_DESCRIPTION")
 
 static int edit_branch_description(const char *branch_name)
@@ -1069,7 +623,7 @@ int cmd_branch(int argc,
 	track = cfg->branch_track;
 
 	head = refs_resolve_refdup(get_main_ref_store(the_repository), "HEAD",
-				   0, &head_oid, NULL);
+				   0, NULL, NULL);
 	if (!head)
 		die(_("failed to resolve HEAD as a valid ref"));
 	if (!strcmp(head, "HEAD"))
-- 
gitgitgadget

