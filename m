Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913590;
	b=X7qECK+9W9Y9vppZoVaRqo1GY3bggLiy0yrVT3Ya8DqUpGmlnic4rSkOcTd45AEmfbeD
	 lcOUmtScMA3KG6EF21lvV/75Q/rD+jMwaA+WmHHXSAARKmhoHdhdW80nmMvWeKVe7gWq5
	 5/vUzFUuf+wEZ4VIHg/4DKK6S/RJrNYifmN0vmygCkRgr3FNTnM2uTbF29MFum/moXJBG
	 Ntp0ivPeudSbtWfRjFipuMFCz3gWh7D/IDDsCqMfEtrUDecDddUltbFuTA983aOcGVStv
	 gkrlvxvef+h+QxFsPLbZwC1wfKJcJI+x4QNvl/7bK+lzeX7Wq/PNLIzJno37YfYXHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n7kV+kCg5Sdw3cc5H99+to6dvB5iqZePPce+HASg9co=;
	b=pgs/4VTbUvQ2MJsTyHmbZOFSlDTl/GDVd85/kqkwK7bzoOmDMTfnX9odn3w1i4FBF7So
	 j0Fu68Ow72hphCIfRXLnkvCGUXYXkNDrWchq/ddSQKVbcTgzmOXpCkIGus6xARtG5jfJL
	 +jFnf+thEtmj21pizqyiGve4gyIwd3ZvSAcj/ksF516SdhrwbvI1aFl7I0HOi1jXzPtIt
	 fRcQMdBjt0OJL6THvaSuGZO42eAeQnvxqOL2kF7UbTmjv8P01cYLzAeARuDn6TqBL4efn
	 kuQVlBCZfP6YCHx2bGd0ggTeH/SlDypclpaIlXZw7bETFz0iGDMwyqiP3ZBiRebPhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKf1YlF8;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AA0606A32E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AA0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKf1YlF8
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so3505790eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913589; x=1797518389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7kV+kCg5Sdw3cc5H99+to6dvB5iqZePPce+HASg9co=;
        b=NKf1YlF8CsPFffN4l6rVOiwTk14rDfH8xsZ4VTkCdD+4xsrIUbmn7IUzAC6S6AKYX2
         WtK5adsKtxSrOY4ebLJHOO2C9SwKGSBhoJXE6uluj/UB2qCZlSiMdrhF+ouAF5qQwpDO
         PwSCvUx0Bvx/4xwBqWcphnol9rXfUzQNem40HHmfCXO/5A3SUljnbPFhZ5AqE6ysZlKR
         UDRomyJql2I5ppIcZq+/wmAxN7PqkKLfzSQaBNN3tG4Vkyjo1D/lrA3zNOBeAxBwgaLc
         hV5LtDI9QR1kMDgx3u2bFw7jUOgj4jUjDM3/Po/mrZZfQRO/JcGYyvl3TSi14f2hfgLS
         osSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913589; x=1797518389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7kV+kCg5Sdw3cc5H99+to6dvB5iqZePPce+HASg9co=;
        b=g1Mnq25zGei1BFe3hYJnMBYD42aaJPv4PkAMNc+oGeK3I7NeDNYZPcUBaPKJ+0e6Oy
         klFX12+h9NzhYH4itjUNgXriBke1kRTk/CiuseOeNsh3EBq+G0e6ROSjCf8PFG4E/ufL
         wUIeb3JFZg11NEgwHOujFnKbVR73O2/LLCUL4PhC86JRay56lfMEW/fiL0dfhGJ8EgLc
         batxULelJpsLQRb6AhvMrA6aOalRfxVQG7Tr9b1aARsDJhQXDAXfeSWya3PU5vl0NFmd
         VBrfchORCp+0OgJWunLH1vYrKCm/DlMKMwuPDH10rfYk8JU0PkjwcyNviuNOc+MlE1E5
         4kzg==
X-Gm-Message-State: APuU4Z+lJ5xuTujB8TZdyT30nkT1rKHgf/ihG39+QBFgr9A9g8WHCNEd
	cwwGwgbt+sobGcWzDHDIiCVN7QSUhG7CqbG/h48J3vFANZaJUCvoX2mZ0kfAIDye
X-Gm-Gg: AZFdTZeKFn2NairL2wOAZEyT3aJzfdk6PB7zUekG70mT44PAExJA6wMaDC3bUFZRYN2
	Xlr9J8KpKp+XxEI9dN2+TbTO/9e2Jouyt/xBiZbSkSuZDgfFyf9pPPocV8AEGJ+sVwALP1UIoP8
	hrM/nGnUpDYlTSSd2hnPdGCbpqgPIF6s3o6uJHZDtj0crUgwO/sdg2Le3VPDhH8fokQamMbpMaN
	wyAC2OuIKXz5VZQzJSUU3uYYNgs8zetZK9sM92lu7XaAiPykmO26G9KuLFOpI8/dgG0hzZ0IIzb
	Rk+9gXEi8qpIa1y5I8OvHzywuT3YP13PF7W4AZuEQR8fd6yJ5aasfbIWdCx84MniZAbMqEZX+To
	PG/jSjxB5nA1bXx3Kc+wII1BL1tPvHUQt1J22mF+rnjy1dWieTZMYM5NsUHE9+PuBRXd/L0IfsS
	Xz6fTNZBAlR3Duz0Z62cmyvLJdqeQrTXSi9WS4KKuTug2NqyvfWGLJFKZnbhAMF6mH0tPk1NtwO
	D1eoLxxoaF2JBVmcnkKRRON87Inl9KIS+UnX12FJjZ6D0eFEM+vKRoM5Mjpo25zecNZUt8EgfKv
	FBVdwCithSEqUqiYNXy+jjif0KVB
X-Received: by 2002:a05:7022:1715:b0:1b5:c8be:5dd8 with SMTP id a92af1059eb24-1b5fe8ccbf6mr4980042c88.38.1796913588949;
        Thu, 10 Dec 2026 06:39:48 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm18613705c88.11.2026.12.10.06.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:48 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v2 0/4] clone, fetch: reject a negative --jobs
Date: Thu, 10 Dec 2026 20:09:34 +0530
Message-ID: <20261210143938.1453845-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202171328.805150-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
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

In v1 [1], "git clone" and "git fetch" each got their own copy of a
callback that rejects a negative --jobs. Following Junio's suggestion
[2], v2 adds OPT_JOBS() to the parse-options API instead and uses it
for both, and also for "git submodule update --jobs", which had its
own check after parsing.

As discussed in [3], OPT_JOBS() stores an int. The callers keep -1 to
mean that --jobs was not given, and the parser rejects a negative
value. Junio asked there how many code paths would have to be
converted for an unsigned int. The number of jobs is kept in an int
all the way from the command line and the configuration to the
run-command API, in clone, fetch, submodule--helper, submodule.c and
submodule-config.c.

"git hook run --jobs" is left alone. Like "hook.jobs", it takes -1 to
mean the number of CPUs, and it already rejects other negative values.

Changes since v1:

 - 1/4 is new: OPT_JOBS(), with its callback in parse-options-cb.c,
   documentation, and tests in t0040.
 - 2/4 and 3/4 use OPT_JOBS() instead of their own copies of the
   callback. Apart from the sentence that says so, their messages and
   tests are the same as in v1.
 - 4/4 is new: "git submodule update --jobs" uses OPT_JOBS() too, and
   its check after parsing goes away. A negative value now makes it
   exit with 129 instead of 128.

This is not a fix for a regression in 2.98, so it can wait until after
the release. Thanks to Patrick and Junio for the review.

[1] https://lore.kernel.org/git/20261202171328.805150-1-agab0323@gmail.com/
[2] https://lore.kernel.org/git/xmqq8q22gget.fsf@gitster.g/
[3] https://lore.kernel.org/git/xmqqpkvc1xso.fsf@gitster.g/

Abhishek Agarwal (4):
  parse-options: add OPT_JOBS()
  clone: reject a negative --jobs before cloning
  fetch: reject a negative --jobs
  submodule--helper: use OPT_JOBS() for "update --jobs"

 .../technical/api-parse-options.adoc          |  8 ++++
 builtin/clone.c                               |  4 +-
 builtin/fetch.c                               |  4 +-
 builtin/submodule--helper.c                   |  6 +--
 parse-options-cb.c                            | 31 ++++++++++++++
 parse-options.h                               | 10 +++++
 t/helper/test-parse-options.c                 |  3 ++
 t/t0040-parse-options.sh                      | 40 +++++++++++++++++++
 t/t5514-fetch-multiple.sh                     |  8 ++++
 t/t7406-submodule-update.sh                   | 10 +++++
 10 files changed, 116 insertions(+), 8 deletions(-)

Range-diff against v1:
-:  ---------- > 1:  c036a5a1a8 parse-options: add OPT_JOBS()
1:  c020c16893 ! 2:  c8888f7dbe clone: reject a negative --jobs before cloning
    @@ Commit message
         cloned, so the user waits for the whole clone and is left with one
         whose submodules are not checked out.
     
    -    Parse the option with a callback that rejects a negative value, like
    +    Parse the option with OPT_JOBS(), which rejects a negative value, like
         "git submodule update --jobs" and "submodule.fetchJobs" already do.
         The error now comes before anything is cloned, and -1 can again only
         mean that the option was not given. "--no-jobs" still means the same
    @@ Commit message
         Reported-by: Junio C Hamano <gitster@pobox.com>
     
      ## builtin/clone.c ##
    -@@ builtin/clone.c: static int recurse_submodules_cb(const struct option *opt,
    - 	return 0;
    - }
    - 
    -+static int parse_jobs_cb(const struct option *opt, const char *arg, int unset)
    -+{
    -+	int *jobs = opt->value;
    -+
    -+	if (unset)
    -+		*jobs = 0;
    -+	else if (!git_parse_int(arg, jobs))
    -+		return error(_("invalid value for '%s': '%s'"), "--jobs", arg);
    -+	else if (*jobs < 0)
    -+		return error(_("'%s' cannot be negative"), "--jobs");
    -+	return 0;
    -+}
    -+
    - static const char *get_repo_path_1(struct strbuf *path, int *is_bundle)
    - {
    - 	static const char *suffix[] = { "/.git", "", ".git/.git", ".git" };
     @@ builtin/clone.c: int cmd_clone(int argc,
      			.defval = (intptr_t)".",
      		},
      		OPT_ALIAS(0, "recursive", "recurse-submodules"),
     -		OPT_INTEGER('j', "jobs", &max_jobs,
     -			    N_("number of submodules cloned in parallel")),
    -+		OPT_CALLBACK('j', "jobs", &max_jobs, N_("n"),
    -+			     N_("number of submodules cloned in parallel"),
    -+			     parse_jobs_cb),
    ++		OPT_JOBS('j', "jobs", &max_jobs,
    ++			 N_("number of submodules cloned in parallel")),
      		OPT_STRING(0, "template", &option_template, N_("template-directory"),
      			   N_("directory from which templates will be used")),
      		OPT_STRING_LIST(0, "reference", &option_required_reference, N_("repo"),
2:  444ad4b699 ! 3:  8b37174325 fetch: reject a negative --jobs
    @@ Commit message
         value. "git pull" passes "--jobs" on to "git fetch" and behaves the
         same way.
     
    -    Parse the option with the same callback the previous commit added to
    -    "git clone", so that a negative value is rejected while the command
    -    line is parsed. "--no-jobs" still means the same as "--jobs=0".
    +    Parse the option with OPT_JOBS(), as "git clone" now does, so that a
    +    negative value is rejected while the command line is parsed.
    +    "--no-jobs" still means the same as "--jobs=0".
     
      ## builtin/fetch.c ##
    -@@ builtin/fetch.c: static int parse_refmap_arg(const struct option *opt, const char *arg, int unset
    - 	return 0;
    - }
    - 
    -+static int parse_jobs_cb(const struct option *opt, const char *arg, int unset)
    -+{
    -+	int *jobs = opt->value;
    -+
    -+	if (unset)
    -+		*jobs = 0;
    -+	else if (!git_parse_int(arg, jobs))
    -+		return error(_("invalid value for '%s': '%s'"), "--jobs", arg);
    -+	else if (*jobs < 0)
    -+		return error(_("'%s' cannot be negative"), "--jobs");
    -+	return 0;
    -+}
    -+
    - static void unlock_pack(unsigned int flags)
    - {
    - 	if (gtransport)
     @@ builtin/fetch.c: int cmd_fetch(int argc,
      			    N_("fetch all tags and associated objects"), TAGS_SET),
      		OPT_SET_INT('n', NULL, &tags,
      			    N_("do not fetch all tags (--no-tags)"), TAGS_UNSET),
     -		OPT_INTEGER('j', "jobs", &max_jobs,
     -			    N_("number of submodules fetched in parallel")),
    -+		OPT_CALLBACK('j', "jobs", &max_jobs, N_("n"),
    -+			     N_("number of submodules fetched in parallel"),
    -+			     parse_jobs_cb),
    ++		OPT_JOBS('j', "jobs", &max_jobs,
    ++			 N_("number of submodules fetched in parallel")),
      		OPT_BOOL(0, "prefetch", &prefetch,
      			 N_("modify the refspec to place all refs within refs/prefetch/")),
      		OPT_BOOL('p', "prune", &prune,
-:  ---------- > 4:  b00ac86791 submodule--helper: use OPT_JOBS() for "update --jobs"

base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
2.56.0

