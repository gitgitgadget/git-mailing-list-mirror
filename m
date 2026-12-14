Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253801;
	b=BA3dNc77qfWuGh27m0kObZhQf+68UAzhRBBtGc3+Y+9iXQl4IRTnrAdjEfe2ohG0FQhF
	 kH68+dmT8TWNBM1yeFOHqwXNdxMNvl2+pYlGc8bMalt7AG4ZJvl08YsXDdLVNZf1tHG3N
	 e3qWwVC9HMJnW4OoqcskXyN4tXUgKEph2f3phzvfK8OkPq5bwGCCdKr4XDbs+akwPx5jx
	 fLlJQAYYTAgCB9Qk57oUosJzfAglWvshGR+sW4k1V9VAcxHxv96IY1dPkccORYEpHUHcG
	 sLGEYm6bgHFEViGonHA1yhhiJ8aZli6mnfZSd7/bf+7uz8h/uByrjCMMc1xFYsOoDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oa6xM3J1eLFqHBQ0HlYBfX6mC3Yk9nqOwhiBJMLPFN8=;
	b=kbsfElmd3xeuPEFp0uAM+9s6y1NXibpvYzL8et0zYAoxFa3EZX0DdHUrxULcwCNtip+g
	 Rth2QaE3jr3OXsRX9jx5Y+xcHtlDRWOvkVaUD9NMxFK4J53TU1CF85+BJCL7EoG45atim
	 sknnzh87JCZHMlSrmYnaShY7KeXX/y4Ik9dqWd+tReradR972O57Htc3ttW78p5P2MPf/
	 eMgAHTFzIaUsZpiLhonBoEjcl8gl99nQDHcFgj7Q75YnqoAmBq3FZSiyK6k4boW7wStCb
	 TdsxPMT5lzXea8MolP5CHNgryF7vAVIitUUKv600nFwtWY8lstrjELmtdoKZAKagwZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irFzgGfp;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FAC606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irFzgGfp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2574811f8f.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253799; x=1797858599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oa6xM3J1eLFqHBQ0HlYBfX6mC3Yk9nqOwhiBJMLPFN8=;
        b=irFzgGfpFxSrMJFqk8fo56nR9nPkswjjTYMruveMWkuw1nHih74pTjcnqvX1K8Kop+
         WUUIZMpXsX/JYkp1b/zYSB+G7YS/v3/mIV1NLYTapW2ZYMcGG/RfMtz4RAGeLRuB4xND
         WxzUH/T79g5Y2yBJBJ0t8x3jkWuE9cb0GS87ss3m19LC10fyZqHgOPwOZf6gUbhK0GlX
         Hzv/AiXFRLwDA0ySdfilDdZzjwwlIZxSf7bCmj6WbZLQW6CE5BmmqOv3b2Aj2ehL/ohm
         +nQgiEhcsCgUejJJLgWnm6jnWvg79XQTu192XRl4a8G8T/sSajeB3OQb1r1g6tnhuzBl
         12Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253799; x=1797858599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oa6xM3J1eLFqHBQ0HlYBfX6mC3Yk9nqOwhiBJMLPFN8=;
        b=eDxkhMR2zPgiqVb1Gm3dGTeePvNXVmCo09/zrMZ9UEEVCqU1E7dkuEMPUhcvVRPh+G
         mQu1Aa8zAQMss9XJ/SzqlujxQ7IX72aEtsK/rNUwzfwsS1z8GsL7cZNXDMHh0WNX68L8
         5ZcJV4ovVKZtqADdgE44b87Sc4MIne5JoJmDKJI9xTcAv0UIdsW0GNh7t51/Pjf0Oo/+
         de4BLVwXC/Q/28DE4AJdM/nbbXrCraQhFqPBzF3svySOTwMPnyfmTHrwRP4EDJVZchuR
         GZitaQQ8T3762AbAag89P6j7Ytjc1x7jH8utMaw92uchO3D2KmMGOsxYfNkFwA6cxN2t
         EgAQ==
X-Gm-Message-State: AB4q+uEHt+ilidEpkmWD5eCq340gOA4iqzKgjw92V91qhHGS0Zk3yBSD
	38hRH7nTqrYgBLqypoPCJjvVMJ5B3kMAcS4y8CpI2eEwUUDhvMBahtiWD6bAUw+IO/cX8PjF
X-Gm-Gg: AZFdTZcYJUD+XwKKIUMwwy+5NDvxPBV4ybHoQCf2A2uXpaav5fxmZmJSMw6ZDupgB2y
	x8T5Rf4UtyE2S4KCjXeIVnw/WT4zBtT6IbuM3qXIJt0jJMSzCEhwrE5SM1aEMK2D7N/MIEsy8ut
	ZaPI1zMW4I60vJoKROFiCsAkI+NZ6ayalOI7VqYuedhp40MxXf1/Sec2sSQOZ5scR0DpUXWC9ly
	Emv44l52DGHXiVdE6fEvrSW+bw4Zhm+O4rp4cpz0A8iYPgkD2ovjLgv4ZbWFQ9NvKy3M1+1XWDx
	o++5dWxKOlJ75SbLAQGwtNT6EKTEgyHX/a54/EZ6VOZ5MEhhyhEgCSJVojw7gcJnyVE4mBiHTtE
	eSzDVQNF3I7r5m1vZZCQQp7NCLKBjQ1ak4Ju8Sytci7f//DBW+jq7rs2a3cKbAjYkK4DefxYTzH
	UkdNnKs1ZOjW6wTZcO26frbUD4OnUO3WVYAw0gkXk9vatlFnE+Z79CV1QX7CkL9CCbtsqeSuGiY
	8VoxIAP2nVsz8pbh+4dGPBzWebOL0IZht5N66Oum7ViQ/2gaufoWZmwD9lsMdOvQ9b+8e4SKSwD
	ZH4/t10O3IG8ztKw7jI5CJjpz50VjmtXXS0+4fqeX2yAtQ5WpbwRQB/iMoytMj6r901I2ADGxYz
	EDe/6mcSyV43RySvlhPheK+34FhS7gjKvphDfRz1Ody2Flx7e6PHxqNRygVIccsCLI2ZxerO52R
	MJtVLRmH+EjZfr4Z8W3XvxtiY1wuVc4A==
X-Received: by 2002:a05:6000:4207:b0:4e5:3ff8:83fd with SMTP id ffacd0b85a97d-4e55a21269amr10025819f8f.28.1797253799217;
        Mon, 14 Dec 2026 05:09:59 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm10757784f8f.22.2026.12.14.05.09.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:09:58 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
	christian.couder@gmail.com,
	ps@pks.im,
	gitster@pobox.com,
	usmanakinyemi202@gmail.com,
	siddharthasthana31@gmail.com,
	kaartic.sivaraam@gmail.com
Subject: [PATCH v8 4/6] notes: use the tree's repository when writing and pruning
Date: Mon, 14 Dec 2026 14:09:24 +0100
Message-ID: <20261214130926.116-5-okhuomonajayi54@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127220445.45639-1-okhuomonajayi54@gmail.com>
References: <20261127220445.45639-1-okhuomonajayi54@gmail.com>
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

write_notes_tree() writes the notes tree into the_repository,
and prune_notes() looks for missing objects there too. Both
already have the notes tree.

Write through t->repo. tree_write_stack_finish_subtree() takes
the repository, passed down from the tree. prune_notes() hands
the repository to its callback in a small struct.

copy_note() also writes through the tree, by calling add_note(),
so it uses the tree's hash algorithm for its null object ID.
It now takes a NULL tree the same way as the other entry points,
through notes_tree_or_default(), before reading the tree's
repository.

Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 notes.c | 71 +++++++++++++++++++++++++++++++++++----------------------
 1 file changed, 44 insertions(+), 27 deletions(-)

diff --git a/notes.c b/notes.c
index da63d35935..1cdf09c81c 100644
--- a/notes.c
+++ b/notes.c
@@ -673,16 +673,17 @@ static void tree_write_stack_init_subtree(struct tree_write_stack *tws,
 	tws->path[1] = path[1];
 }
 
-static int tree_write_stack_finish_subtree(struct tree_write_stack *tws)
+static int tree_write_stack_finish_subtree(struct repository *r,
+					   struct tree_write_stack *tws)
 {
 	int ret;
 	struct tree_write_stack *n = tws->next;
 	struct object_id s;
 	if (n) {
-		ret = tree_write_stack_finish_subtree(n);
+		ret = tree_write_stack_finish_subtree(r, n);
 		if (ret)
 			return ret;
-		ret = odb_write_object(the_repository->objects, n->buf.buf,
+		ret = odb_write_object(r->objects, n->buf.buf,
 				       n->buf.len, OBJ_TREE, &s);
 		if (ret)
 			return ret;
@@ -695,9 +696,10 @@ static int tree_write_stack_finish_subtree(struct tree_write_stack *tws)
 	return 0;
 }
 
-static int write_each_note_helper(struct tree_write_stack *tws,
-		const char *path, unsigned int mode,
-		const struct object_id *oid)
+static int write_each_note_helper(struct repository *r,
+				  struct tree_write_stack *tws,
+				  const char *path, unsigned int mode,
+				  const struct object_id *oid)
 {
 	size_t path_len = strlen(path);
 	unsigned int n = 0;
@@ -711,7 +713,7 @@ static int write_each_note_helper(struct tree_write_stack *tws,
 	}
 
 	/* tws point to last matching tree_write_stack entry */
-	ret = tree_write_stack_finish_subtree(tws);
+	ret = tree_write_stack_finish_subtree(r, tws);
 	if (ret)
 		return ret;
 
@@ -733,6 +735,7 @@ static int write_each_note_helper(struct tree_write_stack *tws,
 }
 
 struct write_each_note_data {
+	struct repository *repo;
 	struct tree_write_stack *root;
 	struct non_note **nn_list;
 	struct non_note *nn_prev;
@@ -748,8 +751,8 @@ static int write_each_non_note_until(const char *note_path,
 		if (note_path && cmp == 0)
 			; /* do nothing, prefer note to non-note */
 		else {
-			ret = write_each_note_helper(d->root, n->path, n->mode,
-						     &n->oid);
+			ret = write_each_note_helper(d->repo, d->root, n->path,
+						     n->mode, &n->oid);
 			if (ret)
 				return ret;
 		}
@@ -779,7 +782,8 @@ static int write_each_note(const struct object_id *object_oid UNUSED,
 
 	/* Weave non-note entries into note entries */
 	return  write_each_non_note_until(note_path, d) ||
-		write_each_note_helper(d->root, note_path, mode, note_oid);
+		write_each_note_helper(d->repo, d->root, note_path, mode,
+				       note_oid);
 }
 
 struct note_delete_list {
@@ -787,23 +791,28 @@ struct note_delete_list {
 	const unsigned char *sha1;
 };
 
+struct prune_notes_data {
+	struct repository *repo;
+	struct note_delete_list *list;
+};
+
 static int prune_notes_helper(const struct object_id *object_oid,
 			      const struct object_id *note_oid UNUSED,
 			      char *note_path UNUSED,
 			      void *cb_data)
 {
-	struct note_delete_list **l = (struct note_delete_list **) cb_data;
+	struct prune_notes_data *d = cb_data;
 	struct note_delete_list *n;
 
-	if (odb_has_object(the_repository->objects, object_oid,
+	if (odb_has_object(d->repo->objects, object_oid,
 			   ODB_HAS_OBJECT_RECHECK_PACKED | ODB_HAS_OBJECT_FETCH_PROMISOR))
 		return 0; /* nothing to do for this note */
 
 	/* failed to find object => prune this note */
 	n = (struct note_delete_list *) xmalloc(sizeof(*n));
-	n->next = *l;
+	n->next = d->list;
 	n->sha1 = object_oid->hash;
-	*l = n;
+	d->list = n;
 	return 0;
 }
 
@@ -1212,6 +1221,7 @@ int write_notes_tree(struct notes_tree *t, struct object_id *result)
 	root.next = NULL; /* last forward entry in list is grounded */
 	strbuf_init(&root.buf, 256 * (32 + the_hash_algo->hexsz)); /* assume 256 entries */
 	root.path[0] = root.path[1] = '\0';
+	cb_data.repo = t->repo;
 	cb_data.root = &root;
 	cb_data.nn_list = &(t->first_non_note);
 	cb_data.nn_prev = NULL;
@@ -1221,8 +1231,8 @@ int write_notes_tree(struct notes_tree *t, struct object_id *result)
 		FOR_EACH_NOTE_YIELD_SUBTREES;
 	ret = for_each_note(t, flags, write_each_note, &cb_data) ||
 	      write_each_non_note_until(NULL, &cb_data) ||
-	      tree_write_stack_finish_subtree(&root) ||
-	      odb_write_object(the_repository->objects, root.buf.buf,
+	      tree_write_stack_finish_subtree(t->repo, &root) ||
+	      odb_write_object(t->repo->objects, root.buf.buf,
 			       root.buf.len, OBJ_TREE, result);
 	strbuf_release(&root.buf);
 	return ret;
@@ -1230,23 +1240,24 @@ int write_notes_tree(struct notes_tree *t, struct object_id *result)
 
 void prune_notes(struct notes_tree *t, int flags)
 {
-	struct note_delete_list *l = NULL;
+	struct prune_notes_data d = { 0 };
 
 	t = notes_tree_or_default(t);
 
-	for_each_note(t, 0, prune_notes_helper, &l);
+	d.repo = t->repo;
+	for_each_note(t, 0, prune_notes_helper, &d);
 
-	while (l) {
+	while (d.list) {
 		struct note_delete_list *next;
 
 		if (flags & NOTES_PRUNE_VERBOSE)
-			printf("%s\n", hash_to_hex(l->sha1));
+			printf("%s\n", hash_to_hex(d.list->sha1));
 		if (!(flags & NOTES_PRUNE_DRYRUN))
-			remove_note(t, l->sha1);
+			remove_note(t, d.list->sha1);
 
-		next = l->next;
-		free(l);
-		l = next;
+		next = d.list->next;
+		free(d.list);
+		d.list = next;
 	}
 }
 
@@ -1355,8 +1366,13 @@ int copy_note(struct notes_tree *t,
 	      const struct object_id *from_obj, const struct object_id *to_obj,
 	      int force, combine_notes_fn combine_notes)
 {
-	const struct object_id *note = get_note(t, from_obj);
-	const struct object_id *existing_note = get_note(t, to_obj);
+	const struct object_id *note;
+	const struct object_id *existing_note;
+
+	t = notes_tree_or_default(t);
+
+	note = get_note(t, from_obj);
+	existing_note = get_note(t, to_obj);
 
 	if (!force && existing_note)
 		return 1;
@@ -1364,7 +1380,8 @@ int copy_note(struct notes_tree *t,
 	if (note)
 		return add_note(t, to_obj, note, combine_notes);
 	else if (existing_note)
-		return add_note(t, to_obj, null_oid(the_hash_algo), combine_notes);
+		return add_note(t, to_obj, null_oid(t->repo->hash_algo),
+				combine_notes);
 
 	return 0;
 }
-- 
2.56.0

