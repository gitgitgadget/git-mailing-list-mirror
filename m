Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355030;
	b=X1FEl7PgRDnap+OWpy1ZMFLGstl1z977XaEn6XE29j9qJl4L65Wjz+C2PvZD1GLQxTR+
	 wCTGQpyOgmgH0ftijawsNUHrXLSt664AmeAMainjeZPvfOQieJZ/38jqYVZDhVlaaUYko
	 q5x/Z59eJaIm96uhBavmO6XtQjxFMPlBHdYAMNNhxsz4chna58m2N/Y8PqFVVM0HxUlpa
	 KQE1iXML1ji2WkqfrS8Fngc+rJ+7Hbv2pgtCZfjwp8g/Cd5pnrxAwFxoTzcwiTAWZ1KKP
	 xV+3JvJiGE5bPQs5sjXPOr4I6z8HVp3QdUda7rBU+OeSSJxoevnvqygF0t/3qSNdW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=1GJKya3VWp5R2yEKlxVUD6qep0R9eEmlWaGhPLY029k=;
	b=iLnKg53TI+QA6h69VZ6tg1VklffYEb6XfBF9U4u8885YFU8R/yWyVwYkkvYbW6APdte0
	 huQn+iMrYpclvFDMbaQvxttawe1RYYQnY3PauZdzE6h6nDAsLuzRQ8ujjEOGmfaCnwkXn
	 vmbOu6C85Ye2yvPi6+RDn1JxgBxEKI0okoA4rTZmLMehpuuudyAUxHVUM9QqwKZn50WsR
	 PK2JtEyCEvaGFOFT7xJujI6inIMtD2PicfTgQMYXhLf7Q/1cP6r3qkkaF6PZIOKDwSOBe
	 daAR511r5YgeQtO8e+8NgAGH5raiyuX8CJ+dt26mLQIfqY+iKi2hxEiyGrIYouiUhSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p0d+/ztB";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D44606A32D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 17:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0d+/ztB
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-847ac7ccd85so945127a34.3
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355029; x=1797959829; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1GJKya3VWp5R2yEKlxVUD6qep0R9eEmlWaGhPLY029k=;
        b=p0d+/ztB3jFpdoOLdHbOX0VMJP3dWYNJSWY9ppvMNuSAgRGdaZSeigZvEtp8osuhYQ
         Isz1P0VMF37P4MF9EAvbn6IDsUIVd6mCrXFuIIqBXgNjJ16Y6dUluQ//lqbbkwB3eFVn
         9J9+xj1a/Kn+kODCCkSZf2/+iiYmWQenwmCY5cAXNF+AfL6FJMCqnUrjx2CFyepvdvoQ
         8WdlL+fGI/WIjyS57nh6i+fCfSnziQkcV7lmFA+obiAs04ClB9f5UItBpyLtHvcNKHLU
         rwV2DoYWkKD34XtT2E4hVQ/w1nV1PjHZ55p1TErb90NthRlEQO83V4S60jcMRuC6AFhj
         QapQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355029; x=1797959829;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GJKya3VWp5R2yEKlxVUD6qep0R9eEmlWaGhPLY029k=;
        b=CpZu67b1ORUs4w6SnRlpQms3Jq1CaJIdMCW3HtPM5Y5M9/+BV8MIx1p8cVt8O7mBX3
         CwRURSj9sDNNV/+W9cNfJ+cYW7rNz6Hn9Za9k4q2YZr1E+0OgEXqQAJdekSleC+MIYYv
         byGB3m5VxI0Tz5LSRprNcuka1vKOKbH0cQbiqmiY50m7CzG6QDeP+7SIcTdyR10QWjpH
         UmI5Jdv7ueHb34yvo35Z/Mrqa6psuifqAT8OD1BC3A2djiqIytXJLj/IH2kcPvA87kGe
         +Ngx9BfppzpEzpfhlm1de/OzQ+6jP4OcUOwEliaGSJMxYDq6QqG570CN8BvYf2uZBuym
         3x3g==
X-Gm-Message-State: AB4q+uFhP3UPeblqPbISFSo2eLunX03ou6WoGecTF8lTVvwl+OHzOwR2
	tEJVCARJE+m0Fr3ZeGKLFs5f1UZBxjuw45RuWCOTrzLksw3m2L7pboyd5bTq8NLw
X-Gm-Gg: AZFdTZc0wr93wEM9uPjfubx+tZ7F3qfBu+tgaJ38YbbVeG3hXiD0erQNEOVUB3deOh5
	1JGgX0/tRTNzhVDsrQ0FojSBdYFDcbqvE5SuE/vIlUy0FFks4B7zz1EDjVfKvplQCEfgsTbIobR
	cXutr5iG3T8cZOlwSuz9ivgXzK3GqAsKn7Eu4BQBhUoTePGZsyzjyHAfIPaPBlsqIDs8vmUu//T
	zc6laLwGO3CToHotyaszP7fKcdr/rRADQ84EVF8fXmROCGVnwzQZIUBZO7IvnJnd17g2IYa5doc
	Cs9MnfhxLKTD1tP/xA0kbyUchVvrBF6e6nWIc5LgVsRFt5WE2hK9zbSZUUGxE6y1tCZRnC9Ai5U
	yh7tE7q0Vkz5f2so3g5cRlprLxZW0xQ2M7N+9kL+eTRRxs29gipOdFbiRi5UvEakoM3VhDfbSIJ
	f2aYzsZg3RG8i1etA9nv9EPHFrnKcGXFA46ULP2fXSRE7gj1whFwDwWVLsd+1OcyhYbm6UrjHRS
	uHjgSiQgLD0tW8PQH13KUQPIZrlw2gJmbA8OVESor/Yh89ni+F7RUFstcfQugrmiq0ndEAe6+9w
	LRWB9UPHHCB+AyZ/CtJTySwEc79XcEWAoq2PvpnvJ83RAATiK5pq
X-Received: by 2002:a05:6830:3911:b0:862:c685:84bf with SMTP id 46e09a7af769-86574129686mr2502555a34.4.1797355029283;
        Tue, 15 Dec 2026 09:17:09 -0800 (PST)
Received: from [127.0.0.1] ([20.83.39.98])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm2353082a34.16.2026.12.15.09.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:17:08 -0800 (PST)
Message-Id: <04f960ca2984d0a8dd0f365b6355a117a6a5cba0.1797355022.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 17:17:01 +0000
Subject: [PATCH v2 3/4] submodule: add remove_path_from_gitmodules_in_index()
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
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

'git rm --cached <submodule>' removes the gitlink from the index but
leaves .gitmodules untouched, because remove_path_from_gitmodules()
can only edit the working tree file.  A commit created by following
'git rm --cached' with 'git commit' therefore still declares the
removed submodule in .gitmodules, and a subsequent 'git submodule
init' registers it in the repository's config even though the tree no
longer contains its gitlink.

Add remove_path_from_gitmodules_in_index() to rewrite the .gitmodules
blob staged in the index instead: read the staged blob, find the
"submodule.<name>" section with a "path" entry matching the given path
by parsing that blob directly with git_config_from_mem(), rewrite the
blob in memory with git_config_remove_section_in_mem(), write the
result to the object database, and update the index entry, all without
touching the working tree or the submodule cache.

Parsing the staged blob directly, instead of going through
submodule_from_path(), matters for correctness: the latter populates
the submodule cache via config_from_gitmodules(), which reads the
working tree .gitmodules file when one exists and reads nothing at all
without a working tree (e.g. in a bare repository).  An operation on
the index must work solely on the index in both cases.

The staged entry is expected to be a blob; refuse to work on anything
else rather than silently ignoring it.  A missing staged .gitmodules
is fine, as there is nothing to update in that case.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 submodule.c | 120 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 submodule.h |   2 +
 2 files changed, 122 insertions(+)

diff --git a/submodule.c b/submodule.c
index a74d1925aa..df66211d38 100644
--- a/submodule.c
+++ b/submodule.c
@@ -171,6 +171,126 @@ int remove_path_from_gitmodules(const char *path)
 	return 0;
 }
 
+struct gitmodules_name_lookup {
+	const char *path;
+	char *name;
+};
+
+static int gitmodules_name_lookup_cb(const char *var, const char *value,
+				     const struct config_context *ctx UNUSED,
+				     void *data)
+{
+	struct gitmodules_name_lookup *lookup = data;
+	const char *subsection, *key;
+	size_t subsection_len;
+	struct strbuf name = STRBUF_INIT;
+
+	/* Only the first "submodule.<name>.path = <path>" entry wins. */
+	if (!value || lookup->name ||
+	    parse_config_key(var, "submodule", &subsection, &subsection_len,
+			     &key) < 0 ||
+	    !subsection || strcmp(key, "path") || strcmp(value, lookup->path))
+		goto done;
+
+	strbuf_add(&name, subsection, subsection_len);
+	if (check_submodule_name(name.buf) < 0)
+		goto done;
+
+	lookup->name = strbuf_detach(&name, NULL);
+done:
+	strbuf_release(&name);
+	return 0;
+}
+
+/*
+ * Find the "submodule.<name>" section that contains the "path = <path>"
+ * entry in the .gitmodules config held in the `buf`/`size` memory buffer.
+ * Return the name of the matching submodule in `name` on success, -1
+ * otherwise.
+ */
+static int gitmodules_name_for_path(const char *buf, size_t size,
+				    const char *path, char **name)
+{
+	struct gitmodules_name_lookup lookup = { path, NULL };
+
+	if (git_config_from_mem(gitmodules_name_lookup_cb, CONFIG_ORIGIN_BLOB,
+				GITMODULES_FILE, buf, size, &lookup, 0, NULL) < 0)
+		return -1;
+	*name = lookup.name;
+	return lookup.name ? 0 : -1;
+}
+
+/*
+ * Remove the "submodule.<name>" section from the .gitmodules blob staged
+ * in istate, without touching the working tree or the submodule cache.
+ * Return 0 if the staged blob was updated, -1 otherwise.
+ */
+int remove_path_from_gitmodules_in_index(struct index_state *istate,
+					 const char *path)
+{
+	struct strbuf sect = STRBUF_INIT;
+	struct strbuf updated = STRBUF_INIT;
+	const struct cache_entry *ce;
+	struct cache_entry *new_ce;
+	struct object_id new_oid;
+	enum object_type type;
+	unsigned long size;
+	void *blob;
+	char *name = NULL;
+	int pos, ret = -1;
+
+	if (is_gitmodules_unmerged(istate))
+		die(_("Cannot change unmerged .gitmodules, resolve merge conflicts first"));
+
+	pos = index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULES_FILE));
+	if (pos < 0)
+		return -1; /* Nothing to do without a staged .gitmodules */
+
+	ce = istate->cache[pos];
+	blob = odb_read_object(the_repository->objects, &ce->oid, &type, &size);
+	if (!blob)
+		die(_("unable to read staged '%s'"), GITMODULES_FILE);
+	if (type != OBJ_BLOB)
+		die(_("staged '%s' is not a blob"), GITMODULES_FILE);
+
+	if (gitmodules_name_for_path(blob, size, path, &name) < 0) {
+		warning(_("Could not find section in .gitmodules where path=%s"),
+			path);
+		goto out;
+	}
+
+	strbuf_addf(&sect, "submodule.%s", name);
+	if (git_config_remove_section_in_mem(sect.buf, blob, size, &updated) <= 0) {
+		/* Maybe the user already did that, don't error out here */
+		warning(_("Could not remove .gitmodules entry for %s"), path);
+		goto out;
+	}
+
+	if (odb_write_object_ext(the_repository->objects, updated.buf,
+				 updated.len, OBJ_BLOB, &new_oid, NULL,
+				 ODB_WRITE_OBJECT_PERSIST) < 0) {
+		warning(_("Could not remove .gitmodules entry for %s"), path);
+		goto out;
+	}
+
+	new_ce = make_empty_cache_entry(istate, strlen(GITMODULES_FILE));
+	oidcpy(&new_ce->oid, &new_oid);
+	memcpy(new_ce->name, GITMODULES_FILE, strlen(GITMODULES_FILE));
+	new_ce->ce_flags = create_ce_flags(0);
+	new_ce->ce_namelen = strlen(GITMODULES_FILE);
+	new_ce->ce_mode = ce->ce_mode;
+	if (add_index_entry(istate, new_ce, ADD_CACHE_OK_TO_REPLACE))
+		die(_("staging updated .gitmodules failed"));
+
+	ret = 0;
+out:
+	free(blob);
+	free(name);
+	strbuf_release(&sect);
+	strbuf_release(&updated);
+	return ret;
+}
+
 void stage_updated_gitmodules(struct index_state *istate)
 {
 	if (add_file_to_index(istate, GITMODULES_FILE, 0))
diff --git a/submodule.h b/submodule.h
index 1a465a1208..c8b84bf6dd 100644
--- a/submodule.h
+++ b/submodule.h
@@ -50,6 +50,8 @@ int is_writing_gitmodules_ok(void);
 int is_staging_gitmodules_ok(struct index_state *istate);
 int update_path_in_gitmodules(const char *oldpath, const char *newpath);
 int remove_path_from_gitmodules(const char *path);
+int remove_path_from_gitmodules_in_index(struct index_state *istate,
+					 const char *path);
 void stage_updated_gitmodules(struct index_state *istate);
 void set_diffopt_flags_from_submodule_config(struct diff_options *,
 					     const char *path);
-- 
gitgitgadget

