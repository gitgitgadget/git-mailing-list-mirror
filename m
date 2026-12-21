Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852487;
	b=jg2+oqfDjGFwVMCKebibUT7mpIVPsqxOHFmXIEmupzN8OI1ONPLfNcv5immU5n//7iBQ
	 eQuAL/owwKaxTvo9ggMscijwf7iS5YwLOJHKdWCI13/BdJTsCB5SFDKOpZ22Fw9BdTJS3
	 WS4iwlmyd1JatjQB3O9h+LdbbZEZqzNeNUoametZxOkiLlY5CLj0p9NXczBjoitwytnDW
	 YwDgDRM4Krx9pVsHzHm5PsvlsbNUM/5osrcxmvA3xzR9gHV/Ae/gaOMGtLsEXcKIQTB+m
	 1BVbhz1Uap+6jW3Cmy2XJlFkD0vRHZWN0j3R9CdHCpYxZiYObiVethNoo0pPHzTOn5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852487;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=htMuliiXhr5JO5j8TlnOreDiey1fSawIvjUU7+i5pAc=;
	b=QZPOcWA847qqiSeqiHTjA1YvpXesqxPPGEbazYz5RUws1PB+LTYyv1+Cid5krP25zgYP
	 ATdRYgEVwORvhLisdjXQOa84AHg0+7cYts3v34mbMsPXAiBrf/F/JFsO/geTXPvjCeUTP
	 ICGZpBAZyyqAJRJlrAyKhQRdz/8d3ulb3SBAGbJ0dyYJuZekGjRjEArcYATCDH7Twv7Kd
	 tPVrr6jAjIeoAOXDGYlcdYVjruEcA3TfjAhW+/qAm2kTF+P/c95J59dxknO9Ke0OUqgxg
	 HWpq41I+Ggd4ZBKwwaCGzZ17tJlDjkIideJt6XkMNa0g0RE0GKH6JTsvVpFsJATfd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rZ2AQF6L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AToDiT54;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FC5606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rZ2AQF6L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AToDiT54
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 02DA6EC0680
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 06:28:06 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Mon, 21 Dec 2026 06:28:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797852485; x=1797938885; bh=htMuliiXhr
	5JO5j8TlnOreDiey1fSawIvjUU7+i5pAc=; b=rZ2AQF6LfbNi2gEHyL0KLhLnMq
	6fgFO2um9bEYw5HPKwC9crevrQMusz3Yzscl4us2slKqqTDH52v+01/w7xDgC+j9
	GhhlA3zzl3sHMJ/xY52eeMX6cHAeSMUB/A4pYNJugwnFTVJSYuSvBAksq3mjJXRo
	zGhjy36GApxPiu7BAfoi/F/sOtYTcYIfFzBDp4EiZvujHmT7rO+jRRA/srN7mLAv
	6BrbrWoYWWAmNVWIACOLK+QpTZaFCwbEvKnL0DTG/nVXrwbiy7eGB7iUdsMWfq0m
	MRl2haWR6A5p93v3yo4qDfaVhJzojlnwfW50UkiI13KcLu7xPRXN5inyM3Nw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797852485; x=1797938885; bh=htMuliiXhr5JO5j8TlnOreDiey1fSawIvjU
	U7+i5pAc=; b=AToDiT54TB2Cp4kA3E4OcogYhT2yzNrgBf1RnqADZawnTFW6ypE
	oW+Vt9b2nBSNlUX6aD9v36aOhNnpzKg3DZAZymWSEww/KwR57jUxKlLvp3bLwwtD
	3HkfFGAnhVAdYjWfAPW5RzRPngbqw8LN77GDw+hFLc63FRBdTqPDY/6UqytNY7nV
	sLAqJesbEnaiYGNAbV++vcokLiyKBRLpbv+DpqcReBSyPl3ukQBN+X7QnhbQSR3R
	oIHCRO2ZHrxfwNNDS4bv8m7QNYom+zz4NmkHSYYTLaX/OiyhF5vWDUzMGDlEKyVI
	fX3dSxav+/ApuoCSAKsSOz3nl8SL715dC4A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797852485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PdEYO7ln0wjLCh6CDPKQoJZpd7kFjdpvTxzyOmfu9akM7X4
	iqYIwtLSNCBYmI40c0MMGyuMSCAf7y93WivSrFpFjNG7Xw5u6ZML+FHG4z6XHFAr
	sflY8sIoxQaA8IfpFBkx1oaFYiS/La61hYVAV4K7nZBiq93t/W54ZvYfGk268N/A
	ACrHmOGBWo39JAr73xyGBwNiSjpF74n3sH49dQpXnwIVB5v77MPJdGQ19/xq1Ws0
	2JHRhyiMOC9MYgHr8lFxYqFvKaczV7aTYY+R7tP2dC9BZT5n/LPByxVGbAu7BGdh
	0/gJzPcY9XSxSmi9iRxSzOuQxzRTm0Km8UXEy7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:yGtSl0zjdor7rW+35iAkqktF/+h3uFdfzEzuziCU9x8=:CRNwRmm+EytZ3oHiT7yEyzdz/ETGQOnfIoe5m9855zA=;
X-ME-Sender: <xms:RQ0pa9qPlQLuAYW7kKexMqmjzxLNBjn65bc9fAsph_laXn7nd_-l7g>
    <xme:RQ0pa0BVNeptwPl0HNm9BdRe62ZTjGFjGUBodgck5vEVSBP3-RwHXjG2B_HAQZ4ip
    3pTxGedX0Ji-sI5m_0oOR0j4xRatEnFGZ9DP-MZ0QthTpzqRSfpqw>
X-ME-Received: <xmr:RQ0pa4EJ--y21fmsp3SqaUvrJ1Q02klwQdaAq5smDXilIW9nynwCGq3gXFgSyxugVW0MIf1mWRNwutePekjCeDEEGwCaf5pUyA>
X-ME-Proxy-Cause: dmFkZTGdOGue61yykmSraDGy+6PpxP5xeV5ne9lrQdx0pZUWd5Dzrs/+BwiDeBPS/Ru8rz
    GFVGbhvrcK8rZ6LcY2OAxSb0wWp8eyHKVr+GiZX9nRcxlEz9FR6+f2qOUSYcftZ+yoI11x
    YJ3vJ+9Pt5+5DCgz+QpzthTaomXcGZ/R1PInBB79aH1yleA/LxgKs50sfIOfu5Tjw3vNSm
    D5Zk5coc8f6a2fh6wsx2yrq5E8WwKRO5c4DCXAolZQgTCWoTR71LmCX0/tkT/LRi3Rm6p2
    Q2igDgzh6GBJePfXtx/X/H8mWrGVSf51cvTo9FPMl78NW3rZdH0oAMYnCus4dln7YYH+bo
    O5G6ZmLlxj9kCoDYc1LcPIvrCObIvRZcw+pJbOl7mGQ7TexMWqp/VPH026o1QkyGhKcQPn
    KIeNsD6ULFf63/PJZ60JaG/jIedLuA5f+LS2ZjW4Dr0czkQQ5NxV7wscVaQ3B4jXjDSmu5
    y1DuA282JANRCysUMlZnz/oCwuWiY6A50ZzuHS6cUX73rUsNjlbNWnIT0HimeSdEkxvqgE
    OXA6WYCpwaCQbmOJdbidhlZWSEFOM/B9EPEKqiQKBR5FtBaLoBp6WvwKV019F9d3Kooy6V
    4BFS9tjkAfZm7qighfBl9aiY+d3dhI+LOFKgdR+z6RK83y/G4/bZqr0b0ZYA
X-ME-Proxy: <xmx:RQ0pa22I41gbFyCORVnAhStFxl4ySaEknnA7vjtpeFk3rlolDlZsYQ>
    <xmx:RQ0paxPW7brECbNmSZPlP0zK8LL4f5Qv8L0QsirD8tV78eXJeC3TLA>
    <xmx:RQ0pa-ZFtuJ6AReng7A-NHNYdUuEmN1WAfIA30XLqoaguKP5bJVVZQ>
    <xmx:RQ0pa3zl2oD5W8nIbmbuLcCj-pcL1Um_-oqmFobkDVi1m4hWG__97A>
    <xmx:RQ0paxrdel7oFZLcA5mMOfmddUgODRfnG3BU4gxqp3W68xdBCShMQWT7>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 06:28:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Taylor Blau <ttaylorr@openai.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Patrick Steinhardt
 <ps@pks.im>,  Elijah Newren <newren@gmail.com>,  Jonathan Tan
 <jonathantanmy@fastmail.com>,  =?utf-8?Q?Ren=C3=A9?= Scharfe
 <l.s.r@web.de>,  Derrick
 Stolee <stolee@gmail.com>,  Ted Nyman <tnyman@openai.com>,  Daniel Reynaud
 <dreynaud@openai.com>,  Aaron Friel <friel@openai.com>
Subject: Re: [PATCH v3 2/2] negotiator/skipping.c: parse parents before
 queueing
In-Reply-To: <7365a2ab180bc4b534dac3b7515a398a987e8384.1793058562.git.ttaylorr@openai.com>
	(Taylor Blau's message of "Mon, 26 Oct 2026 18:49:40 -0500")
References: <dc3dfa3647c42da9170bf3289f4e8a4a8a55c8e2.1792441003.git.me@ttaylorr.com>
	<cover.1793058562.git.ttaylorr@openai.com>
	<7365a2ab180bc4b534dac3b7515a398a987e8384.1793058562.git.ttaylorr@openai.com>
Date: Mon, 21 Dec 2026 20:28:03 +0900
Message-ID: <xmqqjyl2dgak.fsf@gitster.g>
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

Taylor Blau <ttaylorr@openai.com> writes:

> The skipping negotiator sorts its queue by commit date, but callers
> which push commits onto that queue, such as `push_parent()`, can add a
> parent before parsing it. When an unparsed commit enters the queue, its
> date is still zero, so old ref tips may sort ahead of it.
>
> For example, suppose a topic branch is one commit ahead of master.
> Skipping offers the topic tip and skips master's tip. Master's parent
> then waits behind old ref tips. With enough old refs, negotiation can
> end before we offer that recent common ancestor.
>
> Parse commits in rev_list_push() before adding them to the queue, so
> the queue uses their actual dates. If parsing fails, leave the commit
> out of the queue. Move the parsing from get_rev() to the insertion
> point, where the date is needed to order the queue.

Nicely described.

> diff --git a/negotiator/skipping.c b/negotiator/skipping.c
> index db90fa77b53..a7c7b8d9e94 100644
> --- a/negotiator/skipping.c
> +++ b/negotiator/skipping.c
> @@ -64,6 +64,10 @@ static int compare(const void *a_, const void *b_, void *data UNUSED)
>  static struct entry *rev_list_push(struct data *data, struct commit *commit, int mark)
>  {
>  	struct entry *entry;
> +
> +	if (repo_parse_commit(the_repository, commit))
> +		return NULL;
> +
>  	commit->object.flags |= mark | SEEN;
>  
>  	CALLOC_ARRAY(entry, 1);
> @@ -125,7 +129,7 @@ static void mark_common(struct data *data, struct commit *seen_commit)
>   * entry has the correct flags and ttl.
>   *
>   * This function returns 1 if an entry was found or created, and 0 otherwise
> - * (because the entry for this commit had already been popped).
> + * (because the commit could not be parsed or its entry had already been popped).
>   */
>  static int push_parent(struct data *data, struct entry *entry,
>  		       struct commit *to_push)
> @@ -152,6 +156,8 @@ static int push_parent(struct data *data, struct entry *entry,
>  		;
>  	} else {
>  		parent_entry = rev_list_push(data, to_push, 0);
> +		if (!parent_entry)
> +			return 0;
>  	}
>  
>  	if (entry->commit->object.flags & (COMMON | ADVERTISED)) {
> @@ -194,7 +200,6 @@ static const struct object_id *get_rev(struct data *data)
>  		if (!(commit->object.flags & COMMON) && !entry->ttl)
>  			to_send = commit;
>  
> -		repo_parse_commit(the_repository, commit);
>  		for (p = commit->parents; p; p = p->next)
>  			parent_pushed |= push_parent(data, entry, p->item);
>  

By placing the repo_parse_commit() inside rev_list_push(), we ensure
that parents are fully parsed so their actual commit dates are used for
the priority queue sorting, rather than zero.

By applying the same fix from the previous patch (setting SEEN only
after a successful parse), we avoid the scenario raised in the v2 review
where a missing parent shared by two tips would incorrectly appear as
SEEN on the second encounter, triggering a BUG("missing parent in
priority queue") inside push_parent().

Looking good.
