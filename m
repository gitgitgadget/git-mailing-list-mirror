Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807664;
	b=CgxuuVhFQmJOsxHAtjCBLsg2ls/CR1VKW4wjfMqVwngQvTnyLPhhFqDidQSQ3X5gW3jd
	 9lth8yFbKNQ3Uv+toxgtuIYIzk4ToiN9tnh1SasZ+tUAQsMbmXk3yPlAAYFh+KZYsKkzG
	 ywqJmWKPUte+j6AJlO3yMc0BH9a19zS6BjGxvf80+s7y0ChIPgQTv0H4KshXu9K5nEZ/2
	 yWTCgWsR2+hYGfJ4PpMA2DXE7jECGtaFTpHvcOjbNkX/1v/GTiywwlpeZALr4cz229C40
	 mNXFZDUdMQl/gXQ7N3HH2ttJeTcP7H11IgNVUpfSHrTESkm2TLwyob82pB9SRmcTZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807664;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NUBTFZM0ihnjNfPNUY8FPmtFYu3ZmOyi/KiivrZdyEg=;
	b=T9W5GdR8xB9bGhniEBuyDd+Oh6LndLURIHGYuOdwCUfXh5/5OiJCaqlbqKWIVRuHuDef
	 4WruzVl9Zlm8aj3ZPS7xBxBgRv1of/Y9/HR62bttNI0ftNkT+zZb3Gf+IvEK/rcudtqqx
	 3uEEeUCr8Jj8jVyTPfgkqcd7nXAP2rV8nHBhciQUjdr0awEz/QI3M466RYBP4mH+1Blfa
	 rVuJiT31LPRkNhxBHjMgtaTCTYKBIXejl/3x0+Vj+xEsjnGQBdk8DIUk9nSeH6LczHkus
	 hTxmL+XCQl914IT/msz1lYf33MGxG4zN2R176+dJIRmgTLinxwWlyuHD6czpUh6BxPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CFupav+1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F7ZCv8fX;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C7B606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=CFupav+1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F7ZCv8fX
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 061951D000A7
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:14:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 04:14:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796807662; x=1796894062; bh=NUBTFZM0ih
	njNfPNUY8FPmtFYu3ZmOyi/KiivrZdyEg=; b=CFupav+15r7fC6X6YTwkT1sZft
	f/VtPvTYfSMp9zl5lXRbtVFCeYja5uA3D+C05Kzh/PFa9WBrbqiySTlvGpnBSUrY
	LWaRR9hJBruTmC0PgyHTISxeHoRgjcVqWSW9i0DcP2BTbVJKZWMWQPbODfM75OPy
	ul1lWeXWMFVjeMW4zJyJMI4pRlDNFT8tR8QjYOW0RGPvZSgyyEVHcFLzMnSsCdRh
	r4IkWA9+o8eS7tPxSaYjoW0dgAEU/efdlHUkzI/2WWkeT9ye+5OX9XuRcFqWAv58
	KKZLolRuViBRlhkzm7/qtuwsFfdbU1ifH0oLvFdjk0sMzvSo8nGYv68xVQKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796807662; x=1796894062; bh=NUBTFZM0ihnjNfPNUY8FPmtFYu3ZmOyi/Ki
	ivrZdyEg=; b=F7ZCv8fXQrtrBLRS1a7WVILbyXcbL7nV0Qzw0KoGyQ7DShBi085
	1n9XzAaqPeGnUbnTCu6wJ7HPHg9ICMEMa+r0F3sX8KqF/D/iOEwXCCE4oDYTltdf
	yrHJvdpui2hNndoZRF8c72Eob2ub1o9VOIT+QNh7vuxMq1zYK13QfcHN4Br4VX+H
	SU1yQ6e4MlTJoRr0chLNXxDCD6ZIGb3+RyJ/Z9ejE1CIvwdxk83iy/jCavmKX/IS
	cw522UOAjS4Togsa8C7PLKc8eRfPgMTHqWnxaVWnthO/HlGXG1Gb75jEGZe8YSWG
	yHQs6EPpJGN6WgLqCEVkD1B3VqkcLQMn+UQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796807662; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:K49PM3XdXx/IbwEC0DILhafq2qousBwxswYuX7fnihAa3hZ
	mqOlznUnpgWA/DoARU7XhMYM2dD4h9+PuuhynWtj71YPFSXZJGyRZ2mwkOCE9ROS
	HHAa6H7olLf/EUkoiFdx7AP/SJWGBwRwh5zsAMbUArxnn/OrLazyHUXmOJ2KEIs6
	ks5LHWQDBB7JiYt3mY4l02T8W+tPbYovKeKcXAe/qv5UXQJhlNFQuszGiRN8R5WY
	A1nmGs4AY49DZPCL8BsC6plBhIXDw5ZAzlkhsD4OYdQj3wkyQSICWnlD2XUKeG+c
	ftNcikv6xK9bUAlbPJmmpD6ReSrzMPIjV6awpuw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+xeWGdIcr14TtdLoLcUgsUyg7jEswRgdVCupJU3EouI=:iRqxSfr0XTNeRg268UYt5XqpZMPCNXCboF6W2HsDGD4=;
X-ME-Sender: <xms:7hsZa950Kxd1rcrjcBdfCScz1MPn8zH_wg8vMGqd5jrzfp6U2357ew>
    <xme:7hsZayUu-tprTeVshbJ2ZIPOwzWM0S4wg0Rq4H1hvlhqCGs0JuLTdpT7I93LFzQLl
    jMPBNn-eZUPLH6VKVd-oRTazXafcGRL49vRgy1_MJ1GYsXk1O9Dbec>
X-ME-Received: <xmr:7hsZax3slNYbnVVxkkEqXDnsVlw2nejEwnM3mhgGkfYJ5jof6i-T35PuC-e9OGY_JV2Y6Q>
X-ME-Proxy-Cause: dmFkZTF3UzFcPrrPGJGfvXpKqP/w8E0nETUt/hvbT/FUNYSTWL0UBpt951lRJ3Q0EJIRxF
    39VtGiGhGRb5sqVlzckFCw+rzmcwrS8PWRG9Z5pZeyFI76roDVY5m0qtng+vEENghyNLpE
    9meUWwqio/bQO0Wf8MofyF0xg3K0dywFl7yeZTvw73+7cd0takKl7gqmq2Qyfzwe350Bu4
    2fbyKYB9PVbHR8dd6fAojdupLqtS06KlB/+3ZP6yu1Y8/2VLbTKPE636y8nCDK+ho+OhuR
    ye2lI+b2nKLvU6EX5wimnvAw24Kki/vkqfBl80vzgHeeLf+sR2KvZT6NvNCyMxA+ZMSUMf
    8zaOCWj+g0qHoO74eUwckRPIemRGOwD/bj9UwP9HbbJnqVcI8+fzMVM+ZREqFTvtftM/8B
    0IhtS2hhA1n/jBVsgzl3YQjHCXIq+AQMqhCQK9LuTz1w4ft4+rQEx6q8UXq4f/RZaZ5Gkc
    zmeCESi37Fg+QujSanJ/hqgfRtfeZ7yxIjjl9p9OjCO0+keKOHFTGtBFUIGEMor0Htapnt
    5EitnJZ4rklnpvLPiciqRtvqI5LHrHFTkbUmyUiU5IT8j2/HWY42DDx+DBaoMPZGm/8BI9
    LUnZwyEFrsipsm7O9Jy6SH4fEbsZRC+24tllQz3wUcMX46gmInPOS5pr+F8Q
X-ME-Proxy: <xmx:7hsZa_0ZEeNFxlXerQOLQFyWD-cobRpeW1sAiOIVuFIVQOgEif1pQQ>
    <xmx:7hsZa0_aPtHwZc9tTOjLBn61U9Hm750SyTuq_ZWVKJXRJb8sD2reuA>
    <xmx:7hsZa81uS10PaVU89zFX0Y_ikQaOpj8F0AiFXD9DdyxAYvIsc8_JHw>
    <xmx:7hsZax9ledd5RM9-B6wmOyc0vcNpo2Y7zmL6xNP1LITTblKMaH7Ivw>
    <xmx:7hsZa6UYHCs4j9Pwb5mwBm6RUatbZXfSlM0wL8PgHVTosOMHK3y8p1vV>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 04:14:21 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e53cc192 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 09:14:18 +0000 (UTC)
Date: Wed, 9 Dec 2026 10:14:13 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Aman Ganapathy <amanganapathy@gmail.com>, git@vger.kernel.org
Subject: Re: [PATCH v3 3/3] refs/files: sync symbolic refs to disk
Message-ID: <axkb5ZJj1UyCJZ8j@pks.im>
References: <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207180319.75257-1-amanganapathy@gmail.com>
 <20261207180319.75257-4-amanganapathy@gmail.com>
 <axemx0cfoErGhqNV@pks.im>
 <xmqqwlpjulk3.fsf@gitster.g>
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
In-Reply-To: <xmqqwlpjulk3.fsf@gitster.g>

On Wed, Dec 09, 2026 at 01:26:04PM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> >>  static int create_symref_lock(struct ref_lock *lock, const char *target,
> >>  			      struct strbuf *err)
> >>  {
> >> -	if (!fdopen_lock_file(&lock->lk, "w")) {
> >> +	FILE *fp = fdopen_lock_file(&lock->lk, "w");
> >> ...
> >> -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
> >> +	if (fprintf(fp, "ref: %s\n", target) < 0 ||
> >> +	    fflush(fp) ||
> >> +	    fsync_component(FSYNC_COMPONENT_REFERENCE, fileno(fp)) < 0) {
> >>  		strbuf_addf(err, "unable to write to %s: %s",
> >>  			     get_lock_file_path(&lock->lk), strerror(errno));
> >>  		return -1;
> >
> > Okay, this now uses fileno(3p) instead of asking the lock for the file
> > descriptor. I'm quite indifferent whether we retrieve it from the file
> > stream or from the lock, either work just fine.
> 
> Yup, either is fine, but when you have a type that is everybody familiar
> with like FILE, it is more likely to be understandable by readers.  Even
> if they are not yet familiar with our own API, they would have heard of
> <stdio.h>.

Right. The counterargument is that `get_lock_file_fd()` performs
additional safety checks that ensure that we hold things correctly. But
it's trivially obvious here that this is the case, so that check does
not buy us much.

Patrick
