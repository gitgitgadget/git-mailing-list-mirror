Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598352;
	b=gkKu2phJDguqUsM9p3lm7BVzXaPiXhZEK280TeJrBeQ5t0xwLItwlQElG4HG8E2oMuyj
	 o3dF2jSpYiwbg+pTTu2KgHNq2o9Hbx3hLaB1jjfn6Kw5mrEWzBcKuSTQz76BKN3dvaCUa
	 KQJh72jXYNjRC59M1m865Q11dTrju7fgxX3q0LQ9/+UDPjcsXzc8ZjY1zRbf2Gdl12+RP
	 bipvN58ncnkWVbhGxENPviMzGzV78ZthhvfpEBjgz2Qqyu6qBVHulPeS3Yzuhbgd1MOPw
	 WfvSxr6PQNhSJK5vDyEVU7Q5aXCa7dI2KaZLW92npfaO8Kb3OiXztwLhL5jNqMYWsNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598352;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dL0EPQPZsIsBV5GZU4ma4TFF9YzrYXQe5daB6+USvlM=;
	b=h//ZvW5HR0tdpqfgag1J3/44zeF4wfGmmEoUcRR5S+jDuzJWCH4/kJPmtw3YaVzzAy0y
	 qXO+EQKa02OXcw1KHRILmZKP6J+HW8VZaCY69MJnNwXQVD75QNcQQDwpSkZ6HgCDwenoj
	 wMyIDlZ+IZIlZXF7A9b9FivZJ87mm+z02LCR1uDROQn/bAhCx/QSY7+eGU1WxlYqFtU6Q
	 0MwbhBedBinoIXB7vJPJXeLMihS07EbtSCAU0D6Zcuqb2PmucfI4jq92GoNUkM90y9DGm
	 DfiOiSjOTXY7CLgGwZbhGoCSonXWQYzTRjxlBjNAOHcU40UxwobJx9K14zyLdIbeJqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WMcAxA2x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="q/m9k2Op";
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D3560A2636
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D3560A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WMcAxA2x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q/m9k2Op
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 2F304EC0374
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:51 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 18:05:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598351; x=1796684751; bh=dL0EPQPZsI
	sBV5GZU4ma4TFF9YzrYXQe5daB6+USvlM=; b=WMcAxA2xa/Wn6FfgdnOWK1XUoK
	IMXVW6/RPJvxmvifpxgR7FI6LpSkA0Qzt6iKf/vTi7kE8h1xVP8D3/e86y27PRTh
	tHPJiHOSjPqcerd9RfJd2CVydMsOtiDl3kFqweqF70VUKBSQa7rFfpTJQYOpuf4w
	BLv9RgUXWb12lajz69+PRj5iRhMvBAJuaMPCZzMMO6E4TCday+2XkMuay3JqMMO5
	Rks20W7mKLPU0jtI+rRQp6i5DyedYucwcF0l88CNyNfqnpwEOE32BirDxcbz8EPr
	JODUIRVLkEU/FR/7uYAr8r/Y8nGhurIt6yPBXU/MR+Yq0pIC5OZ9GQRTdbuw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598351; x=1796684751; bh=dL0EPQPZsIsBV5GZU4ma4TFF9YzrYXQe5da
	B6+USvlM=; b=q/m9k2OpWxPMwjpB9k/SLz9XL2vLTADTOyDBLlojdwzCHUxvbAk
	Ogf2P2J+nFEExX0MapPBRED07pz39L9iVQEbcqcjoJFtHSn4j8IpSa6zC5ziq6Wv
	rGu83/6iFVNeAeZAWbX7BMEMblkCCtSBTVLd9EUCHrIYwFPQAk+6ICKLVEnjcVWc
	/d3X06S7LASmDh5kUMugWLlwiNw7qRDnsDTXcKnYK69x6ZdTI7E5pjU8QvFsXTeN
	1zDcePkU/Xg652ZkpJccFiKvK3OLI8+veDvdSF1E9V7wSPYhxllcMjzPl4NsyVTD
	ub3VXNJyMOg5n6wDawaCJA8Zc7dEd6L6ssA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598351; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jvW2jqeg1degEew09dM1LAQvjJj302rEBCKkYSf3drRPOMn
	wZ4rBehlF7lrt+geonfRE2TLXqnBC9WkSYghtA49mBjWxs+VGewhDVxThu5MoNR6
	hR3yow8yyz9+WwkMntVOozBZU2xc4dqYNsV0Uw2DZXTuwjX6Rosv8cMt8298Nfc9
	AQzT9mX7NPL/7S4Mm5g3ffHYtj3kh7wemLVLospFEW9u7w2wwNr2mFUR30Vs0YR4
	iFeGl6xEIYZkdlcwPKou6kZZxEWDqWM2M+Cj2vr2DBZTsmoFUpfGQ7IM1usY+6df
	f/s57DHGiF6c5dE8mHExkIHZPbjSYicoVPR4fnA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:4czag3YNx+IrSvjxjtlJSyJrkFSoc7HuOsEvuf8cuJg=:E5r9lLvEB73DBbmKSSN6Bw/L23wYR5sDMDVIW5InISk=;
X-ME-Sender: <xms:T-oVa5NZ65hqca-ew89hvZgm9AxGwV8R4uhfgG5TKIo5KPIviamNsw>
    <xme:T-oVay_2Yf9ZdyWbHiPTh3S7Wls5UYlu2uCCPmi0uFGz0DkbrNUyXHvrx0REWvbRh
    vVDLbUa8lvyrZnzzDgobQW8AJqLl9jSezr2IhdMcCiPTyEXhgh4eMM>
X-ME-Received: <xmr:T-oVa9QZIuNVyT_4f0dWZF3DCgASnCyZb9E2a5TtYUveiTnf1r7DZ6M1Z_rMiSxQP3Yr1Ywd5aXALZxSYBMxQQbkWgohY__LFPxz>
X-ME-Proxy-Cause: dmFkZTGj/LqbjboOh6ln9USdp4bf5TsK4GFCZKSPqQQR0DgmzmnK/yCzwYC4axQxOc80ni
    ggsmKH5wRE4Fmw8Lu4p5GgMMWM+Qg+NROhbOEtAsaGWnvlIq/vTtE5By8wCVrIOeStjZVT
    X1LdzjLhuvqw1J0F8g2r4dSxZsu64jKUOcEH3cLOHpZp1483zsPZpXPGDkVpqvRt1U5OIL
    3Hj3D0Huh48zIwwjWrGN0YoaOynnI9xjCgEROQwnZRhOonAXmPim7UWipwb/Jw7TwOeeY8
    5OqsNOqMe4nfltloByn5jeEll9yrCwE7HqIUwriXEayqkie2uTn5/MigCFWdmJRKVfYoGx
    nMnVmhL31+wEVJGFNRehdJyYUOa6QIVYqP87a/H9upl0Gw3pYfWkbFuyECoosVeX+Dw5x6
    H7NH7ZgRJ1NyRAN4EuRByvcfrZjqtNBbNJqKTYTbrN1KvokGCb1EiyJtDBvxYdREHJh/Iu
    0PgM2J/4euvZEIEMaRR01nMvRPy6etZ2CAPHgJEZWJq1O74SkEtOfkaIYTfciOnD5+rJw7
    twmhs1gBWes4VZSAR6gH2igyIOxg0Mx5eAA31yE8BgCF4F+iZYH9hMrJ97vWJxM6M3INZ5
    zWHI/q6X/dfasJQYt+EA5g4aDbF28pxlkpPhJ8Acxxf9e3CLnSxq9TmB5lvg
X-ME-Proxy: <xmx:T-oVa0mFSdlmiZB0qXfViLZZQ98BKIIaiOR_6ji6sSsqNGAN9pAHAg>
    <xmx:T-oVa9SLmmx1aukDHmjhEQOMtRliSVxp2xDlJJLDNqY4D1yU5PSmOQ>
    <xmx:T-oVayNPdCVxlcALllo5O-pUkF3PsbRieO56L0IYDLczo79sbCfCDA>
    <xmx:T-oVa2U3zkePbLAXdq38h3CnpbW5iuGDNF28zp0bcyKO6Z-sUJwZ1Q>
    <xmx:T-oVawxRZE0iFJp57AMoVRrk_6RQnQhUvoSnaCvKUzZrqekbNYy10ZTb>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Christian Couder <christian.couder@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v2 2/2] promisor-remote: fix crash without a repository
In-Reply-To: <aw555MxNdMwTvtQ1@pks.im> (Patrick Steinhardt's message of "Tue,
	1 Dec 2026 08:40:20 +0100")
References: <20261113000600.202744-2-christian.couder@gmail.com>
	<20261126141626.914848-4-christian.couder@gmail.com>
	<20261126141626.914848-6-christian.couder@gmail.com>
	<aw555MxNdMwTvtQ1@pks.im>
Date: Mon, 07 Dec 2026 08:05:49 +0900
Message-ID: <xmqq7bhmdn76.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> On Thu, Nov 26, 2026 at 03:16:29PM +0100, Christian Couder wrote:
>> diff --git a/promisor-remote.c b/promisor-remote.c
>> index 85adb66c80..b37ec23a3f 100644
>> --- a/promisor-remote.c
>> +++ b/promisor-remote.c
>> @@ -1379,6 +1379,17 @@ void promisor_remote_reply(struct repository *repo,
>>  {
>>  	struct string_list accepted_remotes = STRING_LIST_INIT_NODUP;
>>  
>> +	/*
>> +	 * We can be called outside a repository, for example by
>> +	 * "git ls-remote", which has no use for promisor remotes.
>> +	 * Not replying is fine then (see gitprotocol-v2(5)).
>> +	 */
>> +	if (!repo || !repo->gitdir) {
>> +		if (accepted_out)
>> +			*accepted_out = NULL;
>> +		return;
>> +	}
>
> Yup, makes sense. We could add a NEEDSWORK comment here that says that
> we'd eventually want to get rid of `!repo->gitdir`. But I think the
> current version is good enough.
> ...
> Both tests fail indeed without the changes.
>
> So overall this looks good to me, thanks!


Thanks, let's queue this version and merge it to 'next' then.
