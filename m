Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034304;
	b=2Wp33nrtXKyTnHIEZNBzx9CGGzDdIlWO7ecYE8fCn1YmNAYD4z9VDa71wlImLxgge8tf
	 7SZuDGWcbsdY/xjy7yYMRW3iMCjm79Z++7GIEA0fALMtPw/DOmvbBd8yKtVQCGVIrgrRF
	 KfFkbf5ncWbAQC66kp1TGhbapg2ctF53qBmA/+8jFFJs8zGaw54YfbqCi7rmAqRlle1WS
	 OOKZ0YhIIWJOQVZS8VOKuBm6dhd0OmS5vLckP5COjkT8X50HnPsXbxBm2DJnM3uh9NvLR
	 qpxoIs8kaj6w/21YZszmmXwQzzQUSYdB2dqf1EwK637HHxekn5zB3XrvremNuuNWh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034304;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=8f0iw1OH37G3BZ2RVdp/+TaWuLkR4EOYmhwaBrGK704=;
	b=iuu8zmq8tlU9SHH7wUvRv20QSQJMxJL97jBnmyIGdkWvBOQCSByyOg60g3O8iD5SAPyP
	 Hm4fnr6hUrHtIYmtZOBSUHxiSG7aM9Q6Ny1JaEWH8nU5nAiPLJdd1/F3Tk/7RpbjRAtS9
	 92vlBDSVkawtUbcNvPMfx20tlSvnnyCTp3uLt/f/wKAN24SVejUgmm+EmRhFxioVWZuZ9
	 dTfxEGXJhOlAs+DGNzpuDJ0ucoR/NFkonqSwSTrnfd8Zh5YCk/yztW0vTu7BtZybEz7zt
	 d3GKJ300Xq9LTKTEItSk3820CyOaHUnrGkpwIhom7vNrg1okIwjIyOs98Mxn4ASnJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=U8ayafRQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="wIX/I20Q";
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04179606A337
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 13:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04179606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=U8ayafRQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wIX/I20Q
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 48243140028A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 08:58:23 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Wed, 23 Dec 2026 08:58:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798034303; x=1798120703; bh=8f0iw1OH37
	G3BZ2RVdp/+TaWuLkR4EOYmhwaBrGK704=; b=U8ayafRQHqP6AyPjdVL6ZZUpjd
	O5GY4nNT9X1Ynb7J5pba3MIFIyYvgn2p92go0byvLOVF8tdZ3AX7LzCCHcahMNYx
	ygB2AZpah4l5dqgezYbv+OWKQYeSnFWhemo35eE0wBW1OxgVd6zHBeeOlFkb33Hv
	da9PHrYruyzYfTWvQAdyw47lra9uu0gjDRgFXcNd1/Gu4oZPF+0devRxRWkpCtbd
	Mq+I61QcpKr/DzWsUoI23HkOQiQgHJGRpSf0QeLRdC4/f3hd8ff8KGNkOikWPX2X
	2LA0J0SkLRHYUKEcFxv/qBhYJDv+bvRU+qm//Rv/5+xG0QhNBDWVpEQZ+a1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798034303; x=1798120703; bh=8f0iw1OH37G3BZ2RVdp/+TaWuLkR4EOYmhw
	aBrGK704=; b=wIX/I20QXwsNX+ykNwEE+OtcuO22joDDnajSEEbo9IS8ckRO+Eb
	m+OlDxq58CZx5VxnSdquJiNGIH6TwCXphfy506fQK8jv+N7cqKdP8oB/f9cUfaJ6
	nH34j3FS4Sr9WZTklgKQHkaIf/9OGyM2LKaGGnL0aQR7S4q52uT0eniPPdF/U1Eq
	zeRihbpbIWF2VxC1Q9aDDEtPkfk1GgOdWo7MtxeQ3VmAe9xwNdsxrImty1S5usHu
	q11FjP6YrbaKScDwD6vM/spTipK2ThdzNhvF8eRdtdjiynR1xdG0m+gsv+hSrGT5
	rge91OTXEq2NGUHBoA24OkGTuJAphCpM7PQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798034303; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jlo4b0A7A5IaTHbuZvYhcqou0XT4POgkVShL/gZxulNFfec
	ltaa8pZnTlJpU7auR4tWhpHoxwJRUPR7Se8cazdHODHOqB0/eTLvFTfWG7MyKLRr
	Cp9Zf5VPRFE+M8tQsrM1UJ1tTIOetb9YNrxKbNH71aeGdflz2r87CYIId5vgIR5w
	yHQzlMvzp0ofwQQk3g4hzQKX2G2yBzeSNNbKiieHR1GbalfmiMIBdiwQaJrkw/Nb
	0WorXJpNP6pT47oKE0qLyExcPIjHy1ir0m1KimqvK89fxAO8Z/L8BgR4rX2ml3xx
	iUIpZKqhTT1hXvb8KgjgB8PSgo/qeHrNb5M1ohQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:QR3sTLfcUAP5lx2ZJM3Bl+hAGMeW4RufGjk+VYvH0Qg=:iAOvc0tgv6TjkpM3Lh5eISyzyc2gub1l94Hi20O+Ki8=;
X-ME-Sender: <xms:f9Mra9vWjAoyM7OkeSD94USZpJQwv9Laxb8XPW2Qw-Yg9ItVQgYIgA>
    <xme:f9Mra9UjER6VWBTGP6kFb8Lt1ocM63NPjIUbhQRHjZzlqndmkoO0MefkS1nGckT24
    NFAAoVHf-7UcgD-iFmzZl6I5H7ObEzNkABwKLv3R2opb2zPFs_xNlo>
X-ME-Received: <xmr:f9Mra5Ey7JT6KOZkY3-n_930cDOY-0purJt9N3zkyE32GgTO64k-XBDYz7rSXSBCETHY_rq15CHz6FlPyVX4Gm1XVQL4_lrcJQ>
X-ME-Proxy-Cause: dmFkZTG021C19vwp2bfFUVnrRZ9IlDSx0261vxKVSNNCvESXXFnQGRC4ttgRYYI9SpaUtq
    eGoWKqYDMqo8Wh6yor+X+ZeY+7G8P3TrBtlU+HZ3wlqnsWYEQZtEqePYL9qR1tfjUdA6oY
    v64OF5zRJCUsLMBS/BGKq9lvQjRFym8pReojEeoLnHyo1qOfXWmG21YtJHgnE1AOPGzPvC
    Jxp6exZk/C52WO0yfF7SIRGoK0aNu9sV/QW/l5lRDBShzsvqkKE6RGXWl3yeUnf+FUN5ch
    mxvX//fDJ0qcCIkqHeC349gdJ6ZDEsdsKt0yEdZTHXJt6AUOrU+cuQluy/VOfdRLZwL2NW
    FQrqkLEChUBcK5QYHWJgpaIfQ8Cb0LU7Clzmbn99ioMs4/X/YsQKhh+gYUYXdlvwgvFuMA
    +8OO46qsw9dfXtwnjwJd1Y5eRUY+/fE+qKfhp+uK0wfS8KMv/3KdF20efQGS5ofFTSSkQm
    HefEk9Jxy+0Vjici5q/O3NaxZkCkPAOgfKPlprOo9SdW5pQhUFhibH/uG0u7rFcStO3U4S
    p+oDTtIQp0aodSG+suCnA3K36aVFq/+N8YHJaavm9Sc8hGgmynXU/FgPTr0PjFTC5Gnizn
    740lfVMVGj7Z+W1I3a5gNBpamx0CcNHFxw9Zc1OalKBeQPwwmBC89Eb6JS2g
X-ME-Proxy: <xmx:f9Mra_33TH_ktKAdYEdMtZAsRsLFWOUFE7_c7BgpasfHFrWkNeYIag>
    <xmx:f9Mra7Oh5JKEfQ4peF95N2sSd10cV9loAjcby-SvQX0HrOVq1hZ8UA>
    <xmx:f9Mra-4EoENsv8WSxnmN4rrKKT1vuZP95hFE3mlmhBPTHxStfjUbuA>
    <xmx:f9Mra101MdVlkMalB0waJ1KCawfZvdWg8DjsqYOyYfZKZHSkDwhqEQ>
    <xmx:f9Mra-ngFxojAhJCiCc9WLiixaVbl1jMkzzbqoRQA7smZNbLghjO_suL>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 08:58:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Wyatt Holden <wyattj.holden@gmail.com>
Cc: Wyatt Holden via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  stolee@gmail.com
Subject: Re: [PATCH 0/3] Make orphaned commit checks configurable
In-Reply-To: <a05264eb-acb8-40c0-898b-cd3280f013fb@gmail.com> (Wyatt Holden's
	message of "Fri, 11 Dec 2026 10:40:32 -0800")
References: <pull.2264.git.1794337920.gitgitgadget@gmail.com>
	<xmqqcxrjz7a5.fsf@gitster.g>
	<4dd2d232-8c7c-4be3-8e65-83392780f527@gmail.com>
	<xmqqfqw5mxl2.fsf@gitster.g>
	<a05264eb-acb8-40c0-898b-cd3280f013fb@gmail.com>
Date: Wed, 23 Dec 2026 22:58:21 +0900
Message-ID: <xmqqzetwayki.fsf@gitster.g>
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

Wyatt Holden <wyattj.holden@gmail.com> writes:

> The phase timings explain the small difference: approximately
> 406 ms was spent in prepare_revision_walk(), before the counting
> loop began. The early exit reduced the counting/output phase from
> 1.68 ms to 0.32 ms, but left that preparation cost in place.

If prepare_revision_walk() and ref enumeration dominate in the
measurement, I agree that bounding the loop in suggest_reattach() does
not help meaningfully.  Opting out with --[no-]orphaned-commit-warning
might unfortunately be the best we could do, I am afraid.




