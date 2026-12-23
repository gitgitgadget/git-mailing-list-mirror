Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991104;
	b=dbxNVnHeGvTQW9oZvpTe34iSQTLb1Z3H4BYCw6Yf8Z6BAXx+0+T4h2EuFoaKdVJxBh+J
	 aFjrXee9CoP8Z5irDkwesQUXrwk3yGYuOsy81POFiOdCBk7y2ZP2V/h4Dem+wjwlUDQbW
	 8ROmevrwaP0lr3DiLp9UdPNWbBPXDm611knmfLHceFDE3tdtIAJT0xqfZRmKTmJ64yvad
	 kEdoKsOS/yjNueqQZwPdkRG6JuTIIHvWxP5/cMs6pfZHD9cweYcvaBudc+LfLnnWPkEw4
	 SN9sOBjM3JzgF+t64JcJuwRbgAx8uvBl5Bszmk96DH1+jnv0aNhoZ4Af7FjcSetabrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991104;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=FwM3rNh6xLLnEqPu2Po7ez4EWHgnotxiKch463GllfM=;
	b=nDrzDiJnPY5pzb0XkgGyOgPLiuObHcoAqJb2vdvo07YSVhP678S5c4mxVL4qskhK5zrG
	 O0dXhtEvNAJZJyssLRIlduHvjHtVca0GxmWA80CuCh6pmk3FbVuYjYUtR31fraCSxZjeE
	 YmbNDfjnF/MccY1nmH2P9+yJiHq0EH6c2oDRWeo/fPkywEL94w+EWzLqujIstZU6QPExR
	 Flh+fTgACcNXR1hgvCCLmHWUBNens1dYLShBnXQ8AO6v/LUpOE6evC4G8goNXnTbbcDe8
	 Cemst0iSrd0o+saLWG8IZ3/WK2gmNpfjiRvZkX88+vzrO+EvKUTIT9/dJ1SvVQqQwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Hg0jgdNE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="oRz1/r19";
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1108C606A333
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1108C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Hg0jgdNE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oRz1/r19
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3E8411400273
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:58:23 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 20:58:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797991103; x=1798077503; bh=FwM3rNh6xL
	LnEqPu2Po7ez4EWHgnotxiKch463GllfM=; b=Hg0jgdNELbyeXiysHVFR+byMi+
	TUHsrAeaqVI9DV5aHvDhjaymq5UuWlXPom+M2xeFErE3M7xkqyh8uXlVN/1rob6T
	8mKvKNvBfsvkjLBYycw0oy2k3kvaklw43ofTccc+zCIaUxL+3CpROTVehuqM7Pj6
	0dXiAA06icdJXEgG9RlUZSnPpaURrRj2nvOpTymyyHxHKFbT2zHkShavbZjTG3uw
	AAtY619J7mrUc8vB9qjghtmTJwsg06PDm59Zch92BA28HLoLXm7LeAzFWmgpQiVq
	ijXinQMlJDZyXrnTkIDerramwHfSVYV0mZWOxtv1Wk+te1inXBz0PxytDf4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797991103; x=1798077503; bh=FwM3rNh6xLLnEqPu2Po7ez4EWHgnotxiKch
	463GllfM=; b=oRz1/r19FnI8tUFWIeFO26/RijAWmDA1TKHq2b8mP8h1X2I1+pD
	WVeYV7FkH23q3kv7j2GvxDjsfvZ8y2cf2jvJJO3+vKt6Yt+pAIwDWI2dow5ARsMa
	3pNWZDR9Octm7YZ/j1KSn8jAzZlh9XY11zUkHp8CTuCTatOgJxPrNo0cOflUZCxv
	9Ew5xzn6ETzKbMKVtYVYrSQejv+sK1t9R0usRYSKZo6m5Y444ODgjF5IrQ6dAfmb
	GEVGkyyE5Yx41u2GT2bS8TEv7aXXrbper0weqepT4Ifm5JVRJy5boB7UGUzXUnfp
	cGnG2hIFVlvrZMQeNeplu+TdPOlOasKqY7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797991103; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:iWbnEJtKnas3o41If9pBb3m/8DL4f6Uvj27Lk4ZnsjY5J0X
	oeXRiIub1qtb4kdoT6cqzP7sn+UXAK2WPRxxvgktyaYaY1fyy6z66uooau7Ik5AH
	EX9RSyTPBMAyVi7XfWUkiYDU5LmRJUlfTHHC6GQFtjR7OtxLpcd7+AU+cfzwTM+G
	1yK1Qk58SGCmXUl51z4gEdeZs2X0bLsNCW+N64YHaL0vQGjnGLHRYIW588cgU7rn
	odxFxXuwN485fZScSH1Mg8sqnTs8Yji84yHiJZPLKX0CPtnCIZFzHcTHo59bhPy8
	Bs0jUIlvg6F7dYvbaD3fFzrD5QbIkhA7Vx+5sKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:JUVFivaRJa8w/XEL/QcpmTXLNtmpjeDus2hTdMwXrRo=:m5GK+dhE83oj6BxEERHgjDrz8mvIXj4mEjK2c58QuTg=;
X-ME-Sender: <xms:vyora5Q6ei7qKIFbmjbJtdR7o7QaENwZnZ1A4SCBXNdYp9zI2Z7TLw>
    <xme:vyora5ypSlbCo0Cm0xJtQ0MKGLCseaG-NLrnO7BPabjKLF6D8GkgJzA7aggB20sGk
    _z7uvN6u8mnUDsapyDfvm2Hsf7NCUkxf1so5rRXC6V3dsKDs7E2IqM>
X-ME-Received: <xmr:vyoraz1t5uPl_arQT0gThOG6sv0Y4O7jbAv29nqNNCovZRiiU2_VM6z6GQTEkB680fcAxmwyNr5XUZ1JgLo_Fm9rl0B0e_cXxg>
X-ME-Proxy-Cause: dmFkZTF2o9GvU5+MAWqOBZJXh0NFo0DqoI+4vI9X1zDFNE5Hb85a4yLUlSds9LxGgLcsue
    GxpP+0xgVYx+38PYAvw12g0qKRXIGsdperULiCBaIRjW5grAO50voznJ4fMItd+dYrtKur
    mxfIHbQh/tKD7i2c4qCtiybPLVNcJVBv2JubQQUjNRVSFP+lEWMZGdkSQ8CGif/SSxXH17
    j9rY97BHHNLUb8bxHXGWSVqmK0djl06kgmkQkqWABQIfNZCAV5qL2rk69GW2pAHFI7VlD1
    tChPkGrYVDsGQypoyYPBdR1JA2wcFPQdJxzgi5i0/Y+yUNEtO75+cxcGIrSpqnzhSVd4JO
    FA7R2df9f1qCKBr1GR1VnknnUzuloY09/bM0Ath3xZu0tIVhSJYATlJXjhfNu7R63xHbE5
    TfgpZTo6umVaH0SaBJniDdtwJRTHqOk3ejEmoOKwK+JQmkbUYnIR2VoIusTVzDN95yVyq9
    KOubMOgOsGP0VesoULEedeb40AK/PDYfz/N8T5NaKTSlRECFzbY9Ba27/ecjI7GrQzJOQR
    7W/aWwq5DDhTHtXhmEy7CNK2RSLZUsPlNg1SPVAk5p6+PP+JmXazbwngd8KLdwyMXGKGsm
    /N6rmTDTYslYCGLHAa9pe4jQjpEQR2capNJ+0W2/C3+7awyi9bb7i5x0s3/Q
X-ME-Proxy: <xmx:vyora_5enYI4wc5f2VBgmDQbBK57HBh5RF02p3YyCLQ9EZBOnivzRA>
    <xmx:vyora-XbwoNULTl7ZwTKAknI_EXT-yEqsW6NAFvhbO6nhuNQe6YTtg>
    <xmx:vyora2CsOcd0SjNsTrZw4a8CJYEGCztlxc2LS_E5_jgr-53IqAu4PQ>
    <xmx:vyora16411T61WRnQcNVf4hFUVhjXQobAgXTpVMU4J4ERWx84In8mQ>
    <xmx:vyora9HHxw6atA5h28BHNwE8-PR6zRKgv5eOkoPFPhzx93JlgAmRA2Vx>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 20:58:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Matt Hunter <m@lfurio.us>
Cc: git@vger.kernel.org,  Colin Hinton <colinlewishinton@gmail.com>
Subject: Re: [PATCH v3 3/3] doc: remote: fix style for warn-if-not-<branch>
 value
In-Reply-To: <20261208022943.3357950-4-m@lfurio.us> (Matt Hunter's message of
	"Mon, 7 Dec 2026 21:29:14 -0500")
References: <20261018235508.848-1-colinlewishinton@gmail.com>
	<20261208022943.3357950-1-m@lfurio.us>
	<20261208022943.3357950-4-m@lfurio.us>
Date: Wed, 23 Dec 2026 10:58:21 +0900
Message-ID: <xmqqwlp0n4g2.fsf@gitster.g>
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

Matt Hunter <m@lfurio.us> writes:

> Throughout the git-config documentation, parameterized portions of
> strings are consistently shown within angle brackets.  Eg, the 'name'
> portion of 'remotes/<name>/HEAD'.  A quick search for '$' shows it only
> being used in shell examples to denote a shell variable name or the
> beginning of a prompt.

Not quite true for Documentation/config/ as a whole, where '$' also
appears in environment variables like $GIT_DIR, regex examples, and
command templates like $ARG.  That said, this is the only config value
placeholder using "$branch" instead of "<branch>", so the cleanup makes
sense.

>  In addition to the values supported by `fetch.followRemoteHEAD`, this setting
> -may also take on the value "warn-if-not-`$branch`", which behaves like "warn",
> -but ignores the warning if the remote's `HEAD` is `remotes/<name>/$branch`.
> +may also take on the value "warn-if-not-`<branch>`", which behaves like "warn",
> +but ignores the warning if the remote's `HEAD` is `remotes/<name>/<branch>`.

This matches `remotes/<name>/HEAD` right above it and the style used
across the rest of the config documentation.

Looks good to me.
