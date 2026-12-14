Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253794;
	b=0B3bd5d25pAGmA2EAq+G57BOPTdsiXjAmMdcTO192kgRQ0BZ7Umhpg8+uBiwxaAlrV8x
	 pDGINWQ0T+kB8V99dQjRSKrEoq5N9klWXIJKkeol+VpohlDIEK2D0ulFNNkw4asU9toWU
	 uLNLGuuCCyHXmYzUwoXwKx+SsssRm4uN72/CAIPOX8+HhvCaa4tABp+P/+4oWetnLgNnE
	 Vz33q/SBGZsT9fQ2vyInEOrl8X6b+uZ6+a09sf0rWZcgELP3D+Ti0HnKgqKlPXOXWMqBc
	 iB7b9YdNfVaiz0UVvN1e5c+z0cpUR9pwvLrc11oQd2vx79GGDDX7rlDFEHSd1fVhgyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pIrUuAgjffxgB23dY1zrC/ndxydb9lIGQYal54SORaU=;
	b=V9vR/d86hVNE6292HRtUDcCvfNiN+ZziZmCHSd88uHdCz+QUm21cS2uijm13M+9qGICo
	 rmSvf+LNFzDlD3vYjS6n7fTV5BZBYzwQ8ltZI+hL3cNKw63oCX1zuMyc3LJKphYgUY5wL
	 lDgTabPAMM4VROFnDtvCssMsUu45p3sUkrJ3faYtIiJCKP4JMLtf1H6lWlJ4zeYYcw46y
	 6bzlsohEC3Jy/8RlVuXaYm2ldA9R5p0pjrvL8uqc4kW4vSmPaCzNqSF5heWd7KOojfI0X
	 +PUFD8A7LhXXV9bBCHSAxuIsKj31Ct8MBgId7Z+ZaszQNMnMUxACAABIPuN91/BAmtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dY4mljqt;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A10606A32E
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A10606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dY4mljqt
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2413990f8f.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253792; x=1797858592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIrUuAgjffxgB23dY1zrC/ndxydb9lIGQYal54SORaU=;
        b=dY4mljqtcJrgTRcHsmXepzmO8Hyga6x6oAm/1H1g7IMBu4ILYTU6B5D/oo3+0gB6+G
         /0ArfVuVuAT6G/HV23KlM2mW0DJ+C4+Mkv+h0joe08/N0p7PTg4h0lsEPvXpEL8+oVFr
         inIhAtuoaiDkd9Io7TdN++BDh9wWxxHhNhkt+VIkxswXU5XYw+MWns+2mICHfK+NbAvK
         QXsBb8FQEaFlaS/4roeKVO97ApR/1ys5cvHtin6ypP11qMiIdFw/Jp0uuawVAM3NUJSk
         0y0C7rcvkHi8Lx7xiSkFnOYIDD7eS3pM8rQxNprxeCbVCcqx4/BmelVcnN+QmrlXrs8j
         sRaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253792; x=1797858592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIrUuAgjffxgB23dY1zrC/ndxydb9lIGQYal54SORaU=;
        b=V8kwd+7ADmHUtqkkTa53DoRFlO9bfhf2PpRwwAWYgteCpUV4lVGvjtlU8xUA/hL+wi
         QG5fBh3sh2F85xf9YSj5Ux7RHAzQTJlsH37UCEIkoxACqpi09eSyO6hGupxhd8pUqf8f
         Bkxiozuw2pN/bk8l0CuIG6NYRziPpI59WrBd39jxo/Ae2+qqbUg24vw3tF0msWGEafwH
         WQzeaeAyHlirroaFHB7duC0s3waNQ14kxi676VwSWWOqBAvKxIadVv4Z9WaXRYgs5y8B
         VfJ5+92DcItjbP1LKJ1+Z4d4KPS1I74dj5wFhigDSvZl/RRMECJBJmUvUtq55azjJQrk
         0Wkw==
X-Gm-Message-State: AB4q+uEzqf4NAvQTnZVKerhw6Gog5fJnDGcx4x/wofr8CtRsvmbzdICk
	G0GZA6uE23cdLITuzSugeY2iF/U2ZjVbqLtL5m07mfLAr0p9Wwvmy7owhpHztNDIeTyp9GN3
X-Gm-Gg: AZFdTZdQtDLwZkfJeHV1dIeXvs6MUip10J9cHvLb3CGdyORpWtygkWk2X0xKK+OOr1w
	mdP/koX/iwxAVsHVGwLE+BybToq9nvY6y+2j39wt1dtwnAsNSu79l8ohhIgY5CmvqmBOhyBnESN
	YJZijTbSXizM+e24R+pfFVE+W+85Cdy19rx9Y3b3ZHk6o/DAg48sWZnMUHCwqyJH2WrBoN4Kduq
	Bf/6VFJbb74P5cXDqECZoXzAHxL0PRB+Mqxvsop0CSuc/ciU+xEUnksGXbgNJJNC9rpf7QOze9q
	1kqrDZ5gOaDj0AnCYdtna98nLeznuEaiJR6dsEKWVnaMLfkEZ48FQ6sDYV3Px52c4+vEwWY4+3X
	lH89txooj2/NiCvXUzRqyAAFazfYzC/oGp6HV0c3iUSMSPl5ddBDDgxCRYBRTMpORcajoH9DEOl
	Itw8acPD48Jspy7e8a2LbaGPcAH0ZTUGLuOsZi37FDNY0S51UckX7yY9LKnr18vTi/M0LSzGXaB
	Z71hB9eAzCBgFphrMk6M4Tfz4Ei8o9yiaxo34fFrXvdwLwODmP6MoFccMFV+6e0W5FyPM+gwPYY
	nS5KmNigDX8ptNC4YN5sT8FbBmfMiJCGTfmbwjEDSI6a4HDgL8YX/eDVO3STarPXMs6S3ii7whm
	TI0obEL0erm4Bkj2dEVqzQcaP1oogviFcVJVJTkWv+xferLcSszU/I3bahTtVrG8WqAicrGZkTw
	XVA8kMRxPrkrIwtAE1mA/XfOZCLzWm7Q==
X-Received: by 2002:a05:6000:184c:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4e4e600ffa8mr14064434f8f.28.1797253792183;
        Mon, 14 Dec 2026 05:09:52 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm10757784f8f.22.2026.12.14.05.09.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:09:51 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
	christian.couder@gmail.com,
	ps@pks.im,
	gitster@pobox.com,
	usmanakinyemi202@gmail.com,
	siddharthasthana31@gmail.com,
	kaartic.sivaraam@gmail.com
Subject: [PATCH v8 2/6] notes: store the repository in struct notes_tree
Date: Mon, 14 Dec 2026 14:09:22 +0100
Message-ID: <20261214130926.116-3-okhuomonajayi54@gmail.com>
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

A notes tree is always read from one repository, but the tree
does not record which one. Later code has to fall back to
the_repository.

Store the repository on the tree. Rename init_notes() to
notes_tree_init() and load_notes_trees() to notes_tree_load(),
since every caller changes anyway. notes_tree_init() takes the
tree first and the repository second, and saves the repository
in t->repo. notes_tree_load() takes the repository first.
notes_cache_init() passes the repository it was given. Other
callers pass the_repository for now.

Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 builtin/notes.c |  8 +++++---
 notes-cache.c   |  3 ++-
 notes-utils.c   |  3 ++-
 notes.c         | 30 ++++++++++++++++++------------
 notes.h         | 15 +++++++++++----
 5 files changed, 38 insertions(+), 21 deletions(-)

diff --git a/builtin/notes.c b/builtin/notes.c
index 9f1f0ec840..725280c785 100644
--- a/builtin/notes.c
+++ b/builtin/notes.c
@@ -370,7 +370,8 @@ static int notes_copy_from_stdin(int force, const char *rewrite_cmd)
 		if (!c)
 			return 0;
 	} else {
-		init_notes(NULL, NULL, NULL, NOTES_INIT_WRITABLE);
+		notes_tree_init(NULL, the_repository, NULL, NULL,
+				NOTES_INIT_WRITABLE);
 		t = &default_notes_tree;
 	}
 
@@ -420,7 +421,7 @@ static struct notes_tree *init_notes_check(const char *subcommand,
 {
 	struct notes_tree *t;
 	const char *ref;
-	init_notes(NULL, NULL, NULL, flags);
+	notes_tree_init(NULL, the_repository, NULL, NULL, flags);
 	t = &default_notes_tree;
 
 	ref = (flags & NOTES_INIT_WRITABLE) ? t->update_ref : t->ref;
@@ -841,7 +842,8 @@ static int merge_commit(struct notes_merge_options *o)
 	else
 		oidclr(&parent_oid, the_repository->hash_algo);
 
-	init_notes(&t, "NOTES_MERGE_PARTIAL", combine_notes_overwrite, 0);
+	notes_tree_init(&t, the_repository, "NOTES_MERGE_PARTIAL",
+			combine_notes_overwrite, 0);
 
 	o->local_ref = local_ref_to_free =
 		refs_resolve_refdup(get_main_ref_store(the_repository),
diff --git a/notes-cache.c b/notes-cache.c
index 74cef802bd..b9a2940435 100644
--- a/notes-cache.c
+++ b/notes-cache.c
@@ -50,7 +50,8 @@ void notes_cache_init(struct repository *r, struct notes_cache *c,
 	strbuf_addf(&ref, "refs/notes/%s", name);
 	if (!notes_cache_match_validity(r, ref.buf, validity))
 		flags |= NOTES_INIT_EMPTY;
-	init_notes(&c->tree, ref.buf, combine_notes_overwrite, flags);
+	notes_tree_init(&c->tree, r, ref.buf,
+			combine_notes_overwrite, flags);
 	strbuf_release(&ref);
 }
 
diff --git a/notes-utils.c b/notes-utils.c
index 5c1c75d5b8..ea43fedd43 100644
--- a/notes-utils.c
+++ b/notes-utils.c
@@ -169,7 +169,8 @@ struct notes_rewrite_cfg *init_copy_notes_for_rewrite(const char *cmd)
 		free(c);
 		return NULL;
 	}
-	c->trees = load_notes_trees(c->refs, NOTES_INIT_WRITABLE);
+	c->trees = notes_tree_load(the_repository, c->refs,
+				   NOTES_INIT_WRITABLE);
 	string_list_clear(c->refs, 0);
 	free(c->refs);
 	return c;
diff --git a/notes.c b/notes.c
index a73a51e1a0..6bfe80f176 100644
--- a/notes.c
+++ b/notes.c
@@ -1012,8 +1012,9 @@ char *default_notes_ref(struct repository *repo)
 	return notes_ref;
 }
 
-void init_notes(struct notes_tree *t, const char *notes_ref,
-		combine_notes_fn combine_notes, int flags)
+void notes_tree_init(struct notes_tree *t, struct repository *r,
+		     const char *notes_ref, combine_notes_fn combine_notes,
+		     int flags)
 {
 	struct object_id oid, object_oid;
 	unsigned short mode;
@@ -1025,7 +1026,7 @@ void init_notes(struct notes_tree *t, const char *notes_ref,
 	assert(!t->initialized);
 
 	if (!notes_ref)
-		notes_ref = to_free = default_notes_ref(the_repository);
+		notes_ref = to_free = default_notes_ref(r);
 	update_ref_namespace(NAMESPACE_NOTES, xstrdup(notes_ref));
 
 	if (!combine_notes)
@@ -1034,6 +1035,7 @@ void init_notes(struct notes_tree *t, const char *notes_ref,
 	t->root = (struct int_node *) xcalloc(1, sizeof(struct int_node));
 	t->first_non_note = NULL;
 	t->prev_non_note = NULL;
+	t->repo = r;
 	t->ref = xstrdup(notes_ref);
 	t->update_ref = (flags & NOTES_INIT_WRITABLE) ? t->ref : NULL;
 	t->combine_notes = combine_notes;
@@ -1041,15 +1043,15 @@ void init_notes(struct notes_tree *t, const char *notes_ref,
 	t->dirty = 0;
 
 	if (flags & NOTES_INIT_EMPTY ||
-	    repo_get_oid_treeish(the_repository, notes_ref, &object_oid))
+	    repo_get_oid_treeish(r, notes_ref, &object_oid))
 		goto out;
-	if (flags & NOTES_INIT_WRITABLE && refs_read_ref(get_main_ref_store(the_repository), notes_ref, &object_oid))
+	if (flags & NOTES_INIT_WRITABLE && refs_read_ref(get_main_ref_store(r), notes_ref, &object_oid))
 		die("Cannot use notes ref %s", notes_ref);
-	if (get_tree_entry(the_repository, &object_oid, "", &oid, &mode))
+	if (get_tree_entry(r, &object_oid, "", &oid, &mode))
 		die("Failed to read notes tree referenced by %s (%s)",
 		    notes_ref, oid_to_hex(&object_oid));
 
-	oidclr(&root_tree.key_oid, the_repository->hash_algo);
+	oidclr(&root_tree.key_oid, r->hash_algo);
 	oidcpy(&root_tree.val_oid, &oid);
 	load_subtree(t, &root_tree, t->root, 0);
 
@@ -1057,7 +1059,8 @@ void init_notes(struct notes_tree *t, const char *notes_ref,
 	free(to_free);
 }
 
-struct notes_tree **load_notes_trees(struct string_list *refs, int flags)
+struct notes_tree **notes_tree_load(struct repository *r,
+				    struct string_list *refs, int flags)
 {
 	struct string_list_item *item;
 	int counter = 0;
@@ -1065,7 +1068,8 @@ struct notes_tree **load_notes_trees(struct string_list *refs, int flags)
 	ALLOC_ARRAY(trees, refs->nr + 1);
 	for_each_string_list_item(item, refs) {
 		struct notes_tree *t = xcalloc(1, sizeof(struct notes_tree));
-		init_notes(t, item->string, combine_notes_ignore, flags);
+		notes_tree_init(t, r, item->string,
+				combine_notes_ignore, flags);
 		trees[counter++] = t;
 	}
 	trees[counter] = NULL;
@@ -1136,7 +1140,8 @@ void load_display_notes(struct display_notes_opt *opt)
 						     item->string);
 	}
 
-	display_notes_trees = load_notes_trees(&display_notes_refs, 0);
+	display_notes_trees = notes_tree_load(the_repository,
+					      &display_notes_refs, 0);
 	string_list_clear(&display_notes_refs, 0);
 }
 
@@ -1266,7 +1271,8 @@ void free_notes(struct notes_tree *t)
  * Fill the given strbuf with the notes associated with the given object.
  *
  * If the given notes_tree structure is not initialized, it will be auto-
- * initialized to the default value (see documentation for init_notes() above).
+ * initialized to the default value (see documentation for
+ * notes_tree_init() above).
  * If the given notes_tree is NULL, the internal/default notes_tree will be
  * used instead.
  *
@@ -1286,7 +1292,7 @@ static void format_note(struct notes_tree *t, const struct object_id *object_oid
 	if (!t)
 		t = &default_notes_tree;
 	if (!t->initialized)
-		init_notes(t, NULL, NULL, 0);
+		notes_tree_init(t, the_repository, NULL, NULL, 0);
 
 	oid = get_note(t, object_oid);
 	if (!oid)
diff --git a/notes.h b/notes.h
index 6dc6d7b265..f4d1e31cd8 100644
--- a/notes.h
+++ b/notes.h
@@ -50,6 +50,7 @@ int combine_notes_cat_sort_uniq(struct object_id *cur_oid,
  * simultaneously.
  */
 extern struct notes_tree {
+	struct repository *repo;
 	struct int_node *root;
 	struct non_note *first_non_note, *prev_non_note;
 	char *ref;
@@ -63,7 +64,7 @@ extern struct notes_tree {
  * Return the default notes ref.
  *
  * The default notes ref is the notes ref that is used when notes_ref == NULL
- * is passed to init_notes().
+ * is passed to notes_tree_init().
  *
  * This the first of the following to be defined:
  * 1. The '--ref' option to 'git notes', if given
@@ -100,15 +101,20 @@ char *default_notes_ref(struct repository *repo);
  *
  * If you pass t == NULL, the default internal notes_tree will be initialized.
  *
+ * 'r' is the repository that this notes_tree belongs to.
+ *
  * The combine_notes function that is passed becomes the default combine_notes
  * function for the given notes_tree. If NULL is passed, the default
  * combine_notes function is combine_notes_concatenate().
  *
+ * 'flags' is a combination of the NOTES_INIT_* flags above.
+ *
  * Precondition: The notes_tree structure is zeroed (this can be achieved with
  * memset(t, 0, sizeof(struct notes_tree)))
  */
-void init_notes(struct notes_tree *t, const char *notes_ref,
-		combine_notes_fn combine_notes, int flags);
+void notes_tree_init(struct notes_tree *t, struct repository *r,
+		     const char *notes_ref, combine_notes_fn combine_notes,
+		     int flags);
 
 /*
  * Add the given note object to the given notes_tree structure
@@ -319,7 +325,8 @@ void format_display_notes(const struct object_id *object_oid,
  * Load the notes tree from each ref listed in 'refs'.  The output is
  * an array of notes_tree*, terminated by a NULL.
  */
-struct notes_tree **load_notes_trees(struct string_list *refs, int flags);
+struct notes_tree **notes_tree_load(struct repository *r,
+				    struct string_list *refs, int flags);
 
 /*
  * Add all refs that match 'glob' to the 'list'.
-- 
2.56.0

