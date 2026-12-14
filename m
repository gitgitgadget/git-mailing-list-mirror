Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267432;
	b=4AjQqmdOzFIjVaVmFUUTpsUk8GuJXZOL0+gGudVnEOU2Y3tgifYAdyzndA+ZBHfBg13T
	 94TV/bpgXoPCloPCSsYnF0AaBNfyP3hpM3+KGGL6yMlWdMoD0sFPPbqNJsB8K9xSQfDfF
	 /3UVvgL36sbOGfZF/yAHSrJH1MkI6F7bxL3ECr/euqrYxut6ZyBq05kIdkpzf6/iBAgdG
	 sGKxPQgC6mLymo1xMw6bkOgx7qVVrXNN0Yazw2dBtsOwUXteXf8lsZp/SYh+Dms0zr1Tp
	 hyG7xrC6f2VByVkZVyqBLw3HyQ8ZXluaMljbqCzX70C8l5H+6FCR8z71cfzojg8E0aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267432;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JNv4Qt5AC8/gMxPr9oFeOYlohZDYg2n93USkYzN3OFs=;
	b=YRjTonkR1pyI+H79V/twmXj49mvG/F5pooVUg4DBBscK5QytRx74eAH3sz+psmWG1rBa
	 YPR1p0cJ57IHxrjzVrn7SzXUEi1va29Hk1gNlAoN85cBUtrgAxgG7+Buy1RXCP2u6Vz0G
	 GMxIOR42iwpkRTDZ3PoZb1X1OO8xFnwftBRIpPwNYAppDPk/CfLWJUs+nuRupfV7f4/uW
	 Chd7blYbXXd1/BnEs/SW+12hEz7nIisL3WVaf+jDwfS8SCMi/6W3A3hNSZ17sFq5oFbE3
	 wVXF42zPynOGa8gOoUn7mhZ86T7QtwoA2GJXNG9Zxu8ohT1dSG4mTSgTz90ad5QkA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yU4ldXQf;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4C7606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yU4ldXQf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797267418; x=1797526618;
	bh=JNv4Qt5AC8/gMxPr9oFeOYlohZDYg2n93USkYzN3OFs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=yU4ldXQfY/NkM2UIxhVCSxG/3M4nPo1Yo3dFAvmN6W+KjqH59TiW4QPyjo5nJGUnx
	 tZSzNDU8bYBG04KwoQHUozWvnVWXJn9mbPkxV8r84ZkHAPeHF/5XFDh8I+YEQXi5zb
	 KNxH4xu4BQ/RHJS3UGxRQ2AI4M+jumAbr8WI7ThvsRHI1nH+weeXz3ayVEMcsu6j+J
	 CKlxs1gB2h47/bKKAWGkkHHXd+/kehFl8DQNxWs6JA/FfQ3lVRWtjVEVokuRDozC/t
	 JZQ9u4IgvYVnFfRSN9nsYG1hmDzFljLjEUwgemyUkHRPaxTYkNg/khCCT8SfI4/ZA6
	 ni05O7yeuycqw==
Date: Mon, 14 Dec 2026 16:56:55 +0000
To: Junio C Hamano <gitster@pobox.com>
From: ocampeau <ocampeau@proton.me>
Cc: Patrick Steinhardt <ps@pks.im>, "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a requested report
Message-ID: <fMcYursXND66YZSQTdHL9PFotm3GA_QxvrQzUlveFvAEHMjGOxI_WwiCuDs2nbC4LBNS_NXaTL2MvQVgQ2tGhWBp7VjDD7CM1g-NxLbf6vU=@proton.me>
In-Reply-To: <xmqq33s5mjgs.fsf@gitster.g>
References: <20261207185818.55404-1-ocampeau@proton.me> <xmqq1p7rui2n.fsf@gitster.g> <Ng0pV--YdwmeShxyi2Yx3xlUhnc9vGUMO96EcQA722xOCxCpZ-44nPEWFBCXo5XUjCx1VhVI_NrT4PHwuR27GiXJPSWbsjAphaQLmjv0ohU=@proton.me> <xmqq5wx1oimu.fsf@gitster.g> <axpthk6CQF14p13H@pks.im> <xmqq33s5mjgs.fsf@gitster.g>
Feedback-ID: 137532455:user:proton
X-Pm-Message-ID: 500292fb8a8a4830e8265de6280cb709e6427140
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thursday, December 10th, 2026 at 7:03 AM, Junio C Hamano <gitster@pobox.=
com> wrote:

> Patrick Steinhardt <ps@pks.im> writes:
>=20
> > So in the end, as far as I can tell, a client that doesn't have this
> > capability does not have any way to learn whether the push was
> > successful or not.
>=20
> OK.  If they just want to do fire-and-forget push, that is their choice.
> We can argue that the design that allows such a choice in the first
> place may be a stupid one ;-).  But it still is a choice the client
> made.
>=20

Would adding a new flag when invoking Git on the server side or an
environment variable be acceptable? That new flag or environment=20
variable, when set, would require Git to run the receive-report hook=20
even if the user disabled the report-status capability.=20

I'm circling back to this comment earlier:

From the reply on "2026-12-09  5:41 UTC":

> A separate and new hook would not negatively affect folks who want to
> push with '--quiet' because they want to skip the overhead of invoking
> the receive-report hook and having to wait for its completion.

The `receive-report` hook is the only hook that runs after the ref update i=
s=20
complete but before the client is told the result. When the default Git cli=
ent=20
is used or when a user wants a report, it is the natural place for a server=
=20
to finalize a push. Adding a new hook might duplicate the functionality.

However, while this hook might not be necessary for all Git servers, it is
for some. Hence, adding a flag or environment variable to tell Git if the=
=20
hook should run or not regardless of the `report-status` capability would=
=20
keep the default behaviour intact, while enabling Git servers that depends=
=20
on this hook to still allow it to run when needed.

Unless we want to address the fire-and-forget design first. But I feel
this might be a concern for another patch series.


