Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598338;
	b=z49uTo9kNi1SKdoXi9xYxXMA/jn9i2cDJdbaYqnZnQnwTuOmZVPk+oFsZP56lB9KMKvT
	 5QMcdrXUSvUlGyjhOTe6byEyql9bV2r835fBCIhBI64uG6sj+jUpQsWt99Ujz7TEOB+mS
	 XB7ZrMqEO8FHJDFIRuNjGFVy04hM5KRlzyBjXpKJ+IEanmLLt5ah6AefsX/2ONaYe/Cqe
	 sYG7XSzf3h2W9W9R0WohCChego3rJpa0RkN5j2XbRkS2uGesVrLtF3b0ZpJC3NrjIwg3d
	 cY3o7NE5nU37tM8Ac5Jlnqdp5GTy+4JIQl5O1kyQW3c/rnwYafwrKUEqMtkHws0/bCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598338;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=TvkQRpqTA3uoP0fr08tnIeZ7FksAAwbryQsqld84tA8=;
	b=DbEFdgaw4io1wckCfCG5MBl6PB3UQwPTY9HlfaUWVRyWr3MeGPOCHh7SFz3V2ZGepvuz
	 05miUC/CZT4NxBI/XWD7fRZl88ne9VsJEoTJhtKXlMAL5NU9fzMna5fWK+zopgZrh7Vpd
	 yBImulBmeeyud0VAw0qjiJSawr52ZndcdEZUKM1wKXisQ3t0YLujNjfuYFKhzOe26+OQj
	 kDpQl7yCC716imORdEfQWozc7ItxogzFBG0XsJRdkGD7m6VDoLPrwhAr5c0EjsO5KAxLQ
	 NV8bNEFYW9DK1KoHV+Z2rDj5Jry7Ti7oyVcnLZodtbcBVXErQaYmRa24eOUeIylN+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sGVPlSrd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rlrRqhTm;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92BD606BF7B
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92BD606BF7B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sGVPlSrd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rlrRqhTm
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DB937140014C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:36 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Sun, 06 Dec 2026 18:05:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598336; x=1796684736; bh=TvkQRpqTA3
	uoP0fr08tnIeZ7FksAAwbryQsqld84tA8=; b=sGVPlSrdgNnWhhkfpg6I9MMc4j
	fPicT//HAt8tY8K1nlBz8tTtitsBBiuynRRJ3ERisAmm5HXeZd9cQPKuPMvAbaJR
	DkX7Ws37ORzm1G082gFsBXGQpwBBdTi4q5OVaYXQUhRA5QDSwNwacaoxaPS9bEeU
	+pJhS8cdpM+Kqnf9jN4YHMjZUq1n1EhSc3LIRt5AtgafL9MctWUdeWShHF9dDwun
	lJpeHu+mJnAHRKQo9l6gtYb2+kuODS/Y/WT41PUUhGjV1Pi2i3xyYzqhGLCXN/pH
	G1+VHXbI5GXlMp3GMBUCf2/b9gHxZQRppbd6LYJe0SC6BljMarOHEFT3DFjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598336; x=1796684736; bh=TvkQRpqTA3uoP0fr08tnIeZ7FksAAwbryQs
	qld84tA8=; b=rlrRqhTmN5s7I4mj8qaLBCiClp2ac/LGYSZRztASURo6ryTHMRb
	XE879mUjhFxR1jXZZGypbhRJYB1Xv9yQuzvo0hBPkXsPlvhaUNeCTDxjvp1rUHpG
	peWD1eJUsKFZXhtmeH8whEjdCxhIkOP8IWgQQ3EzlJuDZYTXEyhGECXAN3y+fKYy
	jU3EkvvrCqKlgapbNOGA6N4hxYu4K6sJHeE7rn+FWPOpv61No9LE59NOYgpU7g3F
	HKi0V2P06vmgPk9aKXxPxymTnrHUufkJOBVz83GHBh4gZSCari0oT2Ei6GOnHt4z
	/TaxJ2xqaBX5sMXAyLSfFeVoL0aRmGBnzVQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598336; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cD+qEgAVmkuTIRYHY3b9aOs6nT8tPLj6lNHS1udyjRcISYL
	rvQj7R7UHaFJDBM0OsMmmMnIVuAt/wVkgfo8UkulWdqDWcSMXBABcOEWl6yS0x89
	OaybzqiCtE+P1BuRrFywFJ5SDERKiNvsUMIb5OfJFKHiiNZqfOLlYPV8FCTOkNsO
	tOOn7yIBBVCr5hYgwtyhaU/jevb4RXOQjtM3GYyMSW6ms+T0LauAw7ccrnXoh9zT
	SKGTgRF4a7ZcpD/ljijQQRRMOq2DlJRqDUBvOMMXOQ7uZ5tH9qEXOEhYk9Z0jClq
	08oCYut2mM3cM/aiDL97ibbeghN4V5xli/305Tg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1N+Mi4dJB1/h0KwxKyqR+4d8/5MK9ECqhMOWdYIKIyE=:FSNfflPF8hLinbjk8UOA6croXdvQY48zCm+MBesC62Q=;
X-ME-Sender: <xms:QOoVa-RIK-M7TRJQ-9M2W3KjEPkfNMxX_LAmnBQNSM0FPjuTItjHvg>
    <xme:QOoVa7PY7Dh4nV49zrW2YJFpDt4ehv5q9l0iQb_GWdH35MsvjIbHopbmyoJlWHz6X
    tqp-gbAnq0MfWFcmnFHq7BLOWQpIU9hV7lrK3Im4j59LjJhLyHgFg>
X-ME-Received: <xmr:QOoVa5MeCzvuWOh0z_b4yOSaVRLWfs3VLcYXA2tJ_akC7KchdXkaagi-8A3BcSy8ubC1oB7AS9V9ELXA34UQvkPUOhiWl-oELbfd>
X-ME-Proxy-Cause: dmFkZTFDRcS6F+XcxY2HuVaHrDgNAdEWCRgCt1wLeupvxY1v2z1FsKIAqswigFiisCbiRe
    aUD7LmLmnqxu1E89YtTEt/SSEPUqeNxyUEojhBi1QVHsmnSUGkOhJHRaFk1fBNQQ/V/XJy
    WSqIRzuCTMuEzR4phOvSBdBCt19PKr/iz7OPKUTkdHVuHr7Va8ULns2+eTtuVx+1XtaTlA
    PujEjLUfTgc0vpPhL6utFqQYYENr6KMWAjO7cFSaoWdlRTywYeSkSqw4RlQE22PpDG2fpi
    H0DXI28Cy63CX3vANN8JBGUfStk3TXBp2q8al2JUFXysgO2RaN4EhVOEgELNwAHQOjCvHH
    D+7bC1F48x5LTIAdAahRb10WHbtdRsk9Md8NLYY4MfW/focy+HRInTT1aCveZpIdrc3usN
    oFwKs2C9P73wTKlQ6aUMbV255wVs8yvWUbepyre6u76+l1yAaF7JSCl7qC9YXpMYjDSW7R
    LhFlbzAz3EX2NTwweLccEDdpfg3gzGFtdUZE4igeJhNZDj0FDuAUQLHWwjyy9lA2G86ol+
    dI7oRbDeFeUnIeRvMIYsYlzQDHLI2WQPBMiWm3TNTcDr9k9kNZcCAktYoxDevteazIBzf9
    Pp2na3EsAwftz4fXhxpncWsfPX3S3S6dyjsDJ3XMyV6XXXfrczBn8ag03CsQ
X-ME-Proxy: <xmx:QOoVazuagrOK09-AzYubLxPOqbfCOMSObPdiqCBA7CrGHU13fddcWQ>
    <xmx:QOoVa7Uo8ofn85aQJl3A9SvoYmpIdkCU7YdXpMoCzlVOKdPFVGtAfA>
    <xmx:QOoVazt0G_p6Y013CL8d3-CmikQ_H_EsUgz5H5KLnBGUOuzZtHcILQ>
    <xmx:QOoVa_WIVOYGbscZjW4Jni1o6PQ-oWHb_50gw9VYSriN0WEqddGeDg>
    <xmx:QOoVa1aEnRts2_-SdTdXPlHfJY7hcktoaFgnCfbMT0gkHegDjbWe6bYV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:36 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matt Hunter" <m@lfurio.us>
Cc: <git@vger.kernel.org>
Subject: Re: [PATCH] doc: gitignore: rejoin related paragraphs
In-Reply-To: <DN7KWQHLF7Q2.84SK0XQELPSU@lfurio.us> (Matt Hunter's message of
	"Sun, 29 Nov 2026 04:15:01 -0500")
References: <20261128071613.3386188-1-m@lfurio.us>
	<xmqq4id0qlze.fsf@gitster.g> <DN7KWQHLF7Q2.84SK0XQELPSU@lfurio.us>
Date: Mon, 07 Dec 2026 08:05:35 +0900
Message-ID: <xmqqa4mif1s0.fsf@gitster.g>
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

"Matt Hunter" <m@lfurio.us> writes:

> The thing that got me to prepare a patch in the first place was the
> jarring experience of reading (5) while bullet (2) was falling out of
> prominence in my brain, due to being multiple paragraphs up at that
> point.  Though, your suggestion should make _this_ better as well.

The rule before the trailing slash got in the picture was a lot
simpler to explain.

A pattern that has a slash anywhere is relative to where the
.gitignore file is [*1*].

The trailing slash is only about marking the pattern to match with
only directories, so it would not affect the above rule.  But
because we do not explicitly say that the trailing slash is not
really a part of a pattern that matches the pathnames [*2*], we
ended up with a rather awkward phrasing in these documents.


[Footnotes]

*1* You can draw a distant parallel to a comparison between
    "bin/hello" given on the command line (which only checks the
    ./bin/hello file) and "hello" given on the command line (looked
    for in the directories listed on $PATH).

*2* An entry "a/" in the .gitignore file matches a directory "a",
    even though the name of the directory does not have a trailing
    slash.  We could have used a different notation other than the
    "trailing slash" to mark a pattern as "matching directory only"
    and it might have been better, because there is no way to mark a
    pattern as "matching non-directory only" as things stand.
