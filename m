Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355026;
	b=e4ZZ9yJYj+D4jHkd2/NSsrwNknw2CDHSRsMHyhNGYPsrz8JRVF1OR49EK0eICFCk1Kb8
	 2YRiAOf5kSejPUoiqCEzU83orjPwbCkS+M765/XEikb8944ucYt94EX0twu8x/aRZqNkd
	 3l/SqXUNt9yA1khcCeZyaUolTVrb7gtZ1TViglDsJNovW4/J7l9ETYRZH8a3q1mfLwq2t
	 OUSy/MFBPpof++9/14TL1OesR6eP8InjFL1qOIWg/TAvatqJbmOzkW6fI4Ha3RIBjUy40
	 vKH2upYzOdexNGtcyBnGMIUTIXj2zmNr4bSPXMShdqVztuDbCP/aGCppwRqhCHBkoZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=pygUWhHfuFTk8Uqa22CdN4UjHiTyDgWu/STg+tTvtlk=;
	b=nrN3v3K/PxxxNOdyrPR+cNR7jE54jul5FxTU+lhQSj1blTzVZkoxilTMWQmBmLiBCW0l
	 784uee1mXjrxJj7ngpsvUIj8+xL3941EL2NhmuysySzJZZcEX0u74J7TUtLX/GM+R6b6a
	 z0USpgj3fxabii/FbunTRg7oPC7C0RLOJYIAB12U93vXj123oP9lb546R+wUYjDtEuZ2m
	 nNtPSyTYYBRqFH+5+W9ZhBdup+Z6QPWgQqhy3ZcgwIFAA/jtz/IEqZD4VUjosfqBqL0b3
	 pNhZo7NhSGtNsqDsE2JfrRMaYWZcO2z1DEQ1GA61Vvef5Ny3m3eCyXjIDhqqGRKTnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkFFs781;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD59F606A321
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 17:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD59F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkFFs781
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4ada9579947so588301fac.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355025; x=1797959825; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pygUWhHfuFTk8Uqa22CdN4UjHiTyDgWu/STg+tTvtlk=;
        b=LkFFs781JqeThvW+ciS+4pKlX7iD3xQ6ReOORiHReUNKZwcDvoJ6GssRziRYgzIXRH
         LY7kwQ4q2P2Eq3bUrAWAqV40YS48TvpRkfJnb+1A6dgfJ5XbAbP02wTPmPgZwcGGON+u
         sV1sZe3RCNvPCczSBpfKhcrnGW+Lg++vi5fT/dBhNfivrisvrxfMj64psQCohFTkCUcB
         RKhNb2WGlPw5D628MaBLsr3hczHF9BK0oKy3vJ5OgIOvcvgrcVOk71XGSP+d5SCvohgK
         yyD5FZR4bb5eJhOu3tdm95rqC1k0SXZgZojwLlnvhA9EA+tOWePlVVh9tqGR+4S2ICqv
         TynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355025; x=1797959825;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pygUWhHfuFTk8Uqa22CdN4UjHiTyDgWu/STg+tTvtlk=;
        b=qRjwEYWFq2r2+gWXJwGIKACwNTYjFM64aEBd05GQgNrrhXJ6GdJM8Ocl4Hh/4laQxj
         z8HL1o2RU6L3vQuNlqjsY+st+TsR7C/eS9FbKoFRi+ABNNRFc8th2dUrQV+u+jPNo2jm
         7rPYlhVw3j39MNZiBA3IdBPqOK8E54m6ghqfgiIlf9cvzpN3N2ihpckH/RPW0N6TYYBa
         Z/AtkHUCUM2l2HNzolxgXu7+AFfwphvOLfbEJDdnla0h+C8dKxRvxXzrtkyQvnYqcwA9
         hyaxn8ET4GBouPi3ZNzpVizfcRZHuyAmehphxbpRZSqkT1r62ADVXnumlvaCzkF5LjX+
         3dAw==
X-Gm-Message-State: AB4q+uHHSNMFbqey/wY+UQAo5vzm0dtMvMS9WknvM8sMK/o1W6PKnwBo
	wVKIsJ4jydHfbwCJTEppCQlZLI4JXm+ZR9EyYOV298chHvXZvTzNng0kqDwsVk/E
X-Gm-Gg: AZFdTZfT4miZPQr2IWuXjKi3B8Svj44rZCkqIPDakJjgv4zueEFjJHSk/6y3EWK5B0v
	oyuTG8rDpY92GnLQkzlP6PYHf2l2WlmT5M+5vANRmnTLIpcfd0J8CJtS+3IOCqMGbW/JACQtqbD
	udEHUzSbNt3dymVCezBWZ6IXSFUM4j7Iazy1/dNX4i+qz5gOJlq0NBmIiy5pOgAvviltF/ZxflZ
	zj7RzFcfYuVx1d6MWZelxWlR7IYD0GleE/NpL0+sy3aVgbFBOWg2DDV/p5KUbrhPm11f4yddnx2
	w5cpoA8Cvl14K8EO0XVFWIKi87gPL0eHfYqZA8Z18ATkOfwSPUO3oDmHGCVEy2MDcj/w1zVfrBy
	oH3iGTtmOx38cCrJtQQ4AMcdMLEH4ta68zcoasmD7E/Nq3oUlrTMjz+8BKlSvMR5v0bFFfMxuqo
	D5JzzXARcusZ3Vr8HRvhNM1o+AQicdlbbQd3yAwuKpbuFyDeEmRCqrd2VPTe5f3f3DlznDn9pCO
	PUher0vyu8w8JMC4x+/L/m7PWTulry7WGsxd8aSs7zejYdbx4kRt+oYhcdAw5dIVA800FLuDyMS
	VLehhY0rJrx+KEeypNyueGHVDvbe4A==
X-Received: by 2002:a05:6870:3c0f:b0:4d3:7b1a:896f with SMTP id 586e51a60fabf-508c3fe939amr203522fac.19.1797355024401;
        Tue, 15 Dec 2026 09:17:04 -0800 (PST)
Received: from [127.0.0.1] ([20.83.39.98])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm1997734fac.6.2026.12.15.09.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:17:03 -0800 (PST)
Message-Id: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 17:16:58 +0000
Subject: [PATCH v2 0/4] rm: stage .gitmodules removal on --cached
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
    Alessio Attilio <attilio.alessio@protonmail.com>

Currently, 'git rm --cached ' removes the gitlink from the index but leaves
'.gitmodules' untouched, because remove_path_from_gitmodules() modifies
'.gitmodules' in the working tree.

This series adds remove_path_from_gitmodules_in_index() to rewrite the
staged '.gitmodules' blob in the index without modifying the working tree
file, wires it into 'git rm --cached', and updates git-rm(1) and the test
suite accordingly.

Alessio Attilio (4):
  t7610: use update-index instead of rm --cached for submodules
  config: add git_config_remove_section_in_mem()
  submodule: add remove_path_from_gitmodules_in_index()
  rm: stage .gitmodules removal on --cached

 Documentation/git-rm.adoc |   5 +-
 builtin/rm.c              |   9 ++-
 config.c                  |  61 +++++++++++++++++++
 config.h                  |  10 ++++
 submodule.c               | 120 ++++++++++++++++++++++++++++++++++++++
 submodule.h               |   2 +
 t/t3600-rm.sh             |  58 +++++++++++++++++-
 t/t7610-mergetool.sh      |   8 +--
 8 files changed, 265 insertions(+), 8 deletions(-)


base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2365%2Faattilio%2Ffix%2Frm-cached-gitmodules-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2365/aattilio/fix/rm-cached-gitmodules-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2365

Range-diff vs v1:

 1:  2a3f839fd1 ! 1:  3b556f059b t7610: use update-index instead of rm --cached for submodules
     @@ Metadata
       ## Commit message ##
          t7610: use update-index instead of rm --cached for submodules
      
     -    The submodule conflict tests in t7610-mergetool.sh use
     -    'git rm --cached submod' solely to drop the gitlink from the index
     -    while keeping the submodule entry in .gitmodules intact for later
     -    'git submodule update' calls.
     +    The submodule conflict tests in t7610-mergetool.sh use 'git rm --cached
     +    submod' only to drop the gitlink of the 'submod' submodule from the
     +    index, while keeping the 'submodule.submod' entry in .gitmodules
     +    intact: the tests rely on that entry afterwards, when they run
     +    'git submodule update -N' after resolving the conflicts.
      
     -    Switch these setups to 'git update-index --force-remove submod' so they
     -    express that intent directly and do not depend on 'git rm --cached'
     -    leaving .gitmodules untouched.
     +    An upcoming change will make 'git rm --cached <submodule>' remove the
     +    submodule's section from the .gitmodules blob staged in the index while
     +    leaving the working tree file untouched.  In these tests that would
     +    stage a .gitmodules that differs from the working tree copy, and the
     +    subsequent 'git checkout' steps would then fail with "Your local
     +    changes to the following files would be overwritten by checkout:
     +    .gitmodules" instead of exercising the submodule conflict resolution
     +    that the tests are about.
     +
     +    Switch these calls to 'git update-index --force-remove submod', which
     +    drops the gitlink from the index without touching .gitmodules at all.
     +    This expresses the intent of the tests directly and keeps them
     +    independent of what 'git rm --cached' does to .gitmodules.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
      
 2:  7466346f53 < -:  ---------- submodule: extract get_gitmodules_section_for_path() helper
 -:  ---------- > 2:  13051ed48a config: add git_config_remove_section_in_mem()
 3:  cd4c0314a4 ! 3:  04f960ca29 submodule: add remove_path_from_gitmodules_in_index()
     @@ Metadata
       ## Commit message ##
          submodule: add remove_path_from_gitmodules_in_index()
      
     -    remove_path_from_gitmodules() edits .gitmodules directly in the
     -    working tree, which makes it unsuitable for operations like '--cached'
     -    that must leave working tree files alone.
     +    'git rm --cached <submodule>' removes the gitlink from the index but
     +    leaves .gitmodules untouched, because remove_path_from_gitmodules()
     +    can only edit the working tree file.  A commit created by following
     +    'git rm --cached' with 'git commit' therefore still declares the
     +    removed submodule in .gitmodules, and a subsequent 'git submodule
     +    init' registers it in the repository's config even though the tree no
     +    longer contains its gitlink.
      
     -    Add remove_path_from_gitmodules_in_index() to read the staged
     -    .gitmodules blob from the index, strip the submodule section in a
     -    temporary file under $GIT_DIR, write the updated blob to the object
     -    database, and update the .gitmodules index entry without touching the
     -    working tree.
     +    Add remove_path_from_gitmodules_in_index() to rewrite the .gitmodules
     +    blob staged in the index instead: read the staged blob, find the
     +    "submodule.<name>" section with a "path" entry matching the given path
     +    by parsing that blob directly with git_config_from_mem(), rewrite the
     +    blob in memory with git_config_remove_section_in_mem(), write the
     +    result to the object database, and update the index entry, all without
     +    touching the working tree or the submodule cache.
     +
     +    Parsing the staged blob directly, instead of going through
     +    submodule_from_path(), matters for correctness: the latter populates
     +    the submodule cache via config_from_gitmodules(), which reads the
     +    working tree .gitmodules file when one exists and reads nothing at all
     +    without a working tree (e.g. in a bare repository).  An operation on
     +    the index must work solely on the index in both cases.
     +
     +    The staged entry is expected to be a blob; refuse to work on anything
     +    else rather than silently ignoring it.  A missing staged .gitmodules
     +    is fine, as there is nothing to update in that case.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
      
       ## submodule.c ##
     -@@
     - #include "read-cache-ll.h"
     - #include "setup.h"
     - #include "advice.h"
     -+#include "tempfile.h"
     - #include "url.h"
     -+#include "write-or-die.h"
     - 
     - static int config_update_recurse_submodules = RECURSE_SUBMODULES_OFF;
     - static int initialized_fetch_ref_tips;
      @@ submodule.c: int remove_path_from_gitmodules(const char *path)
       	return 0;
       }
       
     ++struct gitmodules_name_lookup {
     ++	const char *path;
     ++	char *name;
     ++};
     ++
     ++static int gitmodules_name_lookup_cb(const char *var, const char *value,
     ++				     const struct config_context *ctx UNUSED,
     ++				     void *data)
     ++{
     ++	struct gitmodules_name_lookup *lookup = data;
     ++	const char *subsection, *key;
     ++	size_t subsection_len;
     ++	struct strbuf name = STRBUF_INIT;
     ++
     ++	/* Only the first "submodule.<name>.path = <path>" entry wins. */
     ++	if (!value || lookup->name ||
     ++	    parse_config_key(var, "submodule", &subsection, &subsection_len,
     ++			     &key) < 0 ||
     ++	    !subsection || strcmp(key, "path") || strcmp(value, lookup->path))
     ++		goto done;
     ++
     ++	strbuf_add(&name, subsection, subsection_len);
     ++	if (check_submodule_name(name.buf) < 0)
     ++		goto done;
     ++
     ++	lookup->name = strbuf_detach(&name, NULL);
     ++done:
     ++	strbuf_release(&name);
     ++	return 0;
     ++}
     ++
     ++/*
     ++ * Find the "submodule.<name>" section that contains the "path = <path>"
     ++ * entry in the .gitmodules config held in the `buf`/`size` memory buffer.
     ++ * Return the name of the matching submodule in `name` on success, -1
     ++ * otherwise.
     ++ */
     ++static int gitmodules_name_for_path(const char *buf, size_t size,
     ++				    const char *path, char **name)
     ++{
     ++	struct gitmodules_name_lookup lookup = { path, NULL };
     ++
     ++	if (git_config_from_mem(gitmodules_name_lookup_cb, CONFIG_ORIGIN_BLOB,
     ++				GITMODULES_FILE, buf, size, &lookup, 0, NULL) < 0)
     ++		return -1;
     ++	*name = lookup.name;
     ++	return lookup.name ? 0 : -1;
     ++}
     ++
      +/*
     -+ * Remove the "submodule.<name>" section from the staged .gitmodules in istate
     -+ * without modifying the working tree. Return 0 if updated, -1 otherwise.
     ++ * Remove the "submodule.<name>" section from the .gitmodules blob staged
     ++ * in istate, without touching the working tree or the submodule cache.
     ++ * Return 0 if the staged blob was updated, -1 otherwise.
      + */
      +int remove_path_from_gitmodules_in_index(struct index_state *istate,
      +					 const char *path)
      +{
      +	struct strbuf sect = STRBUF_INIT;
     -+	struct strbuf buf = STRBUF_INIT;
     ++	struct strbuf updated = STRBUF_INIT;
      +	const struct cache_entry *ce;
      +	struct cache_entry *new_ce;
     -+	struct tempfile *tmp;
     -+	enum object_type type;
      +	struct object_id new_oid;
     ++	enum object_type type;
      +	unsigned long size;
      +	void *blob;
     -+	char *tmp_path;
     ++	char *name = NULL;
      +	int pos, ret = -1;
      +
      +	if (is_gitmodules_unmerged(istate))
     @@ submodule.c: int remove_path_from_gitmodules(const char *path)
      +
      +	pos = index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULES_FILE));
      +	if (pos < 0)
     -+		return -1;
     -+
     -+	if (get_gitmodules_section_for_path(istate, path, &sect) < 0)
     -+		return -1;
     ++		return -1; /* Nothing to do without a staged .gitmodules */
      +
      +	ce = istate->cache[pos];
      +	blob = odb_read_object(the_repository->objects, &ce->oid, &type, &size);
     -+	if (!blob || type != OBJ_BLOB) {
     -+		free(blob);
     -+		strbuf_release(&sect);
     -+		return -1;
     -+	}
     -+
     -+	tmp_path = repo_git_path(the_repository, "gitmodules_tmp.XXXXXX");
     -+	tmp = xmks_tempfile(tmp_path);
     -+	free(tmp_path);
     ++	if (!blob)
     ++		die(_("unable to read staged '%s'"), GITMODULES_FILE);
     ++	if (type != OBJ_BLOB)
     ++		die(_("staged '%s' is not a blob"), GITMODULES_FILE);
      +
     -+	if (write_in_full(get_tempfile_fd(tmp), blob, size) < 0 ||
     -+	    close_tempfile_gently(tmp) < 0) {
     -+		warning(_("Could not remove .gitmodules entry for %s"), path);
     ++	if (gitmodules_name_for_path(blob, size, path, &name) < 0) {
     ++		warning(_("Could not find section in .gitmodules where path=%s"),
     ++			path);
      +		goto out;
      +	}
      +
     -+	if (repo_config_rename_section_in_file(the_repository,
     -+					       get_tempfile_path(tmp),
     -+					       sect.buf, NULL) < 0) {
     ++	strbuf_addf(&sect, "submodule.%s", name);
     ++	if (git_config_remove_section_in_mem(sect.buf, blob, size, &updated) <= 0) {
     ++		/* Maybe the user already did that, don't error out here */
      +		warning(_("Could not remove .gitmodules entry for %s"), path);
      +		goto out;
      +	}
      +
     -+	if (strbuf_read_file(&buf, get_tempfile_path(tmp), 0) < 0 ||
     -+	    odb_write_object(the_repository->objects, buf.buf, buf.len,
     -+			     OBJ_BLOB, &new_oid) < 0) {
     ++	if (odb_write_object_ext(the_repository->objects, updated.buf,
     ++				 updated.len, OBJ_BLOB, &new_oid, NULL,
     ++				 ODB_WRITE_OBJECT_PERSIST) < 0) {
      +		warning(_("Could not remove .gitmodules entry for %s"), path);
      +		goto out;
      +	}
     @@ submodule.c: int remove_path_from_gitmodules(const char *path)
      +	ret = 0;
      +out:
      +	free(blob);
     ++	free(name);
      +	strbuf_release(&sect);
     -+	strbuf_release(&buf);
     -+	delete_tempfile(&tmp);
     ++	strbuf_release(&updated);
      +	return ret;
      +}
      +
 4:  234aed6b0e ! 4:  7818416331 rm: stage .gitmodules removal on --cached
     @@ Metadata
       ## Commit message ##
          rm: stage .gitmodules removal on --cached
      
     -    Previously, 'git rm --cached <submodule>' skipped updating .gitmodules
     -    altogether because remove_path_from_gitmodules() modifies the working
     -    tree file.
     +    'git rm --cached <submodule>' skipped updating .gitmodules altogether,
     +    because remove_path_from_gitmodules() edits the working tree file,
     +    which --cached must leave alone.  Use the new
     +    remove_path_from_gitmodules_in_index() instead, so that the section of
     +    the removed submodule is dropped from the .gitmodules blob staged in
     +    the index and the index stays self-consistent: it no longer declares a
     +    submodule whose gitlink has just been unstaged.  Both the submodule's
     +    working tree and the working tree .gitmodules file are left untouched,
     +    and the command now also works without a working tree, e.g. in a bare
     +    repository, instead of silently leaving the staged section behind.
      
     -    Use remove_path_from_gitmodules_in_index() when --cached is given so
     -    that removing a submodule from the index also stages the removal of its
     -    section in .gitmodules while leaving both the submodule working tree
     -    and the working tree .gitmodules file untouched. Update git-rm(1) and
     -    t3600-rm.sh accordingly.
     +    Update git-rm(1) and t3600-rm.sh accordingly: cover the no-working
     +    tree case with a test that runs the command in a bare repository, and
     +    check that a dry run leaves the staged .gitmodules alone, that
     +    sections of other submodules and comments outside the removed section
     +    survive, and that a staged .gitmodules that is not a blob is refused
     +    instead of silently ignored.
      
          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
      
     @@ Documentation/git-rm.adoc: still uses a `.git` directory, `git rm` moves the sub
       the submodule's history. If it exists the `submodule.<name>` section
       in the linkgit:gitmodules[5] file will also be removed and that file
      -will be staged (unless `--cached` or `-n` are used).
     -+will be staged (unless `-n` is used; with `--cached`, only the staged
     -+`.gitmodules` is updated, leaving the working tree file alone).
     ++will be staged (unless `-n` is used).  With `--cached`, the section is
     ++removed from the `.gitmodules` file staged in the index, leaving the
     ++working tree file untouched; without it, the section is removed from
     ++the working tree file and the result is staged.
       
       A submodule is considered up to date when the `HEAD` is the same as
       recorded in the index, no tracked files are modified and no untracked
     @@ t/t3600-rm.sh: test_expect_success 'rm --cached leaves work tree of populated su
      +	test_when_finished "rm -f gitmodules.index" &&
      +	test_must_fail git config -f gitmodules.index submodule.sub.url &&
      +	test_must_fail git config -f gitmodules.index submodule.sub.path
     ++'
     ++
     ++test_expect_success 'rm --cached updates staged .gitmodules without a working tree' '
     ++	git reset --hard &&
     ++	git submodule update &&
     ++	git clone --bare "$(pwd)" "$(pwd)/bare.git" &&
     ++	git -C bare.git read-tree HEAD &&
     ++	git -C bare.git rm --cached submod &&
     ++	git -C bare.git ls-files >bare.ls &&
     ++	test_when_finished "rm -rf bare.git bare.ls" &&
     ++	test_grep ! "^submod$" bare.ls &&
     ++	git -C bare.git show :.gitmodules >gitmodules.index &&
     ++	test_must_fail git config -f gitmodules.index submodule.sub.url &&
     ++	test_must_fail git config -f gitmodules.index submodule.sub.path
     ++'
     ++
     ++test_expect_success 'rm -n --cached does not touch staged .gitmodules' '
     ++	git reset --hard &&
     ++	git submodule update &&
     ++	oid=$(git rev-parse :.gitmodules) &&
     ++	git rm -n --cached submod &&
     ++	test_path_is_dir submod &&
     ++	test "$(git rev-parse :.gitmodules)" = "$oid"
     ++'
     ++
     ++test_expect_success 'rm --cached keeps other sections in staged .gitmodules' '
     ++	git reset --hard &&
     ++	git submodule update &&
     ++	git config -f .gitmodules submodule.other.path other &&
     ++	echo "# keep me" >>.gitmodules &&
     ++	git add .gitmodules &&
     ++	git rm --cached submod &&
     ++	git show :.gitmodules >gitmodules.index &&
     ++	test_when_finished "rm -f gitmodules.index" &&
     ++	test_grep "^# keep me$" gitmodules.index &&
     ++	git config -f gitmodules.index submodule.other.path &&
     ++	test_must_fail git config -f gitmodules.index submodule.sub.url &&
     ++	test_must_fail git config -f gitmodules.index submodule.sub.path
     ++'
     ++
     ++test_expect_success 'rm --cached refuses non-blob staged .gitmodules' '
     ++	git reset --hard &&
     ++	git submodule update &&
     ++	oid=$(git rev-parse HEAD^{tree}) &&
     ++	git update-index --add --cacheinfo 160000,$oid,.gitmodules &&
     ++	rm .gitmodules &&
     ++	test_must_fail git rm --cached submod 2>err &&
     ++	test_grep "staged .*.gitmodules. is not a blob" err &&
     ++	test "$(git rev-parse :.gitmodules)" = "$oid"
       '
       
       test_expect_success 'rm --dry-run does not touch the submodule or .gitmodules' '

-- 
gitgitgadget
