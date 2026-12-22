Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980392;
	b=TfIWJRHGCtGYR7+BKMwqZ8/hRk6IhZxCu+q2pjFiUW6qyKT3znljr0vVCdPclMOCYCzi
	 8T6NyBN/6t/nAbfZVgIM5dJ88hwn7YS9z8zdng4R7LQUWmGv7yipwe2Nyu8Tmg4wSeIwV
	 zy/YtmxCZz2FbheIy2qb8Q4ZEFCsTTYkOCroRAWwUPa+MQsujxu912gUvrM2JxneIVhA1
	 bcnUmN45c6aFLFSrdR0zVHCNfWQo+Q17HW7Lyksq2/9Oexezydaw7MEcF9AjdbTkK5Ami
	 R9Ec8Api95IZ6oI40s6Oq0svGx8g0e6BPDwA5hbMwH8E8ycJc9hJ1JbDjz3YrNxl5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=YnWOxuIqsZ6eKN8DwCrHeIDyw0MxUNahTeTwyfxHAVM=;
	b=RwfbFQfTbEPW8WfpgKp0yc7WS6nxB0WhmC8dpGeQT+tc/5Nyd/rGqUnYJL67t2BlCgxs
	 SzcUq5lXRhnPC62pJijZgHrV21O09++T9l7PLL/tTWNxRC2ebQpu6sXk4xgbUc7l3YWkf
	 qtmMS5pCu3fg4mLVYUA3VI9qubpor18mGdqeDu64AJf4SprwfsC6EPNbMPDk4UGnbpCKC
	 o2HQmNmj8YqasXiNZF2OBKxW5wYrRfbfAh4ScoP9SFAVJ96WRDR5Mib/5vJXmqD1g+8xr
	 zScQelL36THkjW11hOMb0U3fGKIwRLqw466RH+O0SSZObJ1whtr22FpMCMNugJYcEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX5cIEmn;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0DD606A688
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0DD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX5cIEmn
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-95302c86c24so138571985a.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980390; x=1798585190; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YnWOxuIqsZ6eKN8DwCrHeIDyw0MxUNahTeTwyfxHAVM=;
        b=oX5cIEmn0UAiCNc8/olfFhucMMkbHAeV4E4VnbTBt83zFRZAfsAXmZ7GzJzLtlUzgY
         dXAF63rA+chhAPe+XdtwJeMeBd1jVWPAAvLAFTwmS4b+6xKv7tcGcPjAiHuVC3WvQXTJ
         ok2rTpXNnpFLIg5L8NGwqxKeseVoJSYgQuf70TU8bGpEmIbkeoMCrss+LhQX+nng+/26
         phe44YOLdPEDAMUNX2jVrfNhH7B/zYy7qLEl8+DRlcCllyXyBoQs8bWZtS5dobsCnqfX
         ZmUnIO1s58JuTpSIbmOdZ57mHp2uzwgurxlTp24+5d1JxqSU/eCyVhgViQy2hdz5ucG/
         hfsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980390; x=1798585190;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YnWOxuIqsZ6eKN8DwCrHeIDyw0MxUNahTeTwyfxHAVM=;
        b=loe0su6T3vqp1tEN7NYeaWxJ5quk88q0/30+Xvv65PbJPjH87doB0TVJ9Q2x+fN940
         fsuQFUxs7S8zA2XahjF4/n7jZ2Tz/zTOrNrClIn3MqYneDyR4s7dqtQksdkBJDK9txkL
         2PmWxyOXBC/d3RJg/3R5V/j60bXqq8hCwnbdcPicue0u9TWahev/nvD/kgDH6jfa0j0C
         c6pUykCOWj0/daV753yPVpaN87fV1Yc+7+rPM16ySdUhHZvQSMOaaFqFzefhTtiiK099
         Ep7rEuqR1+BI8Rg7F3E7qstVPCXS8IZ8x6rQr5KkqjPxlSLYhv6uA+Qz8GDcVA0qgAhe
         Ym5Q==
X-Gm-Message-State: AB4q+uEAyN1utxY6PpY5m2hB7tMDwV6EexGd9O1Mg4kB5Z5LSzBqodSI
	SeC8+qBXZSNZdLE1PgqkhAHUZXnWnuYEb+wpbXNSneCQznW6mfHjmUeWbOdbZ4zZ
X-Gm-Gg: AZFdTZfvnH4/IZhIEVnFPBJzJMWCyDdb9ztRt55Qy8Rf+0M6khCwsPZGKFbCUHjZ6Nf
	n9gbLWKJaG5VMElbuvmgwQ7VxlFKjcTF7iFfii1QWtckCPryipF7jaGtbimRYEc1NB9EhRZ0DgO
	5gOr+s/gnOJzHCq9cO00FAG/a8fIWSMBUydPlf2IK4N/JWnhRy0QsAVhB5IrriipmOZy137Zwnr
	81B0gkb9hh/4atwqO6f33JF7XJa/3Vk2ejrnjLs3IQJ73kQ6fbakv853NE04dxqOcxgxEVW8KoR
	ofYlbcn6VtJiSFyrCcUKMWnSaYtA4i7OoLLe4KexEIzs7V4GYMT3BcIgz6d852KaNnek9s4DaYs
	Exu+gCcaAjXyzrn3zxc2wdMCjTgPm9nvK9FAOCpt95woIq8xH2seZoFge0jy0pRaGUiSqJ6Cn61
	ZJBG2RqGfH1b4vobF0DzDknZw8I9lEJheg2s1wFCRthbOjCN9VexZqRVO6DWPl3xz4VHUJUU8/b
	lI1VQWA9gu5R6I+B0DO2AemU13720RwD5U0ZoEzpUiSrlRd7Lcfi+ItpTXyCM34M8RaFDBC5E+9
	KIWuHYptHszqgtSV7JHFFEgaYzcPy8gPoP8yJn+nq6LL29OGjC4Nc5MR
X-Received: by 2002:a05:620a:c41:b0:94a:11fe:4d50 with SMTP id af79cd13be357-9562c6c7638mr599771985a.44.1797980390246;
        Tue, 22 Dec 2026 14:59:50 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm934425785a.32.2026.12.22.14.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:49 -0800 (PST)
Message-Id: <c712f718e70633c768af752b83e7ead0207ea0c1.1797980386.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:42 +0000
Subject: [PATCH v18 3/7] fetch: add remote.<name>.fetchRefmap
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

Add a per-remote config variable, remote.<name>.fetchRefmap, that
provides the default value for --refmap the same way
remote.<name>.fetch already provides the default refspecs to fetch.
--refmap on the command line overrides it.

The refmap only says where fetched refs are stored. Configuring it
does not change what a fetch without refspecs fetches.

When remote.<name>.fetch is also configured, it still decides what to
fetch. Its entries without a destination are stored through the
refmap, and an entry with its own destination is stored only there.
This lets a remote name only a few branches and store them all
through one refmap:

    [remote "cabal"]
        fetch = master
        fetch = next
        fetch = seen
        fetchRefmap = +refs/heads/*:refs/remotes/cabal/*

Tags are followed for refs stored through the refmap, the same as
for refs stored through remote.<name>.fetch. With --prefetch the
refmap's destinations move under refs/prefetch/ in the same way, and
an empty refmap stays empty.

Looking up the remote-tracking branch for a remote branch, as
@{upstream} and "git branch --track" do, falls back to the refmap when
remote.<name>.fetch has no match, so that these work for such
branches too. A branch excluded by a negative refspec in
remote.<name>.fetch stays excluded.

"git remote rename" warns "Not updating non-default fetch refspec"
for every entry of remote.<name>.fetch without a destination, like
the ones in the example above, although they have nothing to update.
Stop warning about those. Move the remote-tracking branches stored
through the refmap and point the refmap at the new name, the same as
for remote.<name>.fetch.

Let "git remote show" list the branches stored through the refmap as
tracked, with or without -n.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/config/remote.adoc |   9 ++
 Documentation/fetch-options.adoc |   3 +
 builtin/fetch.c                  |  78 +++++++----
 builtin/remote.c                 |  86 ++++++++----
 remote.c                         |  20 ++-
 remote.h                         |   6 +
 t/t5510-fetch.sh                 | 218 +++++++++++++++++++++++++++++++
 7 files changed, 367 insertions(+), 53 deletions(-)

diff --git a/Documentation/config/remote.adoc b/Documentation/config/remote.adoc
index 3a20d0f752..c088d6257d 100644
--- a/Documentation/config/remote.adoc
+++ b/Documentation/config/remote.adoc
@@ -33,6 +33,15 @@ remote.<name>.fetch::
 	The default set of "refspec" for linkgit:git-fetch[1]. See
 	linkgit:git-fetch[1].
 
+remote.<name>.fetchRefmap::
+	The default value of the `--refmap` option, used to map refs being
+	fetched to remote-tracking refs to store, the same way
+	`remote.<name>.fetch` does for an explicit refspec.
+	`remote.<name>.fetch`, if also configured, still decides what is
+	fetched, and an entry there with its own destination is stored
+	only at that destination. See the `--refmap` entry in
+	linkgit:git-fetch[1].
+
 remote.<name>.push::
 	The default set of "refspec" for linkgit:git-push[1]. See
 	linkgit:git-push[1].
diff --git a/Documentation/fetch-options.adoc b/Documentation/fetch-options.adoc
index e4b9e47806..aed38790bb 100644
--- a/Documentation/fetch-options.adoc
+++ b/Documentation/fetch-options.adoc
@@ -251,6 +251,9 @@ endif::git-pull[]
 	refspecs and rely entirely on the refspecs supplied as
 	command-line arguments. See section on "Configured Remote-tracking
 	Branches" for details.
++
+`remote.<name>.fetchRefmap` provides the default value for this option, the
+same way `remote.<name>.fetch` provides the default refspecs to fetch.
 
 `-t`::
 `--tags`::
diff --git a/builtin/fetch.c b/builtin/fetch.c
index fe026aca1f..53957e6b18 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -487,6 +487,29 @@ static void find_non_local_tags(const struct ref *refs,
 	oidset_clear(&fetch_oids);
 }
 
+static void move_dst_to_prefetch(struct refspec_item *item)
+{
+	struct strbuf new_dst = STRBUF_INIT;
+	char *old_dst = item->dst;
+	const char *sub = NULL;
+
+	strbuf_addstr(&new_dst, ref_namespace[NAMESPACE_PREFETCH].ref);
+
+	/*
+	 * If old_dst starts with "refs/", then place
+	 * sub after that prefix. Otherwise, start at
+	 * the beginning of the string.
+	 */
+	if (!skip_prefix(old_dst, "refs/", &sub))
+		sub = old_dst;
+	strbuf_addstr(&new_dst, sub);
+
+	item->dst = strbuf_detach(&new_dst, NULL);
+	item->force = 1;
+
+	free(old_dst);
+}
+
 static void filter_prefetch_refspec(struct refspec *rs)
 {
 	int i;
@@ -495,10 +518,6 @@ static void filter_prefetch_refspec(struct refspec *rs)
 		return;
 
 	for (i = 0; i < rs->nr; i++) {
-		struct strbuf new_dst = STRBUF_INIT;
-		char *old_dst;
-		const char *sub = NULL;
-
 		if (rs->items[i].negative)
 			continue;
 		if (!rs->items[i].dst ||
@@ -516,23 +535,18 @@ static void filter_prefetch_refspec(struct refspec *rs)
 			continue;
 		}
 
-		old_dst = rs->items[i].dst;
-		strbuf_addstr(&new_dst, ref_namespace[NAMESPACE_PREFETCH].ref);
-
-		/*
-		 * If old_dst starts with "refs/", then place
-		 * sub after that prefix. Otherwise, start at
-		 * the beginning of the string.
-		 */
-		if (!skip_prefix(old_dst, "refs/", &sub))
-			sub = old_dst;
-		strbuf_addstr(&new_dst, sub);
+		move_dst_to_prefetch(&rs->items[i]);
+	}
+}
 
-		rs->items[i].dst = strbuf_detach(&new_dst, NULL);
-		rs->items[i].force = 1;
+static void filter_prefetch_refmap(struct refspec *refmap)
+{
+	if (!prefetch)
+		return;
 
-		free(old_dst);
-	}
+	for (int i = 0; i < refmap->nr; i++)
+		if (refmap->items[i].dst && refmap->items[i].dst[0])
+			move_dst_to_prefetch(&refmap->items[i]);
 }
 
 static struct ref *get_ref_map(struct remote *remote,
@@ -544,6 +558,12 @@ static struct ref *get_ref_map(struct remote *remote,
 	struct ref *rm;
 	struct ref *ref_map = NULL;
 	struct ref **tail = &ref_map;
+	/*
+	 * The --refmap command line option, if given, takes precedence
+	 * over remote.<name>.fetchRefmap.
+	 */
+	struct refspec *effective_refmap =
+		refmap.nr ? &refmap : remote ? &remote->refmap : NULL;
 
 	/* opportunistically-updated references: */
 	struct ref *orefs = NULL, **oref_tail = &orefs;
@@ -554,6 +574,8 @@ static struct ref *get_ref_map(struct remote *remote,
 	filter_prefetch_refspec(rs);
 	if (remote)
 		filter_prefetch_refspec(&remote->fetch);
+	if (effective_refmap)
+		filter_prefetch_refmap(effective_refmap);
 
 	if (rs->nr) {
 		for (i = 0; i < rs->nr; i++) {
@@ -586,10 +608,11 @@ static struct ref *get_ref_map(struct remote *remote,
 		 * opportunistic entries with FETCH_HEAD_IGNORE.
 		 *
 		 * A refspec that names its own destination is not
-		 * mapped through --refmap.
+		 * mapped through the refmap.
 		 */
-		if (refmap.nr)
-			map_refs_without_dst(ref_map, &refmap, &oref_tail);
+		if (effective_refmap && effective_refmap->nr)
+			map_refs_without_dst(ref_map, effective_refmap,
+					     &oref_tail);
 		else
 			for (i = 0; i < remote->fetch.nr; i++)
 				get_fetch_map(ref_map, &remote->fetch.items[i],
@@ -631,12 +654,13 @@ static struct ref *get_ref_map(struct remote *remote,
 			tail = &ref_map->next;
 		}
 
-		if (refmap.nr) {
+		if (refmap.nr)
 			drop_destinations(ref_map);
-			map_refs_without_dst(ref_map, &refmap, &oref_tail);
-			if (orefs)
-				*autotags = 1;
-		}
+		if (effective_refmap && effective_refmap->nr)
+			map_refs_without_dst(ref_map, effective_refmap,
+					     &oref_tail);
+		if (orefs)
+			*autotags = 1;
 	}
 
 	if (tags == TAGS_SET) {
diff --git a/builtin/remote.c b/builtin/remote.c
index fb7e5b114f..f69235b572 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -389,6 +389,15 @@ struct ref_states {
 	.push = STRING_LIST_INIT_DUP, \
 }
 
+static bool stored_through_refmap(struct remote *remote, const char *refname)
+{
+	char *dst = apply_refspecs(&remote->refmap, refname);
+	bool stored = dst && refs_ref_exists(get_main_ref_store(the_repository), dst);
+
+	free(dst);
+	return stored;
+}
+
 static int get_ref_states(const struct ref *remote_refs, struct ref_states *states)
 {
 	struct ref *fetch_map = NULL, **tail = &fetch_map;
@@ -403,11 +412,17 @@ static int get_ref_states(const struct ref *remote_refs, struct ref_states *stat
 	for (ref = fetch_map; ref; ref = ref->next) {
 		if (refname_matches_negative_refspec_item(ref->name, &states->remote->fetch))
 			string_list_append(&states->skipped, abbrev_branch(ref->name));
-		else if (!ref->peer_ref || !refs_ref_exists(get_main_ref_store(the_repository), ref->peer_ref->name))
+		else if (ref->peer_ref ?
+			 !refs_ref_exists(get_main_ref_store(the_repository), ref->peer_ref->name) :
+			 !stored_through_refmap(states->remote, ref->name))
 			string_list_append(&states->new_refs, abbrev_branch(ref->name));
 		else
 			string_list_append(&states->tracked, abbrev_branch(ref->name));
 	}
+	for (const struct ref *rm = remote_refs; rm; rm = rm->next)
+		if (stored_through_refmap(states->remote, rm->name) &&
+		    !refname_matches_negative_refspec_item(rm->name, &states->remote->fetch))
+			string_list_append(&states->tracked, abbrev_branch(rm->name));
 	stale_refs = get_stale_heads(&states->remote->fetch, fetch_map);
 	for (ref = stale_refs; ref; ref = ref->next) {
 		struct string_list_item *item =
@@ -420,6 +435,7 @@ static int get_ref_states(const struct ref *remote_refs, struct ref_states *stat
 	string_list_sort(&states->new_refs);
 	string_list_sort(&states->skipped);
 	string_list_sort(&states->tracked);
+	string_list_remove_duplicates(&states->tracked, 0);
 	string_list_sort(&states->stale);
 
 	return 0;
@@ -759,6 +775,39 @@ out:
 	return error;
 }
 
+static void rename_refspec_destinations(const char *key,
+					const struct refspec *rs,
+					const struct rename_info *rename,
+					const char *old_remote_context)
+{
+	struct strbuf buf = STRBUF_INIT;
+
+	if (!rs->nr)
+		return;
+
+	repo_config_set_multivar(the_repository, key, NULL, NULL, CONFIG_FLAGS_MULTI_REPLACE);
+	for (int i = 0; i < rs->nr; i++) {
+		char *ptr;
+
+		strbuf_reset(&buf);
+		strbuf_addstr(&buf, rs->items[i].raw);
+		ptr = strstr(buf.buf, old_remote_context);
+		if (ptr) {
+			strbuf_splice(&buf,
+				      ptr-buf.buf + strlen(":refs/remotes/"),
+				      strlen(rename->old_name), rename->new_name,
+				      strlen(rename->new_name));
+		} else if (rs->items[i].dst && *rs->items[i].dst)
+			warning(_("Not updating non-default fetch refspec\n"
+				  "\t%s\n"
+				  "\tPlease update the configuration manually if necessary."),
+				buf.buf);
+
+		repo_config_set_multivar(the_repository, key, buf.buf, "^$", 0);
+	}
+	strbuf_release(&buf);
+}
+
 static int migrate_file(struct remote *remote)
 {
 	struct strbuf buf = STRBUF_INIT;
@@ -910,6 +959,9 @@ static int mv(int argc, const char **argv, const char *prefix,
 	for (int i = 0; i < oldremote->fetch.nr && !refspecs_need_update; i++)
 		refspecs_need_update = !!strstr(oldremote->fetch.items[i].raw,
 						old_remote_context.buf);
+	for (int i = 0; i < oldremote->refmap.nr && !refspecs_need_update; i++)
+		refspecs_need_update = !!strstr(oldremote->refmap.items[i].raw,
+						old_remote_context.buf);
 
 	if (refspecs_need_update) {
 		struct refs_for_each_ref_options opts = {
@@ -942,30 +994,14 @@ static int mv(int argc, const char **argv, const char *prefix,
 		}
 	}
 
-	if (oldremote->fetch.nr) {
-		strbuf_reset(&buf);
-		strbuf_addf(&buf, "remote.%s.fetch", rename.new_name);
-		repo_config_set_multivar(the_repository, buf.buf, NULL, NULL, CONFIG_FLAGS_MULTI_REPLACE);
-		for (int i = 0; i < oldremote->fetch.nr; i++) {
-			char *ptr;
-
-			strbuf_reset(&buf2);
-			strbuf_addstr(&buf2, oldremote->fetch.items[i].raw);
-			ptr = strstr(buf2.buf, old_remote_context.buf);
-			if (ptr) {
-				strbuf_splice(&buf2,
-					      ptr-buf2.buf + strlen(":refs/remotes/"),
-					      strlen(rename.old_name), rename.new_name,
-					      strlen(rename.new_name));
-			} else
-				warning(_("Not updating non-default fetch refspec\n"
-					  "\t%s\n"
-					  "\tPlease update the configuration manually if necessary."),
-					buf2.buf);
-
-			repo_config_set_multivar(the_repository, buf.buf, buf2.buf, "^$", 0);
-		}
-	}
+	strbuf_reset(&buf);
+	strbuf_addf(&buf, "remote.%s.fetch", rename.new_name);
+	rename_refspec_destinations(buf.buf, &oldremote->fetch, &rename,
+				    old_remote_context.buf);
+	strbuf_reset(&buf);
+	strbuf_addf(&buf, "remote.%s.fetchRefmap", rename.new_name);
+	rename_refspec_destinations(buf.buf, &oldremote->refmap, &rename,
+				    old_remote_context.buf);
 
 	read_branches();
 	for (size_t i = 0; i < branch_list.nr; i++) {
diff --git a/remote.c b/remote.c
index ba377efae8..649606abe1 100644
--- a/remote.c
+++ b/remote.c
@@ -153,6 +153,7 @@ static struct remote *make_remote(struct remote_state *remote_state,
 	ret->name = xstrndup(name, len);
 	refspec_init_push(&ret->push, the_hash_algo);
 	refspec_init_fetch(&ret->fetch, the_hash_algo);
+	refspec_init_fetch(&ret->refmap, the_hash_algo);
 	string_list_init_dup(&ret->server_options);
 	string_list_init_dup(&ret->negotiation_restrict);
 	string_list_init_dup(&ret->negotiation_include);
@@ -177,6 +178,7 @@ static void remote_clear(struct remote *remote)
 
 	refspec_clear(&remote->push);
 	refspec_clear(&remote->fetch);
+	refspec_clear(&remote->refmap);
 
 	free((char *)remote->receivepack);
 	free((char *)remote->uploadpack);
@@ -540,6 +542,12 @@ static int handle_config(const char *key, const char *value,
 			return -1;
 		refspec_append(&remote->fetch, v);
 		free(v);
+	} else if (!strcmp(subkey, "fetchrefmap")) {
+		char *v;
+		if (git_config_string(&v, key, value))
+			return -1;
+		refspec_append(&remote->refmap, v);
+		free(v);
 	} else if (!strcmp(subkey, "receivepack")) {
 		char *v;
 		if (git_config_string(&v, key, value))
@@ -1004,7 +1012,17 @@ void ref_push_report_free(struct ref_push_report *report)
 
 int remote_find_tracking(struct remote *remote, struct refspec_item *refspec)
 {
-	return refspec_find_match(&remote->fetch, refspec);
+	char **result = refspec->src ? &refspec->dst : &refspec->src;
+
+	if (remote->fetch.nr && !refspec_find_match(&remote->fetch, refspec))
+		return 0;
+	if (refspec_find_match(&remote->refmap, refspec))
+		return -1;
+	if (refname_matches_negative_refspec_item(refspec->src, &remote->fetch)) {
+		FREE_AND_NULL(*result);
+		return -1;
+	}
+	return 0;
 }
 
 static struct ref *alloc_ref_with_prefix(const char *prefix, size_t prefixlen,
diff --git a/remote.h b/remote.h
index 2a0bf416d9..60ec0f30e3 100644
--- a/remote.h
+++ b/remote.h
@@ -90,6 +90,12 @@ struct remote {
 
 	struct refspec fetch;
 
+	/*
+	 * How to map refs fetched without an explicit destination into our
+	 * own namespace, the same as the --refmap command line option.
+	 */
+	struct refspec refmap;
+
 	/*
 	 * The setting for whether to fetch tags (as a separate rule from the
 	 * configured refspecs);
diff --git a/t/t5510-fetch.sh b/t/t5510-fetch.sh
index b21fafc5f7..8730bf9ad1 100755
--- a/t/t5510-fetch.sh
+++ b/t/t5510-fetch.sh
@@ -995,6 +995,224 @@ test_expect_success '--refmap is not applied to a refspec with a destination' '
 	)
 '
 
+test_expect_success 'remote.*.fetchRefmap acts like --refmap on the command line' '
+	test_when_finished "git -C three config --unset remote.origin.fetchRefmap" &&
+	git branch -f side &&
+	git -C three config remote.origin.fetchRefmap \
+		"refs/heads/*:refs/remotes/other/*" &&
+	(
+		cd three &&
+		git update-ref refs/remotes/origin/main base-origin-main &&
+		o=$(git rev-parse --verify refs/remotes/origin/main) &&
+		git fetch origin main &&
+		n=$(git rev-parse --verify refs/remotes/origin/main) &&
+		test "$o" = "$n" &&
+		test_must_fail git rev-parse --verify refs/remotes/origin/side &&
+		git rev-parse --verify refs/remotes/other/main
+	)
+'
+
+check_fetched_refs () {
+	git for-each-ref --format="%(refname)" refs/remotes/ >actual &&
+	cat >expect &&
+	test_cmp expect actual
+}
+
+setup_refmap_repos () {
+	test_when_finished "rm -fr fetch-refmap-upstream downstream" &&
+	git init -b "$1" fetch-refmap-upstream &&
+	test_commit -C fetch-refmap-upstream base &&
+	shift &&
+	for branch
+	do
+		git -C fetch-refmap-upstream branch "$branch" || return 1
+	done &&
+	git init downstream &&
+	(
+		cd downstream &&
+		git remote add cabal ../fetch-refmap-upstream &&
+		git config --unset-all remote.cabal.fetch &&
+		git config remote.cabal.fetchRefmap \
+			"+refs/heads/*:refs/remotes/cabal/*"
+	)
+}
+
+test_expect_success 'remote.<name>.fetchRefmap without tracking (baseline)' '
+	setup_refmap_repos main other &&
+	(
+		cd downstream &&
+
+		# Nothing tracked, nothing fetched, no error.
+		git fetch cabal &&
+		check_fetched_refs <<-\EOF &&
+		EOF
+
+		# An ordinary remote.<name>.fetch still decides what is
+		# fetched and where it is stored.
+		git config remote.cabal.fetch "+refs/heads/*:refs/remotes/cabal/*" &&
+		git fetch cabal &&
+		check_fetched_refs <<-\EOF
+		refs/remotes/cabal/HEAD
+		refs/remotes/cabal/main
+		refs/remotes/cabal/other
+		EOF
+	)
+'
+
+test_expect_success 'remote.<name>.fetchRefmap stores branches named in remote.<name>.fetch' '
+	setup_refmap_repos master next seen other &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch master &&
+		git config --add remote.cabal.fetch next &&
+		git config --add remote.cabal.fetch seen &&
+		git fetch cabal &&
+		check_fetched_refs <<-\EOF &&
+		refs/remotes/cabal/HEAD
+		refs/remotes/cabal/master
+		refs/remotes/cabal/next
+		refs/remotes/cabal/seen
+		EOF
+		git rev-parse --verify refs/tags/base &&
+		git branch --track topic cabal/next &&
+		echo refs/remotes/cabal/next >expect &&
+		git rev-parse --symbolic-full-name topic@{upstream} >actual &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success '--refmap on the command line overrides remote.<name>.fetchRefmap' '
+	setup_refmap_repos master next &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch master &&
+		git fetch --refmap="refs/heads/*:refs/remotes/other/*" cabal &&
+		check_fetched_refs <<-\EOF
+		refs/remotes/other/master
+		EOF
+	)
+'
+
+test_expect_success '--prefetch keeps an empty --refmap empty' '
+	setup_refmap_repos master &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch \
+			"+refs/heads/*:refs/remotes/cabal/*" &&
+		git fetch --prefetch --refmap= cabal &&
+		git for-each-ref refs/prefetch refs/remotes >actual &&
+		test_must_be_empty actual
+	)
+'
+
+test_expect_success '--prefetch keeps an empty remote.<name>.fetchRefmap empty' '
+	setup_refmap_repos master &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch \
+			"+refs/heads/*:refs/remotes/cabal/*" &&
+		git config remote.cabal.fetchRefmap "" &&
+		git fetch --prefetch cabal master:refs/remotes/custom/master &&
+		git for-each-ref --format="%(refname)" refs/prefetch refs/remotes >actual &&
+		echo refs/prefetch/remotes/custom/master >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'remote.<name>.fetchRefmap is not applied to a remote.<name>.fetch entry with a destination' '
+	setup_refmap_repos master next &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch \
+			"+refs/heads/master:refs/remotes/custom/master" &&
+		git config --add remote.cabal.fetch next &&
+		git fetch cabal &&
+		check_fetched_refs <<-\EOF
+		refs/remotes/cabal/next
+		refs/remotes/custom/master
+		EOF
+	)
+'
+
+test_expect_success 'remote.<name>.fetchRefmap is not applied to a command-line refspec with a destination' '
+	setup_refmap_repos master next &&
+	(
+		cd downstream &&
+		git fetch cabal master:refs/remotes/custom/master next &&
+		check_fetched_refs <<-\EOF
+		refs/remotes/cabal/next
+		refs/remotes/custom/master
+		EOF
+	)
+'
+
+test_expect_success 'remote.<name>.fetchRefmap tracks a branch outside remote.<name>.fetch' '
+	setup_refmap_repos main other &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch \
+			"+refs/heads/main:refs/remotes/cabal/main" &&
+		git fetch cabal other &&
+		git branch --track topic cabal/other &&
+		test_cmp_config cabal branch.topic.remote &&
+		test_cmp_config refs/heads/other branch.topic.merge &&
+		echo refs/remotes/cabal/other >expect &&
+		git rev-parse --symbolic-full-name topic@{upstream} >actual &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'remote.<name>.fetchRefmap does not track a branch excluded by remote.<name>.fetch' '
+	setup_refmap_repos main secret &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch \
+			"+refs/heads/*:refs/remotes/cabal/*" &&
+		git config --add remote.cabal.fetch "^refs/heads/secret" &&
+		git fetch cabal secret &&
+		git rev-parse --verify refs/remotes/cabal/secret &&
+		test_must_fail git branch --track topic cabal/secret 2>err &&
+		test_grep "not a branch" err
+	)
+'
+
+test_expect_success 'git remote rename moves the refs stored through remote.<name>.fetchRefmap' '
+	setup_refmap_repos main other &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch main &&
+		git fetch cabal other &&
+		git branch --track topic cabal/other &&
+		git remote rename cabal clique 2>err &&
+		test_grep ! "Not updating" err &&
+		test_cmp_config main remote.clique.fetch &&
+		test_cmp_config "+refs/heads/*:refs/remotes/clique/*" \
+			remote.clique.fetchRefmap &&
+		check_fetched_refs <<-\EOF &&
+		refs/remotes/clique/other
+		EOF
+		echo refs/remotes/clique/other >expect &&
+		git rev-parse --symbolic-full-name topic@{upstream} >actual &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success 'git remote show lists the branches stored through remote.<name>.fetchRefmap' '
+	setup_refmap_repos main other unfetched &&
+	(
+		cd downstream &&
+		git config --add remote.cabal.fetch main &&
+		git fetch cabal other &&
+		git remote show cabal >output &&
+		test_grep "main  *new (next fetch will store in remotes/cabal)" output &&
+		test_grep "other  *tracked" output &&
+		test_grep ! unfetched output &&
+		git fetch cabal &&
+		git remote show cabal >output &&
+		test_grep "main  *tracked" output
+	)
+'
+
 test_expect_success 'explicitly empty --refmap option disables remote.*.fetch' '
 	git branch -f side &&
 	(
-- 
gitgitgadget

