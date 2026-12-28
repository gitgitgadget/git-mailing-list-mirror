Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417683;
	b=Qzy7N6QUCCFQDTmuBKR9lXzeSXw6Bc55ZQ8oXUrXFXtgr1TZTlg0pcD3uHswzmQSj/RL
	 rZb9/Li8V/Sf6RKAqCjQjY2JH6/ieuWfLu0wZBKTv+jEFVoIl9HzurntiikGzPMt+7QzT
	 BWh3wPdFow/Gk9w26N9JEgIPj7eEUNvR4f2dtdwy7l+vJQHJ61ndfDjioEEfAHtsQYZi3
	 iGNtHpSsuloWh6s60jKPa9/GnQNc5vO+yvjRntDSmtXIz5TjBwKJQXQwV4V8iAs9zW2vA
	 uaQErc8OkbH4i/mR4sR6b+beFM0iutTS9b6DwtVUBA7bZQ/Bno3hYzmt1npnUe9ke1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417683;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1tRmGyriltV0p2wtvlkl2Ffuakm29cL3LOdPixXvPmA=;
	b=zAcOqufM/PI4csIjfjQezR2VlwBNTC6N0ZbR38nXCNPp12vigzvIJdvL7lyiKUR/b9ht
	 GSqzOiv3SAbzCq+siuDsCSpv+wlmsZlkMJObBsGHR8qDuC/HoP8n6tuWnq1zeCVKLckaC
	 lHPSEAfp+otMkBbs9NLs7xDC31jrsns3QbJScf5xy+amn8hIpxq9Hh/UZr4VL0h1Evg0c
	 FydEMBH1r/cYLEsHZ/60n3pvHGK1YnbUQFHXY7btY2LOeAc7fJ0M+YwKaCgj9di87Vive
	 VvyLy9rgSqw8G0lic2vikq+4Ip1aNw+1G/A7fOZ6BxeN/1LJWdS5mJj8uj1odZzrBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Rd6sgz9x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2m3w7l9q;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA383606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 00:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA383606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Rd6sgz9x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2m3w7l9q
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 3239B1D000CA
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 19:28:02 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Sun, 27 Dec 2026 19:28:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1798417681;
	 x=1798504081; bh=1tRmGyriltV0p2wtvlkl2Ffuakm29cL3LOdPixXvPmA=; b=
	Rd6sgz9xA1yXXR93RoMVZejJyTH4OxO1YtImjsSCm7sK9/hSMk8dSmZF8QkLZWsP
	fAgnZ5SXiSGVtac9SmFkNeB4isC0cOY4egfeTwaS8ca4GrLBZ6Xs2lUCLlW0tmPn
	euUr7g/NoPX5tmHjF5UTVs8LyuL68kb4erdIFiRgH/vajxUDSApXM9b1T8PKi+lQ
	3/uKZatsv+UN1rw1MAbiS8Whe7k5BL7PiTAQhSKSTIgQ3cGv9oEJb4eoiENkIT4Z
	jeshjx2+u8XhYiF79N1yKW99aWej/Ta7Ex0pHX7eqwpfsifxRVjUfIufdQSXdsin
	HaR5PyaxkrbCCAud3TNfbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798417681; x=
	1798504081; bh=1tRmGyriltV0p2wtvlkl2Ffuakm29cL3LOdPixXvPmA=; b=2
	m3w7l9qq2pI1k3RuE7OiQG9evYYWnDJjKnoN4UFtAilEoCqN6hF4t6b1XottqQMo
	aVKxnPUPOIN36C3y+KmIwnq4h2+p7dqHvMjA40ZDGG9W6R4MSJ/E/RPbn0EhqPN9
	iuq0cMVSzRUmS+f1yrBe8c8HLXRNvQdD5YgnH0wih9BzTDIeMDVOfOSsIujOth17
	v/f8t6R2Dp2FcqL8USTE28hJH+WLtnP+4V4vLP3srvMhCGEAFLO476kT0a5WSMy3
	YsDSjsxI+7rfQ5lrXRyWwEcjsk8q0+dDIOn9ejG24CFwZyd8VNdknWOl0C2/6l/F
	+xXMXLR73yKGCpL/Gh2EA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798417681; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NY7xgbTL4QIdjZp6eNTfx0gQMmks1mzYKr2lt65w4SHU1iy
	3VBC5eF0OdvOVkRNYHk6iaJsUS6oujSvYLQE69LuxRSAcUsc7pGzhS1H053n4kOU
	JSfEP7lAAzcZZvDfQany+sx563lNr47TrKnH6AMOZc4bSGLr7TY7yojthH+6qHCo
	0JHT2aWdJURxJRm9nBkpIlqlzJU1BB9CtXUerrPdM5S2VKgQCo09K+2z1+IfbEmH
	6BeT0ZEXump0XdDMdwTaITdOHV5Lrn/GtfF6YOECRMHS88tHFGJQRZoxM6Ua4fTw
	KKyFdpk+6+dcCIMur9XmPUk1lqzPNMLEloOzCFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:ZLsyHYzOx9G2PyVt0ItX4q9IDtKwEkNEmF4HGRAzU8s=:pWm5YDDl7NOUiSvsS+iiCDFZRmbByRrmnLdZFfNAmEo=;
X-ME-Sender: <xms:Ea0xa8aCIQvXDE1qei6texUOHlhqe-vvROuUV0a8DdpkQXZfKRlEVg>
    <xme:Ea0xa7HTuxI6aRSvWjS37TTZ8pGme3tA25-BkYYh-5xoMeq4Hfup04BqE9GOinB00
    o3MPcdkU3ygNA9pfnoqHgK-fWr2MlNBw6IxRToIphB_qnpW8x30jho>
X-ME-Received: <xmr:Ea0xawyDGah_cu3IRipNnfCIomEbMZDP19JmJOchCFdiBvUNgoP3UTtKVd6idc_xeRa68MQYIJby-qddztwZab8Mq6Kam9kgvg>
X-ME-Proxy-Cause: dmFkZTEOMbHczn6g3JK/HKLaivvDKutXjOhdy0E+J7250sXxy0xS2avAW9LepMJ5aiVOxK
    nq385bk2GOBasPdyfdyqYbXLXk5+JCVjXiLJVrIsW2ayTM8WWhqfknXg/4KpOpbLJTi6g9
    FmOxt2LSefeHnAYHdZ7kOD/gcz26RFJxpyT0N8K/lhCO476nboXNCGhuBZ8PWDrBMBNsZh
    hNQz0hlx8NWBkfPup/biqGdKgKQ+w3WT53aWKBX0pGDgdUAJCs4DB9KWpKJK8n6nJzYu9D
    /EzvQo8c9CF4kj4Mm/mc6xwMEliUodf2uLhrYdOChAeBKD/NcAkYgD6UJPsGYg1tu1LGNA
    GQEya8T+xLuFvDUQ1AZ2Gcs7lIfmjy0VLJxuqEmoLw5ba6g+BmwMLzyO98jmrNGC1r6yTE
    4E31vbwAKFKAtdUTp8ECZTwZzgvfu8RMm+OnnCm9WcMlg39rBfW9XRmU4xLsQrnonTqcg0
    FazpP71BR+WGgnTfGcwbR24hdfBZOj/LbS3jccBh0tvszSk7mD8hEpEtddd4ZBJkAdNrxS
    8qI/LWYL8Be42M+NyWE/Ef6Aaj+G76UWAS8ZaqlPFnACwo3DaLu93mJVdUfndULwdoY2ih
    rnY6pfbQmQ/fa5ZMS7avJxDDeq4/lsaAQY9kwbOqvP6iIs7WDqVJjvI3fliA
X-ME-Proxy: <xmx:Ea0xa9kDl5mgCfkY8Mj2hREaCsDuIqvWmbfg16t_bdFWses_HIvCjA>
    <xmx:Ea0xa5loQzMQfDoBzZ9YQekJkba5KhOy_boZDNrFOk7pdmW1No0sgQ>
    <xmx:Ea0xa_wd6Q2jx6LoDa3KO8gpeO0eznrxM1V07Ly7_aOAEVWuSeXhDA>
    <xmx:Ea0xa-qiipfEg6ZzC7Sm--aMUFQebNhoaWmQPVrzAevTsJ9k5bY-eQ>
    <xmx:Ea0xayoX-qIg4BGAA2-uq-jc2aeVdTKQaNtZrZmAiZHyS4KHnK5avLqK>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 19:28:01 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Ren=C3=A9?= Scharfe <l.s.r@web.de>
Cc: Git List <git@vger.kernel.org>,  Jeff King <peff@peff.net>,  Johannes
 Schindelin <johannes.schindelin@gmx.de>,  Olly Betts <olly@survex.com>
Subject: Re: [PATCH] grep: fix matching of ^$ at end of file
In-Reply-To: <196a6d1c-988f-4cf8-9b0d-c8e540229c36@web.de> (=?utf-8?Q?=22R?=
 =?utf-8?Q?en=C3=A9?= Scharfe"'s
	message of "Sun, 27 Dec 2026 13:58:56 +0100")
References: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de>
	<xmqqfqvinbqu.fsf@gitster.g>
	<196a6d1c-988f-4cf8-9b0d-c8e540229c36@web.de>
Date: Mon, 28 Dec 2026 09:27:59 +0900
Message-ID: <xmqqwloul04w.fsf@gitster.g>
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

René Scharfe <l.s.r@web.de> writes:

>> Wouldn't that break the expectation of the show_function peeking loop
>> for "git grep -W", though?
>
> Yes, this patch needs c11430e9031 (grep: avoid hanging on trailing
> whitespace with -W, 2026-12-19), currently in next.  I should have
> mentioned this dependency, sorry.  In my lazy mind this issue is already
> solved, it seems.  So this patch is both two years late and a few weeks
> early. :-|.

But I am afraid that even with dl/grep-function-context-eof (which
breaks out of that loop when '!peek_left'), this patch still leaves a
subtle mismatch.  The additional test in the message you responded to
may no longer fall into an infinite loop, though.

'peek_left' hits 0 at the final '\n' instead of one byte later.  The
loop stops with 'peek_bol' one byte before gs->buf + gs->size.  So
"peek_bol >= gs->buf + gs->size" is false, match_funcname() returns 0 on
the empty range, and show_function stays 1.

That causes "git grep -W" prints the trailing " " line instead of
skipping it, no?  Without this patch, only "match\n" was printed, but I
am seeing the following failure.

expecting success of 7810.269 'grep -W skips trailing whitespace with final newline':
        test_when_finished "rm -f trailing" &&
        echo match >expect &&
        printf "match\n \n" >trailing &&
        git grep --no-index -h -W match -- trailing >actual &&
        test_cmp expect actual

--- expect      2026-12-28 00:21:06.147786422 +0000
+++ actual      2026-12-28 00:21:06.155786472 +0000
@@ -1 +1,2 @@
 match
+
not ok 269 - grep -W skips trailing whitespace with final newline

Because look_ahead() is the only one that feeds the remaining buffer
directly to patmatch() (while end_of_line() and the main loop in
grep_source_1() already stop before the final '\n'), would it work
better to leave 'left' untouched in grep_source_1() and adjust
look_ahead() instead, I have to wonder?  That way, two invariants that
the loop that peeks for trailing-whitespace for -W do not have to be
broken (namely, end_of_line() leaves left >= 1 before a final '\n', and
left aligns with gs->buf + gs->size).
