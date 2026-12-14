Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253798;
	b=e0OVNDGAOPuwtphfHd3qFwKB2j8SKMursjOhsXEgoAoTH4BEA4/+pA6TeFeAPgOcKHc6
	 qeAMjqWmEu0xbLYAZAk+JR0WIwH3m050CGRPwpZ4LLO8AyNsoigKD/7Qs/eNaf0HUpRNV
	 AkHYaEiHtC95Q5zLlLQgCa/zH1vWIQZw29JMV2FwgAF+8FYp+3jbVpsLbVU90pxTfZ8FJ
	 lh3StsCs03QHMv6fr8t61ujGPGe3RU5SnBF6aBkoWqWSSWiozQz5/Blx/5W4PNdJSPpc8
	 wwJ311H5BU/cZJKXgsHskgYjGj/INxNcMHdbIb/rZXxSkg/hw3c/IjhXOUsCas9CP3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EpYMxfECcPrTOkQIIHl7WQgIjpYJ8qoI55hmZOsfmwg=;
	b=o+CzW/3IX6h0mt3W8cdm9ViXj0spiyOlrEpNMl6JNEXMu6WnUeBn7jjHPCXW/nK0TTSQ
	 Bvi08KhoLcCLk4Z08hddrsPJVErbzf+8rmKReWgYKmfNc20OV48yn89p+KeSokGmT+ilu
	 moEYVQvepo2BtnZ3VJ2Ywnz1K/8t0NJAV90kCzjlEm+MACoe2Nn1M/QPKVoJy7HysjLdG
	 MhUC5pJVCyH7tYcRi5D+Cz/KS0UATtYLfhyXdD12fRuqEHGKubwJSZycHjQtFMA+vo8w3
	 20aprLGCZqYf/kxwiCjk3q871Y1LIFUZTjaP9KiLci+SMyX8wuY0ulgBicKMQ+v05bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SsnZ3ntu;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053E7606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SsnZ3ntu
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2409802f8f.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253796; x=1797858596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpYMxfECcPrTOkQIIHl7WQgIjpYJ8qoI55hmZOsfmwg=;
        b=SsnZ3ntuC7GGyx07EhM5udM7o7b19dc3bLkDbbw35xfNkd9EaVYPjKgPXK7/Gja9Zg
         OndbByxDPFXdUu3hFwAx2+IhHw9IsFznnUhiEg1o+4L6jA4IrTpW8rFgFoNFpKlWz5LB
         BTdMRU/unkbcp+hiGaIBIlRtxS5/M+6BSSS+UR6PmicDN8CeawRSxEg7wSdmn56SVSX8
         QIrieYbquKr0kq6ctq7wj7+osmPwehMgs5Z//a6eU/AzBIekp21TGuUNaye5JvGmJa4D
         MIiJSt59KjWzIarjLJeqysRdUwlnZAEEMMwstzYrmxzqAGmNgDHUHuJ1PyAD2kfyBTIv
         M9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253796; x=1797858596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EpYMxfECcPrTOkQIIHl7WQgIjpYJ8qoI55hmZOsfmwg=;
        b=pnU3uwjHKH6F3FqE+9iE9NYeAonzCGjmcINjNFdwy7bufvmGlvT6X3/GYLAX+0Y1XI
         zbIBY4feJjWioH1sIsaEXI8L00JJPKb9lITdC1bu0VPE2wDiTawmmhaX9Oy4xf/r1QMO
         f+KjUWanJW+QjLPTJBxpfZHrn3T+NpA4yNyNOVPBOJ0RvnAuD7I4BO+dwkD5ZlXpIQ7k
         v9MilZyrJklrrfoF5bwRvdux/SjN4dh+/opU8FDlqYcFpEmQsCclPBkOQoUWSANrirgu
         BtNb2mECH9eIrZAsd5aiYCgUjOSEzg+bIxhZ6Y161oR2c6F66lUKmVuf9TiwWN2HESmJ
         T3oA==
X-Gm-Message-State: AB4q+uEjMrkHsR+6OcLO7zn4Z8PNKMIwhWdtbmnQENphf0XKnCHEx6fO
	w+baOjuDnGOnSlBvawnQiXJRoDxo4K/Otsa3mslZZvkL3E6qOmJ4QH15a4Ppm8fzqsZT6bc8
X-Gm-Gg: AZFdTZfhndrFJ4wjoU0c6n72OHep/5cRdcd1B4RE7UrP7Ji2Oz8h+DALiPtYH4GKsIt
	doWG1yhIFKQhc8CtUrg8fxTV3zsTGViJXd12+9t+o8qxLyP6O+lWBdnMBOmzMTyQugy8py7CtrL
	x1h+4LJWBJEAcGLE24KF9XObI5XO9E+ROEXfzugZ6khh6Hb7uyYa6CAlGtTP4RYD/6FPP+J7qwb
	3nUa41qLgUg9aK1oAsl4frdHQJ4HEGJIO2GJ/I8oGYkxGDeLRbpyGGWyng8TxWltEHFB5Ld56CI
	7Xh3XqYJZi0oUKq9LcS21NuojHoRt3QcplRLRuWP+VhaybMZuqnK3YRXwPBzhuOwohD9I5AXU7Z
	jX7UtAAniW94vLq2HeQPSUAQYR9iNahmgV3DT1atUNwT5VzkoKkA+AOmo2hsBT0Jn2yQwre0rrA
	ys4FfjNPBnaNkGwDUQMWJRNNKGCNunqPUfzQCHareJsKiVEyGioSMqsmD57lw9Ga90VLD4Q6izv
	deT8rxy/z1BGBFpHLTQW2lwZdSPmFtF5cw46bvn0uA3IEuKvDVuapHm6QH0VN4ZyntV600EGXq3
	lkleVyW/P2lQFHkQ3713nou6Ty10OXTmR82QiDaKUrVZOqC5k9z5T4elC8xgIzdmNtoIJIANl4P
	UUqp8HWIEhoTmtnL9n2I+FxACQzuSDlxrc3rHZSLW/QKyXbrXs6jRcmEbCOY41DdxLMnj/i+CBE
	OvPy5kB74NKF+9bBC2O/N5De+hpUeZWNy1n/wFP2j1eLhlXKEpwq4=
X-Received: by 2002:a05:6000:29d3:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4e760933f6cmr2922812f8f.8.1797253796066;
        Mon, 14 Dec 2026 05:09:56 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm10757784f8f.22.2026.12.14.05.09.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:09:55 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
	christian.couder@gmail.com,
	ps@pks.im,
	gitster@pobox.com,
	usmanakinyemi202@gmail.com,
	siddharthasthana31@gmail.com,
	kaartic.sivaraam@gmail.com
Subject: [PATCH v8 3/6] notes: use the tree's repository when reading notes
Date: Mon, 14 Dec 2026 14:09:23 +0100
Message-ID: <20261214130926.116-4-okhuomonajayi54@gmail.com>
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

In the previous step we added a '.repo' member to struct notes_tree
so a notes tree records which repository it belongs to. Notes trees
are passed down many call chains, but functions like note_tree_find()
still read objects and hash algorithms from the_repository.

There is a catch in the notes API's NULL contract. Passing NULL in
place of a notes tree is allowed and means "use the default notes
tree", so a 't' handed around a call chain may be NULL and 't->repo'
cannot be dereferenced blindly. A previous commit introduced a
notes_tree_or_default() helper to cope with this, and ensured all the
high-level entry points (except copy_note(), see below) call this
helper, while the internal format_note() performs the same NULL swap
and initializes the tree if needed. The leaf helpers
note_tree_find(), add_non_note() and load_subtree() do not check for
NULL themselves; they rely on being reached only through those entry
points (for example get_note() -> note_tree_find(), and
note_tree_search() lazily unpacking a subtree through load_subtree(),
still after the tree has been resolved).

Given those guarantees, read objects and hash algorithms from t->repo
instead of the_repository in note_tree_find(), add_non_note(),
load_subtree(), remove_note() and format_note().

copy_note() also takes a notes tree but does not resolve NULL before
using it, so a mechanical the_repository -> t->repo replacement there
would be unsafe; it is handled in the next patch.

Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 notes.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/notes.c b/notes.c
index 6bfe80f176..da63d35935 100644
--- a/notes.c
+++ b/notes.c
@@ -153,7 +153,7 @@ static struct leaf_node *note_tree_find(struct notes_tree *t,
 	void **p = note_tree_search(t, &tree, &n, key_sha1);
 	if (GET_PTR_TYPE(*p) == PTR_TYPE_NOTE) {
 		struct leaf_node *l = (struct leaf_node *) CLR_PTR_TYPE(*p);
-		if (hasheq(key_sha1, l->key_oid.hash, the_repository->hash_algo))
+		if (hasheq(key_sha1, l->key_oid.hash, t->repo->hash_algo))
 			return l;
 	}
 	return NULL;
@@ -357,7 +357,7 @@ static void add_non_note(struct notes_tree *t, char *path,
 	n->next = NULL;
 	n->path = path;
 	n->mode = mode;
-	oidread(&n->oid, sha1, the_repository->hash_algo);
+	oidread(&n->oid, sha1, t->repo->hash_algo);
 	t->prev_non_note = n;
 
 	if (!t->first_non_note) {
@@ -402,9 +402,9 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
 	void *buf;
 	struct tree_desc desc;
 	struct name_entry entry;
-	const unsigned hashsz = the_hash_algo->rawsz;
+	const unsigned hashsz = t->repo->hash_algo->rawsz;
 
-	buf = fill_tree_descriptor(the_repository, &desc, &subtree->val_oid);
+	buf = fill_tree_descriptor(t->repo, &desc, &subtree->val_oid);
 	if (!buf)
 		die("Could not read %s for notes-index",
 		     oid_to_hex(&subtree->val_oid));
@@ -462,8 +462,8 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
 		CALLOC_ARRAY(l, 1);
 		oidcpy(&l->key_oid, &object_oid);
 		oidcpy(&l->val_oid, &entry.oid);
-		oid_set_algo(&l->key_oid, the_hash_algo);
-		oid_set_algo(&l->val_oid, the_hash_algo);
+		oid_set_algo(&l->key_oid, t->repo->hash_algo);
+		oid_set_algo(&l->val_oid, t->repo->hash_algo);
 		if (note_tree_insert(t, node, n, l, type,
 				     combine_notes_concatenate))
 			die("Failed to load %s %s into notes tree "
@@ -493,7 +493,7 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
 				strbuf_addch(&non_note_path, '/');
 			}
 			strbuf_addstr(&non_note_path, entry.path);
-			oid_set_algo(&entry.oid, the_hash_algo);
+			oid_set_algo(&entry.oid, t->repo->hash_algo);
 			add_non_note(t, strbuf_detach(&non_note_path, NULL),
 				     entry.mode, entry.oid.hash);
 		}
@@ -1173,8 +1173,8 @@ int remove_note(struct notes_tree *t, const unsigned char *object_sha1)
 	struct leaf_node l;
 
 	t = notes_tree_or_default(t);
-	oidread(&l.key_oid, object_sha1, the_repository->hash_algo);
-	oidclr(&l.val_oid, the_repository->hash_algo);
+	oidread(&l.key_oid, object_sha1, t->repo->hash_algo);
+	oidclr(&l.val_oid, t->repo->hash_algo);
 	note_tree_remove(t, t->root, 0, &l);
 	if (is_null_oid(&l.val_oid)) /* no note was removed */
 		return 1;
@@ -1298,7 +1298,7 @@ static void format_note(struct notes_tree *t, const struct object_id *object_oid
 	if (!oid)
 		return;
 
-	if (!(msg = odb_read_object(the_repository->objects, oid, &type, &msglen)) ||
+	if (!(msg = odb_read_object(t->repo->objects, oid, &type, &msglen)) ||
 	    type != OBJ_BLOB) {
 		free(msg);
 		return;
-- 
2.56.0

