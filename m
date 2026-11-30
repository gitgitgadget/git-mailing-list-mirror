Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035102;
	b=g6ksJm5R4PbZCyZ2gwpI0Q407Zn8a6ZKCFra4lA1CRW5bO3mxeQQoxzwiDyx41z3cEex
	 x0+za5lAWAYIuspkOnEaiJ2Unzik2D0CbawzHTRO8i2Z1S6r0Eiiab8G83RugGdsLEwZv
	 youpj0gq0hON0RqzY3g+Js1o5hZW+MtohlHjoMmODzB0VBZ+dPbqWZOG94jKsLml00e/r
	 W6rku9KW0ZQV+AAWgyLwQdwjNoSl0oCoZQIj/A2IahxozxDrxzI7ZdYOaF7TYswo46hC0
	 5S+IXcZicvjY81yq/vgOy4PyMDf9pgdcmJLGZsfYGws6wVvqX5d7DspxNA1LuWXSP4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zYW2zggpDEeRS/vbAA9zq8G1RMS3OmrJXh7TducZfWI=;
	b=YffsX41kNJiS2mI6g09F9ymIFSCLcbafjyRrs8jTwTOTkrlcj/Fonnc7f77V5KgVoQOy
	 RvPr4dSt7j/ANtAgmT7pH/c8xLizbGywUZ3CTmqtnQ6LDqHA/W8ccSBIyhffddcSo6syZ
	 EHQXRoUHk2O1WDeRSKfMKpygrKAP5Kq5A2zviAOnSRsLcMIrdau5pVoCGuEeJCcHeGX9X
	 4kzbIj4N7ApQ+B5T8njHsjwch72vU6uU3vNNx/P4/rxuoUYyv5wlCMmIJOj+7SmqhSWbM
	 een1/kYTybTanQ15yDTaAYPPQOK6b/ZyKLbMmt3+bZmDf3TaaWE3OUUYFaG89I8ENJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MxcgSqp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0575D606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 10:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0575D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MxcgSqp
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67990a45e02so10352627d50.3
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 02:38:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035101; cv=none;
        d=google.com; s=arc-20260327;
        b=EQxtHBzPt83xcZ1kX767AhGUcdaMcLUlA4lyYAAGNpjUcBqebui1uB9zb6ydzHMYgc
         OdXfJnF4Uc913LtZxTAhKjt0oYdQ4zsPcYLQzdyHxcg67coFaL5OrMtSkcebXXBDQfwC
         or+8sws7yd7dJEDrsEwR/DRjd02WjQC6F/ejGTDVlftSJilILs/pNfsADV1MDGkbQijf
         21G2p4OtmMOSVyPrXjtAFQ8z9LWlnwxvatnmWloZvzAhKBJ2pOEAPFAXTlOi2kqhmOpO
         NEdvltr2WTaOmlFMYveNqIb/cqvaEVHqWFN//zQ93+7Zz9qa/ZEe3pNY+NkNR3y0b4uj
         IsrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zYW2zggpDEeRS/vbAA9zq8G1RMS3OmrJXh7TducZfWI=;
        fh=PAjj1C9K1hPPM4TqmxTyFadGtAoFxDNtbjsyY4NMbPQ=;
        b=Z9fFAUwZljE4P5XxGunhSVOKBYhfvXebnRQ+YCV3ICDcgTSHeRk3zpazm7jxrkM0jq
         26CjyYFyLRTbFgdosloAUGV/ELB+VYbwzwawK+FB7K+FTocF4h+RKfvZlUgRgE5/+GJm
         kJ0QV2FzoG6c9dRICNCVWlfrlU1JjBaCfoEZmwaXq0EXNIsJeZK3AnhxfoEi596GESTu
         wk7lXIG76tsYK20x2Bs/cV1McmjO6JCws80/VwpHLpSGOu8PanfPKIiJ6CjRbIl6dOQ4
         gf2P9vQjJtBj/sF5jLhuG5XYKYW/2HuBppY0wFVZT0f6QZTz6vAyAFJvvhSLF0iknCVp
         Lp/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035101; x=1796639901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zYW2zggpDEeRS/vbAA9zq8G1RMS3OmrJXh7TducZfWI=;
        b=0MxcgSqpEPMjZ4LCpOWHodNWO3lfZgxhBzCBOoGcZZkT7AZ6gPdAvkpc/MzWDAE0aP
         jz2H75T6vJrP2ZZUmyGT90AsXd5fx6JF8FbqqmxtOsyStO9KklVw9+eSHp42lc9x1b8p
         pEb9vAzZR6KMuOYu61ssWoPfxOfhIoDK636on0hLx4FZRO6OrwbQaQvtnd0TS4pa61tv
         m1NwNInCf+TjLHkyP4l2Zs6qv2aLQU9ptSMPMeL7zBITLFG45mh3O0FvYIFfKeYKKoVR
         n73Nfr6ZNgwgLF++8XDgZZq+u8ACE4X85OzCTdW7lONUmlUKfXbjs+0cmhfzsAVAE7dW
         COhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035101; x=1796639901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYW2zggpDEeRS/vbAA9zq8G1RMS3OmrJXh7TducZfWI=;
        b=JoJHBMImuEoWGwDjx9AMjywyaRuihYUYXc2112Y45lINRcajByFmh5Leabq1IAsgMr
         f3ibqvPs44HLm9/V0f4UoApu8Q42RSZIKuAPERlOFAwrM35rPo6oF18hUt1m2NpA7zou
         59hrPkYw8a2Nv4dSXr4DpxhEAC8/BGbw3kVOVrXhjayJzbd2+7M7VYylNLfSSCwGu+Yo
         EOothkoKmr1kAFVtonMFtTrRjX9iDVuURudHMgz5ups4qDVQ0I7UT90wmyPj1fmaXQCC
         JXjwxNkxtzoXl/gJv1HtkqcwHQvinpAA60St0q37BelPDMqxdAmAg7NWmIwq4O3P2BkS
         zzUQ==
X-Gm-Message-State: APuU4Z/u834/LQuKb33UQhvb+raBt0lws3e8BFQmJfmwAlIh75o2Mhx3
	QOpm0/Xrf4Np5+I1HZrKXKOOkRnvSobZlYDZSuJH5oLVu7TUYtvl4gIpNo5Pb9GbxnqbC2l3VGE
	4dlZPBRQzba2UOLcRIkjnVOOutwey5nU=
X-Gm-Gg: AZFdTZcM9NGiIZgGJLFxiKqAuvG/CnQjN96/KKJVT+MeGqJzfK2xlSyRNgbl2A0AJOk
	1o+0qciq36cXANQ+t4C7b0kiBsFzYAA5OD9ctR8f47aPiUidcpI5ZI5rFALhr3aXk7sC3P7vYGu
	5IuJbPyMZEzk15pBuIUq29lTrJGQaUwHeIdAKlANtsyrBIbJ8sONvO/5rdjts6SRjpW42Qbk1Y8
	DW3h5YRizd3xDelF7GNeoTsAnNsqsVVrBrgtChjcSHA8T+FrSFxxSScAwlBnm8vlKM4KFJkCUrb
	qdMyHkm9w6AQiN4juD0Wq9iucQqCZKsB/kXPJqI9QuDiITZ6Gj+2aHNPq2SNHltHEki7BkEmNSK
	6zn54bNpb1yMFgg67+ZcWIVn8qFasFSfO9UdA8QpYV8tgZ11NC5qgOZGm+kOqh8uA5pkV2vCweJ
	/UxIjtVyjD2qWUrquoiiS9uamKZExDCCJdAfRazKiWtZm6KFdeGLcVrCwOGfxJR4FbDw4MFwBHr
	OZkzbxOSjysuD8QnOOhJXoEVYZFOATF9MZl+A==
X-Received: by 2002:a05:690e:1689:b0:67e:9b9c:e8f5 with SMTP id
 956f58d0204a3-67e9b9cf15cmr280894d50.70.1796035101006; Mon, 30 Nov 2026
 02:38:21 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026111303.92117-1-okhuomonajayi54@gmail.com> <CAP8UFD1rzoL6CZ8U+zhgZ3XjaFsDMFQje51Z9iXeEqymV1n4bg@mail.gmail.com>
In-Reply-To: <CAP8UFD1rzoL6CZ8U+zhgZ3XjaFsDMFQje51Z9iXeEqymV1n4bg@mail.gmail.com>
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Date: Mon, 30 Nov 2026 11:38:09 +0100
X-Gm-Features: Aa3M54q8s78SuJqQu7JetT5MqI1dwzGbREpzZwJJiRsQL7OuBdzqEXjNgPN_BIo
Message-ID: <CAFpMFfD2B3fZF4rpTx7yXDhseO74HNMixqyNxdxVkm5oGvCsiA@mail.gmail.com>
Subject: Re: [Outreachy PATCH] combine-diff: use the repository from diff options
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, usmanakinyemi202@gmail.com, 
	siddharthasthana31@gmail.com, kaartic.sivaraam@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Christian,

On Mon, Nov 30, 2026 at 11:19 AM Christian Couder
<christian.couder@gmail.com> wrote:
>
> Sorry, this patch might have fallen into the cracks.

No worries, thanks for coming back to it.

> So `rev->repo` seems to already be used in one of these functions.
>
> It would be more consistent to use either `rev->repo` or `opt->repo`
> everywhere in these functions rather than mixing both.

Agreed. opt->repo is already what the rest of combine-diff.c uses:
show_combined_header() and the other grab_blob() calls in
show_patch_diff() all go through opt->repo, and rev->repo appears only
in the repo_has_symlinks() call just below my change. I'll convert that
call to opt->repo as well in v2 so show_patch_diff() uses opt->repo
throughout, instead of leaving the two mixed.

Thanks,
Okhuomon

On Mon, Nov 30, 2026 at 11:19=E2=80=AFAM Christian Couder
<christian.couder@gmail.com> wrote:
>
> Hi Okhuomon,
>
>
>
> On Mon, Oct 26, 2026 at 12:13=E2=80=AFPM Okhuomon Ajayi
> <okhuomonajayi54@gmail.com> wrote:
> >
> > show_combined_header() and show_patch_diff() already have the
> > repository through opt->repo, but still used the_repository for
> > the hash algorithm, abbreviating object names and resolving
> > gitlinks. Use opt->repo instead.
> >
> > The file still needs USE_THE_REPOSITORY_VARIABLE for
> > DEFAULT_ABBREV, which refers to the global default_abbrev.
>
> Sorry, this patch might have fallen into the cracks.
>
> > @@ -1068,7 +1069,8 @@ static void show_patch_diff(struct combine_diff_p=
ath *elem, int num_parent,
> >                                                    &result_size, NULL, =
NULL);
> >                 } else if (textconv) {
> >                         struct diff_filespec *df =3D alloc_filespec(ele=
m->path);
> > -                       fill_filespec(df, null_oid(the_hash_algo), 0, s=
t.st_mode);
> > +                       fill_filespec(df, null_oid(opt->repo->hash_algo=
),
> > +                                     0, st.st_mode);
> >                         result_size =3D fill_textconv(opt->repo, textco=
nv, df, &result);
> >                         free_filespec(df);
> >                 } else if (0 <=3D (fd =3D open(elem->path, O_RDONLY))) =
{
>
> Below this there is:
>
>                 } else if (0 <=3D (fd =3D open(elem->path, O_RDONLY))) {
>                         size_t len =3D xsize_t(st.st_size);
>                         ssize_t done;
>                         int is_file, i;
>
>                         elem->mode =3D canon_mode(st.st_mode);
>                         /* if symlinks don't work, assume symlink if all =
parents
>                          * are symlinks
>                          */
>                         is_file =3D repo_has_symlinks(rev->repo);
>
> So `rev->repo` seems to already be used in one of these functions.
>
> It would be more consistent to use either `rev->repo` or `opt->repo`
> everywhere in these functions rather than mixing both.
>
> If there is a reason (like consistency with other functions in this
> file) to use one over the other, the commit message might want to
> explain it.
>
> Thanks.
