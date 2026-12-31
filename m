Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744787;
	b=r8/EwUMrRk1KaFb7S2YA63xgYoa1vtcz+dRJ49/N8NwtNOB64rvqAbw3Ul4QMB9s76Au
	 T8ONJK0ZKXqei1yWg6K9hUgTeOsR2rVmglvmbQaMayMzPoBDqTObDGvXDzI8StjkftlmL
	 vMaf27Sv9zfcK3KVueV6Yzgq5+VuC7bMAEpZkAtSkHRxewFuw/1PJbGfoVphrDgbfjuzw
	 oenoRyzuzBDuQMXZqrn9JvXf00JxsYjhT6Rkqb3KY8k+I5KPEJvlCmIlIrbm74ZbxVMCl
	 4Udigc3AS5oJnCZxTCfzx1MvhVjY84OQpBmT2jtDbmbFayRm4pr5aaGEixUDtBgTW3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LCPJbKUzPa9k61vjcQGJMOeAdh/HIyUNpJT8KfzIRB0=;
	b=1KCfxa4dr7AtICM03rzxkdMTqJ6dkyWF2fI+8SKodhzjfKh/Wpu4PmpgYRkSqFG3CwbO
	 h5pbzKv5/nv7Nxu1Dgc1YQ6CMlM2r94F4ooWRSSLi+hF2N1wjGfXlZc8yqCw+znwYwGU2
	 b5SBrPBuT651i9ervH6EnrWih5DrkAqESCquf5VwY2qRXPEkUs2Nmcc0RkXls1Jb/wZqU
	 0rK/rBtAgI5GQeFr3P5mhE67h5DsCEpQSyM3xYmJpt9XEVwudIZLm4GbGWELzwVufQCF2
	 Ka9YEu8i9DkUME/OELFelmrrAObW8szz1b7LLqwEg9YjDpv7hoixty4HsWCza81udXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYc+xHUx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF258606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 19:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF258606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYc+xHUx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so75770645e9.1
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 11:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798744785; x=1799349585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCPJbKUzPa9k61vjcQGJMOeAdh/HIyUNpJT8KfzIRB0=;
        b=UYc+xHUxz8OvXZgLXCqDpGX7kxSQC2HYZLd9CmbhLvuSWE2efBhkgaKaLjeegBBRCp
         fD0gOmEv80C7fgfXvS3CVi5O2rnxgW+silBgc9GljsPP5/OMsS5y/irz0kaKYUpIdirM
         smtuV2ivBL1FsiGMda/smFJ391TDRemOXFYkyByziC8hh7EGIoUnYvX3dn/RJs/l2CTL
         BeA8ll5r+6WKe6SHae2ddoJ8PILQAbEIQ6w5Yo4a3JwGcwbpBgVmISXjKPXTShwDm9Kp
         tNNGc7YKnCspg9v3kVSSkPLoiwTgjl4pc7eZA6+YCgOHo+R4HZLFxHwgfz1W1BFHHP4I
         3bEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744785; x=1799349585;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCPJbKUzPa9k61vjcQGJMOeAdh/HIyUNpJT8KfzIRB0=;
        b=Yqa2SrPWM17hr1B2OLBSvlzZR3Sfpk65yMluSUgf6P5NHyZnsmRUfSa5Sv8SdY7yx/
         tO67uaAHDz4n7qSemv5eFbPV4GYrdF7d1ZVT2j+BuncW3+myA2dxU/VitS7ZLd48JLsA
         fYCUyQCIW3OdUBajBezKKt6XWx8S/gOJZHP57MekzgHo8I4/j59xJoVWK341LcHt67jp
         uoPfaGtlyy14byXiHlD15ium+fPbMK7IAOwpSJjDFXbN/aDNfCUmRBOA/4TdVjI6eZmR
         NJ4sARjnIDByvO7C9Bnuow616q+vNwFD5gWXw6tJMH2U0foRWPEH3qJr7O43JBlk09Qe
         OZIA==
X-Gm-Message-State: AB4q+uGCjpCcd3n6lpNr8DjO1JeRJIEEgSEdvvhh2dB7XxYJ1GQ9S4fL
	ni4D8HYcyAhOHAMJfGpuajMmxwbrl9kRg1HTdQYJ0okVJacBJ9f8Vg9o
X-Gm-Gg: AZFdTZdxYsJk2kDXyQ9N/SrX0mLSk74tThXwAKyyXmlxIcHVcbbAU4pOpqTApOeNBY1
	foz3/65cCifBmOF3zr1cDcoTVSiVWkZZhqDzCW35HksxFsHmsaLBWX2N/EUV+44wCbe3Igrhwvm
	KMtVr6o0bXX13I1W0qUxV+xcfvGvkdffaEVJTNf0tNRTbD35laRy+4weC7dq+dJ5qQrRbLTfl/1
	7NNxaO+wdffE4ABW50FdAk7NX0d9DQO1ivUXfLIhcIXLSCUp/RfWNfC9QUYRzB3GU5Yu5+iCMyh
	AcDQmiSvuspj8R8JONJlBWarxLag6gUCro1/2z7KGL7K+wXbTSB1pxEc8gExnBs4Q5bycCUJVno
	qw3rCntYb+Mrqu6AEYz226HRb1PRBVoUnynrlqyUnDpG11kpYoe4qrX7e/2fGY4/BQkbNxMtkab
	TifS3gBfE/FZ90lm4/p+CEYt5/sJCBYO2m9fGIbrW7YHzVnma83Pl56YgAnbkCYDOYPdM+RUxnx
	lmf/R1+DobqHLnY9J+QpQ9Kzhc3PMGyEburM4Cq2fS7AQ/a8jev7xtFQ5SCfs+x0P8thzrOmo5d
	CLTMxidTcSwlQbKDEmPTV8WyK5PhAEpLmUsD9q6cQA0hAnBfzxGq5+8gf9pEEx2bDcxxptBFP7J
	767a9Rz59+/B43jh4pf5RDHyMqizgFLntQWHyc/aoTr4=
X-Received: by 2002:a05:600c:a11a:b0:4bd:7f96:5eff with SMTP id 5b1f17b1804b1-4bdcf8914f9mr363556975e9.10.1798744785133;
        Thu, 31 Dec 2026 11:19:45 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm297684755e9.14.2026.12.31.11.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:19:44 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Tanga Joris <tangajoris@gmail.com>
Cc: git@vger.kernel.org,
	gitster@pobox.com,
	l.s.r@web.de,
	kaartic.sivaraam@gmail.com,
	christian.couder@gmail.com
Subject: Re: [PATCH] git.c: set up gently for the completion helpers
Date: Thu, 31 Dec 2026 19:19:22 +0000
Message-ID: <20261231191922.1484494-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <20261231120956.1145243-1-tangajoris@gmail.com>
References: <20261231120956.1145243-1-tangajoris@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Tanga,

Thanks for the patch. I tried it on top of its base commit, and the
helpers now work outside a repository for all the parse-options
builtins. I also checked that the new tests fail without the git.c
change and without the NO_PARSEOPT check.

> Treat --git-completion-helper and --git-completion-helper-all the
> same way, for builtins that use parse-options.

Treating them like "-h" also skips setup_work_tree(), so e.g. "git add
--git-completion-helper" now works in a bare repository, where it used
to die with "this operation must be run in a work tree". That's a nice
improvement, so perhaps mention it here?

> +	help = argc == 2 && (!strcmp(argv[1], "-h") ||
> +			     !strcmp(argv[1], "--help-all") ||
> +			     (!(p->option & NO_PARSEOPT) &&
> +			      (!strcmp(argv[1], "--git-completion-helper") ||
> +			       !strcmp(argv[1], "--git-completion-helper-all"))));

This condition is getting a bit hard to read. Maybe split it up with
intermediate variables? For example, this passes the tests:

	const char *arg = argc == 2 ? argv[1] : "";
	int want_usage = !strcmp(arg, "-h") || !strcmp(arg, "--help-all");
	int want_completion = !(p->option & NO_PARSEOPT) &&
			      (!strcmp(arg, "--git-completion-helper") ||
			       !strcmp(arg, "--git-completion-helper-all"));

	help = want_usage || want_completion;

Also, due to the argc check, subcommands such as "git remote add
--git-completion-helper" still die outside a repository. Is that
intentional? If so, it might be worth noting in the commit message.

> +		nongit git $cmd --git-completion-helper >out &&

This only checks the exit code. Maybe also check for a known option in
the output of one command?

Regards,
Andy
