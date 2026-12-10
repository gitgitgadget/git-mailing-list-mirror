Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919298;
	b=OSQl0nAHChkh6ul7ifI3rToR4tr9DQUQXm5J4vtSlKfnt9P+8MRRB3LGwxQBKiKGOPXv
	 yi/7uLBGnFfoi9O06etsXdpY7hxCyQL2FwVP1+pw4NM7r6ZB4KYPtV/zvF8r050UJfGlY
	 NzuNKhllea+mw1s/I4Rynl4AYFR9NWjqE1EFDcYkT9+Vvxoehllfcj3y+Mw+hu1gULVvI
	 KxkqbM4NnjESkqcjGMFpCpMihpFIFEQDrJ2A1Uq4PsfcD4C8qMxzyoi24f3BcRDrNQzHf
	 Z+izBWm5d59/LNX50dKkjLfvDUPTd8++gDEdVi7uuTiChKUvv4ZOK2MbQkLXl9RUagA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919298;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IFzZs2WYMJfQcIxJbO4l+Y9fcr3/eTUr5/ucKXUq4kg=;
	b=qFVHIt+Q5xRQv+LvosyT1c1cHGAxD0kl/eJb5f5gkxZXmsdUYOtQzUorNHOzF0GIHTlU
	 yo3+/UaCuiki6CFXUhWyoTyKNJEJ/QoitGAEI+1C5v4dXx6k/9DKnR85wU30GvooT9f8/
	 EnEUjeCDa50zULOpInBXSojTM2jL9LkaKDnjiEwvR1ZWJcePs7mALLvFmsZih4Xq/iuuE
	 4hrWwtK+3NEXC2f98WnWqQffzvV5mG0aI/X7dOrhbEsEwXnc+zp4gVI3t8S4c+qnzf5xv
	 /AiMO09QbDgL5OtgGZTnN9M10YV7xdjHnoQopYlJPKvrQVPHEryy0FYsqgPe3NK088w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=hpi8DICm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AP6+LhQp;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B1D606A32F
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=hpi8DICm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AP6+LhQp
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 8928BEC01CB
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:14:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 11:14:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796919297; x=
	1797005697; bh=IFzZs2WYMJfQcIxJbO4l+Y9fcr3/eTUr5/ucKXUq4kg=; b=h
	pi8DICmPkyN0+AUylbsOJk/kirth5XUKNzg7+Tu8s4DDCt68W49OO5vbn+uZG5iG
	+ekjCY3AgKTk8aOeWaz1aMLKRVBIKIn6edaEdZ3tGplUfQAssaWrEXtEtii8Y1Br
	fpWfOeCEMe0UPNcjtPLSxRzma/41QCioahPNQ7nAJ7PSan1jShnrQ4DAPLy1omwI
	VPIlY4EcDx8SRW20UAmQrLBA7YI/E9HG5uf4Ns0BsKZK8Blv8bFTwmihsd1UgGVC
	wqgQF1sBBEQBUHDpO5Mg5u6+ekG9S5d5PF0uYBrHCcpk3ISh2kiUGFabidT56hR5
	gy2MaSUchA8qeBkmXjDwA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796919297; x=1797005697; bh=I
	FzZs2WYMJfQcIxJbO4l+Y9fcr3/eTUr5/ucKXUq4kg=; b=AP6+LhQpAqGk1Ly0z
	3HvqvJY3GuyGMlgRc+/AXRyA7eS70Ajgn0b5gwOb+A6bJQAva3vficj3/DbDflUQ
	2ImCSE46xRiUzucyhC4U9w7NnS90vuI/b3dBqjgwd2kDiMixhZhfKynRXdtQutLc
	ZoInNj2SbH/AkHHJ/gmcCumzF27DrUyDruZmz8xGgk77BcoWEKWbEumkKROoXVV8
	OBq0fwA/1J4G859j3jpGn8rDvdO6l42EG5kGDTY/9bRg1W61u088DH/43kJxo6C5
	5DAhp8GJctN9OJ/cpN434spxDYGLrqlKVeZb8xzFvYm7JnZYc1AJ0imJQr3vCTMP
	zogyg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796919297; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JfAdpvZY72jCtqIbBGSrfTu+SbYisufRpsKwBFUKS2bslq9
	NI1qkkfSYGkVgWsJyR4a40k4RLk+PcM2g4GWj318sLIQ4sf/peIKRG6XCLJty96K
	AoNww28m/RHH/tO7QKLfnmXH9s4fJ4Crwj7sW7PKK3x9gbU2TMhYkJ5D8Z0e9wJB
	OL5JtT3BQHtAHg7Kv8EjA6wcUDm9mBc4Xnsgx/vTj6pPWzoHUDHkV7ioPqSLnzpf
	k2Id4C27aviW2vruVj/0vjiWSozI+gg3/C6kSCqeMKzeM6NAQ5ZSnypBny5dVJlq
	gCCBQAnW1HR3P6psdT3ANlibF3ic5nT1+CzhBWg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:eCJH+siby/ZIuaIRGy1RpXs+KUjA7ZnG6eJlD1+7+mI=:XxGdFEX8iurUVM7QGq99ue2ReAnnth79Lxj5Sg8tzAM=;
X-ME-Sender: <xms:AdAaa619-H61Olpfdlum60Vi8_W2Cyzm3sWuHYAt9viAhF8H9k16MQ>
    <xme:AdAaaz_XX02oex_TPEocOXYhJFJs6R0MM4ALsM4NgnF8eoPInJpT7j4s52ObgMhMv
    ryoncGcwLELa4EYzBCfMsGYp6vREL2lgl5Nd5o_ze-36n3jSQt2pCYH>
X-ME-Received: <xmr:AdAaa7PSV8Ax00rxY5ILf85oXfAdiX5toz1yFOBlaaTJJGM88R5hHuus1a8HUXlcW6cQp1Tdf-znsKybhJxWDucL_TezZQvPlatXkU-tec6s>
X-ME-Proxy-Cause: dmFkZTE4HejRq3d2XW89zRU9dNPEx6Uj0g5Bd87aQ58rrt5wC0h6W49iy6XXAiRhzHkwuR
    sS8uGfBmPzD79a8f92IqXDbn+2wurMB8TLH85q2tZUM+g30jg5mKHqYON5/U3uq7KJJVvO
    VJgeEw+KtcDplS+1unENUthfSpSz97yQJu0NQDsxzi5v0JVsJy53L1+wdUDqDbdkVxkErn
    KplX4LeDjEAiMeaIp/GBxaHhzI252Lidq2dylBmd0dcWekJ7bSKVJ9j0Xbnth24MG1Qgx7
    +xS6Vk6QMg5Wv5R2WIrJe2+3xW6vQhdxxMTCG6YcdqIu9ACxck8AgfBaiUqh/TqXJZSJpG
    Vl18caAd2IxS1VTkK9fXzPTYYmS29WZjR+JN4Xgq4aDg04s0+Y9adwMLF3DK2wGrmrfHTm
    OMNfFYb600A1At0A/BkQ2qNvkjWyYynYPoOpK9wqQYKiOZgBDsjk8e3kHk5IwN177C4L+u
    i851njZ2umkCdvglYQbgYiQW4rO09OAkobj+L1LWRMQ4p3T7BTcm963t4GFcsCx7rJDGJf
    fX0GLEA4o/PrxN9UWkawh75KZu6o81oVY/KIfmtpgMEn97KbLpVU5hwTh68B/PCmWyTB1F
    h7Tg8O5O0naFvCeB2P2Agzj9UAvxYC3H7Gp7U/Bs5d3oy6VIJwiXr6+TBpEA
X-ME-Proxy: <xmx:AdAaa3eyVsk2HB75pWSshtzh3BVlXRraISn7iT45vxw8A6sxhUH5BQ>
    <xmx:AdAaa6WjCosr22fK3NZlVGYzAa64TMlJE-1dQ_oUT8kbFL4J7w3xWg>
    <xmx:AdAaa_hEpri8LeusVsZ2gfbrReroBXFQSYryl28Gt0r99WIIwEJmIg>
    <xmx:AdAaa591m_sXIJrcfa_Q9018eDYOl0eHcMl9k1kHU2Y0WrNuOifh9w>
    <xmx:AdAaa2svCUZj_Y9voxQ6mXsVxZKyNR-n5f9XhGLUmiH4BD5dXGZDUNJ1>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 11:14:57 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: gitster@pobox.com,
	git@vger.kernel.org
Cc: jltobler@gmail.com,
	ps@pks.im,
	"Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: [PATCH v10 1/1] repo: add filtering options to "repo structure"
Date: Thu, 10 Dec 2026 11:14:54 -0500
Message-ID: <20261210161454.1330440-2-markchucarroll@fastmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210161454.1330440-1-markchucarroll@fastmail.com>
References: <20261130204858.3538546-1-markchucarroll@fastmail.com>
 <20261210161454.1330440-1-markchucarroll@fastmail.com>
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
 Documentation/git-repo.adoc |  31 +++++-
 builtin/repo.c              |  39 ++++---
 t/t1901-repo-structure.sh   | 207 ++++++++++++++++++++++++++++++++++++
 3 files changed, 263 insertions(+), 14 deletions(-)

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
index 84e012f83f..c4162555d1 100644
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
@@ -927,6 +932,7 @@ static void structure_count_objects(struct object_stats *stats,
 static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 			      struct repository *repo)
 {
+	int ret = 0;
 	struct stats_table table = {
 		.rows = STRING_LIST_INIT_DUP,
 		.annotations = STRING_LIST_INIT_DUP,
@@ -935,6 +941,7 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 	struct repo_structure stats = { 0 };
 	struct rev_info revs;
 	int show_progress = -1;
+	bool included_revision_args = false;
 	struct option options[] = {
 		OPT_CALLBACK_F(0, "format", &format, N_("format"),
 			       N_("output format"),
@@ -947,16 +954,23 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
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
@@ -975,9 +989,10 @@ static int cmd_repo_structure(int argc, const char **argv, const char *prefix,
 	}
 
 	stats_table_clear(&table);
+out:
 	release_revisions(&revs);
 
-	return 0;
+	return ret;
 }
 
 int cmd_repo(int argc, const char **argv, const char *prefix,
diff --git a/t/t1901-repo-structure.sh b/t/t1901-repo-structure.sh
index 02cc2b594a..08178e2500 100755
--- a/t/t1901-repo-structure.sh
+++ b/t/t1901-repo-structure.sh
@@ -21,6 +21,20 @@ object_type_disk_usage() {
 	fi
 }
 
+filtered_object_type_disk_usage() {
+	objtype=$1
+	shift
+	if test "$objtype" = "all"
+	then
+		git rev-list --objects --disk-usage $*
+	else
+
+		git rev-list --objects --disk-usage $* \
+			--filter=object:type=$objtype --filter-provided-objects
+	fi
+}
+
+
 test_expect_success 'empty repository' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
@@ -144,6 +158,199 @@ test_expect_success SHA1 'repository with references and objects' '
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
+		cat >expect <<-\EOF &&
+		objects.commits.count=1046
+		objects.trees.count=1006
+		objects.blobs.count=1006
+		objects.tags.count=1
+		objects.commits.inflated_size=231976
+		objects.trees.inflated_size=16578431
+		objects.blobs.inflated_size=11962
+		objects.tags.inflated_size=132
+		objects.commits.disk_size=163722
+		objects.trees.disk_size=284547
+		objects.blobs.disk_size=21022
+		objects.tags.disk_size=126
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
+		test_cmp expect actual.objects &&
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
+		objects.trees.count=1
+		objects.blobs.count=1005
+		objects.tags.count=0
+		objects.commits.inflated_size=4411
+		objects.trees.inflated_size=33063
+		objects.blobs.inflated_size=11958
+		objects.tags.inflated_size=0
+		objects.commits.max_size=221
+		objects.commits.max_size_oid=c1d3cb6c863e93a546c657ccecdf0f643d2e18af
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
+		git repo structure --format=lines grobble ^master >actual 2>err &&
+		test_grep "^objects" actual | grep -v "disk_size" >actual.objects &&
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

