Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471696;
	b=qBq+Yd1fbJV9b6QD+yb9DbwW5NYfx/Jw28Olv6/9JuBYN1clRourRKfMURR53HOwk6zw
	 poobPtOBgLD8yh8HIxLOdepmNQcpXH93B1cp2xINFP8OKeheXi53IJM0bjqSAHYRZNsOv
	 tnOeSGxPKVSOFoFLbzI709nJZPN9QnrTs11Pk8eFvLuwr52UxlEeW0CUvUE9j7q82eA+0
	 vA3aND+7NmCspv66GMC0nVp72yxPn5gZ4V1KykwTQ0yoBt+1GTHRbaEraiu03f8rv+De6
	 JCjvc0RBG7UDsk66xHiHl7S+wrqe4BmzDYzJsZR8M6klahvZFF4+2ZZJnX9BanjXVuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471696;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=NYNq5PXhGoMxQ6oYiBAGVj4v3pj7hHcvYsgprxkYeaU=;
	b=0KeY7V1AGy1SZxVzZUQYyhEYT/shb2wL8QLAF5/ebl5Owmi1vQfm6VHaRhbpuAnir0Lm
	 LRsa+GIpxgqAdDROWk7TG4cW6g2WKhcz9Tvu3hMl9WPpTiTwq0ojgpHF1NlAcjuLUlc7c
	 YthWnHKBSDuOFi3L0zUuTJTorQYHNGveHSNgg13a0SCDzrAuYXZJDkuvp6svN3OKh+mmE
	 Ecs+G2rLulVkqZ1AjRGZ3zIDfVs36OjzmMuz30wqVtHRzK1cQkk3yHn2cDIbPyA6oiGB3
	 7580tcXpWwL3kWBcfApSMq9PT1Cgmglom32e1SB0gtsVPo2x6HN3irVja56iNBshamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=I1ZVOuMP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GCF4h7jy;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43559606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 01:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43559606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=I1ZVOuMP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GCF4h7jy
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 297631D000A8
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 20:41:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 20:41:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797471694; x=1797558094; bh=NYNq5PXhGo
	MxQ6oYiBAGVj4v3pj7hHcvYsgprxkYeaU=; b=I1ZVOuMP48RJTDNx07UJhZcmTE
	geKkPmWnUJtas07pBXsZpRhSJvzycDqaDTJahAnXlo7syBCCTbX6d/NSSYiow4WL
	XH/cwSGtncYTuoEYo+nq8oq1Dg5mtkaVowyzfjkC2V1F1flJgpJFEe7empEFNzJp
	O10C8hXbmlR0pB5o+LE3dhAXFjmpNvMywu6J+nnoPyZOLy+Xga71zG8SccnaSpUH
	qT5i+EddFD07J3VrYtxv3aeV5R9pn1A5O9Qz/nTCB4IGdodmO1V3XqlUcWIbBlgG
	61g02hkh1yfZ0mF/Gt6aBHCnlc1Yq9zL6BHpCAqO3LveZZxgvdYcfSnbwfoQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797471694; x=1797558094; bh=NYNq5PXhGoMxQ6oYiBAGVj4v3pj7hHcvYsg
	prxkYeaU=; b=GCF4h7jyihe3snIKnzQyC/MiX56E8Pe/Yxvl5sir5MyODKoJdNv
	Y/ljiTBllAAJh0escabI7rrT3qqxUQ5XBV/m0UIwqXw59x5AADuMbmg/qgTikI+n
	tmtZyUgPvh4c29HfZz+jwPi0xFogeqrhBfLe5dZ37V59WGpkf79/iCC/kXwFFoE3
	Cjsjfb9BQwwgxKW7+QuFduDt3AZHCfD2dP7EEAQ2/uSRHkwNi6lkUJ7pW4GlAU4d
	2+4Q7H4HnclLbkvZkt2T8MVVim7G+/oZxDLz9ZiCRM1YAA+5qZMUUkt78q+TyVH4
	3flqJzkWRtoWlnm/ur0Ym0qa40eEJYxLxDA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797471694; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XqvolTuDcblnz5INUmDtk3HImfJ+59YvHghjkCerAGjHy5m
	PFu9MgyK2MVZBI/TBoRLtp/5RM+ueYl1nb1cADVbfuhCHAtwnh9m23ZJ8KLDLkC1
	4OIZsDx8dsSf+TES51fBrYtID+bRx/6ZDU9fHnM4VQw39yCsP9nGsukeUXZ+Rky0
	OK9x4+CT8V8IQFjDQuYXmf30CRj6mjb9wpER1Gpc+qLI4MD2Zl1TwJzsZb1BxK2W
	txsF1aiOH5m4HxERvSHFH1OkZrR3IJya0uOSZtX+f2DEQN0z6yQgZvyFYJxSDRWm
	pC4PWmHLVzmkarKW5L1YMaSBGuzJrJLyRGHWr3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:6hu8cihF6AM6KHHshX2mXVkDXQqC3MOVtj8CJtNiOO0=:RJm5HpUwIBSP6brLYr/hXJM66egBq0JQVnuSaG8OJ0o=;
X-ME-Sender: <xms:zj0jayK1rS2dBxfFBg5DH0tK-2yu4IUVVO7jUCkAlwTtKT8dgtTlKw>
    <xme:zj0jaxmj3Kz3zwS2oD2hzOxcP39-3mn82OeAJW41yxCfiBek8EBIr2h2Tk7Mtmwti
    Ble-dbYtNgB4MlBHf4cg7hNx2RZJeOYUYAa8CKmb0r_weTTz-ojCdo>
X-ME-Received: <xmr:zj0jawHwAxKfyXTaQJV7eG8ChPX1PIDRAWZX31FQa_JP2BNJmKtygUZe9Kh9vOdY4exeJP1QF29JQ_NH_CcIUenMzMQw_9-vWg>
X-ME-Proxy-Cause: dmFkZTFcC75QHbz+CAe/YIqxUHdhJeArcMsUf3Sz6yK0jTtD6lk3rB1Fy2Imfs8x37EhC1
    OtHraA81nfYR7NlHU/TiJi+eKPc1Oy+h1ItgHz3t6sSvxXiDIeFfJ/bwyxayIY65YuAEr1
    7AAxiHXvPaUq7pPG2ntl3jS7bygKyoWP09i1YMMOIp1hrvb/ExR2CnXtV0px4lmy+5C3sR
    Jg4gvtFdvYqUdSH9bkkvsjgHvFK+ZHaVyVsag3nFBqOtNPqMaQCHqIUfPSSl9MOhsTxY1a
    5HvzbgU6KzCyl+qCH63Uquhw0EboTiJGvsFZYTurIaQ+Ai4+EDMAiLVAPzi/muFMIe5jiW
    e0ggizDo4v/2+dXy0H8RLj8WjPDt/fCI8+twwsz1gJ19tbUkc8EsdM34vT6p40z7VggFGD
    3rbO/wClih6nUA1kijmTKiuzw2tJEzx5U6blNpMvWmpTmOefXA+V17Ne/cBtS1zLVGTk5h
    TlYh+Qrq26Zzti4kqwzosR3oFiMaoaM/X+vX1qvLClQ+lBTWy+x841weHu0BfY9FqrckwE
    VSUSBfWMgvTQRKqVhQTAgIrc7VFAaBHrWEmx4uwspN8mHmbjPsRd21ZbcwtjxvD1kUUjJN
    F24KfYOVwreb9GfKxIdFBtZSXFaCVgk7lMjATfgaRtrEBqpk5EX1/cVFBHFA
X-ME-Proxy: <xmx:zj0jaxGaBD3kNpI_J5TLDsSAo_h1-kEsozOwn1hKsYFOBupsaKEXaw>
    <xmx:zj0ja9Nabk0-snSzEsLy8b6WXiNQypEvM3-uecXw7soi8HL5zz2o4A>
    <xmx:zj0jawG_q9yaFYUaVP0ccYn7InsSAZmyer0gBjgdxh1KNnT4DeEfhg>
    <xmx:zj0ja0NDeqNz6lv8yrqvvWOZf5BV7MPLiwMXwvAhMNezIFXmRgchOg>
    <xmx:zj0ja4y-OVQ98jUGGNoGPVjQlkMLqGRBoGLS_unejuBawrTzTXFJ-v1A>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 20:41:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Alessio Attilio <aattilio@ik.me>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] ident: add persistent identity mapping from remote URLs
In-Reply-To: <20261216-config-identity-mapping-v1-1-344f08425aff@ik.me>
	(Alessio Attilio's message of "Wed, 16 Dec 2026 17:19:12 +0100")
References: <20261216-config-identity-mapping-v1-1-344f08425aff@ik.me>
Date: Thu, 17 Dec 2026 10:41:33 +0900
Message-ID: <xmqqh5gcwunm.fsf@gitster.g>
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

Alessio Attilio <aattilio@ik.me> writes:

> +[identity "git@github.com:uniparthenope/*"]
> +	name = Alessio Attilio
> +	email = alessio.attilio001@studenti.uniparthenope.it
> +[identity "git@github.com:kairosci/*"]
> +	email = aattilio@ik.me

Not interested at all in the current form.  The fact that it came with
an unintelligible wall of text that gives incoherent rambling and a
strong smell of slop did not help, either.

If it were presented with a lot more compact line of thought that can
actually be followed, perhaps like:

    Users may want many configurable values, including the user identity
    to be recorded in commits created in the repository, to be set
    differently depending on the project they work on.

    The configuration mechanism allows conditional inclusion of
    configuration files based on local repository location,
    $another_thing, $yet_another_thing, etc., by giving conditions to
    the "includeIf" mechanism, but it is not easy to express "a
    repository that interacts with these remotes" as a condition.

    Let's add one.  Define that a repository "interacts with" a remote
    with a URL if it has 'remote.x.url' or 'remote.x.pushurl' in its
    local configuration file (.git/config) with the given value.  When
    the config file reader finds

        [includeIf "interacts:$url_pattern"]

    it checks if the target repository's local .git/config file
    interacts with a remote at a URL that matches the given
    $url_pattern, and if so, performs conditional inclusion.

it might have been more palatable.

In addition,

 - despite your claim, includeIf is perfectly suited for a use case like
   this one;

 - user identity is not all that special.  There are many other
   interesting things you want to customize based on the project you
   work with, and adding a new mechanism incompatible with everything
   else we already have just to support user identity as something
   special is a road to insanity.

So, no, I do not think we should take this patch in its current form.

Thanks.
