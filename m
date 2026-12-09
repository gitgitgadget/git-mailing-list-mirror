Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806809;
	b=IhhW1xDR1Atbnj4YRtKUacRWs1Wo5kvjMQ6H19Q+ms3/cfWe5E9emjUFjiCzuokd0ekA
	 Z0Y0wQ9UElz/NTWZIGojD3Ax4HY1KPSVjJ4QzSjcVOlYeKjR16VjduA0vDufBB9TfM0lK
	 wznVNeSY2mwHfNkZkQG94fpRSvvBQ17yS+hsQ3DlhAsoPp/PxG4mCknbByl3WnG/laRdd
	 6H5ILWJMS4uPCq1bBSKjotzXXOvq84sZhaQie51tUb9v3oe1ElB350pFZBCuZc+SYKVuH
	 8OTl4cb+2W4L6Yw6256f8HQWxMylCo8SxkN0dH/d8nRrLLDtNV+rpAHt9uuKzwWg+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806809;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yF//Li8hcsg7viatFbbdwGA/CufA+szFY6HnG3faAwA=;
	b=1fDEd+SePapcm2D2CwKsOVu2/rxssorzanovkLdfCBx2FPbnLbpy26NXUYd7NUareBkn
	 RhgwOSuLIZU4u73l73bRuhoEj6Emr1alJLBwmY0C9WhLFbxuIjFVF9EW5C5N+1K5t+uUP
	 JpsRTpskVUO5uGzu6C4fdtOhk/W5xAIbJj0rIGCUzEoUpyT5vlbAZ2mt0ETWoiJBUwYff
	 olqr2KOiYMlqXGJrI/QaXFHGsNv8/lZijYoY8IaMoPku5o22eJisK8DHmT9Wjgjch8K8O
	 rM/ZqWNql2dkuaN8KymgCvjqzw3MbTAsxcRwCagoaxjK1oECqxCCxWElJVt9Gc9ptsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JiyKIXj6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qbce9GXg;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575EC606A339
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575EC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JiyKIXj6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qbce9GXg
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 7EFCC1D00294
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:00:07 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 04:00:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796806807; x=1796893207; bh=yF//Li8hcs
	g7viatFbbdwGA/CufA+szFY6HnG3faAwA=; b=JiyKIXj6jvzXUeevff5LrXn4Kr
	xMhtbruTBzwiQzTk+l9CpvO02PLSVYuGiXYDt1eOeD0ZPYFUK/GgC+nfADcZRBYB
	WHKKmUiEdpgaywslT4qsqu/TEbQVqxsfCjoWfGckUvCP0mvg98pwxl/umQVzbVjk
	Yhm0XVHS2jMECuKnV++VQrIu1mznAirTiBrCrXPerK8a7Q8OpicYFndhDyAqxfqx
	7ckuDpWBnYPOS0rm0EyotTldVBN/yREzs9YV/jnspaQjHCn6/pEevtbjncC+OvAB
	ASK6sKqGto4UHX5YPBil7EF94eKwb/420x+e8r1+CM57PXd5zkvFMnt8Qouw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796806807; x=1796893207; bh=yF//Li8hcsg7viatFbbdwGA/CufA+szFY6H
	nG3faAwA=; b=qbce9GXgUEwFllgr1okaemmtaG8bXtdSGp5CZA4fbiQOBjc5Bs1
	e0cF1ryHnNm4HRtUwvq/WZFFs1VSaIfQHo/S9/hbOKrDNpLnpmxii6bCdxKFcY9Y
	AXawxzMeXFkcVjZXy3OQuSEbmOg+Yht6mS512XBEmBgT1pptzONMkHDdlRBWaigT
	GQKQoSjan6Rk60gqdCJZA59/z9F0wxxoqq5zgnW5gnA49oyJNLSqNtPhgBur1jfw
	kuDYNUIRSprOcjEA6s/Alo/ctvv/tl0jYZQ0+2NDabrrwGA/gzTVVwxRP1yCXrJj
	htjLEt2FEjImyEI7Gg+xSTwLrSLFTw3QCVQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796806807; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:X9m+TOrXf/whVfvGyOxl8WUNdO1lsnAiFwCkpw3z4kbHLPw
	GbBsAg64zbU/uvotRi1X1FVD547ZKzLqUGV9a1VRdt2qX6AFVOaYhQDTmwq+PKNU
	RqP7tCVbXhPDnRtHRicNroO21G29syPmqVFrUrVtEBulKjhrJ7tfu220WEhm0rgJ
	ZjcyAacA4SmYjKXAO7e1wLjsD3mkbkhsJpzNHxwdxnT2LYRZwrAWyHvcYa7sKSvg
	7L3khUUGrIAzIzTqUeNyRrSFaodN5YOjRlM1m/fy6z7d6plFLnUJI6cFvZNCFjlu
	sfzqC6vkTQInSlfrh1vfW0HGNZB1ZOKjPEm1RJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:PTD3mSi6U+EycdSlOaeftZ6FA9BCz6UZGNkcfbwgSss=:8+UZujVixPmzeQgnJ8N+lxqo1PQP0U26QYPmD99YY/8=;
X-ME-Sender: <xms:lhgZa-y4EJQuDBC7lRqUARDc0cw_bCcJ_0n04SXHmBIP5hS6F8borg>
    <xme:lhgZa22rnqp4w8hU7FeKbqJQeBBFi1xQtfJ5ERxuU10u9WwHt3tMMXHXDYGjBC3OJ
    i3rTu8E6W7AzxLSpK4676rGHiFlPTUtj-1GLyQMe5CDe1sVGtcwfQ>
X-ME-Received: <xmr:lhgZa0wktTXT8uVY16Jg-9jZtdmqidhzsUL1hLlbcyPjyk53SbYi21I66xQJYt7m7wQN2gOtNLzgU9A06ijRltmoPw9_vHRu3q7Z>
X-ME-Proxy-Cause: dmFkZTF8Xpquu2euzp2590aF7vnPbulNSyHSPx/5GOhAzaOERz9trq0QIERNG1r4N42GiV
    Df3LFxS3QR2FuIYnwgvlHsGT8jdxSukGOshvV2kCvw1tA3drz70IGirXmf+5PC7ellxtvw
    Q953xSxgUz0XodpWazF5VuqIyRvF839I0fdxhJcnCgh2IezTN6zKtaT8NwPFjDb4c66U7J
    JiTuxz2reQ3XgPRh9+a4M53oXbD3xIf9OJtXNAarMOQ+UvEmA4jbOQKDyqbeqoL3NqZ83U
    Tl9YrW+T/CTjvfkgEPaZDAgQvE2bTmUQg8W+0ToUH9DfADFjpJ4tY5AF2AklQHQt73myL0
    A2NsKFgZTh6Jym+8lTLVzCMTIp68/vKE/6deTIAwWRVMovgR4lKWUie7CLUxdfV3Yl4+3V
    jU+iMsUUJYweydDZpHUDVs64sF8/OMq/5dFUCz3B7kkgUq5prQQOtM41fvfxscwh7mz+aG
    4g6/eNOxEWi9T3qRHZS9DJ4cS9A/1zdpH5zdA0ctE1ZkrZOXF917/DicN6nxFmbcA7R+1K
    /Mxh5r9MeReOpCcO/vTI3mArgWuNqTVKMA6KRMQMWnksOtiA1TDKvdqoaz0KERUqSyPpHz
    lQdyS0agB76XIbDNUKr1whvxF5+Jtj/n7mXoRbrjVQlRQRnWvXEU/ezTfouQ
X-ME-Proxy: <xmx:lhgZa7W9QSv8dCAgSe0fXuLn5aN__FBnGt8bmyapoqwsqsBublXL5Q>
    <xmx:lhgZaw88aLAKIZTxxcQD-MZGyckZqa9Jux43mRhJ_MjjjFQTiMA5RA>
    <xmx:lhgZa-uDLftOmNTcrvgdTaHLN9r16VZsKVA_xLx49PPTrYjyxGDFJA>
    <xmx:lhgZaw22StEJrqRME322tLNzAQXujj3YY0NuNPJuMAA5AVgHTZmutA>
    <xmx:lxgZa0R6zqoZlyj_HhnDAYOpR9IYdt66wDazoWPxACfZWctXEfv31KEa>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 04:00:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Johannes
 Schindelin <Johannes.Schindelin@gmx.de>,  Jeff King <peff@peff.net>,
  Christian Couder <christian.couder@gmail.com>,  Phillip Wood
 <phillip.wood123@gmail.com>,  Toon Claes <toon@iotcl.com>,
  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?=
 Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 4/4] convert: use size_t for text statistics and
 ident counts
In-Reply-To: <6db46b3f11bcb446816ac9e9aa18a24ba503ea13.1796723455.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 10:58:28 +0100")
References: <cover.1793439137.git.gitter.spiros@gmail.com>
	<cover.1796723455.git.gitter.spiros@gmail.com>
	<6db46b3f11bcb446816ac9e9aa18a24ba503ea13.1796723455.git.gitter.spiros@gmail.com>
Date: Wed, 09 Dec 2026 18:00:04 +0900
Message-ID: <xmqq33s6u8vf.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> gather_stats() counts characters in "unsigned" fields of struct
> text_stat, and count_ident() counts "$Id$" markers in an "int". These
> are 32 bits wide on the common 64-bit platforms, Linux and macOS
> included, while the buffers they scan are measured in a 64-bit size_t,
> so a large enough input overflows them. A file with exactly 2^32 lone
> LFs, for example, wraps lonelf back to zero, and
> will_convert_lf_to_crlf() then decides there is nothing to convert.

It is needless to say that the '.printable' and the '.nonprintable'
members can also wrap in a similar way as '.lonelf' can.  And the patch
converts all of them.

> @@ -1077,12 +1077,12 @@ static int read_convert_config(const char *var, const char *value,
>  	return 0;
>  }
>  
> -static int count_ident(const char *cp, size_t size)
> +static size_t count_ident(const char *cp, size_t size)
>  {
>  	/*
>  	 * "$Id: 0000000000000000000000000000000000000000 $" <=> "$Id$"
>  	 */
> -	int cnt = 0;
> +	size_t cnt = 0;
>  	char ch;
>  
>  	while (size) {
> @@ -1170,7 +1170,7 @@ static int ident_to_worktree(const char *src, size_t len,
>  	struct object_id oid;
>  	char *to_free = NULL;
>  	const char *dollar, *spc;
> -	int cnt;
> +	size_t cnt;
>  
>  	if (!ident)
>  		return 0;
> @@ -1184,7 +1184,7 @@ static int ident_to_worktree(const char *src, size_t len,
>  		to_free = strbuf_detach(buf, NULL);
>  	hash_object_file(the_hash_algo, src, len, OBJ_BLOB, &oid);
>  
> -	strbuf_grow(buf, len + cnt * (the_hash_algo->hexsz + 3));
> +	strbuf_grow(buf, st_add(len, st_mult(cnt, the_hash_algo->hexsz + 3)));

This one grows $Id$ to "$Id: xxxx....xxxx $".  And the math checks out.
3 is for ": " between "$Id" and the hexadecimal object name, and " "
after that before the terminating "$", and we have 'cnt' of them.

The loop has provisions to deal with an existing "$Id: xxxx.....xxxx $"
in the blob object by first contracting it back into "$Id$", and this
math does not account for it (in other words, st_add() may declare that
the result won't fit, when it does due to contraction of pre-expanded Id
string in the source), but it probably is OK.

By the way, if (len + cnt * (hexsz + 3)) < len due to wraparound, we
will lose the original buffer contents, so the original presizing code
cannot stay as is, but we can drop it without affecting correctness.
The presizing only matters when 'len' is meaningfully large, and each
time we expand "$Id$" as we scan the buffer, we potentially have to
reallocate if we do not presize, so it is strictly a performance
measure, and meaningful one to avoid O(len^2) reallocation cost on
really large blob with many $Id$ string.

>  	for (;;) {
>  		/* step 1: run to the next '$' */
>  		dollar = memchr(src, '$', len);
