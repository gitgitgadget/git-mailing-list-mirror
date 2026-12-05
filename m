Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796483744;
	b=S2ckoZ+IRPqM8O4+t/vzFAkhTbVmRSfU8l1p/yBTXGrs/EPxgOodqspt9DdQ/3rbsWV4
	 uFFFcg6GHapal1DpzZXgQNlmSKhw53xysOnUMUdCqQkxZPzFeVgiPqThCi7m5XyimACl8
	 5gFtueBTWJH2aCJJzdD/pQzcXDqzvlrTDC2hw9e2VS4TzyfUxKSYlE9s/J8h96a6aFJMl
	 OlqLguXYEMQbmGVXhwYtBIHj283TvLqn1h02q21Lqs7V/mGlXZk9aMBoG5iHfgIBIQdXb
	 gCPskvY9vUgVgtk/Hlk7ypu3X33DIETCED2ZzMIhRAIF6z5tc/YaHz7qNqPbveRSshg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jeivh2K3syHV7M10DjGqoEqEON0NdHJva9PJDfl8MRU=;
	b=fRfIEyOBMb4riX4AInfRyF/7yvvInSm4PZ6gdsN5fQrxsaQQPRRB2znrkHo0zhLmtaC0
	 bBFf7n2Vy27rAVOsjBpKxEHbhrA80hOpzEsuZcYTc/zydeMWPFIxNZLAqwzONEiNox1Nr
	 ykFxTu+HlqyI3QFSIiDgtrz5eQfS1PD+bG+O3zjt3xFog494hZDtcwVEEUg0WCvGEBOZv
	 T4Q9E5IbrcJ982cRHW2qXx7Jpzdz4/N/d5n5RTOZ3zSMOjw8bKl9TUDVJq0VDRaRySWQt
	 jEy3SD0r5097Hy+3/XUmstiDvGInfuyV4kJMJaoAjzMvmsw7U8OmNkWdjADaADqD4Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCu2DsLQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2BF606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 15:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCu2DsLQ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cddac941ed1so843178a12.2
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 07:15:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796483743; cv=none;
        d=google.com; s=arc-20260327;
        b=hzcvCYhoLZHM7VtRwOX0TrgU7XM14Dg9lzbtWrKaoeBF7Iw4oDLo0DZefGoP64V+Gy
         iIZ+gaTAOZgy4ZSZgiQvub0EqYU6HFJ4z3DxZ+KzunGYJkZzy9B4teJcrrNGmxivUd3X
         y2EJVRtSfg8hJkq6ZTwUJJx9+6FK+VDSYJ4wxppnG+xv1zSIkc/1G8TWU8zI93OqS+yv
         WUE/cR37Omob9wcTJEsFTTFg7D8MwGBApL9e9Btxi2LPn8FEgotmWHA2sPM/hNaXqjQd
         uZAwjN+J1vUl/AIkoBaU+ZkAwsGfCzRey69NWOoStFYQBTnsb8Lgwrd3V9jDlsfuDDbM
         qqFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jeivh2K3syHV7M10DjGqoEqEON0NdHJva9PJDfl8MRU=;
        fh=Uy2gxCkOfWG2UB3ClsLXSjPKSSLfAW6LRmAtOaEHq3s=;
        b=BXD2eI8xtd6EDRZeAGU5iFVwNxcvBFVa3s02alQNZx7Rr1fD8WIkOlLuB7qc0WKGn4
         xDn9wKx73XIqb5BUOlWuUWwKFvXA2VjnQ4rvorVCeTS3mEpjZUlanOHYYHfCzZYpl48m
         PfWLqiASMa5gHsI8Z6ArI9KT55cUW7ZO4BtpM0h+wvhSkYgApSdoAwTqvqPEfvREiHfG
         DDOvvVrONMxWdLVrum5QsXVih+MXtPJjcidxvce5rfqm7np/6Jox2/LAMmePE7CKbUov
         7zZyoE35MTYe+1ukkkd/WIKM6hFGZRxqHbHSeiVxF9RuMGv34xngalNQpZ7zSC3Xl4S2
         pQgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796483743; x=1797088543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jeivh2K3syHV7M10DjGqoEqEON0NdHJva9PJDfl8MRU=;
        b=CCu2DsLQ8WEEZvtAp6mt7yq8U/8URSz2ACH87DpsVCZaNbJvQs0MehSoHQG30abZVF
         gnwKEqN2aiRILyqd49/RbW7zNhgUtZI/Mnjler2FvOdE1DvY7ir/EmxD0w1ZLMKl3U5G
         KQ/w0OJJnl4+3+QklGLCHO1AzXZQAVUfRwuRmEaTn1A8n/Jq2uZ4T16DJBAI9HuhTsr5
         y4b6Niue2ivpt0cmb0MpdHxafMPPHLauO8veMmqwqbS+2Xtcb6alYOxMYSmct6VyJJ6v
         HP1mWdWwerawR1f8MHdnPqsdh7Bbh6KrtGWjn/mML6YW1R5QyIvAB6IxHuTkE3I6o9YA
         E/5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483743; x=1797088543;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jeivh2K3syHV7M10DjGqoEqEON0NdHJva9PJDfl8MRU=;
        b=POjaVFPu2XIXFl8jThzx96J0bMZyOa5z5e5gifE021fBdZjg+xtGkgKbKgxsog+ovr
         1O4yYsrBCaWQLEPdIy2qvl2Eil9oMNZs17wnZIo67YeEg3x2+wRZ+zs6VksGwTqzDVjp
         +CCEipDEDGRzb7KY9zCnUPa0slBTm8KSZ0nfOIEgaCGw/lisTq5gk0Zz6yZ7ht9tyXlO
         I8s+1hJJi0Qz/m+oSM5eerOcTuYnAbQPkn3c0LKkIOXZLeHDhfUBdY5BgtMNXMisEyVj
         2A/6ApXH6CEGYX2ks77rBz1rivI0eBTT6neLWZEYkvZF2isicfImaj1cHUFTthERPot8
         4O0A==
X-Gm-Message-State: AB4q+uFBiwcTf26Ne/WbIpvWaAp6LZrHcdA3DxP5Wxd1sEmFJkYkeKhH
	MMsL6vfeF/m0dt91dWQ51dk26gY9STdDnwbI1TPPwvYgUk9/wilHsE1yFSRV0+OXVPEj5hvEmIB
	ogp2UvAOepKvfe2vWnQiSyyHh44YWSLo=
X-Gm-Gg: AZFdTZdA9ZTOqi/Ui8jEcaVMLpOn0434OF1kBkPm6mIIo4ZG6+rQ0B5gUzfym/BdhiO
	OYOQ5qu/SvtVqwX9WbCpN0+dVGv8gqPHfIEuHGn5ZZfs46nwEmytzsW9rNX2ljAzx/2AiD1A/Dp
	vqPjOm7B+LKUsjHl7w8N763krzuUYnH7fYm/vJqrOctMiHj7x+6fX+Se1qphfXyDadAW6VDHCAs
	VOCju3T2OBVs/O7jFFE/op4cLMaXwZ6xLf29gBJ3eDPUzUwDgoybaivzSheGUDPqgjfxWUoTARh
	hOST3eSQu+sRRDaNckKoXol7+lFdAEoNfQnrx9s2lBv5hdHa4w6iTR8VFMJjfeZhpONP/vNkD/1
	dx9R/opSdAB0J0ikGxAFbj12RJVeLRrpNGW54iuWCMFGfhNpYixGb+d/mTWp0at+TDqi1sGkehL
	2/eEa/LEuM+I6HLr/gan//KQQxEECQfrSszVxHDm8GmmRZswOZvn8HZBIl+erHPjt3
X-Received: by 2002:a17:90b:52d0:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b5e0623fc8mr4307081a91.11.1796483742597; Sat, 05 Dec 2026
 07:15:42 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2349.git.1796455144.gitgitgadget@gmail.com> <66bb3de1d1caf138cf04d23bb8e6dcc9238af4a8.1796455144.git.gitgitgadget@gmail.com>
In-Reply-To: <66bb3de1d1caf138cf04d23bb8e6dcc9238af4a8.1796455144.git.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Sat, 5 Dec 2026 10:15:31 -0500
X-Gm-Features: Aa3M54oHylNPMSSgYA0aizV2Rau-5ggPX1WiZBVT803LGXdI9pf8CpNafCT-ivQ
Message-ID: <CALnO6CA_wRpOBW=fq9SHA0h2uzdJOcYWiUN7qYesuJTUOnLqMQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] rm: add --staged and --worktree
To: adam torres encarnacion via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Elijah Newren <newren@gmail.com>, =?UTF-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41jIER1eQ==?= <pclouds@gmail.com>, 
	adam torres encarnacion <admr0805@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 2:19=E2=80=AFAM adam torres encarnacion via
GitGitGadget <gitgitgadget@gmail.com> wrote:
>
> From: adam torres encarnacion <admr0805@gmail.com>
>
> `git rm` has no way to remove paths from the working tree only. Further,
> the lack of consistency between `rm` (which uses `--cached`) and commands
> like `restore` (which uses `--staged`) makes the interface confusing.
>
> In a 2019 discussion, Junio argued that a `--staged` alias just to achiev=
e
> parity adds nothing unless `rm`, too, gains a working tree only option [1=
].
>
> Add `--worktree`, `--staged`, and make `--cached` a synonym for `--staged=
`,
> matching `git restore`. By default, `git rm` runs `--worktree` and
> `--staged`, which is logically equivalent to what we already do.

Mental note: "command runs --option" is not really how our docs talk
about a command line, is it?

> Refuse `git rm --worktree` without `--staged` on a submodule & tell the
> user to run `git submodule deinit` instead. This is because 1.) deleting =
the
> folder & removing its entry from `.gitmodules` would affect the index, wh=
ich
> is weird for a "worktree only" flag, and 2.) `git submodule deinit` alrea=
dy
> covers removing only a submodule's working tree.
>
> [1] https://lore.kernel.org/git/xmqq4l73ztxf.fsf@gitster-ct.c.googlers.co=
m/
>
> Signed-off-by: adam torres encarnacion <admr0805@gmail.com>
> ---
>  Documentation/git-rm.adoc | 41 +++++++++++++++++------------
>  builtin/rm.c              | 51 +++++++++++++++++++++++++-----------
>  t/t3600-rm.sh             | 54 ++++++++++++++++++++++++++++++++++++---
>  3 files changed, 112 insertions(+), 34 deletions(-)
>
> diff --git a/Documentation/git-rm.adoc b/Documentation/git-rm.adoc
> index 67061e961f..0ac47b381e 100644
> --- a/Documentation/git-rm.adoc
> +++ b/Documentation/git-rm.adoc
> @@ -8,20 +8,19 @@ git-rm - Remove files from the working tree and from th=
e index
>  SYNOPSIS
>  --------
>  [synopsis]
> -git rm [-f | --force] [-n] [-r] [--cached] [--ignore-unmatch]
> -       [--quiet] [--pathspec-from-file=3D<file> [--pathspec-file-nul]]
> +git rm [-f | --force] [-n] [-r] [-W | --worktree] [-S | --staged]
> +       [--cached] [--ignore-unmatch] [--quiet]
> +       [--pathspec-from-file=3D<file> [--pathspec-file-nul]]
>         [--] [<pathspec>...]
>
>  DESCRIPTION
>  -----------
> -Remove files matching pathspec from the index, or from the working tree
> -and the index. `git rm` will not remove a file from just your working
> -directory. (There is no option to remove a file only from the working
> -tree and yet keep it in the index; use `/bin/rm` if you want to do
> -that.) The files being removed have to be identical to the tip of the
> -branch, and no updates to their contents can be staged in the index,
> +Remove files matching pathspec from the index, the working tree, or
> +both. By default, `git rm` removes from both. The files being removed
> +have to be identical to the tip of the branch, and no updates to their
> +contents can be staged in the index,

Hm. Do we really want to lose this limitation? It is more consistent
to not reject "git rm -W" without "-S", and I suppose we don't risk
losing data.

I'm just wondering why this existed in the first place---the docs
blame points to 25dc720077 (Clarify and fix English in "git-rm"
documentation, 2008-04-16), but that doesn't really explain where the
limitation came from.

So, maybe it's ok to have this mode now.

>  though that default behavior can be overridden with the `-f` option.
> -When `--cached` is given, the staged content has to
> +When running `--staged` without `--worktree`, the staged content has to

Here's that "run --option" construct again: the form we usually use is
"When --option is given" or similar. Let's stick with that.

>  match either the tip of the branch or the file on disk,
>  allowing the file to be removed from just the index. When
>  sparse-checkouts are in use (see linkgit:git-sparse-checkout[1]),
> @@ -64,10 +63,18 @@ For more details, see the _<pathspec>_ entry in linkg=
it:gitglossary[7].
>         the list of files (useful when filenames might be mistaken
>         for command-line options).
>
> +`-W`::
> +`--worktree`::
> +       Remove paths from the working tree. Paths stay in the
> +       index unless paired with `--staged`.
> +
> +`-S`::
> +`--staged`::
> +       Remove paths from the index. Paths stay in the working
> +       tree, whether modified or not, unless paired with `--worktree`.
> +
>  `--cached`::
> -       Use this option to unstage and remove paths only from the index.
> -       Working tree files, whether modified or not, will be
> -       left alone.
> +       Synonym for `--staged`.
>
>  `--ignore-unmatch`::
>         Exit with a zero status even if no files matched.
> @@ -146,7 +153,7 @@ your working tree is dirty so that you cannot use `gi=
t commit -a`),
>  use the following command:
>
>  ----------------
> -git diff --name-only --diff-filter=3DD -z | xargs -0 git rm --cached
> +git diff --name-only --diff-filter=3DD -z | xargs -0 git rm --staged
>  ----------------
>
>  SUBMODULES
> @@ -157,9 +164,11 @@ tree, as their repository lives inside the `.git` di=
rectory of the
>  superproject. If a submodule (or one of those nested inside it)
>  still uses a `.git` directory, `git rm` moves the submodules
>  git directory into the superprojects git directory to protect
> -the submodule's history. If it exists the `submodule.<name>` section
> -in the linkgit:gitmodules[5] file will also be removed and that file
> -will be staged (unless `--cached` or `-n` are used).
> +the submodule's history. If it exists the `submodule.<name>`
> +section in the linkgit:gitmodules[5] file will also be removed and
> +that file will be staged (unless `--staged` is used without `--worktree`=
,
> +or `-n` is used). Using `--worktree` without `--staged` on a submodule i=
s
> +refused; see `deinit` below.
>
>  A submodule is considered up to date when the `HEAD` is the same as
>  recorded in the index, no tracked files are modified and no untracked
> diff --git a/builtin/rm.c b/builtin/rm.c
> index 081d0bc375..4160bdefe4 100644
> --- a/builtin/rm.c
> +++ b/builtin/rm.c
> @@ -26,8 +26,9 @@
>  #include "pathspec.h"
>
>  static const char * const builtin_rm_usage[] =3D {
> -       N_("git rm [-f | --force] [-n] [-r] [--cached] [--ignore-unmatch]=
\n"
> -          "       [--quiet] [--pathspec-from-file=3D<file> [--pathspec-f=
ile-nul]]\n"
> +       N_("git rm [-f | --force] [-n] [-r] [-W | --worktree] [-S | --sta=
ged]\n"
> +          "       [--cached] [--ignore-unmatch] [--quiet]\n"
> +          "       [--pathspec-from-file=3D<file> [--pathspec-file-nul]]\=
n"
>            "       [--] [<pathspec>...]"),
>         NULL
>  };
> @@ -164,7 +165,7 @@ static int check_local_mod(struct object_id *head, in=
t index_only)
>                  * the current commit in the index.
>                  *
>                  * In such a case, you would need to --force the
> -                * removal.  However, "rm --cached" (remove only from
> +                * removal.  However, "rm --staged" (remove only from
>                  * the index) is safe if the index matches the file in
>                  * the work tree or the HEAD commit, as it means that
>                  * the content being removed is available elsewhere.
> @@ -196,8 +197,8 @@ static int check_local_mod(struct object_id *head, in=
t index_only)
>                 /*
>                  * If the index does not match the file in the work
>                  * tree and if it does not match the HEAD commit
> -                * either, (1) "git rm" without --cached definitely
> -                * will lose information; (2) "git rm --cached" will
> +                * either, (1) "git rm" without --staged definitely
> +                * will lose information; (2) "git rm --staged" will
>                  * lose information unless it is about removing an
>                  * "intent to add" entry.
>                  */
> @@ -226,7 +227,7 @@ static int check_local_mod(struct object_id *head, in=
t index_only)
>                              "staged in the index:",
>                              "the following files have changes "
>                              "staged in the index:", files_cached.nr),
> -                         _("\n(use --cached to keep the file,"
> +                         _("\n(use --staged to keep the file,"
>                             " or -f to force removal)"),
>                           &errs);
>         string_list_clear(&files_cached, 0);
> @@ -235,7 +236,7 @@ static int check_local_mod(struct object_id *head, in=
t index_only)
>                           Q_("the following file has local modifications:=
",
>                              "the following files have local modification=
s:",
>                              files_local.nr),
> -                         _("\n(use --cached to keep the file,"
> +                         _("\n(use --staged to keep the file,"
>                             " or -f to force removal)"),
>                           &errs);
>         string_list_clear(&files_local, 0);
> @@ -243,7 +244,8 @@ static int check_local_mod(struct object_id *head, in=
t index_only)
>         return errs;
>  }
>
> -static int show_only =3D 0, force =3D 0, index_only =3D 0, recursive =3D=
 0, quiet =3D 0;
> +static int show_only =3D 0, force =3D 0, recursive =3D 0, quiet =3D 0;
> +static int worktree =3D -1, staged =3D -1;
>  static int ignore_unmatch =3D 0, pathspec_file_nul;
>  static int include_sparse;
>  static char *pathspec_from_file;
> @@ -251,7 +253,9 @@ static char *pathspec_from_file;
>  static struct option builtin_rm_options[] =3D {
>         OPT__DRY_RUN(&show_only, N_("dry run")),
>         OPT__QUIET(&quiet, N_("do not list removed files")),
> -       OPT_BOOL( 0 , "cached",         &index_only, N_("only remove from=
 the index")),
> +       OPT_BOOL('S', "staged",         &staged,     N_("remove from the =
index")),
> +       OPT_BOOL('W', "worktree",       &worktree,   N_("remove from the =
working tree")),
> +       OPT_BOOL( 0 , "cached",         &staged,     N_("synonym for --st=
aged")),
>         OPT__FORCE(&force, N_("override the up-to-date check"), PARSE_OPT=
_NOCOMPLETE),
>         OPT_BOOL('r', NULL,             &recursive,  N_("allow recursive =
removal")),
>         OPT_BOOL( 0 , "ignore-unmatch", &ignore_unmatch,
> @@ -277,6 +281,19 @@ int cmd_rm(int argc,
>         argc =3D parse_options(argc, argv, prefix, builtin_rm_options,
>                              builtin_rm_usage, 0);
>
> +       if (worktree =3D=3D -1 && staged =3D=3D -1) {
> +               worktree =3D 1;
> +               staged =3D 1;
> +       } else {
> +               if (worktree =3D=3D -1)
> +                       worktree =3D 0;
> +               if (staged =3D=3D -1)
> +                       staged =3D 0;
> +               if (!worktree && !staged)
> +                       die(_("neither '%s' or '%s' is specified"),
> +                           "--staged", "--worktree");
> +       }
> +
>         parse_pathspec(&pathspec, 0,
>                        PATHSPEC_PREFER_CWD,
>                        prefix, argv);
> @@ -295,7 +312,7 @@ int cmd_rm(int argc,
>         if (!pathspec.nr)
>                 die(_("No pathspec was given. Which files should I remove=
?"));
>
> -       if (!index_only)
> +       if (worktree)
>                 setup_work_tree(the_repository);
>
>         prepare_repo_settings(the_repository);
> @@ -324,6 +341,10 @@ int cmd_rm(int argc,
>                 ALLOC_GROW(list.entry, list.nr + 1, list.alloc);
>                 list.entry[list.nr].name =3D xstrdup(ce->name);
>                 list.entry[list.nr].is_submodule =3D S_ISGITLINK(ce->ce_m=
ode);
> +               if (list.entry[list.nr].is_submodule && worktree && !stag=
ed)
> +                       die(_("cannot remove submodule '%s' with '%s' alo=
ne\n"
> +                             "(use 'git submodule deinit' to remove its =
working tree)"),
> +                           ce->name, "--worktree");
>                 if (list.entry[list.nr++].is_submodule &&
>                     !is_staging_gitmodules_ok(the_repository->index))
>                         die(_("please stage your changes to .gitmodules o=
r stash them to proceed"));
> @@ -365,7 +386,7 @@ int cmd_rm(int argc,
>         clear_pathspec(&pathspec);
>         free(seen);
>
> -       if (!index_only)
> +       if (worktree)
>                 submodules_absorb_gitdir_if_needed();
>
>         /*
> @@ -382,7 +403,7 @@ int cmd_rm(int argc,
>                 struct object_id oid;
>                 if (repo_get_oid(the_repository, "HEAD", &oid))
>                         oidclr(&oid, the_repository->hash_algo);
> -               if (check_local_mod(&oid, index_only))
> +               if (check_local_mod(&oid, !worktree))
>                         exit(1);
>         }
>
> @@ -395,7 +416,7 @@ int cmd_rm(int argc,
>                 if (!quiet)
>                         printf("rm '%s'\n", path);
>
> -               if (remove_file_from_index(the_repository->index, path))
> +               if (staged && remove_file_from_index(the_repository->inde=
x, path))
>                         die(_("git rm: unable to remove %s"), path);
>         }
>
> @@ -403,14 +424,14 @@ int cmd_rm(int argc,
>                 return 0;
>
>         /*
> -        * Then, unless we used "--cached", remove the filenames from
> +        * Then, if "--worktree" is in effect, remove the filenames from
>          * the workspace. If we fail to remove the first one, we
>          * abort the "git rm" (but once we've successfully removed
>          * any file at all, we'll go ahead and commit to it all:
>          * by then we've already committed ourselves and can't fail
>          * in the middle)
>          */
> -       if (!index_only) {
> +       if (worktree) {
>                 int removed =3D 0, gitmodules_modified =3D 0;
>                 struct strbuf buf =3D STRBUF_INIT;
>                 int flag =3D force ? REMOVE_DIR_PURGE_ORIGINAL_CWD : 0;
> diff --git a/t/t3600-rm.sh b/t/t3600-rm.sh
> index a371ea690e..d12c3448d4 100755
> --- a/t/t3600-rm.sh
> +++ b/t/t3600-rm.sh
> @@ -185,6 +185,42 @@ test_expect_success 'remove intent-to-add file witho=
ut --force' '
>         git rm --cached intent-to-add
>  '
>
> +test_expect_success 'rm --staged keeps the file on disk and removes it f=
rom the index' '
> +       echo content >staged-only &&
> +       git add staged-only &&
> +       git commit -m "add staged-only" &&
> +       git rm --staged staged-only &&
> +       test_path_is_file staged-only &&
> +       test_must_fail git ls-files --error-unmatch staged-only
> +'
> +
> +test_expect_success 'rm --worktree deletes the file and keeps it in the =
index' '
> +       echo content >worktree-only &&
> +       git add worktree-only &&
> +       git commit -m "add worktree-only" &&
> +       git rm --worktree worktree-only &&
> +       test_path_is_missing worktree-only &&
> +       git ls-files --error-unmatch worktree-only
> +'
> +
> +test_expect_success 'rm --staged --worktree removes the file from both' =
'
> +       echo content >staged-and-worktree &&
> +       git add staged-and-worktree &&
> +       git commit -m "add staged-and-worktree" &&
> +       git rm --staged --worktree staged-and-worktree &&
> +       test_path_is_missing staged-and-worktree &&
> +       test_must_fail git ls-files --error-unmatch staged-and-worktree
> +'
> +
> +test_expect_success 'rm --no-staged --no-worktree fails' '
> +       echo content >neither &&
> +       git add neither &&
> +       git commit -m "add neither" &&
> +       test_must_fail git rm --no-staged --no-worktree neither &&
> +       test_path_is_file neither &&
> +       git ls-files --error-unmatch neither
> +'
> +
>  test_expect_success 'Recursive test setup' '
>         mkdir -p frotz &&
>         echo qfwfq >frotz/nitfol &&
> @@ -394,6 +430,18 @@ test_expect_success 'rm --cached leaves work tree of=
 populated submodules and .g
>         git config -f .gitmodules submodule.sub.path
>  '
>
> +test_expect_success 'rm --worktree on a submodule fails and leaves it al=
one' '
> +       git reset --hard &&
> +       git submodule update &&
> +       test_must_fail git rm --worktree submod 2>err &&
> +       test_grep "cannot remove submodule .submod. with .--worktree. alo=
ne" err &&
> +       test_path_is_dir submod &&
> +       test_path_is_file submod/.git &&
> +       git diff-index --exit-code HEAD &&
> +       git config -f .gitmodules submodule.sub.url &&
> +       git config -f .gitmodules submodule.sub.path
> +'
> +
>  test_expect_success 'rm --dry-run does not touch the submodule or .gitmo=
dules' '
>         git reset --hard &&
>         git submodule update &&
> @@ -837,7 +885,7 @@ test_expect_success 'rm file with local modification'=
 '
>         cat >expect <<-\EOF &&
>         error: the following file has local modifications:
>             foo.txt
> -       (use --cached to keep the file, or -f to force removal)
> +       (use --staged to keep the file, or -f to force removal)
>         EOF
>         git commit -m "testing rm 3" &&
>         echo content3 >foo.txt &&
> @@ -859,7 +907,7 @@ test_expect_success 'rm file with changes in the inde=
x' '
>         cat >expect <<-\EOF &&
>         error: the following file has changes staged in the index:
>             foo.txt
> -       (use --cached to keep the file, or -f to force removal)
> +       (use --staged to keep the file, or -f to force removal)
>         EOF
>         git reset --hard &&
>         echo content5 >foo.txt &&
> @@ -885,7 +933,7 @@ test_expect_success 'rm files with two different erro=
rs' '
>         (use -f to force removal)
>         error: the following file has changes staged in the index:
>             bar1.txt
> -       (use --cached to keep the file, or -f to force removal)
> +       (use --staged to keep the file, or -f to force removal)
>         EOF
>         echo content >foo1.txt &&
>         git add foo1.txt &&
> --
> gitgitgadget
>
>


--=20
D. Ben Knoble
