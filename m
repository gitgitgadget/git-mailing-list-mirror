Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865859;
	b=z2T2MJF4rf6TRjaRKLA3EbDSMh3le3aO/VDH9XHkdCedlv3c6pnqZTqqArFkEIv/Dbo3
	 gR4m80lCd7fBVzZTI7voucqJ4RihPZxZGW8+P6qkmzzkVzZ1+JyKxUFY2PEMBnqgu3zLU
	 CxKEo7Zy+kcba9Na07bFGfmtHEkQfhUOn0GdkM5ksuwJopKnnNCp4eU+fvJDayWwu5Icl
	 92CWWZPU239/y/WXAdk+fuv6NaJDHkfPZL1eh2/g50XmwptVYiFWp2to8qKNU0stgdOO7
	 3CCx/Jhg/4JoTno7iam2ANmgOtjgiWX5UYLDw3NcUXAaxs/HXVu3NPMKFAX4sFSHv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865859;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=v980lS1Jt1vnBOxlsewPcTkXINUQqdllI6Gyqqtuc+c=;
	b=Z+IXrGLInqIFEtZ1Y+iK5suT9rxmUdhJcD6dwCYx3f+RIK1anMljePwuLdtr3NV7slL7
	 4+zY0ubYSMOLmGP9S0wYZ9YI9KfD1HiA1S5Rx4lowZt/a8IB6EybpVzZ9DUt5vIX6ZXTw
	 zmrqopztuPHuvujgaTfMnfpmQROamNRJC+CYrdoQa769+4Y4tKEnjcCYKHi+zfyj2JSKO
	 5YWnVroKnUajkQStArOjodeH6dAkJ7CCbZmPiOlQ0ihs/xHvcB+IzwwUQQFt+dJkkmE2Q
	 kTnL4NGxwaboVsx0ctCynEAO4E4em5G7ZVOVhU64ofnHQDry/PNGWzpGh7jfDMKIlnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=KTgXQgkr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hl+8CSQz;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541F6606A338
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541F6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=KTgXQgkr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hl+8CSQz
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 8C480EC025F
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:10:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 10:10:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797865857; x=
	1797952257; bh=v980lS1Jt1vnBOxlsewPcTkXINUQqdllI6Gyqqtuc+c=; b=K
	TgXQgkr+ENzwe04MDH/O6WJYnh5S3BXU1uGaMN3839a82Wi67jlhmg3nXZf3qN/Q
	308J8NFQU+geG9qzS/+raLTj81pW49U11XgOlqjswf5EcqZgl7j+4WWFlaVxmYg9
	z/5k/7LGGZF8/Vp+4CupjcQdVHTxozkNy3Htaib19Vi6Lu+pqkuVI/CGeAz2fqxk
	Te9IvZ+cU6ZjkN1Oj+BWUsDKmveg3cQDU1iQAFdvrtdVQiJ+MKEjWalBbOGG/HlO
	733pa8j95CvQM0z2f+6i9nFM6m4xoxhB5ZetIKwUeGc8k/oUSdzMBkzSu/fBc0Zk
	XiL+ML/ql/PnmN2ExuAhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797865857; x=1797952257; bh=v
	980lS1Jt1vnBOxlsewPcTkXINUQqdllI6Gyqqtuc+c=; b=hl+8CSQzwp7wFFPIu
	+omTtPKmj+WaGAl5xYO4dBsGOelPCic3o5DKBoj38ECHjLtwmU0QkOUD0N/ampZ+
	SZJpjPRzr8ikej9MwwQgBoyJ7RTplmebQckPjcTyeCCNjqY1gKHR3y2Sl4jb8SU6
	GpIxDLjg59U3Zfeq57QW4sbfFYp6HKdZnG8PkfPBD6mCX+M2tzSGFG7fFQbGv3JT
	Dg4BFM9WVBdE928mTeFC1cKjOogMnhMEYCw47mOPOELOaghs/6DV12FQeZXVyoaL
	CY89kxueRS1GCWfZxYvFo7QnnWTqLf3ssO8ihZ3xCY0AI68r0utNZ804uA8AdmY2
	jOWNg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797865857; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:aPJY8ixvpW2LJcGr3h4jIue7W2wSbWA9UTeSVqiiLujJYma
	XbWPrkBOv5iyXA4FG8RuKvmQsNsy2VWHslcogpCTuyJsLdbivUJqaxvldH0Sc/CB
	jyKEqUe9TZA3j0XSBgPBzXp1CDTP+ShENaCQD/JoU5go5sEPA9pOAdlXGB9C1dCY
	gsu+Fqsy2BRpfey0mHXkxXanfKVAdzvEj8pLxJ11SQ1QeOS7ebJGwfnIz9xNI0AF
	wsaY166OR/ULbj7Kd2GXVO8FKgxUn/pQE/5oR64yCeAMpYokZm2IVWbDFdd6YkG7
	pN9NiVJCuvyAJT2lCNWF4skprWFT2cV40rk/oKg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hZP/aBe0SHjdk1nJ3TTLKvVw6CntI0f3wtgj+1K54W4=:DUw35FR6z4ApDSpDnSZa1MtdmTaxJVmHaXodMj1YJu8=;
X-ME-Sender: <xms:gUEpax0R1BwDbZ397NNC_oU7BhDxSFAqo-emN12e5ia_WfI3zjhjWA>
    <xme:gUEpa-89lNVudqbWB6IPlijetusjM3S8ChAQ0IpH8x0CFTtgJAKqlfjZ8Er25ECGD
    zpQXW4PSS5elslcZvzPoDTzjZC6fUbpiBuLlRJQ4I100GrSRpiKlHM>
X-ME-Received: <xmr:gUEpa6OrKR0k3azCZIuDDavQZzWt8jhGQ1eSfxWWqpdg3nkKjQqRN_AqAHMLx5Bnycnk9NEeJhabVRBN4Tl7FLz5DZm0mLPhJiq9zwKkkUhv>
X-ME-Proxy-Cause: dmFkZTFEiRVHErYA8tYg1OiHNRvfMSSnEDFWZfWoNdjdLw4aKuurHwbn8ufE0QX9HJmuGQ
    LpnuFEL7HSc/TY+EeexPgs3hqZWHbYkRpTbmGP34UInJ0I7tQZx0r4Bb5JJoHjtF4qhjs9
    JWcIcsa5TzNTntqvYy2A5+lIT7GijNwmRqlUtpJLDaOVCdpa+jckD9Mhrkue+1Rz+eIvFN
    MyeafDosBLPza2mUBO3hc2F72aCc3ZO3YM+2m25tI/6tQ4GijR0X4zAilMsFeOxq/aClXI
    Ik2J3wHDfwBYzuEcH7y6Dkp4UKvlr22Tq/fLi34Z9C2/UDZtPp6SY+WkAgOW3b2k0li0sC
    tyKur81KO4Xo/sFoVUbgriJW77r+FKFv0RZpShapi/CA9N3WL8Mv1B2XFRtNpkgWUDjrFF
    oDToT7UaMp2WK0qTBz+K0XYZhmhiRYV8Qb/BcupLhlu5uLyW8EM5EDtlDoCm5nUc7j3Jkm
    vU8tastPnyAegYGXQiB2JK7wk5YjjAwMiE8zta5ssGNKKDnZOHu/dhhg1j1YkwiT5OdGJY
    /NQrtuzB3Go4D/jk3+WUcWGhjgzbzQYuZBorjyokRlzEqeaw7MyTEDjDiMdKotREtKwzOI
    4KVDWTkJ6sZqeaM7a/2j2vIr47OmPdvS54GrlpTgyP/FRlXgHWBwN9rMagMA
X-ME-Proxy: <xmx:gUEpa6ew1_QxI0CzExYhrb75N_PuB7xZetnO6BUn1B_2vYOq9JAcRw>
    <xmx:gUEpaxX-lennw5P_QeLGNI41dnSBpuzNHfaraoXTFn0HHGrWGMsAXA>
    <xmx:gUEpa6hmfKxDqXGFamJ1eoAB3VlhpDdBBmpK4bRHpTI6i89QCXjBKA>
    <xmx:gUEpa4_tS9692Dm6U4Wre0meQH9_B2wzWUuu1jpilc9mRaiWUSof_A>
    <xmx:gUEpa5vJM0GjkEGlINxy7bNlzAUOFsLH0BuqeFmcW1Pi4Jvxrp2wh3ts>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:10:57 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: gitster@pobox.com,
	git@vger.kernel.org
Cc: jltobler@gmail.com,
	ps@pks.im,
	"Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: [PATCH v12 1/1] repo: add filtering options to "repo structure"
Date: Mon, 21 Dec 2026 10:10:53 -0500
Message-ID: <20261221151053.157320-2-markchucarroll@fastmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221151053.157320-1-markchucarroll@fastmail.com>
References: <20261218191446.181355-1-markchucarroll@fastmail.com>
 <20261221151053.157320-1-markchucarroll@fastmail.com>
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

The current implementation of "git repo stucture" provides summary
information about everything in the repository - all of the
branches, remotes, tags, stashes, and notes. But sometimes
to properly diagnose a problem, it's useful to be able to
filter this information to get focused data about the specific
part of the repo that's exhibiting a problem.

Update "git repo structure" to use rev expressions
to filter the set of objects to be processed.

This implementation makes an awkward trade-off involving
"setup_revisions" which results in doing the ref-walk twice when
revisions are specified on the command line. In order to accept
the standard revs parameters, it uses `setup_revisions`, which does a
ref walk and populates the pending objects list that will be used by
"repo structure". But this ref walk doesn't count refs in the way that
"repo structure" requires, and because "setup_revisions" doesn't support
a custom callback for its ref-walk, that's not changeable.

So in the cases where a user specifies revs, "repo structure" does
an initial ref-walk as part of "setup_revisions", and then a second
ref-walk in "count_references" in repo.c to count by reference type.
Further, if the user doesn't specify a revs parameter, "setup_revisions"
is not called, so the "count_references" walk needs to add objects
to the pending list. A parameter is added to "count_references"
to allow it to distinguish the cases where the pending
list is already populated from the case where it needs to
populate it.

Signed-off-by: Mark C. Chu-Carroll <markchucarroll@fastmail.com>
---
 Documentation/git-repo.adoc |  31 ++++-
 builtin/repo.c              |  52 +++++--
 t/t1901-repo-structure.sh   | 268 ++++++++++++++++++++++++++++++++++++
 3 files changed, 334 insertions(+), 17 deletions(-)

diff --git a/Documentation/git-repo.adoc b/Documentation/git-repo.adoc
index ed7d80c690..819202dc4e 100644
--- a/Documentation/git-repo.adoc
+++ b/Documentation/git-repo.adoc
@@ -10,7 +10,7 @@ SYNOPSIS
 [synopsis]
 git repo info [--format=(lines|nul) | -z] [--all | <key>...]
 git repo info --keys [--format=(lines|nul) | -z]
-git repo structure [--format=(table|lines|nul) | -z]
+git repo structure [--format=(table|lines|nul) | -z] [<revs>...]
 
 DESCRIPTION
 -----------
@@ -56,7 +56,7 @@ supported:
 `nul`:::
 	Similar to `lines`, but using a _NUL_ character after each value.
 
-`structure [--format=(table|lines|nul) | -z]`::
+`structure [--format=(table|lines|nul) | -z] [<revs>...]`::
 	Retrieve statistics about the current repository structure. The
 	following kinds of information are reported:
 +
@@ -66,6 +66,11 @@ supported:
 * Total disk size of reachable objects by type
 * Largest reachable objects in the repository by type
 +
+The set of objects counted can be filtered by specifying a collection
+of revisions to select which objects will be counted. These parameters
+follow the same syntax as the parameters to similar commands like
+`git log`. Defaults to all objects reachable from a reference.
++
 The output format can be chosen through the flag `--format`. Three formats are
 supported:
 +
@@ -141,6 +146,28 @@ using the `nul` format:
 git repo info --format=nul layout.bare layout.shallow
 ------------
 
+* Generates information about storage usage in the repository:
++
+------------
+git repo structure
+------------
++
+
+* Generates information about storage usage in the repository omitting
+the branch "foo":
++
+------------
+git repo structure --all ^foo
+------------
++
+* Generates information about repository objects reachable from
+the references "x" and "y", but omitting anything that can
+only be reached on a path including "xchild":
++
+------------
+git repo structure x y ^xchild
+------------
++
 SEE ALSO
 --------
 linkgit:git-rev-parse[1]
diff --git a/builtin/repo.c b/builtin/repo.c
index 84e012f83f..18ef52d738 100644
--- a/builtin/repo.c
+++ b/builtin/repo.c
@@ -27,7 +27,7 @@
 	"git repo info --keys [--format=(lines|nul) | -z]"
 
 #define REPO_STRUCTURE_USAGE \
-	"git repo structure [--format=(table|lines|nul) | -z]"
+	"git repo structure [--format=(table|lines|nul) | -z] [<revs>...]"
 
 static const char *const repo_usage[] = {
 	REPO_INFO_USAGE,
@@ -740,6 +740,7 @@ struct count_references_data {
 	struct ref_stats *stats;
 	struct rev_info *revs;
 	struct progress *progress;
+	bool add_to_pending;
 };
 
 static int count_references(const struct reference *ref, void *cb_data)
@@ -766,10 +767,12 @@ static int count_references(const struct reference *ref, void *cb_data)
 	}
 
 	/*
-	 * While iterating through references for counting, also add OIDs in
+	 * While iterating through references for counting, if we didn't already
+	 * populate the pending list in setup_revisions, also add OIDs in
 	 * preparation for the path walk.
 	 */
-	add_pending_oid(data->revs, NULL, ref->oid, 0);
+	if (data->add_to_pending)
+		add_pending_oid(data->revs, NULL, ref->oid, 0);
 
 	ref_count = get_total_reference_count(stats);
 	display_progress(data->progress, ref_count);
@@ -780,11 +783,13 @@ static int count_references(const struct reference *ref, void *cb_data)
 static void structure_count_references(struct ref_stats *stats,
 				       struct rev_info *revs,
 				       struct repository *repo,
-				       int show_progress)
+				       int show_progress,
+				       bool add_to_pending)
 {
 	struct count_references_data data = {
 		.stats = stats,
 		.revs = revs,
+		.add_to_pending = add_to_pending
 	};
 
 	if (show_progress)
@@ -823,10 +828,8 @@ static size_t count_tree_entries(struct object *obj)
 
 	return count;
 }
-
 static int count_objects(const char *path UNUSED, struct oid_array *oids,
-			 enum object_type type, void *cb_data)
-{
+			 enum object_type type, void *cb_data) {
 	struct count_objects_data *data = cb_data;
 	struct object_stats *stats = data->stats;
 	size_t object_count;
@@ -841,6 +844,14 @@ static int count_objects(const char *path UNUSED, struct oid_array *oids,
 		off_t disk;
 		int eaten;
 
+		/*
+		 * The path walk also reports objects that have been excluded
+		 * via negative revisions. Those are not part of the requested set
+		 * of objects, and thus must not be counted.
+		 */
+		obj = lookup_object(data->odb->repo, &oids->oid[i]);
+		if (obj && (obj->flags & UNINTERESTING))
+			continue;
 		oi.sizep = &inflated_st;
 		oi.disk_sizep = &disk;
 		oi.contentp = &content;
@@ -915,6 +926,7 @@ static void structure_count_objects(struct object_stats *stats,
 	info.revs = revs;
 	info.path_fn = count_objects;
 	info.path_fn_data = &data;
+	info.prune_all_uninteresting = 1;
 
 	if (show_progress)
 		data.progress = start_delayed_progress(repo, _("Counting objects"), 0);
@@ -927,6 +939,7 @@ static void structure_count_objects(struct object_stats *stats,
 static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 			      struct repository *repo)
 {
+	int ret = 0;
 	struct stats_table table = {
 		.rows = STRING_LIST_INIT_DUP,
 		.annotations = STRING_LIST_INIT_DUP,
@@ -935,6 +948,7 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 	struct repo_structure stats = { 0 };
 	struct rev_info revs;
 	int show_progress = -1;
+	bool included_revision_args = false;
 	struct option options[] = {
 		OPT_CALLBACK_F(0, "format", &format, N_("format"),
 			       N_("output format"),
@@ -947,16 +961,23 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 		OPT_END()
 	};
 
-	argc = parse_options(argc, argv, prefix, options, repo_structure_usage, 0);
-	if (argc)
-		usage(_("too many arguments"));
-
-	repo_init_revisions(repo, &revs, prefix);
-
+	argc = parse_options(argc, argv, prefix, options, repo_structure_usage,
+			     PARSE_OPT_KEEP_ARGV0 | PARSE_OPT_KEEP_UNKNOWN_OPT |
+			     PARSE_OPT_KEEP_DASHDASH);
 	if (show_progress < 0)
 		show_progress = isatty(2);
 
-	structure_count_references(&stats.refs, &revs, repo, show_progress);
+	repo_init_revisions(repo, &revs, prefix);
+	if (argc > 1) {
+		argc = setup_revisions(argc, argv, &revs, NULL);
+		included_revision_args = revs.rev_input_given;
+		if (argc > 1) {
+			ret = error(_("unrecognized argument: %s"), argv[1]);
+			goto out;
+		}
+	}
+
+	structure_count_references(&stats.refs, &revs, repo, show_progress, !included_revision_args);
 	structure_count_objects(&stats.objects, &revs, repo, show_progress);
 
 	switch (format) {
@@ -975,9 +996,10 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 	}
 
 	stats_table_clear(&table);
+out:
 	release_revisions(&revs);
 
-	return 0;
+	return ret;
 }
 
 int cmd_repo(int argc, const char **argv, const char *prefix,
diff --git a/t/t1901-repo-structure.sh b/t/t1901-repo-structure.sh
index 02cc2b594a..40256cc0a6 100755
--- a/t/t1901-repo-structure.sh
+++ b/t/t1901-repo-structure.sh
@@ -21,6 +21,19 @@ object_type_disk_usage() {
 	fi
 }
 
+filtered_object_type_disk_usage() {
+	objtype=$1
+	shift
+	if test "$objtype" = "all"
+	then
+		git rev-list --objects --disk-usage "$@" \
+			--filter-provided-objects
+	else
+		git rev-list --objects --disk-usage "$@" \
+			--filter=object:type=$objtype  --filter-provided-objects
+	fi
+}
+
 test_expect_success 'empty repository' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
@@ -144,6 +157,261 @@ test_expect_success SHA1 'repository with references and objects' '
 	)
 '
 
+test_expect_success SHA1 'repository with branches' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit_bulk 1005 &&
+		git tag -a foo -m bar &&
+
+		oid="$(git rev-parse HEAD)" &&
+		git update-ref refs/remotes/origin/foo "$oid" &&
+		git checkout -b grobble &&
+		test_commit_bulk --ref=refs/heads/grobble 20 &&
+		git checkout master &&
+		test_commit_bulk 20 &&
+		# Also creates a commit, tree, and blob.
+		git notes add -m foo &&
+		git repo structure --format=lines >actual 2>err &&
+		test_grep "^objects" actual >actual.objects &&
+		cat >expect <<-EOF &&
+		objects.commits.count=1046
+		objects.trees.count=1006
+		objects.blobs.count=1006
+		objects.tags.count=1
+		objects.commits.inflated_size=231976
+		objects.trees.inflated_size=16578431
+		objects.blobs.inflated_size=11962
+		objects.tags.inflated_size=132
+		objects.commits.disk_size=$(object_type_disk_usage commit)
+		objects.trees.disk_size=$(object_type_disk_usage tree)
+		objects.blobs.disk_size=$(object_type_disk_usage blob)
+		objects.tags.disk_size=$(object_type_disk_usage tag)
+		objects.commits.max_size=223
+		objects.commits.max_size_oid=0dc91eb18580102a3a216c8bfecedeba2b9f9b9a
+		objects.trees.max_size=33063
+		objects.trees.max_size_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
+		objects.blobs.max_size=13
+		objects.blobs.max_size_oid=97d808e45116bf02103490294d3d46dad7a2ac62
+		objects.tags.max_size=132
+		objects.tags.max_size_oid=4dae4f5954f5e6feb3577cfb1b181daa3fd3afd2
+		objects.commits.max_parents=1
+		objects.commits.max_parents_oid=df6400c01440c329f1011669c4c26cc0c7852887
+		objects.trees.max_entries=1005
+		objects.trees.max_entries_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
+		EOF
+		test_cmp expect actual.objects &&
+		test_must_be_empty err
+	)
+'
+
+test_expect_success SHA1 'filter by a positive rev' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit_bulk 1005 &&
+		git tag -a foo -m bar &&
+		oid="$(git rev-parse HEAD)" &&
+		git update-ref refs/remotes/origin/foo "$oid" &&
+		git checkout -b grobble &&
+		test_commit_bulk --ref=refs/heads/grobble 20 &&
+		git checkout master &&
+		test_commit_bulk 20 &&
+		git notes add -m foo &&
+
+		cat >expect <<-EOF &&
+		objects.commits.count=1025
+		objects.trees.count=1005
+		objects.blobs.count=1005
+		objects.tags.count=0
+		objects.commits.inflated_size=227371
+		objects.trees.inflated_size=16578363
+		objects.blobs.inflated_size=11958
+		objects.tags.inflated_size=0
+		objects.commits.disk_size=$(filtered_object_type_disk_usage commit grobble)
+		objects.trees.disk_size=$(filtered_object_type_disk_usage tree grobble)
+		objects.blobs.disk_size=$(filtered_object_type_disk_usage blob grobble)
+		objects.tags.disk_size=$(filtered_object_type_disk_usage tag grobble)
+		objects.commits.max_size=223
+		objects.commits.max_size_oid=0dc91eb18580102a3a216c8bfecedeba2b9f9b9a
+		objects.trees.max_size=33063
+		objects.trees.max_size_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
+		objects.blobs.max_size=13
+		objects.blobs.max_size_oid=97d808e45116bf02103490294d3d46dad7a2ac62
+		objects.tags.max_size=0
+		objects.tags.max_size_oid=0000000000000000000000000000000000000000
+		objects.commits.max_parents=1
+		objects.commits.max_parents_oid=c1d3cb6c863e93a546c657ccecdf0f643d2e18af
+		objects.trees.max_entries=1005
+		objects.trees.max_entries_oid=60665251ab71dbd8c18d9bf2174f4ee0d58aa06c
+		EOF
+		git repo structure --format=lines grobble >actual 2>err &&
+		test_grep "^objects" actual >actual.objects &&
+		test_cmp expect actual.objects  &&
+		test_must_be_empty err
+	)
+'
+
+test_expect_success SHA1 'filter by both positive and negative revs' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit_bulk 1005 &&
+		git tag -a foo -m bar &&
+
+		oid="$(git rev-parse HEAD)" &&
+		git update-ref refs/remotes/origin/foo "$oid" &&
+		git checkout -b grobble &&
+		test_commit_bulk --ref=refs/heads/grobble 20 &&
+		git checkout master &&
+		test_commit_bulk 20 &&
+		# Also creates a commit, tree, and blob.
+		git notes add -m foo &&
+
+		cat >expect <<-EOF &&
+		objects.commits.count=20
+		objects.trees.count=0
+		objects.blobs.count=0
+		objects.tags.count=0
+		objects.commits.inflated_size=4411
+		objects.trees.inflated_size=0
+		objects.blobs.inflated_size=0
+		objects.tags.inflated_size=0
+		objects.commits.disk_size=$(filtered_object_type_disk_usage commit grobble ^master)
+		objects.trees.disk_size=$(filtered_object_type_disk_usage tree grobble ^master)
+		objects.blobs.disk_size=$(filtered_object_type_disk_usage blob grobble ^master)
+		objects.tags.disk_size=$(filtered_object_type_disk_usage tag grobble ^master)
+		objects.commits.max_size=221
+		objects.commits.max_size_oid=c1d3cb6c863e93a546c657ccecdf0f643d2e18af
+		objects.trees.max_size=0
+		objects.trees.max_size_oid=0000000000000000000000000000000000000000
+		objects.blobs.max_size=0
+		objects.blobs.max_size_oid=0000000000000000000000000000000000000000
+		objects.tags.max_size=0
+		objects.tags.max_size_oid=0000000000000000000000000000000000000000
+		objects.commits.max_parents=1
+		objects.commits.max_parents_oid=c1d3cb6c863e93a546c657ccecdf0f643d2e18af
+		objects.trees.max_entries=0
+		objects.trees.max_entries_oid=0000000000000000000000000000000000000000
+		EOF
+		git repo structure --format=lines grobble ^master >actual 2>err &&
+		test_grep "^objects" actual  >actual.objects &&
+		test_cmp expect actual.objects &&
+		test_must_be_empty err
+	)
+'
+
+test_expect_success SHA1 'filter by both positive and negative revs (interesting commits)' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit_bulk 1005 &&
+		git tag -a foo -m bar &&
+
+		oid="$(git rev-parse HEAD)" &&
+		git update-ref refs/remotes/origin/foo "$oid" &&
+		git checkout -b grobble &&
+		test_commit_bulk --ref=refs/heads/grobble 20 &&
+		cat >twiddle <<-EOF &&
+		just some random text
+		for fun and jollies.
+		EOF
+		# in addition to the bulk commits, also make sure that
+		# a change alters trees and adds a new blob.
+		git add twiddle &&
+		git notes add -m bar &&
+		git commit -a -m "twiddle" &&
+		git checkout master &&
+		test_commit_bulk 20 &&
+		git notes add -m foo &&
+
+		cat >expect <<-EOF &&
+		objects.commits.count=21
+		objects.trees.count=1
+		objects.blobs.count=1
+		objects.tags.count=0
+		objects.commits.inflated_size=4630
+		objects.trees.inflated_size=33098
+		objects.blobs.inflated_size=43
+		objects.tags.inflated_size=0
+		objects.commits.disk_size=$(filtered_object_type_disk_usage commit grobble ^master)
+		objects.trees.disk_size=$(filtered_object_type_disk_usage tree grobble ^master)
+		objects.blobs.disk_size=$(filtered_object_type_disk_usage blob grobble ^master)
+		objects.tags.disk_size=$(filtered_object_type_disk_usage tag grobble ^master)
+		objects.commits.max_size=221
+		objects.commits.max_size_oid=c1d3cb6c863e93a546c657ccecdf0f643d2e18af
+		objects.trees.max_size=33098
+		objects.trees.max_size_oid=7e4d08bccb51b574f7c7c87c841863477f5e7fd6
+		objects.blobs.max_size=43
+		objects.blobs.max_size_oid=ced3e939b0fe277c0c168bf182f0c15787a98054
+		objects.tags.max_size=0
+		objects.tags.max_size_oid=0000000000000000000000000000000000000000
+		objects.commits.max_parents=1
+		objects.commits.max_parents_oid=2b39f7ebdcdc5bc2e89a69cf257a10f9e7e67442
+		objects.trees.max_entries=1006
+		objects.trees.max_entries_oid=7e4d08bccb51b574f7c7c87c841863477f5e7fd6
+		EOF
+		git repo structure --format=lines grobble ^master >actual 2>err &&
+		test_grep "^objects" actual  >actual.objects &&
+		test_cmp expect actual.objects &&
+		test_must_be_empty err
+	)
+'
+
+test_expect_success SHA1 'filter by object type' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit_bulk 1005 &&
+		git tag -a foo -m bar &&
+
+		oid="$(git rev-parse HEAD)" &&
+		git update-ref refs/remotes/origin/foo "$oid" &&
+		git checkout -b grobble &&
+		test_commit_bulk --ref=refs/heads/grobble 20 &&
+		git checkout master &&
+		test_commit_bulk 20 &&
+		# Also creates a commit, tree, and blob.
+		git notes add -m foo &&
+
+		cat >expect <<-EOF &&
+		objects.commits.count=0
+		objects.trees.count=0
+		objects.blobs.count=1006
+		objects.tags.count=0
+		objects.commits.inflated_size=0
+		objects.trees.inflated_size=0
+		objects.blobs.inflated_size=11962
+		objects.tags.inflated_size=0
+		objects.commits.disk_size=0
+		objects.trees.disk_size=0
+		objects.blobs.disk_size=$(object_type_disk_usage blob)
+		objects.tags.disk_size=0
+		objects.commits.max_size=0
+		objects.commits.max_size_oid=0000000000000000000000000000000000000000
+		objects.trees.max_size=0
+		objects.trees.max_size_oid=0000000000000000000000000000000000000000
+		objects.blobs.max_size=13
+		objects.blobs.max_size_oid=97d808e45116bf02103490294d3d46dad7a2ac62
+		objects.tags.max_size=0
+		objects.tags.max_size_oid=0000000000000000000000000000000000000000
+		objects.commits.max_parents=0
+		objects.commits.max_parents_oid=0000000000000000000000000000000000000000
+		objects.trees.max_entries=0
+		objects.trees.max_entries_oid=0000000000000000000000000000000000000000
+		EOF
+		git repo structure --format=lines --objects --all --filter=object:type=blob >actual 2>err &&
+		test_grep "^objects" actual >actual.objects &&
+		test_cmp expect actual.objects &&
+		test_must_be_empty err
+	)
+'
+
 test_expect_success SHA1 'lines and nul format' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
-- 
2.53.0

