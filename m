Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068642;
	b=UkGtdWKVpT0soXMNYdplFiPlrWV1txd/KLTrnMVSjRoygIQ0N54puNCp8Bmeih9K1Alj
	 13nbXDbKP+QA4QP7yNT/qQkyYvpjAK/dxK/WKGKUjE2Oh86Z2KZ/Dp5rLnLi27Od50/Gb
	 XhCedESNmIKKKiniyywPbC4BV+nae65GiUqkNYHiOD0/akJqLhsLQouMRqZlVK1UhOd1T
	 dRg2056jllhZ8lwvA15SAg0DcrCuCrLyHmS0pLXSRPe4uKSlL4nW0WaA7DF2yfhdy5/3Y
	 14Yk2rGKBnxq31RInWB78c721YoO72YIarkWuOxbhivZfhTd7Tzg+RZWfaVIwUmZpGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068642;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=byx31cOdl2vSWlNqMN30Q13nNcHG2djygB8NKgWbiyQ=;
	b=kEJv/Zhx27Zf7jfGselbmYbxLRi5IGTWGfq+32VuDDThZvs/UsdDn7trun7jv0GnnwVC
	 cGghvNp8kprKXPnjIjTso8nMRHmwHS1E/jPkoR64epYzfN55Gm9/whNZIAOQ+oP5cblQY
	 U8+u3bzksku0GD45xpSASKVbDUKsqBqkFo1RymkbCnqFpeJBpQ+AGNyIMY7gHHObTkEhG
	 pVhgMPB5UNolYzrp521cHIYo4YIbBVO1q84qZWtgXQzBSw3MwbHHLyiatjiC3gSFwYP/m
	 M5H0MvOCVdKUqK8jCBbPEpJcu54G++w91kWAyGWWsPgqliKPkTX0L9J1sS0mviVQARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=UKZnm3n5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=DczQX+d4;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB56E606A320
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 19:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB56E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=UKZnm3n5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=DczQX+d4
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 08AA8EC7963
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:57:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 14:57:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796068641;
	 x=1796155041; bh=byx31cOdl2vSWlNqMN30Q13nNcHG2djygB8NKgWbiyQ=; b=
	UKZnm3n5U0z5Krt5BpimWrI7EzDhAY2EUpdh8p6AopM5nmcL8/OcVfsazuRMVV2U
	P8/gGz6dVbWrj6lFFijDX3YQ4kW7EmL3b+B15zrs68AUHt0/VgXTQdMcxQrg8Usd
	/hagHdzgKVDBgScJtBeF+FOI4kLn3+/kKXBUR7r7pJnCzUqA/tYJJWUAEpfTmyyS
	MQXaRDgEXIjmODc+Wmn8sfnq8RM1ey44NS0drZCRvlRKgPefyNPWHhe9nC7ERNEn
	gi9rJOYxJysVbgfPRpgJpJQ47hkzcv9Iz3Dn0DLc+I2bj/kiETPvI1e6YrykCru5
	OS2ed3R1uKAzGfZyWecJ0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796068641; x=
	1796155041; bh=byx31cOdl2vSWlNqMN30Q13nNcHG2djygB8NKgWbiyQ=; b=D
	czQX+d4rzKU80Hdqv8FyWpk0XG+CNlQKG8WVbZDMZUYFJndiOiLtSvlB78xot+On
	aiZ2q2YQb4EMzJx80Ys9O+80L7X8YbOpqG+7oLZUlyt71vbN5ehjizr+qjNEvIye
	vBqm3sUvDQ33iEu7Y5TbCSIS988WIB5ljBikD6THN3bQnI0niBxf3Yaj+3z5hhcC
	ey3ycnSDgnQV3AgZ4LjAywtzxOZXDv+skPcrcScvrkOyIdrbHeNGdAxau6DFO4pi
	jwfJj7llz1EW5GmRT1Ay4o+a9Y4btKDruBnzz+ShOP2diDkUCx6IxQ4pS6sMyI1X
	jxN31PokSdAkSB84QMYqA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796068641; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:et9r0efRsQ67upaDp8+mGz4Q0mWyYS0XGNP8VQ3tW4R7KqE
	5253P/ScIWV7YbrTvmrMsTPz5dvktVdqF64hR+Q1wzXgwFReFgCUSbKXFOEkoXH7
	GwrORn+/whETJKqLWuxGJ22ghf/UPeWsZRp03MsWnvU8udv2eDeMAk/9voeSd7aN
	pA9C3UMgFYbuvh6pFS0cHOyjyeEcDSt1qzOD42e7uTwdesS54FUCE1YSPBIsy5a6
	fj3dDQ+W5bWTzttiSihxMQbznm9zjZ1ptBabLrlElH6DK7yCZg1mNKqL+RUsP4WV
	KVMoFT48TSbeWSAZN3ekLzRhg1uaYmOJZOG2M6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DNdenF2kfjSptoBo+Yw6DRVej65i8byK994i+Cp2QOg=:umaJFs76b5DVnNN+RHzS0ccWDgbaQSmph3NwEeezr3A=;
X-ME-Sender: <xms:INUNa91hc-4K-m2WgCVS9IBxRYWbJy3eoe9tV7L0SMEZUEDD8DzL2g>
    <xme:INUNa68f9il7fGKlpqakjKhITeRuoyYsqK7LkBMBh7dkxknwmBNIXHUuaLiWTzR_R
    RjJoyhbQ4gKq7cYTfaMuCXvj7G1bW9TiN_V1h9Ab_nEebmPYs8GGu7t>
X-ME-Received: <xmr:INUNa2NKqZjM01JNK6Yoc_GgL5EHMcz8jT11lSsoJFT7oJzkZepxXR_Y8OZmBPTV7xjulPgidhovUJBN-GoN2pYu>
X-ME-Proxy-Cause: dmFkZTEVu+U1dQhp4Ybluwk+eANsvoD2GbV3idR2CTbPQ3g8C43i4rYY5Maq1qmp6MeHI1
    Tm/0k5aQgQo8rUCaqERQ992VBXykjnR85H2M18xuzHf4zBWuWY0rIw+bMp7elfLpajhyP0
    EXRssTat2YIkuYFqEQF3H4We3UlQAFiTLOORQIV0Mc8sy38Cl362STvtgCQSAwPyTeoMDC
    hn+o1ALgixbU25UOxQYFlUJ9v6Yz9Fays1o6hxSYBdkTlTw9RkovJDVIXp2Fz6hrm7p9CD
    qNmsq/mLy991dQyJCGTCETF9yM7uFakyO1LrgLs3kJpa/1ut151vtDSJMP0RWDozA2hbYH
    aVNaJey2TMFLOP7p9hovExHlNgqOzGMSK9kx5LbT7+tnJ/4PLtpJvhmlr8YWQs0lQhox93
    Ko1PH8w7yS7eNvUTHSxRlzy9vAKrW8rVYcl9wsmW4z42STFfOPegT+IYZpJFIs1FqzKPfE
    enqX9A7lJ12IcUYrWugr3I6msPgHVBdCqnV2IRCMqEHCLNintXu0yAxE06HO1JFf7Wspl/
    3VhOAMUivGnUwCE1eT0zbzu1Nb+KekSTZgYBH6ckGBxrsXh1t4CdPG0mLgI9YBWj+TLuLC
    5ykVA3yig4Ia49rms98KUk1w46KW+Blk9LwEtQd5GYyyiCEuRMRRL2DtAf8g
X-ME-Proxy: <xmx:INUNa2fIzgta3MlR6iFLzoNgwjWBbdZuW7wUE-HqCt_oDFnKfMKZSA>
    <xmx:INUNa9WaIRUvDotFzzehNKuwaDPekXP4YS5HAaSXUPjzPuJstJbbcw>
    <xmx:INUNa2ikwqZnu-Hpk9mcAw36iarw7Lc5i_3ZsOiKRW211qn0nS_6gQ>
    <xmx:INUNa0-4rvYxx-fFGYXzo6ltLoHYcI79w-c7hvv6MOEpF602SMEMzw>
    <xmx:INUNa1sRTptHOYUB79REJcmO2IQrkC8dwGt07eFlcMRXEBXbYnNTbDnl>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 14:57:20 -0500 (EST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 14:57:20 -0500
Message-Id: <DN8T72R9TJY4.24DJP195QETNH@fastmail.com>
Cc: <git@vger.kernel.org>, <jltobler@gmail.com>, <ps@pks.im>
Subject: Re: [PATCH v8 1/1] repo: add filtering options to "repo structure"
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: "Junio C Hamano" <gitster@pobox.com>, "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>
X-Mailer: aerc 0.21.0
References: <20261015144559.3652143-3-markchucarroll@fastmail.com>
 <20261118203519.2379494-1-markchucarroll@fastmail.com>
 <20261118203519.2379494-2-markchucarroll@fastmail.com>
 <xmqq33sx3haz.fsf@gitster.g>
In-Reply-To: <xmqq33sx3haz.fsf@gitster.g>

On Wed Nov 18, 2026 at 5:28 PM EST, Junio C Hamano wrote:
> "Mark C. Chu-Carroll" <markchucarroll@fastmail.com> writes:
>
>> The current implementation of "git repo stucture" provides summary
>> information about everything in the repository - all of the
> ...
>
>> +	argc =3D parse_options(argc, argv, prefix, options, repo_structure_usa=
ge,
>> +			     PARSE_OPT_KEEP_ARGV0 | PARSE_OPT_KEEP_UNKNOWN_OPT);
>
> Are we willing to lose "--" from the command line?  For example, to
> count only the commits that touch things under the t/ directory
> between master and grobble:

You're right - I didn't consider that.

>
>     git repo stucture master..grobble -- t/
>
> might be useful, but without PARSE_OPT_KEEP_DASHDASH, wouldn't you
> lose "--"?  If there are directories or files that happen to have
> the same name as an existing revision, the users would need to be
> able to disambiguate them with "--".
>
>>  	if (show_progress < 0)
>>  		show_progress =3D isatty(2);
>> =20
>> +	repo_init_revisions(repo, &revs, prefix);
>> +	if (argc > 1) {
>> +		argc =3D setup_revisions(argc, argv, &revs, NULL);
>> +		included_revision_args =3D true;
>
> Things like
>
>     git repo stucture --objects
>     git repo stucture --stdin
>     git repo stucture --end-of-options
>
> would still count as (argc > 1) and cause setup_revisions() to be
> called, but we still have not received any positive (or negative)
> revision to start traversing.  Should not included_revision_args be
> initialized based on revs.rev_input_given or something?

Good catch.


>> +		if (argc > 1)
>> +			return error(_("unrecognized argument: %s"), argv[1]);
>
> This leaks revs and resources held by it because release_revisions()
> has not been called on it, which may not matter all that much as we
> will exit soon.

I was assuming that the full release of everything on termination=20
took care of cleanup, but I'm happy to add it explicitly.

Thanks,

      -Mark

--=20
Mark Craig Chu-Carroll (@MarkChuCarroll at gitlab)
*** Software Tools/Math Geek - Software Engineer at Gitlab
*** Work Email: mcarroll@gitlab.com / markchucarroll@fastmail.com
*** Personal Blog: http://goodmath.org/blog / Personal email: markcc@gmail.=
com

