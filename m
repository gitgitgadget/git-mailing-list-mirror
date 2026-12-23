Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021456;
	b=3UrWgDcUIzuK2ZocYKpq8WfWT2EZGfY3hGnhUaKoDIjuYHlGFNV67h6XQGsieSZ8JlvC
	 00VD0noKIlh96Lfo6w1iOgkWVt8L+yhxviDnwnyZdnYqy+3TOBtetmNFlgqxrscrVYxyy
	 66TB2DZSZlEQBfDIE+bozQGsWubnGo2jajJhuWtGGAraH3FqKy0UAiTkFLlvG0bBt0KiC
	 1oqdFW/fu9iq/D1UA2YETsYWy0wX5ZVSn8t0gmhSS3jKY5J570dKlbqPzK+c7XE0tqORv
	 4SuA5PoxddWCJh4EP2R/IVTQaSqxnhbz3j87zz2ewc2lLDYbOYi1CoKWa1fzjt2SXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021456;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=XG+ARIr4lK4GqI/06x7cY+k4v7ld/Y/y4i4qQkioOLk=;
	b=jAAAJrZkX2/M3ocGnjZUvyDy4+vEddtsk4LZddWVR6H9dAOyix8oCVRWT5/nnj71aaEF
	 hf9A0Z+s+ugnWatU7XLaChhGuBXmaCfus3Ge3d1WR+9qcgdLq20sayK9YoA0OCrDeVbwR
	 1uPCFIoXGKYGn9rhrUiefum4wV7Em0Q+lseoUQCOmS8aOXjTX1ATxr24u9hd93Hku1z7M
	 etjMgo754CC46MRrc5+4KyKAVISi3q/qbldIHP7nnAKKnYFpmjcOrP9oIovDbzgn7gJa1
	 j0PdEuU3ED2j93Ox4BgZsylEi0oSPa6JJ1DTb0okYXGeVc3znvSr9WDY5RUML3wC3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=IW2mfBdp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A4yMyc3c;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B83606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 10:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=IW2mfBdp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A4yMyc3c
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id E6E4CEC039F
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 05:24:14 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 05:24:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798021454; x=1798107854; bh=XG+ARIr4lK
	4GqI/06x7cY+k4v7ld/Y/y4i4qQkioOLk=; b=IW2mfBdpRJ9n/BIwJzNnzbjUV6
	wq6vckofCjk68T6ELQrmXKtHbseS7lKE++p0OK+m7/BmPjsiAxEuXoO8WtGNWb0T
	rYZBevfPR+HY3q20KkefC8iiNJFcY5tytP71dbI2xL8ient1w+th1HjBs5ygyPL5
	U2qQLM0bpGENSS/9SEFhErMw+c4gn20Aw/2YJIfCwEzypYv8RvBSQaWcAiriewRK
	3pfMVCsDN1+crPVm0zypIvgKQ55YuwcY//v11UMowl8Lr7xD9ooxJb3mQFpxFbwi
	9TfRBvC1MeHrWwayqJrbXCbqY2vcRReITQUAzVsVlve8QR282qH+pfJn/FcQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798021454; x=1798107854; bh=XG+ARIr4lK4GqI/06x7cY+k4v7ld/Y/y4i4
	qQkioOLk=; b=A4yMyc3cL/8I9zfBX4I7w2xi7iOLG53zwIGP68ZXuq9LY+iCGZM
	OIViooSN90Ti93GjzlsAm7UVmb5rXFiImEUXp+FIxmJTzqTjRfghKZluHgOQep+o
	aRrGlS2vZdJ7IMBtZ/aRkeu2v0uGn7m6pBf4BwimRDmPFOHj13kiBWzkbqBAu0Al
	FCjQvtf43Cpgi1h1ubESGnY6+rD4i8Ld3nXv7RslaQ0qZjED/Xz/+rk0t0Ae9THo
	LJFF42SEwC8JUKNNwdevorQMj2FNRLdDU6mHffYpN/0FQ1BCDlCgT8FNNu9tcIUE
	xFmgYwYYr3Wrz1EevQE3vRCQ5jy1C9Lufsw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798021454; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SNgElovyGxNrGd7NcIk6KqNcMFmhpTrTG8sobUtDlnWkWbS
	8/08dcqS/kXYJV+c+72STKNBsAoBlbioFNDI/WVxdah9sGmXniNiS0R4uZJr/kFk
	vkazQdrdagz0PQzVY2x7WClU3TnlQ6WVkc7/U7Fm5kdBTNxEu+BekKq/xhpp93oT
	W/0AKvTChpJyKs47MddKtqyRVpNRYOk8TXFqaeOm8CioLKLkALrIhEEzN9/7ayEq
	0K2yykIgHwapywfXtAPjC/BkzSXKnKXuov1TUgYbiblzw4m7EUPm/h+rsm9fpEJv
	WXWp2CHUSBunFGwk54PbIhUc9dvIpbdo3cSg12w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:aUcn2ZXaY5AloGQ42yn3v9Li62OKhOd46Du0K2tdrVw=:hCGkmx9DGi0lNmI+QrFxRZON4INCOLkelIFMdQEYARs=;
X-ME-Sender: <xms:TqEra8bL_lg5uZJiWMdRqFGfhMgc0iZIX86WWaiAogdOxIgnYBNMQA>
    <xme:TqEra5qr5ly0DWjbcU7-a_d4wKlYvOiVZWwvc0GlwRk4eYsCpSebx6pcTBdgFs_Sp
    a6YMDGOcy6AMoQ2bZ9FJW0OjlPPAjykmOnzDlBK6XBRk4gchdZK>
X-ME-Received: <xmr:TqEra5NIn3V2s8VbGyuXNYjX5eyUZkRNofMn6AOl_aYlNbr0s74VdPlEiwLaXsIyF6UR5Yi3FRdn1q48RkdAXu7ootFMQQFR_g>
X-ME-Proxy-Cause: dmFkZTGrhdIDqCX1WinhdtxNUgKZRFoR7h3opCqvEZckLL8IeszIEqIR4yiIA7jXzTCrsa
    +CYGxNdhYwBbiLiTB6hdocLbZhJL3U6Vamlt5IXHHwe7t6nTaTYIbSl+Kz/YUg/FZHLgQE
    16egKNFWdPwwax378xNrGHsERM2Up4T1LymfTsaBMRlXhx0B6fQ8WPLAXAK2nzwvMWwLWB
    BqS8+llTet7vCpG+riKWDYHgDewkZDqH4+zLzBkgo5NBbVWZW3/iiIQEqshzAZgxXqzECx
    8pk6XLiUnGe6eEFwlp/VTHxHixwBvV3A5O43CgJNtLFveQLc7BApo9Rfpt+4si0Bb9qYeg
    9K7M8t+IHqFn4/8KO1BPVFpvqhH/j3XsuDgEyfAmnvtbzf3q7U7xlDbq/d9RIxh8vwoE3F
    HcYhoPjBK92klHZLRuIwXoSLHwBd+hRI3pxT+dqoj7p3R0tC1pfdSFb22qUiOR4+beY1sT
    4dU2aAobUmkK/3fl+tB+RnKxjUomFlTTC3woMtyjrruw/I6SXX4yEVIxKPC8TJQ3qQs6Ns
    LlENWMFwgN9dx9RoajIYQVNCCOXyRxVe0ukUPH2fGb+y22/gDhBC8Aklnun2D05rsw/k7U
    UKKc08jW3fLxbcuz/49hO1eAJu334mYjk9n9s59lU3rRnG6F8jKy0YaPy67A
X-ME-Proxy: <xmx:TqEra8pmOSDnwS0B6HsjqfzMo2RCSbLsQVSbIUgOf-CH_90FPURYJQ>
    <xmx:TqEra2cUt4BlLBDLRehKeaai8zF540GDVon92NHWVu1cfoN0ovz1qg>
    <xmx:TqEra6SZib3kYdJ4O0Cck9SqcJy__nwjfa8tNOt8xngASBbeR20sCw>
    <xmx:TqEra3YeqqIZg-fxbCh6PQ-DIrVUOLlCzUIAOW0ZnO3DKTOrP1Og3g>
    <xmx:TqErawqDnH8l8FLviZhxxi2ggJPbonfVYrCjl4j-3AaShQY7RWQRgPWd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 05:24:14 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Vaidas Pilkauskas <vaidas.pilkauskas@shopify.com>,
  "brian m. carlson" <sandals@crustytoothpaste.net>,  Patrick Steinhardt
 <ps@pks.im>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH v2 0/2] http: log retry status code and add
 http.maxTotalRetryTime
In-Reply-To: <pull.2385.v2.git.1797955513.gitgitgadget@gmail.com> (Ravi Mistry
	via GitGitGadget's message of "Tue, 22 Dec 2026 16:05:11 +0000")
References: <pull.2385.git.1797876574.gitgitgadget@gmail.com>
	<pull.2385.v2.git.1797955513.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 19:24:13 +0900
Message-ID: <xmqqh5g4e1ma.fsf@gitster.g>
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

"Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Changes since v1:
>
>  * Patch 1/2: Unchanged from v1.
>  * Patch 2/2: Added a parenthetical note to http.maxTotalRetryTime in
>    Documentation/config/http.adoc clarifying that initial authentication is
>    excluded from the timer.

The v2 update addresses the only suggestion from v1 cleanly, and the
split between trace2 status logging and the cumulative retry budget
remains easy to follow.  Looks good to me.

Thanks.
