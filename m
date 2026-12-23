Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041659;
	b=I1kTCYgy5yAww3rxJanWYQcEkBAda93gDyiTnDZvFNkhIrzjJ749kJmQnc1BF/7ocJve
	 zLfqMXlynODOqlD72BBF/4N182AwG6EtXb66Wfhgl6WfSGWQL6am6GqHHwvZhaVniP48r
	 dJkoSOtVR6++JVxgREp56WA8nwDoVqfRPyUtAvxiZBXgehdtVklGc8oE8QHTmC/G1hoOB
	 lxYfJg11tCozV3IqNpkQg89rxBgaK2j1vWmwAdLJn5GuGoC50HYMMBmfwnKyNCh7KK6ZV
	 6K4FoOkz4BLvvCx4jWu/DqLT3fZ0Wi4cvQtPdsnfdWvCQngq7RQxzorYYCz9ACuAXXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WykHjdCpd1Y/TVXGw6MvGCkDyyBHqZ9K35RirX84eEs=;
	b=FWA5Fptq/aahpooTCisiZyPnHaKM/MHPU/8xpckVYdqDFyXfMV9XEUOiwPwdnq+PHx7c
	 dt/2gt7adg8oqnu4BMjZmT3Xye3pYiDOR+cIWqvG2EvpAFsMhe0Zi+opZXb+MrbvToG4a
	 7dbLai4eXeIJ+iXLQjiED9MWgKhCed0aeE2pyKHr/STsCAB7RGlyd+ENwASVPO5CADXSl
	 JVVz5uVgbUsbcRuAlOnc3kPBTZn+uAblwRt3xHBd0p6gWxDf2hhFOB8nrX/5zBqocHVxe
	 1aZAahzNLpJXejcoPOsTxsGaJeltbUHx12HE76Hiu4DeNZZHc5yC+el+m7QvB4Km1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaspermayone.com;
	spf=pass smtp.mailfrom=singlefeather.com;
	dkim=pass header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=d3SiNjt1;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D62606A31F
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D62606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaspermayone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=singlefeather.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=d3SiNjt1
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94bc68130cfso191665085a.2
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 08:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jaspermayone.com; s=google; t=1798041658; x=1798646458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WykHjdCpd1Y/TVXGw6MvGCkDyyBHqZ9K35RirX84eEs=;
        b=d3SiNjt1agNslyH921n+bQpjqyAAknIa4FY6CfoPmBCBUP8iYOx6ycZ0SxH/WvEjAF
         vIo8MRkN2Hon0yCGWxn7Dryn2/rmKKE7js6Ry9K3O3px0sl2fQH6j4RVAza/kUe62iog
         VOmL/QlEv5vwRhhbSh8gBG13KoMpbDVJmcjtBDBXKiyrWroEa+AZlmgOrglcoADpNwkp
         2BHtjrnegcjY6brzwjsYw9K73eFINbf5AmIuClh5eVPjRJfD6El1Re1A4CWZNSsz7Xlx
         en/Slyp6/FO1Q6JtyUlXTEaGxNZJIWlZG3m4V9fL397GzSVe+ZsjurB1+yanGEoXAF8U
         S8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041658; x=1798646458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WykHjdCpd1Y/TVXGw6MvGCkDyyBHqZ9K35RirX84eEs=;
        b=evHgcFfEoY0RuKLlzFXzDzfPkooS5ZZtSwswd+qWNivtGJeDMBRvLojTH1IIltQ/bm
         TaNE0+hJzf4jmErW0QXs1AVbrXbKRJO71kgC/leVBBb7pPffOmINBG6LmwdUWQFpd0+E
         iHocSuIqgDJDRzk6apm5xs3B/wDMtm8oM/FyP+s13k9MmhU+lHI90wFRb/HCXg616Yho
         MOIf9seR5PiECROxNGWeYdoAEUSH/6QDmKeUpz8/HeTFC0BUDiwGDPPJQ6VEwvs8arUP
         zdFDIfqrYNNKO5e5lmhZRN7ATIjvNf1HMAHM4dVX4CVxfAEBhYQKiBVUDlAH2GOnIWIT
         /arg==
X-Gm-Message-State: AB4q+uHOmichWFx1hY1rKk+PhFLIvh3CWEzwtdOwo6VmauRu97ZpMOKm
	C+Zleqpvl7i2rYOfCX/vhbFslHewp5Xl7R0XYN4tnuLAjZOpRy+EEjmTdEfR2PSLJ9av5FxAXWp
	MtAta3KPysvF4Vdt5or3NO0015I+hRYDiz7kSQNv34tVWHrJWNL2/Po53a66mOI7k9MxbiTfUmJ
	SB5ehMN95REXfURCQSiQl4SuhaCzNYWtSM0MJRVR9dImIOx0vDjOVoSSRtPPLY6poBlQ==
X-Gm-Gg: AZFdTZdXi9xxQwNyVW6S4cZw+xcT91k4kjlQ9BebdiKX6YCzehki2smnK1N2rEe7pBv
	jReqNGkWOpqMbrbQYnsD4V90T8WBCuLACogWCcOHSrAwwYm5pvJVJ4oFhGjqmb0BICjXSwma2tO
	HaUxFrTKMw2qBx5+B5+d2JGaLdMLhwmEau+h91DVcB7mmQl+sCwCyMZSYA1OAmLfYbsCZRZ9B5O
	kwCAmTk4V99zgEPa5HTa00ytSvyd2+cD9reQ817EAEMxY+pyNuiitOr3a3hrHQXQ8r9qvSg/n56
	TWWxXcHJ4h4eM1zRYxh0IuftUCnpPQeC7w8PPDUu0ClXSGfpkW3J1LG2NkjvzOETN7WzTGBeKFs
	XMjEq8fihiF8SPaP0x/MJ+O262FVni4PLvl4ibm1AIzbz6lywZK7j7N9dTLeTLlTfzfOFgwv4bK
	3+5DbRqj5ULIud9g/xrgqkhRRfd6QC5RIjyGoLqu0rOhS1TEZ1r9JGlUR3je+UV9aez8e2l+wfe
	WzOQtYsFDtGc8pO7yeHnp4NYWkPRnV/mIJA0jySa4OxG9mZ+XKeN6ShAAxNFshc/1pBrpqQRjd3
	+ILj9yGWYLqubT2EkKa4FCpJuepvJ7escL4FhVxQuGUSvjC5pJniOJpqTxtfgSBUIh/DLEqkpEK
	c9JNPK9vct3zto5WmcbSasg5s1FmJCPfbmP7el6HPMpYNfq+ZuPnMvBs9qIfWXv94/EQdMqtkLJ
	BzzwPNWZDvydYQVviGFAn1FVujETYjBCDO8Mg5vJtGN7pRkoVbJvJ9tUK/9vbm5Ujnpymt/zTSr
	0gDqiBM0edhdykCfaJlQcNM6PHJwhTX350NtprCSfArAbLQVQvZ1GmHDFKtBelYVzrtEa2yVnPq
	YkoCqu7APpE=
X-Received: by 2002:a05:620a:c52:b0:957:74ac:2b34 with SMTP id af79cd13be357-95774ac5dcamr474245985a.12.1798041657167;
        Wed, 23 Dec 2026 08:00:57 -0800 (PST)
Received: from remus.wildebeest-stargazer.ts.net ([2606:1440:221:a602:20b2:5b36:4ac0:b8b0])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm898561985a.28.2026.12.23.08.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:00:56 -0800 (PST)
From: Jasper Mayone <me@jaspermayone.com>
To: matthias@urlichs.de
Cc: git@vger.kernel.org,
	iayaou@groupbees.fr,
	avarab@gmail.com,
	gitster@pobox.com,
	ps@pks.im,
	stolee@gmail.com,
	haraldnordgren@gmail.com,
	Jasper Mayone <me@jaspermayone.com>
Subject: Re: [PATCH 3/3] worktree remove: accept submodules unless something would be lost
Date: Wed, 23 Dec 2026 11:00:53 -0500
Message-ID: <20261223160053.82621-1-me@jaspermayone.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223153621.3834-4-matthias@urlichs.de>
References: <20261223153621.3834-1-matthias@urlichs.de> <20261223153621.3834-4-matthias@urlichs.de>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 04:36:20PM +0100, Matthias Urlichs wrote:
> +	worktrees = get_worktrees(&subrepo);
> +	check_no_operation_in_progress(worktrees[0], git_dir);

Nice to see this reused for submodules. One small thing: the second
argument is the name that goes into the error, so a bisect in a
submodule is reported as something like

  '/src/super/.git/worktrees/wt/modules/sub' is in the middle of a bisect, use --force to delete it

The submodule path (display_path in check_submodules()) would be
easier to act on, at least for a populated submodule, since that is
where the user has to go to finish or abort the bisect.

Also a heads-up, Cc'ing Harald. In the --delete-integrated thread he
proposes "git worktree remove --delete-merged <upstream>" and
"--delete-integrated <upstream>", which remove every linked worktree
whose branch has landed and keep the ones "git worktree remove" would
refuse [1]. His current text says worktrees with submodules are kept.
With this series a clean, pushed submodule no longer blocks removal,
so those worktrees would go too. I think that is the right result,
but it would be good if the two series agree on it.

[1] https://lore.kernel.org/git/20261221142443.73517-1-haraldnordgren@gmail.com/
