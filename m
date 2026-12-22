Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970194;
	b=GgZ+Zh2kyYog+N52Lw7utD0Cx4r2lUhtZHloUTIL8Dji8sVZqBPBLcLYsL9p1M7ArZaz
	 UbE0wrFdmKpfGCnN0V7HZy1l4AVoqwGCP8F8nbiVXTyvNNTWMOVkCzhlRPeGOVYbyh+yt
	 i0RkpsHJCMCzbD2nLM+rjix4KIqxyzLyBbtjwYhzB21SOF2g1jUmJTnYLRqLHbkBIRIQ3
	 Y6/VewOdMaU+cl8jXO/dsbnecsaNBiurwlKl9zpTyZApNhbGDrAv2bk1dy7eyYx6DETTu
	 iTiGfvI1XFuM24KGaehdC4punZPckfbGpbkA8I2OEYhxlumQpz0kvIrDENrpJJA79hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970194;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=nmsL30wq/nCRRlBabVG/X5kwaH6a4IgP83aNw3ze9Jg=;
	b=FFtx7Dgx76mpgppSzqet4THt9yEKBV6AusvHoi6JjwHUAo31K9tXvuYnsR2Bg2+BDpWw
	 qh1dvyncX/T2vY0pLJ1ANmfWt/cZDW2g0b0Rs0V8Na0Wv2JLoR0KwRaVwCFgGA5XtYb82
	 ENRhcdq/lE+niJUZnwj2jJrcgYaVrXcTDz/kmuzBk5hgMOUvnd6QqcX47RuPHl2Ecko2M
	 AWJm15kKKOmMUtBei11fJSM8B7YxoL0j/dXDeRXe9T9gy9otcqNOhPbqc9W14HYbZZtdj
	 igff1NPTyrRe3G51NZlYtnMbhT/bGs2b1lwYtYm7FVAmls078EfLazXI18DI+He/evQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=fyBKZ3Ns;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IvfkWxLN;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4F0606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=fyBKZ3Ns;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IvfkWxLN
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.stl.internal (Postfix) with ESMTP id 8CC731D0018B
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:09:52 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 15:09:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797970192; x=1798056592; bh=nmsL30wq/n
	CRRlBabVG/X5kwaH6a4IgP83aNw3ze9Jg=; b=fyBKZ3NsLNIB5rjfEr3VVyBmb+
	O1OuLAUAZjoKSv6CJG7esKzVt/JXaVqccnQBqa0NCYOKGZQbB46mdTNgCAIUOcsR
	0s45sSzebNul0Fw/MtLXDKdY+QhilHhiJZctC+9+k9nAj7iiogdlS7D8vFojEnjg
	S6btcQ8LqBHm1uWJO9Am+hNECz/z0B6cBH3Kt7VqjmjGsPJuJ8w7pl5tDChGcczl
	rOborBCthjy84nnpW8vLF6+I3cz5kGHPWwm4dIx/2H/8UzjCQ5TszwX03r4Z7E2N
	CdC/DbOk94RGtBu0I5Ljp99vj+T0piIWlUGw2o6WkwGfc4egBysTKi/oEzxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797970192; x=
	1798056592; bh=nmsL30wq/nCRRlBabVG/X5kwaH6a4IgP83aNw3ze9Jg=; b=I
	vfkWxLNvxruZJveER8DGC6IZdLXeBd7YPcpfzHxtLOtSH3OoqSVW/54/3nnAqFph
	+G+FaAg8QDPxUJkG1iO6NcjukdoWQq0g9XZlGQII5cQqnM41q/Mh/xI+tFMDbjke
	cyi40axRpEEU67qPj+UhTKwsoISk4RbPylCyTy6mKUlRPnCwRGco7SO2anQQKK9U
	5DCMxEW1CwYV7vrsbtt66cCDB6mOmHokL8vuxu49/TT0aYZ702Q8Y5VBuk6qka2h
	psNpGgpUnvydxrUBcFRUdlzovwckJARELQpOptk5aaq17S8+xwRxt+xyyLlJTqpe
	jgCccehBs27ziWB2mQE6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797970192; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nimAF4wDtZoMPXnGyQPDL+ooicTgx+aRcpIxnmy1AlszdNo
	0bYwbKy0lla2kapzgBIJss0wWjJ7anSCPI7rSFUxiGQrHakSp4p7s4dXwFbgDwxP
	rVohtAwG8P5UiSVLxte4K029eqJfMW7HOTRSx4WJ/BCSoKMiTu3oO/WXooQL5R3+
	Ong92R9+/w01556SVAhFFsp3a7c5gPRB4x+5Q7fCmYIkw8NmZuwMdRZqvIL3CvTc
	DVcydvyAOLnjpyLwjiu0vjU4jVPDcZHhfIo5e1g+T7NWykL0KydRRVLgzWpGIt+6
	t8/0xVHCkTN/pTiGzzOLml5plhBZUTlSTQa5WAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wm+nGcHaROkPm7wOO+wZH1xtCgdrPWlHbFYRWmI+eA0=:IQ6TjSgqmS83zAfWYueIabW2K8pyqs1hBw7vuksRVQ0=;
X-ME-Sender: <xms:D9kqa3X9xqrQN0xMdLh4DINoN2zUliPOfuHeomfHWIYe5XERF328lA>
    <xme:D9kqa6bc23d_-1IDIdp53IiG-dC4RIt2adXpOzaaLdPuSfwE7YupNX3PXna0hNgaP
    4_5bR9Ih5kz5GIOW6VoysnDmMvh4EDNnx5MZKp8d6mq2Mw_cbNLHYk>
X-ME-Proxy-Cause: dmFkZTEDq8L67O/51+d06ohJw9nebKjjjmoWcDtOaVpPZmUyRsRQr+E3PlHJmN61p1JQFA
    88IlKQQfVOR7hmZjZJY8qsOqaE7Q+oI/oZ4YZN562VgKxIlOHV0AsrwBwviARzOf6wImdF
    Egc73MDNjjl4qpUOjqQnRLqB72Zx5cGJE+kRow3PP0REotm2xafUa+NokCxWWx5V+4Db4l
    9Bd3x6pBUI1vzJkXw3tzzSPuGBwnmZsT4wrSvJEvqYO1xysyN4qgQB4cJK9hMRwk8zrCMT
    HplhyjLAAressz+gI3WdyRyVTk/PPDEg/4ndTGHo1Ws+Evf4Pbohf5vTVF/NroqtoFATK5
    /vVcdN5XTDuRJSF9H1tT7kopjjGyV9/qGhvmgYlwzb+h7uLRM5z6PSWKms0O5QtdC9gOkB
    mvgVd/na7Tv0TXI+aGwFJzIpdZIxzrMl9d0Mo/EhWXfRYeVvZB+TP4TP+FQ5bbuhxUn0yw
    3XLIzJLm71uC1XCVGS55Q70hN6y1DhT3znAblt624QaDeR0QtAB1e6XS+0D5bcjUlKGWXR
    aszh5I3CyIGb4xlMV09fsN1g+WpOAQnvDxwi1GcRB+J7EvP9UTRKfj+MP+k2Hlq+X1euv1
    7CrGCTWIAduaVwdWY6c+BVVW2aK2JGNuhidc5o7u3FENvVoffff6kVx1TddA
X-ME-Proxy: <xmx:ENkqa2RUc4BwPPBVo0Rb6QXIi8rjvqjLCk7enXCZNchum7hLAv8ZOg>
    <xmx:ENkqazhK57seesz02Uj8X3Rmiq8bvixVsuFs8lI27TvZlngCLGEy4A>
    <xmx:ENkqa25lKjSsnwdsb-Yu4y3wkLi7i-pId48ZzDB5MknChoEilO5aOQ>
    <xmx:ENkqawCFJz3Ro1mO6_ecUFcUfdODT8VRavXq1lB0dyA9tt3Iqt72mQ>
    <xmx:ENkqa6qTE-yO1S6ZcqgOmEuhx6SxGdkg6ubkOgaBcVlb7HKu9FFE62ML>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 93F0D1FC0092; Tue, 22 Dec 2026 15:09:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:09:16 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: "Junio C Hamano" <gitster@pobox.com>, "Patrick Steinhardt" <ps@pks.im>
Cc: git@vger.kernel.org
Message-Id: <2db0dd13-55d8-4aa9-ab4e-e85845ff09e8@app.fastmail.com>
In-Reply-To: <xmqq8q1pz9pj.fsf@gitster.g>
References: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
 <eedebc2f-cde0-4eb9-902e-e75f81ae0da8@slotsi03m44> <ayJO3_q6dfaVtBwp@pks.im>
 <xmqq8q1pz9pj.fsf@gitster.g>
Subject: Re: [PATCH v2] doc: document gc.auto fallback for maintenance.auto
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 4:33 AM, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
>
>> On Tue, Dec 15, 2026 at 08:58:10PM -0800, Wolfgang Faust wrote:
>>
>> Please make sure to reply to review feedback directly so that it becomes
>> easy to see whether you're going to address the feedback. And it ensures
>> human interactions on the mailing list, which is something that we value
>> quite a bit nowadays.
>
> Wolfgang, just to avoid any misunderstanding, Patrick does not mean that
> this second iteration patch message you sent should be a direct reply to
> his review message.
>
> What an author is supposed to do is
>
>  (1) Send out the initial round.
>
>  (2) Receive each review message, which would start a discussion.
>      Engage in the discussion, with e-mail exchanges on this mailing
>      list, to arrive at an agreement between the reviewer(s) and the
>      author on what the second round should look like.
>
>  (3) Send out the second round, which should match the agreement of (2),
>      as a reply to (1).  Go back to (2) and lather, rinse and repeat.
>
> See Documentation/MyFirstContribution.adoc ("Responding to Reviews").

I was trying to avoid noise, since the update was very small. But it
sounds like that noise is useful even in small cases; noted and thanks
for the advice.

>> Also, it would have been great to add a range-diff so that I can see
>> what has changed compared to the previous version. Like this I have to
>> manually compare the two versions to figure out what's changed.
>
> Amen.

In this case, because of word-wrapping, the range-diff looks like:

     +If unset, the value of `gc.auto` is used as a fallback: setting it to
    -+zero or a negative value disables maintenance, while any positive value
    -+leaves it enabled.
    ++zero or a negative value disables automatic maintenance, while any positive
    ++value leaves it enabled.

...which didn't seem any better than just looking at the two paragraphs
side-by-side. Possibly I should have manually created one with
--word-diff?

1:  1daad3a7b8 ! 1:  c96410a8d8 doc: document gc.auto fallback for maintenance.auto
    @@ Documentation/config/maintenance.adoc: maintenance.auto::
     	to true.
    ++
    +If unset, the value of `gc.auto` is used as a fallback: setting it to
    +zero or a negative value disables {+automatic+} maintenance, while any positive
[-value-]
    [-+leaves-]{++value leaves+} it enabled.

Or maybe I'm overthinking it and the regular range-diff would have been
fine and helpful.

>> Okay, so the only change here is that you now explicitly say "automatic
>> maintenance" instead of just "maintenance". With that change I'm happy
>> with this version.
>>
>> Thanks!
>
> Thanks, both, for writing and reviewing.

And thanks to both of you for your guidance and suggestions!
