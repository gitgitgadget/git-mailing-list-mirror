Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039494;
	b=hVkxu6T24+x3/LJZSMxUB6IAk13DZ88NgWeYVO4jDQzPIYgXzYDqKZQj9fQLZ61VRVTv
	 HIhtfSaeHUhWQ2NhyqltV6BsE2nJ7azSMrgTzrD7z8rZ2Pf/HqEb5QS549TANNNITxCo3
	 zcA4g3c2VortqxgSBkvyQiHyhe8JKgcG1Wb/KxlnKwggsWd+/nYsNTfxzswYw31rFFz0i
	 bfkMV5akNcibowxXUUQzzJQJeD9P4h2ViwDjDaate2DZ04zlDEzIbU3g5YXbywIDRUFhx
	 VmQAFPeq1GTZ8UK/yE9PXzkPS74O6fKVRV2klnN6u7kvEiTADzK+dFbn0DopigLfFgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+i3iXTXhN0sA3rHIaNF1/p1Unjy/bsiO/utHsW8IwFk=;
	b=qGXSNdB4MGJQZN/SjgpIDRrqZPx+lmmWJagn/kOE2VQAF+VGRFogaIB6vhcCVeIpiWZX
	 bFSKFg4GDuGbJ38ChaXbvLcPnlJxMEL6nUNWYsS+0JfLZPgykqVd4AnzdOMbL8oTKq3nH
	 qOqhb1ysYNegzdbExAxH3ykmETRSuVkzZWJe9SA3qYodL27miqIQCe6k6N3E4MzqEmwzl
	 xbfo7j1+CC4WV2UFmCDTmBBcnw9iP2GiMSlHQ8HjWWHVOf7w9wUww0qFJOJR8yP+eYW4H
	 5wRcUpjqL+rRqaN3JNNbTQcsxDfG5HFZE0pEvbR2wSSidGSkEJbrALugeL04//1hdLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHLFxvy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D0F606A325
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 01:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D0F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHLFxvy6
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921e7e4b493so20984566d6.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797039493; cv=none;
        d=google.com; s=arc-20260327;
        b=Tf7l0YQVgmaYI3bOjjLjIinQ+507pGX5d9euJmBMHz0InjOcq4bO2Oln7Gr6H/U5cP
         6UwKbJhDH245BREDCoRf5EBd0jl+2paAsczjXYdXIY32+2BbMQaXt6m7NTams24LTO8P
         zoPljohg0HjSR4MRKb4mDxxvnwLO3uV7WZ124AAFs/6diCObeFl7Uh3wfdYpgg6r1jT0
         cp9qKqZz+H5fwyEp39ElSODV94dPZgg3rhxj0pXPT/7OqKFginC8s8dV/lTcgbTS9tum
         afnM6lBZqk3/KXC1/P13dEfl7eM/e8L/UGOdsOlCio1a0HgO1geuZvzKsgZP968341Qk
         ZhMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+i3iXTXhN0sA3rHIaNF1/p1Unjy/bsiO/utHsW8IwFk=;
        fh=4M3rUcLFuUxleRrtNsLrBovaJ7l5iFp8ZEpwPw5O0/4=;
        b=TJN0xXUne286UctroX0iyAkML9OJuJMrZiLm5D4svhn0Hr92zvMEpce8raRxzyHeGk
         kE1TL05VP1E3tC+Tdc6xRTziqvkQ7CvNafSCZde90FHCNTqAMhUWFL76lLYy1AvM05nQ
         Q8LR6tT0fx+7GJx5rcMSLtk6mdKPM4f34JSisFK5wU03H1nxOykC97DqkpB4M07k5O7N
         OHCkA5rQ3Ww7SvSsr1WS97pQsYI9jv8P3NRT7DczRCRfRf0lo7DoNSIF6ScuLvBwjDek
         fnNyQKx7dgVdtyVX4BmwKa+UQ1pC9njs2gf7mbmqLEGPutemE65Dgb95SNX8Ej4eE4AY
         hHRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039493; x=1797644293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+i3iXTXhN0sA3rHIaNF1/p1Unjy/bsiO/utHsW8IwFk=;
        b=eHLFxvy6UDSXQtMIex+rmxaNfotgKvMfKnUNv07etD+cmE7A0yd2DKkSjjKB9GHHkH
         WbKGcVRoD+qRzkc6RBlHgoL/T80oa8uYw5gXfcWohOtv+LPVw/rzfey6xDhI5DYmtA0M
         4ajmNFKXSSBPb8AUyyNslpHh1bI39PO8vin58A4y9KhDhf1vlj0+lP0IkW8uNiTV9QDu
         jhkTyOOQcQbD0/arZfJXqW9FRVvF6+NRaTJz1mvpd//9W7Cj05SkApYfKKvHAyBjn/mY
         W1KjHv+I0T1CxTzW8ana7uHPMuPJXjFTf7iFMX7AY9aWlGj9feT0ckZLr2e2SykaGT4T
         VfUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039493; x=1797644293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+i3iXTXhN0sA3rHIaNF1/p1Unjy/bsiO/utHsW8IwFk=;
        b=CBlp04kEN5XFL6BjH21wVrxTO7kELPeG1Zp239UFmCdbViWk/09vIEtpxb1DmY3plO
         d6rF3uZs6DfqjAJMjCuhCaUVfW6OknX5qH83aMeMN9ZKYhSfh4LXWzaUwQ3Km7DQH7r1
         W6COi0YRaVBQkZGK40bVbguHtsnKG+67UdgKMdqKK2L0FFxuXz7UIo+9gO9shWCQafO6
         vh5VqPhERfWx73DisnRiOiPW/4Ic4fd1+73OdqSSVAKD/tkodlurvTCw4pAngOVp4wL7
         ItLPjYi8r+RRa1YyN2znjBXsSoejiH0DlWFeEktUCmlhrMdW5jgO6bgtCuZw2aPPdiqp
         C29g==
X-Forwarded-Encrypted: i=1; AL+hErEkeL1q+FksgKyedVPAWq40iOdz8tWReujMQSdwu6jrwqgtTyt/pUeTQ6Z/KQQl+nm7EPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/mvjLgknZm/Jzplhhd7MZmrq0q6VTWQMDAO6U4mlpsLkVWuxb
	2JMtA9XLFJ+xl8Ykazv//n72IvMTVzjOq9FAGVsMQ7+GZma28ZTI/cLKjHODkWojyxwvbagaylG
	rWdei0GDHqYqMw7X5NaaWDCxa9JHPOUc=
X-Gm-Gg: AZFdTZfF2A8s7Qph5sfWF+rRUNR5Kmps6QZwAxw50FfOU3lUU1pea3Gzn/ZblxnV34Y
	moDjUWVTPI718nQfJNQ3e+wqYYkk9vKIxWiQfXGFx0naH/htNv2TFyE3/PZBdsKhYSc8DGDquEY
	XVx1XFiimiVKGe0Gn+etXWo295o+yLHLVvJktBFV129jb9wLY3KRFpVGttU1s9c/ah3x3lNvwfC
	jChXfBL3Qq7uMp9U+JN58QRd80bJPaVoX+DuONDgErf8zrSNPeJs8hyqadfLoS6oGQave0uDrL/
	VRTcJJ8EnztgyapRHTCD00ocAdjdzRluN5BRR/HutKcP5Mme9fjSFX5GHG8yv3cPV8pCgmGOwTN
	CcgaOtKFLrSSLlqq0nH7VoXuGghwyl2Wk7j5bFiGS1FO/RG23sfoTSU94FYnBVzgUb09Bm+4/HI
	2M4ros+duSXVygKEbpzNnckRRo17sq3el+TFzgl8NKP9xE78A=
X-Received: by 2002:a05:6214:5b89:b0:91e:ac55:fe72 with SMTP id
 6a1803df08f44-923e54eb668mr60798816d6.36.1797039492858; Fri, 11 Dec 2026
 17:38:12 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
 <pull.2340.v2.git.1796939511.gitgitgadget@gmail.com> <57be79b11349aab385eac8e6d8762d017cffe763.1796939511.git.gitgitgadget@gmail.com>
 <xmqqpkv8fps4.fsf@gitster.g> <xmqqh5gkfotk.fsf@gitster.g> <xmqqcxr8fffs.fsf@gitster.g>
In-Reply-To: <xmqqcxr8fffs.fsf@gitster.g>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Sat, 12 Dec 2026 10:38:00 +0900
X-Gm-Features: Aa3M54pUHCo6TO5ut8YO9_N9u3R4ykiDnQ9JPiNGqSJBblTp99-kttU3Ltl4NEU
Message-ID: <CAF5D8-tmo4RtqEQe9+bcZxQqSrgcoaeHEjBzggkuif65++rg_w@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] submodule add: reject "." as submodule name
To: Junio C Hamano <gitster@pobox.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Ben Knoble <ben.knoble@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:24=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> Junio C Hamano <gitster@pobox.com> writes:
>
> >> Based on the above two observations, I have to wonder if 'git submodul=
e
> >> add' that errors out when told to use "." as the submodule name is wha=
t
> >> should be fixed.  Do we understand the mechanics of how naming a
> >> submodule, say, "," (a comma) works OK whereas it would fail if you us=
ed
> >> "." (a dot) instead of the comma?
> >
> > To answer my own question, without extensions.submodulePathConfig, the
> > gitdir used by submodule <name> is the .git/modules/<name> directory.
> > And <name> being a "." would not work well, as the whole point of using
> > a directory <name> under .git/modules/ is to isolate the data for that
> > submodule from everything else.  Using "." would not give you your own
> > directory.
> >
> >     Side note.  Does it mean that you'd be screwing yourself if you nam=
e
> >     submodule "foo" and another "foo/objects"?
> >
> > But when extensions.submodulePathConfig is in use, the storey should be
> > different, no?  The whole point of submodule.<name>.gitdir is to
> > decouple the <name> from its on-disk path under .git/modules/ directory=
,
> > to get you out of this class of problems.
>
> I am not familiar with the submodule code, but it appears that there is
> validate_submodule_legacy_git_dir() that is to deal with a very similar
> situation where you have two submodules with "overlapping" names, like a
> 'hippo' submodule and a 'hippo/hook' submodule (they do not have to be
> located at overlapping paths in the superproject, of course.  Otherwise
> you would be making 'hippo/hook' a nested submodule in the 'hippo'
> submodule).  In a world without extensions.submodulePathConfig, a
> submodule whose name is "." would overlap with every other submodule,
> so erroring out the same way, possibly from the same place, might be
> reasonable.  The "validate" helper may also want to give advice to
> enable the extension?  I haven't thought through the ramifications of
> doing so, so I am throwing it out just as something to think about.

My analysis of the problem was insufficient.
The behavior differs depending on whether the `.git/modules` directory
already exists or not.

1. If there is no `.git/modules`, 'git submodule add' creates `.git/modules=
`
then tries to clone the submodule into itself and fails

    Cloning into '/private/tmp/example-submodule/example-submodule'...
    fatal: /repo/.git/modules/. already exists
    fatal: clone of 'https://remote.url.of.sub' into submodule path
'/repo/sub' failed

and leaves an empty `.git/modules` directory.

2. If there is `.git/modules` already, 'git submodule add' fails

    fatal: not a git repository: '.git/modules/.'
    fatal: A git directory for '.' is found locally with remote(s):
    If you want to reuse this local git directory instead of cloning again =
from
      https://remote.url.of.sub
    use the '--force' option. If the local git directory is not the correct=
 repo
    or you are unsure what this means choose another name with the
'--name' option.

In both cases, `validate_submodule_git_dir()` is called beforehand. Therefo=
re,
if `submodulePathConfig` is not enabled, it would be appropriate to trigger=
 an
error within `validate_submodule_legacy_git_dir()`, which is called
from that function.


After thinking it over, I've decided not to pursue this change.

When `extensions.submodulePathConfig` is disabled, rejecting "." in
`validate_submodule_legacy_git_dir()` would produce a misleading error mess=
age.
The existing error message says that the submodule's git directory is
inside another
submodule's git directory, which is not the actual problem in this case.

When `extensions.submodulePathConfig` is enabled, supporting this change wo=
uld
also require handling "." specially in
`create_default_gitdir_config()` so that the git
directory path does not use "." as a directory name, while preserving
the original
submodule name for the configuration key.

Rejecting "." in `check_submodule_name()` (as in v1 and v2) would also prev=
ent
users from working around the issue by explicitly configuring
`submodule...gitdir`.

Considering these issues, I felt that the changes needed to handle those ca=
ses
would be too big for the problem being addressed. The current behavior can =
leave
an unused `submodule...gitdir` entry or an empty `.git/modules` directory, =
but
neither causes significant harm.

I'll drop the second commit and keep only the first one, which fixes
an issue observed
when using Git with sharkdp/bat.

Thanks,
--
Yoichi NAKAYAMA
