Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621299;
	b=gye9HrWP/gn5ERLCieYIkVJnkJq7SVqDbCAvKR4L1WavbkzwGcQWEMzpmd+jE86aHvGy
	 kdVZtCdKs4aLAbjHrGmQLugpCDBM9RVxW+35YaH5HFJKqKmt298kQEw4bjOKp9LM2X+V/
	 j5roSwfRr3cofLuNK1oOZoxr5K9G1h3Frq09nsHiucMkX6vCYTbmarqowazIjzrY91/Ln
	 Mlnew4aTPegz4TtpO0z8+bCd7W+A6szJr7J8rG4ZzlpMsc4ptGshQD/UYZKuyhBojioKw
	 38Cb0+Fs4h3voazK+ThFzH33uaxaeLJy+gnDbaOeJ5sdA8mhEAUVj4cEi6n8d6pf6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621299;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kCxKoWZ1zje3N6gQx6imz7vaGWTus+QiVsaElY/3A10=;
	b=zonKzMoG7b8gOMJO40bA4kvrrIWniD3D+LVTUiq0XhgfEOmWCQfB30qMpPnqBX/FL8AP
	 vU6n99GxdYtbFYIvkpzlaQbUPW9mKDFu0NGSfFt13sSnlp5uzBOGnlYjXEiWkosH4wwHH
	 MwgibKPeNW/KBQdea6rxKNqbdZud/Mcs0NbyWapr3dTK15eDq/pcbg3uIKiKaR6GhK5rB
	 CiYMphY0MysFKTQxjxAVzb6P3lpQIRSGS+wDXMHqg4Nt1o8uk0mUGTuzTJy0tfBK2SzbL
	 DJJuUJHo170TcZl7h8d+u+Vqzy3ANqnN3m8+Jm0TM9FA/rE687sLNOgwtplhQ2x6SEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=ZQnhqqxW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v5F6Kbzy;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B699606A688
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 19:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B699606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=ZQnhqqxW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v5F6Kbzy
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 538D61D0016E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:14:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 18 Dec 2026 14:14:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797621291; x=
	1797707691; bh=kCxKoWZ1zje3N6gQx6imz7vaGWTus+QiVsaElY/3A10=; b=Z
	QnhqqxWL1BN8ndExZIkCehI1vLIXxPZGUcK0yEOkC2nvzOT8rEDa9cA60JJVgZHM
	zrXN7NfvWvYOkHM9+Q3RJEvZEe857m/hSlom2I+FYIYtwPWr4cTFThgUY8e5lP94
	pIQ9ELrOlXVkk7DpMVe40Q9NXD53mar5ihzEvIj61p/wiszy8F153Ay7IBCaNNl4
	sigOJB2dHdhhpTR+18SVOqlkezOgUIdoiWCQ/WDO/C9HheO90YOiWw6NFlI+rxwb
	C0sDg476/7BKwuOgoeq6NcWDARdWfw+HzMkhQPdYS4dojLjPkJ4QjytnnkySv1YB
	/jRxFpHSnXnUGY/WEOMXQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797621291; x=1797707691; bh=k
	CxKoWZ1zje3N6gQx6imz7vaGWTus+QiVsaElY/3A10=; b=v5F6Kbzy3QaYHxjBz
	KlvjCYl16I3lMkgxBqb6417cVPOw/hWy6sl9T3MKKE+0wu5OdnR6rMbixi4ynliX
	OrHfwIVnN5ObAflrJ9IZJHH1ZC+xNh0v5hUzcoCaDDwxay9eu34H+CqAB4eVPDBi
	h6mpMkWcLn3mz2b0//RM6Bmv2J8UdUP69koQFg7+uqx3TI8kk1KKrSoMVcieFgyZ
	3/EaLRq+YFUV8aS0FL1+pKyLGWltZNGjQs9u6BM4LTmXMMIXlxtRQ/CXx3WXyjfD
	Cm2h4yf7FMCL1pO4oopog+pUIvK0/Pe8IT6ZXVY8b8e1lQYvKiJjIAIjeR6fzjyY
	Qz18g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797621291; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:aJiLRW2ccPaL81zccdGvIlN5YMsSqlycKrVRz+Q8hkLxJLz
	QJ5GMqPMYh3GluwmxyE3kHhvCI83vc5OM99tZcy9wv7FJrTlbndgE6xqyf7P8b/C
	CupxT914stp7MSpPMdOWR2zAb/FplLlstvf990M/LctuPyiEu9KHUV4wjrGHyOvJ
	nyt1ys2qG636ncmypzblt2IQgEaY6n42xMQe6uIu77jkFH8Qxp5AhWY5TVxx/C4l
	uack37rWYPORG08VxhEqgWwMn1r03LcSxg/1LemvGjkdDBjTM8EoJwQRwcL/jGoo
	0o7yfUEHo0lP8o5/fqxBv9awIjfX0x20IJ2PO5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:t6d3KDrdMkxlU7+IsoL4aSfAWlfjiDsX0wWB0B8mijM=:eV/NeAKI/15IxJMxkMIaQmPTkoqLHPGsIhxLvUO+sSU=;
X-ME-Sender: <xms:K4Yla_bmKHP67CZWDyCiFkBiFc5M1BRInSvD241VNGZr4yUZfbV8_Q>
    <xme:K4Yla1RB4CEG1PuMnqS7Pio_lF4fpjYYl1gXYq4bSkkMZw6Av_bwDmnxxqFa0bmZ5
    BJccFzTpZFJQjX2jzjG5_6MnyS6QU2BAPAcnetkRndBuq48GK8rs2UF>
X-ME-Received: <xmr:K4Yla6Tbr5uv_A9MiA8d5XR5enoaSMGmIq0TY7n4dvHAn7WiyN4E4h6r6gib6JetvNeroCFsqAMqI3yhD0AUpFELgJQPY9Hizql_eNIjHwtk>
X-ME-Proxy-Cause: dmFkZTFP8BChVENWEF2LkWMjSUN/sOX3Ya38C7nUiLRxdpypNzsc//4zwRNCk9wSCIntyh
    1DvW6eK4widBZGiHiT1VE1ExtNB+/6d0phF/1hgy30oK84MMJl/bNygN94Mg62zpLjF7UD
    uXQAO0H1xwMaaWDXPgaoF9fC0sDK8D31+EEri/UVul3iuMA5cVTtZmbDjV2fwaXgJ7HtKe
    v0W/h25JDV0LbB/lGccfI48TL0AMJHBPUHnsqzaNJ9ucBzIiq+1d8dgm/qdDQHtTEkaRxe
    lHOJzgdkQ4sV2uBamc6k/Zl+C95QR62IA8TTA5bNAfUAJrjq8Fq8jQC2lCKOQpq44X2slp
    Q/uBfukZTKVZrzs5GZ1fSEpUS4JB2xQteQ8etTNN4+oCIOoSgPFCtoMPfO2x7FI2rm/5Q+
    LIGEr4Ij/n/0GLFHKSD07SUJSN44rX/gcdRRSvr+y1gi3BOgLByCtNUNkSTMh1PziZoFKZ
    s5lczIjhqnxon+PELzumxctZPTr7ZJ0IjjI83ZqpJkNQRGXy8H9aBr5LIMylQy1sUs3s35
    rkDmzOja/s4+PkrfzPyUQ2DW7tZXvenIr/gHofeiQ+WxdbXSvOypLPEZwdslzAJBU2Qqnr
    Vp8yZB+KQ/y9zNU2UW9GQgF7u89Q+XbWF7rb9gTSMeri5i8ycTTNHybAK8Dg
X-ME-Proxy: <xmx:K4YlaxQHB4KFArc1BgeTSMmMWox70D1uYy8-t94qOhvv9YK8V_ir9w>
    <xmx:K4Yla36438AGG2RpQGChfZAZpX4vKc8cPsoCuQ-fsfwdRJw6LSURRw>
    <xmx:K4Yla10bJ3v-1e2ejIHFsb1nWYDhWTACAhbUMbKOpldPFNVZBSvSOQ>
    <xmx:K4Yla6B8MciICDJMP53ZqI5E7pIUklnwS7_oboDIEPIfpgcjUMDS6Q>
    <xmx:K4Yla3RDnFxWI49Yx_jqi8LNRuFd3zfJHRNFK2g6ASYdaeHQqUcXse10>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 14:14:51 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: gitster@pobox.com,
	git@vger.kernel.org
Cc: jltobler@gmail.com,
	ps@pks.im,
	"Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: [PATCH v11 1/1] repo: add filtering options to "repo structure"
Date: Fri, 18 Dec 2026 14:14:46 -0500
Message-ID: <20261218191446.181355-2-markchucarroll@fastmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218191446.181355-1-markchucarroll@fastmail.com>
References: <20261130204858.3538546-1-markchucarroll@fastmail.com>
 <20261218191446.181355-1-markchucarroll@fastmail.com>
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
 builtin/repo.c              |  50 +++++--
 t/t1901-repo-structure.sh   | 268 ++++++++++++++++++++++++++++++++++++
 3 files changed, 333 insertions(+), 16 deletions(-)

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
index 84e012f83f..1a5b9ea9b5 100644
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
@@ -823,9 +828,7 @@ static size_t count_tree_entries(struct object *obj)
 
 	return count;
 }
-
 static int count_objects(const char *path UNUSED, struct oid_array *oids,
-			 enum object_type type, void *cb_data)
 {
 	struct count_objects_data *data = cb_data;
 	struct object_stats *stats = data->stats;
@@ -841,6 +844,14 @@ static int count_objects(const char *path UNUSED, struct oid_array *oids,
 		off_t disk;
 		int eaten;
 
+		/*
+		 * The path walk also reports objects that have been excluded
+		 * via negative revisions. Those are not part of the requested set
+		 * of objects, and thus must not be counted.
+		 */
+		 obj = lookup_object(data->odb->repo, &oids->oid[i]);
+		 if (obj && (obj->flags & UNINTERESTING)) 
+		 	continue;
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

