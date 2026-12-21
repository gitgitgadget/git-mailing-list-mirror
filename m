Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797843502;
	b=PAWCu058+vYPsdFMjF+vAwmc26lL/z7A8NGUoTTETvwv+jtdxb1IZdAr5s/O9gth+b1E
	 XzsPFNkz7ekvcHR0MJUGXX7ad0UuXtnlYMIHOyimjixiA/ZKnFXodgas0TAf7w3nq26t5
	 BJIS0wpv8nZyEJSzoSQvCAZpXg3zmDpnE6+2fCjzMqPEpUO5zbReJRQWx7B93vOv2JWQH
	 2m6wWA8Nbb8/pnIAlBBm4VMubF4qivi8yxzSx0SlCv8p+ZAzT/fYLMS+AtasHMgm6NqMy
	 Z2ZeHLW/Sv3QKSYIGBeSYtn4v2ToeowGpnUNaKHTvm/TXeDrTkxgACIqiCWEEd4MHrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qNHiBPhp4bLFMuvuuF9WNgcSl6RsRGV8iZlIxOPMCHI=;
	b=ELjlwfvH3GI9A1dx16kdIFSMCxNo45LTnI/nQktl7PKFFe39EKw7R5UvP2wGCGdyZi5s
	 5hY7ZufHid0m3xoCDpU9AX2rfr9WzEVwcn3ODDsjfbKwUvZapXI8VskWFBe5wI41LVCcY
	 /Zygvq3hhKtzUuTzruECPd9/XemAzffwI8WP61gaBx8IeaaP4UE9u6V/Z/BRT+VmXl1az
	 +kyKnycQQK9EW/15Z1T2mba5nED1GqbkUL1EqH1myGgNfD2Wym2WXx5tocqg4ILmn2Zhr
	 I+hY/bdP6U2XVFfCcr6dbyid9VZuAYRWNKlUHB77o09hOkDLOfKXB1BSrIvgb9148+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLaet7QC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7986B606A334
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7986B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLaet7QC
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5678b92ac1so579282666b.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 00:58:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797843501; cv=none;
        d=google.com; s=arc-20260327;
        b=fkt45PpPyhenyuEiV3b6o0tvjQyPBILG+5D7z/DJTkQuk7s2bfxY8vBZclUvdVxA13
         Da343MxRb7VIgQzibnOpBJlHSixX7B3U7vBwehMFXVJa69rIHIMjf6E1+Uon4vINC+Pd
         yWfpea0NyK+4d90dXC00EfvmkrNJTSZ+nRdEZlqHrw2J7YFJGcTqCrAbqfRxkmh9qAux
         r/dFNKQl9RhMDSNOtaPKozJzEMbAMgKLz9b/BoqZFuDBecf7diTKUa7HdJ05wjaqYcTV
         CORETPYCRWBLezAY3NNfV4uW6EoM5xldpgx1yhplX2xn4YkLOnIfeh741kxUcFRHfWEn
         tHCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qNHiBPhp4bLFMuvuuF9WNgcSl6RsRGV8iZlIxOPMCHI=;
        fh=u1EYI4O77/gy4suNHDEN4z9gjDgau0FVpvLu6s6LCcY=;
        b=fNerRHX4jlS/1aMT3FVekP1qxEffsHeKzstnm4mQWGeM7GPW/nwuTqteaUGBQWfr0u
         QgPw1RpLge8WMVXAG3soPlCHoR1GcmcozZrc28eclzHIY5YvXk/iowDpo5GliRo75hen
         Dtq1l81fXWzKzaHtqFhwYZ44bPQJEpq7jkKsN04QXbrCMLqzEfweE2hSv6zMoBI0Teq1
         sj8nRKT5Y0XZJO/qjQ/hsPE6Dey7tQ7HyKTwYY0jbVyDC6WjkBqnzxg57R9oDRMD+Zp2
         451vJwUKPByeOpYAugMJxmaJnu/BzfW20eAjnCIxH+Yja/oJhX7A2owhr4rT8Ze/dhZp
         SLyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843501; x=1798448301; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qNHiBPhp4bLFMuvuuF9WNgcSl6RsRGV8iZlIxOPMCHI=;
        b=rLaet7QCquSXec47s5YvuhHJsNOpQJPd1jdPETLcR1APW89SVJUak6qeWCUpSGS/OP
         jWpX0ekou98IL+duNZNX06wFDqzjKZ5Xl1/cs5LXNmWbBd1ZuA6ZEbLebm0fhSh3UeyY
         XEWF/NKgoAwpg4WYZSqTKiebtvdReDdW3SSzPcwDZnft3hzN85NF+CWnYLcggGjYxrbq
         O7tfm0X8MeXdSCMfoAYxNIN2aY1CbJAU2/EzH55NYNbEgbt9rQeLQufhR3awWcLaRfXU
         aQL2R8gZ10FdTyXtzydJ0tTmg7u3bEjqMYczZLAUi/9LSPPJl26fgyJNJpCku92OhheO
         BeqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843501; x=1798448301;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qNHiBPhp4bLFMuvuuF9WNgcSl6RsRGV8iZlIxOPMCHI=;
        b=W+Gied7VqmRpKjOIlQrDNMYmLbi2gUfJqycGKr58O6jDB3UubT/VpRVlu0fyld3TPM
         IC9LiR727RNu5GUr+zVzySMCAlBnsqL8AfYv8QJ+zPTVrtmL+CjeAaRUkc/F0ODbU9zu
         HgC/DCN8WHxPbdMov/iZkDhdPS6G5UW4yfMtlyGjqmqiGEHvjJDRgdICZmDJBpG7iXdV
         HBJY0RuGFP7HH8AHMKpKYD7xF2tZBWWzwE9uhl8dpgjpyi55xWlnvlyRdH3kzJUD3Rwk
         1IDA9RiPwi+Ug6EmRAx0II7r+nAMu52VKQjDk8AKyx3ZGFKWPBInv1xZZrsxlPrTArZ3
         x33w==
X-Forwarded-Encrypted: i=1; AL+hErGxrOZmoIDukdBeGX64POatJKEVKlOXEkDq9Z3J/p9mNnatUt3gzeiIf56BiP5r0Xl8ehM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4GtPSV4Cij/G9/n0LuAq4ItorSXN/Zt/pNJj6rHSYdjQzgfsT
	JaBCQLEDECpROtgik9pOhtA1FhzZdwFRf+gSkC4uDopkiQk+LS0fB2diWWzerq4Ce6+EcgMX77L
	EBTT7UTbIHWrVpHHyQSX3zWwAvA7+eBw=
X-Gm-Gg: AZFdTZegk6OW5DQEBqPhfBVUdpQPrqVaGwQ8fcXGMIWFmvyBChcSOESLH+BDpKu3mxp
	VWWdWbKv0kIY9xTR4Hp1p119EZujCLCRsW4hV+94hHk3vshRArXKbKeLEdKkR95r9laPAjmamAH
	f5/Te1cKo7dCeAMH062Wui4N2y3QjSU7xALwAw78fmP7IuuCgsytUv6Vk87/7mwGMBDBSQ/3RZI
	bNAIdbUlEdK8WvZpAz9ixS8qQ/lynIs7x1/MfXYZqHctWtQ4wr3ftgoQyhig6x8Uja9kjBOnNzN
	bFhWf4b+s3ofgEOiYGKY4D8utTrwgqYeF37CycTJO8UYzOBf6DxRJ+RdV6iIk+zNPzJJ7f27qeT
	Ls9D0EPq9bx5IVaNftkIsvEqzNmoMO//Uknk7r/IUyrUS5prKuDfG6YZnnXI=
X-Received: by 2002:a17:906:8e17:b0:c50:5d6f:df2 with SMTP id
 a640c23a62f3a-c599c7693dcmr398545666b.45.1797843500635; Mon, 21 Dec 2026
 00:58:20 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
 <pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com> <a2369c2c56e95d62602bd7d2a17f35c85491f8c9.1796046376.git.gitgitgadget@gmail.com>
 <xmqq1p7bwo05.fsf@gitster.g>
In-Reply-To: <xmqq1p7bwo05.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Mon, 21 Dec 2026 09:57:43 +0100
X-Gm-Features: Aa3M54otBALorha2IXaqDlgE0QsAcT9zT4MoCdm_44mEqe2g3wkFeItfycvqArI
Message-ID: <CAHwyqnWv9os8Lngmdtd-D+R5jhbDiQsUET6yrZdRckVr3o1OFQ@mail.gmail.com>
Subject: Re: [PATCH v17 5/7] fetch: add remote.<name>.fetchUpstreams
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood123@gmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Matt Hunter <m@lfurio.us>, Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Content-Type: text/plain; charset="UTF-8"

> > @@ -2065,6 +2092,8 @@ static char *tracking_for_push_dest(struct repository *repo,
> >
> >       remote = repo_remote_for_push_tracking(repo, remote);
> >       ret = apply_refspecs(&remote->fetch, refname);
> > +     if (!ret)
> > +             ret = apply_refspecs(&remote->refmap, refname);
> >       if (!ret)
> >               return error_buf(err,
> >                                _("push destination '%s' on remote '%s' has no local tracking branch"),
>
> Unlike remote_find_tracking() in [PATCH 3/7], tracking_for_push_dest()
> does not check refname_matches_negative_refspec_item(refname,
> &remote->fetch) after falling back to '&remote->refmap'.  Doesn't it
> cause remote branches that are unwanted may be fetched?
>
> There is also a more serious gap nearby in remote.c.  remote_tracking(),
> used by apply_cas_tracking(), reads only remote->fetch and not refmap.
> When remote.<name>.fetch is empty (as in the fetchRefmap-only setup in
> t/t5586-fetch-refmap.sh, or with "--limited-fetch" in [PATCH 6/7] and
> [PATCH 7/7]), apply_refspecs(&remote->fetch, refname) returns NULL and
> remote_tracking() returns -1.  apply_cas_tracking() then clears
> '.old_oid_expect' to the null OID, and set_ref_status_for_push() rejects
> any "git push --force-with-lease" to an existing remote branch as "stale
> info".
>
> Likewise, builtin/branch.c:branch_pushes_to_upstream() maps the push
> destination only through remote->fetch and not remote->refmap.

Thanks! I will look into this.


Harald
