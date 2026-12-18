Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579451;
	b=AEAJQL0RVfZsQvdeuuGVnZiiF2RxjpqFqXPrM8e+SOLVwN/5ZaZWySZos1NO0KHZlXq1
	 blaSRRcaTz+XknSPhXnyBAZv+uBWKY6itdMrqL2IVQNoZTHla+ldJofKXJHmVJw8FiKi4
	 uhcdYwjMfZuvpTV2C3mf6eHs64umcrY/RuD82w7MEl4aoOP9sMbDYzYnp4dLkpY+AQ2rc
	 sdz3KZCOuTbz8q2Vq+PTDbJoEvNxBJ5IeQtEAhnEwlfcUVsJsDwHx9CmKILmOrEygmT2R
	 o4L7hnSD1l1RVI8vHuOxQ2KKAUEVGkQu4n/srN2N2IdY9rq5hSEzOnyEQMaIlvg5oLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579451;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=LC/PIolOIJM1lo6W4p6emonhliCCpWDKDaNPHhg0I9s=;
	b=IM8+qutDSW1vPGoV/z52XOFLvvl69gx/ny0P6037HkhO6c8ZX3ZPYiJc0XoLF/Jy3rgn
	 F5Q7IwxN4CMer/PQbZZxycWH+UnBcHfMI8T/ed62VXRs4ov/L183Rmh19pXnPveR528ZD
	 JAFY08d5fW/+H8m09cizF1anvlnp1I/BswN8F9KVXvlYoU1cD0VajYaM3j2UUlPcN2kej
	 StEy6M4ynNPfEcdNRk2/3MF2lb5YUGP05X9qiRNEEPImZsmJcAGNr4SZVM8/0y/KelipR
	 27VolTuQ5NyIcP23BpwRu0gAK1TjZh2Mdt/p/KoS7YpTZvSvRWYT6u6ru+ipcLlJBVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HfTeFycZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nUP18Ke6;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E65606A32E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 07:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E65606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HfTeFycZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nUP18Ke6
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 61BA97A0102
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 02:37:30 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 02:37:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797579450; x=1797665850; bh=LC/PIolOIJ
	M1lo6W4p6emonhliCCpWDKDaNPHhg0I9s=; b=HfTeFycZL5nCro+il/lJrLTzQF
	4SYL7VExJVeARpWgKaz2BFN9eEIjo0P6NEodSZc6RMRIdyZTienY5G8wxi8/K7tv
	KB1zCRfNKFF1dV4a+K6d+HUXuUC4paxUEHCNcX2cztZ9Jnzak6imds14qfuXhdHL
	UxVQkXfStGiNZhFfuFVdV3OQLHp8Z7D1uhlA6z5JOelACk2/jBoVC6FTC3C/DAXa
	wzR5sqNLIzKbdCAkV+Q5lyZ0b5Z9YYKQIDsZt7zgOMq1EZUfXludPz2lwa6LcIsZ
	wRuGSpR4tvvmgfWiG4KwYGgqJhV5l/wiQ7ZCpRaewMiTcMhrNIVLfwcSfo/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797579450; x=1797665850; bh=LC/PIolOIJM1lo6W4p6emonhliCCpWDKDaN
	PHhg0I9s=; b=nUP18Ke6EadCGAq6k5OH7eUwy55hS+/RZadjf5ytiwXag8Kbclp
	5rBVxS0JmKE/0OgUpPDl4vtCYBvwR9MJUfqeprj+FmYd7Tq9PEGRdt1T7F2lPywK
	3GVWioDVMfaICzXc+7m0r0ALjVqnKnk/x/cGIbmyQDl7d8Am0iDQ80WCzIFMLo3y
	v3r+YNKqwf+RAm37WdxEh9MEPnToekiF355DcXE9QwujyeDujxQqfTy9B3+F0tTv
	6RKW3JjhDWF4LElnPw0yj7EkOoMT+S6xy6BDbuAsF0V3hgZnhIqtNUp9H7tyAJPF
	/qUCvV9QgHIX+tCMlFYFmqD5c5kOXK/IJkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797579450; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oSFx/GbOm5e4V3ms8rSYH+DQZeYivKvo/xCV3T2uJmRAYpk
	DVqV0NMc2Bi1vmza9iRSP2HEJ9oSQj6Uk3RhfNU1ei5Hx9lXL4XrA8nOZxhHIcZL
	HkXBOpnlN5TRWoJDvZbGwBJWb1etJyV5/1qsNAp+CtSh4ZvIte/sPhzKPJAmC2le
	0S1H8QC2pR265x/b4vj7XCFKJgOqIkIeMFcYG68QywIYzPTnaSJEARDufNlYzjhM
	b11Wb11RK/HHzXiZxCWppJ18GoFnI58cQHJp3Of9FIPYaFSGCIv1hk1+cXgkVixK
	riSeR41cM0qTJyWBvIwwiHKUhUeLdVVBfnRjxXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1UHvYCUmnoSeKughS97sTix4kSrH9NwJ9HxMSNRu5fA=:JX7NN7uFLLLHpaAInQhakUHEkaX3IEV9icvnwCt8qo0=;
X-ME-Sender: <xms:ueIka9qeu7hH8A75BfY8MKAfvMgKxg0o2E8ziP7jiZyZQO1rtENT_g>
    <xme:ueIka3F2ZGeNt3eCTZ3qNkskJHMaMvz2b-QxGS4rL0SiDBcE5BT5QvTJ2qe6rw9sx
    jcW1sGJFUGfrTX3B2EjjyQlOnqfYYewEHqyvvDA-BWMhTWQuYA5T6I>
X-ME-Received: <xmr:ueIka3n82apN_PqdJQi3TrSbYMVo1btYCWbLCXSXw3Cw5K-gmJvP8Hgu-AnzPTM_UMRw28CEY6uS5tPhOxRFdyn370urttvQyg>
X-ME-Proxy-Cause: dmFkZTELKQK86olFBuiSBLBqGFUvdUxsSJ8CSyvwPDbFA9zrsEreRnZaP2W5QJ5e1vUtgk
    K/r1YykmRNf3vC+MijHhoE347CnEnKuYCQsBn91Wi/RYkiuK4TdjtMjHipmUnKZ7zmT2M0
    lvs8W9unnUOxrNawk8Qke1+sln5CzP3YmwxVjOjhFNgat0CAjMS4VFuPUOa2/eNQa6d76O
    JVncF9lf7Bx5JA61mVhePQhinv8WhFqjFnHHV0c8S5ETzeqS5jd8RLVONgvFZ2+10fA0ee
    8cP8Fd7eeElabT6NbavaHB46fvLJQuJizMa2yrTfxNmgSQaEsb2zYoNg4BMJh0VTKdUvq7
    nJ8OfTdojFi8xJIpriAxx9bU/qegcRS9WeCav6F0nCqgI6B7oHrNSaDcUuBPhmP9Tu1kFY
    RfNj/vMpooL7iZIUpJhmwdJ8sx6QbV2P3QAgLSpxSASt/Gtk46A0ioi8JZsH9BINsKSq28
    WNNRZaq9RO12JhqUhh7A6XVTGX551pcplPC0wPiDsPRZ5Y66tZsRyqv9ps5eW1ZLysg3cJ
    ws4SKSnWG/Am4ePiTv7Qme/cvrnoiAbfC8vKt3gnKNlKsXNGy5qdQ236R5eCl7VThL+lUF
    9TXQLoR7P6TeA62Ye0fdquuGp5PAwnt0WTA+33+Bwd2FV2oJJAwIuO3rC7Aw
X-ME-Proxy: <xmx:ueIkaym5-y0q6hkBgibRkuG5fbr4w77fCve5EeAkf9aU3-vXKKDgWw>
    <xmx:uuIkawsotmYgT2yiFz6tAMgN6r1xlK-f9QaBzbSzbXAj4zRuBwU0ow>
    <xmx:uuIka9lvPuJaAC--PYpJ0hb823we-jh69YZ9Awj2rHdYQfS77NsuBg>
    <xmx:uuIkazuf8SQ8D2HE9oNNh6dcIJdOwP_jF2_SBkoOuJ87D5MGJVHjsA>
    <xmx:uuIka_J3e1RpHyMyRyTyx4Frghg_UrsNy2cSOtFVmO8ldncCRsOHUWGV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 02:37:29 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
In-Reply-To: <ayTZ8tTOk-Q0urcm@pks.im> (Patrick Steinhardt's message of "Fri,
	18 Dec 2026 08:00:02 +0100")
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
	<xmqqjyl7pgj1.fsf@gitster.g> <ayTZ8tTOk-Q0urcm@pks.im>
Date: Fri, 18 Dec 2026 16:37:28 +0900
Message-ID: <xmqqik0rqbt3.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> I'll wait a bit before sending out a new version to encourage more
> discussions.
>
> Thanks!
>
> Patrick

Thanks.

This is a tangent, but I was impressed by what a leader of another
prominent open source project, whom I respect, recently said.

He says that he has already been practicing extreme vibe coding for the
past 15 years with Organic Intelligence, and is not disturbed by the
recent trend all that much.  When he muttered "I want to see X happen",
his OI agents worked on the wish and delivered it to him.  The product
may initially have bugs and needs to be iterated, and that does not
change between OI and AI.  He has been focusing on building better
guardrails (better test coverage, prohibition to tweak tests to match
the new behavior, etc.) and that would help both OI and AI, but most of
all the humans who cannot trust AI agents blindly.

I've been thinking if/how we can mimic what they have been doing, but
haven't come up with concrete plans to change specific things yet.

