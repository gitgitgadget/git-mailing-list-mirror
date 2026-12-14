Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253789;
	b=VIaujatOBmQO8KJmGDKfFCteQ9w8VGTqtyqkROUq4Zonf68ikqIR89Om8+RYJ6OqR7y2
	 18iPgHEbxpTXK/r7qGzk783/aMX9ThZhUdsK/bbNecyJOk2Yrgeybd18PVtFCfxdklp1j
	 72oBGd3Ihv50JNaph7Qtw9vEBUL/PAMrVXBNA3YpSWUdoZCXwgkwTd7GgwMbxkWfJq6sW
	 pW/EhvBi4C5EBaW6EsGs6y/HV/UqVdJSTPtjRUqWMkvmoPFIgpMf2IQxUixjdUsJ0EgdL
	 ZW5Ldh6hcvhJPaP6u5qoXIfCABMQd6KkVhkK355e2lDZvkqXAo9FW+qjPqNOWZ8hkng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/axzXgLlLAMHN3trlzmXwskcHvn3Ko7MCqQW36WR8ig=;
	b=sM0iCssoTbwFvRPN/ypYIYw335zCqtsxkqyXLn2kLlpt2IXYljoKdnXhgz5kgk2rlGks
	 JNOqOycFoqJNPywAlYLUn+oWOZ/MfPg0zCwRjaJvadlikkC+MaDJ8CjZ2E5N3nKUbmcab
	 q9nPDD7JZB0sA6aGJfMSNhrtUlmOnCOdK0u9N0WjOwJdGIj4CF+Beu+77+M1Cvys9NeXt
	 ZLDrI0JiKr2RQbM+B///rnWgfPDyuurBiyAqdGSP+8QVUbyViYu3XoTm3JYREMm6vn4ra
	 eI5zuOVUgshsce03XKc1YMS7s4HWFU0RpO5a6RYZGFG4v62R7SzVNGzZP6b8dcCF4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVzaWxwG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5A8606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5A8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVzaWxwG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2549843f8f.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253787; x=1797858587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/axzXgLlLAMHN3trlzmXwskcHvn3Ko7MCqQW36WR8ig=;
        b=WVzaWxwG168jXqbAfrVQNSOSLnzoPFUximWXPtk4aofu6kzdyUzKGKg+S3GNNg9mfk
         tbUN2YlZ+5lhbt8lKiWpzxK+J/6FsDMwXW1+yyF6WZdGWRr+1gSL+IXgcPoDw9AvgrFn
         3rcleCaA480pafPNSIB8nXDEq6s8NpB5p8xQkSic+dcAI1VSguk+8JID6WgaMlNpT2kl
         OmsYEm+slVtoiaTPbmHVC4iLHuZhC+TaaqgZLfiMQleulmG6WSdbg2CbBJDpiFUBUKHk
         ca9fGZ98v+Z7233/7NxZilu6mQhC6NuAi5ARag4tvidsD/VwQ6Z5NlxSJ4R269pOC9U/
         0IaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253787; x=1797858587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/axzXgLlLAMHN3trlzmXwskcHvn3Ko7MCqQW36WR8ig=;
        b=tBqWTOojvMyU6jS0r0d5bXa0yE2ZDbtvvgz8j/xhJw5WzRQpYr3YPIgsW7INYgQVl6
         QOQJNwmGP4NPKRfbJ7e8gjTlFBclpyJP+dxKy6HVDsk5Fu/8tN/k4PhUBulLY4P9AKTj
         bNb7uT2YH3K1aaD3O7l2XZ45/yFEJTyeWF/EEuU7i0gN8cniY+mX3tO0zr+upQ7NXRyv
         djtNv5DXPluAF7CUlFwWKpke8Rmtq+ixpIvHoUvHjy7FlIUM2TEWKejY0TfkKt+1LHQW
         VGPD4TO2R4cS+vj5fQOJZ10HmfrBM7O8DPJ1oOZ+YtJGiLfj/dVtESDP1jy5l3Jxx4SE
         7Vqg==
X-Gm-Message-State: AB4q+uGQgermJQYX8oGo4PQpZET6+RY0tcM+EZMnOt30kKmNp7HAenaH
	IeTeHSy5XoQzGKl0JMybZ88hOB10Zc9DKLSnMnRzeOwdXu61iu6HIUNpo/1ph5XyLtrIYRja
X-Gm-Gg: AZFdTZfuxvZXSn/eu6XYypcthQlCj3mEkvlVffIpFUOGuV4tU7Ma9fxwkCU2qv5bSyM
	kOdeUbglyye+YnIP1cRIYFyrgJhdzxk/x7gRoBeifxw2bM83JDOTTdGpubbJfp5mAF9bmas4xAA
	XJOvms7p1bKQyPSmMIkfpLkVa3+uPHp54vBuWsDQONI31gpcZWk0Ler8XnxH9YFmvQOAnvs1BoK
	+ya+rN8anCJFknd4q80S6SGRH0Oymr+PfhY6GonDHf+bi+YS+RjM4h3aX84LC+6G3atXiZbkF3x
	Q7Qe/gJlf3qIsprNxer8vPrblliD+kBJex0DyOarrMPq8ZPz4cC5owhyMaBvEvC9U6qsTG7qmqz
	mHgglTsrzZ5RE+J4pnAIOpyygvhOEVJSEWDqcwJBB+p+FwelPcRRpu+jScgNZBkOheKcjyG94wj
	8EIDmy2jl8bPjNl3SnTzfwewOlSuERMAQZVoWZ2TRuQsUHvenErfmoKOOAzjPq7G9fUe5MKs2gI
	hDqLwfs4KLK5EV9ARtcvJeRHras5/utYVSC4smk8DWhhWMZHlHyCvN730sIg3bJZqbSx81qw9IJ
	V0O1sDmrlsrP40usteLYtXQG5r1CLGqZkQA3Muu1v7F7P/ik+Jx5fQVr1Z0VhgfJKqy3beNGxiO
	8qfLdfgCag3/XarcMp+6tDqQn+QD23eAYzywjIBh3UXUX+zABF16STyrGSqRhVK52jr3p+fUOmP
	hAKb5BzA5irKe7PZEw9ZPdlizy2U92mw==
X-Received: by 2002:a05:6000:2910:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4e558240231mr9991246f8f.19.1797253787206;
        Mon, 14 Dec 2026 05:09:47 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm10757784f8f.22.2026.12.14.05.09.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:09:46 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
	christian.couder@gmail.com,
	ps@pks.im,
	gitster@pobox.com,
	usmanakinyemi202@gmail.com,
	siddharthasthana31@gmail.com,
	kaartic.sivaraam@gmail.com
Subject: [PATCH v8 1/6] notes: add notes_tree_or_default()
Date: Mon, 14 Dec 2026 14:09:21 +0100
Message-ID: <20261214130926.116-2-okhuomonajayi54@gmail.com>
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

Several notes entry points repeat the same check: a NULL tree
means the default notes tree, and the tree must already be
initialized.

Use one helper for that check. init_notes() asserts that the tree is
not yet initialized, free_notes() only frees what is there, and
format_note() initializes the tree when it is not, so those three keep
their own checks.

Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 notes.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/notes.c b/notes.c
index ec9c2cb150..a73a51e1a0 100644
--- a/notes.c
+++ b/notes.c
@@ -1140,14 +1140,20 @@ void load_display_notes(struct display_notes_opt *opt)
 	string_list_clear(&display_notes_refs, 0);
 }
 
+static struct notes_tree *notes_tree_or_default(struct notes_tree *t)
+{
+	if (!t)
+		t = &default_notes_tree;
+	assert(t->initialized);
+	return t;
+}
+
 int add_note(struct notes_tree *t, const struct object_id *object_oid,
 		const struct object_id *note_oid, combine_notes_fn combine_notes)
 {
 	struct leaf_node *l;
 
-	if (!t)
-		t = &default_notes_tree;
-	assert(t->initialized);
+	t = notes_tree_or_default(t);
 	t->dirty = 1;
 	if (!combine_notes)
 		combine_notes = t->combine_notes;
@@ -1161,9 +1167,7 @@ int remove_note(struct notes_tree *t, const unsigned char *object_sha1)
 {
 	struct leaf_node l;
 
-	if (!t)
-		t = &default_notes_tree;
-	assert(t->initialized);
+	t = notes_tree_or_default(t);
 	oidread(&l.key_oid, object_sha1, the_repository->hash_algo);
 	oidclr(&l.val_oid, the_repository->hash_algo);
 	note_tree_remove(t, t->root, 0, &l);
@@ -1178,9 +1182,7 @@ const struct object_id *get_note(struct notes_tree *t,
 {
 	struct leaf_node *found;
 
-	if (!t)
-		t = &default_notes_tree;
-	assert(t->initialized);
+	t = notes_tree_or_default(t);
 	found = note_tree_find(t, t->root, 0, oid->hash);
 	return found ? &found->val_oid : NULL;
 }
@@ -1188,9 +1190,7 @@ const struct object_id *get_note(struct notes_tree *t,
 int for_each_note(struct notes_tree *t, int flags, each_note_fn fn,
 		void *cb_data)
 {
-	if (!t)
-		t = &default_notes_tree;
-	assert(t->initialized);
+	t = notes_tree_or_default(t);
 	return for_each_note_helper(t, t->root, 0, 0, flags, fn, cb_data);
 }
 
@@ -1201,9 +1201,7 @@ int write_notes_tree(struct notes_tree *t, struct object_id *result)
 	int ret;
 	int flags;
 
-	if (!t)
-		t = &default_notes_tree;
-	assert(t->initialized);
+	t = notes_tree_or_default(t);
 
 	/* Prepare for traversal of current notes tree */
 	root.next = NULL; /* last forward entry in list is grounded */
@@ -1229,9 +1227,7 @@ void prune_notes(struct notes_tree *t, int flags)
 {
 	struct note_delete_list *l = NULL;
 
-	if (!t)
-		t = &default_notes_tree;
-	assert(t->initialized);
+	t = notes_tree_or_default(t);
 
 	for_each_note(t, 0, prune_notes_helper, &l);
 
-- 
2.56.0

