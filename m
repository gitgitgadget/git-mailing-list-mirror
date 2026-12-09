Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830023;
	b=wG/5uB4A8hkvG8ZM/Jef5uLMHZhj56NefP7e6zh6iyNFfmeop6s6XC6X938v6C13V8X0
	 mrd1Fod3R+/g3cxlAUHeR/BURIb/TbDfF7weZyFwaWr1Q+YIM7XQ4JBGY/J01QnlCYnqz
	 WUMVQSAABMNB5fEp/VNFRYaqHz7q0hlDl4zRlF2+e0R00ExXZ52wnqU/oxxzC4YKMUTSK
	 PxI3BSz0K31niSnXSSRweiRXNj2yzcrxNWOUdWTYDbJQr0kiceIXqHliYx0bvRWGwdgT4
	 VB05GHvdbo4/fKTNG9Mg9nCMpJ+EmDuPFZrReBQde5ar+X1jkNMZfb0aIT1YdW817IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830023;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+x6jf7mb3m8Mn2XXlwllfMXgPbsqjRbQ83KfUn9x0Ro=;
	b=LrvHFv5BOabiEVb7qItBQF3F5LSm1WrubmrMLfumchzDobHxyzA7DBv8yahtekt9E4At
	 KX2ZnCPMJonQ8oGYxziEv2i7faCVQthJ1Dw7QZBlD4umgeezoKN6K41Y7KZxvRyx/MIjW
	 8MTfw+aZ5FWeuQ78LQXREQIwEeoKNWKHxem7/fnfsS7GWBwxL+c815rHxVPbL4UuMa/8w
	 YwH3gnQ07hkaZWCTUS4MTjpd/fuq0qVwW3rpu8DNKG4pMVZNZfDkgYeodMQRt8v/byJfT
	 KQ2aY22dwYtKXe2fMBynOHcNrRirR0h9fN1v7L2znCRP/l0+2TYdtqqLcJxksMGEp3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=LTqpyOGK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IXy4vp+5;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3FD606A685
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 15:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3FD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=LTqpyOGK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IXy4vp+5
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 194C9EC01FB
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 10:26:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 10:26:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796830019; x=1796916419; bh=+x
	6jf7mb3m8Mn2XXlwllfMXgPbsqjRbQ83KfUn9x0Ro=; b=LTqpyOGKpOWH0+Jmvu
	xj+bXC7yII4xdfaby825aWvTChuonRBLNDOzxVo0SAK8W6JWCVyvEq5/9q9QaE+z
	1YYl3F1IeKYv7D9wZqAZlKDPncLtsIWDXWT+pl/6pNzZvFO//2LYRoSEijjNOKkw
	ZzRPPZrijIbYVzvbkNgEsaBFDJGvfkQZYa+msqKYT+7yQounA7/zcXHe70EjAX1R
	ZbB71mCC3OJgT0/zwv7wIJwDCmt7AWs+BGlTpuBineVmTXnfGvdzprB+ShHOg5i0
	5xz1brc6ORQOUZHN0WRdzmCUDOX9OEvPmn+I3mqE8wt4kBXhM/nV3fuG/RSWGm/P
	sYNQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796830019; x=1796916419; bh=+x6jf7mb3m8Mn2XXlwllfMXgPbsq
	jRbQ83KfUn9x0Ro=; b=IXy4vp+5XY0MAPXFKAknC509gZsGCU6Yj82Vb7IdPrhY
	YcLbCF/vv+pJttfL65i8Gj2PiDMlOtXVK81DywXTpZT7W7ytvijFFwZ4CI7ZvUir
	I8iPaO8uCuRzzsADX7XiV47aubUH/GPu7oyezxWyOS2OadCNH9MH29d8WCbq6lsm
	z9ezMP2NXwTHA1DswWSy9xKuJc7l13o+QvkXGm1Qv77FvZwG8AQNSA8Ysjj/sM/R
	zKm0vA8d5vpp2jdDLioFo0drjmO8xNX8uxK3QmmZLYMtpuN1aYlZlTOugkJySkRK
	LiPN9qz4o+9WWmLbP0GKJU6G+tFX6TSkiIQP8WYz4g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796830019; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NScLfM75tP7q6J4ZLwQ6LTh9YhocMzg3zoRqBQe95cQm5+3
	ZNgT0/yVBLnG0/m7OqBss+WvmJETpbjgGVDIPelFNbjFLNGI+Uxvvpa+UENBNkSp
	jvrZusDv4yUCDSKzsjGEh6jCjbtLw3/+XFCVgUJIXy0MDtJRbSC6KFcB+hyiJixE
	Efv76ajKx6fT/yJY3B0aNqn15cJRAEobVJ66X6BKDQM3BbfSgcJcFYQ5hhyfSs8Q
	4WGbO2lNrt8jhNRLs3Snq6d+CIrBQkE4rv+ZdcxONFpw5e3eAFkLpj3pdxj9SxH7
	q3XJxEcb/tfRMqoCebLSeMIz6XHqCT4Phl2IYKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:RVvRc2j/Yo4y5mI5c0RRD+HjWHdHv6rBijV6wmyNPxs=:MurhS2pQ8I8fE9QXU6dn5jAB9kbUopdVMm6ivuXNsKI=;
X-ME-Sender: <xms:QnMZa2lLEAlhkNyGtYFwqiW-Hp20_jTHi5EOlBHAkBldwY8YBpoqpz4>
    <xme:QnMZaz0REOvyz-tuO5f_8wC0U04bERSnvBV6A9ANZJ4PILMMLQcIFYq9Bck6veEci
    -IbRTg-KiPJrz8lz0684HScc5aNTi8PxzoAJAiAvNCSMwTTIlz5Eg0>
X-ME-Received: <xmr:QnMZayQb2YPI1BY69D1n8ZUbTxvrE5wKpaujkq8rC5B2DMMaGiBGMXMVN6Oknn8vhs0bTybr3x103AjpimxmqZ4ULQZ7Thh3E1tdCBI>
X-ME-Proxy-Cause: dmFkZTFUl7XzEVrvo5SXhsTqfRnpfrW009Xbd4u+zt19XPv4BJ0ybqMvuage5KlV0jXWKR
    FbTWqQjim7zTBcFr1oWl6WzrKZqcfBA2bbC5CWKW5FD04U2lQLIpX4JltG5tGfmizLIL41
    zPFFYnyhADYJRHUqlvY8d1yNVFf93qeBbh6ANBhtUdY9MEYIDP+Z48Ux9k96w74qQbA5bB
    uFqcFtevBBIhIiIyd51WWEVpznHARWRs1LdA1UtygUt5/OsqjCEOdZevNLBnhkgyoZtySE
    8Wr5aI7TjWoQgtr7yFCZZOH4DiWV9aOXUilge7zlohnvIRZ201dHpfMx9AiXemVUr+DecO
    7y9A/NryXjPM4sTtrcL/JGcsQZap83yP6to5FWzLgduA8COGHYCmU1gic3jlIzApxobY64
    GsyTT5JImG73lUC2XR5cX47H5XiW63ecYNhF+BJ+L48t7jtK+uRDvDPq/MBahtmvdgPrtp
    8EFG08KSpegDm3q6fZI+71rtVAeJcmIwoCNk/QfygLe0nHdpq2anlJ3PcfBWI6ckJ+aRxN
    M0IsP8K9O8UaFdRMyUzEaL83eHYbVmhK+UHLrRQLQbSdn927mylIgnHk1bDHyEjSVYj0Kb
    GmZrqBA4k4pAiMaC3TTnJm7ACMX/OMvKC1Zo3uNTH9WjTjiqDZmGAGAirhQA
X-ME-Proxy: <xmx:QnMZa1sv3Zag-JeYgEG3qi732hrG9IZgKoqXbu97YCAE3AZFImCO7Q>
    <xmx:Q3MZa3ZpY3AeG4sWGncvCpnoAetThpkf2ycD81E_SBCkQYEotQNq6g>
    <xmx:Q3MZa6vWc1U_XWItD4ZnzAqfDXP2NR25F_zjMhbTHFSZNfkX_frsJw>
    <xmx:Q3MZa5G7aIDz4ThH1CbpWFzqJlw2kbfZuQ0eF7EqH2JriL9z3-YKnw>
    <xmx:Q3MZax9CpCe4N6A9z79ToF81FF0GUsVr6dJtMXYYSOYAcH8b6Fd-o7tt>
Feedback-ID: i8b11424c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 10:26:58 -0500 (EST)
From: kristofferhaugsbakk@fastmail.com
To: git@vger.kernel.org
Cc: Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: [PATCH] range-diff: learn options for suppressing diff output
Date: Wed,  9 Dec 2026 16:26:13 +0100
Message-ID: <range-diff_suppress.e05@m5gid.xyz>
X-Mailer: git-send-email 2.56.1.5.g155936fbb2a
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Kristoffer Haugsbakk <code@khaugsbakk.name>

git-range-diff(1) prints pairs of headers and then the range diff, which
consists of the metadata (commit message and notes) and the diff
proper. The whole range diff can be suppressed with '--no-patch' (so
that only the pairs of headers are printed), but there is no way to
suppress either the metadata or the diff part.

It can be useful to just print the metadata part. As an example, imagine
a script which prints the differences between iterations on a branch,
similar to this command, except it uses an *interdiff* when two
consecutive versions are based on the same branch (see '--interdiff'
for git-format-patch(1)). Such a program might want to use git-diff(1)
or git-diff-tree(1) for the interdiff, but only be interested in the
metadata diff from git-range-diff(1).

Let’s add some new options to this command which can suppress either
the metadata part or the diff proper. I see no use case for suppressing
the metadata part and only showing the diff, but adding options for all
cases right away forces us to make up option names that make sense from
the start[1] and to not risk user confusion when they find out they can
only suppress *one* of the parts and not the other.

† 1: My first idea was '--only-metadata'. Which is unfortunate if you
     later want '--only-diff'. “Only” option names don’t really compose,
     conceptually speaking.

Signed-off-by: Kristoffer Haugsbakk <code@khaugsbakk.name>
---

Notes (series):
    Topic name: kh/range-diff-suppress-output
    
    Topic summary: git-range-diff(1) was taught options to suppress parts of
    the output (either the commit message or the diff).

 Documentation/git-range-diff.adoc | 20 +++++++
 builtin/log.c                     |  2 +
 builtin/range-diff.c              | 31 +++++++++++
 log-tree.c                        |  2 +
 range-diff.c                      | 59 ++++++++++++++++----
 range-diff.h                      |  2 +
 t/t3206-range-diff.sh             | 91 +++++++++++++++++++++++++++++++
 7 files changed, 197 insertions(+), 10 deletions(-)

diff --git a/Documentation/git-range-diff.adoc b/Documentation/git-range-diff.adoc
index 5cc5e2ed567..6a4974c300b 100644
--- a/Documentation/git-range-diff.adoc
+++ b/Documentation/git-range-diff.adoc
@@ -101,6 +101,26 @@ diff.
 	This flag is passed to the `git log` program
 	(see linkgit:git-log[1]) that generates the patches.
 
+`--show-all`::
+`--show-metadata`::
+`--no-show-metadata`::
+`--show-diff`::
+`--no-show-diff`::
+	Options for what parts of the range diff to show. The default is
+	`--show-all`.
++
+One of the negated options (`--no-*`) can be used to suppress parts of
+the output.
++
+--
+`--show-all`;;
+	Show both the commit message, notes, and diff proper.
+`--show-metadata`;;
+	Show the commit message and notes.
+`--show-diff`;;
+	Show the diff proper.
+--
+
 `<range1> <range2>`::
 	Compare the commits specified by the two ranges, where
 	_<range1>_ is considered an older version of _<range2>_.
diff --git a/builtin/log.c b/builtin/log.c
index f44d0c6e651..e7d3ad68849 100644
--- a/builtin/log.c
+++ b/builtin/log.c
@@ -1515,6 +1515,8 @@ static void make_cover_letter(struct rev_info *rev, int use_separate_file,
 		 */
 		struct diff_options opts;
 		struct range_diff_options range_diff_opts = {
+			.show_metadata = 1,
+			.show_diff = 1,
 			.creation_factor = rev->creation_factor,
 			.dual_color = 1,
 			.max_memory = RANGE_DIFF_MAX_MEMORY_DEFAULT,
diff --git a/builtin/range-diff.c b/builtin/range-diff.c
index e54c0f7fe15..d582beb05c4 100644
--- a/builtin/range-diff.c
+++ b/builtin/range-diff.c
@@ -17,6 +17,24 @@ N_("git range-diff [<options>] <base> <old-tip> <new-tip>"),
 NULL
 };
 
+struct show {
+	bool metadata;
+	bool diff;
+};
+
+static int show_all_cb(const struct option *option,
+		       const char *arg,
+		       int unset)
+{
+	struct show *data = option->value;
+
+	BUG_ON_OPT_NEG(unset);
+	BUG_ON_OPT_ARG(arg);
+	data->metadata = 1;
+	data->diff = 1;
+	return 0;
+}
+
 static int parse_max_memory(const struct option *opt, const char *arg, int unset)
 {
 	size_t *max_memory = opt->value;
@@ -38,6 +56,10 @@ int cmd_range_diff(int argc,
 		   struct repository *repo UNUSED)
 {
 	struct diff_options diffopt = { NULL };
+	struct show show = {
+		.metadata = 1,
+		.diff = 1,
+	};
 	struct strvec log_arg = STRVEC_INIT;
 	struct strvec diff_merges_arg = STRVEC_INIT;
 	struct range_diff_options range_diff_opts = {
@@ -68,6 +90,13 @@ int cmd_range_diff(int argc,
 			 N_("only emit output related to the first range")),
 		OPT_BOOL(0, "right-only", &right_only,
 			 N_("only emit output related to the second range")),
+		OPT_CALLBACK_F(0, "show-all", &show, NULL,
+			       N_("show both commit message and commit diff"),
+			       PARSE_OPT_NOARG | PARSE_OPT_NONEG, show_all_cb),
+		OPT_BOOL(0, "show-metadata", &show.metadata,
+			 N_("show commit message diff")),
+		OPT_BOOL(0, "show-diff", &show.diff,
+			 N_("show the commit diff")),
 		OPT_END()
 	};
 	struct option *options;
@@ -186,6 +215,8 @@ int cmd_range_diff(int argc,
 	range_diff_opts.dual_color = simple_color < 1;
 	range_diff_opts.left_only = left_only;
 	range_diff_opts.right_only = right_only;
+	range_diff_opts.show_metadata = show.metadata;
+	range_diff_opts.show_diff = show.diff;
 	res = show_range_diff(range1.buf, range2.buf, &range_diff_opts);
 
 	strvec_clear(&log_arg);
diff --git a/log-tree.c b/log-tree.c
index 6fca377ed19..a8bb6471ab4 100644
--- a/log-tree.c
+++ b/log-tree.c
@@ -714,6 +714,8 @@ static void show_diff_of_diff(struct rev_info *opt)
 		struct diff_queue_struct dq;
 		struct diff_options opts;
 		struct range_diff_options range_diff_opts = {
+			.show_metadata = 1,
+			.show_diff = 1,
 			.creation_factor = opt->creation_factor,
 			.dual_color = 1,
 			.max_memory = RANGE_DIFF_MAX_MEMORY_DEFAULT,
diff --git a/range-diff.c b/range-diff.c
index 3f56a4f71af..e6bfb546f05 100644
--- a/range-diff.c
+++ b/range-diff.c
@@ -24,7 +24,8 @@
 struct patch_util {
 	/* For the search for an exact match */
 	struct hashmap_entry e;
-	const char *diff, *patch;
+	const char *diff;
+	char *patch;
 
 	int i, shown;
 	int diffsize;
@@ -489,15 +490,51 @@ static struct diff_filespec *get_filespec(const struct git_hash_algo *algop,
 	return spec;
 }
 
-static void patch_diff(const char *a, const char *b,
-		       struct diff_options *diffopt)
+static void truncate_string(char *str, size_t offset, char *marker)
+{
+	*marker = str[offset];
+	str[offset] = '\0';
+}
+
+static void untruncate_string(char *str, size_t offset, char marker)
 {
-	diff_queue(&diff_queued_diff,
-		   get_filespec(diffopt->repo->hash_algo, "a", a),
-		   get_filespec(diffopt->repo->hash_algo, "b", b));
+	str[offset] = marker;
+}
 
-	diffcore_std(diffopt);
-	diff_flush(diffopt);
+static void patch_diff(struct patch_util *a,
+		       struct patch_util *b,
+		       bool show_metadata,
+		       bool show_diff,
+		       struct diff_options *diffopt)
+{
+	if (show_metadata && show_diff) {
+		diff_queue(&diff_queued_diff,
+			   get_filespec(diffopt->repo->hash_algo, "a", a->patch),
+			   get_filespec(diffopt->repo->hash_algo, "b", b->patch));
+
+		diffcore_std(diffopt);
+		diff_flush(diffopt);
+	} else if (show_metadata) {
+		char a_marker;
+		char b_marker;
+		truncate_string(a->patch, a->diff_offset, &a_marker);
+		truncate_string(b->patch, b->diff_offset, &b_marker);
+		diff_queue(&diff_queued_diff,
+			   get_filespec(diffopt->repo->hash_algo, "a", a->patch),
+			   get_filespec(diffopt->repo->hash_algo, "b", b->patch));
+
+		diffcore_std(diffopt);
+		diff_flush(diffopt);
+		untruncate_string(a->patch, a->diff_offset, a_marker);
+		untruncate_string(b->patch, b->diff_offset, b_marker);
+	} else if (show_diff) {
+		diff_queue(&diff_queued_diff,
+			   get_filespec(diffopt->repo->hash_algo, "a", a->diff),
+			   get_filespec(diffopt->repo->hash_algo, "b", b->diff));
+
+		diffcore_std(diffopt);
+		diff_flush(diffopt);
+	}
 }
 
 static const char *output_prefix_cb(struct diff_options *opt UNUSED, void *data)
@@ -571,8 +608,10 @@ static void output(struct string_list *a, struct string_list *b,
 			output_pair_header(&opts, patch_no_width,
 					   &buf, &dashes, a_util, b_util);
 			if (!(opts.output_format & DIFF_FORMAT_NO_OUTPUT))
-				patch_diff(a->items[b_util->matching].string,
-					   b->items[j].string, &opts);
+				patch_diff(a_util, b_util,
+					   range_diff_opts->show_metadata,
+					   range_diff_opts->show_diff,
+					   &opts);
 			a_util->shown = 1;
 			j++;
 		}
diff --git a/range-diff.h b/range-diff.h
index 9b70a80009e..1cabfb7f19b 100644
--- a/range-diff.h
+++ b/range-diff.h
@@ -20,6 +20,8 @@ struct range_diff_options {
 	int creation_factor;
 	unsigned dual_color:1;
 	unsigned left_only:1, right_only:1;
+	unsigned show_metadata:1;
+	unsigned show_diff:1;
 	unsigned include_merges:1;
 	size_t max_memory;
 	const struct diff_options *diffopt; /* may be NULL */
diff --git a/t/t3206-range-diff.sh b/t/t3206-range-diff.sh
index 679a707c873..ee9e93f0d87 100755
--- a/t/t3206-range-diff.sh
+++ b/t/t3206-range-diff.sh
@@ -1024,4 +1024,95 @@ test_expect_success '--diff-merges' '
 	test_cmp expect actual
 '
 
+for opt in --show-all --show-diff --no-show-diff \
+		      --show-metadata --no-show-metadata
+do
+	test_expect_success "$opt smoketest" '
+		git range-diff "$opt" topic...renamed-file >/dev/null
+	'
+done
+
+test_expect_success '--show-all is the default' '
+	git range-diff --no-color --submodule=log \
+		topic...renamed-file >expect &&
+	git range-diff --no-color --submodule=log \
+		--show-all \
+		topic...renamed-file >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-show-metadata --no-show-diff --show-all' '
+	git range-diff --no-color --submodule=log \
+		topic...renamed-file >expect &&
+	git range-diff --no-color --submodule=log \
+		--no-show-metadata --no-show-diff \
+		--show-all \
+		topic...renamed-file >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-show-diff' '
+	# Adjusted based on "renamed file"
+	sed s/Z/\ /g >expect <<-EOF &&
+	1:  $(test_oid t1) = 1:  $(test_oid n1) s/5/A/
+	2:  $(test_oid t2) ! 2:  $(test_oid n2) s/4/A/
+	    @@ Metadata
+	    ZAuthor: Thomas Rast <trast@inf.ethz.ch>
+	    Z
+	    Z ## Commit message ##
+	    -    s/4/A/
+	    +    s/4/A/ + rename file
+	    Z
+	3:  $(test_oid t3) ! 3:  $(test_oid n3) s/11/B/
+	4:  $(test_oid t4) ! 4:  $(test_oid n4) s/12/B/
+	EOF
+	git range-diff --no-color --submodule=log --no-show-diff \
+		topic...renamed-file >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-show-metadata' '
+	# Adjusted based on "renamed file"
+	sed s/Z/\ /g >expect <<-EOF &&
+	1:  $(test_oid t1) = 1:  $(test_oid n1) s/5/A/
+	2:  $(test_oid t2) ! 2:  $(test_oid n2) s/4/A/
+	    @@
+	    - ## file ##
+	    + ## file => renamed-file ##
+	    Z@@
+	    Z 1
+	    Z 2
+	3:  $(test_oid t3) ! 3:  $(test_oid n3) s/11/B/
+	    @@
+	    - ## file ##
+	    -@@ file: A
+	    + ## renamed-file ##
+	    +@@ renamed-file: A
+	    Z 8
+	    Z 9
+	    Z 10
+	4:  $(test_oid t4) ! 4:  $(test_oid n4) s/12/B/
+	    @@
+	    - ## file ##
+	    -@@ file: A
+	    + ## renamed-file ##
+	    +@@ renamed-file: A
+	    Z 9
+	    Z 10
+	    Z B
+	EOF
+	git range-diff --no-color --submodule=log --no-show-metadata \
+		topic...renamed-file >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-show-metadata and --no-show-diff equals --no-patch' '
+	git range-diff --no-color --submodule=log --no-patch \
+		topic...renamed-file >expect &&
+	git range-diff --no-color --submodule=log --no-show-metadata \
+		--no-show-diff \
+		topic...renamed-file >actual &&
+	test_cmp expect actual
+'
+
 test_done

base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
-- 
2.56.1.5.g155936fbb2a

