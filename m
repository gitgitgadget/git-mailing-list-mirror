Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977265;
	b=JL7p6lJ+TepJsE2U6FB0nUAMSuAiYsrjw+TvrEsh4gYSpbiPvtAP+SLAneVp7Sv9WAjy
	 boqGVEI36h0NV5wS4CxHFLzXOoDAyzQpjg5mB+UB9pt+ufiUMRTo2LM8AuDoNcCa5C/8u
	 otNgyBL5FU65pjjHD1W68hRlZGrLS7WtRSi2V9SjGKgIU/eYZv2/fbf3E5AEwebM3FbuS
	 zQ+yFy620GYvCh7p4+TaSg8EQHI5jEzF9oIBG35VvTjmd6inyZXg6oPxjQ5YJXlKPXALS
	 D/Cpvf4np4g1HWSHCWzY/k5trHwmsCNLRmmpQrfgF3dZeywYia21qFCd3JCEsNA067Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977265;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=qS9JsYvL8GSzdJFH3ghY+uzcUZO7C1QRnvwWIEy86JQ=;
	b=BDPa29w07tJIRPthUcfIn/BQvU3mVxDrza+mfgTpDL8Bl0njhZKnSTmY0pkBa5KqhmJc
	 m1Jxcx0fLTg+e10V41DB3+lbq75PQxkJStvumSBo8sCgyR0jeknHmQr+aJxS+zpEkjMBM
	 aP++NZoyHvTWCVNgUBZ6isyZrEXtCwLbEycw3UvPc28bX9mwI027/fFjD6rLH7RmI8Rl/
	 mdrZyeDQnBlGCssaQEvX42C9jE+odbQd8H7I91VVQ8265Q5kyHd8beG4ki2FatstxqceW
	 8t6fPR9WVXSIX66iEZUQzneR1TrlaMO5swbOdRGYMpwUZ7+dhJy0WvcJlf/o50Ospxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=ajf0ikQq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YhBKMwlN;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3664E606A323
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 18:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3664E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=ajf0ikQq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YhBKMwlN
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 60D76EC08EA
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 13:34:24 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Sun, 29 Nov 2026 13:34:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795977264; x=1796063664; bh=qS9JsYvL8G
	SzdJFH3ghY+uzcUZO7C1QRnvwWIEy86JQ=; b=ajf0ikQq/gklFentxCIUjMKaV3
	gw9/Mxjb4rTolepHFPAZ/IQG2EE3nfNV2KGJBYJYUWaWm8h1DARn20CxKhM/scnm
	/epOGrH5BSBSUEICMm9WhHbkt7LwZ3vvtfVGwVrWLivr7U8jOe6pbx7SDW0YWl6m
	kPftzSvjmhXBqwvj0TipomWJe+BLcreY0W4R8gzTkQ0p2f8Cj0jjD/AFbi4dJqYX
	YqnYIP0AErx/YhWsZco8n3MIcKzgiFZ7a9aW26bg6FmXbAoo6fygGB4e1knKbacB
	EFGmYKzS1W7N5l5Wr1VpkV/rhw/xsHsVc5ZEpoUDBG0CqZ13cNjjlj0WkL9g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795977264; x=1796063664; bh=qS9JsYvL8GSzdJFH3ghY+uzcUZO7C1QRnvw
	WIEy86JQ=; b=YhBKMwlNne8J1Q+uWs9/lnUAQGHfiwRYfQGkCA/toDV8QZKAiYE
	OMcNHOiSSEyvdKvpDMoOBGGk3vpsj2gobr5MZTZjJEk8iMvvYWL91MVd+Geo4vNK
	pHnnqrxqA5VOnPdhdwEr/9lVAuFyR0sjIo7auQXkjwENT4L2X4kKehdb7XuM9WEi
	vA8DFCReN1EAWjX6BKUcDdG9WNiO0CZN+/jHarx2yqXEAKWpP5uXpY81frVxGxoI
	E3fJtIhUg+l/rFuT4RRNdfqNemmiAwVbxa41F76xMRd9r/b+67EZLo+BJBsqqEQ7
	zYVS3p4lDplJ1ptc8p3MQwODbBettkruGYg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795977264; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:bdWlkUun85Y7g9008aDNhj5DYrWUtBpj9JHJhRr1xwVnSkp
	PsWKY7u7Yu4eCeCUeFNy6BzkJBvpqbzfPdeK06dYk7LCelbHbMqlNucJqFwxZnFT
	vB6HZ7sMzkoWiCGFvfxwqEnSd4XoqEnXAAG42gyu2b2gtfHEruP/fVPizO51Awo9
	YVigDzxDsQX4qYC3QKT3REmjb096nxVsKufhAFql3lEBmDE/zK2I/jjLm13GwOGn
	f1wNBopQzlBXO7HoPGom6s+YxVSTaskZouP15Sb07m57+icA2Yx6kN10ebl6FIOR
	gymfmTQ9/iHsTErx+XWtTamBAGQf3EHO97p2HpA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:4MyX4hQ0Nim1rkTp/L2ly5FHz10B0qenJRVQLo+dnOc=:72A13otBdOLCDj1eockGfmyoboGQK4lKhaOwzLrUd6Q=;
X-ME-Sender: <xms:MHAMa2n5teMkViw1ORGxv274_t7LF32mVRrPm1O2JVCkETTsi_s_Ig>
    <xme:MHAMa01IitCEiPKPkHdNVgDpOR6MKetd_bFhhcva7Nts1UdQBeWX7_SkHJwVDbIER
    vl6PuU-0vsMP5LwF1OwYo5i9GvcBdMFJEEEZDMHGmDkp17fmS0s>
X-ME-Received: <xmr:MHAMa5oEvOLicYr2627ql9hObNVxI-AJrf6QTzGNvjHP2P3VVX9qFsuEOckRQHbv_YP11N3szvhf13Ozmig576ALPFQPA0qBxA>
X-ME-Proxy-Cause: dmFkZTEP4jgXDNlz/3wMYNS+4qYhZRA5eo692DsZpKaP3sXocLLjXWdwyO+8TgK85xQr+J
    ajiosRV+wbrhwYUQdzQz/IBXk+rt97DyFKOuw3wv7/fOqNGWtaarlG1+LQaseyTz2pbQL8
    Nhf+roa4ffC+jc7Qtn/t1JlQ4QTG653NDApViyR1bkE6jxeRSLp20TySmKBoxtGvhU1ufQ
    ns+UbBavsPeGFg7FpmFgL1ucDVhEjJ3hpXM/tZCH9f1kNcFNYDzvz6q2sGsSeZARWVZ1MQ
    2472/AceDJ9gjqnV3jelcAYwu8GFoN8U4oyyrOuofJMuTzZkwqldZSxZ6GN3qvEDaFuCeq
    OrGDk3aWPtgT/pYT3GyyRUqI+XD17/XSpSvuWyLCjCwBDFjC2Y0iZPLIZRG/lNXyviOnro
    WiMNVGbMlFwlPX2d/z/P9ibX92HV0PAbhPpnJIves73z+QI1GqFlxrRs0FVQ5e5Twj9+Cv
    EerhrdakBUNImy1R+fesU/dHor2UvJoA4Z/+3sKC8g/6kHUCrrL/ok3yLTf/Ht6t2c9i2X
    mwVXY8Up60Ssbv/8KJxQcQbDXM+WL3I7yE3G5131ck9+YORJeJ1oD8o8i/yqfL3AC3qrjp
    OBoq4AG37F9UpCkdxfk3TByDJZDHe3f2dob/P4sEzksAvc7pKNm4cLiY7rug
X-ME-Proxy: <xmx:MHAMa5dfSBkEW_A_riTb8rEfn0lXDYOwpzF3aIy3apn-5_CMEz5pGQ>
    <xmx:MHAMawqTJ4h8fxVRk2TMrKar1pOvQCRFu1_igQxDsoAognLE9RXjgQ>
    <xmx:MHAMayHlwg5DPTI0EL0ChYJCvJkDsGVCy34H98uCaF772VGaZcJioQ>
    <xmx:MHAMa4tILsP2nv4oLL1HPotWCrsCbkZxOhXkAk-kef_msHkmKEBPww>
    <xmx:MHAMa1pliswaXT6944bzob28nAaW6qXpG6WQvcdKydqskzE8jOVwu6ju>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 13:34:23 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Erik Cervin-Edin <erik@cervined.in>
Cc: git@vger.kernel.org,  phillip.wood123@gmail.com
Subject: Re: [PATCH v5 3/3] commit: allow -c/-C for all --fixup variants
In-Reply-To: <9ab3665cfc381e54b8412c0bb0dae82b72d2d497.1795867565.git.erik@cervined.in>
	(Erik Cervin-Edin's message of "Sat, 28 Nov 2026 13:14:02 +0100")
References: <cover.1795562078.git.erik@cervined.in>
	<cover.1795867565.git.erik@cervined.in>
	<9ab3665cfc381e54b8412c0bb0dae82b72d2d497.1795867565.git.erik@cervined.in>
Date: Sun, 29 Nov 2026 10:34:22 -0800
Message-ID: <xmqq4iczij0x.fsf@gitster.g>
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

Erik Cervin-Edin <erik@cervined.in> writes:

> Plain --fixup turns the editor off.  Keep it on when using -c, so that
> -c isn't silently treated like -C.

I believe that this matches what Phillip suggested us doing, and I agree
that would be a desirable behaviour.

I however do not see this combination of --fixup and -c covered in new
tests in t7500.  Should we have one, or is it too trivial?

> Helped-by: Junio C Hamano <gitster@pobox.com>

I do not think I deserve this line as much as others would.

> Signed-off-by: Erik Cervin-Edin <erik@cervined.in>

> @@ -1396,7 +1401,8 @@ static int parse_and_validate_options(int argc, const char *argv[],
>  		} else {
>  			fixup_commit = fixup_message;
>  			fixup_prefix = "fixup";
> -			use_editor = 0;
> +			if (!edit_message)
> +				use_editor = 0;
>  		}
>  	}

Tricky but true.  Naively if you do not have a message you would think
you want to use editor to give the user a chance to supply one, but that
is not how this part of the world works.  It might deserve a short
in-code comment why disabling of use_editor is done here and only when
!edit_message to help future readers.  I dunno.

Thanks.
