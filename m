Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365068;
	b=DlmB+5qK652OgV5TaCgbzFqiuvFXBv9coUxxrcIJHwItNApn49f9I0BcfoC5YFzgUfmm
	 XAWzAM6gR7FhA4LJTvtVYbJPffu6AMcg8IgW4nox+PzLjh+py/j1UKdbZb+EWFcgE55qC
	 k0aitc5lp2WaNrSysyCsgXTRYsUUk+ocUSMYL5noXlkls8C/81Wb+LwJERiuXi1mLZBt1
	 IXA7f6hgHCBsmzc9cPA/MfzpViQNvpJx2JazZYyS7ETWbM2nb8hO/YGz3OAWQ+5PRaRf8
	 2E7UZfo43bB00rcXDmEPsdb29OneQsxACcOZpOOrx8XsMYp+rG1y17nPAMqv0febBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=sy/ds717b9WxS+aYZ2LKHCRYbuROHi1Jy4QDPW34/Dw=;
	b=0bi1Gdj2dW42FOOOjcScHRmpKicI6IyMbN2mpT860gNFWSd9kJQRLTm31GX42y8j/I+S
	 lERgO0YyWkd55tJbJboDVkjV8pceHAbXTvFj8swbl7Krx3l3HTqYyfpufHRXWGvTPYAio
	 WrEssWJdfBnbAGSrHnBuRwxBy3vPaGrSqiya0dYmQpXL+twv81B4I4a7qnugAiw5qG0qn
	 B97Rdy1iPX6CVEbfVMxOa3KJmmzkwnP4zpv1sxjXnEO4yCc4n+L32nyczKha9Jm6UmQi/
	 1wnmhMqPxUoDNqNttpkS6Em7ta5qTLEr0C2s8UqOD4TU+USo7vP3c8ihSKg1YLl7koA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkbghNK4;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C9F606A321
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 20:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C9F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkbghNK4
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b595601695so13716377b3.3
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365065; x=1797969865; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sy/ds717b9WxS+aYZ2LKHCRYbuROHi1Jy4QDPW34/Dw=;
        b=WkbghNK4xr9e0dvQMzZGDyKgqfBEwvxzup8q+p6KvA5MLn4HGhb3LJEsxSPXJf6zAK
         Hpa+mxsnTmkdUmOvHBb3OEIUgoaZvw077o9c1kXS0YYW7TdL/nKBoMGGLvXlNGaq0Ukc
         pjPQUtRhMVL/iJAoqawL4yVKBAc1JDqChI1od5GWMk3i0o6OZwkeokgvhxWke7TZwqvA
         NgI0C/vWWPK/h8ZLYlTNNFxVzWcCXpWwTOwLRYnBcbmkjbdiuHABlJZMUeOHadBnrfOj
         w225Yx2bZQV5FNoQN/BBEcd9bdYC6ERUrfjo2nOWQ4jh9o8aQ1lWU98nQJ8OczEapsZG
         Urbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365065; x=1797969865;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sy/ds717b9WxS+aYZ2LKHCRYbuROHi1Jy4QDPW34/Dw=;
        b=SV9aMuVqn7MFohENmLTHHEGeUDiWKRvMy9tDiVaQv7SozxNv8Ujk98I9HAG7yQe5zt
         SVgF1DHF855WuVFtatcaSsr8CtwQ6ProhnVwi+NluBiz6Cyh802h8Yq7RqwnU6wQWDpA
         411Znnv3zNOGkMr1Cp4/Sb/90IuXel15cd8c1rJbTHEi66Hq9XzHJdwiYRIu9dncqBs7
         wUucmJxw+j4Ot8B/dcQX4nLuuJB/Cs+Th13hjsBvkAMzvjCmTk+2cTuXTWDijZ9zdfA8
         97QXLxaw5Wd3USAt/TbbG+yhCt7NVrG6O1l6nL8+ovHtBxCYeFp2xS45KOR7L7XGoRgu
         XDWg==
X-Gm-Message-State: AB4q+uH8Dn+M/YYlOuLOBUl/BpjDNYbiRzhw8Bj4062t+j2tVG9dBcLw
	d5ADbghQqiB6izeOHTag8UgAYKrZ20VWA//qoQGiyoRWY+lMfaoQb3QC
X-Gm-Gg: AZFdTZfXqbJF49+v4bqS8sxeV9pQTitJFi5AHF66rRv5ipkFV6byJO0EsVWNFt5UOpw
	4T2o3iT4QgwhZFR4YLk1tOulpz/5IfNTCHUhTFXLLVbW7wE13lztR8U/2fcxsbmgxMgj5gnL+ep
	Rr2HTPHbiWKsqqhXobxcUCf0gmgY4PDdFUaVZrIUms35bllUkXkc4WS8i6JdmyMK3i0ax8xRhbV
	pCm9UvjPA5KY7kNKCdZpx9FxdcCzxuZfsqY21/SOqXRQem8Np/EFdKGvvLUdA1oajLUlEnZY9WL
	p4tSTwwBJjcU4O6zav5xPeXglmxatPeOR3/mMzH7v/Aqm7fsAtwWBrxtx6kP6q3lij2XVhBgYRB
	M3GiGkSwSV0z0FyFJsluc0TRipAbg6PmzpVoHqZZ5XxXfyM+CtXCRkFU3vd+Zxb/HlobK79nbUw
	J1DKGE3yK/4AxUiLLhN5OPDQp+V2altFXLVrfQwUIiGDxhZsVn3gNX5QzH7Tdv67VS8vg7cUO5K
	gdRGJQvP3HZWClrICGnEyhAku2/t4HBdNZQMj5F/Y4oMUTADFfpEeqHfFR2SqhXE5h7RjJdfmG8
	L7X2q1VnMvvjtHhrymfUaNJja88mD/g6eIV19aistvJ5RKYaMRcMaf6K7zKfONr7robfW+2extp
	i2u4MLngQqsU9qN5OUIqDeIk2vACmF3jJVxTrNzjs595QgghLDFpAk4NKoNrHlroPyvbb6ndjG8
	Am4A==
X-Received: by 2002:a05:690c:4cac:b0:8b4:d0ea:ca9d with SMTP id 00721157ae682-8b7bb1a325bmr828427b3.25.1797365064905;
        Tue, 15 Dec 2026 12:04:24 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:acd9:7f4c:fc67:19a5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84a8c67sm13706807b3.45.2026.12.15.12.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:04:24 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Ben Knoble <ben.knoble@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2 0/4] rm: stage .gitmodules removal on --cached
Date: Tue, 15 Dec 2026 15:04:13 -0500
Message-Id: <39006BEF-025E-4777-8074-65700372A441@gmail.com>
References: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Attilio Alessio <attilio.alessio@protonmail.com>
In-Reply-To: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 15 d=C3=A9c. 2026 =C3=A0 12:17, Alessio Attilio via GitGitGadget <gitgi=
tgadget@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFCurrently, 'git rm --cached ' removes the gitlink from the index b=
ut leaves
> '.gitmodules' untouched, because remove_path_from_gitmodules() modifies
> '.gitmodules' in the working tree.
>=20
> This series adds remove_path_from_gitmodules_in_index() to rewrite the
> staged '.gitmodules' blob in the index without modifying the working tree
> file, wires it into 'git rm --cached', and updates git-rm(1) and the test
> suite accordingly.
>=20
> Alessio Attilio (4):
>  t7610: use update-index instead of rm --cached for submodules
>  config: add git_config_remove_section_in_mem()
>  submodule: add remove_path_from_gitmodules_in_index()
>  rm: stage .gitmodules removal on --cached

A summary of changes in this version would be very helpful :)

> Documentation/git-rm.adoc |   5 +-
> builtin/rm.c              |   9 ++-
> config.c                  |  61 +++++++++++++++++++
> config.h                  |  10 ++++
> submodule.c               | 120 ++++++++++++++++++++++++++++++++++++++
> submodule.h               |   2 +
> t/t3600-rm.sh             |  58 +++++++++++++++++-
> t/t7610-mergetool.sh      |   8 +--
> 8 files changed, 265 insertions(+), 8 deletions(-)
>=20
>=20
> base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2365%2Fa=
attilio%2Ffix%2Frm-cached-gitmodules-v2
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2365/aattil=
io/fix/rm-cached-gitmodules-v2
> Pull-Request: https://github.com/gitgitgadget/git/pull/2365
>=20
> Range-diff vs v1:
>=20
> 1:  2a3f839fd1 ! 1:  3b556f059b t7610: use update-index instead of rm --ca=
ched for submodules
>     @@ Metadata
>       ## Commit message ##
>          t7610: use update-index instead of rm --cached for submodules
>=20
>     -    The submodule conflict tests in t7610-mergetool.sh use
>     -    'git rm --cached submod' solely to drop the gitlink from the inde=
x
>     -    while keeping the submodule entry in .gitmodules intact for later=

>     -    'git submodule update' calls.
>     +    The submodule conflict tests in t7610-mergetool.sh use 'git rm --=
cached
>     +    submod' only to drop the gitlink of the 'submod' submodule from t=
he
>     +    index, while keeping the 'submodule.submod' entry in .gitmodules
>     +    intact: the tests rely on that entry afterwards, when they run
>     +    'git submodule update -N' after resolving the conflicts.
>=20
>     -    Switch these setups to 'git update-index --force-remove submod' s=
o they
>     -    express that intent directly and do not depend on 'git rm --cache=
d'
>     -    leaving .gitmodules untouched.
>     +    An upcoming change will make 'git rm --cached <submodule>' remove=
 the
>     +    submodule's section from the .gitmodules blob staged in the index=
 while
>     +    leaving the working tree file untouched.  In these tests that wou=
ld
>     +    stage a .gitmodules that differs from the working tree copy, and t=
he
>     +    subsequent 'git checkout' steps would then fail with "Your local
>     +    changes to the following files would be overwritten by checkout:
>     +    .gitmodules" instead of exercising the submodule conflict resolut=
ion
>     +    that the tests are about.
>     +
>     +    Switch these calls to 'git update-index --force-remove submod', w=
hich
>     +    drops the gitlink from the index without touching .gitmodules at a=
ll.
>     +    This expresses the intent of the tests directly and keeps them
>     +    independent of what 'git rm --cached' does to .gitmodules.
>=20
>          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
>=20
> 2:  7466346f53 < -:  ---------- submodule: extract get_gitmodules_section_=
for_path() helper
> -:  ---------- > 2:  13051ed48a config: add git_config_remove_section_in_m=
em()
> 3:  cd4c0314a4 ! 3:  04f960ca29 submodule: add remove_path_from_gitmodules=
_in_index()
>     @@ Metadata
>       ## Commit message ##
>          submodule: add remove_path_from_gitmodules_in_index()
>=20
>     -    remove_path_from_gitmodules() edits .gitmodules directly in the
>     -    working tree, which makes it unsuitable for operations like '--ca=
ched'
>     -    that must leave working tree files alone.
>     +    'git rm --cached <submodule>' removes the gitlink from the index b=
ut
>     +    leaves .gitmodules untouched, because remove_path_from_gitmodules=
()
>     +    can only edit the working tree file.  A commit created by followi=
ng
>     +    'git rm --cached' with 'git commit' therefore still declares the
>     +    removed submodule in .gitmodules, and a subsequent 'git submodule=

>     +    init' registers it in the repository's config even though the tre=
e no
>     +    longer contains its gitlink.
>=20
>     -    Add remove_path_from_gitmodules_in_index() to read the staged
>     -    .gitmodules blob from the index, strip the submodule section in a=

>     -    temporary file under $GIT_DIR, write the updated blob to the obje=
ct
>     -    database, and update the .gitmodules index entry without touching=
 the
>     -    working tree.
>     +    Add remove_path_from_gitmodules_in_index() to rewrite the .gitmod=
ules
>     +    blob staged in the index instead: read the staged blob, find the
>     +    "submodule.<name>" section with a "path" entry matching the given=
 path
>     +    by parsing that blob directly with git_config_from_mem(), rewrite=
 the
>     +    blob in memory with git_config_remove_section_in_mem(), write the=

>     +    result to the object database, and update the index entry, all wi=
thout
>     +    touching the working tree or the submodule cache.
>     +
>     +    Parsing the staged blob directly, instead of going through
>     +    submodule_from_path(), matters for correctness: the latter popula=
tes
>     +    the submodule cache via config_from_gitmodules(), which reads the=

>     +    working tree .gitmodules file when one exists and reads nothing a=
t all
>     +    without a working tree (e.g. in a bare repository).  An operation=
 on
>     +    the index must work solely on the index in both cases.
>     +
>     +    The staged entry is expected to be a blob; refuse to work on anyt=
hing
>     +    else rather than silently ignoring it.  A missing staged .gitmodu=
les
>     +    is fine, as there is nothing to update in that case.
>=20
>          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
>=20
>       ## submodule.c ##
>     -@@
>     - #include "read-cache-ll.h"
>     - #include "setup.h"
>     - #include "advice.h"
>     -+#include "tempfile.h"
>     - #include "url.h"
>     -+#include "write-or-die.h"
>     -
>     - static int config_update_recurse_submodules =3D RECURSE_SUBMODULES_O=
FF;
>     - static int initialized_fetch_ref_tips;
>      @@ submodule.c: int remove_path_from_gitmodules(const char *path)
>           return 0;
>       }
>=20
>     ++struct gitmodules_name_lookup {
>     ++    const char *path;
>     ++    char *name;
>     ++};
>     ++
>     ++static int gitmodules_name_lookup_cb(const char *var, const char *va=
lue,
>     ++                     const struct config_context *ctx UNUSED,
>     ++                     void *data)
>     ++{
>     ++    struct gitmodules_name_lookup *lookup =3D data;
>     ++    const char *subsection, *key;
>     ++    size_t subsection_len;
>     ++    struct strbuf name =3D STRBUF_INIT;
>     ++
>     ++    /* Only the first "submodule.<name>.path =3D <path>" entry wins.=
 */
>     ++    if (!value || lookup->name ||
>     ++        parse_config_key(var, "submodule", &subsection, &subsection_=
len,
>     ++                 &key) < 0 ||
>     ++        !subsection || strcmp(key, "path") || strcmp(value, lookup->=
path))
>     ++        goto done;
>     ++
>     ++    strbuf_add(&name, subsection, subsection_len);
>     ++    if (check_submodule_name(name.buf) < 0)
>     ++        goto done;
>     ++
>     ++    lookup->name =3D strbuf_detach(&name, NULL);
>     ++done:
>     ++    strbuf_release(&name);
>     ++    return 0;
>     ++}
>     ++
>     ++/*
>     ++ * Find the "submodule.<name>" section that contains the "path =3D <=
path>"
>     ++ * entry in the .gitmodules config held in the `buf`/`size` memory b=
uffer.
>     ++ * Return the name of the matching submodule in `name` on success, -=
1
>     ++ * otherwise.
>     ++ */
>     ++static int gitmodules_name_for_path(const char *buf, size_t size,
>     ++                    const char *path, char **name)
>     ++{
>     ++    struct gitmodules_name_lookup lookup =3D { path, NULL };
>     ++
>     ++    if (git_config_from_mem(gitmodules_name_lookup_cb, CONFIG_ORIGIN=
_BLOB,
>     ++                GITMODULES_FILE, buf, size, &lookup, 0, NULL) < 0)
>     ++        return -1;
>     ++    *name =3D lookup.name;
>     ++    return lookup.name ? 0 : -1;
>     ++}
>     ++
>      +/*
>     -+ * Remove the "submodule.<name>" section from the staged .gitmodules=
 in istate
>     -+ * without modifying the working tree. Return 0 if updated, -1 other=
wise.
>     ++ * Remove the "submodule.<name>" section from the .gitmodules blob s=
taged
>     ++ * in istate, without touching the working tree or the submodule cac=
he.
>     ++ * Return 0 if the staged blob was updated, -1 otherwise.
>      + */
>      +int remove_path_from_gitmodules_in_index(struct index_state *istate,=

>      +                     const char *path)
>      +{
>      +    struct strbuf sect =3D STRBUF_INIT;
>     -+    struct strbuf buf =3D STRBUF_INIT;
>     ++    struct strbuf updated =3D STRBUF_INIT;
>      +    const struct cache_entry *ce;
>      +    struct cache_entry *new_ce;
>     -+    struct tempfile *tmp;
>     -+    enum object_type type;
>      +    struct object_id new_oid;
>     ++    enum object_type type;
>      +    unsigned long size;
>      +    void *blob;
>     -+    char *tmp_path;
>     ++    char *name =3D NULL;
>      +    int pos, ret =3D -1;
>      +
>      +    if (is_gitmodules_unmerged(istate))
>     @@ submodule.c: int remove_path_from_gitmodules(const char *path)
>      +
>      +    pos =3D index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULE=
S_FILE));
>      +    if (pos < 0)
>     -+        return -1;
>     -+
>     -+    if (get_gitmodules_section_for_path(istate, path, &sect) < 0)
>     -+        return -1;
>     ++        return -1; /* Nothing to do without a staged .gitmodules */
>      +
>      +    ce =3D istate->cache[pos];
>      +    blob =3D odb_read_object(the_repository->objects, &ce->oid, &typ=
e, &size);
>     -+    if (!blob || type !=3D OBJ_BLOB) {
>     -+        free(blob);
>     -+        strbuf_release(&sect);
>     -+        return -1;
>     -+    }
>     -+
>     -+    tmp_path =3D repo_git_path(the_repository, "gitmodules_tmp.XXXXX=
X");
>     -+    tmp =3D xmks_tempfile(tmp_path);
>     -+    free(tmp_path);
>     ++    if (!blob)
>     ++        die(_("unable to read staged '%s'"), GITMODULES_FILE);
>     ++    if (type !=3D OBJ_BLOB)
>     ++        die(_("staged '%s' is not a blob"), GITMODULES_FILE);
>      +
>     -+    if (write_in_full(get_tempfile_fd(tmp), blob, size) < 0 ||
>     -+        close_tempfile_gently(tmp) < 0) {
>     -+        warning(_("Could not remove .gitmodules entry for %s"), path=
);
>     ++    if (gitmodules_name_for_path(blob, size, path, &name) < 0) {
>     ++        warning(_("Could not find section in .gitmodules where path=3D=
%s"),
>     ++            path);
>      +        goto out;
>      +    }
>      +
>     -+    if (repo_config_rename_section_in_file(the_repository,
>     -+                           get_tempfile_path(tmp),
>     -+                           sect.buf, NULL) < 0) {
>     ++    strbuf_addf(&sect, "submodule.%s", name);
>     ++    if (git_config_remove_section_in_mem(sect.buf, blob, size, &upda=
ted) <=3D 0) {
>     ++        /* Maybe the user already did that, don't error out here */
>      +        warning(_("Could not remove .gitmodules entry for %s"), path=
);
>      +        goto out;
>      +    }
>      +
>     -+    if (strbuf_read_file(&buf, get_tempfile_path(tmp), 0) < 0 ||
>     -+        odb_write_object(the_repository->objects, buf.buf, buf.len,
>     -+                 OBJ_BLOB, &new_oid) < 0) {
>     ++    if (odb_write_object_ext(the_repository->objects, updated.buf,
>     ++                 updated.len, OBJ_BLOB, &new_oid, NULL,
>     ++                 ODB_WRITE_OBJECT_PERSIST) < 0) {
>      +        warning(_("Could not remove .gitmodules entry for %s"), path=
);
>      +        goto out;
>      +    }
>     @@ submodule.c: int remove_path_from_gitmodules(const char *path)
>      +    ret =3D 0;
>      +out:
>      +    free(blob);
>     ++    free(name);
>      +    strbuf_release(&sect);
>     -+    strbuf_release(&buf);
>     -+    delete_tempfile(&tmp);
>     ++    strbuf_release(&updated);
>      +    return ret;
>      +}
>      +
> 4:  234aed6b0e ! 4:  7818416331 rm: stage .gitmodules removal on --cached
>     @@ Metadata
>       ## Commit message ##
>          rm: stage .gitmodules removal on --cached
>=20
>     -    Previously, 'git rm --cached <submodule>' skipped updating .gitmo=
dules
>     -    altogether because remove_path_from_gitmodules() modifies the wor=
king
>     -    tree file.
>     +    'git rm --cached <submodule>' skipped updating .gitmodules altoge=
ther,
>     +    because remove_path_from_gitmodules() edits the working tree file=
,
>     +    which --cached must leave alone.  Use the new
>     +    remove_path_from_gitmodules_in_index() instead, so that the secti=
on of
>     +    the removed submodule is dropped from the .gitmodules blob staged=
 in
>     +    the index and the index stays self-consistent: it no longer decla=
res a
>     +    submodule whose gitlink has just been unstaged.  Both the submodu=
le's
>     +    working tree and the working tree .gitmodules file are left untou=
ched,
>     +    and the command now also works without a working tree, e.g. in a b=
are
>     +    repository, instead of silently leaving the staged section behind=
.
>=20
>     -    Use remove_path_from_gitmodules_in_index() when --cached is given=
 so
>     -    that removing a submodule from the index also stages the removal o=
f its
>     -    section in .gitmodules while leaving both the submodule working t=
ree
>     -    and the working tree .gitmodules file untouched. Update git-rm(1)=
 and
>     -    t3600-rm.sh accordingly.
>     +    Update git-rm(1) and t3600-rm.sh accordingly: cover the no-workin=
g
>     +    tree case with a test that runs the command in a bare repository,=
 and
>     +    check that a dry run leaves the staged .gitmodules alone, that
>     +    sections of other submodules and comments outside the removed sec=
tion
>     +    survive, and that a staged .gitmodules that is not a blob is refu=
sed
>     +    instead of silently ignored.
>=20
>          Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
>=20
>     @@ Documentation/git-rm.adoc: still uses a `.git` directory, `git rm` m=
oves the sub
>       the submodule's history. If it exists the `submodule.<name>` section=

>       in the linkgit:gitmodules[5] file will also be removed and that file=

>      -will be staged (unless `--cached` or `-n` are used).
>     -+will be staged (unless `-n` is used; with `--cached`, only the stage=
d
>     -+`.gitmodules` is updated, leaving the working tree file alone).
>     ++will be staged (unless `-n` is used).  With `--cached`, the section i=
s
>     ++removed from the `.gitmodules` file staged in the index, leaving the=

>     ++working tree file untouched; without it, the section is removed from=

>     ++the working tree file and the result is staged.
>=20
>       A submodule is considered up to date when the `HEAD` is the same as
>       recorded in the index, no tracked files are modified and no untracke=
d
>     @@ t/t3600-rm.sh: test_expect_success 'rm --cached leaves work tree of=
 populated su
>      +    test_when_finished "rm -f gitmodules.index" &&
>      +    test_must_fail git config -f gitmodules.index submodule.sub.url &=
&
>      +    test_must_fail git config -f gitmodules.index submodule.sub.path=

>     ++'
>     ++
>     ++test_expect_success 'rm --cached updates staged .gitmodules without a=
 working tree' '
>     ++    git reset --hard &&
>     ++    git submodule update &&
>     ++    git clone --bare "$(pwd)" "$(pwd)/bare.git" &&
>     ++    git -C bare.git read-tree HEAD &&
>     ++    git -C bare.git rm --cached submod &&
>     ++    git -C bare.git ls-files >bare.ls &&
>     ++    test_when_finished "rm -rf bare.git bare.ls" &&
>     ++    test_grep ! "^submod$" bare.ls &&
>     ++    git -C bare.git show :.gitmodules >gitmodules.index &&
>     ++    test_must_fail git config -f gitmodules.index submodule.sub.url &=
&
>     ++    test_must_fail git config -f gitmodules.index submodule.sub.path=

>     ++'
>     ++
>     ++test_expect_success 'rm -n --cached does not touch staged .gitmodule=
s' '
>     ++    git reset --hard &&
>     ++    git submodule update &&
>     ++    oid=3D$(git rev-parse :.gitmodules) &&
>     ++    git rm -n --cached submod &&
>     ++    test_path_is_dir submod &&
>     ++    test "$(git rev-parse :.gitmodules)" =3D "$oid"
>     ++'
>     ++
>     ++test_expect_success 'rm --cached keeps other sections in staged .git=
modules' '
>     ++    git reset --hard &&
>     ++    git submodule update &&
>     ++    git config -f .gitmodules submodule.other.path other &&
>     ++    echo "# keep me" >>.gitmodules &&
>     ++    git add .gitmodules &&
>     ++    git rm --cached submod &&
>     ++    git show :.gitmodules >gitmodules.index &&
>     ++    test_when_finished "rm -f gitmodules.index" &&
>     ++    test_grep "^# keep me$" gitmodules.index &&
>     ++    git config -f gitmodules.index submodule.other.path &&
>     ++    test_must_fail git config -f gitmodules.index submodule.sub.url &=
&
>     ++    test_must_fail git config -f gitmodules.index submodule.sub.path=

>     ++'
>     ++
>     ++test_expect_success 'rm --cached refuses non-blob staged .gitmodules=
' '
>     ++    git reset --hard &&
>     ++    git submodule update &&
>     ++    oid=3D$(git rev-parse HEAD^{tree}) &&
>     ++    git update-index --add --cacheinfo 160000,$oid,.gitmodules &&
>     ++    rm .gitmodules &&
>     ++    test_must_fail git rm --cached submod 2>err &&
>     ++    test_grep "staged .*.gitmodules. is not a blob" err &&
>     ++    test "$(git rev-parse :.gitmodules)" =3D "$oid"
>       '
>=20
>       test_expect_success 'rm --dry-run does not touch the submodule or .g=
itmodules' '
>=20
> --
> gitgitgadget
