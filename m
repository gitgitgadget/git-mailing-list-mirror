Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594416;
	b=kqzYpLfbGYg4Cnob93egL45E4bErFUE4Uyg3JL/arQBJhI+kSOUdJmADzTMhs7yZIpFr
	 2T6x7+bufYKuVY3AXW2XHPcKLWFLB46fm7GhT/sw3aXtdxdfbidy1iVKC1hNauGyC7YOR
	 GKMSpkVGma2p5VclnNKDV6t35RNhbknMDi++LNvVc5KpPD37i8+mfL480Pxm4+zwxoxy6
	 jmpDIqugzzK5C7Dqhv1aIxpFYrWOTdGPmqDnlZgnKzbMTxq9HG6MePlgazFGPY0xw937P
	 fHIlNM/AlcJDs+buZ26Jgfxu2BCxb6yqey7QS3sXcOWj+9jbnhg8Q7AtFctU0GWXl2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NnTde1OYlbt5Rck9PAQS5KiWaQlvV0FJK0Qswqq3EIw=;
	b=DqJA6aMK0r4rgdu8/6k/dT3WUS94OxTIW10z3d0MosruBdb69nTFDn79djLMVvnUa0i9
	 AVNMdgDGndJguBlipUXXx0KmoioA+tLyXSih+faVZHMi3w479KOQzdjfnP1NOwp3eSpUZ
	 PmTnYRcgoMeb6uw1QkBMasmW/jnFbxSBKk5nAF1LFjLTbLofalPSCPaXYeab/C5PqMlbF
	 GYjabIeq8yNA2lFPxJaYN1rfaia26Aq7DXwr+EBvjZfEZX4qb9BUkLtNZuEBIhsv9aUYF
	 SvVMVrJdK9tjRQ0JtbrMGskz0Tvn1TxtAfUfT/LNT1wnNhyA5wu/YCd62sVdoJwVAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cervined.in;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYXf0s8o;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AD1606A330
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 22:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AD1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cervined.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYXf0s8o
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b008db1662so22172761fa.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 14:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594415; x=1797199215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnTde1OYlbt5Rck9PAQS5KiWaQlvV0FJK0Qswqq3EIw=;
        b=wYXf0s8oGUBNn1Ss/pTbPf2neWS9Ortlwgd6CrNiDvzABwugFgh2Xvva0I0ySnEgne
         phGvnnQvU5AdKPiAUeX0h4/mt85UERrkj+XstPsWIKJybirr97v8z4DOKxgH/0yTW0Yf
         3fD+YSoRPG9wCJ5qyht2o7npk4fbHsMfxygKYvasj60F64Pn+W8BQOuT4f0uSzhz1CT6
         duyWr8z4Nb//gNCPhdkGXCi43tHk6RmFyrMyyLRIxMzPL1onrk2k3iZC7FWQsdCEQXv0
         KKLL8MBB13kyf0pO59yLMDuSveGBY2JUqq9z8R8RApLXRE9pFsi4CzFdi0d7KffDapPA
         OCfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594415; x=1797199215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NnTde1OYlbt5Rck9PAQS5KiWaQlvV0FJK0Qswqq3EIw=;
        b=QVuZyFC1hECXMocO1mEqcodHIckAmdL5qJEZr+uE1BWFmdy0Yqh0ngtkyJtMxyUwsz
         IQPOg9SfJvYxzGlVhyYd4Q7KCIAg4KeYO/dvorOPEDsq73xwyh7wMb32kKh376gjzwIT
         YAQQjNYoR8FldOXwPIpFA5zEQZClgz/xohN36yDyuJsuL/prjMkSC6U56OlnT2qwBjEo
         DdLrDiyR3bDPTzcf3Y/sGdKTHhLK4yaT3I13aZIX10grclGc2zl6gq2hrTIfsKMZbMye
         gRDAfBoW9LT3QN6AGuhtSFqv0eT9c4iruli1/bmTUFfs3zRwjeKcPO+ByHb0WvNayEhI
         HnHQ==
X-Gm-Message-State: AB4q+uHprimSf7ynlGaFnfF+cicwg7ixzardcux4fkm5SJ6kXGUbX0ST
	BcRNCOAGcfrm+0teHlNqV1Tg1RJZsdnVFenDCFtYLiG+K+rJ2W8jMCl2Evgefg==
X-Gm-Gg: AZFdTZdHMjDxm/w6A1YABKKtsffygTG7RC/941CAayvoVdFp/dTsNEj0O8dBo1QHRYQ
	Ih6n8NFB7HmYWFIQoifTZ7d73/aJ97y/Te9ljD74crifK6wLF0ztXN8/Ved83tigSGhK5LB0PS0
	Z1MVGVKpDaX+1fcIzcrQlBXHZRwUg8053KK1zxIXKczuyEuyK6lynfd4SylCpC4P8XXoUpsQR2a
	34z4Q+GoyxBfsu0PWvki0X2/TNLWoINpbj6rHTkYiRIuG0rLKbQqF4gZSoMMbJvGccRwgakRHTE
	cZgIOAJBZ/+WMuGxiiLw/95cBU1DlFxGgFG8vap+LYep3xeFvQXNKa9VCig7nmoM03dX/QdNoZw
	ViDIZDg2gOFR03tzJDX/InyQqKTcN4YUSx4wDeGvn0kNfl0rCDMlyY0JNu5HNzPqE+E9IkGTaQ8
	aloDElSA0O6GY12lsy3HpiBl7a57w9aZPUS2zc8fyAfu4G0KW/8+kZ8pd7D5R8OixvLltKYQvD9
	bSQy3I2vH6fWJNdxgQnx5HvLqz1eqAylL5Hf1Tf8RqZOzUpglW1ObnQSbGuzxANG+CImH8ruukm
	TRueLsilF445LwzbgzObhgF/4DYyZh6qUl7IjQx9YdfeHOwg9kX4btYZf+p1cFIfQKhn3HPAKSE
	jNEg2gORqgR+gRgY7oVO+RaYuIOVE6L5roKgHm5GJDfnYIekZEC2Ftg/el/7F8IC9Gtk=
X-Received: by 2002:a05:651c:a14c:b0:3a9:dba6:ae7d with SMTP id 38308e7fff4ca-3aff0e7a6b1mr26700201fa.15.1796594414397;
        Sun, 06 Dec 2026 14:00:14 -0800 (PST)
Received: from localhost ([2001:2043:be0a:d700:bd32:e7e3:cfbd:5b51])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b003770104sm32475061fa.9.2026.12.06.14.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:00:13 -0800 (PST)
Sender: Erik <erik88@gmail.com>
From: Erik Cervin-Edin <erik@cervined.in>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	phillip.wood123@gmail.com,
	Erik Cervin-Edin <erik@cervined.in>
Subject: [PATCH v6 1/3] commit: write the --fixup subject the way --squash does
Date: Sun,  6 Dec 2026 22:59:43 +0100
Message-ID: <c509c6f12f80dd12bf19dc6ae29b90ba93dd98f0.1796594372.git.erik@cervined.in>
X-Mailer: git-send-email 2.56.1.978.gcc9bcf3eaa
In-Reply-To: <cover.1796594372.git.erik@cervined.in>
References: <cover.1796594372.git.erik@cervined.in>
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

In prepare_to_commit(), the source of the message is chosen by an
if/else-if chain, one arm per option.  Originally [1], when using
--fixup you couldn't specify a message source, but then [2] taught
commit how to combine --fixup with -m.  Since then, the -m arm is
skipped for fixup commits and instead the fixup arm writes the
"fixup!" or "amend!" subject, appending any -m messages to a "fixup!".

Unlike --fixup, --squash has supported all message source options since
it was introduced [3].  It writes its "squash!" subject first and then
lets the chain write the rest of the message.

Two commits that follow teach commit --fixup how to take messages like
--squash.  In preparation for that, refactor prepare_to_commit() to
write the --fixup subject in a block before the chain, as --squash does.
Since the two options are mutually exclusive, put each subject block in
its own branch of an if/else-if.

The fixup arm is left with the one message source that takes no
command-line option: an amend, which supplies the message by opening
an editor prefilled with the fixup target's message.

The -m arm now runs before the fixup arm, so the error for -m with an
amend would never be reached there.  Raise it in the subject block.

While moving the subject code, rename its "commit" variable to "c" to
match the --squash block.

1. d71b8ba7c9 (commit: --fixup option for use with rebase --autosquash,
   2010-11-02)

2. 30884c9afc (commit: add support for --fixup <commit> -m"<extra
   message>", 2017-12-22)

3. 89ac1223c0 (commit: --squash option for use with rebase --autosquash,
   2010-11-02)

Signed-off-by: Erik Cervin-Edin <erik@cervined.in>
---
 builtin/commit.c | 51 +++++++++++++++++++++---------------------------
 1 file changed, 22 insertions(+), 29 deletions(-)

diff --git a/builtin/commit.c b/builtin/commit.c
index 36e47e18ed..698823d4fa 100644
--- a/builtin/commit.c
+++ b/builtin/commit.c
@@ -781,7 +781,21 @@ static int prepare_to_commit(const char *index_file, const char *prefix,
 					  "pre-commit", NULL))
 		return 0;
 
-	if (squash_message) {
+	if (fixup_message) {
+		struct pretty_print_context ctx = {0};
+		struct commit *c;
+		char *fmt;
+		c = lookup_commit_reference_by_name(fixup_commit);
+		if (!c)
+			die(_("could not lookup commit '%s'"), fixup_commit);
+		ctx.output_encoding = get_commit_output_encoding();
+		fmt = xstrfmt("%s! %%s\n\n", fixup_prefix);
+		repo_format_commit_message(the_repository, c, fmt, &sb,
+					   &ctx);
+		free(fmt);
+		if (have_option_m && !strcmp(fixup_prefix, "amend"))
+			die(_("options '%s' and '%s:%s' cannot be used together"), "-m", "--fixup", fixup_message);
+	} else if (squash_message) {
 		/*
 		 * Insert the proper subject line before other commit
 		 * message options add their content.
@@ -801,7 +815,7 @@ static int prepare_to_commit(const char *index_file, const char *prefix,
 		}
 	}
 
-	if (have_option_m && !fixup_message) {
+	if (have_option_m) {
 		strbuf_addbuf(&sb, &message);
 		hook_arg1 = "message";
 	} else if (logfile && !strcmp(logfile, "-")) {
@@ -823,35 +837,14 @@ static int prepare_to_commit(const char *index_file, const char *prefix,
 		hook_arg1 = "commit";
 		hook_arg2 = use_message;
 	} else if (fixup_message) {
-		struct pretty_print_context ctx = {0};
-		struct commit *commit;
-		char *fmt;
-		commit = lookup_commit_reference_by_name(fixup_commit);
-		if (!commit)
-			die(_("could not lookup commit '%s'"), fixup_commit);
-		ctx.output_encoding = get_commit_output_encoding();
-		fmt = xstrfmt("%s! %%s\n\n", fixup_prefix);
-		repo_format_commit_message(the_repository, commit, fmt, &sb,
-					   &ctx);
-		free(fmt);
 		hook_arg1 = "message";
-
-		/*
-		 * Only `-m` commit message option is checked here, as
-		 * it supports `--fixup` to append the commit message.
-		 *
-		 * The other commit message options `-c`/`-C`/`-F` are
-		 * incompatible with all the forms of `--fixup` and
-		 * have already errored out while parsing the `git commit`
-		 * options.
-		 */
-		if (have_option_m && !strcmp(fixup_prefix, "fixup"))
-			strbuf_addbuf(&sb, &message);
-
 		if (!strcmp(fixup_prefix, "amend")) {
-			if (have_option_m)
-				die(_("options '%s' and '%s:%s' cannot be used together"), "-m", "--fixup", fixup_message);
-			prepare_amend_commit(commit, &sb, &ctx);
+			struct pretty_print_context ctx = {0};
+			struct commit *c = lookup_commit_reference_by_name(fixup_commit);
+			if (!c)
+				die(_("could not lookup commit '%s'"), fixup_commit);
+			ctx.output_encoding = get_commit_output_encoding();
+			prepare_amend_commit(c, &sb, &ctx);
 		}
 	} else if (!stat(git_path_merge_msg(the_repository), &statbuf)) {
 		size_t merge_msg_start;
-- 
2.56.1.978.gcc9bcf3eaa

