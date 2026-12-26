Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276751;
	b=Qacce6U9YdDGTfQRe503oL/ToyPA/UaZw9yAyzh4OXDpsYF1D/NKxbV+8rtQTdlWcNcy
	 6+oEF90qtFW/Nkcbixb+CsJ1cTVtNRRis/V3Zc1HnoAuBx5UgvdoWCgpQmIrqbsw8UCL8
	 OyY1G8hExpJ2c4SXOjnlSuzRlQFes1hKgns8C0XwFTP4748cXeBGPWJEL7WRNde0SilrG
	 ovl6wG3aGROAMKDNqxbUp32vH4FO7x1mdc0ZGBm9dF/W/AdFsvVNei7Wb/e4YZu2oQLcX
	 P0W7pW87E8bn9jxDqZ1+/Bju7040jFdOZiDaYLRAhGR9UuWZfU8IAC6zagoW+Fsd4Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=6FaD/o9PHnW8jQPTLbOPHyzaM8oaXf4GSWPXjrX7khA=;
	b=ssrlOR4anSz3iFLwDU+BlhvNKDPfltfKFrW3aZLWkW1eI7ivpM1mPQxCvWaG7QNIIYL3
	 0PLE0vzidDj9Qr1vOfBgjYv8+2MaQ4QZR+S7Gbx8avhzEYzFaj/ztVHz2VnGYeuULE3j9
	 HNxApkJEGtPfP+Z+OHRCew18/7E3ElsX6uNvrgX5a/f5hZIPefY8+MJGQ9C/l/JuPRpOO
	 n5kC6L0Esr9xCPKW2VDzttlzQEec+SrBfrlMnQFFXGzM409dXWEkqtlvdd6QhTcwGn9W/
	 ew9Y0w/3iEmoKhMNUM59MYy/mYCGqBSbe4kfpv1vYylDNKwJFcuon9Z6wwoBo7KTc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kss9rjj3;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A32606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 09:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kss9rjj3
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b91030a189so32873567b3.3
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 01:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276750; x=1798881550; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6FaD/o9PHnW8jQPTLbOPHyzaM8oaXf4GSWPXjrX7khA=;
        b=Kss9rjj35vUMTrljF9UFF9tTF7qVQ0TMhqfYdvSudD6do7hS+BqcQOXgfqilpUdi4N
         x/rLPCaolxX1Dvk6+jDRTiTgaNyTbpH3QYlD2kauorWsKwSE1nKAcFcbjD7L8uV5FneH
         RwW5VLQUC3yUMtNBKJfZaFiSSdKtZ/qlFtzwICv71jCirRBN0HkqqqHuibq++f7BtuGH
         zemXB6wKZ1B4lWISASRPEPDsGZtkcXXYz39YtQiMsKv+PZA7YtjJqQ0I97+5221xDPtR
         1u7k87AIGsFDo+bbSo2YaFTZ7JSLPmxDxYt+B6+OudeyuS7QlSsvA4lPWhD+mQvMqvcf
         oATA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276750; x=1798881550;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6FaD/o9PHnW8jQPTLbOPHyzaM8oaXf4GSWPXjrX7khA=;
        b=ugMJLSFuXIyqOU5gaHI1iUjoVRGu/n/ThBfPtybqJSRZOcDRwf9HsuqfDqjLU/aOuv
         SnnkhqXgt86kSnpY2+/L9W7OKACoBB9JzX4rGqUE1YR9pb+oPKKzuBzojQSanRUU8hKL
         +kTZQdEpDAdnF7D71kMStKwzsYc4JI3lWfjlrp5igi2tTCeD/6RbTny5/WKhGHR8DATd
         w5dxu7HfBGj/m9iS0YG+C3be+7xp+sto20vTXtqicBjHRqT0SpPvTlDkNZNbUXfxPo6b
         f8kqT/GWfSK+B9QWdeIusJpHuAUF2/HeRI5zOejNiCXhPq4xNb4MA73yaPD46kkER/QW
         HAIA==
X-Gm-Message-State: AB4q+uHEf1fwXFlYWQlcjgbuNLZ+bUo9iy4WjdyoSChGQDf6XYO2DQLp
	5AOrDMuVJuP+ahZPVmRoMsoTMi3Xi2H8I9FtviTlzEI4DKmYS1LZK6QvicuGCI8A
X-Gm-Gg: AZFdTZfbdphcQ8XP9cq5vRFBjS9nKslahC02MHrr+hS0CwjCbpDD9Ld3Pmn1vFZI3qb
	e88tueJzS7s2ywhN8wxP+/0NyaxF9XQu3dhgKPGmKzePVHVio3NKNY21KGgGCChH5IaECJy5y+m
	eC4ezGQqWl541aYD0+M/ArUL+5kX/XJaQ9rvMAhMJvirBdFOcQxtHEoznP931Ss+TrbHLH3WE8T
	E5l1GSe0OrgoHi8kiRJbeXhGBtVhwDcdoUL5HZeyu+npDLUCEyEx4/hy6+GnEqP90lqczQExhE0
	8HzChlhH8OwI0S0pqrichuav2qyxQRLLnynRwUuFc/KL9OnkMNx1HjIRlGMszIqULwxniQuq52A
	S8KUJy85wg7y56d7az6DerA+lNVU3TevqQBtTlUg+wN1MYDlyaEcI+9V4nNpGU1JD+Iop8K7Bjg
	LWtcqwffrQfX6KoBXBbvHoRsPFqsv2EWwTyySHrGs+objyd8ZAIKhhNoYPBcNGYEJGQCrYTn6mS
	CGTsUQP+m/NNtxrt9SxGjUG/kJvITmEO7l8Wx9U1sxtc0QfI11bnswiMjmrfqXylOZOAZZPIB3p
	ERkle9z5Z/6SrHW+J+eZxGMxS1OQaRaf+SiW5YllpL83HA6PW0H1kCXQACjecPwi800N45PE1Qe
	37DFiwtoW4fD2mfs7K0MLejw+D3GjiM18V7L2HKhUN8aDt1sEOCUJnKGevte36MivTX4unj6L6f
	RlmNysNpsxaV/5TegShjcV4Tc=
X-Received: by 2002:a05:690c:c6c9:b0:8b7:5954:a729 with SMTP id 00721157ae682-8b9190a4ae1mr31869347b3.2.1798276750064;
        Sat, 26 Dec 2026 01:19:10 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:817b:502f:c3a3:c39f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm85361067b3.8.2026.12.26.01.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:19:09 -0800 (PST)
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
Subject: Re: [PATCH] rm: avoid rereading trees for every path
Date: Sat, 26 Dec 2026 04:18:57 -0500
Message-Id: <E4BA6859-4617-4446-8FBA-06F8286FB0F2@gmail.com>
References: <pull.2397.git.1798255681328.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Sumit Kumar <sumitkanpur2005@gmail.com>
In-Reply-To: <pull.2397.git.1798255681328.gitgitgadget@gmail.com>
To: Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 25 d=C3=A9c. 2026 =C3=A0 22:28, Sumit Kumar via GitGitGadget <gitgitgad=
get@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFFrom: Sumit Kumar <sumitkanpur2005@gmail.com>
>=20
> Unless --force is given, "git rm" compares each path with HEAD before
> removing it. check_local_mod() does so with get_tree_entry(), which
> starts from the root tree and reads and scans every tree on the way
> again for each path. Removing many files from a large directory is
> therefore quadratic in the size of that directory.

It=E2=80=99s not obvious to me : are you saying that at each file to remove,=
 we
check for local modifications by checking the entire tree ? That would be sl=
ow !

> The paths are in index order, which is also the order of tree entries.
> Keep the trees leading to the current path open and continue from the
> last position, so that each tree is read and scanned only once. As
> before, a path whose tree cannot be read counts as different from HEAD.
> Add a test for that.

A single pass would obviously be more efficient, nice.=20

I wonder if we accidentally create a race window though ?
Does the proposed code check for changes long before the removal or
immediately before ? I suppose either way leaves a possible TOCTOU bug,
including the original code, but a narrow window is better
than wider :)

> This was reported in [1], where keeping the trees open like this was
> suggested as one way to fix it. Running "diff-index --cached" up front
> was another, but it reports an unmerged path as changed even when our
> side matches HEAD, which this check does not.

I=E2=80=99m not sure I understand why the diff command would report
a change : this is the first time in the log message a merge is=20
mentioned ! If referencing the original report, providing enough detail
to be self-contained is appreciated.=20

>=20
> The new perf test, run on git.git (about 4,900 files), shows:
>=20
>  Test                  before            after
>  --------------------------------------------------------------
>  3600.2: rm --cached   1.03(1.00+0.03)   0.03(0.02+0.02) -97.1%
>=20
> [1] https://lore.kernel.org/git/xmqqbmkqa9vj.fsf@gitster.mtv.corp.google.c=
om
>=20
> Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
> ---
>    rm: avoid rereading trees for every path
>=20
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2397%2FS=
umit-Testings%2Frm-avoid-rereading-trees-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2397/Sumit-=
Testings/rm-avoid-rereading-trees-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2397
>=20
> builtin/rm.c       | 102 +++++++++++++++++++++++++++++++++++++++++----
> t/perf/p3600-rm.sh |  19 +++++++++
> t/t3600-rm.sh      |  18 ++++++++
> 3 files changed, 131 insertions(+), 8 deletions(-)
> create mode 100755 t/perf/p3600-rm.sh
>=20
> diff --git a/builtin/rm.c b/builtin/rm.c
> index 081d0bc375..b3e438dd77 100644
> --- a/builtin/rm.c
> +++ b/builtin/rm.c
> @@ -14,8 +14,10 @@
> #include "dir.h"
> #include "gettext.h"
> #include "hash.h"
> +#include "tree.h"
> #include "tree-walk.h"
> #include "object-name.h"
> +#include "odb.h"
> #include "parse-options.h"
> #include "read-cache.h"
>=20
> @@ -97,15 +99,92 @@ static void submodules_absorb_gitdir_if_needed(void)
>    }
> }
>=20
> +/*
> + * Looks up paths in HEAD. Paths must be asked for in index order, which i=
s
> + * also the order of tree entries, so we only ever move forward in a tree=
.
> + * "level" holds the open trees from the root down to "prefix".
> + */
> +struct head_level {
> +    struct tree_desc desc;
> +    void *buf;
> +    size_t prefix_len;
> +};
> +
> +struct head_walk {
> +    struct head_level *level;
> +    size_t nr, alloc;
> +    struct strbuf prefix;
> +};
> +
> +static int head_walk_push(struct head_walk *w, const struct object_id *oi=
d)
> +{
> +    struct head_level *l;
> +    size_t size;
> +    void *buf =3D odb_read_object_peeled(the_repository->objects, oid,
> +                       OBJ_TREE, &size, NULL);
> +
> +    if (!buf)
> +        return -1;
> +
> +    ALLOC_GROW(w->level, w->nr + 1, w->alloc);
> +    l =3D &w->level[w->nr++];
> +    l->buf =3D buf;
> +    init_tree_desc(&l->desc, oid, buf, size);
> +    l->prefix_len =3D w->prefix.len;
> +    return 0;
> +}
> +
> +static void head_walk_pop(struct head_walk *w)
> +{
> +    free(w->level[--w->nr].buf);
> +    if (w->nr)
> +        strbuf_setlen(&w->prefix, w->level[w->nr - 1].prefix_len);
> +}
> +
> +static int head_walk_find(struct head_walk *w, const char *name,
> +              struct object_id *oid, unsigned short *mode)
> +{
> +    while (w->nr > 1 && !starts_with(name, w->prefix.buf))
> +        head_walk_pop(w);
> +    if (!w->nr)
> +        return -1;
> +
> +    for (;;) {
> +        struct head_level *l =3D &w->level[w->nr - 1];
> +        const char *base =3D name + l->prefix_len;
> +        const char *slash =3D strchrnul(base, '/');
> +        unsigned int want =3D *slash ? S_IFDIR : S_IFREG;
> +        int cmp =3D -1;
> +
> +        /* A directory sorts as if its name ended with a slash. */
> +        while (l->desc.size) {
> +            const struct name_entry *e =3D &l->desc.entry;
> +
> +            cmp =3D base_name_compare(e->path, tree_entry_len(e),
> +                        e->mode, base, slash - base,
> +                        want);
> +            if (cmp >=3D 0)
> +                break;
> +            update_tree_entry(&l->desc);
> +        }
> +        if (!l->desc.size || cmp)
> +            return -1;
> +
> +        oidcpy(oid, &l->desc.entry.oid);
> +        *mode =3D l->desc.entry.mode;
> +        if (!*slash)
> +            return 0;
> +        strbuf_add(&w->prefix, base, slash - base + 1);
> +        if (head_walk_push(w, oid)) {
> +            strbuf_setlen(&w->prefix, l->prefix_len);
> +            return -1;
> +        }
> +    }
> +}
> +
> static int check_local_mod(struct object_id *head, int index_only)
> {
> -    /*
> -     * Items in list are already sorted in the cache order,
> -     * so we could do this a lot more efficiently by using
> -     * tree_desc based traversal if we wanted to, but I am
> -     * lazy, and who cares if removal of files is a tad
> -     * slower than the theoretical maximum speed?
> -     */
> +    struct head_walk walk =3D { .prefix =3D STRBUF_INIT };
>    int i, no_head;
>    int errs =3D 0;
>    struct string_list files_staged =3D STRING_LIST_INIT_NODUP;
> @@ -113,6 +192,8 @@ static int check_local_mod(struct object_id *head, int=
 index_only)
>    struct string_list files_local =3D STRING_LIST_INIT_NODUP;
>=20
>    no_head =3D is_null_oid(head);
> +    if (!no_head)
> +        head_walk_push(&walk, head);
>    for (i =3D 0; i < list.nr; i++) {
>        struct stat st;
>        int pos;
> @@ -188,7 +269,7 @@ static int check_local_mod(struct object_id *head, int=
 index_only)
>         * way as changed from the HEAD.
>         */
>        if (no_head
> -             || get_tree_entry(the_repository, head, name, &oid, &mode)
> +             || head_walk_find(&walk, name, &oid, &mode)
>             || ce->ce_mode !=3D create_ce_mode(mode)
>             || !oideq(&ce->oid, &oid))
>            staged_changes =3D 1;
> @@ -212,6 +293,11 @@ static int check_local_mod(struct object_id *head, in=
t index_only)
>                string_list_append(&files_local, name);
>        }
>    }
> +    while (walk.nr)
> +        head_walk_pop(&walk);
> +    free(walk.level);
> +    strbuf_release(&walk.prefix);
> +
>    print_error_files(&files_staged,
>              Q_("the following file has staged content different "
>                 "from both the\nfile and the HEAD:",
> diff --git a/t/perf/p3600-rm.sh b/t/perf/p3600-rm.sh
> new file mode 100755
> index 0000000000..9d2c335149
> --- /dev/null
> +++ b/t/perf/p3600-rm.sh
> @@ -0,0 +1,19 @@
> +#!/bin/sh
> +
> +test_description=3D'performance of git rm'
> +. ./perf-lib.sh
> +
> +test_perf_default_repo
> +test_checkout_worktree
> +
> +# The index was just written, so its entries look racy and every file wou=
ld
> +# be hashed. Make the index newer than the files to leave that out.
> +test_expect_success 'avoid racy index entries' '
> +    test-tool chmtime +60 .git/index
> +'
> +
> +test_perf 'rm --cached, all files (dry run)' '
> +    git rm -r -q --cached --dry-run .
> +'
> +
> +test_done
> diff --git a/t/t3600-rm.sh b/t/t3600-rm.sh
> index a371ea690e..049172d6fd 100755
> --- a/t/t3600-rm.sh
> +++ b/t/t3600-rm.sh
> @@ -900,4 +900,22 @@ test_expect_success 'rm empty string should fail' '
>    test_must_fail git rm -rf ""
> '
>=20
> +test_expect_success 'rm --cached works when a tree in HEAD is missing' '
> +    test_when_finished "rm -rf missing-tree" &&
> +    git init missing-tree &&
> +    (
> +        cd missing-tree &&
> +        mkdir dir &&
> +        echo one >dir/one &&
> +        echo two >two &&
> +        git add . &&
> +        git commit -m initial &&
> +        tree=3D$(git rev-parse HEAD:dir) &&
> +        rm .git/objects/$(test_oid_to_path $tree) &&
> +        git rm -r --cached . &&
> +        git ls-files >actual &&
> +        test_must_be_empty actual
> +    )
> +'
> +
> test_done
>=20
> base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
> --
> gitgitgadget
>=20
