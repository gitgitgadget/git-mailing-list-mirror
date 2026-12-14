Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220649;
	b=w6zQfk14dxrzgoWDJpl8kbiswexuENL1af4HyYZa01hrid7f47j6UlujH5lAACmn56RH
	 A9JRAVcsQ1SaMdpPH+oNyGRBbVELG2XOaVq5uCBr2/f8VVCQn+e4kX2Zxy360lmxBc1DJ
	 HkOpkAFTBDWaVTHzbSIcbFymBrZZG6d4xyh+Ts1gbVCz6Om8Js+mC7dukewwmWEbF4jWP
	 7b2UKAJ6nhoV3KhGAIqE78YxCJv+JYrXinJBvrxJDxKdmhlBuvbw9cCuDaHkty8q4IuNw
	 Tu5F/pRPqiGV5SlvUCgzyNeeOJ5jBUKmlyafHci+J4tQHsoj29vqxpWdm0h+HI4Oknw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A6+Y9YAE74hppbJWbAnlMUuEYeO95S3bPxThJnQhs88=;
	b=WOvJL+v/lKssKKjbngg1F+b2ogxkB7UVS9JwYcZRgWxJ4M99t8HcG/P7m0gciBmEA46y
	 3UTXW/Jhsl8fprTawmb6GsWvlngefGna1tlQP9W5A4+UEY4u+/dM8T7nzSngkw3tmDQUq
	 nmGdbNTnZ1eU5ORO5Kx2gupBhirvDWHhd81l/bOHGufShE7yMMDp4uMPGVJSHsSgJ5A/T
	 OVF94Eow8Yv9ojjRSAakPEmGoAFrHDsj16mcVLk+xPCj002vkab98rVVD+EiLj7MY2RMN
	 B1yflfuu+pVZZDVLcfS30vbZUGjFzH0zNQ3eS2M4OeBEkMibsW3M3STNVw+qMqdot6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G36DRJeb;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EA8606A329
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 03:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EA8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G36DRJeb
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1232943b3a.2
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 19:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220648; x=1797825448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6+Y9YAE74hppbJWbAnlMUuEYeO95S3bPxThJnQhs88=;
        b=G36DRJebss+Qhu6TYlcJ+3b4GH2YxtcuWlWuwgnaGbUVzJcVhd8p+Bj71KXF5nyp3t
         NtI/FL1PrzNWKSfnppAT4NQV3opBSsqTRs3emcnTJzTAFImS7mpg+FFbcZMXn+qe/2Aw
         uBjANy58nnE2MtMZ2oqOWG46d8/FiXhae+m9e6PLW+GRTVBn1VyjLplOQLBTEkRhRv1q
         RedItVctDjuOHUcr8PfdP4FCDNn8XlZFygAnY02W+rtOWFArdlCFZTZbHARiRzpa8FV1
         FIc2wveWwZNhWTY0oJF4/bHv/RH0oN4S5jQkK237Ca87smZVHpeI5cPSwVbz2Tn2mEVA
         sscQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220648; x=1797825448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6+Y9YAE74hppbJWbAnlMUuEYeO95S3bPxThJnQhs88=;
        b=IwvbwgZFjbuncCroWd1hGcdlLTwjIzvcSpaAsaOO94PQqVRdQlITpe5UufHtlYNk+U
         /8q0OF0XH0ufZtrNzDpFFxuz5aGvLwQRcz1FqwSJSa/0vNYCQ1oR62Tf1+LzGKwfrekV
         SLWBJ76RYa1sE+NH8LJB2fg+Da/5NBk0r1Ba5UPUzx4zPVFKRV98XBzCJGZZKSBiK5bK
         +HKy+z3VJFo0FytPPCV3ln6talzceR8+A51LKcngJAPQanWfQzMTOI+qL3JJ0YUAHT1P
         k0rbCqP6NjYxehKY4xdUJ4cqTIaHDF7WkTnO7gFZlq73tTzWjgh6p3EqLPX6dkVRcOHO
         N8sw==
X-Gm-Message-State: AB4q+uFQlezst67ew3TRQZRsfInMaAQWGqVoThqYs9QehBXSvj9JOOfZ
	UKx5jExiFSTwujzpLXlsLGjxZZA4zQcdSp0h56eoWSNR/WZbAerkLc1ua62VJptF
X-Gm-Gg: AZFdTZdxW1oBfpJdVBXW0aOUHZMY1kXTI1o6PQ2vjHGXuxEK0uho45U7Q3jedhS3peB
	l9ZfvIsHv7rSHTOblHdu7UoLexNMOYrK+h/ZtoK8o31B0kjiXkepQheIqSYt8e+uK+gIvsb3LF1
	7oziG/sqTeY1pa7t+y3tNgoPNZXAQyOgQu02PudblKqK8wRiGy2Sj8e7gwa/rPNWDfvUNqo47Q7
	krpNG167AnKMhC4PbkoUTWsbwi3iWXk/LKuIdkzRbUElDDsdwcH2SGKR2LSEUfm4G1oxNdj+MCu
	1Y4KeXBGc+/cYvr8infjRsW5HJH7R5zlTvBleyqveREc762lGbNSEy/x1CzWwfwJvjgGNkZXJnn
	XeDTnocqB3ioBgDOt7LzWmO4qMBqW+jcLjAEEu3TPrDlIF9CiFgCF3bE6wOhhVlT0XJGNaSSdUq
	jYZsdgoZalJjGPSkK9RTaLjIdwINS4b/5FZECLulrOw5oxRKoxmXk6y393Ixm8aj7Y40JYyXjxh
	TCGWbSyIYvAS7k0J1hb+Aj5+bfaTBsYFxFChU7YUhoM0vsY4WmWr+ED2yHN2bADXiPtm5kdOnst
	Y0ytECN5o2YpoMtgtzpqMvbvB2g9OgorrUQYrL5ykFxtJeuR6Q==
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr3864847a91.22.1797220648234;
        Sun, 13 Dec 2026 19:57:28 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm14518592a91.6.2026.12.13.19.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:57:27 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v3 1/4] parse-options: add OPT__JOBS()
Date: Mon, 14 Dec 2026 09:25:21 +0530
Message-ID: <20261214035521.32869-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <xmqqa4m8haaa.fsf@gitster.g>
References: <20261202171328.805150-1-agab0323@gmail.com> <20261212115016.213564-1-agab0323@gmail.com> <20261212115016.213564-2-agab0323@gmail.com> <xmqqa4m8haaa.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> We used to use OPT_INTEGER() for many of them, which called
> git_parse_signed(), which in turn used strtoimax() with base 0, so we
> used to allow 0x10 (16 jobs), 0b11 (3 jobs), 010 (8 jobs), and of course
> 1k (1024 jobs), all of which will be rejected in the new code.  Oh, do
> we silently interpret --jobs=010 that used to mean 8 jobs now as 10
> jobs?

Yes, we do. With 2.56, "--jobs=010" is 8 jobs, and with this series
it is 10. And "--jobs=08", which is an error in 2.56 since 8 is not an
octal digit, now gives 8 jobs.

But base 10 is what --jobs used before v2.50. Until 8ff1a34bdf
(parse-options: support unit factors in `OPT_INTEGER()`, 2025-04-17),
OPT_INTEGER() parsed its value with strtol() in base 10. "git fetch"
got --jobs in v2.8, and "git clone" and "git submodule update" in
v2.9, all using OPT_INTEGER(), so up to v2.49 "--jobs=010" meant 10
jobs and "0x10" and "1k" were errors. That commit switched to
git_parse_int() for the k/m/g suffixes, and base 0 came with it (its
log message does not mention octal or hex).

So with base 10, --jobs works again the way it did for most of its
life, and I doubt anyone who types "--jobs=010" wants 8 jobs. I'll
mention this in the log message of 1/4. If you would rather keep 010
as 8, it is just a matter of passing base 0 to strtol_i() instead.

> I do not think it is a good idea to allow end-user facing set of commands
> variations (i.e., 'foo -j4' and 'bar -J4' are the ways to tell 'foo' and
> 'bar' commands to use 4 threads), but allowing some selected commands to
> say "sorry, 'j' is taken for something else and the users have been very
> used to it, so take only --jobs without -j" may be a sensible escape
> hatch to add.  So from that point of view. OPT__JOBS(char, int *, const
> char *) may have been a better design.  I dunno.

In v2 the macro took both names, and Patrick suggested hardcoding them
like OPT__VERBOSE() does, since all callers passed the same ones. And
no command uses -j for anything else. The only other -j was the one in
the test helper.

If a command that already uses -j for something else wants --jobs one
day, it can still use OPT_CALLBACK_F() with parse_opt_jobs_cb() and no
short name. So I would keep it as it is, but I can switch to
OPT__JOBS('j', &var, h) in v4 if you prefer.

Thanks,
Abhishek
