Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990228;
	b=KJiWU5iFOFRJvLMKk9VMLJfTGhc+m4QV2UjOPufpCzL5HIKa+JxFXmV3+qgbYfCKEX0+
	 xfB5/rN/Z/DCKy53qxMDEFx0NML45iygOmFvyn84fCd99vgN1DDQXUfHBCwvK24QjuvDk
	 WPz4FsSDzEInb2KV2pkpvG0cf48dvxaS4HzR/uVKX44QYe5naroZqC/vAeqHeZcwCwzFA
	 3uRCqb2lV2SAqC/PGuaN7m7QqChS/Tl8KFc8RWcTMpQYrXFnUdRIFTuqHTvFFoQXPth7P
	 DfYFMwXpLMDlWDDgJ9HEUXk2KLYKVY2g1XCYY8UvTTCjAGraLGGR7VZAwjDF+LEJmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990228;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WNw5BY1bTj2kAvXDP9z0c4pfb3xo62SGBIFJtaZ9b1U=;
	b=Qa7cmDhtSkmZBYYiclkQmJZI7Xqp1nZg1zG7Ag1cZRO9TFLGfbbxaBJNp8jD8oWi4oZn
	 P6C51l1zBOQGC4sOs899EvqtUg5CiZF9eOeYJKZv9mAVuBIkQh/a/VaFECS+dU+C6Pwx6
	 CW0VH0z6sGY6rhX4QNViZeIs3LuDBYWYxTLtmZPdRwdFDOo2OIPpQmAfp5kr0QcR8yJ6s
	 Vm2PkMft9EUMW+nTa+6utFGJWKfrtbRQrbvAj4hu6fLb9kLCAc+jX0sHvn7rdmog3he4J
	 Ii0A+PTl4zOKg/iHbUIxY9Xq2w+l/KNbVunMswZXQv265yw7/lBf0Evt6T7gHdCbR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=CLG02OPX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="0WuoY+A/";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10BF606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 22:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10BF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=CLG02OPX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0WuoY+A/
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id CD48A140023B
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 17:10:26 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Sun, 29 Nov 2026 17:10:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1795990226;
	 x=1796076626; bh=WNw5BY1bTj2kAvXDP9z0c4pfb3xo62SGBIFJtaZ9b1U=; b=
	CLG02OPXv/JN9Inoii1/7cxrdM2//6Ec5s4aH8goBpj4hoW/d3X1DlLlLySG2FkJ
	AiRWgUVGvPPVNnMaoGMq0yxgAww1C/ruCUzp60oKHkjKprvhBoH5+fGmYraArm+E
	eSw+A0sF169S9CDYdSykVwplNLwfxbIMYQUhFxRsgVt/I8dcrUYmFG9qpsIzAbQH
	sG9ZIwPa6gPgzHKOnPnb0oy1lBWP6s+hhaxDXwZGSc/3QyGAjMEU0bbQKuhWU0xb
	3EHRs+oPYtGwZgGWhrsSAAMBiJsyQz/VhnSnYl/695PhI281ilFhSeopswWjUcvh
	kYJWeF5xGWbIX200rD0mvA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795990226; x=
	1796076626; bh=WNw5BY1bTj2kAvXDP9z0c4pfb3xo62SGBIFJtaZ9b1U=; b=0
	WuoY+A/7T68G6jrBViI3xrxonddcGFSmbI18I1ezaMPNIEJK/C67pYnLCckx4lxd
	UkREJW1flPEou1mUauKONPwG5S1Dkp/w7r9o/EqXSuUMfXj98zasn+xThIxLrf07
	mPJ3C17ejSTNKcKYRkhKzL6pAbKIMrBSY9GNhPw8kQp/L4zhfRq22PnNiP1JdtsD
	Pw/6yXYXXO/VyPHNSrU6LdN11xAczj+AkkJ67j23PaIpJa2iykKeqhgitxs6A3oM
	+cwmfIYhZbo1RKeNLA3gngCJOFJA6DD0MOauc4Wk+ZMKardqMZyOgGOvz1bXig+7
	pRuYgjxmHjLkxD+0buN2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795990226; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:f2hrDfvky6BAhMPSDOZX57HHKoO8sFaK4YUrt1JloiMjZvI
	3pmuK8qZnUmdYHgKq3gsbckS2iPluYQ04pqAhoGdcKRRKTN5R64vu5lM1uFsmOlL
	2qLVmzeUc2VxWNEIDwSjTSXOcHFYq7oJDFcsEc6EWsfCrlEsA7YwGJ0GwP/ZoALy
	dwLPgdqcb4qbkknP6RJ8L2thjtv08666VgObuAOLTvD7V6HJyL9T8L++0GH4lNJg
	EGvOWSf13ymFpZ8VEitSlc17m9gQOtuJZrBX0jd7aAXRKGOBkCI68lAKCkWIhiAv
	QZH6tsW0NAS9jAS9Hu+U7OpHcDLxGXEXM2LTkMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:5ZJNDVXMakSLSkd6ntV3Nkkw+DTNiEkGwDAPzJy3vfg=:jacULIUh7m1yCW+AF603Dcta8OaXBMxUt8rk58A30fY=;
X-ME-Sender: <xms:0qIMa8L9vLsowkktoroGvoxwQ4bp947VGUSSmBw7qV6dqFEGLcxS4w>
    <xme:0qIMazIYe0m-W3VfYoZtB9RCaAhhHFQl6NzOcsm_3i-tGFTYyig_zyKYuVTDpenn3
    9Df1dJTws-Fq8YJ-V3eeA0RNMgOojXW7ebb6GpCOwIbd3tysNbWtfQ>
X-ME-Received: <xmr:0qIMaxtHKPmvem_YpGgLPbGgUR6HfRbl5iQ4H2xTCxCCsWqXzCCDYVtYkpIBmlGElJsZKscfsI1wKK842tRtzUk2T1CEL_k1GQ>
X-ME-Proxy-Cause: dmFkZTFl6EAhtLEuit35HqITyXJq0wpWh6iZggAngyk+NBdabc70xgZplNg2dRtVZS4MVp
    zgFJkuCMTFIJ/ervWUo8gAe6uTQCXTontCWjCg+dyIDo1bCFVbq6lyR4YhZf7320wI/gTP
    zmNUZLJIzbncHeRftIaZgP04qMlxWEkCuy+HD9yVETDBRU4UzwwSmtTXJL/4BTZbumNHY2
    njUvaJHpKckC8mcmVrNIZjFx5fCcWmUUUT0goe+ELm4nnN5JQgonuIIGeCGvYX1gZ6Ztn1
    FbrYEvrciDq4NieKTg00/OTNGxKGQvVcaE/UroOcfDfL2+ty15ttf0stHaJAlU5tFJv9oO
    7eJ++8gLZQxcClliH87W8eiUl0F42r0ArOyDJWgC82NOxCOcg4Y/lYOXJhHfUuBegYrbzo
    t3eUY9+SjmkFBqkStm9JRbSxRg5eWUKZ6lWBR5wcSd+dz7AvoPOIlM/hlZnDLv3HVFxEOg
    Brdw0nq0H9ySjiztFF/VszqYKC5QqTCXAa/pOvXyDvpmNftkG+0FgOMddm/nTzR0Ql69SJ
    dbOotjkf8zKcGSv1vz7cXXA1h5S+jPzciTFY+/QjdHLCk6pDo+J6fXYSionkAqyEzpPwDB
    ijhY/6L/r9JZHl7E2hzoLr5fChU/D5lw9HMQ2nDS1vFcwc9tRVbAV56okAKw
X-ME-Proxy: <xmx:0qIMa4SWDBbu56Yl5JHmIvpCitA6U8Dk5WEMoONrldhMXuvynGbOFg>
    <xmx:0qIMa_Pjh5khl4W3Xxk66o3nXk6r1JkCphItCaLACuo4C4TALECHvA>
    <xmx:0qIMa1auQqJDcQhoVS11ATxbdI5CHIxguPMdbaPKnHf9HFCrgKJrCQ>
    <xmx:0qIMaxySONLxoBBsbKmq_RF6w-l_SgGmbcSlX7X3W8XuIZjXhxQIlQ>
    <xmx:0qIMa3ZfiXoHj0LpWJCoi0-NBSq9yzxeqnLFjXnoe-4PeD2UqPseNsW7>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 17:10:26 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Torsten =?utf-8?Q?B=C3=B6gershausen?= <tboegi@web.de>
Cc: git@vger.kernel.org,  curtis.allen.smith@gmail.com
Subject: Re: [PATCH v7 1/1] read-cache: do not trust a size change when
 conversion is active
In-Reply-To: <20261129220550.GA7899@tb-raspi4> ("Torsten =?utf-8?Q?B=C3=B6?=
 =?utf-8?Q?gershausen=22's?=
	message of "Sun, 29 Nov 2026 23:05:50 +0100")
References: <xmqqwm1no29m.fsf@gitster.g>
	<20261129152805.758456-1-tboegi@web.de> <xmqqo6b7e6hf.fsf@gitster.g>
	<20261129220550.GA7899@tb-raspi4>
Date: Sun, 29 Nov 2026 14:10:24 -0800
Message-ID: <xmqqse0jcmr3.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Torsten Bögershausen <tboegi@web.de> writes:

> The only thing we need is this one.
> Please correct me, if I am wrong:
>   commit ad71f84572aa21e58abcc089c9794ad2034abe80
>   Author: Curtis Allen Smith <curtis.allen.smith@gmail.com>
>   Date:   Fri Nov 27 20:42:41 2026 +0100

Thanks.  I think that is the best way forward, and matches the
material I am preparing to push out.

