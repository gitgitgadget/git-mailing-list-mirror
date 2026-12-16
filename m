Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458561;
	b=jc9ihHwRiwBUls7+t49nT/eAR37pCUSCy19cFT7750/mKGVTt8YcIbYoN0+JKCcLBSL6
	 a8Y83PNlKsktgI7Ed8eo98+lQfQESl27zt95Nwx4gIFGHylqcU5cbsiA4dO78ghknDwTJ
	 n3atskiv2kXi7A6UnUz60s7B+2KWFl3HEFqRZ1/2OYYcCYuZTBdh3O7eznSwrCvhx7ycj
	 S6Yy8BKr4ji4MegiVN+ZrLcTEriXAgL3xvsDNXHaAKCCu7qvaQaVfCMCfrb9FWWAuUFIk
	 1izX8xRCDaA66f1J4N/XdHHPHKtndlXVlKX984CWiPFEJTRx8VODQAM27i5zoLA7Vgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458561;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=nWXGQ3nc8veHrKcvpGCpMZ5+4UJq+aPiNK6/ReatlGM=;
	b=kv9m9uZ0arYlZgYJ7aF+BreQFTH/Hsu37WPSTw+nVIIoq2LGKZjNp1FcnrNnM3DjF2vu
	 fDa77D/0Lxl49EkZOIbyriE1i1+m1QCQ4KZlFYFozCSdx45Ped1aJiOuF8VOyvP6cYiN6
	 fv+rAhZqsIFDfxeNX3Gb+Pk1ljVJTPLsdya2RCXLV3hTQVExhPrIIUDXW6kvwnDtwmjjf
	 1jujoXszQGROz6aQo3sav4VSkgeYJb+U1B+6Z3XvOoBdpO9rT0yiuzuYYjjMV2A5NY2iC
	 v6bMjWeMn54unqJE0Jnb778q1FvWsysqPmu/RqASLISNbsLJXu8m4Rd4AMQADrq+a4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G5Sud2aJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=13t4UJUS;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87DD606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G5Sud2aJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=13t4UJUS
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B82F17A00BF
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 17:02:39 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 17:02:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797458559; x=1797544959; bh=nWXGQ3nc8v
	eHrKcvpGCpMZ5+4UJq+aPiNK6/ReatlGM=; b=G5Sud2aJlP1XfMCseDtSiz4AjY
	UdX9ZHemNyT3PfvjFnvQf+xYYluJTOY6jZvFxL5RMiLvuIzmwlQCKcx8pn/EGrgD
	0Gjrk+o3gUGzBqk0i/LQaE4cW2DimnIGckKv8Npn0WPlwjgH95e307q5Tc+QkkOJ
	x0z05RSGY43N9RyeGuCfbgYqfNZcs12s/9zV+RlquAOuozM6cuPpYLddALj7uUmW
	CdEOfgbFO8Rm22f4amAeSlLPhJXkW8HPE1SkkntVzNOQXe8tnh7QhaJZ5WBsZP/p
	P+Wg2DNFRrLf8oIUZiIPhTP78xZBLef5NwmfBti4o+MUIL770MRZRUluo3EQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797458559; x=1797544959; bh=nWXGQ3nc8veHrKcvpGCpMZ5+4UJq+aPiNK6
	/ReatlGM=; b=13t4UJUSif/yGmJliHZnco2IIiWFLN+FZRsLV9nvaVrnio1bKn2
	aE/gsbHm9nstxa/5hy+e+u7+OnNNP9rf5qRUDlggGARxSv1FY36kQnQW7Q7ZI6+z
	gECWX4epXD/G4YbrtfLZzYG0tAl8ei04pRRlbVE0yV00i0xmdNzZ6NBwPMD1MwIb
	kNBbzXH1eS+kZmJI0X8vLwHHCPCkWx+cggYWp1xGebWBKqisO89jS2PuGGhVh1oJ
	isTKg7QvN/rrurpO7ano8UGDx+2ggNUjnOugShx8VHO92AcJZpwX6EUhXQ/ZDsVR
	mAbMYbOYFc1jtOlSXW2iooh1U0HpC4jKQsA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797458559; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:svgrdEJbVA6hw5yFxOG5+hkjvwW2TgEIZa6siEn/P88BlU8
	Abg/jqfdZBTrRyqH/ilDo1hxHbNYGFoZLg+G9iXGvtbwwXonviIjbVi3shynY4hJ
	O5B37/6LJ3zmJhwvrB9b/oyS7iWnyrAeWBFP8eLRTP4+oCALiVr8TuqkoV5SRhbv
	ZfuBzKVg0Evbvrd82MuDpE7DNyPgZWB9rgqyyS3+qvY/xKvvrBN/JRRkB6YzzwIV
	InlvkUsrTIz2WzzMxfjbr6Ihq0GOzJYpJc9w1qBY8pkrDaZKcPPGbRQIEKCeRcJ3
	agRewJeFlhI0og+ZQbykierHU3X/gXiu83LELvg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:BaRULA9fMUTFa8lBr1zzkNixvEuaSTG7xED9QUwZCjY=:kqoebTzN37WH1nH2CQ44AQuNOLXlVKrtbSmrcpns2Ys=;
X-ME-Sender: <xms:fgoja1UU57TP32EOuu5U2eeOEyi6zIO1WjvhRGbYWaQUyKOI_AH3Jw>
    <xme:fgoja30K0hUKVlq6hI9-IndGkLfkFRgrPr00oPo9Ey3SjcdgpvqGP-jCie25VDJAN
    l9ogqXcgjN7FCJ9xSXp_q7-d8qlXGBIrRhj7WmeUXsvY3kgHN0fHEc>
X-ME-Received: <xmr:fgojazqhWvyjdh9cuEOxaSdoV1fhuEW3g58VhQfoIPaj03fL0KjABNCb2HUuHzf5_YzpUFeM5wTn6w4tI0orMr6p3Czo_khPVA>
X-ME-Proxy-Cause: dmFkZTGZbFEuIK0ZR+VZwSKs3x2AsrJWeH/hPWJ0QpzM2iaGoFumcCvWqGdehdlK1LL/nm
    0oJfzK/gLtomf5r4+R1iL/4/loWTxxfc0/HGdA0EJTqAGCNaEq3z306N72mfd1TAxLWnun
    XhU0aSm1td18EML/T35pqHza+LW0Qz+n1qCpQI3hXQz1Yiw09htrKzLIiBIycpFcQvwDQ7
    /ddVXoZfDWKK7hEJowHofRjA/+fkxF0FhrdcHOxG+kXyY+RkWi31dGGA9kYk0KokzTGMvH
    MMwtrOpwY5NnBcRHLi9Aydr/ReF9CC4ER51xPi2bg9D713YmxGn+Hza7UF/2sVc5tKdHkr
    zvKqI3Sg+xxAWEn8KYAFOn/DG5+4gSYvOk+9MdawhuS7gywkp3WBYrc1Ea+hg8D5xIMltM
    8NRtzZfWcSGPimkAshc1rOCqFShQFcBO9R4HCY+k7/YOIJ2zz53A+xHytvUWUuOppvfVaW
    NmrrgFENr0vOp/XLhnd1t1h3aa7kDUfo2zFbCsmN/naij7CC4RD7n4mowsx6/zN6l2Jydc
    1FOyqWLsvhlb22Cegly4h1Kl6R5CuOKkz3vFw/XKNMzkyaze9G4IoAstidnhHULX9nnmVS
    /dVQuJfXRLTLKJX3QIvrXxlj5XYxG7ivBpU7r8NXpIMZhqQe5MJb1dhYc7tA
X-ME-Proxy: <xmx:fgoja-UvmFuxxoL2Oq3yDdFtbIubjutHCVaBAMNGBw3dMKWHChPJDw>
    <xmx:fgoja-b2pL9-ACXM6TEcC0ngAXTSC2fCGY0JASepKYJo0Z9R6tAzdw>
    <xmx:fgoja7cjZTH-22R96Eein4asTO5RjCOWTe6m9oMr6M7z0rr1YeDi7A>
    <xmx:fgoja436tPgpLsjqKvNJcY0y_b1nVUdqV0NCRV2fXM8goALE5qZKPw>
    <xmx:fwoja2tk0cPSX4Y04sLhlNF4uhpLXKmhw2KM_3X4fQEbyb17offmHX5g>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 17:02:38 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Dominik Maier <dmnk@google.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Grant Moyer
 <dev@grantmoyer.com>,  Michele Locati <michele@locati.it>,
  dmnk+artist@google.com
Subject: Re: [PATCH v3] filter-branch: check hex oids in state-branch map
In-Reply-To: <20261216135211.24676-1-dmnk@google.com> (Dominik Maier's message
	of "Wed, 16 Dec 2026 14:52:11 +0100")
References: <20261119192316.2688525-1-dmnk@google.com>
	<20261216135211.24676-1-dmnk@google.com>
Date: Thu, 17 Dec 2026 07:02:37 +0900
Message-ID: <xmqqh5gcyjcy.fsf@gitster.g>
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

Dominik Maier <dmnk@google.com> writes:

> Loading a state branch in git-filter-branch writes commit-map files
> using unvalidated names from filter.map, allowing entries with slashes
> or ".." to write outside the temporary map directory.
>
> When --state-branch restores filter.map, each "from:to" line is split
> and written directly to "../map/$from_commit" without checking either
> side.
>
> Read entries with "IFS= read -r" and require the source ID to be
> non-empty lowercase hex. Restrict the target field to lowercase hex
> digits and spaces, since it may be empty for pruned commits or list
> multiple space-separated commits expected by $(map "$parent").
>
> Signed-off-by: Dominik Maier <dmnk@google.com>
> ---
> Changes in v3:
> - Keep echo instead of switching to printf (Patrick Steinhardt).
> - Drop spaces around | and add blank lines around case blocks (Patrick
>   Steinhardt).

I do not mind any of the above either way.

I suspect that the "rather uncustomary" case arms are probably my fault
and I regret writing them without spaces around alternative vertical
bars in the first place, but it is not urgent enough to require going
back to fix them all.  So, again in short, the way the previous round
was written was fine, and the way this round updates it is also fine.

> - Rebase onto master (2b8f67cf02) and cover non-hex target entries in
>   t7003.

Extended coverage of tests is very much appreciated.  I assume the
rebase was due to new conflicts with the updated codebase?  Which
updates?

Let's mark the topic as ready for 'next'.

Thanks, all, for writing and reviewing.
