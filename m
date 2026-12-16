Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384480;
	b=ooJmrwLZHfl3DzEUI+/u6nm3X8DGoyi1RZTDPN3lSiLBBQ3rNwvpHG9MloL4pn+Jsqn6
	 Z8PuGJsWcVpYPMF0F6JRgLi9L795TtrMlabfaHex/ZZ0ZmXg0i0/zouI7EKIrqSK+TMqU
	 RgGlyKsrXG2AxJZn7aGTjf1LLrWoEQ90ton8GnQ2qPLeVvOVtNqjKe8Zdfpt2C1uw7JpM
	 kXmE0LC307/wvJ1lQ8/s5b1GsAjgXv+y4ugeOjcUEEdMqjrJiD/TVFE2NAW7V1IrLk3wr
	 Bq65HizgzZwtyo30dURRe6wqaEyIBPlWXow6uWK6pIeA2OKP1BG8oyNbPzH5QybtpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384480;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=oViu+TaGHsxmB0OtzzMrRGH3llAuCqYqkYsnxTV3+No=;
	b=AJEZrDiuIKR20PRlDHyyz9Xk2A+1FSDhV6pwZmWlyEGVThcul6ZB85oo0r07TGB+py9d
	 GTzhrrAYN9XyBh77GII1hFC5ayCJkXf4ejZJUJyk5su7Low2Uemr6ynFv/R34VwVZXuSM
	 eyKS3599LjTgLhb0OsvAxeIhngdCyfYlOCVym6hkkVYZgyBtwSlvc31YjTnoWvknI9Aeg
	 iQocX1qgZAhc3aoLdZyZnDPf7DkUuu7Peohsb18fGeEXEgOseCHFjgL0t0r9hHuZA9ndj
	 Qm7IHgPwDmQCe/+ZNahEHNFtmCFPqDkAZRw84dSN1i8hkRtkCmvAPTvHsl+JdMsw5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ac8egeOO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UUmvgzMs;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D058E606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 01:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D058E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ac8egeOO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UUmvgzMs
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1DDFF14001E2
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 20:27:59 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Tue, 15 Dec 2026 20:27:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797384479; x=1797470879; bh=oViu+TaGHs
	xmB0OtzzMrRGH3llAuCqYqkYsnxTV3+No=; b=ac8egeOOuUHITugm/nXZmiUTqu
	VoA4u0BsOBcR3Oxiy6Z/gPklDPYczfHzV1hfzJMWFW2L0IHSMYAZRM2uRbABv6Te
	e9s1MVEhbS9F9TkoiMzv4h7BMB2M8MD2d3ily9s10qq7H6u74QTcimED4TLm99Qa
	ZgHYH9hQ9WYIa3F0Fv4bthb4nxaB/xjfccjgPdghzgru1JZdK4JabTMy8S62iF8j
	jYxLzMgy7hrry2aIT5T9z2lqyQARxF3BreR3r3xFgRc/QdJaIJYCIqRKp1dZ0qPw
	sZd4x8+xPv/rttBE1f56S8yL5XHDSoDcy6/Ce9Ft81xt5GBJvUmeDVPzjyQw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797384479; x=1797470879; bh=oViu+TaGHsxmB0OtzzMrRGH3llAuCqYqkYs
	nxTV3+No=; b=UUmvgzMslBHDg0mmhd0meVbNW/BaBwQmwbRlddga0s1DMkePQsU
	dADtBAolJELggFWA+I7alvUIwH6D9/7liupno0C4QJVv3EMLKJllmjdJ/awRruQP
	COyy41nUWLFrLrlVfhK4pSGLeHzXRDJBXBNXfeZryRZW969Uv7c9CVqjSotGjAMZ
	4udk/6yE4AYTw+l1xbrJ2QeZRN09vvPbtDx9u4eIfY3HWMqVlkxYlzpzo/Fa9gY6
	Trxz8mnkLu1W+3JCAW1vAuQ0NAfKzIdJpyyjhq7mvrJtzKCbVE5wQlqUOeHmsQo4
	D1EkrnSTgySjtVD/kBH2rgIRLjdPM81qGRg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797384479; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DQ04bPJaQMHya1fCQ1NGUYWE8stCduEpNXe7BrGLfGy8e5N
	yABw7PjgCl2WHGypKcT7JDlR6zmMntikXJkWSGd1hxqAgGGC8zasWR1fJGCuldK1
	e3QoDQ6SB0ymI0j73bOtRhF8Cr00UG56LwRuec7bTM2P+ulUy3sidxMlMkEuPIuj
	9Rzw7YDGEG7+QsamNxYiMAPbAwVB4DB2saA+Tj1VXkm/lydHnZB4L56GMsHJv5yS
	mU0anFX8b62bLOGzqrIIoQZ1AGZHL2mhBn59hasYj4N5eViGlE2j9dBKipCvFcod
	Yu4sU/r1uzADqFRqZfaYRUJ6vr2N3g10SuaJ60A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1KIPJzrEny2j8t4q7G+WbUGnEY/DVUH8160wEsT3q3A=:k+tTvX7RZRP7sJzUvbildyQbOwy9PAOg5Zwo28+VrMw=;
X-ME-Sender: <xms:H-khaytuHX_Ruo0_NGs-BFywcq68HSjcd6K7QfCdqkzsU5QecJQKSQ>
    <xme:H-kha-VwU4XoH1PTIaS6ti-gdXlysil-1brInc_3IYv9adni1xvZWLvuOLIUpcTQX
    s65yVThvJSqOe0WF4yhL1jPvzbf-JgK5fxa0CnSHRu9X3AO2OyywhE>
X-ME-Received: <xmr:H-kha2FiIwhzSsTk4vOWUcXhrRgNoyAthxBHiZn1vD_Iy9UNzt4X1sOruKun8S2p1freFvMJ8UK3nUgFswTA2inzX_lQp1uIsQ>
X-ME-Proxy-Cause: dmFkZTEpqDMAkhgsFk/HS4cIIcFlEusSuketJ4Ye0M39td43uAuyy4SqLMbGLMOlLQJEg0
    woI+SqqokeLJTwV29u8wUkunJkbLitxEPQMMsICLNF2M4/vw+NhojN1Xy4dxzTjWzOFbFx
    aSdXgLHirI0rt1BTTh/nN1Ale7cIvcTDjwpjb9qRGmeR3QeWrvTpSKjvx82UyNSJVzwXe3
    sxv7IPtuhsCt97RttQrcpaoexx3WwXPJgJAx4t3KCa9i9vfxPF8rR0MFO7Qcav8bysgmzJ
    UWXvZPoQp/SD1q4fs9XNmMTU3ha92VzzSPie0CJjCg3c/m3P5QlYZ+HAd17ND47gIIY8Rj
    aYq8WsIUqk3QuwxsS/9WXfYkXlVvowZs6/lj948VZHXRbPOtvAjw4EBP16zaLPVQMAMAd8
    GBhDI+8fXy+sl1a7d2OEWvx6WWemdbTnBUJpbn85fUzomHxhPbL+59pZpq2hDRgoOBI0nn
    g3c8MdYbK732WrRfbG2LhMv+evRojNZgOoZQ60jAlcAk4YBZO8CYh2VKwvkw0aIRc2dfHR
    M6RPcj97RaqHzdyQOm5MdUJ0TAhxIklWBdpep2PxmGf0+3Ee3+/r4EzOJhOWtQ2+3/jtZg
    /aKoi5QI2IyQTbqLAs00bnnL89ZS5seqeOLYMyfeMEVNX3yHegW1q4LTJNzw
X-ME-Proxy: <xmx:H-kha40zgZYXkfCrPxFmgUULcHbizPA9NGkLmU9HdBnJoFsgND1Uwg>
    <xmx:H-khawNeZSo7JPoXSTJkP3zBASm70dZNgnSvd7Svnd5R_2k2oO9XtA>
    <xmx:H-kha_4SYGiVbdJZzDQfdf6gGguvHfcSfK2CI5UwPkWn9jfzDkJLwA>
    <xmx:H-khay2SWd4Bd8SA5sPO5T_4Hmm25HuOyKKh3MKCQi6GLqQLE9mf0A>
    <xmx:H-khazTIUg9IAt0bikoNPHrLqhNtcV32zmjqmmVAbb18_Xcu6nzOlQSu>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 20:27:58 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v2 0/4] rm: stage .gitmodules removal on --cached
In-Reply-To: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com> (Alessio
	Attilio via GitGitGadget's message of "Tue, 15 Dec 2026 17:16:58
	+0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
Date: Wed, 16 Dec 2026 10:27:56 +0900
Message-ID: <xmqqsdzy10bn.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Currently, 'git rm --cached ' removes the gitlink from the index but leaves
> '.gitmodules' untouched, because remove_path_from_gitmodules() modifies
> '.gitmodules' in the working tree.
>
> This series adds remove_path_from_gitmodules_in_index() to rewrite the
> staged '.gitmodules' blob in the index without modifying the working tree
> file, wires it into 'git rm --cached', and updates git-rm(1) and the test
> suite accordingly.
>
> Alessio Attilio (4):
>   t7610: use update-index instead of rm --cached for submodules
>   config: add git_config_remove_section_in_mem()
>   submodule: add remove_path_from_gitmodules_in_index()
>   rm: stage .gitmodules removal on --cached

I do not see review messages in the previous round resulted in
discussions to decide what the v2 iteration should look like.  Why are
we seeing v2 so soon before such discussions reached conclusion?

Reread the section on "Responding to Reviews" in the
Documentation/MyFirstContribution.adoc document.
