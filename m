Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713463;
	b=4TxTPT6MwDd2wPPX8xfFHnog2OlczmxYXTZkXJ6UcFZs4RF9t+YYyaeWsLR/3xxLtLiM
	 M3Np0w9o0eE7JFU+wulmhPGx+SwB959DIEfi5gxb1VKNPYGoeoE7KQ4+OBeV0pTNqFoSD
	 DOSkxmMgZBDv9TiMaael+p5eyQfsx93XI1nr66fXe4ewLrOSH5O7LDfWR4/gA74ChyBXh
	 zou5ekWG5o/9Jp8t4BlYiRVxPCZCjZSKrQK+BlQ1DRcdxIY4YiNpFVzEEVthVZ4uV8zNV
	 c0sSx9ng8fBNR0uAvrcayGlfe3DcGvN6jVn8wNJ1RTtGYP4wGzQur6EQbaeDRziUqvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713463;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ERAqrrI3/ubmS5NRTSrw7f56lDPzFUxbsK0xV62bA34=;
	b=46q+jWTU3wqiYVrQm2ejpjzgnIqViP85nOq1SX8tC3tdag/0tgcEr6W1srAcbw5d4vMK
	 6tOULtXpoONnBa+a8VGfVY2n9t2o6fElewBiX6OJYffmN12xnpzu+H/gxtKJLq8ZDLLrQ
	 EEfzpjVvdr72L/DHlS8X4JhZT2lBiPFgSIscsGff5cOjnL6zJtGImcHlZ532u5RpREAfH
	 TPpNlJ6AOQnQtqeZpkZqmdUCDqgYkcYUbVgo2VIodd/Y1AB/as7cvixQqtlG9yH7mmqNS
	 Fx9VtprZUc4ozjptnwFHxMq0UsBKl5tp3VeQPBreLQKaL0nXHlMC3c5yWkPKTbzboEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=a7hFCGBU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JDKg6jP5;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144EA606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 07:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=a7hFCGBU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JDKg6jP5
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 62A591D0029B
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:04:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 02:04:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796713462; x=1796799862; bh=ERAqrrI3/u
	bmS5NRTSrw7f56lDPzFUxbsK0xV62bA34=; b=a7hFCGBU3fNGcvyq7CDKOr5rRX
	pKFTX+2RRMKiMUFlApiWSS65a7xefJOw/49JbzdwpyxxBKkIqZdsduDUHfdf1Kfs
	lepF3Jh1qn0LIpZfQlSRULRDElW6bA6t19Dz99sjZh79/E3fj7ZPFSBu5EKqI4Qe
	UxS6n32nBaaFcCJWCpc+EZ2uGEbdt7qTKIZ/YFylpJe9DRVhwvU5h0FgBi7ZxXyS
	ltL4fzf8eNieNEcm2MDAIgqNS/qoNAjApivDcTV2ZYcis9/Z7BcPCL/sljsTrRaQ
	wFN91BNAxDCKj+5iv8JYYSYMFj9pmhyTaxAl5uoXbnYL6SBXoYc41YaYdiwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796713462; x=1796799862; bh=ERAqrrI3/ubmS5NRTSrw7f56lDPzFUxbsK0
	xV62bA34=; b=JDKg6jP5/ZdKZ6n9WBE0AiWAeoE6pf0soXLQNmErNu0BwvHkNHk
	6BXIs6tg8f0/T1LH+awUrfB2nEYfOc/0LW9RoQKPDtHK5Tk5Eexj3EdoovwTcqKK
	HrE05DwuP24tc9ZabdDy3+jtge3n0KYrwAPB5bT7zwsWQkk6FBdbVRL+DnFylzgz
	FgwPEk+32ITzAFauGLDArpZdOr/3X+YhkCKYq9nMIEtnPuXDOnlDo1skEk31XC87
	gD2tZzdV2Qr0jNuUO64ke11i5lU9ka6PD8acksIYVnKPWUVM/o7pb4dLaB70NlNv
	/pkKSJoR3ZyDF0bg4vtaWKLZiw/H92fngag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796713462; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Yos3z6w6iQtp55dl3EhnzGNe2bFpfaOpJjCFUaK/9CONAi5
	vNvlMkUWVH9GLBAz2zxqbXcmJdwvvTcQhWB823VnMgcQdH9QY9fp6W4bG6Ei0hnf
	bfXRfHa6RUwkTHT6jwMDf30GiGt+i0LamEo2As5wpkofuLBNSOi12866L/KwFdZE
	9xBPS5N0LYNENgi3j/vIOqQUS+a7If6NIVDgtNusDMuYEfCIlJO/sPg8o9G9yQ7V
	tM/Jkb0rCtrzt5k/8yGhb1kYpmJSuG3E0LyUgWW8hjg09m0Yt0rhP5zfrw+CrL2m
	TEpdVWKX4iCohrgMPuuG8N72tbXfmpXq629o+Lg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iE9Fxcuvs/vLBdmJyjM3y8MOkZwnf1lRDwTHgiOlPx0=:bYpd26cE/j8Oc/oGYXZMbXwSJKl1X5i0EgI0WHfHrT8=;
X-ME-Sender: <xms:9qsXayqL6RTIytztpH6eT_w_aqSbE-4mF1YuwoOv942i7pG5FS2XMA>
    <xme:9qsXa3q9XtQVNiG98xFErA2fyXjqfB1N99MG9Zs6p2EMfqfaj0XiLTe9mRZtqDV8A
    aZRwIFGEygS1CKCTOe935TuL_TjDzAAKcJtslCfjdKh-KPFOTm8bKQ>
X-ME-Received: <xmr:9qsXa8NW9HBygko_xy0G6ZwVkKP2tCHYGRw46F6OJsXYybGbmOjRjA>
X-ME-Proxy-Cause: dmFkZTFsGo7xXZNlG5RNT4ukfyItviX5xDaT5+qltP+ldHa9GBgsS34UQ/DyJrQSMmFu2a
    p4ZuujpIocp5VYzzPqEl3Yke2h5WITRZvlKXzK6TPyKkcvIeEeN36hgs5kO9E+TXTWdsz9
    Tdc8jO/nHN/Mk8yvcXbwDH04HWm3wr76A6gJT/E/acqTQ6DmTzPWimXJrU75h82Kp4EGPh
    r6vwB/23x0BAZy/Z9vMbwi5svMFeFHQ/CbI01uyfNX+kZUgl3i+loxaMx/6tPJygz6x7GZ
    PO0Y+TXJAkSI/D1NSG9PnNknhhNPhqCBbSVCfi1japF6ISLDQyEtUE7GDoe+SzUVxRwxnl
    zV53j/n00Ciqfc0f/eQZ5bVrKGJMNIwypaAE5KWTsz1qYkZTE3BhsAZe4gcRI/Nk/I9A6c
    2imAmmJRzl2L+z0bxln752XY32eHA8a8kLWHkp+oukMidfkJwM7vqa4+X+j9gB1/h+g9Ph
    Pj0snB0bm2/caEA1V6JxPk25z22BehkO3vvCTHdnn2xuexWDFUDchPx+W/HEknMCMPZsDB
    VAB0Q+H9VoiV9UoyUhQv7me3SUUxSgHmZXjM0coW4n0FhmJ1ngDLGiwOZVM+98Pk0zT7Gm
    4p7Gdi6wSlLNORfnLDg/CqvmGignyeKlesmPBYyvir+O5qJHuCktwub0K5Qg
X-ME-Proxy: <xmx:9qsXawwx4IxmXdvJiIjgM5vj2vu29C8aaebCeX7g_lMPbAfEwZV3CA>
    <xmx:9qsXa9vf1rPh8Dielf413atnO22jnZXXJtjWatlFljvq4lcqj72hHg>
    <xmx:9qsXax5gFjbNuiGK-HM5BSidvod8RjJhLXjKrsT_gOo7iAovNpKItA>
    <xmx:9qsXa0T0dEnHaSOEplXzL75vaISMfCGKDCGaC0EETJBp1zRW6u05wA>
    <xmx:9qsXa7tuO7F5zBgKEJ_oGBku-PAw8aWpXu0MtTwpmIgwtCb0YLpxp0-E>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 02:04:21 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 78843ef7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 07:04:20 +0000 (UTC)
Date: Tue, 8 Dec 2026 08:04:15 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 2/9] t/helper: report number of layers in "read-graph"
Message-ID: <axer72xxosT9DJvr@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
 <20261204-pks-odb-pluggable-commit-graphs-v3-2-85dafc8ce396@pks.im>
 <axc2TOW7Jq2bhUKy@denethor>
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
In-Reply-To: <axc2TOW7Jq2bhUKy@denethor>

On Mon, Dec 07, 2026 at 04:52:40PM -0600, Justin Tobler wrote:
> On 26/12/04 07:53AM, Patrick Steinhardt wrote:
> > diff --git a/t/helper/test-read-graph.c b/t/helper/test-read-graph.c
> > index 9642e55b8c0..5c1fa9f5596 100644
> > --- a/t/helper/test-read-graph.c
> > +++ b/t/helper/test-read-graph.c
> > @@ -64,6 +65,15 @@ graph_read_expect() {
> >  			OPTIONS=" $2"
> >  			shift
> >  			;;
> > +		-l)
> > +			LAYERS="$2"
> > +			if test "$2" -gt 1
> > +			then
> > +				OPTIONAL=" base_graphs$OPTIONAL"
> > +				NUM_CHUNKS=$(($NUM_CHUNKS + 1))
> > +			fi
> > +			shift
> > +			;;
> 
> Here is the new option to specify the number of expected layers. IIUC,
> the "base_graphs" chunk is only expected when there is more than one
> layer which would make sense.
> 
> I suppose if a caller also specified a "base_graphs" chunk via the -c
> option, that could cause some issues, but that is probably just a minor
> quirk.

Yeah, it would. It's a tradeoff between being ergonomic/easy to use and
flexibility. But I think it's sensible to add the expected chunk type
unconditionally here, as that chunk must exist for a layered commit
graph. We can still adapt if we were ever to add a caller that doesn't
want this behaviour.

Patrick
