Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253808;
	b=GOLSM7o+rnBuYSpaaEkWYYkHc3VIqizPr82P9BaIbnqQwn431uhnY/tZqR0CPsBYTy1M
	 XlIUkq0Ukw4LwCy2ff8V1HYBNEVwog08gVBKupfc234cvfOlP8ALQ5ZAaxatgH/IE8qQM
	 I2LAzGlLL0bJZUQPkEMT9Q2ShCTcJJoxfFneH1vVsGNHd2jKmpdzcT+xM3Lf7OJcUtqtj
	 JiYic1qkRwa15GcMFGcAHMvbAh9jwYK/79Ny5ekVLE3owpRlzPaCqV35ngVI0WflXVSj4
	 35ssFAnGSx3XJk79aGL30Oyf1/1GX2iZdfcJPlQOVHTjWFk5V7dGvPcyocKiSrzaI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ca6iqNDuk02EQZpE6y35+KaNUOvoZaNDmqcH3+rsxzE=;
	b=3OZ6K7Re06xKDqT4sq47iweTbOJnxChkRhQQI1wj+dOXDj5GuLJJrkJlgr6wDHNx2DRW
	 JAEkyD4bT8S8DsJmhyaSKaXA6cJz99CJMqgQ62xuJVWYZhpUGEBplkxwgOdUd0bTOTwyR
	 Q9QgrVr7fFFcvm0Mubdb+wNv5JHmLoXGAGCqm4+oLA2W1Efq03Ho4p/IvOlLea/iz1D9i
	 rUiQ7YARzQBrTMm3OOeKY3mo1BT1sIiIHK7kzsOGVyTD6hZj9DgszPQSnQ9QaHXDhWfg4
	 29tWHbP14Z4kDx1Vpn9QouCbMo/wdPyxvsoZDohmrJ5BLpWe+m6qiC0EbNdfHGAnMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xC68ip3U;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE9B606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xC68ip3U
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24003865e9.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253807; x=1797858607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ca6iqNDuk02EQZpE6y35+KaNUOvoZaNDmqcH3+rsxzE=;
        b=xC68ip3UXGvTPQyIT2KmTfPgul54oJCUvybMhGUXUG2uJX4Wt6I3ZFqrhpKJEVZsIr
         QYF9oD4XZtLhLRiWtVFNHH1GY+d0EWKmwQFs1YjX36bwps5/bhnmv/GWdtoiFyJUKXJA
         M2mm0WclcV5JZU12ibDA0c/U+zl/lmu45TkPg8URchV5UH/K4jX46J/4jMzGr+MVcCgt
         0WGRGPvw7wmxtWWYf3MmYDgXGereKL7550XPbqdFzYFx7euKQJVp8l1726KUrQlzl55W
         86zns7dn8i8dSEeSK3ifsTVd3WPT5GK5KjwkIxykaVLrO5nk6j8As88U4zSV1q+lteG4
         v8Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253807; x=1797858607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ca6iqNDuk02EQZpE6y35+KaNUOvoZaNDmqcH3+rsxzE=;
        b=YoG5rKP1SatmeUfhWndgkpCqfZP78XwtYu5j5PFDDnD2q0ILcAz1WkGGGu2DOOSFsM
         rzUB6elJ3CGyztv1hnh1vYLznGpL+5Z+2CIwbXyrD9Nt9Lr32SX/h0WinE37vKjKi5Z+
         +MNU3lTEsNMMTAowsS2vodket2lrXlfcvggB3/g/ym4rMtIp71+rXz1HIQcI1TLMjazm
         7SBG6KK1vEpClxQ7Lfo+r/E0bXTFPsZdeJj+6Y20sZxCWqh22P7OgmKTWS8DePa+1E6W
         VM59PU8h6HCkGF5BaVC01NtS8m01yosAm8sJZal/4u2U0ohEbE2c5np3pdcdq2biTman
         uxow==
X-Gm-Message-State: APuU4Z9o/AjhjZ4TKgrk8oF0Uk2OwSKi3nbHp4iHfmxWsIk6bmRKMAfT
	XgFLbkhvyl3mULnydEMVNJRVRdeMquaTTZyE8037dwz3Tn8aDK0MpOS1ILZR9yz0ZaoH5hrF
X-Gm-Gg: AZFdTZdaRVno4/Am7HwIlbLS32X5beO7rFMbLxCRqy8dOxhb0AQx6tgt7Gya9Ofj+Do
	6dZ95rn+aO/32V7HxtOmbbl+0VvixneKgX2R13tTjXjTqf46zzXMhx9DCgL60MN6//yhwjHnHvq
	cNDGZ1xHm5McZ5lLVUpCADgHF+KqNDwokRn1jGYOrdAflJ/T9IHjOhIbC+W0gk4EbBRzluB+L/0
	NkRJ0z3R6+MJuwWeZ7dD/Wi7lDdhYfEGRZIp+AaiUwqewQf28nUE4simbz130wdU0GQ1cYVzwUc
	MVbboOxTrBc+3fR2kGrjeeK8WL207oBkqwWNpF8rmxE8HBzFKhE/5BDvQSrSdVapmFfxz/wY+q8
	uUlsqSXM1lJCJzM4YFPmHRr08v3JQU4I7mGHV3un6Hs0mAUy9HilS/AiWPryqsdQmliJkODRheG
	jvTOpLkaWnKANrkCZgCUJehkvK//AQGvIfnxYTKZrVW6YtLEBecUn7aKANZd0DKMUPRca/n5YaE
	o5HSZ4okXDlX2KsKapoNNk9sq/7pMf7kBkufeeKaBKMf92B0YWGqJYEKmIAyz/payJk7D6dj5HA
	B6XBSVwojKnh4eM0HVxaPib7iFvi9ypRR8VF3/kjuHrmT3g7+LmyJs2N3qBkSyzQv3ITO/MMwsu
	75J86h+gDUFbUrAzEOJMiC6LiSNfGj78YJTpK3W/ko54d2Fj/PPyZOx37C/juJrqnTSY5ucEBe8
	uYwDCZX2ftZpzmemTLTBfJ54ABz5F3hg==
X-Received: by 2002:a05:600c:840d:b0:4bd:8802:2e55 with SMTP id 5b1f17b1804b1-4bd88022f24mr21892505e9.32.1797253804873;
        Mon, 14 Dec 2026 05:10:04 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm10757784f8f.22.2026.12.14.05.10.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:10:04 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
	christian.couder@gmail.com,
	ps@pks.im,
	gitster@pobox.com,
	usmanakinyemi202@gmail.com,
	siddharthasthana31@gmail.com,
	kaartic.sivaraam@gmail.com
Subject: [PATCH v8 6/6] notes: pass the repository to the combine_notes callbacks
Date: Mon, 14 Dec 2026 14:09:26 +0100
Message-ID: <20261214130926.116-7-okhuomonajayi54@gmail.com>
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

combine_notes_concatenate() and combine_notes_cat_sort_uniq() read
and write note blobs in the_repository, even when the notes tree
belongs to another repository. The callbacks are only called from
note_tree_insert(), which has the tree.

Pass the tree's repository to all combine_notes callbacks.

Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 notes.c | 31 ++++++++++++++++++-------------
 notes.h | 23 ++++++++++++++---------
 2 files changed, 32 insertions(+), 22 deletions(-)

diff --git a/notes.c b/notes.c
index f327652994..25e5873ac2 100644
--- a/notes.c
+++ b/notes.c
@@ -279,7 +279,7 @@ static int note_tree_insert(struct notes_tree *t, struct int_node *tree,
 					return 0;
 				}
 
-				ret = combine_notes(&l->val_oid,
+				ret = combine_notes(t->repo, &l->val_oid,
 						    &entry->val_oid);
 				if (!ret && is_null_oid(&l->val_oid))
 					note_tree_remove(t, tree, n, entry);
@@ -816,7 +816,8 @@ static int prune_notes_helper(const struct object_id *object_oid,
 	return 0;
 }
 
-int combine_notes_concatenate(struct object_id *cur_oid,
+int combine_notes_concatenate(struct repository *r,
+			      struct object_id *cur_oid,
 			      const struct object_id *new_oid)
 {
 	char *cur_msg = NULL, *new_msg = NULL, *buf;
@@ -827,14 +828,14 @@ int combine_notes_concatenate(struct object_id *cur_oid,
 
 	/* read in both note blob objects */
 	if (!is_null_oid(new_oid))
-		new_msg = odb_read_object(the_repository->objects, new_oid,
+		new_msg = odb_read_object(r->objects, new_oid,
 					  &new_type, &new_len);
 	if (!new_msg || !new_len || new_type != OBJ_BLOB) {
 		free(new_msg);
 		return 0;
 	}
 	if (!is_null_oid(cur_oid))
-		cur_msg = odb_read_object(the_repository->objects, cur_oid,
+		cur_msg = odb_read_object(r->objects, cur_oid,
 					  &cur_type, &cur_len);
 	if (!cur_msg || !cur_len || cur_type != OBJ_BLOB) {
 		free(cur_msg);
@@ -858,20 +859,22 @@ int combine_notes_concatenate(struct object_id *cur_oid,
 	free(new_msg);
 
 	/* create a new blob object from buf */
-	ret = odb_write_object(the_repository->objects, buf,
+	ret = odb_write_object(r->objects, buf,
 			       buf_len, OBJ_BLOB, cur_oid);
 	free(buf);
 	return ret;
 }
 
-int combine_notes_overwrite(struct object_id *cur_oid,
+int combine_notes_overwrite(struct repository *r UNUSED,
+			    struct object_id *cur_oid,
 			    const struct object_id *new_oid)
 {
 	oidcpy(cur_oid, new_oid);
 	return 0;
 }
 
-int combine_notes_ignore(struct object_id *cur_oid UNUSED,
+int combine_notes_ignore(struct repository *r UNUSED,
+			 struct object_id *cur_oid UNUSED,
 			 const struct object_id *new_oid UNUSED)
 {
 	return 0;
@@ -881,7 +884,8 @@ int combine_notes_ignore(struct object_id *cur_oid UNUSED,
  * Add the lines from the named object to list, with trailing
  * newlines removed.
  */
-static int string_list_add_note_lines(struct string_list *list,
+static int string_list_add_note_lines(struct repository *r,
+				      struct string_list *list,
 				      const struct object_id *oid)
 {
 	char *data;
@@ -892,7 +896,7 @@ static int string_list_add_note_lines(struct string_list *list,
 		return 0;
 
 	/* read_sha1_file NUL-terminates */
-	data = odb_read_object(the_repository->objects, oid, &t, &len);
+	data = odb_read_object(r->objects, oid, &t, &len);
 	if (t != OBJ_BLOB || !data || !len) {
 		free(data);
 		return t != OBJ_BLOB || !data;
@@ -918,7 +922,8 @@ static int string_list_join_lines_helper(struct string_list_item *item,
 	return 0;
 }
 
-int combine_notes_cat_sort_uniq(struct object_id *cur_oid,
+int combine_notes_cat_sort_uniq(struct repository *r,
+				struct object_id *cur_oid,
 				const struct object_id *new_oid)
 {
 	struct string_list sort_uniq_list = STRING_LIST_INIT_DUP;
@@ -926,9 +931,9 @@ int combine_notes_cat_sort_uniq(struct object_id *cur_oid,
 	int ret = 1;
 
 	/* read both note blob objects into unique_lines */
-	if (string_list_add_note_lines(&sort_uniq_list, cur_oid))
+	if (string_list_add_note_lines(r, &sort_uniq_list, cur_oid))
 		goto out;
-	if (string_list_add_note_lines(&sort_uniq_list, new_oid))
+	if (string_list_add_note_lines(r, &sort_uniq_list, new_oid))
 		goto out;
 	string_list_remove_empty_items(&sort_uniq_list, 0);
 	string_list_sort_u(&sort_uniq_list, 0);
@@ -938,7 +943,7 @@ int combine_notes_cat_sort_uniq(struct object_id *cur_oid,
 				 string_list_join_lines_helper, &buf))
 		goto out;
 
-	ret = odb_write_object(the_repository->objects, buf.buf,
+	ret = odb_write_object(r->objects, buf.buf,
 			       buf.len, OBJ_BLOB, cur_oid);
 
 out:
diff --git a/notes.h b/notes.h
index 30adf0c197..3eb73adf54 100644
--- a/notes.h
+++ b/notes.h
@@ -13,10 +13,10 @@ struct strbuf;
  * When adding a new note annotating the same object as an existing note, it is
  * up to the caller to decide how to combine the two notes. The decision is
  * made by passing in a function of the following form. The function accepts
- * two object_ids -- of the existing note and the new note, respectively. The
- * function then combines the notes in whatever way it sees fit, and writes the
- * resulting oid into the first argument (cur_oid). A non-zero return
- * value indicates failure.
+ * the repository the notes live in and two object_ids -- of the existing
+ * note and the new note, respectively. The function then combines the notes
+ * in whatever way it sees fit, and writes the resulting oid into cur_oid.
+ * A non-zero return value indicates failure.
  *
  * The two given object_ids shall both be non-NULL and different from each
  * other. Either of them (but not both) may be == null_oid, which indicates an
@@ -27,17 +27,22 @@ struct strbuf;
  * combine_notes_concatenate(), which appends the contents of the new note to
  * the contents of the existing note.
  */
-typedef int (*combine_notes_fn)(struct object_id *cur_oid,
+typedef int (*combine_notes_fn)(struct repository *r,
+				struct object_id *cur_oid,
 				const struct object_id *new_oid);
 
 /* Common notes combinators */
-int combine_notes_concatenate(struct object_id *cur_oid,
+int combine_notes_concatenate(struct repository *r,
+			      struct object_id *cur_oid,
 			      const struct object_id *new_oid);
-int combine_notes_overwrite(struct object_id *cur_oid,
+int combine_notes_overwrite(struct repository *r,
+			    struct object_id *cur_oid,
 			    const struct object_id *new_oid);
-int combine_notes_ignore(struct object_id *cur_oid,
+int combine_notes_ignore(struct repository *r,
+			 struct object_id *cur_oid,
 			 const struct object_id *new_oid);
-int combine_notes_cat_sort_uniq(struct object_id *cur_oid,
+int combine_notes_cat_sort_uniq(struct repository *r,
+				struct object_id *cur_oid,
 				const struct object_id *new_oid);
 
 /*
-- 
2.56.0

