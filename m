Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033985;
	b=bZzcngANqFXFHtWaLqcdXTOwmhWc2BDqTLeHk+i4ByiBdKtvBb2vLm7endN1THQaWPKg
	 IJzeAY2APhjy4DWuCRdJJfkSycdMaow0EkqKWCG/fsQ/TZndpbT3sG5huRBuhPElGI12y
	 Op+F7rtaDLWMtM4x79rE6rmgBVXZ/WFa685uqsLedM1u+7Yo+XEFtFD76cKDC8chTTqh/
	 A7k5UOGI8v29svBnnD4RR7lV9RSy5oN9i2SaZJ/icyKEvVMCdeAzHXoQv9+WVFriQzn52
	 8KCbzqWaIllq3It1k1lj1ZR0HTpWBXHfT90w9UWxLj25mg8IT+EICAgCp7XS59CCRpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+SERVOB4KO9F0WLLlP1y3hE2n/fF8wolT7pjmAQhfPM=;
	b=bxYixmuj2lsnE8xIcSLctVSv3zWeHuUFBYJgh7HFNN/x1tXtwZVgPhTR7pVqG80XWEHo
	 2x0qTMiFSzk1YIEW6oQHzHAyYrfCsA0G1Rf+6gtqB//IsKICfiY0wrHlpark4Bxuodm2x
	 N1JZSkcWAzT3elMnN3FZwFHD8J3BjSZLarWY73XJHYqX8MlAO3mVd+i3aghid/T6Vg99P
	 byr9oekXvCfAFF6evmvfFVzsVI59W80jRCiGQuFdz2f4fMsRcmslco9n4XncmjyRJg6f1
	 0MfQ99H5QaORqMDi60SDkUHF/sVjAx+wilcHKGVhHPLaXeAm6sHFVuoZwWBbfMPGpVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihg2Jl+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538F4606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 10:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihg2Jl+r
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so17706598eec.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 02:19:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033984; cv=none;
        d=google.com; s=arc-20260327;
        b=OuFfV5imah6616bjzarmQP4xsBNkb3juT2BZhR4mfoGEr9gPxqVMgQ0RVbH/hSyh1T
         H2XVbnIvMjfQtdYGgHryBvJ4NX8qSk/TuJ1foVj/6yIUroPrRboKy0kvJMusXykzS7Yn
         6Zcfp5fXlsItjJ/+8Yc9gucceWnLF6I6uA5l6EW7am1uoGiSbsufGQ6JBzA38bRikKVB
         QjYoJHtZsSq6ABxUv76Y3bcpIiJ5NG0eYNHH9auYgBfVlCzzTy7aIhRfWNQDtRz8lU2h
         nDkbG1q1uGs1mzqDBnIqDEGdVw4De3rZ9XAjdJdm1IbhQhqXxX40JVAWuKPPW3MvSQQs
         gaUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+SERVOB4KO9F0WLLlP1y3hE2n/fF8wolT7pjmAQhfPM=;
        fh=M0bpdXiSTXdD+3QsRqpLy8Sf9mfMfWjg6PwNpY05g9c=;
        b=IQ5Bm/9Ilu813SwKmn5Ml9VmtMNhuhyzuO+VNG3c+A58w86DChUeMWdBvHhoeWpZfy
         AbItfvChYYPkEItxyE/wVhPDwVhRTIsCEK5Y6ThlL6UtiH7cf1e6iUITsElCtRWRtFs/
         kjkPB5+u6+LFMwR6486031CwptCsfPb+HgXetwS23vSJYhSDbiQXaJ9WYICD4fIiJzrR
         ppMfEEYQ7Owufxr2H3n7yCHaJFwrg4aPOr2tIYn6+Yp5WkcAU8l25cfXSy5zezR8u4bu
         F/rrSeIwzcXa6n7UvyAiYWTaxklI8GYgcxwv/2qCVzb7hfAyVD/YqU/rVhMmKQat2apg
         WzKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796033984; x=1796638784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+SERVOB4KO9F0WLLlP1y3hE2n/fF8wolT7pjmAQhfPM=;
        b=ihg2Jl+rwC1wearNNg40mdSH5VgDifMq4eVf2o/QIZOOplXX+y+NW8sPn0wVft+Szf
         drEevrfM9bMSS9xLyYszjdaB8l2NsRmJjFfglhrdyPP8chkCPOM5wSxgpwulqbq+0m7k
         Pu0rWzFQlmBpPz/l2lj3AJkmfY9dKU7T2ZdbOnIf5X6mb18dZNdHzwKbMZZP/9uYw5LU
         TsyiqllSIf7APShxy3srT4yOaHnwZION3JDozJiVfHPDDIjLHNKMk0gKHthndfqYSJtX
         aHq0q/TRcPzZ/NnoWSdTUn7r1ws3GIizDGmzGnypHFubrqO8+FZ3rifkCMim0ifQS1TA
         6QwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033984; x=1796638784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SERVOB4KO9F0WLLlP1y3hE2n/fF8wolT7pjmAQhfPM=;
        b=PTFEcHXcZhGjHmbbLHxqV24eGcL4AWZQonqwddjojsFjBjpYHD75u4iZltutWXQXf/
         oNm4UcwblQbxFtkLdTFe30GZs30pDJCXHw4JANjLMeu65oJ8sVSL2AZ6gnEQmts8Zj42
         n7+7OVloZzC4iH1xdchCCYrWRSny6sm1dBH+9YWKlyS3Ab1f/3pmhaG8+spJukG137ca
         7VDm7NFsdiZarEpLDhwITGd+kmuxngvmPvznt5lgfVx3dgmT8bBttv76I9zbpYRHiA0z
         i/dzEmWIIEbIlFAkNEykiAiGWPdNv/pZ31R1YJEEVQJq63OZ0fk4cFGuXi2oXlmIflnp
         2rhg==
X-Gm-Message-State: APuU4Z9rptLIm/Ce0/txdzRGcXGpqLyUKfI0166Y1eW+c3PrzwWU4vxJ
	DJL7/BLj+Y4zl6XCa0G7/pcTGAsID7LaosvtG20sqdc3oZQehBCn7Rw6x1iIPiRH+CXb2uc5KUi
	/85de2heHacEnIMVzyKNWkwdINRqlm60=
X-Gm-Gg: AZFdTZfUJViSuynCf862R2itSMhp6QjGPQdLGi3sTJzEXzMU0aQBCQ402rYHWgSuXZI
	++7z6v3AKMxiaeM1Ic4kD7eR4U5uAPCURNsbOSxkYu+S9xMhXQO8srqbrwePX9nwHByTvlgIEyy
	vWh9qzmpO7ov129f6KD3JFeS04w0R1DUfdFme+q83iAFbXTZhvl5XdfVbhTXtmn+bqocWjUZMw3
	x/GYQSWgmAXXOf1q/SJTmAqyZuzEpA0FpgxOk0daIxD7pSeu+XLtMfw3iKxHuKXRfPgwwzAaD13
	INk0p8jH9V2sLc/lSnH8hfxNfigMz0Ea9WbfRn5SxUJ4LIhFFaKniE0FKhSAgAgDmbRwDpappxr
	eUBBeNWF9YLO915F1w10dNbf52FY+czXg3VdS5lrrKWTfnh+j8odD1ygMxEiM1JQKqPfrSqs0WQ
	2WxZzjDu8VFJDitjJg0PN4Jv6GUpILMn+PRnKswofVy/8UyUNmGMV5fzTFCPjy4xryLHL4997v7
	gbaDw9BmkPAvk7KbP0lBTk/
X-Received: by 2002:a05:701b:2810:b0:192:74cf:1db2 with SMTP id
 a92af1059eb24-1b5568650b5mr28143442c88.11.1796033984375; Mon, 30 Nov 2026
 02:19:44 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026111303.92117-1-okhuomonajayi54@gmail.com>
In-Reply-To: <20261026111303.92117-1-okhuomonajayi54@gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Mon, 30 Nov 2026 11:19:32 +0100
X-Gm-Features: Aa3M54rRMDUoTSYjAhBWYfo1n44s1lWI9DvP3SkrE8P3Y93v2JEPJ2eH3iOCkjA
Message-ID: <CAP8UFD1rzoL6CZ8U+zhgZ3XjaFsDMFQje51Z9iXeEqymV1n4bg@mail.gmail.com>
Subject: Re: [Outreachy PATCH] combine-diff: use the repository from diff options
To: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Cc: git@vger.kernel.org, usmanakinyemi202@gmail.com, 
	siddharthasthana31@gmail.com, kaartic.sivaraam@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Okhuomon,



On Mon, Oct 26, 2026 at 12:13=E2=80=AFPM Okhuomon Ajayi
<okhuomonajayi54@gmail.com> wrote:
>
> show_combined_header() and show_patch_diff() already have the
> repository through opt->repo, but still used the_repository for
> the hash algorithm, abbreviating object names and resolving
> gitlinks. Use opt->repo instead.
>
> The file still needs USE_THE_REPOSITORY_VARIABLE for
> DEFAULT_ABBREV, which refers to the global default_abbrev.

Sorry, this patch might have fallen into the cracks.

> @@ -1068,7 +1069,8 @@ static void show_patch_diff(struct combine_diff_pat=
h *elem, int num_parent,
>                                                    &result_size, NULL, NU=
LL);
>                 } else if (textconv) {
>                         struct diff_filespec *df =3D alloc_filespec(elem-=
>path);
> -                       fill_filespec(df, null_oid(the_hash_algo), 0, st.=
st_mode);
> +                       fill_filespec(df, null_oid(opt->repo->hash_algo),
> +                                     0, st.st_mode);
>                         result_size =3D fill_textconv(opt->repo, textconv=
, df, &result);
>                         free_filespec(df);
>                 } else if (0 <=3D (fd =3D open(elem->path, O_RDONLY))) {

Below this there is:

                } else if (0 <=3D (fd =3D open(elem->path, O_RDONLY))) {
                        size_t len =3D xsize_t(st.st_size);
                        ssize_t done;
                        int is_file, i;

                        elem->mode =3D canon_mode(st.st_mode);
                        /* if symlinks don't work, assume symlink if all pa=
rents
                         * are symlinks
                         */
                        is_file =3D repo_has_symlinks(rev->repo);

So `rev->repo` seems to already be used in one of these functions.

It would be more consistent to use either `rev->repo` or `opt->repo`
everywhere in these functions rather than mixing both.

If there is a reason (like consistency with other functions in this
file) to use one over the other, the commit message might want to
explain it.

Thanks.
