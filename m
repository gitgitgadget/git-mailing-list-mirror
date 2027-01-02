Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886354;
	b=mPe6cf2BgHVu9E+xKnPGOscYz+vG3sFKFgvF1D/KWf25a/lBn0N0MvWY4RtKCuTxLnvo
	 HHboab/UoftX22ObioPQDq0iNCCPTetbGrkkXRXvO//OBaky4gQz5rWnfOlUqju5XtYjd
	 bTkRaJN1rIY9Luse1r6mlvYDKIlUvnklloFCfNev7PUV9va/WV+0ETEYNC+0ZfnAwrkPO
	 vh/sIQGVuvK0BR1zH7tFISrK9Q3mj7G5R0EcwmEYOfH0S6x+1R9WB3s3VqRvymAsJ+6Ig
	 a32pg2ickZFBagM4srvNfl6bG0TI3ZFfMK1UQUbh9DjvraeTPB10T4EKDh21GHoqmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dUBeFJZs7WflqK+u3lj+xFlVTGBe1WLfJZrzaHSIU68=;
	b=FHXc26mutfanUnwr5MAMMhgZrRxYOntj10T5dYUQHzTF9ERtQQrNa7SZG2E/ar2aIEF9
	 ANumzSEeqeW0W1fdKjFNHd/r2+jIihhrntehmhZT4n7tG1E6ciDopjXcOhbEhSHa0mG7c
	 OhDL6xWY5FEMokpl+0eTzoJ71vMulNPgin6MUE6r8A/8fFvX1qAz3js8thMrCr+Ry2IXO
	 AwMLJ1R5TRgc9XoUw4Iq8WeW+lNsRsoJqmSBhK3xn7qhB7EO7YOsNfkRcVjKr87x6+HBD
	 9WfAnwoyjZSD1Sw+GU/raZWY0scFIM6aV/Gq+t2shz/+P5hUWwqInc0Bhi45B8Xtf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYshhJOX;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBAF606A31F
	for <git@vger.kernel.org>; Sat,  2 Jan 2027 10:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYshhJOX
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso65351015e9.0
        for <git@vger.kernel.org>; Sat, 02 Jan 2027 02:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886352; x=1799491152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUBeFJZs7WflqK+u3lj+xFlVTGBe1WLfJZrzaHSIU68=;
        b=vYshhJOX9UruhDgfsICcM+EXWQp4d7en2wqOnUMLICYuc+28m46JkpON+YG81DZ/nG
         qym4sDBARSzZ1+bQm3xZb5YuDfP6ZVEFdY3qmt0mW/e4deRXxFowVjWQm1rw1hcj7ut/
         2MBYFMTNZj8+yYRYp/bWkOhYoAIzBxvEN1fQLSCsDBmQ5jJ+GGemv/vk7Xi4DWpyUxCH
         VnWK6Dycbs/AgoE1ZG1W2sZx0EC+UAtnqyMkmIcNyFF27GL+nzlfBJjeK6NaiUo2cH00
         0zTqbV38HrkUAP0JJj74VW593qqTN+tA0Z/nq/shonOayqbReVZWBqvN6nyTiTHglO+r
         F0+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886352; x=1799491152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dUBeFJZs7WflqK+u3lj+xFlVTGBe1WLfJZrzaHSIU68=;
        b=Aof5UsRp53dyZJOOBuw2FbXa0qQlHv4EfF8UhG2MUBHG4+u02BBYTYbhmcTffRiVYw
         iiahz432PSxF4f+jeT/C9lI75WAzbzEl1sydBhruFiWRRd2xmKg18XD0EWTgpp3gHCYe
         Y+6mK4U4LkfFGcYVPPNPvNrCPdslpTnE4EhffRFzotaKJCWGW+wH+JIPnKbCzLqLh93T
         9KgYQQ2O/CXXHUB+qy14COwggxIY4HLyzRMCGLdDf/UiaaIpgdv/zPehnafobrMrzNWM
         fSadBM3KbryOqxTw1A77Mb2VqZ2MH0Kqd0FTMSkeYUSssBbZoNf/O/GY0hBaIOipY51I
         wH2Q==
X-Gm-Message-State: AB4q+uGjV28x3HUYIaJg0ncLUGzWKpg60tG8jn3xbVuLj4RrW7O+U4R/
	WselLt/aNEq+C+oPOxdhWUeT2d4BCLOtURbdmeBtOZp3e0C7MiQAvJlZH7KJ1LhI/Jb1WA==
X-Gm-Gg: AZFdTZcRmBFOTK5iGFWus7uSpDcZZa03dLY3Eq34DTBUAdR2m6gcqfjhLXNjVMd8KmR
	b/nz1vaY9i/SnhafBCmbfDsf51hBnNDopFuNPLrTzWf2Z3OAQGt7ICpZpZLILWCw+TOialRxDmb
	hSM1RylaY1s/7ZuRaPF9dzce/qHT0FirGoY8Mm0AwPIKYUFPenH349gTOQdDmA+gVw9zWr7QwOk
	SmcqLgFz4QhdUZElw7CvUfjLAy6fW20Gu2laBhqbKEsKS+fQig9Okws4dHtsykdFpqV+RtZ0/w4
	qOOpUOmi/HMJqAQMUR2yCZNF6Z2nJzB+7pn6w9sC8+OmBEiaI2A13Icve05JjtBR5CT8V1NuqFj
	xwzVo2UgCOgEoO4pgnIJE1lKJHLGSL/6oxzZEUXrzt0D/UORkQqvAiaGtymfEuR9JRVA2Qs82NV
	IDSVupAdFme7p84Wn/OD/woK8cleB39GcOw1HKFxWwG+i2Ebim6cOXHHr0P9Z0CPYZ7R/6VFo5X
	5FahNgSBX8LE/dmnaqBs+Uqj3XePVE2YRIxWLkFAbqITQAn61dS/y/pxzW38aMjKZBfrVFJGhGv
	bpDSblFhNJhrS13mzMKlWYV3yuNm+E5hHn1tUM8ket0XrVFZNuorNxhkQ0z8+HJc3E1ULCJu6oq
	vyufnl+FW1Mbf2pYyPTNC7FBrCUS5038H7dATf1/j1s0=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr411637665e9.22.1798886351928;
        Sat, 02 Jan 2027 02:39:11 -0800 (PST)
Received: from ops ([188.209.138.183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm714815415e9.9.2027.01.02.02.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:39:11 -0800 (PST)
From: Bardia <bardia.saeidpour@gmail.com>
To: git@vger.kernel.org
Cc: ben.knoble@gmail.com,
	sandals@crustytoothpaste.net,
	oswald.buddenhagen@gmx.de,
	Bardia <bardia.saeidpour@gmail.com>
Subject: [PATCH] log: add --exclude-author and --exclude-committer
Date: Sat,  2 Jan 2027 14:08:59 +0330
Message-ID: <20270102103859.61250-1-bardia.saeidpour@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
References: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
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

One of our repos is updated by a bot (argocd-image-updater).  Out of
1424 commits, only 296 are not from the bot, so plain "git log" is
hard to use.  I always wanted to see just the human commits.

--author can only select commits, so to leave an author out, the
pattern has to do the negation itself:

    git log -P --author='^(?!.*some-bot)'

This works today, but needs PCRE and is easy to get wrong.

Until 2021, we could do this with --invert-grep:

    git log --invert-grep --author=some-bot

But 794c000267 (log: let --invert-grep only invert --grep, 2021-12-17)
changed that, and now it only inverts --grep.  So the simple way left
to do this is a new option.

Add --exclude-author=<pattern> and --exclude-committer=<pattern>.
They can be repeated, and combined with --author.  For example, in the
same repo (names changed):

    --author=@example.com                         264 commits
    --author=@example.com --exclude-author=ann    144 commits

If a commit matches both, it is left out.  A single switch to invert
--author could not do that.

The new patterns are checked first and on their own, because grep works
line by line, and a "not" would match on another line of the commit.

Most other filters already have an inverse: --grep has --invert-grep,
and --merges has --no-merges.  --author and --committer do not have
one, so add it only for these two.

Ben Knoble suggested a query language on the list, with S-expressions
like '(not (author argo))'.  I like it for bigger queries, but git log
has nothing like this in its options now, and it is different from the
current pattern.  A new option next to --author fits better here.

Signed-off-by: Bardia <bardia.saeidpour@gmail.com>
---
This is the real patch for the idea in my RFC.

Since the RFC:
 - rebased on master
 - the commit message explains the --invert-grep history and why only
   these two options are added
 - one more test, to check that a commit message that looks like an
   author line is not matched

Oswald asked for the same option in May 2025, and also for a config
variable to make it the default, and for a better --graph when commits
are filtered out.  I left both out, as they are separate topics.

 Documentation/rev-list-options.adoc    |   8 ++
 builtin/rev-list.c                     |   4 +-
 contrib/completion/git-completion.bash |   1 +
 grep.c                                 |  44 +++++++++++
 grep.h                                 |   9 +++
 revision.c                             |  30 +++++--
 t/t4202-log.sh                         | 103 +++++++++++++++++++++++++
 7 files changed, 192 insertions(+), 7 deletions(-)

diff --git a/Documentation/rev-list-options.adoc b/Documentation/rev-list-options.adoc
index a707d8e381..27111be579 100644
--- a/Documentation/rev-list-options.adoc
+++ b/Documentation/rev-list-options.adoc
@@ -52,6 +52,14 @@ endif::git-rev-list[]
 	commits whose author matches any of the _<pattern>_ are
 	chosen (similarly for multiple `--committer=<pattern>`).
 
+`--exclude-author=<pattern>`::
+`--exclude-committer=<pattern>`::
+	Omit commits with author/committer header lines that match
+	the _<pattern>_ regular expression.  When given more than
+	once, commits that match any of the patterns are omitted.
+	Takes precedence over `--author` and `--committer`, and is
+	not affected by `--invert-grep` or `--all-match`.
+
 `--grep-reflog=<pattern>`::
 	Limit the commits output to ones with reflog entries that
 	match the _<pattern>_ regular expression. With
diff --git a/builtin/rev-list.c b/builtin/rev-list.c
index bf66d2c9ae..fa8119e214 100644
--- a/builtin/rev-list.c
+++ b/builtin/rev-list.c
@@ -731,6 +731,7 @@ static void prepare_maximal_independent(struct rev_info *revs)
 	    revs->diff ||
 	    revs->grep_filter.pattern_list ||
 	    revs->grep_filter.header_list ||
+	    revs->grep_filter.exclude_header_list ||
 	    revs->verbose_header ||
 	    revs->print_parents ||
 	    revs->edge_hint ||
@@ -990,7 +991,8 @@ int cmd_rev_list(int argc,
 
 	save_commit_buffer = (revs.verbose_header ||
 			      revs.grep_filter.pattern_list ||
-			      revs.grep_filter.header_list);
+			      revs.grep_filter.header_list ||
+			      revs.grep_filter.exclude_header_list);
 	if (bisect_list)
 		revs.limited = 1;
 
diff --git a/contrib/completion/git-completion.bash b/contrib/completion/git-completion.bash
index a7f1da040a..e2f373d966 100644
--- a/contrib/completion/git-completion.bash
+++ b/contrib/completion/git-completion.bash
@@ -2309,6 +2309,7 @@ __git_log_gitk_options="
 # Options that go well for log and shortlog (not gitk)
 __git_log_shortlog_options="
 	--author= --grep= --exclude=
+	--exclude-author= --exclude-committer=
 	--all-match --invert-grep
 "
 # Options accepted by log and show
diff --git a/grep.c b/grep.c
index f9a26e30b6..c6dd9e26bc 100644
--- a/grep.c
+++ b/grep.c
@@ -120,6 +120,7 @@ void grep_init(struct grep_opt *opt, struct repository *repo)
 	opt->repo = repo;
 	opt->pattern_tail = &opt->pattern_list;
 	opt->header_tail = &opt->header_list;
+	opt->exclude_header_tail = &opt->exclude_header_list;
 }
 
 static struct grep_pat *create_grep_pat(const char *pat, size_t patlen,
@@ -184,6 +185,15 @@ void append_header_grep_pattern(struct grep_opt *opt,
 	do_append_grep_pat(&opt->header_tail, p);
 }
 
+void append_exclude_header_grep_pattern(struct grep_opt *opt,
+					enum grep_header_field field,
+					const char *pat)
+{
+	struct grep_pat *p = create_grep_pat(pat, strlen(pat), "header", 0,
+					     GREP_PATTERN_HEAD, field);
+	do_append_grep_pat(&opt->exclude_header_tail, p);
+}
+
 void append_grep_pattern(struct grep_opt *opt, const char *pat,
 			 const char *origin, int no, enum grep_pat_token t)
 {
@@ -775,6 +785,13 @@ void compile_grep_patterns(struct grep_opt *opt)
 	struct grep_expr *header_expr = prep_header_patterns(opt);
 	int extended = 0;
 
+	/*
+	 * These are not part of the pattern expression; see
+	 * grep_header_excluded().
+	 */
+	for (p = opt->exclude_header_list; p; p = p->next)
+		compile_regexp(p, opt);
+
 	for (p = opt->pattern_list; p; p = p->next) {
 		switch (p->token) {
 		case GREP_PATTERN: /* atom */
@@ -861,6 +878,7 @@ void free_grep_patterns(struct grep_opt *opt)
 {
 	free_grep_pat(opt->pattern_list);
 	free_grep_pat(opt->header_list);
+	free_grep_pat(opt->exclude_header_list);
 
 	if (opt->pattern_expression)
 		free_pattern_expr(opt->pattern_expression);
@@ -1867,6 +1885,32 @@ static void grep_source_init_buf(struct grep_source *gs,
 	gs->identifier = NULL;
 }
 
+int grep_header_excluded(struct grep_opt *opt, const char *buf,
+			 unsigned long size)
+{
+	const char *end = buf + size;
+
+	/* The headers end at the first empty line */
+	while (buf < end && *buf != '\n') {
+		const char *eol = memchr(buf, '\n', end - buf);
+		struct grep_pat *p;
+
+		if (!eol)
+			eol = end;
+		for (p = opt->exclude_header_list; p; p = p->next) {
+			regmatch_t match;
+
+			if (match_one_pattern(p, buf, eol, GREP_CONTEXT_HEAD,
+					      &match, 0))
+				return 1;
+		}
+		if (eol == end)
+			break;
+		buf = eol + 1;
+	}
+	return 0;
+}
+
 int grep_buffer(struct grep_opt *opt, const char *buf, unsigned long size)
 {
 	struct grep_source gs;
diff --git a/grep.h b/grep.h
index 13e26a9318..46d9d7cc5e 100644
--- a/grep.h
+++ b/grep.h
@@ -122,6 +122,8 @@ struct grep_opt {
 	struct grep_pat **pattern_tail;
 	struct grep_pat *header_list;
 	struct grep_pat **header_tail;
+	struct grep_pat *exclude_header_list;
+	struct grep_pat **exclude_header_tail;
 	struct grep_expr *pattern_expression;
 
 	/*
@@ -210,10 +212,17 @@ void grep_init(struct grep_opt *, struct repository *repo);
 void append_grep_pat(struct grep_opt *opt, const char *pat, size_t patlen, const char *origin, int no, enum grep_pat_token t);
 void append_grep_pattern(struct grep_opt *opt, const char *pat, const char *origin, int no, enum grep_pat_token t);
 void append_header_grep_pattern(struct grep_opt *, enum grep_header_field, const char *);
+void append_exclude_header_grep_pattern(struct grep_opt *, enum grep_header_field, const char *);
 void compile_grep_patterns(struct grep_opt *opt);
 void free_grep_patterns(struct grep_opt *opt);
 int grep_buffer(struct grep_opt *opt, const char *buf, unsigned long size);
 
+/*
+ * Return 1 if a header line of the commit object in "buf" matches any
+ * of the patterns in "exclude_header_list", 0 otherwise.
+ */
+int grep_header_excluded(struct grep_opt *opt, const char *buf, unsigned long size);
+
 /* The field parameter is only used to filter header patterns
  * (where appropriate). If filtering isn't desirable
  * GREP_HEADER_FIELD_MAX should be supplied.
diff --git a/revision.c b/revision.c
index 7b64197155..30cd10d91a 100644
--- a/revision.c
+++ b/revision.c
@@ -2281,6 +2281,11 @@ static void add_header_grep(struct rev_info *revs, enum grep_header_field field,
 	append_header_grep_pattern(&revs->grep_filter, field, pattern);
 }
 
+static void add_exclude_header_grep(struct rev_info *revs, enum grep_header_field field, const char *pattern)
+{
+	append_exclude_header_grep_pattern(&revs->grep_filter, field, pattern);
+}
+
 static void add_message_grep(struct rev_info *revs, const char *pattern)
 {
 	add_grep(revs, pattern, GREP_PATTERN_BODY);
@@ -2715,6 +2720,12 @@ static int handle_revision_opt(struct rev_info *revs, int argc, const char **arg
 	} else if ((argcount = parse_long_opt("committer", argv, &optarg))) {
 		add_header_grep(revs, GREP_HEADER_COMMITTER, optarg);
 		return argcount;
+	} else if ((argcount = parse_long_opt("exclude-author", argv, &optarg))) {
+		add_exclude_header_grep(revs, GREP_HEADER_AUTHOR, optarg);
+		return argcount;
+	} else if ((argcount = parse_long_opt("exclude-committer", argv, &optarg))) {
+		add_exclude_header_grep(revs, GREP_HEADER_COMMITTER, optarg);
+		return argcount;
 	} else if ((argcount = parse_long_opt("grep-reflog", argv, &optarg))) {
 		add_header_grep(revs, GREP_HEADER_REFLOG, optarg);
 		return argcount;
@@ -4142,9 +4153,12 @@ static int commit_match(struct commit *commit, struct rev_info *opt)
 	int retval;
 	const char *encoding;
 	const char *message;
+	char *text;
+	size_t len;
 	struct strbuf buf = STRBUF_INIT;
 
-	if (!opt->grep_filter.pattern_list && !opt->grep_filter.header_list)
+	if (!opt->grep_filter.pattern_list && !opt->grep_filter.header_list &&
+	    !opt->grep_filter.exclude_header_list)
 		return 1;
 
 	/* Prepend "fake" headers as needed */
@@ -4168,7 +4182,8 @@ static int commit_match(struct commit *commit, struct rev_info *opt)
 	if (buf.len)
 		strbuf_addstr(&buf, message);
 
-	if (opt->grep_filter.header_list && opt->mailmap) {
+	if ((opt->grep_filter.header_list ||
+	     opt->grep_filter.exclude_header_list) && opt->mailmap) {
 		const char *commit_headers[] = { "author ", "committer ", NULL };
 
 		if (!buf.len)
@@ -4192,11 +4207,14 @@ static int commit_match(struct commit *commit, struct rev_info *opt)
 	 * grep_buffer may modify it for speed, it will restore any
 	 * changes before returning.
 	 */
-	if (buf.len)
-		retval = grep_buffer(&opt->grep_filter, buf.buf, buf.len);
+	text = buf.len ? buf.buf : (char *)message;
+	len = buf.len ? buf.len : strlen(message);
+	if (grep_header_excluded(&opt->grep_filter, text, len))
+		retval = 0;
+	else if (opt->grep_filter.pattern_list || opt->grep_filter.header_list)
+		retval = grep_buffer(&opt->grep_filter, text, len);
 	else
-		retval = grep_buffer(&opt->grep_filter,
-				     (char *)message, strlen(message));
+		retval = 1;
 	strbuf_release(&buf);
 	repo_unuse_commit_buffer(the_repository, commit, message);
 	return retval;
diff --git a/t/t4202-log.sh b/t/t4202-log.sh
index 06552a6271..86af88f20f 100755
--- a/t/t4202-log.sh
+++ b/t/t4202-log.sh
@@ -2452,4 +2452,107 @@ test_expect_success 'log --invert-grep --grep --author' '
 	test_cmp expect actual
 '
 
+test_expect_success 'set up commits by bots' '
+	git checkout --orphan bots &&
+	test_commit --author "Ann <ann@example.com>" ann_1 &&
+	test_commit --author "CI <ci-bot@example.com>" ci_1 &&
+	test_commit --author "dep[bot] <dep@example.org>" dep_1 &&
+	test_commit --author "Ann <ann@example.com>" ann_2 &&
+	test_commit --author "Bob <bob@example.org>" bob_1
+'
+
+test_exclude () {
+	printf "%s\n" $1 >expect &&
+	shift &&
+	git log --format=%s "$@" >actual &&
+	test_cmp expect actual
+}
+
+test_expect_success 'log --exclude-author' '
+	test_exclude "bob_1 ann_2 dep_1 ann_1" --exclude-author=ci-bot &&
+	test_exclude "bob_1 ann_2 dep_1 ann_1" --exclude-author ci-bot
+'
+
+test_expect_success 'log --exclude-author that matches nothing' '
+	test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" --exclude-author=nobody
+'
+
+test_expect_success 'log --exclude-author ignores timestamp and other headers' '
+	test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" \
+		--exclude-author="[+-][0-9]*$" &&
+	test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" \
+		--exclude-author="$GIT_COMMITTER_EMAIL"
+'
+
+test_expect_success 'log --exclude-author does not look at the message' '
+	test_when_finished "git checkout bots" &&
+	git checkout -b bots-message &&
+	test_commit --author "Ann <ann@example.com>" "author CI" msg msg msg_1 &&
+	git log -1 --format=%s --exclude-author=CI >actual &&
+	echo "author CI" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success 'log with multiple --exclude-author' '
+	test_exclude "bob_1 ann_2 ann_1" \
+		--exclude-author=ci-bot --exclude-author="dep\[bot\]"
+'
+
+test_expect_success 'log --exclude-author with --author' '
+	test_exclude "ann_2 ann_1" \
+		--author=@example.com --exclude-author=ci-bot
+'
+
+test_expect_success 'log --exclude-author honors -F, -E and -i' '
+	test_exclude "bob_1 ann_2 ci_1 ann_1" -F --exclude-author="dep[bot]" &&
+	test_exclude "ann_2 dep_1 ann_1" -E --exclude-author="^(CI|Bob) " &&
+	test_exclude "bob_1 ann_2 dep_1 ann_1" --exclude-author=CI-BOT -i
+'
+
+test_expect_success PCRE 'log --exclude-author honors -P' '
+	test_exclude "ci_1" -P --exclude-author="^(?!CI)"
+'
+
+test_expect_success 'log --exclude-author with --grep and --invert-grep' '
+	test_exclude "bob_1 dep_1 ann_1" --exclude-author=ci-bot --grep=_1 &&
+	test_exclude "ann_2" --exclude-author=ci-bot --grep=_1 --invert-grep &&
+	test_exclude "ann_1" --exclude-author=ci-bot \
+		--all-match --grep=ann --grep=_1
+'
+
+test_expect_success 'log --exclude-author uses the mailmap' '
+	test_when_finished "rm -f bot.map" &&
+	echo "Robot <robot@example.com> <ci-bot@example.com>" >bot.map &&
+	test_config mailmap.file bot.map &&
+	test_exclude "bob_1 ann_2 dep_1 ann_1" --mailmap --exclude-author=robot &&
+	test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" \
+		--no-mailmap --exclude-author=robot
+'
+
+test_expect_success 'log --exclude-committer' '
+	test_when_finished "git checkout bots" &&
+	git checkout -b bots-committer &&
+	test_env GIT_COMMITTER_NAME=Robot test_commit robot_1 &&
+	test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" --exclude-committer=Robot
+'
+
+test_expect_success 'log --exclude-author with --walk-reflogs' '
+	git log -g --format=%s --exclude-author=ci-bot bots >actual &&
+	test_grep ann_1 actual &&
+	test_grep ! ci_1 actual
+'
+
+test_expect_success 'rev-list and shortlog --exclude-author' '
+	echo 4 >expect &&
+	git rev-list --count --exclude-author=ci-bot bots >actual &&
+	test_cmp expect actual &&
+
+	git rev-list --maximal-only --exclude-author=Bob bots >actual &&
+	test_must_be_empty actual &&
+
+	git shortlog -s --exclude-author=ci-bot bots >actual &&
+	test_grep Ann actual &&
+	test_grep ! CI actual
+'
+
 test_done

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.53.0

