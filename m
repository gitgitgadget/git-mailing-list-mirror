Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412051;
	b=n9GWlRppEcwi52xSg4wdQ5eLk/6FGoClQpKyDMAbh337DrvppbqsD9hj+DIXOINCQ4Nh
	 3pBY8fdPqi3A60sI3KgTTv9tvzmV4laoH0rzE8F6U0g44VPD0Z2s/wFp2lpCftBb+QMrn
	 Lf0ew7aREgY2xFpphD0Asd2RaVjwGwjU72uOinikDjOra8E0tCZ71VZdnJ0r85mok41v6
	 0DmJFrr3DIJWQY8JS83Ucg215VOFFb6zf+KCj6EXt1r2v/MW4koJ4el37zgkkXyYO50WC
	 zsW21pVXU70LnZV2NYavL3N+BrneqvGzCcDNr7AZQEBQkz2HzOj03mYW9tOSBinsjJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412051;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=U6cBPa3292r/qa+HMqaRi9IWVYlyXDTI7HiZte011F4=;
	b=yBqcHpH+2hnScNItRMtofN1SverEVpifDAYN6mpuAVbkQepoZda+SRU6MRlBf15YMCNA
	 JFdoBZYl2cYN7fjla6u5w31rvPi32EA3SY7xVru7dmlA12jxAnVfnRULGRGO4I3gkWq0M
	 vu+BBQltocZlZr3DjReJgxX8hZql4YggFE7wdaxfSx22yKr2zua1+LDf2+rLbvY+2BcXo
	 9ntg+xsnbrE5qg5MCOZaeloEiQYIM0wx5cIjFF9f3qQJaLWTGnkR+KJy3oivEuVL8lJaz
	 b2kocBjCDwyd2EMk1zbEk+a/zvA4vU+coAL2xZA4rEAC0Yo/wIsqrzCecMKc6SaaYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rmjkkxhk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N2OLMpul;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71021606A31F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 09:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71021606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rmjkkxhk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N2OLMpul
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CA9DA7A018B
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 04:07:29 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 04:07:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797412049; x=1797498449; bh=U6cBPa3292
	r/qa+HMqaRi9IWVYlyXDTI7HiZte011F4=; b=rmjkkxhkfgbtMHQqvtY8s7D5xP
	U3bg8iYuYuleMtkkJH+ytme2KHGlYfxtlX0ZJ3Yrx+3hGc4Vex8nQ9r15ifpzWDG
	rZgHAp64e7Xa24kX6qQv1aVO7RwCt3WxlZP7enyE69GtVyx/cAjtdUUAmRQSgDAK
	qXD1HG/fA0REhtIoH2bC9ZH5yEQpTmtUaBDCxbjN2QmJ28YWEyKv7Xa09SMop+Qt
	BNYVEmH6LK1JPXkt+ta3/AlgRCe8WUpVLR+6UCSl7r5zsBXU9hWCTb0ihaucX/vg
	k/y9SDhtb2yR2NRnYkW7tVMwGmUm66o9/W7D6wLvNelaRGcaNjQW/rk0B9aw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797412049; x=1797498449; bh=U6cBPa3292r/qa+HMqaRi9IWVYlyXDTI7Hi
	Zte011F4=; b=N2OLMpuljDSlphbRD+FEmadJQMfWCYFwoj4Qp/E99ycycfLz0KO
	IxoC8SjweMa71OVvQAhWfUcvdeWRbOs2/ygEjxjeVM49k+hMZPK2V+ipsCrmSL2Y
	Mvcv6cZd4fCLLTicetQn5QJH4iQXnl3PcbTC3IjYCLrpCk+qmlrwp9f4EkW5k3vx
	VCiM12JqRKfXDrAavsCXryCu+HC0KmOizEoMi6W7MTzxLGTyCQt1uEXpGDKRhdwN
	mTlddpa17KFPcpkm7lm1VdvGEBI5PRjWDP3TnBa7yzvKCMnnjDPHDIO8SDAaKIw4
	pSO/90kc2/oL9GrcPVXQeHgMMncDED11PeQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797412049; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:GrjTSehDG3v+QHUnUh+KoqwqCoB/Qz4dHmG9amo7InuGdHa
	DOmUsAbHw6Y3X/Cs6FLmlgXwzSg1irE0fEznQsPybKXsvNQgP97XuvXv6tlvnPWq
	gyuMgjxcqu1LbZbu4WRscP9GpXoxKCU8ihDnc16qP5lQLmNWoPhqM8pY1G1f73he
	13KxCxz8fnIPomVq9Bb76REWo8xS717RxewWg1TsGFyB7a45KcbwA+7gEFMPFFtI
	BCkax2Zp38Lknx1gjbRedJZIHhW0bCvOfnoVguljvblhKKUgJfT7j+tIPp+nIfrA
	Ikd1U0IG5WE0QLq1p0UNXDHu6pOvZTrVrzs+zFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:yRouDWDrvE/udFE5iM5hC09oRnNzSv854+OA1lYwf40=:6iMvuKlGh02XgqZvyhu21pegUOjQYfz0BATkfbGzan0=;
X-ME-Sender: <xms:0VQia3C-7IJdxHkzpwv20DvpcfbqDaVLtSYh-KMwpPKbb6qy2Rl0FA>
    <xme:0VQiaxP3lhh4CQ6zYaE5JJyrxAtxikf2ruQelQvfV1XnquhPIS1X0hACjKn_BA2Ph
    2Y7qYR9iHOJX7OU-Z_AzvNmWSfa9g-c8ELdJbAoM1p4rtzgq6-cDkA>
X-ME-Received: <xmr:0VQia8afiaKUuD4vqRMfeg67fNg0jsA4o-f2E4BCDZsPRjxIEOaYQx66eHQbS_jvyDnEBILT_T-4jRWgLOohlFt9IZwHb3dPwA>
X-ME-Proxy-Cause: dmFkZTFEFf4dAqh0hutVGs+C4DQDwZ1qu1sP5B/rxLxkA66t8AMJV+RFGqDndL4TP4PwxP
    qiFYdk3NbU9/MTql1dLbDl6Q8DQkN8a3NSdoeP/5sCy5B7T18H1xwzSUX+gGmsbrRgjgnb
    Heg1+m9ETawyfrRyA1Z6t3uYKESmqVksFUsbE0ZoqnRRRxhdw1jJEHsaH6nMKxgbxPRCmJ
    5atIMGWQ2BEgZ7THTYRwhSmwR8q9FVXYNU5YaSjxSpzbw2e1Lu8tGci2K9wu5nA/YF9oNH
    6jwZfZi53/mDvLQzfB9xqFuyXTCab9SGn3M9PKNkNwliLoiJpeZthesATj/1MBu7J+Cka6
    6Nh1wbXTmkCX5dkfjG4EGxwKJovPr79B3yAJ13hNhXf26POl8xL9SjcQIA0X3nCEnuLP0u
    mbRnV66U4oG/7A0YviCpAKUn83MxJifdezoED78clXsFO/Bp9TpmjvDFY5OjgDuCMkKxz1
    0VyP0kYpEWJi94Z+5cKjGc43M1j+6ndLQwsTXTv5eolNLHRcJnBFCIdbShB0MfG3d1F9sc
    iJZRrOc9Taa33Ea576zaih8Zor3TYzOpqUg5qA9wvcDh8Y5/Im8il7Hw2tQR8VhinO+AM3
    9rFZSsLCAYgqiApQgsh+Ta6F5g8gDCSLXl05HOJHJk4IG5Q92OevglVC19bQ
X-ME-Proxy: <xmx:0VQiawtbmryWan_2QndYTx1jAaL8ma_saR4Pfa3MiXhIlik_wFsi4Q>
    <xmx:0VQia-N0Htrvg4uiWIsAh4otPkGTTfakTTbk3J82Wmp050mxSPlB6w>
    <xmx:0VQia37Vb2aNKBQ4IcUrkFgmkGqImjepXrwPm-Cu8_yfcarj-OoRSQ>
    <xmx:0VQia0SRnTlyomXh-5iNleJsp6tHHNxVJ-7EAsuXcU9Vt9fTeprKKA>
    <xmx:0VQia0Xt5f_gIuCg9mCgOlgr6thvg1jFnZOoCJSeSYmD9b2207C6NLWG>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 04:07:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Couder <christian.couder@gmail.com>
Cc: Adithya Chakilam <achakilam@nvidia.com>,  Adithya Chakilam via
 GitGitGadget <gitgitgadget@gmail.com>,  "git@vger.kernel.org"
 <git@vger.kernel.org>,  Martin Fick <mfick@nvidia.com>
Subject: Re: [PATCH v2 0/2] repack: write filtered-out objects as loose objects
In-Reply-To: <CAP8UFD11nF3BA9UVT0GBucRJ=p_cPRLArgidqhpvvQC+j6Taug@mail.gmail.com>
	(Christian Couder's message of "Wed, 16 Dec 2026 08:57:25 +0100")
References: <pull.2314.git.1794607911.gitgitgadget@gmail.com>
	<pull.2314.v2.git.1795571091.gitgitgadget@gmail.com>
	<CAP8UFD1Yn5wDpZDeuNrzprFoACBgCn2o=eFOakyUjntQkEqxSg@mail.gmail.com>
	<DS1PR12MB999187EE0AE14CA08F2368CB48C14E2@DS1PR12MB999187.namprd12.prod.outlook.com>
	<CAP8UFD11nF3BA9UVT0GBucRJ=p_cPRLArgidqhpvvQC+j6Taug@mail.gmail.com>
Date: Wed, 16 Dec 2026 18:07:27 +0900
Message-ID: <xmqqpkv1zj8w.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Christian Couder <christian.couder@gmail.com> writes:

> Yeah, I think the cleanest would be for `--filter-to=<dir>` to mean a
> pack prefix normally and an object directory with `--loosen-filtered`.
>
> I don't like `--loosen-filtered[=<directory>]` because I think it
> would be best to keep the following design:
>
>  - `--filter=<filter-spec>` always specifies the filter,
>  - `--drop-filtered` and `--loosen-filtered` specifies how
> filtered-out objects are handled (defaulting to "pack"),
>  - `--filter-to=...` specifies where the filtered out objects go
> (otherwise they go to the default location)

Not agreeing with or objecting to, and not offering any alternative,
but just to improve my understanding.

The above feels slightly redundant and confusing at the same time.  It
is very clear what --filter=<spec> does.  It specifies what objects are
subject to filtering.  These objects that are filtered will *not* enter
the main result of the repack action.

And then, --filter-to=<destination> specifies the destination of these
filtered objects that will not be included in the main result of the
repack.  But then shouldn't we be able to express "the destination is
its own pack", "the destination is a set of loose objects in the same
repository", and "the destination is /dev/null" in a more uniform
fashion?

It sounds like --drop-filtered corresponds to "the destination is
/dev/null", and --loosen-filtered is "the destination is to explode
them as loose objects into the same object store".  Am I reading it
correctly?


> Note that `--filter-to=...` could be improved so that it could also
> accept a <dir> in the default mode. (The same should likely be done to
> `--expire-to=...` in the same series, along with improving the docs
> for both these options.)

It is unclear how --expire-to fits in the picture.  If --filter-to sends
them to one place, wouldn't --expire-to send them to the same place?
What happens differently to the objects sent to the resulting places?


>> Also, My idea was not to support the repository's own object directory,
>> to avoid handling all the cases that come up with -d. Is it okay to
>> leave that for later ?
>
> I am fine with that as long as:
>
> -  it's properly documented in the code, commit message, etc, and
> - `--loosen-filtered` without `--filter-to` die()s with a message like
> "--loosen-filtered into the repo's own objects/ directory is not
> implemented yet. Please use `--filter-to=<dir>`."
>
> Thanks.

Thanks for reviewing.
