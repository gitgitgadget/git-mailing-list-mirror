Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657147;
	b=gS1SejUmIFyqA2YB6PZ2Aa0Z2q7Ye0jvPztfpr6cvrHl51WuwISDQsqPsinepKUivuJI
	 Td3nsMLdXI/eYC2sdDFg1oYymKq/5LjVJxESHEvKDgbDeNBg6AFA4tB6y/XdkxBsjSSom
	 kDXJ0/F5I0o297+YdtPiKpURvYlQ5Sp6/tnbg4HNWHnhWm6o82L+Yiq7ZLKqR1yQKKwpL
	 QmLcF2+28HdOc49qE0JvKJIIzshC7lYNwhjW5wL9TotVpAuxuTd1X7LuHVi4PHVOoPqCN
	 mc0FuKRdoLDGPtrplEBeoftMYy4r3DcIui2RLZtY1lqw4IgttCo74dgCBodjldwqhgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jTZbfJLNC1lCOeVqvToXXk2wlh3e/LHVg8l8S6kE6qg=;
	b=lgUvWYMkB6wPN1FfrtnZJ7CMwjSYtm4jbsoTCT+OqzhbiDMHPS2nlMrSq3O8N3cBzETc
	 XuWTYDTLX4Bc/fcWYARudAEi/JaAVnbNJfhV7ecF6s4LU5NztZ/SDrO12HqBkKGauB8Ic
	 BRcTeeHerko9yT2oQ7fTssoDHHSNje28AAD629PydBDmeipvsAJ4ndP1oIV0+Ecor2QWn
	 i6vUuSgxahPlxlEnQ8yYEifTNbOagzECQFysiCqxKw5a5tD3S4hpAJzpA1dtNnDtJ1ejF
	 ziUPn6IfNRiZlh6kz61Ye6fozUaKgUmtg8D72ZGFUPihOk6/C17JkGJJUJlOk0XVHww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJE6a51T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03896606A336
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 15:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03896606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJE6a51T
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921e1922e92so35609776d6.3
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 07:25:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657143; cv=none;
        d=google.com; s=arc-20260327;
        b=TVW7o5yqs4SOzZx3b8yPSreNGekEIbqU5twmUgJMJmCuVAKHf/D46h7w21pBd00ZiB
         siqzQ/dhZHthxiasGF5TKhlg0uk7rDzY403o64TCoYqZjbQIudEErPgvNmzrugSfUHNo
         F194mBS919lZ/2WqVv5cVVYhObby4ltWl6ggEdoKr0+my4NSe4cQxQmWk9e19RP1ahAj
         6ffQp65/CLpMwGRR+2i8XF4+umMUlg7XLSqZlawrBMXXltLI8ztcFjjcbAet5PNR1MBr
         Cy5eotZnxLatkyKdzEDY1jEenotOIvkmW5QTGNzq7ajLrCBmyR9okTOcfLq6s4rpCMNB
         MK1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jTZbfJLNC1lCOeVqvToXXk2wlh3e/LHVg8l8S6kE6qg=;
        fh=aMRqGdV0phLugIQdjhKQ9iPRDD9cpZw/VsPADsULVKc=;
        b=dZaQcQTM1D0X7IUkUaQPqmKf58g8PU75ZoApyC4625Twh12CaoJ4Du2FRUBStJEXbb
         3PwUi9m+ePdP7t+VNHepmtiTrLLVSH7W44M5FaUeo+yerlyItn9c0acVwJY4yqYQzqeg
         N+KFapfs9M7dmNcqpSJFvCHRJwqe6ZTU6eiM56AxzFXxolVHXvkiQnvXWyOxZXApnuGp
         Xwz8fquYsUBRt0aY3edap8BXfqZ1RjUL6goYcWGobkZmmGy+NY6mf0KK4Ic1owvheAjz
         5GJAjFjHeKs77zYAK/y0WgancleiL+coK1/cRrl7jjidzGjkmkFS85UsLW7BRYiLB63u
         Wfvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657143; x=1797261943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jTZbfJLNC1lCOeVqvToXXk2wlh3e/LHVg8l8S6kE6qg=;
        b=TJE6a51TAU2+TIRUSuaJLN2AO2SLKlYpbFWKPvvHsYJQNU7G2bhC1fCwxnRodWaLJ7
         kGGAprhCnNPWFkuBM7/4yjkiIgZ5cH0Bc5BcwYYqeHt5vgQlcwiSpdYlJnVwTdr2HG/H
         asI9nZBnAbAEbOOpwvRyqkOjpWRivZBSvC86PfatSyjwUs5GJXrEqP5uQkB6sGrWQ7Jt
         zcMLBYjjS5fh+PxJp61Xa86VFO+B93JZyyWtTGE9JhlOv7JaJSvYAsmAnAKYpSkPRoZS
         VozI3juJ6e9L4UE67XKVu8y+KaduKHn9y2OrMV0enwnnLARfc3KGtcO5CzW94og/K1Xs
         VLGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657143; x=1797261943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTZbfJLNC1lCOeVqvToXXk2wlh3e/LHVg8l8S6kE6qg=;
        b=dEmURzLGsYdagWtoOVZ6glAbjk+FBkizPbwWyCeiMe8ZbAyybLh1S6U4h34V3UIbgA
         y1Xt7pxVQdbUE5Np9OJRu0wMorPDBnG50FGFOHdajUYnKD4lQ1AOF2wZrVfqT2Z9UX8Q
         h8cKWbqt/+QtobQIoauxNurPywavSTCvXZ1DlNFjg0lt09dtNjjebRQYq+FUWQ3TvRyY
         Yv+i8u47qhVAhorsVT4Ypy5bMSxyCMseobcm7diQ3tgmW0rRn3VKeS0ZYRC3g0zmwQ2a
         a/8+FzHoGAijOKurDDK1xUr38mf4w+0Iy7k5ZKcYkdFwjv8JU0LSR6irWEWvLvn1q6EV
         AmSg==
X-Forwarded-Encrypted: i=1; AL+hErHpnDq1TbgnfEoDuEdkA8H7fdEbi1FPkTTblV4YWnQwumrNVsEuUloOe5G7yD26a8rVzMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpzg9cWfWIUO0TcTSyBf894Tq6jW5vH+9B6vePW//9pc9sthsN
	z1QjwO2HUBV8XKbUmhuGx6y/LD9xUcvTj0BtDGfxGRFZuNJZUOsG7mVb3OsSxQmpAUaMNGH4TQ7
	Xuv2Jj9XIkE50+tb/LvKUH2KC1ExXYXE=
X-Gm-Gg: AZFdTZdGfapucccl2nR833i4UMNrj8zwxCzO+ymcBYj7wFxFNnuYFhzW9oY1vm8C+0Q
	f6Vly8wxKLqmX+H8Ze06LDthpTYD0MCXTbLiiLlQSjsNdieYzzIHPv+odX4e82Od662KgqYx/48
	RjSFAZzszDR1eC8GUJ6vgl3y86SeZqGUn9eFMNwnxSz5onDN7VmFfPLbzvNx1cKhZ1l3VdSalIa
	/uwXtqNNvbbj2Wr3erLtRWJpYIeQvRgCLX3kAXtFsddCRSuQf7p5BcCpcxtsuijUHH7n36P/kQw
	eHLXiKudPol0E21xnfDuBHXXfFzI11sNKx1IKNC/+SS5ZeoiA3oH7BvNMppg7Kg4Wsqoqo97iY8
	VGnUfX3nzbbJ4NsJOjfsJOBEog5gajv562dfI5ynIV8fDR/sPU980SUNUfCSkSZCgAb7w7w==
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id
 6a1803df08f44-921e269d0e2mr164874166d6.24.1796657142569; Mon, 07 Dec 2026
 07:25:42 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
 <pull.2306.v4.git.1796245612.gitgitgadget@gmail.com> <f5d3f717488009846965f5e759bc40115e15053b.1796245612.git.gitgitgadget@gmail.com>
 <xmqqecbt7go1.fsf@gitster.g>
In-Reply-To: <xmqqecbt7go1.fsf@gitster.g>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Tue, 8 Dec 2026 00:25:31 +0900
X-Gm-Features: Aa3M54pt0nvH0i1z8FoEOTl61dnUlTLWQf5pWsCcsEuo3Di7bSLzEV3pDh8QZGY
Message-ID: <CAF5D8-ukjOWPbXiT3GM-D23n-6hbG1C9e3h2EHysomST1a_Yog@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] submodule: store settings in worktree config when enabled
To: Junio C Hamano <gitster@pobox.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:23=E2=80=AFPM Junio C Hamano <gitster@pobox.com> w=
rote:
>
> "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > diff --git a/Documentation/config/submodule.adoc b/Documentation/config=
/submodule.adoc
> > index 4c424017b4..6931888b71 100644
> > --- a/Documentation/config/submodule.adoc
> > +++ b/Documentation/config/submodule.adoc
> > @@ -6,6 +6,9 @@ submodule.<name>.url::
> >       set, the presence of this variable is used as a fallback to indic=
ate
> >       whether the submodule is of interest to git commands.
> >       See linkgit:git-submodule[1] and linkgit:gitmodules[5] for detail=
s.
> > +     When `extensions.worktreeConfig` is enabled, 'git submodule init'=
 and
> > +     'git submodule sync' store this setting in each worktree's config=
.
> > +     See linkgit:git-config[1] for details.
>
> 'git submodule add' also stores this in config.worktree because
> configure_added_submodule() uses repo_config_set_worktree_gently().
> There may be other variables that are sent to config.worktree by 'git
> submodule add' that this patch has missed, but I wasn't being
> particularly careful.

I'll add 'git submodule add' to the existing description too.

  submodule.<name>.url::
          The URL for a submodule. This variable is copied from the .gitmod=
ules
          file to the git config via 'git submodule init'. 'git submodule a=
dd'
          also sets this variable in the git config. The user can change th=
e
          configured URL before obtaining the submodule via 'git submodule
          update'. If neither submodule.<name>.active nor submodule.active =
are
          set, the presence of this variable is used as a fallback to indic=
ate
          whether the submodule is of interest to git commands.
          See linkgit:git-submodule[1] and linkgit:gitmodules[5] for detail=
s.
          When `extensions.worktreeConfig` is enabled, 'git submodule add',
          'git submodule init' and 'git submodule sync' store this setting =
in
          the current worktree's config (`config.worktree`). See
          linkgit:git-config[1] for details.

> One minor edge case to note.  When submodule.<name>.url lives in the
> shared repository config, running "git submodule deinit" a second time
> in a worktree still matches that shared entry in "git config
> --get-regexp", so it strips the section from config.worktree, prints
> the "unregistered" message again, and re-writes active =3D false.  That
> is harmless, just slightly noisier than without worktreeConfig.

I think this is acceptable. We intentionally leave existing entries in the
shared repository config untouched. If extensions.worktreeConfig is
enabled from the beginning, these entries are not stored in the repository
config, so this case should not occur.

> > @@ -386,6 +389,26 @@ static void copy_filtered_worktree_config(const ch=
ar *worktree_git_dir)
> >                       error(_("failed to unset '%s' in '%s'"),
> >                               "core.worktree", to_file);
> >
> > +             /* unset "submodule.*.gitdir" */
> > +             for (i =3D 0; i < cs.list.nr; i++) {
> > +                     const char *var =3D cs.list.items[i].e->key;
> > +                     const char *subsection, *key;
> > +                     size_t subsection_len;
> > +
> > +                     if (!parse_config_key(var, "submodule",
> > +                                           &subsection, &subsection_le=
n, &key) &&
> > +                         subsection && !strcmp(key, "gitdir"))
> > +                             string_list_insert(&keys, var);
> > +             }
> > +             for_each_string_list_item(item, &keys) {
> > +                     if (repo_config_set_multivar_in_file_gently(
> > +                             the_repository, to_file, item->string,
> > +                             NULL, NULL, NULL, CONFIG_FLAGS_MULTI_REPL=
ACE))
> > +                             error(_("failed to unset '%s' in '%s'"),
> > +                                   item->string, to_file);
> > +             }
> > +             string_list_clear(&keys, 0);
>
> In copy_filtered_worktree_config(), string_list_insert() deduplicates
> repeated keys and CONFIG_FLAGS_MULTI_REPLACE removes all occurrences in
> the copied config.worktree.  Minor style nit, 'i' could be unsigned int
> (matching '.nr' of cs.list), though this file defines
> DISABLE_SIGN_COMPARE_WARNINGS.

I'll change it to
  unsigned int i;
because the type of configset_list::nr is unsigned int.

Thanks,
--=20
Yoichi NAKAYAMA
