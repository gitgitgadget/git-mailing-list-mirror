Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046381;
	b=1lusYAH9zlRiL2Gshq4hWrtYIBfaGLHu1yQ85OA7wx5va8Oh+QxQfDtUOxvKTaq/ARNZ
	 7gMehuoG0ciTDPpRYZq0rNhZNns9ND30FLhREIeAGT7d7fjPhJjbE5y7Zpg+VlJyHw3nY
	 8q7PSeCCIbBf1iqJ+z4Nbv+qKlAghG5zTHRgUpc0qIBbAof6p27PRR1X4Zae7+cIFJ/Cz
	 0uXZiapD9jGiBbLOOCtjtqoupPcWYzCTH+iCYP40DXd3EogzwhZFqfK2ba9yXY6N1uPfE
	 GiBN0c2l3sQBGnFHKdJn9FiohrVvHVlEOkWcMxuLyN+WGfSIZGTxq1x4t7Gt805MSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=TTBYsRT05zfMu4VxOhHHf2dyTOVZiGB0KtbTgw+Qj8s=;
	b=ildvrqFT5v1IIDb+09IfxqRtMMrQrcaUH1540euNDU+Wjb3oP8kOzZ8ujCZHef7dO0IK
	 nXYZmf/0oaDdVpwzkDqam4ORbp6OjpHlJl++J6GadJaOUrVJsNlGpxNEOPmv1E1Pz77GA
	 t2UKhVc2CY2W/6kR/NmcUyMcHJMFnJioSrwdVN48Iv3NA1d4NB1C5m+wqE79eaD21aq4c
	 7STPOrRzvFyOs3rOVeF39mskOKf92hEYmYX32tUsAFBMJodAcb/TJeDY7wXNt7+sjhR6I
	 +O2IRbUWR/SNKwA7P+utbFuw4IuK2A4vDMd32/eN1MvadudSrrQzI2T6zPbCapq2ATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bp2chp19;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58CD606A335
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58CD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bp2chp19
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55db674106fso58925001cf.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 05:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046380; x=1796651180; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TTBYsRT05zfMu4VxOhHHf2dyTOVZiGB0KtbTgw+Qj8s=;
        b=Bp2chp190ZmWef3IEeP436xgjOOZv2WNGcDnqGVAwi8T+lQfOBiZLVEYMjsfIREGya
         T4+qOsvzecVO8W5LesF9oamQxcxRAVSQltaMqj1JRmI6OHmp1Mb9yq7rvmg7O3+sEFB+
         lhChpyviYwLZePQ+B1LpjNT2Vn6qAo3Vx4MVvC0LxlAZh63dMdlfDemdFJ2CCdeQ49WP
         +qMhQqhXT32zZ4PHsedEnZ414mCMXDOXtJ1D+pEuQsbDkvTNbE1nk6rf5m73XF0+Yppv
         ygVVx3ZrK3CF7mJq671ocDihNBWIAXO85dHYaaQVq+RVr/LssqVPz9CYtBjPm/oTFyTi
         WreQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046380; x=1796651180;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTBYsRT05zfMu4VxOhHHf2dyTOVZiGB0KtbTgw+Qj8s=;
        b=XtC2N1hWWEpiMWIYhI20CQHZxom4wu+a6gUGX2kQAgnEONk8u1jczi1v0ptjDnBB51
         tXSqmoMmfunoL6uCOUBiNcibZD7Fb7zP4Dql7Awh3wVlKbFiJf9H6JYPTaUdod6BuslI
         r9K8jDXquSc3+jDnq965yZ98zPwEZhXWKcHhaKCcQoGsf3lhldT9HZvwUDt656vmPBii
         p7LODCDTq+NhACGVvTtRxbQjPnn5zmP+eZY+BBuhXaNJV9VA65wLZ0sgGLQXJvVvYEfk
         wFXrHARIAbAh3N18oG0RBZiQPcV/4JtNoo0CO6XEXxXEfkgVZp06T6R7IT0k8MyRieIe
         zPyQ==
X-Gm-Message-State: APuU4Z/MJzv/RQ+CFgngN/cwWeM+ehOzhe0ylRN/q2xXQf9Sl7L1KBgE
	OF3uss85AMuWvMz9InBsQPZ2hx5gGPJHO1uXAi5zb1cmIHRZxm8dTEQoOVYiiKse
X-Gm-Gg: AZFdTZcD+QPaEOW6AQqFpIh06HT3yGliTU/lH24vM0yDb4W/R/s6yav9vX+0kv9luIw
	tHYVhrRfKCgVcHOIaoPrGGiq5cTZ81iSWjmDcFoE3xQQN0XGDHqeD85l9egrz9xntX6qP04sbEk
	ASHH+3DoOT6OKg4B7ePKmAnGzigzVXlXCNrq6wCEc4b5KdRY3c2s/3DeQAM27Qy3hb+GcaCto3t
	9dL5Fr8DcBGmBfkXszPJq9IDML5tuQI18pl7a5IXVyf0QtjH97NQWVzcm2NzzXeZ3fy0N0zzH0j
	mED/JBrTBRgj8tAOWcPqk13InPnfiIdLGWpZyDEc9+pUE9rKfldO0a7kyZM9Pig9v3P2/LRjTT+
	puJ67xxnSJAoYATMUlDNIBykiaq66oUAFTE373f+Hx+3P9+28IMuWMIHGwpj9xEe0Q0NreGh/jO
	Ig2cCHuMQh4nijwk11G9Py3koA30FFMHWFX12r7GlMVNmhBLB/N9MmMyISyNcsZjGyDh654Jk7v
	1ZVu6G7ZFl2suhtHG6OfS33HRPP6B7bzi299twZ3XxMo4KmpdDAI/a8LkEyZbtlP4+xaCL+LPzn
	QChr1N4aGdwRxm8hTcHOeMPR/yfe2fr9y5bYAXU=
X-Received: by 2002:a05:622a:e413:10b0:55c:4ffd:df8b with SMTP id d75a77b69052e-55d6fcabd6bmr423837701cf.8.1796046379578;
        Mon, 30 Nov 2026 05:46:19 -0800 (PST)
Received: from [127.0.0.1] ([20.49.63.207])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm282132461cf.21.2026.11.30.05.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:19 -0800 (PST)
Message-Id: <496e41baead69db99e25616b2648eb29833d4543.1796046376.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 30 Nov 2026 13:46:11 +0000
Subject: [PATCH v17 2/7] fetch: let --refmap apply to configured refspecs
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

"git fetch --refmap=<map> <remote>" without refspecs on the command
line dies with "--refmap option is only meaningful with command-line
refspec(s)". So there is no way to fetch what remote.<name>.fetch
normally fetches and store it somewhere else for one invocation.

Let the option apply there as well. The configured refspecs still
decide what is fetched, and the refs are stored through <map> instead
of at the destinations configured in remote.<name>.fetch. The command
line overrides the configuration, the same way refspecs given on the
command line override remote.<name>.fetch.

Tags are followed when the fetched refs end up stored somewhere, so
--refmap="" and a refmap without a destination follow none. --prune
leaves the configured destinations alone, since this fetch does not
store there. Destinations that come from the refmap are not pruned
either, the same as with refspecs on the command line.

The option is still rejected when it has nothing to map, as in "git
fetch --refmap=<map> <url>" for a URL with no refspecs configured.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/fetch-options.adoc |  9 +++--
 builtin/fetch.c                  | 30 +++++++++++++---
 t/t5510-fetch.sh                 | 60 ++++++++++++++++++++++++++++++--
 3 files changed, 90 insertions(+), 9 deletions(-)

diff --git a/Documentation/fetch-options.adoc b/Documentation/fetch-options.adoc
index 54c5c8f671..e4b9e47806 100644
--- a/Documentation/fetch-options.adoc
+++ b/Documentation/fetch-options.adoc
@@ -239,8 +239,13 @@ endif::git-pull[]
 	specified refspec (can be given more than once) to map the
 	refs to remote-tracking branches, instead of the values of
 	`remote.<name>.fetch` configuration variables for the remote
-	repository.  A ref fetched with a refspec `<src>:<dst>` with
-	non-empty `<dst>` is stored only there and is not mapped.
+	repository.  A ref fetched with a refspec `<src>:<dst>` on the
+	command line with non-empty `<dst>` is stored only there and is
+	not mapped.  Without refspecs on the command line, the
+	`remote.<name>.fetch` values still decide what is fetched, and
+	the refs are stored through the specified refspec instead of
+	at the destinations configured there.  `--prune` then leaves
+	the refs at those configured destinations alone.
 	Providing an empty _<refspec>_ to the
 	`--refmap` option causes Git to ignore the configured
 	refspecs and rely entirely on the refspecs supplied as
diff --git a/builtin/fetch.c b/builtin/fetch.c
index 0ee252e353..fe026aca1f 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -287,10 +287,19 @@ static void map_refs_without_dst(const struct ref *ref_map,
 		unmapped_tail = &(*unmapped_tail)->next;
 	}
 	for (int i = 0; i < refmap->nr; i++)
-		get_fetch_map(unmapped, &refmap->items[i], tail, 1);
+		if (refmap->items[i].dst && refmap->items[i].dst[0])
+			get_fetch_map(unmapped, &refmap->items[i], tail, 1);
 	free_refs(unmapped);
 }
 
+static void drop_destinations(struct ref *ref_map)
+{
+	for (struct ref *rm = ref_map; rm; rm = rm->next) {
+		free_one_ref(rm->peer_ref);
+		rm->peer_ref = NULL;
+	}
+}
+
 static void create_fetch_oidset(struct ref **head, struct oidset *out)
 {
 	struct ref *rm = *head;
@@ -585,8 +594,6 @@ static struct ref *get_ref_map(struct remote *remote,
 			for (i = 0; i < remote->fetch.nr; i++)
 				get_fetch_map(ref_map, &remote->fetch.items[i],
 					      &oref_tail, 1);
-	} else if (refmap.nr) {
-		die("--refmap option is only meaningful with command-line refspec(s)");
 	} else {
 		/* Use the defaults */
 		struct branch *branch = branch_get(NULL);
@@ -597,7 +604,7 @@ static struct ref *get_ref_map(struct remote *remote,
 		     (has_merge && !strcmp(branch->remote_name, remote->name)))) {
 			for (i = 0; i < remote->fetch.nr; i++) {
 				get_fetch_map(remote_refs, &remote->fetch.items[i], &tail, 0);
-				if (remote->fetch.items[i].dst &&
+				if (!refmap.nr && remote->fetch.items[i].dst &&
 				    remote->fetch.items[i].dst[0])
 					*autotags = 1;
 				if (!i && !has_merge && ref_map &&
@@ -614,6 +621,8 @@ static struct ref *get_ref_map(struct remote *remote,
 			if (has_merge &&
 			    !strcmp(branch->remote_name, remote->name))
 				add_merge_config(&ref_map, remote_refs, branch, &tail);
+		} else if (refmap.nr) {
+			die("--refmap option is only meaningful with refspec(s) to fetch");
 		} else if (!prefetch) {
 			ref_map = get_remote_ref(remote_refs, "HEAD");
 			if (!ref_map)
@@ -621,6 +630,13 @@ static struct ref *get_ref_map(struct remote *remote,
 			ref_map->fetch_head_status = FETCH_HEAD_MERGE;
 			tail = &ref_map->next;
 		}
+
+		if (refmap.nr) {
+			drop_destinations(ref_map);
+			map_refs_without_dst(ref_map, &refmap, &oref_tail);
+			if (orefs)
+				*autotags = 1;
+		}
 	}
 
 	if (tags == TAGS_SET) {
@@ -2091,10 +2107,14 @@ static int do_fetch(struct transport *transport,
 		 * We only prune based on refspecs specified
 		 * explicitly (via command line or configuration); we
 		 * don't care whether --tags was specified.
+		 *
+		 * With --refmap and no command-line refspecs, the
+		 * configured destinations are not where we store, so
+		 * they are left alone.
 		 */
 		if (rs->nr) {
 			retcode = prune_refs(&display_state, rs, transaction, ref_map);
-		} else {
+		} else if (!refmap.nr) {
 			retcode = prune_refs(&display_state, &transport->remote->fetch,
 					     transaction, ref_map);
 		}
diff --git a/t/t5510-fetch.sh b/t/t5510-fetch.sh
index 38185e192d..b21fafc5f7 100755
--- a/t/t5510-fetch.sh
+++ b/t/t5510-fetch.sh
@@ -906,10 +906,66 @@ test_expect_success 'explicit pull should update tracking' '
 	)
 '
 
-test_expect_success 'explicit --refmap is allowed only with command-line refspec' '
+test_expect_success '--refmap without command-line refspec replaces where remote.*.fetch stores' '
 	(
 		cd three &&
-		test_must_fail git fetch --refmap="*:refs/remotes/none/*"
+		git update-ref refs/remotes/origin/main base-origin-main &&
+		o=$(git rev-parse --verify refs/remotes/origin/main) &&
+		git fetch --refmap="refs/heads/*:refs/remotes/none/*" origin &&
+		n=$(git rev-parse --verify refs/remotes/origin/main) &&
+		test "$o" = "$n" &&
+		git rev-parse --verify refs/remotes/none/main
+	)
+'
+
+test_expect_success '--refmap stores remote.*.fetch entries without a destination and follows tags' '
+	test_when_finished "git tag -d refmap-followed" &&
+	test_when_finished "git -C three tag -d refmap-followed" &&
+	test_when_finished "git -C three remote remove names" &&
+	git tag refmap-followed &&
+	(
+		cd three &&
+		git remote add names .. &&
+		git config --unset-all remote.names.fetch &&
+		git config remote.names.fetch main &&
+		git fetch --refmap="refs/heads/*:refs/remotes/names/*" names &&
+		git rev-parse --verify refs/remotes/names/main &&
+		git rev-parse --verify refs/tags/refmap-followed
+	)
+'
+
+test_expect_success '--refmap without a destination stores nothing and follows no tags' '
+	test_when_finished "git tag -d refmap-unfollowed" &&
+	git tag refmap-unfollowed &&
+	(
+		cd three &&
+		git update-ref refs/remotes/origin/main base-origin-main &&
+		o=$(git rev-parse --verify refs/remotes/origin/main) &&
+		for refmap in "" refs/heads/main refs/heads/main:
+		do
+			git fetch --refmap="$refmap" origin || exit 1
+		done &&
+		n=$(git rev-parse --verify refs/remotes/origin/main) &&
+		test "$o" = "$n" &&
+		test_must_fail git rev-parse --verify refs/tags/refmap-unfollowed
+	)
+'
+
+test_expect_success '--prune with --refmap leaves the configured destinations alone' '
+	test_when_finished "git -C three update-ref -d refs/remotes/origin/stale" &&
+	(
+		cd three &&
+		git update-ref refs/remotes/origin/stale base-origin-main &&
+		git fetch --prune --refmap="refs/heads/*:refs/remotes/none/*" origin &&
+		git rev-parse --verify refs/remotes/origin/stale
+	)
+'
+
+test_expect_success '--refmap is rejected when there are no refspecs to fetch' '
+	(
+		cd three &&
+		test_must_fail git fetch --refmap="refs/heads/*:refs/remotes/none/*" .. 2>err &&
+		test_grep "only meaningful with refspec" err
 	)
 '
 
-- 
gitgitgadget

