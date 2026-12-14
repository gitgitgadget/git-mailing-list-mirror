Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262489;
	b=H7e9bHxZbOarz3WwYoVgY0/vOALIOHKMZ/37qaHw6cfidolNTZ+3vg7GP2KZmTgsew35
	 6OrgmsDcRYSS07PO5s3Knp1n66qkVgsfxuZIS2idPtR0W5iV/A42on74J+qs6WfHdeN15
	 lU7Nl4v2SeMbW8mHeA/ioZSL/2efBHma1ABK/cnju3oBmTnHDaALpqOvC3v0erJxx0JuF
	 y65cNZJdsDmfh7ARkqY/9jEh5u5Xgzn4QctkR8WH35BY1i4TNLSn1u+W5/YPVstBE453H
	 CPxm+8McWu6HZU6TA0ydjxRY7mFhWiwlGNogmQiGGyRJK5by3RiqKN+kLjRo0Jq3t+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=3JCYqYAlmOTG0QWm9W69slzD9xFQFOD6bxCqssAdX70=;
	b=NZgDfOjFvbReTQoesLpVHTGhjGt/sgcx5v5DgaVCa+YERmRiN2Ihsa7kOwXNHahnvk1L
	 0PWmDS+wQfOOtlF+Wpv+2LvW9uruH2pLoKWLOtZc4xkHx2AI4aZTawnpZ2erSLQzwazlZ
	 23Krf7a+Nfnq7/RnnutreND0Pm2/DNCgkKRChBd3gNpnJtXFQHkOgyWp5aJgHh3AWV0pQ
	 WjigvNE3s4AQgDVSAxIthQxxfSPpbu/1RWGXlR6dSTbc7DrfkSQmmfU4znCFuwSgcYWUu
	 ax1myG6wbHx3gf6OpZsjbm1/Kc9gQCZCIRZSFsSnqD85kWYhv3ghTrNX0bgPBZFw0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4ghpb60;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37492606A33B
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 15:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37492606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4ghpb60
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4f4095a7aso33342127b3.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 07:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262488; x=1797867288; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3JCYqYAlmOTG0QWm9W69slzD9xFQFOD6bxCqssAdX70=;
        b=q4ghpb60gvEchyv3Vf8lpVD2m901nP9fbAav7eCnzgjEECLpnhAuZZyjB8GRVpNdlX
         mOZ7TSBXNb9yWYWGL4EQT746fKeUoWsNkDh5nO04OMZTSBDnT6N2jTG3lVFWajOp5sgD
         4O31dGFJ51PZ+doe8aKnyG98oGZcL0lNb5ZnIa7xMgZvwrfzOy58z3Q580nRriFfzs2J
         Oqhm2Btq27LbYlHGWrOVZuiDB/J/tQRGz5Y1MkOgx0zFBeW0/j84GbuTQeRR/OvIgzVg
         kK9S0r3GT7V4t771qN6G9+fnrgIUmobLlGwZV/lJQyJhWUOdj8MVqSI7TbdGUcqH3o3Z
         TLyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262488; x=1797867288;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3JCYqYAlmOTG0QWm9W69slzD9xFQFOD6bxCqssAdX70=;
        b=HDevcD2mdqXAqMlKJl8nVv2lE4lLXVQeAeJsGIKUP1pTtV3kyyNjrBZ35qsjxw0Urb
         d+HbRIgKKgN2XmVydK8KsGTAZSXpLOmE+YpHNil9FlcGtY2Hg789Oiq4cx+6y6omCbHP
         baLo8LW9IesOsgNFGPnEotFyErf0gtgdk00F2COWvl4riA6nxafOzfRVdCJnHzNAZ4el
         ULCGPU9/cH/bmheRzyrwRZ8JM+7owIrV8adaeuDuSvjj6UFT5cSxLn2HiYcuiKjQMvap
         PVDYnNjkr0OX4fA5nf0QBqm8PFx5FM0DMl8+s+b6NB+xyV25nOCp0nO5pOtRCBd+MLoj
         6WLg==
X-Gm-Message-State: AB4q+uETqw+GMixZ5CxT56jqa5hF2XbnBjPbkyci1EAWUdroXR67CRqo
	2HZZZS1QJd4v6sL9mCnQ23LV/ghkrNNu2g4yveA6fnMJc19Z+ujpLup+
X-Gm-Gg: AZFdTZfuOP/oIFALRzVAdZhRaKSFalWMgbXzKxR1Cqije2qvuf1XMm6NUccVLc9ldqw
	rnTQA3a/acVrJ0+SuwhhZFH1hGjo4eFzxOyw7LUgTuLZvrp+2AcIqg9d9GQh0YYfuAsA6O4YZoN
	BU4vF2h4B+a6N9FK7p4CMnqBs2RjdaUn6aXQMwdeUoVW09tI/lioWo9NNT1hJQnJkVNfs1WDSR9
	PmhO1q7lg0qoVPDPmrAf2QOeo81cUi3DWXY1dmpLl2XLZzwT0lGvak5DQZ/TRG5RJRn4ubWpMqx
	Jn7BAKq+CG/YeIetjt5nNyR1L3wcCDUC2Gii/37QlIcCmlcFoSjWDMs33w4CkEMzSRIoNlU8pEp
	2GX5ytYDhcdwBcQopWgOz7wjIX0HgUg+qKcTr5BqhXWVQX9Ks3J3MvPsrOxGkzcfOicH645HH5e
	RZCf4OwHyzxRY4UrulMC+WDcIT5T/4JKSkdhMCbY0kRcsXc6Fy4QRtnHugetvoQe066bmvSnKlw
	jiX5WHeX09WCe+pXQ+Bj9CDNwY+cosWWMALuvvdmhyYlEO2lDVPac9R6MQLjVE5+eizJU7UzghH
	rplAF9kXCebnwP3b9tqZBissC+dpSA4qlzirIlZzJfAyDbDu9k8NFYci0JhpRvVcYDJZzJdz7zt
	BXJAswJ8rQuvBjYhGdvAQgFongiQhHl+yaNfFnksa9arskewU3ABHaRj1NnirLObxzK4i7nC0Xj
	1F
X-Received: by 2002:a05:690c:7283:b0:8b4:c9b1:ba6b with SMTP id 00721157ae682-8b77273ff85mr39760557b3.23.1797262488170;
        Mon, 14 Dec 2026 07:34:48 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:513a:d48b:3a0:7aab])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b6794cfsm26509137b3.6.2026.12.14.07.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:34:47 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Ben Knoble <ben.knoble@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 0/4] rm: stage .gitmodules removal on --cached
Date: Mon, 14 Dec 2026 10:34:37 -0500
Message-Id: <A1019987-CE3A-444C-B148-DDF150DB5861@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Attilio Alessio <attilio.alessio@protonmail.com>
In-Reply-To: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 14 d=C3=A9c. 2026 =C3=A0 05:25, Alessio Attilio via GitGitGadget <gitgi=
tgadget@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFCurrently, 'git rm --cached ' removes the gitlink from the index b=
ut leaves
> '.gitmodules' untouched, because remove_path_from_gitmodules() modifies
> '.gitmodules' in the working tree.
>=20
> This series adds remove_path_from_gitmodules_in_index() to rewrite the
> staged '.gitmodules' blob in the index without modifying the working tree
> file, wires it into 'git rm --cached', and updates git-rm(1) and the test
> suite accordingly.
>=20

Short and sweet from a quick read through.

> Alessio Attilio (4):
>  t7610: use update-index instead of rm --cached for submodules
>  submodule: extract get_gitmodules_section_for_path() helper
>  submodule: add remove_path_from_gitmodules_in_index()

I was mildly surprised this 3rd patch used a temp file instead of
an in-memory buffer, but I don=E2=80=99t know if the config subsystem has
support for such operations.=20

>  rm: stage .gitmodules removal on --cached
>=20
> Documentation/git-rm.adoc |   3 +-
> builtin/rm.c              |   9 +++-
> submodule.c               | 111 ++++++++++++++++++++++++++++++++++----
> submodule.h               |   2 +
> t/t3600-rm.sh             |   9 +++-
> t/t7610-mergetool.sh      |   8 +--
> 6 files changed, 124 insertions(+), 18 deletions(-)
>=20
>=20
> base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2365%2Fa=
attilio%2Ffix%2Frm-cached-gitmodules-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2365/aattil=
io/fix/rm-cached-gitmodules-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2365
> --
> gitgitgadget

Best,
Ben=
