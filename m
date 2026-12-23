Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044502;
	b=mu5j9lYAouLj1YeVyBnnEGp5Vsj/H9B7aLQq2jM18yKslhkHa52+ycM40d3a9s5idDb2
	 gz6EQrIN6ym81I30ZHAC88SiiS4lkMB0PIsaHnK6LpwXS3vOBIfZQtTmu0xXSycvUTmOB
	 tGd/8MW+VicsU424fK2XC64VbbWjy/oegrFZE59fVVYwNkx+9kA5QHCfwHSPAXrY8B/AC
	 gnZ/r0sRi+1gswWLOkJUdY65ooXlxRJhXzA0jhEZwpCrcUFiiiz03IQWLs/DlxbugBt32
	 KPTjPonO4+w36A4y3PcceBODgDnomGf1efYqvYeKhEkX4A76D0TZ4OH5Hz7C0HtTObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=BWlxzT2ioY1SwBHavDb8TbL0CBEQ7AfBWLqgWEJ6KM0=;
	b=PUd5KSyIR6/VerPFFlJdAj4/anLRAwKl3M9XNQ/7K7RUWKcJyGcSGXGRaBL/+Z44pgid
	 LsZFzi60q5I1unBvLZ8iIZwNOyFEVPQLbTRUGfoyjndAZqg3KS1ft8kP7AdG5E9PUomA3
	 KTicC6JgtVWbH3hVltDoVIx2P5nMA/LaPJL1YO11RfxAlZAKaY1ouLqrzPItiCdhsJX1Y
	 Rc/enC6CTPIvDFZ8qvSm1E3P2KQIniDCXwrt0nI3E10rsIbUAGr2Abuix+d+SsqcUyxrN
	 SeDk+XCSaFIL3QbE1BJ0EUd4iPAAO+IPkXjn1eFXBRX/5Q/6CTthwtxJR3YZqyxVDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=X1mSHTGG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="rW/e8CEQ";
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22681606A33E
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 16:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22681606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=X1mSHTGG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rW/e8CEQ
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 7C85AEC04B9
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 11:48:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 11:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798044501; x=1798130901; bh=BWlxzT2ioY
	1SwBHavDb8TbL0CBEQ7AfBWLqgWEJ6KM0=; b=X1mSHTGGbr6O5Q4u8UF1V5vsT3
	ShZK71l3l1rjrA7cJvUqv0wOIlYg1y7qytravqvJDTtkAc1sO0t1r8nZaIrfTK/T
	0unhT1K1mXGohhiywmmhzUSJz58eE90QrfdMWbvRp3DLaNVULaaKBNjIB6YP3uFq
	dIRLUziK/VgJiehJD42NuUyHmXeH12kbEuyYHkeE+hEpX7UVZGin9x4ia+P1VhTb
	H1mUFNNVxtdj1sfJ04rcW3T+g9gBD6bz2WO0xD0+I1bp5t7pFDII9S4Sv/iVoMvY
	wWvdfPd3KE94hX/s++yvejw1MjIZ3LAnnnGeKf2keXXEljTJDo0ptZZWJb5A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798044501; x=1798130901; bh=BWlxzT2ioY1SwBHavDb8TbL0CBEQ7AfBWLq
	gWEJ6KM0=; b=rW/e8CEQp+27/VkTJW6Nh9dxAGZcui6VWEnt87MVGVfnwzxqnRV
	rFGqtXX8f+jsjysr028OuEJ5zz7KJ54uHVFfByCZ3lp/WtcGPZ149Q9cu3g3+9vD
	zSYvfrBpi78fb8Wjwg3m6b8ig0Xz97ELrRyTIF5fKKdAQChga8SkGOEjj2Slad+1
	oZLTQXlSvJCqJw3yTFN8yxv0KGQMqWulSRDP7LuZI0M1SVsaTynXcgC7wM1BgvLz
	gwoDBObi2Sd51hDhVJRC46V3s4cFPQejoM1s3JXoigbqKKEt7/WMGqQ0KzyQ1LfB
	TTStRZYcVSRF2gkVNyQwm4JVV5SZ2PbZIyg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798044501; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bvXareTDHg2PQ2KN0l5OL9BOxbznmS9rV7Gc1URnQcrtP2D
	NDVtsmtFhj8B64UQ4qL9/JPGiWcKlPC0+m/krDsQ+XLkmkHfJTNWUMavr2VCidF8
	PxgGnVMNoshBlLeiJfMjrDtv7Tw8xCRFcOlHPzdzN2xrc90zZqTs1jF64FcLsTZX
	Lcrd6GZ5zMttnR/4yhDRE1IXTg9HoC+GDl4vmDY9V4OqLF2bi3PIe9Spa5960Zdd
	hthJx3bjNun0et/piaeiBbO+2dP7F0oHt+yZcEdNjTSmt/kU7OXOV3FHoOhzGd4Z
	0ImsyPzy68KHdaRrE/fgYgLVRPZ61eKSNmVdkvA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ucN3oiy7YgGWN9BAgZImt5WlIpT/Q5kElwdm1wLiJ6I=:itM9GUoROHtYkJ27+5/ETIJICjAaOFYyvdpGhqWNRO8=;
X-ME-Sender: <xms:Vfsra2tF2guGM4bldJEB9rieSGy9BKNgiYPQot3VpuI-9lpQHc5rFA>
    <xme:VfsrayWXHgqy_zvZ7mwz8BBmlhRzPMWZ5D2oMOV64DpYmRA004kT8gnpv93xhHCn8
    SRjTaInt00xQvlHJs8uJeLW6IbM2CjU1n9_g8JB5nJ3uZ4ugK0>
X-ME-Received: <xmr:Vfsra6ErANq9uLk_0tflsISTaPdsqHf-hAsvbNHIZiZIa53atMRKqIxrYmMbz3f0IsBC0ALJHSftViQhiYLPyZjmSTl4msQA8Q>
X-ME-Proxy-Cause: dmFkZTGoAhwEoxcu24LNsYWIimNkOHzluDwOh9Lim38dtS0UokON3ZsqsSoqP+VBxv2gTZ
    /t1ht5Uvk5DUCRGTcIfwz6w0LRqP4q4xNiLg5XpRFJRf3nQmxq8Fiof6OuuQWqbKx4qjk0
    zxtmslAnBfrgJD3FwhgTkEpEWW2j2YdxOqV+bSV+xR2ltaMTEA3fP5kIEqFVNMkYzaMan3
    p4psZT055hqgJjmtKOHsgBXBcEem/LyYc0K8WoNoWIcNj49dbQfY5FzTeSFiYYC98V9K30
    De1gqE0aubwWNIcTTpZ66q4dArrc4Ml8fXKWZRkezSbWToEy8sxSRNzVEr6YSyo4IfBbJ3
    9htfRX5Czmdwgdw70utm8GLRJrE0swqMWQ7TmKacy3lIX0Blhs7CJ5Z0sv6UZOiC+Lk7HN
    1vgUlAveyiaRzJo84coH74w2CRcrwl1dy4uB6BsYHtx7qiVEHv0evTuimUmwnedTyOuvkA
    ZQnj6tCQ8qomuB/PpkOkKuX8IHCEY6JK05ggpY/JylhhrN+1/Pq1JwOQeK6e7gFtYqOcFx
    EX3cEH49fF//+muMpX8jeoi7mvEer5Dv8jyrKl+309nT6KNwLdpEyVdYyzQvy6y0XRV+Wu
    kZ21cARDgMFQ3MH2/dZfxdlchY6d+VuWCWGF2fWSdsHuDeFLDtwWjr/Y+dbg
X-ME-Proxy: <xmx:Vfsra81jUlV4pJN3KpxbtpGVj9UL9vGa3rpDRejGGNP2lE3J2GKEqQ>
    <xmx:Vfsra0Np0FXduhGm043bwBkAzFHlL6U-e7_F9VjVD63IoKfLpgBi8A>
    <xmx:Vfsraz5dD_C0oSVZkmqWlk1ssLfhLQ0QGImb3R9Pril5Buy5XSunNA>
    <xmx:Vfsra22vsRODlgWPHkgWBKS5JICbvrZCcgmwZh6gUuiPXEcFnzNISQ>
    <xmx:Vfsra0Go-csi9VZfJ3r49vIyAhu5UN_X03ZgThIJGCdW5XreYz_gU6DB>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 11:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Aniket Gupta <aniketgupta3001@gmail.com>
Subject: Re: [PATCH v2 6/7] push: offer a force push after rewriting pushed
 commits
In-Reply-To: <20261223102919.86577-1-haraldnordgren@gmail.com> (Harald
	Nordgren's message of "Wed, 23 Dec 2026 11:29:19 +0100")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
	<1761d4d525562b71e6586003baf97a86d40b6da4.1797980313.git.gitgitgadget@gmail.com>
	<xmqqik0kfj8k.fsf@gitster.g>
	<20261223102919.86577-1-haraldnordgren@gmail.com>
Date: Thu, 24 Dec 2026 01:48:19 +0900
Message-ID: <xmqqmrpwaqp8.fsf@gitster.g>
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

Harald Nordgren <haraldnordgren@gmail.com> writes:

>> Returning bool here would match tracking_ref_is_current() right below.
>
> Good point, I can fix that.
>
>> Checking '!remote' safely protects the cmd_send_pack() caller when
>> --remote is not given.  As noted on the previous patch, with
>> hn/fetch-refmap, apply_refspecs(&remote->refmap, ...) may also be worth
>> considering alongside &remote->fetch.  As the other topic seems to be
>> ready, or very close to it, wait until it is merged to 'next', and then
>> rebase this series on top of a merge of the other topic into v2.98.0,
>> perhaps?
>
> Yes, I can wait for the other topic to reach 'next' and fix the rest in
> the meantime. I will then attempt to change the base branch on GitHub
> to 'next' and send a version using that.

Don't base anythng on 'next'.  I already said how to synthesize the base
branch in such a case, I think, so I won't repeat it.
