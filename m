Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320946;
	b=2UM3+38qdXh7Lf7E0HtfYt9NyXxWEQrt0g6F/ohEuoJ4LMIkzP1q/odCltv6SrRTOIuS
	 lv66FZfKUi9gQY5zv7CIGpWiV/f3zDX6r221LpVY73sWUFxf94eE29YkDzZID44abVcsq
	 pPsK/thY1R4p12TTQiEcJ37jZaIqRfkAoh1h9LaXIoKvrU08UUqqZRHzYoTGgFlht2+1q
	 nUoJo5dm+CM5Bd8SWuwpoQTLvcLQG8GMckdioslvlcEOmFbqbqWM1uMNvugXhyY80tOJ5
	 Qk7ad75krZRSgnrJwm05ohi/bY4UEtm2fVlzRboiT/yRJ788oIQ2NtfgKBmvOZJ844A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320946;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vdaaI7EIKDnhQ90lDKJmnienbXsDQ0+OAmb6g05DPRk=;
	b=fn1Il//vxRfGuXbM9cu8Z4U+aMIHzVKxI55VIIFFda42bqU2lJwCgW0if3oN4xkr5Q3T
	 5FBvE9tz52m3v9LPefJaU2bd5AvmvuqbnDmHo/KH6lkhpBNfsLcoojlOhEDhDis/DqE1g
	 aS018ow0rkUCszXq0W9pkJ2lm9mX+GulV9cyLxAhmw8FBnEylFwTCXtVqlhkLCT4W4xJQ
	 A3zE1HJcl5KBwoWtR8mYWhddLzkDdvCXQhnkM4yzJSgL6eFB1Hr1mlytQ7rtArsPbUNCk
	 Q0EGa827d5GgRYTPJ61SbS9Q76R4qI+iTb1OLoUPSm6ntsj2Z5/+7scYJ3WSfkWvIEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JiBOry5A;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="VRSUlkH/";
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40308606A321
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40308606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JiBOry5A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VRSUlkH/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 6D47DEC021E
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:49:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 02:49:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797320944; x=1797407344; bh=vdaaI7EIKD
	nhQ90lDKJmnienbXsDQ0+OAmb6g05DPRk=; b=JiBOry5AbbvIf5h/JKjpflPNty
	fQ0TqzmSkx7eRW5nIgqGNy1jCJ++5q0imLjnZhuo9TJxHi88ye3VdLR/zebdcunF
	LBPa0fsBx6GjhefnIq6Hw8MhCqFvD7mW2k895cW+fyMptp7dFQM/1BjJLFFaeoLH
	F6Ee014VLVwBxxbQVfHqkFwWD97uR56dmHh3TAqNlHLMSNN1ZKW1BBeDVYeFZrDI
	zVu5Vvk+HuGydazy+Tsgvre25+UD7C54XFwyMl0vGsFEoyiOQVPiVXEPHAggEVAs
	IGQnshgerL4IxozACooPBIH92Ss37MNnfhHLR9a/en9QT1RkmrfIq765p96g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797320944; x=1797407344; bh=vdaaI7EIKDnhQ90lDKJmnienbXsDQ0+OAmb
	6g05DPRk=; b=VRSUlkH/bN3actL4/K9L7oQh3LIBbsKbTT70VZizdeu5CbFZsXv
	pNKB+g7jl9fl5bsPmpwthrN9YbCdpwMrjjIKHMJKVh3MgdFKeJ8mfSIwHBQQraZg
	4Uvr+JHK0/xFfPZWCH3E1AgmDIm94Ssq4ZOo6lvVkNp9DqJpKtE5CufJsDvAytTh
	VD8L2GJhW5dnX5XqyDUdovp2znYbFE37Cmp8VoHv7npbaycGOBgMGthwE8WV7HfR
	1YPUvWl1MKmo3kC3xxCR7pBxhl1fke5lB8NFO1qNkdbQfD0eRspsqYuRAqJkMm5l
	OaCcAYDqCzxDXSxcyrDxF3hIlrNJe5K8vxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797320944; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:abT7ZAfOj5ufHNdrGyI8ROPqd8aTpdTZ1hqB6fuK/igRyBp
	vImcac4SxqfbvOOfwgKy+4pEJtcoT3VCdOCE47L6uRGGXx7fPbrRze4Hw2uJUUeA
	CeSjN+jrZOMvTwsOMHP7AUfYJqIMIVAGbGS6Z8lQtsisAlo7f2TlNHZjodkX/DhQ
	Iqx1b5FHtZ431NKamIstX8f9bWxVAZYvjuLzOZfMYHv3fpvPbCw0JZIwPVl0YHDB
	NT2KiwUrIXr9oGfZfE4wME57q2GIOkXgs1QRRdpN6F88ngmfI47L9s22pjc7zAmI
	azFiJVfIg01HwWOMrUnwFVrd6sd7keamJMgTbvA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xvWcsmRYD+grgXujAca2S/2h93/sRCTzbpacSrF4o0E=:MndwRJFfsg/PLYUTOZrEwDrfXSkXJAuVB2ivTK9AYFQ=;
X-ME-Sender: <xms:8PAgaw1_T3oIk8AlC-n5ud0Ez9oNkucJCsS7A-dxE51v-udG5ohRsA>
    <xme:8PAgax-tJwGWLcTBch2_wi8OMlV-SVhlKQ2ieF5CWVUx4MEK5SvhXnKCRApMm0Lqq
    kViout58HWD04sfRFGMpPaIpNCOwfANyiWCNwL9L2WpzkYYcSienik>
X-ME-Received: <xmr:8PAgaxMjFUGgCl5FcK5lVMMyYr0zW9iDRJDGTO8uu-Mds2O5RVp9DYl8D7mtUrkiPTLEaAg>
X-ME-Proxy-Cause: dmFkZTFg56nlynRhImmaIuj2QPjnpGNUwjzqRywOX4XRNMowGTM51qcIGF+3v0drQyDEfN
    iWT/I+6XYpXXZzSe9IiHuQo/2keBzGeFjSR3jkpnKT5Wf+pJf2zlouvis6o8hNsuyIuDkJ
    h18YRk41/i2vRUiBiTjZYboNUQ4aOb8Ka08vs3rawmxI/mOrsKgtXdulRwMWw6qeCR88Ti
    ponSW82b4GM6IR7OqtCZbvk2uSjK/hV3EFHbSRuXw9j7dti/xoKgyD477y5cYbDlE/HAU6
    L8W+/XasALnIbd/l/gwyoE7KFkwdjcLIfcU4hhO838iDSXHGeAHCWfmnOumGSEFCIexPqj
    CWoBv+bmQDGxyhaW8ybP5GJjOa9SVc5IJTHO7HxhYlZ1HeLkrGIsf6Anahg8QVN6QBlBOf
    FDsXqyaEQsCxI50XTO6SaTL8yIV8KX4B4SquMV7348s6HHjVy+kmftA/vqfAxWP+NULzjM
    jw9s/NwLo3Kz0qiH8rmqiTkZQGXZptLrVe6xeMqZeRSlg256vHhZZQEidDcFyYdfQKYuUG
    OF15OZi64xvGPalOJ/H7ZOxjDWYXjfhx3fv3B9xtVuIqeyBWHgRm3VfpOeLs0XVyEA4K/j
    HzZplbQmvJykWWZlh9fWew0JzUVM5SBtHoO1RmhDElstjSDswzwHtkxJ89vA
X-ME-Proxy: <xmx:8PAga1crqAiC5sGNSdN3hMJKN-vs78KAKwfuGYORM6n4na17J7iieA>
    <xmx:8PAgawVb1GEtWycZNHJ9dhQbPRWcAVZpyPIPdrvxzhAkMVAMzDD2Rw>
    <xmx:8PAga9iYybMgWOBjVSYVCIQDrRUSpMtBTqgfjZDSB_x6RXAqDxWzAQ>
    <xmx:8PAga_9rgTkO9rwFmrtCstVanazPE0zG4ll69RFwyBHjTjGLuyM-Jw>
    <xmx:8PAga-Wl3BR_GWSWD9gebPv7EgbCs0FlGrmCyV7xcAhdAphmp6NgmKmg>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 02:49:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6c4ce78f (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 07:48:59 +0000 (UTC)
Date: Tue, 15 Dec 2026 08:48:55 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Abhishek Agarwal <agab0323@gmail.com>, git@vger.kernel.org,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v3 1/4] parse-options: add OPT__JOBS()
Message-ID: <ayDw5wdQMRklZeat@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261212115016.213564-1-agab0323@gmail.com>
 <20261212115016.213564-2-agab0323@gmail.com>
 <xmqqa4m8haaa.fsf@gitster.g>
 <20261214035521.32869-1-agab0323@gmail.com>
 <ax-tNlugAzkAm_qQ@pks.im>
 <xmqqld5r3v69.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <xmqqld5r3v69.fsf@gitster.g>

On Tue, Dec 15, 2026 at 03:38:38PM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > On Mon, Dec 14, 2026 at 09:25:21AM +0530, Abhishek Agarwal wrote:
> >> Junio C Hamano <gitster@pobox.com> writes:
> > [snip]
> >> > I do not think it is a good idea to allow end-user facing set of commands
> >> > variations (i.e., 'foo -j4' and 'bar -J4' are the ways to tell 'foo' and
> >> > 'bar' commands to use 4 threads), but allowing some selected commands to
> >> > say "sorry, 'j' is taken for something else and the users have been very
> >> > used to it, so take only --jobs without -j" may be a sensible escape
> >> > hatch to add.  So from that point of view. OPT__JOBS(char, int *, const
> >> > char *) may have been a better design.  I dunno.
> >> 
> >> In v2 the macro took both names, and Patrick suggested hardcoding them
> >> like OPT__VERBOSE() does, since all callers passed the same ones. And
> >> no command uses -j for anything else. The only other -j was the one in
> >> the test helper.
> >> 
> >> If a command that already uses -j for something else wants --jobs one
> >> day, it can still use OPT_CALLBACK_F() with parse_opt_jobs_cb() and no
> >> short name.
> >
> > We could, but it feels rather awkward. Alternatively, we could also just
> > change the code if we ever require it to be more flexible.
> 
> Yup.  If I were designing it, I would forbid changing "--jobs" by
> hardcoding it, yet allowing "-j" to be changed to something else with
> specific needs (like the test helper), by giving OPT__JOBS() a mandatory
> argument "short-opt".  Most everybody (do we have 3 real callers?) will
> pass 'j' while the test helper will pass 'J'.
> 
> Then we do not have to even change the code.  The point is that "if we
> ever require it to be more flexible" has already happened in the test
> helper whose 'j' has already been taken.

Yeah, fair enough, sounds like a good path forward.

Patrick
