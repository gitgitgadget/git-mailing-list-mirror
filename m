Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658566;
	b=4e4kLbMmJTqoy6I4q/ir+fFVOxs/VTRBGply3+ifpQHsgfytzdkrFDZoNOEEyQJMx3on
	 uLYqHwsNuLpqvRWQpnfDprw+TtNI2s6Mp7wgVzkpfNZbi1YAvKJitrW/x6UoKDkg/EyZ/
	 V3oSiNO9/BRdwAXG4/uo4L2y9cUQ9edvjsYtbaVgcXHw78vqY8/Qwm0HCAV/K+vjoAAzJ
	 VNrzxZDiaHhHJdq+alDXz160DVSXqIHRvRROHZI1rrA39YNK6zA/GYG+0tl09PhKJO2WR
	 u5m4ol1kSmBXbNk/9+j5DiZOoRu9OeKaU0QGo0s3KuNqiixYZVDCwKoP+1o3ss6OAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cjyx6H1aFQGCi85juz4+syXc66Xv9PMgk/mYbZMWLUQ=;
	b=Ifg46OgP+pdCiuNWjGauiB4wGfjCExz3m7bRLG77vbAI2tZyFSbvfFSHskBsU8LU7+lW
	 X0bTWm3DKANFatSFfN22e4meQFUU2p9ENwoBdzP/4qlyS+yRIX1Rk5qJcqrPjMVE0JdOL
	 LKp+UrOFSlHVBCsdxkTBacyGS6otlLkKoa8xMarGdVhMgK6wfe+SwEjQIXPwth0APrAsS
	 UconiOty94ryhIB2c2yhc6HSCR0nFgnHM45BnaMxUeobRxm/oVeUyDM59IB9v6w6cIDJN
	 BNt3cY+eoRpxZPqJEF7+CMTrvBtsNDdqpzbLQS3huj9qxqOhQ6SDJUmcdheHyrFk4Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hH2ojrR/";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF278606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 15:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF278606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH2ojrR/
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7736395eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 07:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658565; x=1797263365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjyx6H1aFQGCi85juz4+syXc66Xv9PMgk/mYbZMWLUQ=;
        b=hH2ojrR/kamTDI46hWp+b6cRuAn9pghDTCcYNHKwprYw6jkfEr72+GOW/N/sdA8Fls
         3P9ORx6Oel+0U4BBaNIMHTt5PIErZT4yJ15xVRgdq056SfsWcvb21VgdKlCr3cftRzzi
         IzKYi3x/P7xpoo7HnR7IwJLDuJ8+kHgVGUrFEt6IT2NdiwgLEhUsZALthAHt0LHQDZUD
         ovpqvI+mQOmTBrRdP8eKbV6AnLeEoTq+3yTZ3G6sjCGwjd02cwgx0uNMRL1GZUX9L0eJ
         yhXulBZNErMC45MfHfPSdxMp3/QgvniiZuNRq9mKujVUVh7VGU4Zw35ezo8QdL37m7Yx
         +i5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658565; x=1797263365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cjyx6H1aFQGCi85juz4+syXc66Xv9PMgk/mYbZMWLUQ=;
        b=WmHfZMHGoe9mB+d18eRqBoBmjz1qEZr/2etsInzs4l9W+G9il0uSsv5LaojOitjqJ2
         F6Q1a67tmwu48MC7vZ5xjcUEpZWOb7yxWZuEO42Y3dDu3+GQrSkK+NJzHa7/Tkby5KQs
         KfCq2GkzxJh/r5i0SJiex3UVnxRTh4M9c2ouP6G1CYxffZLFYgOe5TuVV/X9+3a9V4mZ
         YN3df5068lCJVn3Lygk+H29One+npLTNgpF2M+g+czJ/G63Y/fTdqHSylCaZde/I3jUz
         dVXolnoYD2+VjkQYAl05z9Xky5MbBvwLLXKgkkz9d66+a1YdIy3W7fou73TlXJJEztg4
         w3pg==
X-Gm-Message-State: AB4q+uG4HpuX+U8msh3AZs+lnpVzbwliAnz13XcBCPAkN2Z0JfRPDcNa
	XijS/R7HZV7Vtr78gGP+nLy15W5duhv+y9RdeCOQ/iXygkOkr0T3sWqYzw4UIrhh
X-Gm-Gg: AZFdTZfRPFnAYq5tJKuIbVLIVMKbYuwWLsB9uRaL8fOh0iKBpZdsTbEOmB4icUicmzH
	tode0cwXsFlbCFyWqXPcJUWj5A0e5/0G/aaUJzLPDDxlsqrC2jL9X20CAoH7jGqmWv14mc8G2vT
	asSzmq5/0Lz8kFvefUSGbiqOBJ4YtmANhV5/f5RCTQ4+ICxeY8GESfSMY8yiDo9uXAufrkLPzDE
	NtTqyJeVLGQ1aaR+soFJEBOt6VYJlJz6yIIpjDA5Ck4TohdDMH4VlxYov2aEtUtKmSMMjZcLcpK
	AjjAAqYyYFjqsIJGW4KueKn+sUcrGxzBtPJk8oOCibxz2l091w/tD6x5/s+uP3DXJlc08HCDB7i
	zwjZcDcdJFst0mTvLRgGkq56Grgm4Pq+KWOwjCIzGaikqLOSrm8QFB73m16L6Q8gnUS7thxd1e1
	ueOrXIbvreYtvCoGtMZV4r8cqhWzMaivpzH3PI3ZfUBXuG6b0bFvNy/OCIJvFZxgLZme/s8s+IU
	VcNNuPrKFsmiWw06hULKu09o+to32DFX7kxuTO0biJ+pV6VrrC+qlE3AS+gYXBy8AtTYqoT/1ML
	Pfve/MoNWypqSyIGS9Um5eT9i7RR
X-Received: by 2002:a05:693c:42dc:b0:386:9b72:274 with SMTP id 5a478bee46e88-38752199d2fmr10459036eec.39.1796658563687;
        Mon, 07 Dec 2026 07:49:23 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43244130eec.12.2026.12.07.07.49.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:49:23 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH 1/2] clone: reject a negative --jobs before cloning
Date: Mon,  7 Dec 2026 21:19:09 +0530
Message-ID: <20261207154909.23346-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <xmqq8q22gget.fsf@gitster.g>
References: <20261202171328.805150-1-agab0323@gmail.com> <20261202171328.805150-2-agab0323@gmail.com> <axE8s0A8snwyvyX9@pks.im> <xmqq8q22gget.fsf@gitster.g>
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

> Or if we were to add '--jobs' to individual commands, then we can teach
> the parse-options API a new OPT_JOBS() that lets you set an unsigned
> integer and also use '--no-jobs' to negate (i.e.  set *jobs=0).
>
> So you do not necessarily have to duplicate parse_jobs_cb() in 'clone'
> and 'fetch' like this series does.  I am not sure if we are ready to do
> "git --jobs=X cmd", but with parse-options approach, parse-options-cb.c
> can house the callback, I think.

Thanks, that makes sense. You are right that having the same callback
in two places is not nice, and OPT_JOBS() would also take care of
"--no-jobs", which was one of the things that made OPT_UNSIGNED()
awkward here.

One question before I start on v2. When I tried Patrick's
OPT_UNSIGNED() idea, the trouble was that the value goes into an int
later anyway (max_children in fetch, and "--jobs=%d" for "submodule
update" in clone), so values above INT_MAX needed an extra check. Both
commands also use -1 to mean that --jobs was not given.

So I was thinking of OPT_JOBS() storing into an int: the callback
accepts 0 up to INT_MAX, rejects negative values, and "--no-jobs" sets
it to 0. Then clone and fetch can keep -1 as "not given", and
"submodule update --jobs", which still uses OPT_INTEGER() with a check
after parsing, could use it as well.

Would that be OK, or would you prefer an unsigned int with UINT_MAX as
"not given", as Patrick suggested?

Thanks,
Abhishek
