Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828838;
	b=h5eqK6NfX5GjzMAZYgxfuWFiPFjsr8pOjAZzAEFKz7zrJTDsr+3ZWCT37PMaYrAUK5ZY
	 OjzzWxh5kvtrFrMY1x4MizzcGDGGq9/oJ/PSzTThpTC7zQ+i6I/TjQa/R3cUhJIuO+6ty
	 vVfEFtk3Ctiy3qiCAyyzCQWROwpFThmm6KzPyYE0YJD9UxSEh7N7BlRzgIGoEy2yI5oVH
	 sDgpcSCV+G+6SxeojnI8YySFSWTlRtPQj+LMQyU3yM7buNuDz4fELs7juHC4dpPM5E6Rs
	 vAs/S50f4KtGDZKXX3Dj6WE1M1T4IBhacbKAANVtgByv5Gzdk/2qt4BiPgHodPElMOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=FlpTN13iBvV+pj2P0ct2hXDhTkmx4p4Eij4jr+pyKwU=;
	b=Hy5Ct0aZcXOp/T6vo6L7s6uVUKQM0wUOSnii3b29MNHaFbeAKYEBuAodIx9W9unz30Nx
	 yTUfjj+XSAlyamRFJg6TJKOOZQcLzaNfiia6TP5eUInZD+Hr9OUOmEhngrg+BqyuAQSy7
	 uBYXFqWHQq9f6JDGdn8oI8YEw++VIEezRBxt98V2/2ODv/e3prVDA8WoHeNgKXEsgk0e8
	 7lgruLAa50OiEAb8k2sbQ8hE2yJexCC98eO4Yq30keH+ILMVPTFV+LYkOWZ6U+JyXmoDN
	 XeGr0YaTmusMyJm5Mw5WGVhMREqd+XXfx/YBgSRYYTDTbFPMlaeAECDZjvrFxJN3O2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdRfVch7;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EDE606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 18:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdRfVch7
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6825419e42fso3923524d50.0
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 10:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828837; x=1799433637; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlpTN13iBvV+pj2P0ct2hXDhTkmx4p4Eij4jr+pyKwU=;
        b=jdRfVch70b+oGRiqA1ikjodEVA2kZ6wreh0bVu6YjZTaoxlotnI+f2jDSUjpvbE/8v
         y9KFWtTh2R9Ip03nMFmuSMTmUK7JkbInedSBBS01VQ5+lc3grJxooTr4TNwtE1nHyJtR
         N220XmnZUrrdpffQBMzEpcOHsSgQvSLOYiLL9I11YanZL4Aft85UR1OXd7voP9oWqn+u
         nXQERWks+CJEG686G0Oq90RlUXTwaTAD1hiaQueGracAeJ14yJG9CQmz86fNAY3TW7B/
         RZE0bfGq0H+OZCnMX35F5/ojAkhaxw5bPtsBZY6+VpZlkrUymZJYhOBz4U5EB/B0zlkN
         FAew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828837; x=1799433637;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FlpTN13iBvV+pj2P0ct2hXDhTkmx4p4Eij4jr+pyKwU=;
        b=hfxnVd8pPatGT0ei+pes7TfOimjtWsgY64xcdIjmpnwNIvl8uUhhmbfRFq8dpz61Ei
         KYBldqx7+bKgM9wEOqGeMQB0Eg8IW9mp+uVnR+mGwj8+mT3Nx4z1SxduADuPG1ZTyV9Y
         UPEO0ygq0MelfKuU0ok4Xl1DeHIv4fM2Oe4z3C5k+BHK28QNmN7h9tSODe1n6wQOROD5
         YPF2JSNA7KUlpKFHeElBcopf6fUa+GpNIFkxDxHr2vV8eO14yLDKTyi0Cijl0YDgwDvX
         pmxCwdSU4/Y30SpYd5469/ZeOULCzPMFTmewiXDQktyiO5ygymgKf86+OmnEcNbs8OLD
         Tw5g==
X-Gm-Message-State: AB4q+uGGpLubbWBOupNlHdNlWXyhpHc+KZKtusgus8s6ObhCOhz1sTzD
	8lid0FQOeTFXI/Vy5btOqpwSaYxD0DZkhl42HvLiBfpN9T8rt35oNnnJ1hhGmg==
X-Gm-Gg: AZFdTZdwUNKP5Cf9uoGeFqcTopZbRRALu20EdKNHZLf6ll6yKZhOtEe3DhKkJxxmeZy
	mRD7io7yho8Jg6eZ0Ol1dC2YYpechO5KDQcXx5gY/YJAKF3Hw5yv6EQidOd0jEpRQAmlt5dYzpf
	BYff/VpVGlcdJJv7VK8+JI/YWVkqBAA6+G+yugFqSEU3JBQLF5F3WDC86oJGJjvYQNAaW0wjVrh
	OCYac+i46B15SazyG+1Bn0T/kX7rBCkIJXj4Jm/Yy2aLc2o1YcKTMoD+a73tFBOnrV2Wk+jHbKX
	WQlLd4RdqiKY+o4KwcLYCH+udiIiM47OErlctWe5Tl+4ToczsFUgbSQn+nraKikiJdgXgqWPN6S
	jrbMW/yedxsO/uSo4J3mgQ1es9G59dQEame5n7yTqAyaByUgvUxNA3X83TAOrCkO+pbaS1Srgiv
	eyyYcI89HK2L2nYwHmqAhp95v79i5hDIkeQI1PZoRJ04aIFiK+u8VVAN4vQbqzZy/tdT0Chfpbz
	wFMZmGY/4DtxvcYxinyVHYHxVpLuLKmbn/Q2S7yCf1D0+VBH7lAxw7vht16UPwJMsgFzRdra7gk
	DQw4+2W6sa+IUpTT/oeL0//bO7/4GISsEvCIOfbY7BgHnTAoT05IqJuCOa8yQ3vf86gLa756VNM
	qV5aoZiCgCKJ1PffATB/rxRUcQnkR/AxSxJtjb76Fs2L7qJ3JR0U8CU8tehweCSbFyGZBaiICek
	qfk8Sl2cSUkW+vF2YgQk7/0Q==
X-Received: by 2002:a53:ac96:0:b0:680:c641:6219 with SMTP id 956f58d0204a3-6820eb8711emr9400282d50.61.1798828836601;
        Fri, 01 Jan 2027 10:40:36 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:7d3d:2e5d:af0c:6503])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm17739914d50.13.2027.01.01.10.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:40:36 -0800 (PST)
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
Subject: Re: [PATCH] doc: git-pull: remove reference to pull.squash
Date: Fri, 1 Jan 2027 13:40:25 -0500
Message-Id: <1C81D348-6613-499F-B49E-2A974DD7253F@gmail.com>
References: <pull.2406.git.1798820221444.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Ivan Baluta <ivanbaluta.dev@gmail.com>,
 Julia Evans <julia@jvns.ca>
In-Reply-To: <pull.2406.git.1798820221444.gitgitgadget@gmail.com>
To: Ivan Baluta via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 1 janv. 2027 =C3=A0 11:17, Ivan Baluta via GitGitGadget <gitgitgadget@g=
mail.com> a =C3=A9crit :
>=20
> =EF=BB=BFFrom: Ivan Baluta <ivanbaluta.dev@gmail.com>
>=20
> The documentation lists 'pull.squash' alongside 'pull.rebase' and
> 'pull.ff', but 'git pull' does not read 'pull.squash'. With
> 'pull.squash=3Dtrue', a pull can still fast-forward the current branch,
> whereas 'git pull --squash' leaves HEAD unchanged.

A quick =E2=80=9Cgit log -G pull.squash=E2=80=9D only found 59b28f928b (doc:=
 git-pull:=20
clarify options for integrating remote branch, 2025-10-15), adding
Julia on CC.

I suspect this was an unintentional addition :)

> Remove 'pull.squash' from the list of configuration variables.
>=20
> Signed-off-by: Ivan Baluta <ivanbaluta.dev@gmail.com>
> ---
>    doc: git-pull: remove reference to pull.squash
>=20
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2406%2Fi=
vanbaluta%2Fdoc-pull-squash-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2406/ivanba=
luta/doc-pull-squash-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2406
>=20
> Documentation/git-pull.adoc | 3 +--
> 1 file changed, 1 insertion(+), 2 deletions(-)
>=20
> diff --git a/Documentation/git-pull.adoc b/Documentation/git-pull.adoc
> index 88f4fd3926..c40e38cf33 100644
> --- a/Documentation/git-pull.adoc
> +++ b/Documentation/git-pull.adoc
> @@ -33,8 +33,7 @@ There are 4 main options for integrating the remote bran=
ch:
> 3. `git pull --no-rebase` runs `git merge`.
> 4. `git pull --squash` runs `git merge --squash`
>=20
> -You can also set the configuration options `pull.rebase`, `pull.squash`,
> -or `pull.ff` with your preferred behaviour.
> +You can configure the default behavior with `pull.rebase` and `pull.ff`.
>=20
> If there's a merge conflict during the merge or rebase that you don't
> want to handle, you can safely abort it with `git merge --abort` or
>=20
> base-commit: 03b41523c576f26ad34085378717a0c1b287470f
> --
> gitgitgadget
>=20
