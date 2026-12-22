Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980394;
	b=j8iE0pOaE6cZDGw2D3B/a6B6XLlYJp/4jczP0hvm/yPG081Qk3pcp+MHkK/FBCfLaPGK
	 bG55U6iDqYyuupMn3etIJYzrTKa0G8A3vHYNY9jmPFTGpCWeccb4Tc6LL1krm6T83hUbX
	 7VbS84f4fcjsI3HVmdpydA/wfaQ1Ixwvec1nQrdS06sSem6Z6wOWdzQYbQUbZhcs7emfP
	 sUz5AB1+tLmQC4quGZMrqkt/CR2K6aDWVTc68WNwRQ5Abc1qRxP5KrrQCJsY6Csu2CO+r
	 5/DCAg7jcPpIaOsSrFtK1L5KcWCVoDGNqKESk9kWOG9K/BI9GJCtmJcJEFt9iqUyoeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=+JShbv/KXBjnKs2pBVSdKX/zMVWq4rFTS7Qo2JjQ4AY=;
	b=OhvJ54x9RS+9/pfqdgdb3qa2B+djaG8v0ds7hBfGiHwaUe5mJKkDjNhVaprka7KpT9vg
	 GMJMuy1cLVr732JnZzidDCPC2JowNlebOXx3TsEOXJUkZ//Gc+5IMJ392rHMiIkBB1w6i
	 l15J4DD6PARhEIEhWIepP2L3OBbSPKTf5MM2F/c/+AKagHcnAH+3eRAIbWo++YC2y8Sbh
	 anyFSGIocJNyP7wZiIH42U5PDZ57jkUuJlGdEsTzP1OVQcEtxQgtTf9KpBSnZsuZTJVfu
	 bcKCAi5u0PFYBq6v8PxVOlAUJJi2n01w9ZBIZHMCYQ9W32jP61dqiwD1Dnl2hSxRiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv3YEsn2;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4112C606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4112C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv3YEsn2
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560910df2e6so11028181cf.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980393; x=1798585193; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+JShbv/KXBjnKs2pBVSdKX/zMVWq4rFTS7Qo2JjQ4AY=;
        b=lv3YEsn2gqWRp1HEunGkGcvdtO3Bo0LsX89ZUCQu0D9PQelgi703FQarkkviyX8lqL
         z46SNkaEUs9d1uX516T83xxw1eYlG9/B2kUaluqlCR4OelzbHIG9u7Yoq1UPDzeRJyZS
         MQGwcSoOLeBAo1TlLc35Sy5nusz3fs+elW4Flh39sVJE5pTWQSW/30vMZ8rbHOLMbLMx
         b/YXJ9WU1iU937UYtI07WeyayK7EIQK19A8oH4vNKhAl5LAZwgoognSPWzRFl6pCJXt/
         KB1+g/UnRWT13QZrt5zNgkoRff7LQml+YwPdqKENl9aMvwm+3DqLMNk9G1ddMCUD+ioS
         ekQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980393; x=1798585193;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+JShbv/KXBjnKs2pBVSdKX/zMVWq4rFTS7Qo2JjQ4AY=;
        b=Cc0E6jtmp8Auv+56pSaIqd0eKHR98BdG4cSN9cgRsydTg1BtZgdmRxo6GrHXir72sv
         9IzEx3M6ICLnAUQ2rOXheU/k9N4ORrYNfrmKjxe8IWRNN2wQMdqBD/y8p/PRASuvhpHe
         6v9fG6fpikijk2KwlcI2LHer//MkEF5KU2CU4SzYJzt2diGgdsXbybRZXKAhSNx/tPXI
         /8QYxgXSsZUiOmtx3f6z8ZfNnJ3McbA2QK2KwW6+M9iHvAQtYShHFmF7jGkobPX5L9q9
         lwlkbEMPIJAgnCmi+6YVjn8XV5U1TPbYbcGsuqHZzapOK8NNm+38KES4sRHtsjdSYBW6
         kS7A==
X-Gm-Message-State: AB4q+uFU3Pr8c8J9MZmPdSkv3h3RvnIPcOw08pQVylqg8G0QjQJmZbyw
	8Np4d8lzA16oqqFKBye2ypI1UvL/CbNUz1t2lGXarzbPhKMzRtYlKIWMPjHXlkVk
X-Gm-Gg: AZFdTZc60IA3UbeWysvzkHaSXWU2xkHlGSkCYfGW4EQJsg1Uxrze2L4Heg/qDbGYGig
	jttviOR9aLJDkRPoxQB+lIhErmolHyx0aBHJE6dcxHayGmh6BPZ8flXA2q1Krt2mSg49t94PYXP
	D33E0OkegJQ318Tf0yWRkFWJgjM8zIw6iohofheA1d3h4Ywc39vsiZdd8untaOWXqCjWK2xgmtj
	AIvS+DiQj0yUoqFGwG/DoOEQdS5YPHiV615VfuP00lhvrp3xWJ2jPQ5kNoLyFzNlaFjiAG+uYbf
	/huQ9VnuF+VsdFNAB+ntbTKGGKkf9cNT8XC8hXYM5mH6hJ3TqNkT0l4ayBMdT5Js27ZEPXBT3SS
	PEDbEmjEiPygXgqH7tzAnJJTr624WEkON4/3yPW5XsdLlXooDM4B8q+vkuS4qZTizwthZtgRDEn
	SK9OTxAs2v7c3WSZFhrOZ4V4eAyH+oxNnZg5zJi3Yfk+CNTPtlvjEYjO8WqUV1FB+0mzIcNMJsi
	uteovIbKCcLzeNIXqj7NvbE8GSVdxL1GRHo0yvrkawPHd5ZQnsuOXYjYdjxfhv9hrk8Z1oOu+Lc
	DglnC9Cy/9sgtCs6Sv61DWpxIKmAThIMu73EsRiftv5AMp5iGeJ+4kuDf0jqewDRnhDiJKUurdE
	xqA==
X-Received: by 2002:ac8:5702:0:b0:560:8783:cbd with SMTP id d75a77b69052e-5608f472a17mr66733611cf.33.1797980393240;
        Tue, 22 Dec 2026 14:59:53 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm71985721cf.20.2026.12.22.14.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:52 -0800 (PST)
Message-Id: <25e40190e132a6289d867ae731208716a2af6d41.1797980386.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:44 +0000
Subject: [PATCH v18 5/7] fetch: add remote.<name>.fetchUpstreams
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
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Matt Hunter <m@lfurio.us>,
    Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

In a repository that only works with a few branches of a large
remote, the default refspec makes every "git fetch" download all of
that remote's branches. Narrowing remote.<name>.fetch by hand works,
but the list has to be kept up to date whenever a branch is started
or dropped.

Add remote.<name>.fetchUpstreams. When it is set, "git fetch <name>"
without refspecs on the command line also fetches the upstream
branches that local branches have on that remote, in addition to
what remote.<name>.fetch asks for.

The setting only decides what to fetch. Where the result is stored
is still up to remote.<name>.fetch and remote.<name>.fetchRefmap, so
a remote with fetchUpstreams, a fetchRefmap and no fetch refspec
follows exactly the branches in use locally. Only the upstream of
the current branch is marked for merge, so "git pull" keeps
integrating that branch alone.

Let the lookups on the push side use the refmap too. For a branch
pushed to such a remote, @{push} fails with "has no local tracking
branch", "git push --force-with-lease" is rejected with "stale info",
and "git branch --delete-merged" deletes a branch that pushes to its
own upstream. Look up the remote-tracking branch the same way as
@{upstream} does, so that all three find the branch the push updated.
A branch excluded by a negative refspec in remote.<name>.fetch stays
excluded.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/config/remote.adoc |   8 ++
 builtin/branch.c                 |   2 +-
 builtin/fetch.c                  |  37 +++++-
 remote.c                         |  40 +++++-
 remote.h                         |  17 +++
 t/meson.build                    |   1 +
 t/t5586-fetch-refmap.sh          | 217 +++++++++++++++++++++++++++++++
 7 files changed, 315 insertions(+), 7 deletions(-)
 create mode 100755 t/t5586-fetch-refmap.sh

diff --git a/Documentation/config/remote.adoc b/Documentation/config/remote.adoc
index c088d6257d..cd9a86c8bb 100644
--- a/Documentation/config/remote.adoc
+++ b/Documentation/config/remote.adoc
@@ -42,6 +42,14 @@ remote.<name>.fetchRefmap::
 	only at that destination. See the `--refmap` entry in
 	linkgit:git-fetch[1].
 
+remote.<name>.fetchUpstreams::
+	If true, a `git fetch <name>` without refspecs on the command
+	line also fetches the upstream branches that local branches
+	have on this remote, in addition to what `remote.<name>.fetch`
+	asks for. Combined with `remote.<name>.fetchRefmap` and no
+	`remote.<name>.fetch`, the remote is limited to the branches in
+	use locally. Defaults to false.
+
 remote.<name>.push::
 	The default set of "refspec" for linkgit:git-push[1]. See
 	linkgit:git-push[1].
diff --git a/builtin/branch.c b/builtin/branch.c
index b536b619bb..df246ce710 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -815,7 +815,7 @@ static int branch_pushes_to_upstream(struct branch *branch,
 	else
 		push_refname = xstrdup(branch->refname);
 	if (push_refname)
-		tracking = apply_refspecs(&remote->fetch, push_refname);
+		tracking = remote_tracking_refname(remote, push_refname);
 	if (tracking && !strcmp(tracking, upstream))
 		ret = 1;
 
diff --git a/builtin/fetch.c b/builtin/fetch.c
index 68bcf9d88e..274bacded9 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -274,6 +274,27 @@ static void add_merge_config(struct ref **head,
 	}
 }
 
+static void add_branch_upstreams(struct ref **head,
+				 const struct ref *remote_refs,
+				 struct remote *remote,
+				 struct ref ***tail)
+{
+	struct strvec upstreams = STRVEC_INIT;
+
+	branches_tracking_remote(the_repository, remote, &upstreams);
+	for (size_t i = 0; i < upstreams.nr; i++) {
+		struct refspec_item refspec = { .src = (char *)upstreams.v[i] };
+		struct ref *rm;
+
+		for (rm = *head; rm; rm = rm->next)
+			if (refname_match(upstreams.v[i], rm->name))
+				break;
+		if (!rm)
+			get_fetch_map(remote_refs, &refspec, tail, 1);
+	}
+	strvec_clear(&upstreams);
+}
+
 static void map_refs_without_dst(const struct ref *ref_map,
 				 const struct refspec *refmap,
 				 struct ref ***tail)
@@ -622,7 +643,7 @@ static struct ref *get_ref_map(struct remote *remote,
 		struct branch *branch = branch_get(NULL);
 		int has_merge = branch_has_merge_config(branch);
 		if (remote &&
-		    (remote->fetch.nr ||
+		    (remote->fetch.nr || remote->fetch_upstreams ||
 		     /* Note: has_merge implies non-NULL branch->remote_name */
 		     (has_merge && !strcmp(branch->remote_name, remote->name)))) {
 			for (i = 0; i < remote->fetch.nr; i++) {
@@ -634,6 +655,9 @@ static struct ref *get_ref_map(struct remote *remote,
 				    !remote->fetch.items[0].pattern)
 					ref_map->fetch_head_status = FETCH_HEAD_MERGE;
 			}
+			if (remote->fetch_upstreams)
+				add_branch_upstreams(&ref_map, remote_refs,
+						     remote, &tail);
 			/*
 			 * if the remote we're fetching from is the same
 			 * as given in branch.<name>.remote, we add the
@@ -2047,7 +2071,8 @@ static int do_fetch(struct transport *transport,
 	if (rs->nr) {
 		refspec_ref_prefixes(rs, &transport_ls_refs_options.ref_prefixes);
 	} else {
-		if (transport->remote->fetch.nr) {
+		if (transport->remote->fetch.nr ||
+		    transport->remote->fetch_upstreams) {
 			refspec_ref_prefixes(&transport->remote->fetch,
 					     &transport_ls_refs_options.ref_prefixes);
 			/*
@@ -2067,8 +2092,12 @@ static int do_fetch(struct transport *transport,
 		 * branch's upstream (e.g. a narrowed -t refspec), so
 		 * make sure we can still fetch it regardless.
 		 */
-		collect_upstream_from_remote(the_repository, transport->remote,
-					      NULL, &transport_ls_refs_options.ref_prefixes);
+		if (transport->remote->fetch_upstreams)
+			branches_tracking_remote(the_repository, transport->remote,
+						  &transport_ls_refs_options.ref_prefixes);
+		else
+			collect_upstream_from_remote(the_repository, transport->remote,
+						      NULL, &transport_ls_refs_options.ref_prefixes);
 
 		/*
 		 * If there are no refs specified to fetch, then we just
diff --git a/remote.c b/remote.c
index 6316489470..ed3e7d6e90 100644
--- a/remote.c
+++ b/remote.c
@@ -548,6 +548,8 @@ static int handle_config(const char *key, const char *value,
 			return -1;
 		refspec_append(&remote->refmap, v);
 		free(v);
+	} else if (!strcmp(subkey, "fetchupstreams")) {
+		remote->fetch_upstreams = git_config_bool(key, value);
 	} else if (!strcmp(subkey, "receivepack")) {
 		char *v;
 		if (git_config_string(&v, key, value))
@@ -1025,6 +1027,15 @@ int remote_find_tracking(struct remote *remote, struct refspec_item *refspec)
 	return 0;
 }
 
+char *remote_tracking_refname(struct remote *remote, const char *refname)
+{
+	struct refspec_item query = { .src = (char *)refname };
+
+	if (remote_find_tracking(remote, &query))
+		return NULL;
+	return query.dst;
+}
+
 static struct ref *alloc_ref_with_prefix(const char *prefix, size_t prefixlen,
 		const char *name)
 {
@@ -1990,6 +2001,31 @@ void collect_upstream_from_remote(struct repository *repo,
 		strvec_push(tracked, branch->merge[i]->src);
 }
 
+struct branches_tracking_remote_cb_data {
+	struct repository *repo;
+	const struct remote *remote;
+	struct strvec *tracked;
+};
+
+static int add_if_tracking_remote(const struct reference *ref, void *cb_data)
+{
+	struct branches_tracking_remote_cb_data *data = cb_data;
+
+	collect_upstream_from_remote(data->repo, data->remote, ref->name,
+				      data->tracked);
+	return 0;
+}
+
+void branches_tracking_remote(struct repository *repo,
+			       const struct remote *remote,
+			       struct strvec *tracked)
+{
+	struct branches_tracking_remote_cb_data data = { repo, remote, tracked };
+
+	refs_for_each_branch_ref(get_main_ref_store(repo),
+				  add_if_tracking_remote, &data);
+}
+
 __attribute__((format (printf,2,3)))
 static char *error_buf(struct strbuf *err, const char *fmt, ...)
 {
@@ -2068,7 +2104,7 @@ static char *tracking_for_push_dest(struct repository *repo,
 	char *ret;
 
 	remote = repo_remote_for_push_tracking(repo, remote);
-	ret = apply_refspecs(&remote->fetch, refname);
+	ret = remote_tracking_refname(remote, refname);
 	if (!ret)
 		return error_buf(err,
 				 _("push destination '%s' on remote '%s' has no local tracking branch"),
@@ -2904,7 +2940,7 @@ static int remote_tracking(struct remote *remote, const char *refname,
 
 	if (!remote)
 		BUG("remote_tracking() called with NULL remote");
-	dst = apply_refspecs(&remote->fetch, refname);
+	dst = remote_tracking_refname(remote, refname);
 	if (!dst)
 		return -1; /* no tracking ref for refname at remote */
 	if (refs_read_ref(get_main_ref_store(the_repository), dst, oid)) {
diff --git a/remote.h b/remote.h
index 41ad530206..e29f3811e7 100644
--- a/remote.h
+++ b/remote.h
@@ -96,6 +96,12 @@ struct remote {
 	 */
 	struct refspec refmap;
 
+	/*
+	 * Whether a fetch without refspecs on the command line also
+	 * fetches the upstreams that local branches have on this remote.
+	 */
+	bool fetch_upstreams;
+
 	/*
 	 * The setting for whether to fetch tags (as a separate rule from the
 	 * configured refspecs);
@@ -310,6 +316,12 @@ struct ref *get_remote_ref(const struct ref *remote_refs, const char *name);
  */
 int remote_find_tracking(struct remote *remote, struct refspec_item *refspec);
 
+/*
+ * Return the remote-tracking ref that refname on the remote is stored
+ * at, or NULL if there is none. The caller frees the result.
+ */
+char *remote_tracking_refname(struct remote *remote, const char *refname);
+
 /**
  * struct branch holds the configuration for a branch. It can be looked up with
  * branch_get(name) for "refs/heads/{name}", or with branch_get(NULL) for HEAD.
@@ -370,6 +382,11 @@ void collect_upstream_from_remote(struct repository *repo,
 				   const char *refname,
 				   struct strvec *tracked);
 
+/* Same as collect_upstream_from_remote(), but checked for every local branch. */
+void branches_tracking_remote(struct repository *repo,
+			       const struct remote *remote,
+			       struct strvec *tracked);
+
 /* list of the remote in a group as configured */
 struct remote_group_data {
 	const char *name;
diff --git a/t/meson.build b/t/meson.build
index 17dc1a044c..f3f7d48652 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -739,6 +739,7 @@ integration_tests = [
   't5582-fetch-negative-refspec.sh',
   't5583-push-branches.sh',
   't5584-http-429-retry.sh',
+  't5586-fetch-refmap.sh',
   't5600-clone-fail-cleanup.sh',
   't5601-clone.sh',
   't5602-clone-remote-exec.sh',
diff --git a/t/t5586-fetch-refmap.sh b/t/t5586-fetch-refmap.sh
new file mode 100755
index 0000000000..a13a27629c
--- /dev/null
+++ b/t/t5586-fetch-refmap.sh
@@ -0,0 +1,217 @@
+#!/bin/sh
+
+test_description='"git fetch" with remote.<name>.fetchUpstreams
+
+With remote.<name>.fetchUpstreams set, a refspec-less fetch also
+fetches the upstreams that local branches have on that remote, and
+remote.<name>.fetchRefmap decides where they are stored.
+'
+
+GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME=main
+export GIT_TEST_DEFAULT_INITIAL_BRANCH_NAME
+
+. ./test-lib.sh
+
+check_upstream_refs () {
+	git for-each-ref --format="%(refname)" refs/remotes/upstream >actual &&
+	cat >expect &&
+	test_cmp expect actual
+}
+
+check_upstream_tip () {
+	git -C .. rev-parse "$2" >expect &&
+	git rev-parse "$1" >actual &&
+	test_cmp expect actual
+}
+
+test_expect_success 'setup' '
+	test_commit main-1 &&
+	test_commit main-2 &&
+	git checkout -b side main-1 &&
+	test_commit side-1 &&
+	git checkout -b next main-1 &&
+	test_commit next-1 &&
+	git checkout main
+'
+
+test_expect_success 'clone shallow and single-branch, then add a second remote' '
+	git clone --no-local --depth=1 --branch main --single-branch . client &&
+	(
+		cd client &&
+		git remote add upstream .. &&
+		test_might_fail git config unset remote.upstream.fetch &&
+		git config remote.upstream.fetchRefmap \
+			"+refs/heads/*:refs/remotes/upstream/*" &&
+		git config remote.upstream.fetchUpstreams true
+	)
+'
+
+test_expect_success 'a bare fetch needs nothing until a branch is tracked' '
+	(
+		cd client &&
+		git fetch upstream &&
+		check_upstream_refs <<-\EOF
+		EOF
+	)
+'
+
+test_expect_success 'an explicit one-time fetch lets a branch be tracked' '
+	(
+		cd client &&
+		git fetch upstream main &&
+		git branch --set-upstream-to=upstream/main &&
+		test_cmp_config upstream branch.main.remote &&
+		test_cmp_config refs/heads/main branch.main.merge
+	)
+'
+
+test_expect_success 'a branch checked out from a one-time fetch is kept updated by later plain fetches' '
+	(
+		cd client &&
+		git fetch upstream side:refs/remotes/upstream/side &&
+		git branch side-topic upstream/side
+	) &&
+	git checkout side &&
+	test_commit side-2 &&
+	git checkout main &&
+	(
+		cd client &&
+		git fetch upstream &&
+		check_upstream_refs <<-\EOF &&
+		refs/remotes/upstream/HEAD
+		refs/remotes/upstream/main
+		refs/remotes/upstream/side
+		EOF
+		check_upstream_tip refs/remotes/upstream/side side &&
+		git rev-parse --verify refs/tags/side-2
+	)
+'
+
+test_expect_success 'a second branch tracking the same upstream branch does not fetch it twice' '
+	(
+		cd client &&
+		git branch side-topic-2 upstream/side &&
+		git fetch upstream &&
+		grep "branch .side. of" .git/FETCH_HEAD >fetched &&
+		test_line_count = 1 fetched
+	)
+'
+
+test_expect_success 'a branch tracking a different remote is not fetched from upstream' '
+	(
+		cd client &&
+		git remote add other .. &&
+		git fetch other next:refs/remotes/other/next &&
+		git branch next-topic other/next &&
+		git fetch upstream &&
+		check_upstream_refs <<-\EOF
+		refs/remotes/upstream/HEAD
+		refs/remotes/upstream/main
+		refs/remotes/upstream/side
+		EOF
+	)
+'
+
+test_expect_success 'upstreams are not fetched without remote.<name>.fetchUpstreams' '
+	git checkout side &&
+	test_commit side-3 &&
+	git checkout main &&
+	(
+		cd client &&
+		git rev-parse refs/remotes/upstream/side >expect &&
+		git -c remote.upstream.fetchUpstreams=false fetch upstream &&
+		git rev-parse refs/remotes/upstream/side >actual &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'remote.<name>.fetch adds to the upstreams being fetched' '
+	(
+		cd client &&
+		git -c remote.upstream.fetch=next fetch upstream &&
+		check_upstream_refs <<-\EOF &&
+		refs/remotes/upstream/HEAD
+		refs/remotes/upstream/main
+		refs/remotes/upstream/next
+		refs/remotes/upstream/side
+		EOF
+		check_upstream_tip refs/remotes/upstream/side side
+	)
+'
+
+test_expect_success 'prefetch stores tracked branches under refs/prefetch/' '
+	test_commit main-3 &&
+	(
+		cd client &&
+		git rev-parse refs/remotes/upstream/main >expect &&
+		git fetch --prefetch upstream &&
+		git rev-parse refs/remotes/upstream/main >actual &&
+		test_cmp expect actual &&
+		check_upstream_tip refs/prefetch/remotes/upstream/main main
+	)
+'
+
+test_expect_success 'git pull merges only the upstream of the current branch' '
+	(
+		cd client &&
+		git pull &&
+		check_upstream_tip HEAD main
+	)
+'
+
+test_expect_success 'git remote show does not choke on a refmap-only remote' '
+	(
+		cd client &&
+		git remote show upstream
+	)
+'
+
+test_expect_success '@{push} resolves for a branch pushed to a refmap-only remote' '
+	(
+		cd client &&
+		git config push.default current &&
+		git checkout -b topic upstream/main &&
+		test_commit topic-1 &&
+		git push &&
+		echo refs/remotes/upstream/topic >expect &&
+		git rev-parse --symbolic-full-name topic@{push} >actual &&
+		test_cmp expect actual &&
+		test_cmp_rev topic topic@{push}
+	)
+'
+
+test_expect_success '@{push} does not resolve for a branch excluded by a negative refspec' '
+	(
+		cd client &&
+		test_must_fail git -c remote.upstream.fetch=^refs/heads/topic \
+			rev-parse --symbolic-full-name topic@{push} 2>err &&
+		test_grep "has no local tracking branch" err
+	)
+'
+
+test_expect_success 'push --force-with-lease compares with the branch stored through the refmap' '
+	(
+		cd client &&
+		git commit --amend -m "topic-1 amended" &&
+		git push --force-with-lease &&
+		check_upstream_tip topic topic &&
+		test_cmp_rev topic refs/remotes/upstream/topic
+	) &&
+	git branch -f topic main &&
+	(
+		cd client &&
+		test_must_fail git push --force-with-lease 2>err &&
+		test_grep "stale info" err
+	)
+'
+
+test_expect_success 'branch --delete-merged keeps a branch that pushes to its upstream through the refmap' '
+	(
+		cd client &&
+		git branch --track side upstream/side &&
+		git branch --delete-merged "upstream/*" side &&
+		git rev-parse --verify refs/heads/side
+	)
+'
+
+test_done
-- 
gitgitgadget

