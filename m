Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980391;
	b=a5SWlhmw9R2bucUe4D4cc1K2Oc84bDTPg6Fa0IldCEUc1yMI7+D66ZGI8G5YOL1b80p5
	 AwVXToP41ouDWpODRncRg6aOlclInj8XODFbmKi4wmmu8+/Yuggorq1kk1MXM4W3fMNDL
	 SJNhD9J+tqkGvd1LO+imO60Yc90pAT7JcDwmi82bRUbuu/QWcGe/b4ddp9Mk7XY+6avZN
	 JKREhVzNZyHMPmXCBLAZ/jQkrpieg5JhkoKYzX3Rp/OK0m0120L2PTAnBlGG+qQ6/qq0K
	 X50aQIrQ/0SQNIRRzHyv//E64xGVUtZHR9M6niy2hCTRHVqtCuArV7VTasKT+DQF01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=TTBYsRT05zfMu4VxOhHHf2dyTOVZiGB0KtbTgw+Qj8s=;
	b=w65oosLfttQBA+0GEHpJwaRuXE6dMv5aLCR06PYXA6KHxsbl0RWA42UFj0dpGtZb5Vq4
	 YyWy0Rk6jpUg0U2rZXpAdooOeU7WrV/FbW/YpvzzH1p41X3Ug7p+NkEh+gDIAyXqCSj63
	 jo0iaB2g2UAzQUavIcbDGv+toxE2N4wXLDnwNoOlqM782wlyfUtAIyeKt+tjI7lYyGctv
	 dKCs17EPyb8OrfZCqJwxgzGUTBF85bsOAyf8ICDXjmPHrfjU+HscBKHqL2LCfRRKvdcmc
	 SuIcCn4rR9EsPI12TXR6N/nO2HYwh06EHZq6AfCfLEatIyHNnZJSI/jE2O9vYU1oLlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyWJXPFQ;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75254606A336
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75254606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyWJXPFQ
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-924bb787515so10014136d6.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980390; x=1798585190; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TTBYsRT05zfMu4VxOhHHf2dyTOVZiGB0KtbTgw+Qj8s=;
        b=dyWJXPFQqn3rio2KA4fY7SGFWSI9NoeJVap7cjvqacJi9yVdQUVL5OCljS0R54y+DK
         5JkuCsWgMsSKn6fFAlZfdM+WrpXwcpQ0RDAAe9YgsHzNAlq8QGhytQ773gHhtKlMILSm
         AencekNq5lGQKGYs0Dj0/QdPu8TA2N0qsKG8zQRrJxu6giKjpSAZo2vqF3gfpsmD4sSm
         fuYsk1yb9MPETSfRye97F2PO56OelioyunvOjHDnPSzDPwXlCpBvn72vFuxxytKQmnwx
         WHSmSIgBHZUqCl4+YZVQc2/8IPFSOVzR2gc4gyeMtg/9rzYyM0wbW9pLYwLa4TMYWmKR
         5Hlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980390; x=1798585190;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTBYsRT05zfMu4VxOhHHf2dyTOVZiGB0KtbTgw+Qj8s=;
        b=pKrHuD9eYvwIqUr8+OpXa8RmZnWX/dw8HOGKL6Tb5iZJCOUwQVh2UKwxFexZCNlDup
         EBPYWQoK0IFK26QJ8y8oyKAlYo5a/2f5nxrMi3k9dZV19Knpw1eOWQoSigKiaS8Kx9Dx
         gczRH/rAUH0TCycH6LRwzKJB9y0IrScP1O/oTeVWDXw6nrvz9cIwzdfeA66L7RT6v08e
         IFFT8Fjh38D6KJtqSstaXboFTzUqXLFdSQa3mKJkO6DnlYXohP85PxeYfZd+QEV/82H0
         1UfqRNE87c0LLw3qb075q10SWdEr/Pixi0ecsEZmr02YmiJZWRgfepZzU80Vq/1OWmWD
         wPxA==
X-Gm-Message-State: AB4q+uEhLyO+wSG2UNLnk+xJVHMprcbmtgQY39D2zwO/0X2R1xmgW6tx
	mxOI+REJDnK9xOiHFxtdh9EvFaq5NLmjppgUUcjpQYndUSYki6/UywE/FtEc+TXU
X-Gm-Gg: AZFdTZcm6xEH+aMW7Or6EfbQ+9X+fpddLUYIFH/sUiPVMv4GZ2MW3mbt8ykN7kwGJN2
	JfpoiMFMTab1q3CF0Klv6OBqavu4rGnHCLnp7n6vUuUu2shtYLCPkXgNaZ80Re6NBFLwdiy8dDq
	b3RduEVlAO80qhSjty7oYLujLSi+N/Y8I0MNkdKXwddz/ngbF537/YwZlYcNvf+/ztA6CEO1G4j
	CJClJRMCPkfB/RGbXA7c5hUA04w0dH1RTzUDXIvxuy7ZNFXBjbTGN+NnqkAfZF+Dd5bUSoK7MHI
	skY8rdQHStipF3AAPF8OjYRJyMIKUaBNqg6nhzqZR282JgES4vJ9xW42TP33vb7k6GzY8Z7Ug0r
	XC88UqUv/xPv+TFeuznOeiyKMg4nt8z/UYcMFCRDyrihYQ8hGTNxVXXQH8T0KqFF41YWEjC+MB2
	2GvGX1kClZYYzzMMtGbXtIvkC9SVzJsz7eu6pheuotH0ffKXy/1l32qudivqXeQ9u1dSd4yGRca
	xFk2Oi5DMFVbwZGMuzpx3AAhD5xSb2B+iAXBoHEm4I1bmptoERDF7ZN6xUunTMsFnUOYTl6lLef
	EspmynxkRSiDqKW1OEFdVRP1KHC6aMRKEIpcpny8OSzXSh4iTp5zIEr4SQ==
X-Received: by 2002:a05:6214:19cb:b0:921:7897:493f with SMTP id 6a1803df08f44-9249fc72357mr71858466d6.20.1797980389310;
        Tue, 22 Dec 2026 14:59:49 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm91205326d6.36.2026.12.22.14.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:48 -0800 (PST)
Message-Id: <422090274d59b43a0cc367ca93ad619ba88fa15e.1797980386.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:41 +0000
Subject: [PATCH v18 2/7] fetch: let --refmap apply to configured refspecs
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

