Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414083;
	b=2dESQoZ2yw2vcJPx6XK+7KUXV3zl9VHlVlpKUssJWu9J2/W7atFmMMKIM1pIzUFkuBbL
	 j4YhCvErHG1F0fv9AzabX3TROzSWBY9TUuEm1vfGC5Qbv3b0W7HavZ4Rby75ZKp7o6V3l
	 gug08j0QUfl7UjfQy522Vh1+ZWcdNZPx0ZqE68BXIjYcW104n1nN10uzdCtSmI+3Vu4Bn
	 g9zF9PeorTDx0Es2ptMsWAod2u04stJNIWybG3gU3IIMj89snoIkRNLjkUPOJn31G8YJz
	 jGTp9vY962fwV61VomVA/MabwBgU+zFfsj0mkAaBi4LudWqSkC+lDEa9asq6zyoqgRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W5bM4rKki4eg2TF4vZgVSbHW5WSwZsvScNnnt/1cl0U=;
	b=COaVwARwbpJjltmyoIJiN0RGs6LaAI0Uo3T6HAQ6hjt2nx5e1YKAfXqohGoUlTXhMoqB
	 V7GaXQqbt8hmdDs2V5yVdXN1+r2rsL+4He4iMs0hKxYRwRrmLRHdToZVmzr3/o3ttOARg
	 6byB4DdC1LNaongrFT5w5FbkMa6ZBoFjJ+gIib7on5ih7garMJsCqpjh/yIaSgKTOqwXz
	 NvoxPjEDKTctl9GfN5wvymVRCEezazbcIQX6evVywV+ppg5xyecVscSrZcoltYaGve8vR
	 ifeW2EC4PD8A51hxvBAjr+5W7X9Opeo6euRfGqkDNL2ZuynPNHYeK2PbNqYR4iiT5/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEi817uR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D77606A321
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 09:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D77606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEi817uR
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so2293927c88.0
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 01:41:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414082; cv=none;
        d=google.com; s=arc-20260327;
        b=qj9P3X5wk5uBWspbcQC5SRszGRO0q7Om4SeZRF2CkPGN/n8GKKXhyfYXZqqgEFLqQz
         EqTwxWVxMq/Ef+GaQ0bzpYXkLbSkfWx7tsYDRnKUK0SGxmgRqJ1rLbiDnOQV+8zQJ/ck
         evddZfJnCFMx9gdvikJ2579MK67/kXSx7PUzWk6vBAtkpFS62E65zTedZqu00ikBmYAC
         gkux5eaaqoM5vpMfW3Pn545sYGMC+I2MnZjsK7gHKn6ZpIDqn1xauwsaB0MkYz220Eim
         HBzrzwxSYs4rJ5cLc3U6txgS3+EJyjA4CRD4tB2yC2inbdVBaIPDEEp3ZyAwDvjGEkd9
         u/Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W5bM4rKki4eg2TF4vZgVSbHW5WSwZsvScNnnt/1cl0U=;
        fh=/iiqWmbT3I8TOfLGgi97qMidShgJLH+kexgAG8dBomE=;
        b=nKVQmT5gKATlvwfkc0NVdAZDbgEQK50rronRa8DoisLj2MKGnMT2NmC/z87klLWLQQ
         DLjcqxpWiE1uJ/lREKaxIk/L9wb5um8djmA89fQ0x5sauR7nz7+bBWK076AltBs8LoWx
         N/Q0HGFo2HUmYLuUfBcqQnfzDM2di2Q+3l8yO+OivQlSg4dNXMSPVltn1CwHtPW+GZr6
         WiWiCLZzb0BLhMS+jgic2J6rLVr2b7Wthf5IpNhccDHlt6VM69le/TJyt9VRMKyB/YxC
         a1EOsaqZgFReyhbkML98fOW9DM7fdMfK59PFAcwsHX5NzEyq6pXh92x6xYAKx21mwio0
         vDFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414082; x=1798018882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W5bM4rKki4eg2TF4vZgVSbHW5WSwZsvScNnnt/1cl0U=;
        b=qEi817uRAJEvqupsWfyy2+HejtFcbBhSKl2ry49kLaUONeEgENgCcAfFZChg7JgWct
         NqPA9qLs151NUGwgOUKKmANEMnIBBHLSisUJCYctLu68J3po2Uj9k6poIQQHjVrU4iP7
         7HKE4W93AX7/Y4QDH4dAjWQfDrmnIAvFfHM2F46OEvwCjGltLfvkUtI5Eylrnv30ccmZ
         RYN5xMrP5igmTRWOZYHDVdogsb6GnF8YPAsw8hkWQs1BNeBVOL4uqSIbJYPVMzMwExPP
         hP8gzXlJIShhkOSpAM0F4uIFHAsFLLNORTVAE+zE5xJG/8bU4CJaxz8cV6g+i+HtC6N2
         olHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414082; x=1798018882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W5bM4rKki4eg2TF4vZgVSbHW5WSwZsvScNnnt/1cl0U=;
        b=vJ52MRH4U9l4fed5Nfm0QhavprAbLbQXj1YgXV09Xc2yOuruob51VEsIL06vUE2JYu
         141ph6ZnvN0CqZqXmQ9yTRZ1xgLcVO1gJw/M+eYd421G8vC1DF5tY4gCx4lFC2QlDRWG
         MR7Y0g3tfr21/Rr1izXA5oTJ45LADUWJCb6sRe4lyWURS5fga6WdrHkQ9awGvqvfOBHW
         eczOTgyFkCj+H9S6ElHMGwKQSIls1X0E97bL3pP/JHMQ93KCrdOobpLFHWzJGgGSswS2
         +3N+9gM+9VzfHVpH573kCZwY7tc7o/K8c+1HYnhSQcS7U3ZpAu2H5mZXbk6vS1cPGfUH
         RRyA==
X-Forwarded-Encrypted: i=1; AL+hErHpLpp7ZdDy2ZU+3tXPpPRrgL4Nud6zH8OB9ZTcIXdMvkgJxWyqn80NaL7YPGkpPQWTdNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoBSE50eoOEsvBqqbdMiMAza2kpJEaxJ8d1QhT3V+oBFPgNx3D
	fWpXN0SUanM2dTsSKV6sQ1tdWDNSAD1WzdmfiUyy+QVtvKp19X62BgvLIyGgmLFW5z7rJuCQh4i
	ywy59+wMKITnWE7XZr9TQkbQcY3J1KgU=
X-Gm-Gg: AZFdTZfvDM06wexsSEFh0YANQWjWQr0HIIXAw1lGhc7KSAlKlsqcPwOSyjaeL1k+jGO
	wxUqMzidsasITynLGF+iHswBuIUb61Yg1v2mEj8CYv9m1wujjLbL00ZqhvCqDaer5Rt/PJtrvHB
	w4wfsZo4QNU5yMKC/J6byP6GDkDSHMgVVhAPXhEv3B4oPGhzqaXHs1cNwOFTo45ep0HHPNNaael
	fr5e9y+SoehHtURvcQzZdpgtKrEITXtqmHegRzGNU0cyagn+AHOvuZjo0JhRi2sr2jJWT36o5XC
	3c8QXdAV9WN4vu063p+PsM11c4XfiGTwV8ngUcNgZ1AuaZWJLItpmDtAYD2fN86wmi20JqvinvO
	xfew7hjryP5/9bfjDe1zhL8rorNux6frdwx6aQvVpuRbumT/beTzNCLnuAWIknTI6dQLPy043DO
	aPvkNUO6uJ5NrMGw1vPTCXXWethPdmNX6A6A7n9Qc7zjdvnSbR8plKdOlWbd+usIYYPmpF5vAXR
	J+Fik8mXYLRFK1LdIs8bXHOAtlweG0X6yWHtvdPLM8rhQ==
X-Received: by 2002:a05:7023:e58:10b0:1b5:aa3f:5ed6 with SMTP id
 a92af1059eb24-1b8ed252bf0mr1574343c88.18.1797414081545; Wed, 16 Dec 2026
 01:41:21 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2314.git.1794607911.gitgitgadget@gmail.com>
 <pull.2314.v2.git.1795571091.gitgitgadget@gmail.com> <CAP8UFD1Yn5wDpZDeuNrzprFoACBgCn2o=eFOakyUjntQkEqxSg@mail.gmail.com>
 <DS1PR12MB999187EE0AE14CA08F2368CB48C14E2@DS1PR12MB999187.namprd12.prod.outlook.com>
 <CAP8UFD11nF3BA9UVT0GBucRJ=p_cPRLArgidqhpvvQC+j6Taug@mail.gmail.com> <xmqqpkv1zj8w.fsf@gitster.g>
In-Reply-To: <xmqqpkv1zj8w.fsf@gitster.g>
From: Christian Couder <christian.couder@gmail.com>
Date: Wed, 16 Dec 2026 10:41:09 +0100
X-Gm-Features: Aa3M54p88CV908gX1OERH5kaP0BIaD2zOSg_twQ4UkAv3l4WHnwPV55htkrVfCM
Message-ID: <CAP8UFD16=vvkcxpdH9kBjYFZgf_ETmQtSQ8ZkrvH=7OojWni9Q@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] repack: write filtered-out objects as loose objects
To: Junio C Hamano <gitster@pobox.com>
Cc: Adithya Chakilam <achakilam@nvidia.com>, 
	Adithya Chakilam via GitGitGadget <gitgitgadget@gmail.com>, "git@vger.kernel.org" <git@vger.kernel.org>, 
	Martin Fick <mfick@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:07=E2=80=AFAM Junio C Hamano <gitster@pobox.com>=
 wrote:

> Not agreeing with or objecting to, and not offering any alternative,
> but just to improve my understanding.
>
> The above feels slightly redundant and confusing at the same time.  It
> is very clear what --filter=3D<spec> does.  It specifies what objects are
> subject to filtering.  These objects that are filtered will *not* enter
> the main result of the repack action.
>
> And then, --filter-to=3D<destination> specifies the destination of these
> filtered objects that will not be included in the main result of the
> repack.  But then shouldn't we be able to express "the destination is
> its own pack", "the destination is a set of loose objects in the same
> repository", and "the destination is /dev/null" in a more uniform
> fashion?

We already have "the destination is its own pack" as this is the
default, but we could also add `--pack-filtered` to mean that
explicitly.

We also already have ""the destination is /dev/null" with `--drop-filtered`=
.

We don't have "the destination is a set of loose objects in the same
repository" yet, but I think that the `--loosen-filtered` (or maybe
`--unpack-filtered`) option we are discussing would be consistent with
the others (especially if it doesn't take an optional directory).

> It sounds like --drop-filtered corresponds to "the destination is
> /dev/null", and --loosen-filtered is "the destination is to explode
> them as loose objects into the same object store".  Am I reading it
> correctly?

Yes.

> > Note that `--filter-to=3D...` could be improved so that it could also
> > accept a <dir> in the default mode. (The same should likely be done to
> > `--expire-to=3D...` in the same series, along with improving the docs
> > for both these options.)
>
> It is unclear how --expire-to fits in the picture.  If --filter-to sends
> them to one place, wouldn't --expire-to send them to the same place?
> What happens differently to the objects sent to the resulting places?

I am talking about `--expire-to=3D...` only because it currently works
the same as `--filter-to=3D...` regarding the argument passed to these
options, which is also documented as badly. So if we fix how
`--filter-to=3D...` handles its argument and the related doc, we should
do the same for `--expire-to=3D...` while at it.

But otherwise `--expire-to=3D...` is not related to the filtering
features, and I am not suggesting making it related.

I hope this clarifies things.

Thanks.
