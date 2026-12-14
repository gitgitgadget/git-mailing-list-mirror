Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253804;
	b=gzCl/uqRwmjB/449VzPbzXFPnRvmchcZacXE78pImujMG88XMA0U1zg2ZMrjEr+ezPaD
	 SmS0/s9Aku6H01rmMqEy49lZ3ha5xD5q4JLDeMHXfoVGGePYeOPqZ5amG5Eoj9udtVrgr
	 +HAvGtwUIQksGLxHms/DH7seQ3Yy3rSun6tISodLgKR/x6UL3wa+e8JmcKFTy6AhS+O7L
	 3sspGZDN1ECcMSSjGcTQHiOKQPH1h1q+Tsmvh5vLcmxPgWcUCCz0ygls3pMe83EhzjAm2
	 g/p6wa8kz6ecFIO/37zwk3mX8XHrBdymWnU7Vx5F7PPcsL5MbIp0Ft6coayvOofwcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k2PEMUormEjGD5YRY8k4J8gwbBReidjiqrhQUhyzUWI=;
	b=C1zOBifzBF7q9/gIRgNKoF1HC48X8iqd03WA1Qpf3w/nU/roBIcjjCLgY5aAYi0+Vy+5
	 iK4wXjKmQZ1g3RhhlS2PId8el7cdqCF4Gxd/YjShiOh9DInPjyE3NopQnDrhkUIhAJcfV
	 5VJ8w26zk8TVb2I62AhafYDPmC4MAA4DCU4RrObN5N/5M1rf52guEBldLYb55ob4UDlQD
	 KBWdK4GE8BCTgLe9IKfBq76KMImJ4T8JGpGYC7h+UF1V0REG2zpQBlchXAuzquThBEDqv
	 +to0ryHZqEjB2gwLpsgr3+KoY0S+FLOEFpCx5VKfY7A2h9aKlKWlexqOwi78KaXhHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IB0IK3EX;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E011C606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E011C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IB0IK3EX
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so28192885e9.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253802; x=1797858602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2PEMUormEjGD5YRY8k4J8gwbBReidjiqrhQUhyzUWI=;
        b=IB0IK3EXlyXW+im85Azlt1bMz0z4sd10AekhOGz+W6XX2Xuo3ChJeqwfzH5xXFddWs
         FaxFqgcMVaglKK2nEzsjdjJ5aeimZ6R8oEawBCyy/TGRMc32dJhUEAlLByylVFON3NWn
         W4b630Gx6ctuCAOMsUFT8dg0BniItDrnLg5r7XWWMl+kQhcMx4GWJYqWwAIlOzIrpnQX
         Wh1cGg4M/cadQr+IXvO4ueyabHVCIkJr1JIcBUfecJNy1D71qLo3+BSg3mLC6nTH6vw4
         0IK5nPnPBcvYz4O/5BHwwqMk/0ZsmAoGqOBakExyYkhnmP7dCQU1hXqfZCxyDs3+Hb+s
         fs2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253802; x=1797858602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2PEMUormEjGD5YRY8k4J8gwbBReidjiqrhQUhyzUWI=;
        b=YXkahlN5z+yhZ7/QWf6xQw9Rw3ls5WMdx2aUZpppc6iM0nZTMrJqECtRAGHSrzgkjj
         L0on+VwJpkQgVWzw/oN5G1IcCgiphb4l8mQvlPKGh6j9PXkCatiZOM6I/p6A54LYuTbF
         DYvDCI6Ept3cINx9iBsgWoEESrzs8rrCHOq4OlBjUtDtJo7S4yHgnH0rI1GfMNKsAR1d
         7IP5NfAgveBYXGfmxPjHFoMy+tZCENVGhFAiu2J33UBgFNg0IgZSA+HQ3rGkVNHhqwnd
         XP/56offClCezlrT8ZKDaKv9vEQFsi/Dx4SyHiJzJhnjPp8GfivGxtjUmsz68XloEt1a
         b7zA==
X-Gm-Message-State: APuU4Z8qpKLwdQJ/ax/q5DFstLED/0mPFUOwTuMTWJcptIun2uW2Tz/h
	BAmlsRGj21uGN310EvSV/F6K/nWUizMTBVP7r5TtxyR+WbCxD4V5ej4yzqyaDAtZzT4iRIwf
X-Gm-Gg: AZFdTZfqAsci9LGTYaTkJJ1Z28Wulc1AMOo/vJt9Wtas7EVd/TLL3n1ApzlDAIkf1lQ
	74TKBPZK8e/DibzXuDq9Iwlja/fOzBWtNIDM+6lvt2VmoZKrv/QEaqJiAJhbxMhi3V3Xm5d6j/+
	rrs4fXMZBAgaeFKkBUkZ/G0ASchy17w1x+S7vE5g/seh9o02wDim4D4RBpC2aT2ugOnpd7s2eL6
	F2sID2q4PmIs3hr+0emRzyMlf7+Ox63/5nz+TKH4wJbVSU7Ilya9NhYXCpYMxTAxsY0TcmavAoB
	MsKS9sEVLSiDrwHL3Cmvk5pFQQvgiZ3n+KmIWyVhwDk4PX52E3tO43tn3NHKZC3R5sOzemXtc1C
	kuhW32rMm/rlSEhynG5c5byqbj8L8mTjDcZXrnq5b58GAqRofg9Z5t8OuY/tcX7ad1WwEiNTsSW
	vAxx8/CyCQkHys8O5olk+WNP244AD1wa0qpVv25FHui4RJSdxFcpAs61ferGGF0sNo+JZ6f/qDM
	VIYNtLGQSOT7lQdxuIGd9FnYj2KxeZbNs8YQjiepIzdWO6aW1/KKZYrgQ0HPP3YT1aqixUoM0Gi
	0BZkQhMuHLln3Bl7lqYN5/MM+mCtS5Xy5HwQW5Y14gQiscDx7D1X8D9MbOwmpytGSJUxu6Pas4e
	MV/9wN1Zntc9AoAnfGr2AyDXkhAi05AOdxDr9YCXeXS5wCMJZ9xXNqTSTNo6RLsWY07S/HiqWTg
	POZ2oI53gCRF6WvO1Bf6MOwv4RAaF1iSugyvGTl+/DRe8dIO9k1QI=
X-Received: by 2002:a05:600c:4f41:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc368888cemr118148155e9.19.1797253802115;
        Mon, 14 Dec 2026 05:10:02 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm10757784f8f.22.2026.12.14.05.10.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:10:01 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: Okhuomon Ajayi <okhuomonajayi54@gmail.com>,
	christian.couder@gmail.com,
	ps@pks.im,
	gitster@pobox.com,
	usmanakinyemi202@gmail.com,
	siddharthasthana31@gmail.com,
	kaartic.sivaraam@gmail.com
Subject: [PATCH v8 5/6] notes: pass the repository to the ref glob helpers
Date: Mon, 14 Dec 2026 14:09:25 +0100
Message-ID: <20261214130926.116-6-okhuomonajayi54@gmail.com>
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

string_list_add_refs_by_glob() and
string_list_add_refs_from_colon_sep() walk refs in
the_repository. The caller already knows which repository
that is.

Take the repository as their first argument. Callers pass
the_repository for now.

Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 notes-utils.c |  6 ++++--
 notes.c       | 21 +++++++++++++--------
 notes.h       |  6 ++++--
 3 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/notes-utils.c b/notes-utils.c
index ea43fedd43..9f70366aa9 100644
--- a/notes-utils.c
+++ b/notes-utils.c
@@ -123,7 +123,8 @@ static int notes_rewrite_config(const char *k, const char *v,
 		/* note that a refs/ prefix is implied in the
 		 * underlying for_each_glob_ref */
 		if (starts_with(v, "refs/notes/"))
-			string_list_add_refs_by_glob(c->refs, v);
+			string_list_add_refs_by_glob(the_repository,
+						     c->refs, v);
 		else
 			warning(_("Refusing to rewrite notes in %s"
 				" (outside of refs/notes/)"), v);
@@ -160,7 +161,8 @@ struct notes_rewrite_cfg *init_copy_notes_for_rewrite(const char *cmd)
 	}
 	if (rewrite_refs_env) {
 		c->refs_from_env = 1;
-		string_list_add_refs_from_colon_sep(c->refs, rewrite_refs_env);
+		string_list_add_refs_from_colon_sep(the_repository, c->refs,
+						    rewrite_refs_env);
 	}
 	repo_config(the_repository, notes_rewrite_config, c);
 	if (!c->enabled || !c->refs->nr) {
diff --git a/notes.c b/notes.c
index 1cdf09c81c..f327652994 100644
--- a/notes.c
+++ b/notes.c
@@ -958,25 +958,27 @@ static int string_list_add_one_ref(const struct reference *ref, void *cb)
 /*
  * The list argument must have strdup_strings set on it.
  */
-void string_list_add_refs_by_glob(struct string_list *list, const char *glob)
+void string_list_add_refs_by_glob(struct repository *r,
+				  struct string_list *list, const char *glob)
 {
 	assert(list->strdup_strings);
 	if (has_glob_specials(glob)) {
 		struct refs_for_each_ref_options opts = {
 			.pattern = glob,
 		};
-		refs_for_each_ref_ext(get_main_ref_store(the_repository),
+		refs_for_each_ref_ext(get_main_ref_store(r),
 				      string_list_add_one_ref, list, &opts);
 	} else {
 		struct object_id oid;
-		if (repo_get_oid(the_repository, glob, &oid))
+		if (repo_get_oid(r, glob, &oid))
 			warning("notes ref %s is invalid", glob);
 		if (!unsorted_string_list_has_string(list, glob))
 			string_list_append(list, glob);
 	}
 }
 
-void string_list_add_refs_from_colon_sep(struct string_list *list,
+void string_list_add_refs_from_colon_sep(struct repository *r,
+					 struct string_list *list,
 					 const char *globs)
 {
 	struct string_list split = STRING_LIST_INIT_NODUP;
@@ -987,7 +989,7 @@ void string_list_add_refs_from_colon_sep(struct string_list *list,
 				     STRING_LIST_SPLIT_NONEMPTY);
 
 	for (i = 0; i < split.nr; i++)
-		string_list_add_refs_by_glob(list, split.items[i].string);
+		string_list_add_refs_by_glob(r, list, split.items[i].string);
 
 	string_list_clear(&split, 0);
 	free(globs_copy);
@@ -1002,7 +1004,8 @@ static int notes_display_config(const char *k, const char *v,
 	if (*load_refs && !strcmp(k, "notes.displayref")) {
 		if (!v)
 			return config_error_nonbool(k);
-		string_list_add_refs_by_glob(&display_notes_refs, v);
+		string_list_add_refs_by_glob(the_repository,
+					     &display_notes_refs, v);
 	}
 
 	return 0;
@@ -1133,7 +1136,8 @@ void load_display_notes(struct display_notes_opt *opt)
 		string_list_append_nodup(&display_notes_refs, default_notes_ref(the_repository));
 		display_ref_env = getenv(GIT_NOTES_DISPLAY_REF_ENVIRONMENT);
 		if (display_ref_env) {
-			string_list_add_refs_from_colon_sep(&display_notes_refs,
+			string_list_add_refs_from_colon_sep(the_repository,
+							    &display_notes_refs,
 							    display_ref_env);
 			load_config_refs = 0;
 		} else
@@ -1145,7 +1149,8 @@ void load_display_notes(struct display_notes_opt *opt)
 	if (opt) {
 		struct string_list_item *item;
 		for_each_string_list_item(item, &opt->extra_notes_refs)
-			string_list_add_refs_by_glob(&display_notes_refs,
+			string_list_add_refs_by_glob(the_repository,
+						     &display_notes_refs,
 						     item->string);
 	}
 
diff --git a/notes.h b/notes.h
index f4d1e31cd8..30adf0c197 100644
--- a/notes.h
+++ b/notes.h
@@ -331,14 +331,16 @@ struct notes_tree **notes_tree_load(struct repository *r,
 /*
  * Add all refs that match 'glob' to the 'list'.
  */
-void string_list_add_refs_by_glob(struct string_list *list, const char *glob);
+void string_list_add_refs_by_glob(struct repository *r,
+				  struct string_list *list, const char *glob);
 
 /*
  * Add all refs from a colon-separated glob list 'globs' to the end of
  * 'list'.  Empty components are ignored.  This helper is used to
  * parse GIT_NOTES_DISPLAY_REF style environment variables.
  */
-void string_list_add_refs_from_colon_sep(struct string_list *list,
+void string_list_add_refs_from_colon_sep(struct repository *r,
+					 struct string_list *list,
 					 const char *globs);
 
 /* Expand inplace a note ref like "foo" or "notes/foo" into "refs/notes/foo" */
-- 
2.56.0

