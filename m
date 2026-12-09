Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819568;
	b=JS2OYpOgH7QKMmu/AJFbsH1OAkb0G5XW03x6ctsMq80qugqXziXNwxl9rmGaJbMcYf3I
	 bKEfqqOYyIgacVSVxheBlsaoZbH5R6aJWOrpGQhW+e6iS1I3S8X0xuG5B5LXRSnIaLp22
	 N6ddtC/xclmnXkBoDZLEFyvePikMLje3bYU3vn3ls4zuQ2vaoLnwqdaEZBfPKB+B3F2D0
	 jJC9WTunibFVpV4OWkUEkJZQadwPd+cIhR2fx/9rqYnZq50T09z+IOfYJKrRasuQECOpi
	 1HivBJPDsW4GgoHQHjO800csG28o4PKqi+xiHX3oOYyXNm1yZKuECacdr6Sjk+uLlQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sYSSH3ACo1XjspFeTCwfbBmHNYkZlya0KkzMpdK1eBk=;
	b=K1AroX92h0g82phnx7KIUIfBPR5k9WScp8lt0xYtnicywXJASoB9eG76tBCIDavTQXDy
	 0agNUr9tmaTdmYX61DuuRvSyu8oMT7ieIZJkaU480tXrOwB+mWlC/OTr3UWSQaVjxC5/S
	 ahSn1v5VY8rj4HWwmMmrl/dFED424SCcVZ7hpdnrvg6dvI/o8OG3G1Gm8hkWiJIX5oay3
	 ySTSU40GZSzEg/hUmR1Esl2cvlXEyn8fhjl7W/8C4IrSN4aCNs/SPbWFqnGiOA9LvHSSX
	 6Pvu243UX52OPUmfdyrLRi2THKaKp7fCWLichRTz49OqNRFxaeMoae8EgXnOkAHdhjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5yQDvIW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C0D606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5yQDvIW
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc013095d4so205763137.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 04:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819567; cv=none;
        d=google.com; s=arc-20260327;
        b=rv12et/tW6+6669YlJqhIdl19yRfsfP1sSJpYI08c4j8nVCVa1IlmHYAeG+JGX9TBV
         6YUtFKdSvm7jXe0CsVMX2HJoo62YTxz+CbDA2DuE8RZU5ZOyuB9maJypIzD85YItEwJP
         I1DP9CSr8zFJ/lJlLxZD4ItxeOwHR1Y0Ic16ZE+ceQQIeZDGzeCa2wg9aP8cHPDB4Iu0
         LPCPfCP6HLcCzpyOwt6Y0JfE18W/D401mc4gbG3YtU1mVEMCwvo0DGJnn+UpcZWsepr9
         aYNA8QSVL1LONOIc7VQEsG9PDamzJFDkOgmRri+M326Mhrjv0Up77a6dIFE2Rc6WhhGN
         Ny8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sYSSH3ACo1XjspFeTCwfbBmHNYkZlya0KkzMpdK1eBk=;
        fh=1Y35upVTMxxiHlxvgTPcmY5bOv76fYxJHlpkIGEGSSw=;
        b=FPPy2Cjx6qaBQjPDxGNS+6LrFiIONwbn4UJ6nJg8IcySFiAN+7idIZvuNt4IGVjeV9
         TVnzCA+qXeVmILmH8EssZzxkIQpjJymYCle0OJEXKP3e8cXVrnCnxdiu1MNaxFHxrITU
         GXrBc45gv7V1tVpUl4vjjtDG4NqbB3myYIL91EvuXkE2m0DgHaNX/7SXaJUqE+hnSACE
         BkEP9LkK4yi+3ekjchDuQK4dv4HFPIJvekX08NiSzIZ770IVynNEYtxfoZRW1mzwMfas
         e/3c/DG8S26wuTCVNHCmgZZcZuoVaHaSe9+1D8ATJyEyjfqlthVRNYCXlM+gH13Q/bhZ
         g/TA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819567; x=1797424367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYSSH3ACo1XjspFeTCwfbBmHNYkZlya0KkzMpdK1eBk=;
        b=f5yQDvIW++gRfEvfExhpwBZ76Q+VSz7oC6MHA/MNp62l8HTSpU02uFgGpzWROwEVvB
         XPBDgWrs8APO4rEm2Wv9HjDvVopIpE/mGXat2gWf11SjTlmX2LTl7pPBsm0lIajf5+vD
         VLq4KcxtzzndWNR1FMZywHlUHn2xi43jcXqeG3EHquhgKPCPeVBQw3TV6dl6PQvA6q4I
         YV8XZLrRmkBYFCHfAwT15QbV2pfVJ2j0NNs4B2Ms0tChYiwlSsMefR2t4DHhSoax+mtN
         ShOCrfCao/o0iHPsRbVgSkQjMxTASNHM5NGdvcDLWHaWhHYvszunPgfmO1R5lMeS1zDD
         NxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819567; x=1797424367;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYSSH3ACo1XjspFeTCwfbBmHNYkZlya0KkzMpdK1eBk=;
        b=KFB9cSlDjnyaRD6S9DjYdOmj3SjSvf5shrs1cEQnfmtueqmp0iigAj3yLdfZZvxmKE
         s/8ZWi2ytPJWeKpHs1BTqqxIkUXXitim8lI49dfhz7mNrs3kI3nwtm+B2H0ftP4Mq1Ey
         d8CRTi2ru4kz2mZzKYlvOMta5RHIc2p1tOSVcvP+DL4maPLKhpf6/8T/lWpvJtMjdJqo
         IeO2nckHOzfHDm6Xfjs4rgA35gW5xzdnkw6py/KQTp/Xln/NDxUjL+UdOq9vdQY6fhDV
         wK9JNqOQcseAU8X5EgKBDXoy4PJWiGfZangwjdRQpTiTWvjno0ueuMf5/nLg4kFWSyiB
         0WZw==
X-Forwarded-Encrypted: i=1; AL+hErEoV2xKKDu1KU7E8IpvHxrX3ivAwDjyG+G2rWxJm2r9Rk8BJ7ppObQcgluhwMCjUz3MMds=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmKBFpsmTM6qjtRegB2DlALp4ZfMZTq2VHkvA08aCpKViEXosg
	klhg6yEYZWlMW6Uj4TeJWZQXnIJ1FgPU6+l4H80tkzmB8xS8+nVxKwptaE19AXFxJn4t+veEOgh
	m4aul2PGSkAj3zPDfmmrhAMR+m1jszXU=
X-Gm-Gg: AZFdTZcgRo+f57bcloQEBd1e1KQusFs/coinlqyNPjNf+7Q+tVllRhGOTpqBipO9wmw
	s52zuxm+UeSteZheukK/bmK99OiwsRdcI2UcwOKbqomTFloj+U3n5EEPW+pvhT53irIFY55WWh8
	05BuuZM9sYOyxtQ8yYjnOANwKHx6H+8Qu2Cunyth9iZHBPVUVQViYxZXweKbt1klQ09VhPcIOsI
	f45eTaTECRH5y4xvOw0lS0X0FDOnEi+tfFw+DybQebF4lB23WHdmhIs3JmSeanb7EHapuisIpGv
	P3auN8D1INNTzOxiZgvYbboW15qPH5urgj8sN82zrQkYNHWF9mRv2fWMG8hFv/g+9+b9k/tJKCH
	KZiur9eAs0U3G2eCrMdeNIrV9PhJ8p38IQOBS09NeppG5FSdL5gNKohsC28C5ZrOokxcG0GRqEh
	5S2shcvKuGoKOnkVZW611k88bNbA==
X-Received: by 2002:a05:6102:5816:b0:7db:320c:8f1d with SMTP id
 ada2fe7eead31-7db48f16ac9mr846733137.20.1796819567355; Wed, 09 Dec 2026
 04:32:47 -0800 (PST)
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
 <pull.2306.v4.git.1796245612.gitgitgadget@gmail.com> <594eefeceb153141b84585b7a0aa318631fa6dba.1796245612.git.gitgitgadget@gmail.com>
 <xmqqik157h4p.fsf@gitster.g>
In-Reply-To: <xmqqik157h4p.fsf@gitster.g>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Wed, 9 Dec 2026 21:32:34 +0900
X-Gm-Features: Aa3M54p0fzitjOHKefLD2Sw75WCxl0-_nNqPNk77lmbXwinlT6TQul6r0uL3AfE
Message-ID: <CAF5D8-se6+KrRqkw5Ti3FXHhfAOwDh4HQCmg0B98B9Heo_2vdQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/4] submodule init: resolve symlinks in submodule.<name>.gitdir
To: Junio C Hamano <gitster@pobox.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:13=E2=80=AFPM Junio C Hamano <gitster@pobox.com> w=
rote:
>
> "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
> >
> > When GIT_DIR is specified with a path containing symbolic links,
> > 'git submodule init' generates a non-canonical path for
> > `submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
> > resolve the symlinks.
>
> So does 'git submodule add' and this patch fixes that subcommand the
> same way (which is what the new test checks).  I do not know retitling
> the patch to "submodule init/add: ..." would be helpful.

I=E2=80=99ll simply use "submodule:" for the title line and explain relevan=
t commands
in the body:

    submodule: resolve symlinks in submodule.<name>.gitdir

    When GIT_DIR is specified with a path containing symbolic links,
    'git submodule init' and 'git submodule add' generate a
    non-canonical path for `submodule.<name>.gitdir`. Use
    strbuf_realpath_forgiving to resolve the symlinks in the path.

I'll also use submodule: instead of submodule init: for the first
commit's title line.

> > diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
> > index c20540497b..9faa532854 100644
> > --- a/builtin/submodule--helper.c
> > +++ b/builtin/submodule--helper.c
> > @@ -509,20 +509,18 @@ static int validate_and_set_submodule_gitdir(stru=
ct strbuf *gitdir_path,
> > ...
> > -     raw_modules_dir =3D worktree_git_path(wt, "modules/");
> > -     modules_dir =3D xstrdup(is_absolute_path(raw_modules_dir) ?
> > -                           relative_path(raw_modules_dir, wt->path, &t=
mp) :
> > -                           raw_modules_dir);
> > -     strbuf_release(&tmp);
> > +     strbuf_realpath_forgiving(&raw_modules_dir, worktree_git_path(wt,=
 "modules"), 1);
>
> Overlong line?  Perhaps wrap at ',' before worktree_git_path() call?

You're right. I'll wrap the line.

Thanks,
--=20
Yoichi NAKAYAMA
