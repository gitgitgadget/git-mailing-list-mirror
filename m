Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053572;
	b=WE/IAMFgWH8iR7Idp4jTX5Y+DYY8Ooy+i1Xd8QkH1QFqIEmkKyz4wXC0nAFGAYsCE5Uy
	 nMeCof6tEueXlyXkv1b8lapPhpKAxlNRDPxZ0faXcmAmKCrpZYgD7CjCWMexCwtQz6eaU
	 ni98fORx3SF/7KlSXmsxica+95Sc1oypgb1g7PfIx91dIOTScJQYdpyPEkO7H0sgVTyN5
	 UsIsiaPZmS7qx68KjyZet9uvoOqLzXukpzsfa4Rdendf+E7DrFKyHvt+W2/CqVAsw+ybS
	 +qz6IV2dyer61y5nr1QZtFiECAMXFqG8C1rfhcoaxDTV4mRdTjsUIEHa7QQireIgDnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7sshevtgPVUtlJSLjI/xVmayfsFasfTuSrYmJI7383E=;
	b=iv2wlzzL5/jLBsH2LLvYrKmeOmyTjxxJMQI3M/G8OtGrSaDI5Hr3EB4qqX74v9uNFPAB
	 HAkBW8CskILGj8XJOhYNREtL9wzoqS9xKnj1d3glzpohbvfVDILD0I+uRGrKFfQ1vv1xz
	 vO/LLcig1XHPpZRH2nuCY514qV3G8mzMiPdErJSXc+uZVg0fQQxOV+lqmgVJzLmUcWAjP
	 e2RVpEXXaDFLfkpF8pNoat/z6sVod5BAIAWjtYTE9a6TZM3hWSEuTEyaMqDhaFaMgnuO2
	 Yuc7Llo2JbCkwFFeTQuYeAnQfm4ZAj+tx1OV7TDFB0tYmH+81YarZIbFumWkW1MTrdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjWptkIv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CAF606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CAF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjWptkIv
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1368786a12.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 07:46:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053572; cv=none;
        d=google.com; s=arc-20260327;
        b=JXyJMtb/4wQhkdCEBP/x1ud0/Mvszu8+GZ2r9AUNfqyM+n3dH1LA17cXMJ3evhNwB7
         U09NjJTIbu1jTehucoIaJyBrb5habLT78ReH/YxcWFu2EZLFcHJXQCF3qZYS+9jbzJcT
         YOfsbAuCQQ9jnj+4jsPnxjMd0VTKymtz73Ihh4puxI66yD4gFuRtWTBxcTwwahFmQ+EM
         gpR3sOPoUpWpdpZL1+3I847UtT3PSFWXnHQTIt2hvWa419YbmYCtcm4KMAHWVfPanEVy
         RO1+CMTEhvVIyjgrCqfYNLUcQrBHzN+lmcaivyysVmOSweyNdKmgec4vsm7vVdsEWH+N
         7aZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7sshevtgPVUtlJSLjI/xVmayfsFasfTuSrYmJI7383E=;
        fh=ATVnp9/wopskT5H8dOyHprErOhGINrmqS1k4D/IHkHc=;
        b=XwY9xm9BV0FGDgL3LerUQkjZRxU/cJi4KMq/FIrOCCXYEqV1v/t6UXY6QKQ9yJr+Qh
         duNpTLk/Oh+Se67g4WRAHBWHBdSHUvmwtMJicCrcN0MD2s2gqTGIB4BJSCI6Mcvldt6W
         o8qJUPcMXYXeuaiPRx3xYHvO8Y+7t2JxGILLA1sv67sRX8cUSLjZLEwx8MPaVpMqgCAC
         EEB0CDCU5p6kjF5cvEDomriwDxQCfXJx1mpmSp7+Z4aiETmxHrRapcOQCDLtSGtzpMjH
         hbzNiyLUKJ18p3cSwoGBFEeRf26GjzfiT+wCGmZt54gLS2OU0wuFejaXc9PF/hr1LUhm
         +5Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053572; x=1796658372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7sshevtgPVUtlJSLjI/xVmayfsFasfTuSrYmJI7383E=;
        b=QjWptkIvh6qBYsTruy1CMIiUHVz0DaEMlQEXaA8geBxeC/7heeRoga0CpdWf4FEct7
         erFzpUHQZ8d2fXjKng+NBw8B7GOCmRtwnKNyFooSoGF2xmqq/uKF8yG5XgYbz8mSRpPH
         wE2xBpPOBmDE1WsC2PQqZdFAwcSlf2wTL/tQXoVcgT7QU0C3VSkzKxGsnMLhRvj+Z1UN
         NMu4J7eNiaW/15R8dhpoF+ePph9OXYaMg+LT4GhUvtQ0sPtmSc5F3QFjuYo9no1oy0HV
         QMcWduC5NkWYKvDTgJ7kxqWfe72eDxpYIFFXVStFuo1p5qkzDUpgFJb20Fn+Uej3ob2B
         M35g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053572; x=1796658372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7sshevtgPVUtlJSLjI/xVmayfsFasfTuSrYmJI7383E=;
        b=vAo0bfEZ4sUGq0zi2MbUTD53JtrLcvHbDyEhHYeZLNcXtzSB0Tyw7EHh2Wtq3DxoUf
         qdQeX2sNEl9KQBAroN46yedto7KUpXI1Muyyf/ujrJp6BpmftPN8TGr1lBsmPADF0A2x
         7GnifvFuFa2Gef/tSd5/cQj4ODP4+nfoHelDWz7iMifxiha4rZ/H+vxBFzSba7UEj2Qi
         gyguO7mNICmObifpTqBHn9kiT5qMZvyryMuxTU5rjGcy8aeMdG5FvhBYixBbDrFFsFzt
         gWEs/BLIxYoKQ2EOHh8kc3+IUywh69AuzTOI3/Ca+qVXZA8utSNVWdei+ht7Rk5YsK9o
         Yugg==
X-Forwarded-Encrypted: i=1; AL+hErFp+Ojuh4Fagt4rNUErPlw/DKaN9DhuZf8LMV0Sr55CccFlJRh4yVOh1gq5gjuU4Vc5B14=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZE6XdEFM0b3YRC+X8t3iHdGhAQFJSFIz5d/vTP/d/RgGsxmve
	tIVl0/6HZk5caMMjCgrtmHE50ZwTrgMyTdOuo+ZB90a2Hfvke16lvCAe7OXVm6sbDEpxNM3ZA2g
	npmRZ7qqcuI53yjMl8wHKxXkz4VgjCps=
X-Gm-Gg: AZFdTZfrTi60cycTH2lIDAEXQZwshoFsYcJr3kyCUtBBTQ1Hdtzmf+zIoP/7hgBwnxw
	r5nVzbPJVDu4Qw5nCwMUmYPsuphp/M6hVJN6klYYdd3AkD8371mmijXW31Wq68Oeq1kXAxd6cKc
	siuJOiSOgqpkYPC+w/ij9+xhfdIQIcSP+MbU+hawqOS3ZSBNgEAS/9NNVG+u28BlnnM7P592pw9
	y0D/22a60RoL9y1eyyBDrP30jX64C+lmqKvz3QtRUjHLwWYYStzpNDYrg9geXOU4a14OM+xYVhQ
	h49ZQyJre02TbwuHn8W0wsKwpW5HTscH/yETlX1sLcNI2lUEVui3xS5Z/mBfvEVe1EQC4RH5aNi
	gb0v3PsQ4YOvNTVkgFGPZK5BdXYdA/LwuPoPDnvBPErtJNRCl1p95wiO646e0SC5rc4nZysyYCP
	JxBzocCekfIxZWrabtV+e7I6G/AapcZsdGmHhbhuoGrWkR7qUENsGjcEuzPoI0HVbU
X-Received: by 2002:a17:90b:4c4e:b0:3b4:d22:85fa with SMTP id
 98e67ed59e1d1-3b41c98a150mr32971631a91.14.1796053571505; Mon, 30 Nov 2026
 07:46:11 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
 <pull.2509.v2.git.git.1795796162.gitgitgadget@gmail.com> <b0dd21100ccfe4411ccc1237fdb7ddedb66075e8.1795796162.git.gitgitgadget@gmail.com>
 <xmqqecc69maa.fsf@gitster.g>
In-Reply-To: <xmqqecc69maa.fsf@gitster.g>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 10:46:00 -0500
X-Gm-Features: Aa3M54pL6jNLRMD0CiNeO59msVwypKp4tkfar5bBjGJAEkQU-snyflF2WPwgNdg
Message-ID: <CALnO6CBdBZYTHpRRtdctoHDdXiDs-PBuNrxoW9SULk3-WZJC6A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] status: warn about stale submodule URLs
To: Junio C Hamano <gitster@pobox.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Alessio Attilio <attilio.alessio@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 1:12=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > From: Alessio Attilio <attilio.alessio@protonmail.com>
> >
> > When a submodule URL changes in .gitmodules, the cached
> > submodule.<name>.url in the superproject config can stay stale. Warn
> > in git status so users can run git submodule sync before a later
> > submodule operation uses the outdated URL.
> >
> > Resolve relative URLs using the same paths as git submodule sync.
> > Avoid warning when the submodule remote indicates a local
> > customization that sync would overwrite.
> >
> > Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
> > ---
>
> Surfacing stale submodule configuration in "git status" is a very useful
> improvement.  Like Ben noted, splitting the helper extraction out into a
> preparatory commit made the series easier to follow.
>
> It would help to explain in the proposed log message why three URLs are
> compared and under what condition, and which status formats emit the
> warning.

Indeed, I was minded of "reviewing is a discussion"
(https://lore.kernel.org/git/20261022211404.380904-3-gitster@pobox.com/)
and "good manners" being to discuss before sending off v2
(https://lore.kernel.org/git/xmqqmrquetqq.fsf@gitster.g/).

> > +             up_path =3D get_submodule_up_path(path);
> > +             config_remote_url =3D resolve_submodule_url(repo, config_=
url,
> > +                                                       up_path, 1);
> > +             gitmodules_remote_url =3D resolve_submodule_url(repo, git=
modules_url,
> > +                                                           up_path, 1)=
;
> > +             /*
> > +              * The submodule's remote URL may be a local fork. If it =
matches
> > +              * neither the old cached URL nor the new .gitmodules URL=
, leave it
> > +              * alone; syncing would overwrite that customization.
> > +              */
> > +             ret =3D strcmp(remote_url, config_remote_url) !=3D 0 &&
> > +                     strcmp(remote_url, gitmodules_remote_url) !=3D 0;
>
> Renaming of new/old may address one of the points of confusion Ben had.

I think so: it now seems that "remote_url" is the one from the
submodule (e.g., git -C sub remote -v), config_*url is the cached URL,
and gitmodules_*url is, well, the .gitmodules URL.

> When the superproject's own default remote URL is relative, doesn't
> this logic break?
>
> In wt_status_check_submodule_urls() we see below, 'gitmodules_url' was
> already computed by resolving sub->url against the superproject's
> default remote with 'up_path' set to NULL.  Likewise, 'config_url' from
> submodule.<name>.url in .git/config was already resolved once with
> 'up_path' set to NULL when init_submodule() or sync_submodule() wrote
> it.
>
> Passing already-resolved URLs into resolve_submodule_url() again smells
> fishy.  There are a few ways I can think of that this can break.  I may
> be misreading the code flow, and these may be no issue, or there may be
> other issues.

I mentioned the double-resolution in passing before, thanks for making
the potential issues (which I only thought of for performance) more
explicit.

>  * When the superproject has "remote.origin.url =3D a/b" (relative withou=
t
>    "./" or "../") and .gitmodules has "../mod1", sync_submodule() stores
>    "a/mod1" in submodule.module.url and "../a/mod1" in the submodule's
>    remote.origin.url.
>
>    submodule_has_custom_remote_url() calls resolve_submodule_url() on
>    "a/mod1".  It hits the early return without prepending 'up_path', so
>    'config_remote_url' is "a/mod1" instead of "../a/mod1" and fails to
>    match.
>
>  * When the superproject has "remote.origin.url =3D ../a/b", .gitmodules
>    initially has "submodule.module.url =3D ../mod1", and the user runs
>    "git submodule sync".  In sync_submodule(), relative_url() stores
>    "../a/mod1" in submodule.module.url and "../../a/mod1" in the
>    submodule's remote.origin.url.
>
>    If submodule.module.url in .gitmodules then changes to "../mod2",
>    wt_status_check_submodule_urls() sets 'gitmodules_remote_url' to
>    "../a/mod2".  Inside submodule_has_custom_remote_url(), both
>    "../a/mod1" and "../a/mod2" still start with "../", so
>    resolve_submodule_url() resolves them a second time against "../a/b".
>
>    Wouldn't the result be "../../a/a/mod1" and "../../a/a/mod2" in such
>    a case?
>
>    Neither matches "../../a/mod1", so submodule_has_custom_remote_url()
>    returns 1 and suppresses the warning even though the submodule remote
>    was never customized.  The new test in t7508 used "../source-parent"
>    with only one path component after "..", where the second resolution
>    happened to be a no-op, so it may not have noticed the breakage.
>
> In order to match what sync_submodule() does, 'gitmodules_remote_url'
> should be computed from the raw 'sub->url', not from 'gitmodules_url',
> no?  For 'config_remote_url', we do not want to run relative_url() again
> on 'config_url', I think.  You only need to prepend 'up_path', or
> something, no?  I didn't think this one through, so take it with a huge
> grain of salt.

Thanks,
Ben
