Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899044;
	b=ecRGvRlrLBxX98VDO6sBo4pWI8AQ15KwXQNyEiTdCDtRrEyudn5GW+90Q0K1V+w7AQVm
	 apdXlZmHlgNeHR4Ib4OCt/ERotSvjG5O/Vj1+nnsqef/J1hGdQScU0qJjDAfM6gcdmTHj
	 puxQxd3IjmPNc0ATimoG6YeFXFEjuMBp7mgWMQg+0Bk3+8pBGpo+hnDq1amNTjvYe0+3F
	 B2tVUi8FpvVOeZL6KjSg+H0yQBJNjbcIQypIHHufdwIR/6F9H29tq8XSYCmWkFerMCtd+
	 fhvWvFy+HK+LmHqxOqvA6JE0JTbuJZuFMiKv8H0d3jEoaA9TiCXIlbpenyK8rBTeLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899044;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=3XVM8rvahDjuudubuQSPF1dSCA9Jgu/JKzcX/OfLFwY=;
	b=iztqfIFkQLLJCVMiWfLQSZm4wOHMxhpbykgjze5cZWGD/+4Lz5dYk11qfMvHiv0MIhY+
	 m6T35Diwwr2hKzqIwf/G2mc4S3XrQnPtgNvHSZ4lagA988qGNfJa5Qw+s2DXGriIpFTUY
	 anOkPlZVuqY34MLB/WWzL9l8E3A447OGs5xj2qfTMvmZdpaaL+/shndzRiW5+Bl0jvIc3
	 q4+12WKA+YhoaLmhM9XRxDOtHuia3uJG1OL/0/Nu27kqCyprtJ2KdEU1M72rxAM8z0uWV
	 5soBe3N6/drIbNq7HBQSw5D7r4KXNvVDD0FoT8cOxEtJcYESSmh/QOBX41Sf1Q9twyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Wb7xU7ls;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Ckxro/Qg";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E299606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 00:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E299606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Wb7xU7ls;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ckxro/Qg
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 68A3D7A01A5
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 19:24:03 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 19:24:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797899043; x=1797985443; bh=3XVM8rvahD
	juudubuQSPF1dSCA9Jgu/JKzcX/OfLFwY=; b=Wb7xU7lsvqxaguzXdO2/T9zGCs
	6H2TAsvRH/73AxCcYUDlD7de6xNm+J3GRD/YR5um0isSsJD5o+uP+N381HhYO8ji
	k+g7bkTw8C9jptsPtHt0SE4gX+ktuIkaQDlD4IN4LnCviLWw/cxIlGohKuhlaFnw
	2zTd7NhGDUrqGHksrQKUrpxBvK2+ASpHGdbP77TSdyTcypW3YhfkgUdm1aPpLvJi
	ut7G+H/HHMq/ZWOzZmO3GDiHqhy+HT7DtkumQulubTgDoKGTNb1eiFXK0JOHCm8A
	hcMzb2J5yrwXxQ/qZA43dLAcez+CBGajMnHJGsdZRE4kts7MSkIR8O8M/yVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797899043; x=1797985443; bh=3XVM8rvahDjuudubuQSPF1dSCA9Jgu/JKzc
	X/OfLFwY=; b=Ckxro/QgajsWz8OG56Tan6mm7Flabf6v3yznf18lnXBtCyiLtEm
	g4bDk+KQFcPtJdy2nibdcb943Wp5+5McL5SBqulwpmX83HbWeuNlqJFPl9wW4VLD
	kJrEwBC/HD/p7Gx6GsvPnWJavbSsZemcLjv3KwT4quGqeiXEC2pa7WM8Dj9hwLMu
	gIxQ3plfBIF7WmVW7P3tbcw5gdrqiH///N7Yh1C74RN/NzckVC6W4u4YQdTJzMkF
	ZN9B+bzVxo23f1FazrACvZ8Mc4ppHAN8pqqRogI4agbZQ/Fr4YnV/hnvLsmEwxY5
	FIMqkTivuZo3leDw5GAVWz4uSqWPgWDKL1w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797899043; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mxfiyXnvgT/lh2DnooT+WxD1sOMMIpjkM0yO2QWZ3Ti2R4J
	pA/4BkuWVjSXnmtc+YT5dCFkGg89yq+Dqwn+9SWlpM6G1kcsEZtaRSNQRvg6cVny
	MlwPQ6+JgP09TVXCBXeGvsbQRMg1A+a5DiQx9LZoszmkzL4x3yUCuz8suuiwGvym
	rojTQZabBbiuzxB82A8WwrbwnQjm8+iLsFwtzo7E8tSGRisUV7BpU2/cojPfvFEF
	RtpO/yfA1whLPN5vWRKobmoj2qFBsUefuUQctTUkIEuuQAHcrP960q1W0WOR+aLJ
	lfBrwH8ea1DcjqczLKN63+FcBibjaACJ5jdotbw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:uZuvFFgZWu++/o2c0kngIesHNyZ/UmZubE96aNnH5o0=:/4HagrZN3mQZpStOK2YZb9brNizwRDRSiAuJ/YRQILQ=;
X-ME-Sender: <xms:IsMpa7KeJyn4HlBaKQKYajwOJlt4nFdRH8fv6jdNPx3OnSUPv-eW-Q>
    <xme:IsMpa2Bkt-FBCPpaYszgI79u6HcGk3GRgguHvGcYFU27T6xqrRUT2Mu28skoZKSm2
    WdljoIIc71vXQgE92qzx-xtKwOrDu1ZMK_yOtP0WCMqh4QqM35xMx0>
X-ME-Received: <xmr:IsMpa8CP1koO4o-YgpIJL9cto8XgGY47AKvvNGKwjqZ5ib4vmiMtKGjfYffVf6hg-psJM3izgbLoOrQqhLZeDbUlbVV17YDl6A>
X-ME-Proxy-Cause: dmFkZTEuN8DY7DQlKIO8TJJZDbCxJ1PTdMpYtLXIqXZotEdjQTbzBuDC3/JqNbbHlAvrZe
    M60TCPtGszumLdlXqDg6JhLVtpXRT2W1HTQ6q/N/PJWwAubB59GR1gibhuKPNmgcAVGVmE
    qyu1HHzL97q5h2dYsPKC0xDH93TmE9OLSzEQu+l6R61bHThGzzjAFsc3lNMt+NuSqiTBd3
    yUp2D3a76c/0QpLVz6vNFo8wPCWd/rxQcs2ZGBnGlSxYEIFJc3hACeLCrZF0CzZaT7DZyJ
    e/uOktd4hY+GyIw8WwQxo13EgTmn8s7MW9vvVsGRGSKgK4A2ud6n6U2LT/862C7bRGahDX
    QA+TdSb3q1X9nSCvfeYvcNrZCy3/VmKWsTqouPvlhjWB4hlPRXV3ssFYRhTfZCEkPFOBCV
    y0AiolZRV1l+LReY5jsyxoQPw/eGHC7QBAi3kxKnvRs+ATZ/1WS1otMq0uWqmml2Ha+gwK
    5UiU0PD5y10mQD4E4CObg8cVjxcZ3LbeqybGhdlaulGyxLrRPY5rDGhPQxcemcTlDPTend
    8tBFK39w30rDhwFf913+4LfpDvYh6EEgeqyUKRhvLXx6dn1r5c+Cj/EvsrLaFHYYmcaL8m
    huEZ/om6WpCT0yo5i+nY0DuNQWZ9+npbti9kI/vsAK8nG99oDXk7xdaP8z5w
X-ME-Proxy: <xmx:IsMpawDfIi2yYXP7-SK28PnunAWBcMgg5DZXrFqwlggnJTNMAkHGug>
    <xmx:IsMpa_qvSFW72iXQJuBno5JAhfjONXpOKZ2CtsWoq14CB4Ns9Zj0Gw>
    <xmx:IsMpaynjgaieTGmdPUhR6DhgF3XHGnHG8yyRhchRyHFX7YuALE9mbg>
    <xmx:IsMpa3zWab9R0BPRtevGe3LxSPAFljq7SR7ZSE7nUVBnURgFXjgo2g>
    <xmx:I8Mpa4UQifKMjfx4cFw7EeiWOH5KQgo4OfOlQ5EYt26utdq2T2OU_e56>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 19:24:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason
 <avarab@gmail.com>,  Claus
 Schneider <claus.schneider@eficode.com>
Subject: Re: [PATCH] t/lib-submodule-update.sh: use test_path_is_file
 instead of test -f
In-Reply-To: <20261221180051.125706-1-divyanshuchandra9027@gmail.com>
	(Divyanshu Chandra's message of "Mon, 21 Dec 2026 23:30:51 +0530")
References: <20261221180051.125706-1-divyanshuchandra9027@gmail.com>
Date: Tue, 22 Dec 2026 09:24:00 +0900
Message-ID: <xmqqwlp25fj3.fsf@gitster.g>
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

Divyanshu Chandra <divyanshuchandra9027@gmail.com> writes:

> Raw "test -f" assertions fail silently, making it harder to diagnose
> failures in submodule update tests. Replace the three standalone
> "test -f" assertions with "test_path_is_file" so that a missing file
> is reported clearly.
>
> Leave the two "test -f" checks inside "if" conditionals unchanged, as
> "test_path_is_file" is noisy when negated or used in normal branching.

Even if it were not noisy, it is simply *wrong* to use it.  For example, 

        test_git_directory_exists () {
                test -e ".git/modules/$1" &&
                if test -f sub1/.git
                then
                        ...
                fi
        }

should not be rewritten, simply because it very much _expects_ to be
called in a situation where the thing may or may not exist and it is
prepared to react to either case.

Similarly, we see in test_submodule_content()

	test -d "$submodule"/ &&
	if ! test -f "$submodule"/.git && ! test -d "$submodule"/.git
	then
		echo "Submodule $submodule is not populated"
		return 1
	fi &&

and these would give us a more targeted error message than ".git is not
a file" or ".git is not a directory", so it is the right thing to do to
leave them alone.

There are two "! test -e sub1 &&" in a block just above the part of the
code you changed.  E.g.,

	# Removing a submodule removes its work tree ...
	test_expect_success "$command: removed submodule removes submodules working tree" '
		prolog &&
		reset_work_tree_to_interested add_sub1 &&
		(
			cd submodule_update &&
			git branch -t remove_sub1 origin/remove_sub1 &&
			$command remove_sub1 &&
			test_superproject_content origin/remove_sub1 &&
			! test -e sub1 &&
			test_must_fail git config -f .git/modules/sub1/config core.worktree
		)
	'

They can safely become test_path_is_missing().
