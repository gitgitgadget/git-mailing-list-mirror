Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798709130;
	b=HT8nurc/HNciZ2SylayO0RjLxkMYRkcoWOcbV8IBTZO5FCzFjmCvpAc5O+8Tp9Q8NCw4
	 3VJ7O32/5rkuXLkr11bRLhoNN665wu1zUk05Pydb1E3vo59mcd4x3jGDOPDHWh1PNnqQO
	 ZrtoM97aEAuzSsZZ5iDvddPdnfaavR6hMGo9/BiaonitRR88mDd/vuIxlmdBeZrPYI6gi
	 mC00m4G6HkT7CKbcx8Zrqcy9SNWZatHRwEIv2r1GqcobI1l1qtF8a1O+PV3FlTnmVHD1t
	 l4j3gMS0L9SbCqrR4GmycwxJ89U95bNQV/I32YzsfDGw2rzTAGXW1yvbBuU4AIC4N1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=zXUerF6okb1VqG7ux7HIZXQ6duYAwnQTAdZLiH5WKvo=;
	b=jbTldQ5cKQxJSsy4iEvZlHVFjM8CAC4ln5viuq0pR45S7iX2Zx+izjZ/Z+Dg+mFycI8c
	 CbuqTVgbLv7eWn0nKB7AooW5MQskumnjEiI82F1EplAUPPeX6ck5i4LwQqLJVMjuLotsK
	 K7IAt9AP7xWFlhSXjv9yKjfBHES5DBB/7JSUN9eJ9kkUQvA11C+bi4Bz9wcs9jfPgturp
	 g9uJCDOuG5cCwG7u4605OkyWfsmxD8hzWmwpClIkcpgyJXwMZkp2H9A4D2oxQDccqTCpn
	 wxtjTVLjQxxNJ6rM2+Kg/DrQ5F3t6JOnj3TiwdyUgXIBG82D9ibdVYNOPy8lmt7aTnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puYcznzD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B01606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 09:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puYcznzD
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68283cc03dfso1374498d50.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 01:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798709129; cv=none;
        d=google.com; s=arc-20260327;
        b=dny/jqxAMgl8ydXRZSQz9QqMXmnRj94jYJpSAjvr9opyqh5AETQTJpL324HTUZnfUl
         eGn6NjBrQm6XH4IvoOrSNlN526tgJdP0zBTDXPvy5a1BjSxIlbYBJ2m6owjrQRnGj3TX
         SifgiuXG3TazM6b6NErUIPQjR3+PcAfAAXs26WoeyT0Kf/Wtksq6CGHbcCh/Kac22vra
         J7wC3KfYnd64mOSGyLn164Y8yLWjsqlH1KKrS2DJyYejlS71HoFHIcVTUMidxaGsgNRp
         gFao0ZmrM0fpfx2JDLUS/oLrwSHhJda00eLVkM2a8rfX4Xtpnfoww5hnvBhBTMc6RdAX
         fKBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zXUerF6okb1VqG7ux7HIZXQ6duYAwnQTAdZLiH5WKvo=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=lTFuaOWgYTWvam24OqA4RaW4D991o1gFiZCwhUJaWrk+hCbyp3r33A0nu00jiOhhJk
         +hkkUCGVLoHr1PDcNWijmIYPS/vHMyl5fyjDcaCYNpFz3Y2OafgYhK1VqOYmh2Vo7wNd
         Glnr80c3mcNeLgh5Ox25qCg3S+OwAIxP5aywg6gOUYlQcerFhFf4nIazOG/0rj4aWY8D
         t0N4uJ7vqYHtCeUdoWW+Od4ISu7j32IvXJOJomdv0hOJtJAcmw4lW0dMv0+s/OJ2wZVP
         nKNbatGdWGQOYPsBHX0Kcol9+9jmVsaCySQXuwE1tPXbY38/cMg+pUxisx6dyGYnvn/e
         bCeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709129; x=1799313929; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zXUerF6okb1VqG7ux7HIZXQ6duYAwnQTAdZLiH5WKvo=;
        b=puYcznzDt4UaiejgaRwU+iOyGoxRhqTH3be4E4nUtrD/cijdrLhJdT5WW6yclHKGkn
         08a2tRZt0ELI0oHaphkUYjwakAzjYZNPyI98F16uqqsuk/Qrla62mHvcaa1Buymtpx1w
         c8qSIvDqJNjraB14DYRk97xgGQIEDGgB+8/bd6W5WC3G7csI1lPGVu+XaaquQc9Y/Xhk
         LKH5JwYuxWIXk82noLQXJky1ApS+oXr5Y1PWB+fH0sjkvJZ7pM5D0hjCVF+Tr6xRmv23
         6u6oF3ODGUAzw6fGBoOwzWxwMSlXg5aEsqDNOzqFj8lWbnTmwOrW2ll8gOQd0IIX85RL
         PiZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709129; x=1799313929;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXUerF6okb1VqG7ux7HIZXQ6duYAwnQTAdZLiH5WKvo=;
        b=zPmdhwLYWciMfsOPLEljm4OMUNZfAasw7Eo5VV9zDbuUHXd8QAQ7/PKWLOm2JNjsl2
         NL/2RxdE/9J6sq7oFIadjNQ6+q35xThkkkbTEzB+XaV0VEEAn5EKV+SIxFdb3G4wVeyY
         9C97ie6n/qqEEP5xUhzw5i5xJ2L87KjcFDEWiwF/ThvNWvTPZNWgQdDZGRFc16fLOC5F
         7y3Q4FMw7wVITSs3NKDSPIo5fu1svy3BJQVU2GtVcrBr04hOA9OyeE030fUyXsjvt05v
         zdEjnLNVXPJzRFG9WyDp1gDmWhjFL4hNVbkhwtQA7lBA4MRGKfUsq+swlFE5RQ6OPuOK
         VkDg==
X-Gm-Message-State: AB4q+uE6NADGygvWrjK4Eyll+RKchMRbSD9RaNTh3Wqig3uxmKRQHLAM
	TG9eWmnm7aqYSWvKe2j+t48Ye+1exgGL/lL0jvikUxsmzqMr69/emCSVH+ndXvW/31jlgJftqW+
	RUcpSsc7gJzJ3kEqOIRIQPbqHe4SJHIeIwFrnW03lbQ==
X-Gm-Gg: AZFdTZeMGyKfstoDEuPTBlWX1xnQM6Gow9B0WLzYDXYW75cPUUJDSViDbF/NZdPDIpt
	Rroch16gIDKz7v3ihdtT38FXI/AOBsxZ7y/Y3VuJmQM+29cwk6seW8NPBASqGFp5VQwe3TKeO77
	+l5GgXdYUd+Ih758AnS+CWrJhvZp9nx588cA/zhDiQm2CjNF5YgeiIy7QKwW4MdKDf1Oj+UKP9C
	j+ciXqEGri52GYf77ySHrOXFrpJIOsD/8xhkAAtfbY8ukWVj6uXlI4t0f4jNN0KPVmih7tFVVyF
	C8MP2BS3l0jxRtBKTRmIT/w4O/Wyc6/JcRp3qavEe/7Sr7axBF5ZlkXMtLdy3/6sM/d2Y0ZZXrG
	833k3QoMSlMwp7Tfq7+cws1l06fS/W79A3wzm3rRpOI9WBnNHMmUI4a959G76SAug4oqrwWFS8U
	k3BfKSyBSJLVSRt7A+iADydMliBuRLv5CMiF0H2B0l4h4TM00uDwo=
X-Received: by 2002:a05:690e:484b:b0:67c:27ad:5554 with SMTP id
 956f58d0204a3-6820ebc785amr4897594d50.100.1798709128749; Thu, 31 Dec 2026
 01:25:28 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: brsp _editor <bardia.saeidpour@gmail.com>
Date: Thu, 31 Dec 2026 12:55:17 +0330
X-Gm-Features: Aa3M54pxzOUqekYnzohrMeQhG0N_EAY5zmYm2ZbJBZJQMGwsyZoNODENR9NMHDk
Message-ID: <CANtAg0DBv3dR4XkPZ00eEKL84kBxhDHUHrL2povWbdPHX9EZ-w@mail.gmail.com>
Subject: [RFC] git log: an option to exclude commits by author?
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Have you ever run into this? One of our repos is updated by a bot
(argocd-image-updater). Out of 1424 commits, only 296 are not from
the bot, so plain "git log" is hard to use. I always wanted to see my
own commits or even just the human commits , this idea came to me when
i saw the git log showing just the argocd commits which was hard to
sort .

This works today, but needs PCRE and is easy to get wrong:

    git log -P --author='^(?!.*argocd-image-updater)'

I would like to suggest:

    git log --exclude-author=argocd-image-updater

It can be repeated, and combined with --author.

Would you accept a patch for this, or is there a better way?

The log and diff of a local prototype are below. It is only to show
the idea, not for merging.

Thanks,
Bardia

$ git log -1 --stat

commit 3363e51fbe574a9e8c0eaacd884c277d086bb684
Author: bardia <bardia.saeidpour@gmail.com>
Date:   Thu Dec 31 12:49:53 2026 +0330

    log: add --exclude-author and --exclude-committer

    In repos where bots commit often, "git log" is mostly bot commits.
    --author can only select commits. Leaving an author out needs a
    negative lookahead, which only works when Git is built with PCRE.

    Add --exclude-author=<pattern> and --exclude-committer=<pattern>.
    They can be repeated, and they win over --author and --committer
    when both match.

 Documentation/rev-list-options.adoc    |  8 +++
 builtin/rev-list.c                     |  4 +-
 contrib/completion/git-completion.bash |  1 +
 grep.c                                 | 43 ++++++++++++++++
 grep.h                                 |  9 ++++
 revision.c                             | 30 +++++++++---
 t/t4202-log.sh                         | 90 ++++++++++++++++++++++++++++++++++
 7 files changed, 178 insertions(+), 7 deletions(-)

$ git diff HEAD~1

diff --git a/Documentation/rev-list-options.adoc
b/Documentation/rev-list-options.adoc
index a707d8e..253894c 100644
--- a/Documentation/rev-list-options.adoc
+++ b/Documentation/rev-list-options.adoc
@@ -52,6 +52,14 @@ endif::git-rev-list[]
  commits whose author matches any of the _<pattern>_ are
  chosen (similarly for multiple `--committer=<pattern>`).

+`--exclude-author=<pattern>`::
+`--exclude-committer=<pattern>`::
+ Omit commits with author/committer header lines that match
+ the _<pattern>_ regular expression. When given more than
+ once, commits that match any of the patterns are omitted.
+ Takes precedence over `--author` and `--committer`, and is
+ not affected by `--invert-grep` or `--all-match`.
+
 `--grep-reflog=<pattern>`::
  Limit the commits output to ones with reflog entries that
  match the _<pattern>_ regular expression. With
diff --git a/builtin/rev-list.c b/builtin/rev-list.c
index bf66d2c..fa8119e 100644
--- a/builtin/rev-list.c
+++ b/builtin/rev-list.c
@@ -731,6 +731,7 @@ static void prepare_maximal_independent(struct
rev_info *revs)
     revs->diff ||
     revs->grep_filter.pattern_list ||
     revs->grep_filter.header_list ||
+    revs->grep_filter.exclude_header_list ||
     revs->verbose_header ||
     revs->print_parents ||
     revs->edge_hint ||
@@ -990,7 +991,8 @@ int cmd_rev_list(int argc,

  save_commit_buffer = (revs.verbose_header ||
       revs.grep_filter.pattern_list ||
-      revs.grep_filter.header_list);
+      revs.grep_filter.header_list ||
+      revs.grep_filter.exclude_header_list);
  if (bisect_list)
  revs.limited = 1;

diff --git a/contrib/completion/git-completion.bash
b/contrib/completion/git-completion.bash
index a7f1da0..e2f373d 100644
--- a/contrib/completion/git-completion.bash
+++ b/contrib/completion/git-completion.bash
@@ -2309,6 +2309,7 @@ __git_log_gitk_options="
 # Options that go well for log and shortlog (not gitk)
 __git_log_shortlog_options="
  --author= --grep= --exclude=
+ --exclude-author= --exclude-committer=
  --all-match --invert-grep
 "
 # Options accepted by log and show
diff --git a/grep.c b/grep.c
index f9a26e3..ca455f9 100644
--- a/grep.c
+++ b/grep.c
@@ -120,6 +120,7 @@ void grep_init(struct grep_opt *opt, struct
repository *repo)
  opt->repo = repo;
  opt->pattern_tail = &opt->pattern_list;
  opt->header_tail = &opt->header_list;
+ opt->exclude_header_tail = &opt->exclude_header_list;
 }

 static struct grep_pat *create_grep_pat(const char *pat, size_t patlen,
@@ -184,6 +185,15 @@ void append_header_grep_pattern(struct grep_opt *opt,
  do_append_grep_pat(&opt->header_tail, p);
 }

+void append_exclude_header_grep_pattern(struct grep_opt *opt,
+ enum grep_header_field field,
+ const char *pat)
+{
+ struct grep_pat *p = create_grep_pat(pat, strlen(pat), "header", 0,
+     GREP_PATTERN_HEAD, field);
+ do_append_grep_pat(&opt->exclude_header_tail, p);
+}
+
 void append_grep_pattern(struct grep_opt *opt, const char *pat,
  const char *origin, int no, enum grep_pat_token t)
 {
@@ -775,6 +785,13 @@ void compile_grep_patterns(struct grep_opt *opt)
  struct grep_expr *header_expr = prep_header_patterns(opt);
  int extended = 0;

+ /*
+ * These are not part of the pattern expression; see
+ * grep_header_excluded().
+ */
+ for (p = opt->exclude_header_list; p; p = p->next)
+ compile_regexp(p, opt);
+
  for (p = opt->pattern_list; p; p = p->next) {
  switch (p->token) {
  case GREP_PATTERN: /* atom */
@@ -861,6 +878,7 @@ void free_grep_patterns(struct grep_opt *opt)
 {
  free_grep_pat(opt->pattern_list);
  free_grep_pat(opt->header_list);
+ free_grep_pat(opt->exclude_header_list);

  if (opt->pattern_expression)
  free_pattern_expr(opt->pattern_expression);
@@ -1867,6 +1885,31 @@ static void grep_source_init_buf(struct grep_source *gs,
  gs->identifier = NULL;
 }

+int grep_header_excluded(struct grep_opt *opt, const char *buf,
unsigned long size)
+{
+ const char *end = buf + size;
+
+ /* The headers end at the first empty line */
+ while (buf < end && *buf != '\n') {
+ const char *eol = memchr(buf, '\n', end - buf);
+ struct grep_pat *p;
+
+ if (!eol)
+ eol = end;
+ for (p = opt->exclude_header_list; p; p = p->next) {
+ regmatch_t match;
+
+ if (match_one_pattern(p, buf, eol, GREP_CONTEXT_HEAD,
+      &match, 0))
+ return 1;
+ }
+ if (eol == end)
+ break;
+ buf = eol + 1;
+ }
+ return 0;
+}
+
 int grep_buffer(struct grep_opt *opt, const char *buf, unsigned long size)
 {
  struct grep_source gs;
diff --git a/grep.h b/grep.h
index 13e26a9..46d9d7c 100644
--- a/grep.h
+++ b/grep.h
@@ -122,6 +122,8 @@ struct grep_opt {
  struct grep_pat **pattern_tail;
  struct grep_pat *header_list;
  struct grep_pat **header_tail;
+ struct grep_pat *exclude_header_list;
+ struct grep_pat **exclude_header_tail;
  struct grep_expr *pattern_expression;

  /*
@@ -210,10 +212,17 @@ void grep_init(struct grep_opt *, struct
repository *repo);
 void append_grep_pat(struct grep_opt *opt, const char *pat, size_t
patlen, const char *origin, int no, enum grep_pat_token t);
 void append_grep_pattern(struct grep_opt *opt, const char *pat, const
char *origin, int no, enum grep_pat_token t);
 void append_header_grep_pattern(struct grep_opt *, enum
grep_header_field, const char *);
+void append_exclude_header_grep_pattern(struct grep_opt *, enum
grep_header_field, const char *);
 void compile_grep_patterns(struct grep_opt *opt);
 void free_grep_patterns(struct grep_opt *opt);
 int grep_buffer(struct grep_opt *opt, const char *buf, unsigned long size);

+/*
+ * Return 1 if a header line of the commit object in "buf" matches any
+ * of the patterns in "exclude_header_list", 0 otherwise.
+ */
+int grep_header_excluded(struct grep_opt *opt, const char *buf,
unsigned long size);
+
 /* The field parameter is only used to filter header patterns
  * (where appropriate). If filtering isn't desirable
  * GREP_HEADER_FIELD_MAX should be supplied.
diff --git a/revision.c b/revision.c
index 7b64197..30cd10d 100644
--- a/revision.c
+++ b/revision.c
@@ -2281,6 +2281,11 @@ static void add_header_grep(struct rev_info
*revs, enum grep_header_field field,
  append_header_grep_pattern(&revs->grep_filter, field, pattern);
 }

+static void add_exclude_header_grep(struct rev_info *revs, enum
grep_header_field field, const char *pattern)
+{
+ append_exclude_header_grep_pattern(&revs->grep_filter, field, pattern);
+}
+
 static void add_message_grep(struct rev_info *revs, const char *pattern)
 {
  add_grep(revs, pattern, GREP_PATTERN_BODY);
@@ -2715,6 +2720,12 @@ static int handle_revision_opt(struct rev_info
*revs, int argc, const char **arg
  } else if ((argcount = parse_long_opt("committer", argv, &optarg))) {
  add_header_grep(revs, GREP_HEADER_COMMITTER, optarg);
  return argcount;
+ } else if ((argcount = parse_long_opt("exclude-author", argv, &optarg))) {
+ add_exclude_header_grep(revs, GREP_HEADER_AUTHOR, optarg);
+ return argcount;
+ } else if ((argcount = parse_long_opt("exclude-committer", argv, &optarg))) {
+ add_exclude_header_grep(revs, GREP_HEADER_COMMITTER, optarg);
+ return argcount;
  } else if ((argcount = parse_long_opt("grep-reflog", argv, &optarg))) {
  add_header_grep(revs, GREP_HEADER_REFLOG, optarg);
  return argcount;
@@ -4142,9 +4153,12 @@ static int commit_match(struct commit *commit,
struct rev_info *opt)
  int retval;
  const char *encoding;
  const char *message;
+ char *text;
+ size_t len;
  struct strbuf buf = STRBUF_INIT;

- if (!opt->grep_filter.pattern_list && !opt->grep_filter.header_list)
+ if (!opt->grep_filter.pattern_list && !opt->grep_filter.header_list &&
+    !opt->grep_filter.exclude_header_list)
  return 1;

  /* Prepend "fake" headers as needed */
@@ -4168,7 +4182,8 @@ static int commit_match(struct commit *commit,
struct rev_info *opt)
  if (buf.len)
  strbuf_addstr(&buf, message);

- if (opt->grep_filter.header_list && opt->mailmap) {
+ if ((opt->grep_filter.header_list ||
+     opt->grep_filter.exclude_header_list) && opt->mailmap) {
  const char *commit_headers[] = { "author ", "committer ", NULL };

  if (!buf.len)
@@ -4192,11 +4207,14 @@ static int commit_match(struct commit *commit,
struct rev_info *opt)
  * grep_buffer may modify it for speed, it will restore any
  * changes before returning.
  */
- if (buf.len)
- retval = grep_buffer(&opt->grep_filter, buf.buf, buf.len);
+ text = buf.len ? buf.buf : (char *)message;
+ len = buf.len ? buf.len : strlen(message);
+ if (grep_header_excluded(&opt->grep_filter, text, len))
+ retval = 0;
+ else if (opt->grep_filter.pattern_list || opt->grep_filter.header_list)
+ retval = grep_buffer(&opt->grep_filter, text, len);
  else
- retval = grep_buffer(&opt->grep_filter,
-     (char *)message, strlen(message));
+ retval = 1;
  strbuf_release(&buf);
  repo_unuse_commit_buffer(the_repository, commit, message);
  return retval;
diff --git a/t/t4202-log.sh b/t/t4202-log.sh
index 06552a6..bfe06e9 100755
--- a/t/t4202-log.sh
+++ b/t/t4202-log.sh
@@ -2452,4 +2452,94 @@ test_expect_success 'log --invert-grep --grep --author' '
  test_cmp expect actual
 '

+test_expect_success 'set up commits by bots' '
+ git checkout --orphan bots &&
+ test_commit --author "Ann <ann@example.com>" ann_1 &&
+ test_commit --author "CI <ci-bot@example.com>" ci_1 &&
+ test_commit --author "dep[bot] <dep@example.org>" dep_1 &&
+ test_commit --author "Ann <ann@example.com>" ann_2 &&
+ test_commit --author "Bob <bob@example.org>" bob_1
+'
+
+test_exclude () {
+ printf "%s\n" $1 >expect &&
+ shift &&
+ git log --format=%s "$@" >actual &&
+ test_cmp expect actual
+}
+
+test_expect_success 'log --exclude-author' '
+ test_exclude "bob_1 ann_2 dep_1 ann_1" --exclude-author=ci-bot &&
+ test_exclude "bob_1 ann_2 dep_1 ann_1" --exclude-author ci-bot
+'
+
+test_expect_success 'log --exclude-author that matches nothing' '
+ test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" --exclude-author=nobody
+'
+
+test_expect_success 'log --exclude-author ignores the timestamp and
other headers' '
+ test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" --exclude-author="[+-][0-9]*$" &&
+ test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1"
--exclude-author="$GIT_COMMITTER_EMAIL"
+'
+
+test_expect_success 'log with multiple --exclude-author' '
+ test_exclude "bob_1 ann_2 ann_1" \
+ --exclude-author=ci-bot --exclude-author="dep\[bot\]"
+'
+
+test_expect_success 'log --exclude-author with --author' '
+ test_exclude "ann_2 ann_1" \
+ --author=@example.com --exclude-author=ci-bot
+'
+
+test_expect_success 'log --exclude-author honors -F, -E and -i' '
+ test_exclude "bob_1 ann_2 ci_1 ann_1" -F --exclude-author="dep[bot]" &&
+ test_exclude "ann_2 dep_1 ann_1" -E --exclude-author="^(CI|Bob) " &&
+ test_exclude "bob_1 ann_2 dep_1 ann_1" --exclude-author=CI-BOT -i
+'
+
+test_expect_success PCRE 'log --exclude-author honors -P' '
+ test_exclude "ci_1" -P --exclude-author="^(?!CI)"
+'
+
+test_expect_success 'log --exclude-author with --grep and --invert-grep' '
+ test_exclude "bob_1 dep_1 ann_1" --exclude-author=ci-bot --grep=_1 &&
+ test_exclude "ann_2" --exclude-author=ci-bot --grep=_1 --invert-grep &&
+ test_exclude "ann_1" --exclude-author=ci-bot \
+ --all-match --grep=ann --grep=_1
+'
+
+test_expect_success 'log --exclude-author uses the mailmap' '
+ test_when_finished "rm -f bot.map" &&
+ echo "Robot <robot@example.com> <ci-bot@example.com>" >bot.map &&
+ test_config mailmap.file bot.map &&
+ test_exclude "bob_1 ann_2 dep_1 ann_1" --mailmap --exclude-author=robot &&
+ test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" \
+ --no-mailmap --exclude-author=robot
+'
+
+test_expect_success 'log --exclude-committer' '
+ test_when_finished "git checkout bots" &&
+ git checkout -b bots-committer &&
+ test_env GIT_COMMITTER_NAME=Robot test_commit robot_1 &&
+ test_exclude "bob_1 ann_2 dep_1 ci_1 ann_1" --exclude-committer=Robot
+'
+
+test_expect_success 'log --exclude-author with --walk-reflogs' '
+ git log -g --format=%s --exclude-author=ci-bot bots >actual &&
+ test_grep ann_1 actual &&
+ test_grep ! ci_1 actual
+'
+
+test_expect_success 'rev-list and shortlog --exclude-author' '
+ echo 4 >expect &&
+ git rev-list --count --exclude-author=ci-bot bots >actual &&
+ test_cmp expect actual &&
+ git rev-list --maximal-only --exclude-author=Bob bots >actual &&
+ test_must_be_empty actual &&
+ git shortlog -s --exclude-author=ci-bot bots >actual &&
+ test_grep Ann actual &&
+ test_grep ! CI actual
+'
+
 test_done
