Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061795;
	b=BXY/9pXVx/t+vxMvGA1QJ/bWDUNKU5YkyarUqybXyPtL1YCbRC6kvRY4WYNMqxZ2WMAh
	 OqOMpFw9eE6wlm4pPBXjIOi7wFGxvZ6+IQrsmpR/JCA8GTat9heK9WeCPo0YIfjLqJEDu
	 oMF8eiSUQZc1hiTVhtbIVNTNNpBJPSB08Q4Srjp8qC8UdRfvMfCS9fyrILkov9irzlPOz
	 EQsvXBsOgosdfiwbqDtLMAsctzIL2Iqm5rz7ahivgl1lFALiKKwWN+KWX/bHeW9PFXErP
	 U9qn6xVQt8CjZxGFcuvJmVW8z5KsYPi68mpTuUCEYsj8i28/BMZwJRgcZALvl4Yud2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:From:In-Reply-To:Cc:
	 Date:Message-Id:References:To:X-Mailer;
	bh=fEtEBt0jxBMBNuwFScVldtZNwS92vpve6qQ8+VPmv38=;
	b=yw7x083ouDKPv0VED1yKUXaG+wUdYSJOHWG8YNcXTYbkaMDKZ59vKKpAL4jqYbEtAtwI
	 AzhQBXI+6+t6xUVgrqsLnwazGEQnlUrT0FhfkneLiZ7rRatZv62ri8vk8SmyImGfuONM6
	 +x3Y0RSAQ+ZgWEke95JYvT1+YwXaOc8iG8Q+GyVZaYQ4qPyqfMF9z28kNQvwOzJ944DzV
	 XMB1hCORyJdXIb/X62jns5WGpcCq/uIJgkYkUHhX4B3W3udItJgexnxThZrOLsgwsU9/e
	 58pVgyQDl4G4vg6reUEPPsfK7TwNrmZrXSHJ0KDnIAyOI1cH/ZdaFJ2gWvO8Y/sVdEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDUT5dST;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB9B606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 21:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDUT5dST
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so21349637b3.2
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 13:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798061794; x=1798666594; darn=vger.kernel.org;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fEtEBt0jxBMBNuwFScVldtZNwS92vpve6qQ8+VPmv38=;
        b=KDUT5dSTvykMeVPhSb8gHb4XiF3cKKYQPHpMMBGB83SivcuLjWgl8qtQquzM/1TsU9
         GxAxIli3Xbvvq5muxbrtEJEfzrn9RyAwKGLwAB3cfuJR+ia08uvvZnLeeGuAMHPxllEZ
         xIKS2rYN7i3yovODO84EevsMeD4mIu202BaRcPQ6K7HIPgSNDRz7hxHGbKexPV4soODm
         NJNR6RHbMRIP0+5S07poUaVABXggwTRfhmA8S3LLhKqjOKHJeCQcuJI4rX8Wubz4Mxnb
         0YN3RB/1jYEDuPZYgwKAVshzzPYgeKAaXpuJM9NyNmoQJ1RuSzCYTyZR6C3Pk6Z5eFKK
         /5aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061794; x=1798666594;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEtEBt0jxBMBNuwFScVldtZNwS92vpve6qQ8+VPmv38=;
        b=ahfpjoYH4BlMV5urowQcLn6zaeBV+Xhny3t/w/8M93TEy3WE6Rqfufxn9aBxjSWiN7
         Wefpge5uo78gitkSksivfUFT0OQrEaIHWpwpUKdFmnQAsfa+iGojf7cAgHdTSU0Ry2n/
         sZnzoKGmrGXdxlKWxSxsPfD1kRWO6/Nv48CYPxtHqXdz1zbDWq0dknGLx046G1sbCG/m
         KYnvVQU/xGzqgVfd6xIocw2zTIf1kV03M6meTuNoiHYa37SDVul91OeEaL4NaK0urlTp
         oDQqgyktKZGJX3AYPoXrZIsE4YyI7EYnv6rufBZkzq8wDfclfNpnvkWzKyALWc5pobL2
         +6jA==
X-Gm-Message-State: AB4q+uFlGDWmeLlwH1we+dmw3qiHXiVLYKdTxmg/Qve2x6O1GD3ttJzz
	X4wgnIroduGaG0IEQOFlsMKyPz916NbfaLaBZ9BooySNnyPymolrk0+U
X-Gm-Gg: AZFdTZeI9F4UtiFS6k0x1Y7/uKvhnSZeCcW4qIRytLiqm4ZUECBJgd/ccXSC01V3ipi
	q7HMIDKiHBbQAp/iThcdeyd0WgdU/YCGvjuQ5Wjw/zZFfJ4GOTKd2zWidkegDF/nyj+ochUG3bU
	QogyeBsb8/fJ/6n+dWMyw5Zbj9Zo3SkGMN0bwUF6oKSwavOUYhnsVe3/nrTdvzVE3XXPL+Et/vo
	dhPl4CUw5ZUsi1NubmWKtANQ7njE3Zsd+/Pxbck0F4ck82byLYOY9VIHWOzRwDXvu+ZSlQw6vcq
	qmm2rS+UmtDjq2VqWzkN1dgvx55TA11RjdzdgTN07YI9GonByuE5vyyjZ03AyVdENXSjDcyVi8u
	feeMa0adKn6mTE2bDANybQa35keoXnR9mXeRd8J8ttkH0UR8Ii9UIpidlWYQ2nQfwswBq20bGTh
	y5jBwFvlMFx6YNJA16mEgssrqctLk+2lvWEqm5TIlfAnFwpHN4gkNPo7UuxjVdg5DYRy9VHjZnR
	PwXK0qJjim6jZUw56zjMZgEx1LYR6UmDU0ZI69T9OsKJ+EWNnQzmfMSICCEjJm/eUnIY2GIL/GY
	uK0wU1gbooX6piq12gYrOExddwnE6rJKVnSk7DIHqJ4vjBMPVFQYcVt8g67yDFn16Uy6R/VFETZ
	wJa/pLbTFa9dGCzY/lz1WsEz1Cfrq/Wt+HVWUuk0lJ4RqyT/wTaytR+x73iLPfRE8H9Yg37vyxL
	9uwHGDeno7tcN5CTOPhWatFQ==
X-Received: by 2002:a05:690c:f13:b0:8b9:3a55:3454 with SMTP id 00721157ae682-8b93a554efemr116927b3.40.1798061794020;
        Wed, 23 Dec 2026 13:36:34 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:4148:1c19:a91:9a03])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm68780497b3.19.2026.12.23.13.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:36:33 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 1/3] dir: respect worktree config when setting core.worktree
From: Ben Knoble <ben.knoble@gmail.com>
In-Reply-To: <20261223153621.3834-2-matthias@urlichs.de>
Cc: git@vger.kernel.org, iayaou@groupbees.fr, me@jaspermayone.com,
 avarab@gmail.com, gitster@pobox.com, ps@pks.im, stolee@gmail.com,
 Matthias Urlichs <matthias@urlichs.de>,
 Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>, me@nyanhelsing.io
Date: Wed, 23 Dec 2026 16:36:21 -0500
Message-Id: <01214EA5-4ECC-4C1B-B4DB-9981D22FF1B1@gmail.com>
References: <20261223153621.3834-2-matthias@urlichs.de>
To: Matthias Urlichs <matthias@urlichs.de>
X-Mailer: iPhone Mail (23H131)

+Cc: Yoichi, Nyan?

> Le 23 d=C3=A9c. 2026 =C3=A0 10:53, Matthias Urlichs <matthias@urlichs.de> a=
 =C3=A9crit :
>=20
> =EF=BB=BFconnect_work_tree_and_git_dir() always writes core.worktree to th=
e
> repository's "config" file. If the submodule has
> extensions.worktreeConfig enabled, a core.worktree in config.worktree
> takes precedence, so after e.g. "git mv" the submodule still points to
> its old location and is unusable. In addition, the value written to
> the shared file applies to all linked worktrees of the submodule.
>=20
> Write to config.worktree when the extension is enabled.
>=20
> Signed-off-by: Matthias Urlichs <matthias@urlichs.de>

As perhaps all 3 of you are working on submodules + worktree config,
perhaps working together is a good idea?

I did not check to see if this patch independently reworks=20
Nyan=E2=80=99s patch, for example, but the text matched fuzzily in
my memory :)

> ---
> dir.c         | 12 +++++++++++-
> t/t7001-mv.sh | 21 +++++++++++++++++++++
> 2 files changed, 32 insertions(+), 1 deletion(-)
>=20
> diff --git a/dir.c b/dir.c
> index 269dccb967..1265d35ef4 100644
> --- a/dir.c
> +++ b/dir.c
> @@ -4194,6 +4194,7 @@ void connect_work_tree_and_git_dir(const char *work_=
tree_,
>  struct strbuf gitfile_sb =3D STRBUF_INIT;
>  struct strbuf cfg_sb =3D STRBUF_INIT;
>  struct strbuf rel_path =3D STRBUF_INIT;
> +    struct repository_format format =3D REPOSITORY_FORMAT_INIT;
>  char *git_dir, *work_tree;
>=20
>  /* Prepare .git file */
> @@ -4212,7 +4213,16 @@ void connect_work_tree_and_git_dir(const char *work=
_tree_,
>  /* Write .git file */
>  write_file(gitfile_sb.buf, "gitdir: %s",
>         relative_path(git_dir, work_tree, &rel_path));
> -    /* Update core.worktree setting */
> +    /*
> +     * Update core.worktree setting. With extensions.worktreeConfig it
> +     * belongs in config.worktree: a value there overrides the shared
> +     * config, and one in the shared config would leak into the linked
> +     * worktrees of this repository.
> +     */
> +    read_repository_format(&format, cfg_sb.buf);
> +    if (format.worktree_config)
> +        strbuf_addstr(&cfg_sb, ".worktree");
> +    clear_repository_format(&format);
>  repo_config_set_in_file(the_repository, cfg_sb.buf, "core.worktree",
>              relative_path(work_tree, git_dir, &rel_path));
>=20
> diff --git a/t/t7001-mv.sh b/t/t7001-mv.sh
> index 719562a118..69ff17601f 100755
> --- a/t/t7001-mv.sh
> +++ b/t/t7001-mv.sh
> @@ -569,6 +569,27 @@ test_expect_success 'mv issues a warning when section=
 is not found in .gitmodule
>  git diff-files --quiet
> '
>=20
> +test_expect_success 'git mv moves a submodule with extensions.worktreeCon=
fig' '
> +    test_when_finished "rm -rf wtconfig" &&
> +    git init wtconfig &&
> +    (
> +        cd wtconfig &&
> +        git init upstream &&
> +        test_commit -C upstream one &&
> +        git -c protocol.file.allow=3Dalways submodule add ./upstream sub &=
&
> +        git -C sub config extensions.worktreeConfig true &&
> +        git -C sub config --worktree core.worktree ../../../sub &&
> +        git -C sub config --local --unset core.worktree &&
> +        mkdir deep &&
> +        git mv sub deep/sub &&
> +        git -C deep/sub status &&
> +        echo ../../../deep/sub >expect &&
> +        git config -f .git/modules/sub/config.worktree core.worktree >act=
ual &&
> +        test_cmp expect actual &&
> +        test_must_fail git config -f .git/modules/sub/config core.worktre=
e
> +    )
> +'
> +
> test_expect_success 'mv --dry-run does not touch the submodule or .gitmodu=
les' '
>  rm -rf mod &&
>  git reset --hard &&
> --
> 2.55.0
