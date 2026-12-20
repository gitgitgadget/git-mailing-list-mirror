Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750174;
	b=qKmTjsLQbTHvivc8ccdJxWtqPIqTHnJcEV8Uy3zNqPy0i23SgBuyfQNa7vi31ELjUPnO
	 I1/cFXmll223VDONZfqPXfSNwJXRctJq/ETYVGvPcG2JjsHHH/D3XYFy7bm4mnRVzcghv
	 1mja6cA31rCgR+v7PucW7ut8YPIMUN+9KVnMassvP4+95i7Ln8AwIFb6cbFpmJdM6s9X+
	 OZkTKmTyxnRcGZk/1rYriMjbnWZzk0a1j2p7kJ24qzb9LT+x2YvIWoKmjTaYz1NgShPbM
	 o3LUe2VQXTS2KoMGMcw2Oaj6csx/cRHMuugKWHxxRxSHzvygEJDycuW81Ltcrden4vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750174;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=c7P1QWPq3lnLKQPgvcDObVtPF/4dI97C2oKmsAgz6oY=;
	b=gRpI49AwNqf8vRnDNJTCQLm/Zx29MbOyMfxdsZny2Mcl1F0m++5NXyQ7WZza+8sLQU+c
	 3lNQBnJdf9OwBM8urnjq3ZRrU6rV9VRdVkrX9c9maOaYFB86TJi7uCKKy5TRkda1HO26R
	 TymGgTGiE2hj3Vw2m+1Hf1N3P3DUUXH/7XpCKZ02MSxoM0az31U54fdSqo/vNGLnC/bDQ
	 HfzBMEkTx1MszIOFNSfwlnIqLb6UnkYGiYRThY3ewqzMwuZc4oQHTScmttJwuD/zwb43p
	 Tb4sL4jUNbLE3VJKGw5Sw5x7EfC1sWlK6EjwJn2hqcgTJieHLPyW8uGIYxIhAo+EE3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="hhIMMA/a";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lrOeI8Rz;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA9E606A6BA
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 07:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA9E606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hhIMMA/a;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lrOeI8Rz
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C962614001FC
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 02:02:52 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Sun, 20 Dec 2026 02:02:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797750172; x=1797836572; bh=c7P1QWPq3l
	nLKQPgvcDObVtPF/4dI97C2oKmsAgz6oY=; b=hhIMMA/afhzLvHvSBUCU+5ngOD
	oou0cju7TJJZU2nSjojbUx9zPwS2wQTQESI+S4JhT3tuuI7yE5GEEm1A1jquEren
	enQshFjfH7R4kpAZGqlkshTi3QiC4iWK78FJRkdqRuREjzaB0m7v8NszQ/QlmiRw
	lxFAUuynSI4VwngPXsrE5g16th26X60QMmAopm4+gnR8j1C2nxZ8erF9Mx0SlxmZ
	M3AkJ6jbRmnTiYuwhfiRvxIBmZG8E+xZ8abNV3iApIvF5knP6xZa/5o0eoutQpLb
	k8apyPkHLc+e4lz+SqZzaVS5aywclpip/i9yPZxVRbclmSHVO0+/c90BTrOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797750172; x=1797836572; bh=c7P1QWPq3lnLKQPgvcDObVtPF/4dI97C2oK
	msAgz6oY=; b=lrOeI8RzpwmgQOEWnhiYa19r/hInyUO33NShBS3+jWgJf8Mr653
	giCFv6lffALotIPzUgOMaLaWSAAl5bz4ADXBbrFccBl+82PGVS4vZ3PI+wHvzjEU
	rTDEbC64tWh2jslTHoemgtY2ZW0CmB1y6J8CyUgSUg0f4tl5xmZW1f7N4UCRjifH
	W/7du1DP9N0XCgh3LdqfgKp2dECYCQjJLiy6ElGL0+KNaf4JOdMDInLJpTVi/Wvu
	AoIfUpSoqnQQpe/E4BDQcHtXT5hBSnU4cehWRBYgr6GAo1y2p2FVYfAjt/8i5YnJ
	lNEx1101tJkITsikceU1IEas9EWTEGQK4mg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797750172; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UUFYvmM7oP7lpw5i6EziqjLBQE+J+SBcCsIzsu4SgTn7L4T
	OdgjHNPC+qI2tE3e6zLakojnGeNS3quwB9HO4veEA5QXWAoGITJGKrJLyh9a61BW
	X5+IOF14N7C8zRft6NkAOLzmtrTXKhHfbNO7ZxQQzCldiz57j2ICx178bh9Iw8ax
	0B+Gi3TgkmFkW1O74f+zKJ59AUvEp9L2d5MmM0cL4auLWMxluVtBQ8zp7hyf60zb
	s7dtqAnbTnEnti0N8uAOZWir7K0NXVt8dzLDsRTnRMoxKv8crKpbAIl5OrsbTQtY
	O1N4P/3yw+PvSA9X1++pOMf1OBCgXQ2CkOeQ+AQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:60ItrCM9pqoXXCC9LxjqeZVeZk7MneFIAFZOLPo6I9E=:UAOdTWrufq9rkQNYnjb+M0qshOCRKAxDrYofYZZymyQ=;
X-ME-Sender: <xms:m30na7Esatq9FxBet2sd3grKvM_DUeOphVyZjpij_xMm5p3HjzIhDA>
    <xme:m30na-cRt69SRSqt-Kjr_OUNOp8VTuRM3c7N-d_eFYpCLSjOaq2kPkQQq6SilZLi3
    V8NCSyun7ys20WEBt6bvf13UlMOULoNCLsyjPubyCuiOEcBNg6arA>
X-ME-Received: <xmr:m30nayvRt8jmLDqXlMRNZe8idFDqtlMlFtD2CF4uW-GWWYKDc2d-FvR7Tgn93NOLJ1U7egzIsXsqnaPb7Tau4IQ2crX79MyYkQ>
X-ME-Proxy-Cause: dmFkZTFaVPfDI6FlQx40ruAMg7M0VVCteOV/uvXFSYoZ+ZnIjodKPRRHOaL3epR641ayXW
    uf4f/sAOW7PRLj2sVAclRkodsukoNmaMxH6Ap51H0IKpyWS9f4Tvs6CyiEbMcmg1dfrbbG
    GD5DnkTxSYw1afKDd+H5ZjT7nDQuVmmbqhpfH7wPPMMNsHvg+0v+1QwaH1XBt6NqFU7x74
    w14GuP/H7z7xIt//D3xAohkgEo81wn+TTc+F0+6bsJvWej+lfAwbviW4U8K8zTqUkqMqjo
    TomZowq7e6ic3rlms2bJzB1lYkeOe6rDRt5Mn0fjczDN+CdnW5oOPRfRHOPrhnTUcercYW
    pDXBPCQWQ+Kd7jlB72UX3azcD1zllOrwjmgRWwGI8BmSbhZSb7IM4S4am4h8S2q2xrXosE
    MxU741F8SEP2jEv6j3hWA0Q2U53QFA8mnie7rB8C6SYViKWzejT2HFHu2BfkIzvx6wplqV
    np5fStxohJTrx0lvjsQRNp71B/S0KZGecvI9qxh3P92ufwA9z3R/B12Gl4N4kvsGaGvjgF
    zFLKqzEFt+SW7ifCOtTko8ezF0CugnzpGwU0tq7jrdQyIVD6hQVeSKCFIq5Fr1VHIhUFWA
    r5wOtUt4dChnQjghBuw8HZl9jJ3jvzCt4KUzVWprUxcTq0vJZadxNFRZ4pKg
X-ME-Proxy: <xmx:m30na8dO-v8ZlcrovTv5MIr9gE-R2HKfWoK-0a2tnf-o45DWq4aVTQ>
    <xmx:m30na-obOy0dIOeUQqSsD99HQM690hIh1oLwXbJRKIMiQqTtdeeDvA>
    <xmx:m30nay9itdmcNyOVoLSYz4k6vYubPyUWFGgJIOVonIrrVws0s5VM9A>
    <xmx:m30na_5e_QOXH6P8ZLzgRrIBDtyXEFEh40yFrbs8BPPetr-wzD0J8w>
    <xmx:nH0na415eubBiZ3IJjRFQTDzU8X0yQObmH7ZhJc_zmaWX5mWlum9MAi3>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 02:02:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Jiang Xin <worldhello.net@gmail.com>
Cc: =?utf-8?Q?Aindri=C3=BA?= Mac Giolla Eoin <aindriu80@gmail.com>,
  Alexander Shopov
 <ash@kambanaria.org>,  Arkadii Yakovets <ark@cho.red>,  Bagas Sanjaya
 <bagasdotme@gmail.com>,  Coline Vitto <mnccrew@hotmail.com>,  Daniel
 Pereira <danielmaraboo@gmail.com>,  Dimitriy Ryazantcev <DJm00n@mail.ru>,
  Emir SARI <bitigchi@me.com>,  Emir SARI <emir_sari@icloud.com>,  Igor
 Giamoniano <igorgphotoarte@gmail.com>,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>,  Jordi Mas <jmas@softcatala.org>,  Mikel Forcada
 <mikel.forcada@gmail.com>,  Peter Krefting <peter@softwolves.pp.se>,  Ralf
 Thielow <ralf.thielow@gmail.com>,  =?utf-8?Q?St=C3=A9fan?= Driaan Turvey
 <stefanturvey1912@gmail.com>,  =?utf-8?B?VsWpIFRp4bq/biBIxrBuZw==?=
 <newcomerminecraft@gmail.com>,
  Yi-Jyun Pan <pan93412@gmail.com>,  =?utf-8?B?5L6d5LqR?=
 <lilydjwg@gmail.com>,  Git List
 <git@vger.kernel.org>
Subject: Re: [GIT PULL] l10n updates for Git 2.98.0
In-Reply-To: <20261220041749.161693-1-worldhello.net@gmail.com> (Jiang Xin's
	message of "Sun, 20 Dec 2026 12:17:41 +0800")
References: <20261220041749.161693-1-worldhello.net@gmail.com>
Date: Sun, 20 Dec 2026 16:02:49 +0900
Message-ID: <xmqqh5g8zb6u.fsf@gitster.g>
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

Jiang Xin <worldhello.net@gmail.com> writes:

> Hi Junio,
>
> Please pull the following l10n updates for Git 2.98.0.
>
> This round adds a Japanese translation (ja) and updates the translations
> for Bulgarian, Catalan, French, Irish, Indonesian, Brazilian Portuguese,
> Swedish, Turkish, Ukrainian, Simplified Chinese, and Traditional Chinese.
> It also clarifies how to limit the gettext clean filter to specific
> paths, speeds up l10n CI setup, and lets maintainers rerun checks by
> applying the l10n-retest label. CI now reports both passing and failing
> checks in pull request comments.
>
> The following changes since commit 2b8f67cf026274450a444a363100d33b45040298:
>
>   Git 2.98-rc2 (2026-12-13 23:19:48 -0800)
>
> are available in the Git repository at:
>
>   git@github.com:git-l10n/git-po.git tags/l10n-2.98.0-v1
>
> for you to fetch changes up to dd0d5a7e10d2bf70e47f972d2bbb5d577effbb7f:
>
>   Merge branch 'ca-20261215_2' of github.com:Softcatala/git-po (2026-12-20 11:54:06 +0800)

Thanks for supplying the release material one day ahead of time ;-)
Which helps me greatly to plan for the release work.

