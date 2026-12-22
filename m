Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980396;
	b=nay4tlje24R5OG9QW5VYgrQ5gmR0eOH7zgUR//VJhtdWIVFBgHFAj71M2M57RMN2sI9U
	 j2KScrOR/FrbIkvbaBMMvTyVbRFdNbLBc8fXf+lZK4BoETB5TsRL1S2rhkevzgQdaJ85y
	 E14Q7gw3RdXZvPHPVlmIyYGehiS0PA7MuADVqeqOFuOKaFF+DQNDJlk8URtiHaQUOhIxi
	 0FwYLLctW5yvgnUWbHBqWwr/O3tVDs/Wl3gZgAvfHtYmfdzOmFa0USqEKSHmTGCOOE7NT
	 qPxc5TFoFjihFeoqWpGYpLKvJRu0YE1AUiLTUDtV615GlkIPJqXJtCLXPLFCEQHiKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=+jrdrfVPNpgaIViwYy8Xy22u0JqBrLH205Ga52JDQFE=;
	b=l20Sd3KdsjL+nwmhYkzXnKFdsukZf6NMcfyTRNHKxJNxNy1uW6rcI5gqBwjKav6qFm2D
	 u+YF+D/frqoGkGvCvqdzzrq1KnsVYtiJQwxpY7UTRsjJq1qMXh/45Bwe9tqrqsIhsKJsO
	 s2Q8gNBP3xVgIoSbZo94iHxr7vMCJPJ2a/NziKxZ41OqwWGS0kXOqGSyTNZP7+U2ifI7n
	 03ZJVXcpvWTNxT//rGlH7J3ubHquCawrd0dtcV/rlmqnoEWdsGCfaPdXpUIp9EfDMriog
	 7AXN//KaSidk8KQpnHrH6ZP6D8cLCb5KJqX7hbO25LYIR+LWuWqvyk52VhCIptz8GFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK2W1Dms;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3359606A33D
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3359606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK2W1Dms
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5606ff21b94so15450431cf.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980395; x=1798585195; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+jrdrfVPNpgaIViwYy8Xy22u0JqBrLH205Ga52JDQFE=;
        b=gK2W1DmsexPj/Kmz7VTdX8CaJ5XE7pB+s+RMIUujPJdN79ipxiX48sZ3ofViNHBtYN
         gZhbmloRVoiViCyALW6zcCQ3GLz/BVCXaFTfOa3dct4lOTNY9c8IQph/2jkEefuBX73P
         XTRK2OSpeQoDQKw5IaM1ljsPm21iakjIH+GxeiWBwcAe1w9542j26nZkTnJZq1Hx4OeA
         eD9db/p9E7Lj1QPo6sKYFKcBcESwSqocUcdtTwYLFdSDLObLEUgfzhyKRH1sCNiBQ6Dn
         puSL1YwKMwRwezVGe6y0JF5JjiQpPMfcd4qyzGD2LsWMrb/o/LqSzcg+oivokWSILmpZ
         wYwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980395; x=1798585195;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+jrdrfVPNpgaIViwYy8Xy22u0JqBrLH205Ga52JDQFE=;
        b=ETGY5yosWgH1Ts6ZwekFJDFwzwPfjOQhTekO0rvS1lORvjsGFPlpN9jsOMroA2SNrw
         GHJyBAKlvZnf7DDMZ2N7kH4kvpzb4I4fajemxlt5OAzs58TpAZR375EFg79nDXcoi99H
         gxG6+1pXV0QMRE3YFl7l426uZV413rUxRP6eepJ9TLnEqUTCHnsKt2MgftsInIptqPJg
         Rq8kIzsM65YTTguF160K52/7kq3cE3JCS0gbl/fO2QdJbcTP8lzA1ZMskx6MP529v6Ha
         g3r3lOu/J3Sim2Dvh7YLuLRsatlqyQb+0Webpd1+znq5jTvyzhILiP3rQOou+dfc4hSJ
         3ljQ==
X-Gm-Message-State: AB4q+uGYJ2/GSyK0g5odKr+e76++2AvbsgbVYXCkQvhq/bbkpXKhNenT
	hPiCBqgZ+Tzo2025MjDyVAWdL0+viz2Af77fGmOU0bppQRBrqC7dXBx7qDxOANjS
X-Gm-Gg: AZFdTZd5gvQ0fFuqgNHeyblPGe0ZNVrb9KUfXjH+ljyu7zJat/GTQDFBEZU7YiGKCS8
	QIhIcc7zGM/MZo4LSwtgD8HPQOGu+czGBwkiGbHOp1M8domq3pMqQcZYhLsjM++kYka6yo1tHDi
	cVXVLBCuC6ZSsubOKy+3uJXdWBY6EQZ+frRNQodUO0WE/YOZHo/X0gcXmTFoSOpKbyqU1sFTwIV
	qEzqboFXubwzfPEI+ADQUZZQiql35dH9HCZ1GzpZqnhzeNuDa0+lKtnLgRRmNjNxBAmZ7MI55Wv
	GktHbe45/CFLHD0gcqpOZwsYQ6HZKWQCBE4Zjc37SlhI7+Xpq7tS0RofN0fn45vU65YTCp0nZ34
	66G0+YlEyhnkBcNbBv1URTvfzuER1edlUrIcVOOWGHqMs6/v/uZtjBA6Cngb1nIvpncO6/Rp3aF
	DmgYpZtN0AdBVDI/htUgkimh07cA3m8o/3EujrfM5g4sM0oldXBVEEXVszcIws7iX6ivjqHx6db
	MyQ6nQN+za9/sV6OYx1S+xhhwcFwUoB5/Kpc/4lYUJ/45D5EjZHEwRPoy5vWHb0srMrMi48CaTG
	v/LRNzpgsfrhM6eOfwDhZdQS2wQExNrgcUke586wlzejQ7sttxhxv4q6
X-Received: by 2002:ac8:5f0d:0:b0:560:940b:7380 with SMTP id d75a77b69052e-560940b7c40mr51941671cf.46.1797980394688;
        Tue, 22 Dec 2026 14:59:54 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm103576021cf.12.2026.12.22.14.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:53 -0800 (PST)
Message-Id: <6d7ae37a92908a2bbc9054a8444daa2ef13b17ef.1797980386.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:45 +0000
Subject: [PATCH v18 6/7] remote: add "git remote add --limited-fetch"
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

A remote added the ordinary way tracks every branch it has, via a
wildcard remote.<name>.fetch refspec. That is wasteful for a remote
whose history is only worth following for the branches actually in
use locally, and it can make "git fetch" negotiate history for
branches nobody asked for.

Give "git remote add" a --limited-fetch option that sets up
remote.<name>.fetchRefmap and remote.<name>.fetchUpstreams instead
of remote.<name>.fetch, so that "git fetch <name>" only fetches the
branches already tracked, as described in the previous commit. It
is rejected together with -t/--track or --mirror, since those
already say explicitly what to fetch.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/git-remote.adoc |  8 +++++++-
 builtin/remote.c              | 31 +++++++++++++++++++++++++------
 t/t5505-remote.sh             | 17 +++++++++++++++++
 3 files changed, 49 insertions(+), 7 deletions(-)

diff --git a/Documentation/git-remote.adoc b/Documentation/git-remote.adoc
index 315100409d..39b9281293 100644
--- a/Documentation/git-remote.adoc
+++ b/Documentation/git-remote.adoc
@@ -10,7 +10,7 @@ SYNOPSIS
 --------
 [synopsis]
 git remote [-v | --verbose]
-git remote add [-t <branch>] [-m <master>] [-f] [--[no-]tags] [--mirror=(fetch|push)] <name> <URL>
+git remote add [-t <branch>] [-m <master>] [-f] [--[no-]tags] [--mirror=(fetch|push)] [--[no-]limited-fetch] <name> <URL>
 git remote rename [--[no-]progress] <old> <new>
 git remote remove <name>
 git remote set-head <name> (-a | --auto | -d | --delete | <branch>)
@@ -75,6 +75,12 @@ the `refs/remotes/<name>/` namespace, a refspec to track only _<branch>_
 is created.  You can give more than one `-t <branch>` to track
 multiple branches without grabbing all branches.
 +
+With `--limited-fetch` option, instead of a `remote.<name>.fetch` refspec
+that tracks all branches, `remote.<name>.fetchRefmap` and
+`remote.<name>.fetchUpstreams` are set up so that a refspec-less
+`git fetch <name>` only fetches branches our local branches are built
+on. See linkgit:git-config[1] for details.
++
 With `-m <master>` option, a symbolic-ref `refs/remotes/<name>/HEAD` is set
 up to point at remote's _<master>_ branch. See also the set-head command.
 +
diff --git a/builtin/remote.c b/builtin/remote.c
index f69235b572..4e181fa1e8 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -179,6 +179,7 @@ static int add(int argc, const char **argv, const char *prefix,
 {
 	int fetch = 0, fetch_tags = TAGS_DEFAULT;
 	unsigned mirror = MIRROR_NONE;
+	int limited_fetch = -1; /* unspecified */
 	struct string_list track = STRING_LIST_INIT_NODUP;
 	const char *master = NULL;
 	struct remote *remote;
@@ -198,6 +199,8 @@ static int add(int argc, const char **argv, const char *prefix,
 		OPT_CALLBACK_F(0, "mirror", &mirror, "(push|fetch)",
 			N_("set up remote as a mirror to push to or fetch from"),
 			PARSE_OPT_OPTARG | PARSE_OPT_COMP_ARG, parse_mirror_opt),
+		OPT_BOOL(0, "limited-fetch", &limited_fetch,
+			N_("fetch only the branches we build on, instead of every branch")),
 		OPT_END()
 	};
 
@@ -211,6 +214,10 @@ static int add(int argc, const char **argv, const char *prefix,
 		die(_("specifying a master branch makes no sense with --mirror"));
 	if (mirror && !(mirror & MIRROR_FETCH) && track.nr)
 		die(_("specifying branches to track makes sense only with fetch mirrors"));
+	if (limited_fetch == 1 && track.nr)
+		die(_("--limited-fetch does not make sense with -t/--track"));
+	if (limited_fetch == 1 && mirror)
+		die(_("--limited-fetch does not make sense with --mirror"));
 
 	name = argv[0];
 	url = argv[1];
@@ -230,13 +237,25 @@ static int add(int argc, const char **argv, const char *prefix,
 	repo_config_set(the_repository, buf.buf, url);
 
 	if (!mirror || mirror & MIRROR_FETCH) {
+		bool use_limited_fetch = mirror == MIRROR_NONE && track.nr == 0 &&
+			limited_fetch == 1;
+
 		strbuf_reset(&buf);
-		strbuf_addf(&buf, "remote.%s.fetch", name);
-		if (track.nr == 0)
-			string_list_append(&track, "*");
-		for (size_t i = 0; i < track.nr; i++) {
-			add_branch(buf.buf, track.items[i].string,
-				   name, mirror, &buf2);
+		if (use_limited_fetch) {
+			strbuf_addf(&buf, "remote.%s.fetchRefmap", name);
+			strbuf_reset(&buf2);
+			strbuf_addf(&buf2, "+refs/heads/*:refs/remotes/%s/*", name);
+			repo_config_set(the_repository, buf.buf, buf2.buf);
+			strbuf_reset(&buf);
+			strbuf_addf(&buf, "remote.%s.fetchUpstreams", name);
+			repo_config_set(the_repository, buf.buf, "true");
+		} else {
+			strbuf_addf(&buf, "remote.%s.fetch", name);
+			if (track.nr == 0)
+				string_list_append(&track, "*");
+			for (size_t i = 0; i < track.nr; i++)
+				add_branch(buf.buf, track.items[i].string,
+					   name, mirror, &buf2);
 		}
 	}
 
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index 8b4c7006ec..679d22fcec 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -144,6 +144,23 @@ test_expect_success 'filters are listed by git remote -v only' '
 	test_grep ! "\[blob:none\]" out
 '
 
+test_expect_success '--limited-fetch works in a full repository too' '
+	test_when_finished "rm -rf full-add" &&
+	git clone --no-local one full-add &&
+	(
+		cd full-add &&
+		git remote add --limited-fetch upstream ../two &&
+		test_cmp_config "+refs/heads/*:refs/remotes/upstream/*" \
+			remote.upstream.fetchRefmap &&
+		test_cmp_config true remote.upstream.fetchUpstreams &&
+		test_must_fail git config get remote.upstream.fetch
+	)
+'
+
+test_expect_success '--limited-fetch conflicts with -t' '
+	test_must_fail git remote add --limited-fetch -t main upstream ../two
+'
+
 test_expect_success 'check remote-tracking' '
 	(
 		cd test &&
-- 
gitgitgadget

