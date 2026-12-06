Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598336;
	b=xCXMX6gS+h7rILVPa5y5rXNp1ZDpDPF4UkXQfC2TxPC6j/M1bBhPBSrYpqgHfPk0RGF8
	 qlx/96IVIMlLutJ4dkyjzU/6j+AO6Qe3mG9SS48F2bcI1hBGmOOnR5eI+buc8v4x0guQs
	 NJIcZfC69nV54YievyM///tF/QhmzaLV0KTyCKXVFimgMSS2hdqj6vKRdYw1pw1aObMxl
	 ZhBavAqW16M7btHUxtbu9dBOMbKBfHdUyH7vhGaEgpzIPro21ZVVuBHSHCy4o2rzGaRgn
	 bWHYUAuwTN1aXT2BcQA2WI69Xte3n8bquuYbu8XO9PFVT/YRe4yatWkAcVIA1CYYQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598336;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=8g2KqfLaBnvUw1ghGlP3PE24TPR30LWpJVRI0TRE8vg=;
	b=Qlmss59kC7344DaCAJzgKGbIhRkNfyA0ysUh4YK3sCsu9pttlGac0JnAemOUJu3FepsP
	 VnySE+SYSjK0ox847i6olHBHezmA9NbJwgJoBe6tFo9HA0pcGxAGbkV9/5M4z+qBjAYup
	 jqnK3+Kl8LBs0u0i49HGFNkSN10LfZ/O/Z6q8+UP+u7TbfbtFOLWNCfcH/euKB60Qztjm
	 SZDUbU2dDIuvU2yXERZRxqaWQRETE1HHi055B8ac2qCGMWHLmBnoUal6Yn310mWYWSqhv
	 uTqZPa+i1fdDDQMFDQD/sXBzlGezixX5p1i48Tt4Pxe8A6Y1nMNLTvIjuIMGiLFtZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=P2cglUu4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EIqWp31N;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC91606BF5F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC91606BF5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=P2cglUu4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EIqWp31N
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 35BF114000E9
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:35 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:05:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598335; x=1796684735; bh=8g2KqfLaBn
	vUw1ghGlP3PE24TPR30LWpJVRI0TRE8vg=; b=P2cglUu4YOloEu2+LALAaKjO0B
	gsA1++8wOOf6wYkjBXp+iOlWNzmJcVK94ZShaZRoO7F3ed0BdZrhF2aVQMxhYuUu
	B8zutadFhk4/Jv96uRNgeIXdjICGvAmkKmycNoTVjmIhE24neALcL8oNHl9KGeJl
	QgBoaMrUcPH2uYYw0QKFel2XGLWGPvcBhxaJYVLcA7aeAxJcKVwSXrFZORcajOkN
	VF/O+CyKoK8ySM7EheNQQ/bvB84y04rl06SI0qR2kF+9ML4yvpksmAoRCfgp4opX
	KCdvpxVhKDq9SWI1U78dd81Ckq+F8rWGu/ZH7Cc88FJ+eCEZLY1oiN4wdC8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598335; x=1796684735; bh=8g2KqfLaBnvUw1ghGlP3PE24TPR30LWpJVR
	I0TRE8vg=; b=EIqWp31NNWTlOR4mS33xkcgWbO5giVb1ptkNos8oHOZxO2W+24a
	K7ocvpz0Ex+FEauCcJi8izVBLTSjrLBAnHlWzhikV+EJXVZ8q+QhyZyItgUjDxW+
	aSjiO3DhNOWenSomXncmVCiMAEASXoGKRXGUQne+zCpDD/UqEr6upcqqHkXrvJpf
	Fk7fbziKS58qrx7Mfc9i0arShTMVyGfHm5LCNmO0EFlY9QMBYhL/edmlPuoS6B5I
	tDhLxDg1k3vD6DmoALP+kM4sWf+lWfqUpruv4f3ZMTNTN7r1yHOHN/EtasT39/V6
	RKRGm8POPo9eMocHJWG14hq8e3lFflFQ0NQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598335; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:J71ShFVLlk3slf40ec6VZqCAUh6nlE6il0eHXWZHKp3QbL8
	nbFvZ/R9v9gOUVWD45Lp6NxxN8pCm+G/LSBGh0UPQXniu5K6pwAAJDMgPXGiohGs
	bdSDaeVyYyg7L8z7wJiVCuO/5w6x+c2y15+kqy2sKi+9OuJm1+7eLMoUPp8fc1ZZ
	32BMir+8BK7+vqtnODBzCboDpdgR1KjRjDNPJc7IzKQadmRhqOb2EO6XK6mB3dqs
	toWw3om67bIuDFRVxerPkcN6CmqcMHvJhCOCp5J1LQ4WuclfFk97XlJwQbfxBWy2
	q88HSfspGUO0NuDFHOb/SltruEailxVGRdxQlWA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:sb+50p0LVAZNuFLz/y/tG2tp7VOZ0ospAMUdd/j0Jj8=:aftAeJKULwRaSAvQ5O02ALnb3l+VO8/997gU+sgyyq4=;
X-ME-Sender: <xms:P-oVa0URUfEdyd3ov_4L0HlMZy2wkgGvDHpHyj0VpeDvQ2LZmyjdfQ>
    <xme:P-oVa8SZFU7tlHOW458cdExcv2k-woqggVmCMdLzDUj4sXCb15jvgtsCecFmypT8Y
    sIbjn0PkbPgp0lWyTGx_KSyGi3uz-p9BW85cs2Jxl4SE6nVmo6IdUM>
X-ME-Received: <xmr:P-oVayPry6jgFnVVXLngmjFNSFLp2-n0frHINsTfQrRJRFFWJOVvdjUJbpq_lJvC78Vx0NMiJPhLWIRCRTcursQ9FBNYL3ySbM7d>
X-ME-Proxy-Cause: dmFkZTF5xbVtvDcjpyzD4xfwSxWxMzRGUymRi3BqBOfltNipVX7XjMYOejVGz58ktXLRWH
    qEvW0ZYPGrLt/+PcrId+6TB0MLcb9B3K4yT3kK+5Si/huMIzI04x7AcFYCJhxMRqDKAN2n
    Rad7tbPKAI0rfUWOjMFBvi31tU9llXcby6Lw9/5mAyhrWXmIltPkD8l+Ys2iiND6Znm1G3
    UjKaH7TYkesHuzJOz/B5fOnB0eRwP8iKL25A1koPgl2TJnbCR6cvnLUKjBGRzkUxYmitFB
    ijsOE57PhnsmROIwrK1iM5PUZptx8rmfvxYe/LHmcbzUTwQrHvVE8NVom6m+lwAfCoeXs3
    CIiveXMVf4uC7SIeyxRM9Hf6lm/DLqZ9fgzrSKAvP9Y+HJSbhffcbGIrRrNUxJN/YBKAf2
    ZxpE/TdAH0lzLjfVY2XN+x0bfpWp0+bkWjL2vnSSHB2YOnGWXj5qxoVuyAJ+8+bhUH6yis
    ElrUB5EQ6r0NFo53LpIVbrwESbVDiSMwys052ST3cjxI5ZufLuerQa2jAKg9JxsC2+t5Mp
    ZLGGCJ7shkB5EaEbFx+qJonwO7jjwXMZ14gz5P9fWzFpj9YsqJY64LX8BDgrdDk3lbksR+
    ZUE8fBBq85EzfhBerNWoKB1lylp+JCRqREmNMmTEJpyUA6H9J1ayenRp8NlA
X-ME-Proxy: <xmx:P-oVa6T_RRbeXWIph3NtfRnYuzo4sGa36aBsF63HtNgtJFh4UsILow>
    <xmx:P-oVawgAIakxM9QHKPLdEEwA9aYt8Gw7uwCzeNZVMO4FZjbzcS5siQ>
    <xmx:P-oVaz9SpC_FCLw2D_Y8mJpApRiQcnS-NmsoBB6VM4mkwZoA4CAoCA>
    <xmx:P-oVa3EV-Gzu5Ow7xFuHmLJ62gGgAMc-0neIiU5sGQbVH81aihg2EA>
    <xmx:P-oVaxyhrSPLz4wWw6YKgqGou765i3RUKyBG50COCrCuBJnmW5Upawt3>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Maik Riechert via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Eric Sunshine <sunshine@sunshineco.com>,  Patrick
 Steinhardt <ps@pks.im>,  Maik Riechert <letmaik@outlook.com>
Subject: Re: [PATCH v2] worktree add: skip HEAD reads for destination checks
In-Reply-To: <pull.2339.v2.git.1795930874388.gitgitgadget@gmail.com> (Maik
	Riechert via GitGitGadget's message of "Sun, 29 Nov 2026 05:41:14
	+0000")
References: <pull.2339.git.1795907202117.gitgitgadget@gmail.com>
	<pull.2339.v2.git.1795930874388.gitgitgadget@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
Date: Mon, 07 Dec 2026 08:05:33 +0900
Message-ID: <xmqqecbuf1s2.fsf@gitster.g>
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

"Maik Riechert via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Maik Riechert <letmaik@outlook.com>
>
> add_worktree() calls get_worktrees() to check whether the destination
> matches a registered worktree. This also resolves HEAD for the
> enumerated worktrees, although check_candidate_path() only needs their
> paths, IDs and lock state.
>
> Use get_worktrees_without_reading_head() for the destination check to
> avoid these unnecessary lookups.
>
> Measured with 'git worktree add --detach --no-checkout' on a repository
> with 200 existing linked worktrees (median of seven runs per version,
> warm caches):
>
>               before     after
> files         11.13 ms    6.77 ms
> reftable      18.86 ms    7.60 ms

Queued.  Thanks.
