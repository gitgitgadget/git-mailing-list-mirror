Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.231.85.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666677;
	b=jD8sGyW1fZBzid4Y7eSa6Y4iufEkaMROlDZQRIvQQL7qM2zxXCzm+c3e2SrKjh2o8R1U
	 4AUX465FRGwlUN3UoWcJnE05l7oiPp3bX6sTJcorGXEJzLdscPaBfR4Ha0BaeYPncLaDz
	 7LLAyifpnfZoRz+2AiFRBU9YG+HeBOklMlPLGYxPwRVMMMkREmUlHm0VAyfF5igQapCFP
	 w3j/U3LxLi2U+q0/H2jUPgTShjAYMWxcgBaavF0oHVEGQRwynI2AUE8kewItP46Ty0smN
	 pEnKi9HTX8W9OKXuALKaaqmuqHYJm0SV9ZgKolfa/GQPi/uwTXWmCZ3oxec67ZQcebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666677;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:X-Spamd-Bar;
	bh=sb8QEGFAhP/993o7M1e9s07QyK1FMTQtm/kiotOGDIg=;
	b=o42BSf/JBvQ0RXv96eM2kBqHFA6P+i4dFuOQvvMrqFkWULkDNopOqNYIS88vcPqrWGku
	 Iw6MRorMlG5Lv/wPQq67VrScXC+i16dmpm/tLKGTFqM6sJ+XjBwFhQgQgRGdsTYuCJsI2
	 MwROv3T1N8V6TrjcJnfg2Z+ya+qI90A7wVjo3SPacRik5vDq0SDw9rGfqf1zuUJocFh7T
	 Vp4Fgvhg/5K+BgNe9GDWF+fhGtrX5ykgJHlHLyQ6lHEzgCKrTY0e2E3UZEBw7Hzr/7QDO
	 La367DsQgcjn6U1imR+doIHKmKk3+Gt5APVa7G7Qn2EZfrmBSV+urla8IAjEB8GMEpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delayed.space;
	spf=pass smtp.mailfrom=delayed.space;
	dkim=pass header.d=delayed.space header.i=@delayed.space header.a=rsa-sha256 header.s=dkim header.b=S1rEZEh6;
	arc=none smtp.remote-ip=195.231.85.169
Received: from mail.delayed.space (delayed.space [195.231.85.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FC2606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 21:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=delayed.space
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delayed.space
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delayed.space header.i=@delayed.space header.a=rsa-sha256 header.s=dkim header.b=S1rEZEh6
From: Mirko Faina <mroik@delayed.space>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=delayed.space;
	s=dkim; t=1798666668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=sb8QEGFAhP/993o7M1e9s07QyK1FMTQtm/kiotOGDIg=;
	b=S1rEZEh64kWkUknT9Km4AKAzxNs2iQJ3KN8v45oQscPtmPAky7HD+Ek2r2TlyRmHQyNjUq
	mrqgnbO0e/+mRVJlK6rgvz0vT2px5S6vs5ehH4ekPteup4ownO8SW1FkbIcGGN/3QTpN9Y
	3BG5PTuQy3mBGADYVumC0z1KSIp/4pCy78JILryx9mztfZWpauVIx4LYY5fVKeVSFI1/ai
	p5kyQ1wVFkj9hjWIGyoVYuzFcUJXHJkNeGYV2yTp0rsy6OASuRMadXWCYtPzTJxrprq36L
	ShDZMpK6DGLwLMTTQblqsaWmOcFgi8/zAskY7BAusqpPqg0N6tIsSzXC0CTirQ==
Authentication-Results: mail.delayed.space;
	auth=pass smtp.mailfrom=mroik@delayed.space
To: git@vger.kernel.org
Cc: Mirko Faina <mroik@delayed.space>
Subject: [PATCH] builtin/fetch.c: add the --skip option
Date: Wed, 30 Dec 2026 22:37:38 +0100
Message-ID: <2802f00f02712b216e1fb20636a82f4c65e7fabf.1798666474.git.mroik@delayed.space>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4031; i=mroik@delayed.space; h=from:subject:message-id; bh=TsdLlip8rZTb2WKwKceLjdqbXNX26PeVLuScS5NrRhs=; b=owEBbQKS/ZANAwAKAUh5fqGcGb7RAcsmYgBrNXmk3WgztIkHQ1SfGSD0dp0YB+p+Kb5n59J7B iK7TnM2vymJAjMEAAEKAB0WIQT/Ky37K0pSwmwsybZIeX6hnBm+0QUCazV5pAAKCRBIeX6hnBm+ 0TnND/wMH7sZR6zlnYK7fIVzjVrywaluX0I+Vy18xSsHVwqTDvb8Gm1Dj+azG852QwgiYl42pr1 o1L2XYe2lE923UaMMvbTqYYuPems2wmDRl8LgjHd2DZgf4Y80qz/mXM3bQ1GNANew3e0CT8SPW7 vY2zYAeQNtDfnebqAUp95NbJEzgpWmAIJTlq8sQ+zOSvlEbgSPOAcwCxnXIxz4ZbGWAH79v6U7a SKsFZci6ghPMUFI+cpCHfOjmm48TxXyiHWauYnI32sqmwNUPxvYju3Iwwxs7mZvnTJ+d1z3sZJL d6HxETLXC9dQkbmaHV8FPKV6ENo8nqmF5xrJgae2Hg06EIEvRbXQW+a5uqVxwaIWsA/VES3/uLq ejvIOPun1x3djMkzRKHrkKmEjTfx2DQ+B0DhTD1zGpje45TbY48kInYjAKBeMk3Z+BXHLyoCfSY H+qVSm84/2cI4wPs2AGDrwH/3R0kzhRy+h6KW8iTMa6Jca10U8bIhfy//RczbvloGN+AhPmomeT CeZfkkf7yFbvJq2LvVmy+a4GAL9a+4uAyjRXqnas6arPYuSFAFdmTFBMj77hi1JHhm1r6Vgh7mm THB4o0Vv3biri3ZFdTorpUcuH7EfOlfC9ItiVQM/hT1R1kAFI40N6jEP82p+kZbj0XJVIU3DGAH 6XnPXZ+0E
 ZysrMg==
X-Developer-Key: i=mroik@delayed.space; a=openpgp; fpr=FF2B2DFB2B4A52C26C2CC9B648797EA19C19BED1
Content-Transfer-Encoding: 8bit
X-Spamd-Bar: -

7cc91a2f71 (Add the configuration option skipFetchAll, 2009-11-09)
introduced the configuration option "remote.<name>.skipFetchAll" which
allows the user to configure which remotes to skip when doing operations
like "git fetch --all".

But sometimes the user might want to occasionally skip a remote without
having to go and change the configuration file for the repository e.g.
when we know a remote is currently offline.

Introduce the option --skip which allows the user to specify as its
argument the remote to skip.

Signed-off-by: Mirko Faina <mroik@delayed.space>
---
 Documentation/fetch-options.adoc |  5 +++++
 builtin/fetch.c                  | 10 ++++++++++
 t/t5514-fetch-multiple.sh        | 15 +++++++++++++++
 3 files changed, 30 insertions(+)

diff --git a/Documentation/fetch-options.adoc b/Documentation/fetch-options.adoc
index 47dea1de8e..460e690b96 100644
--- a/Documentation/fetch-options.adoc
+++ b/Documentation/fetch-options.adoc
@@ -4,6 +4,11 @@
 	`remote.<name>.skipFetchAll` configuration variable set.
 	This overrides the configuration variable `fetch.all`.
 
+`--skip=<ref>`::
+	When multiple remotes are fetched, the user can specify which ones to
+	skip with this option.
+	This option can be specified multiple times.
+
 `-a`::
 `--append`::
 	Append ref names and object names of fetched refs to the
diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698..8257bc1c0b 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -2560,6 +2560,12 @@ static int fetch_one(struct remote *remote, int argc, const char **argv,
 	return exit_code;
 }
 
+static int remove_skipped_from_arg(struct string_list_item *item, void *cb)
+{
+	struct string_list *skip_list = cb;
+	return !string_list_has_string(skip_list, item->string);
+}
+
 int cmd_fetch(int argc,
 	      const char **argv,
 	      const char *prefix,
@@ -2581,6 +2587,7 @@ int cmd_fetch(int argc,
 	struct string_list list = STRING_LIST_INIT_DUP;
 	struct list_objects_filter_options filter_options = LIST_OBJECTS_FILTER_INIT;
 	struct remote *remote = NULL;
+	struct string_list skip_list = STRING_LIST_INIT_NODUP;
 	int all = -1, multiple = 0;
 	int result = 0;
 	int prune_tags_ok = 1;
@@ -2646,6 +2653,7 @@ int cmd_fetch(int argc,
 			   N_("deepen history of shallow repository based on time")),
 		OPT_STRING_LIST(0, "shallow-exclude", &deepen_not, N_("ref"),
 				N_("deepen history of shallow clone, excluding ref")),
+		OPT_STRING_LIST(0, "skip", &skip_list, N_("ref"), N_("remotes to skip")),
 		OPT_INTEGER(0, "deepen", &deepen_relative,
 			    N_("deepen history of shallow clone")),
 		OPT_SET_INT_F(0, "unshallow", &unshallow,
@@ -2846,6 +2854,7 @@ int cmd_fetch(int argc,
 		}
 	}
 	string_list_remove_duplicates(&list, 0);
+	filter_string_list(&list, 0, remove_skipped_from_arg, &skip_list);
 
 	if (negotiate_only) {
 		struct oidset acked_commits = OIDSET_INIT;
@@ -3009,6 +3018,7 @@ int cmd_fetch(int argc,
  cleanup:
 	oidset_clear(&updated_tips);
 	string_list_clear(&list, 0);
+	string_list_clear(&skip_list, 0);
 	list_objects_filter_release(&filter_options);
 	free(config.follow_remote_head_raw);
 	return result;
diff --git a/t/t5514-fetch-multiple.sh b/t/t5514-fetch-multiple.sh
index 5d79472c39..f0bcb31061 100755
--- a/t/t5514-fetch-multiple.sh
+++ b/t/t5514-fetch-multiple.sh
@@ -70,6 +70,21 @@ test_expect_success 'git fetch --all' '
 	 test_cmp expect output)
 '
 
+test_expect_success 'git fetch --all --skip origin' '
+	CURRENT=$(pwd) &&
+	echo $CURRENT &&
+	test_when_finished "rm -f expect_skip" &&
+	test_when_finished "cd \"$CURRENT\"" &&
+	cd test &&
+	cat >expect_skip <<-\EOF &&
+	Fetching one
+	Fetching two
+	Fetching three
+	EOF
+	git fetch --all --skip origin >output &&
+	test_cmp expect_skip output
+'
+
 test_expect_success 'git fetch --all --no-write-fetch-head' '
 	(cd test &&
 	rm -f .git/FETCH_HEAD &&

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.98.0

