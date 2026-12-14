Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241489;
	b=cj9CZgMj46/74vyCnF9UNaH2dF4jR2waM3tuL+A3980H8st6vVfYM+E2Nx+IYbRQti+A
	 0g5LYtVhkFZqrxunp9nNKNTLn5O42QDk76ncy0lDALogq7l8sQKxPGxqP7fJ4d987mQtA
	 LFbIIj+jI6bXnFL3GtYXcHxuBBUJeM0jQio9VZm7Ge13Ly6/u4IVaGQXpMrr2Ahvh+g6r
	 hzBopScPQ6zmeTmAFrRBtifj0zfCELsJHY1v3OkCLtKmU8lNXih1c2qOxq2cW5uDwEf2v
	 9d+W3lsRtIrTfDlEfG5wMCbDgza2paht8MrLjAZHMBsqPDgjDSZGT8oGIK3jJ9k9jmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241489;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x3isopNQNWul0yEGTygVBdnpbAG4dfY8jW0XTKEA4FQ=;
	b=qS8+tHJFeDIWndEx4Uiykes5LDslb78sGyr6aXW/Ukgh6KTIki4kuB6kvdib/aLEcoID
	 T2kf9y9fBkl0b87y4suQSd4ZeB5gTYXDPq+sKuhLTZby+FRKHh9L/BLqJAPo9TfslW3TY
	 ej5S5Dpq8mSZRvSCndO50QJq3eIO2pTxWp0DKKHza8VlXVHcjfgIzvX//NR9DoN6OhzHV
	 T5grEMsCyLiUXmHXvjAi+PcPS81WfrNIuWjFmtYvGNyVhLzfga+R5WjdcvH2t4z8XQPTX
	 wLMzFTrlGXuDl3oAWProCsNQYnJA2gVTuZwbZ/yUXXTqLlOO3uSucBq0+V03gKZt7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=dZMTxpnt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jk6INSlN;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CD9606A32F
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CD9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=dZMTxpnt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jk6INSlN
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 0FB89EC0260
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:44:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 04:44:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797241488; x=1797327888; bh=x3isopNQNW
	ul0yEGTygVBdnpbAG4dfY8jW0XTKEA4FQ=; b=dZMTxpnt568404Uq2h0Tyj+DEs
	rykCMTKH2X+KfrJPVedDXbFG1od0YkD1pBZoVMLC5AtXpLPxvs4F8c/s9o0yZrgt
	l6XPAnO3FNRrbbUHGegxxMgGHFK4eJS1XvtYy1vN4lzZew4xZeNRf2L2dAUY9OFM
	CpZKAgwCEgAH4JKMa4sHrhKnc/eXl1lCPg0jePzBk0M2SYmhZLNaiI2eYobG4sUT
	x6Dir8/aPWhVW5sGgfcjdcoa20FaIW/Cz9ranuVjv+9UYwtxAwfZewiIToEMtG1V
	K3RLsUbqsU5nt6cnZYwU4O8jUqpXO01TpVbTHZu6mHwXP4cpRl6Ckktm8Vhw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241488; x=1797327888; bh=x3isopNQNWul0yEGTygVBdnpbAG4dfY8jW0
	XTKEA4FQ=; b=Jk6INSlNJQReqVWmXWLv69oSpdpEN+HPf8xJuH7JBywQQOTTf8V
	za4KpqB7fvycI/SVmPKuCVAxqAuWrUlxIXy+sOq+FxOd54dLb0k/I5723ga6RLrf
	kjJ9mxALWwB3yasjCHrwan//2/FjxlFhilHyP51j6JSUcJcPwhiYTwa0VxPi3J5J
	aQ4BLPKjRjiC2EOwlwggpJf32x85FahlRt8xe444FXSg4zTjWxnqX0kaW1AATr6q
	vUN96FUe6aXzQ3ehqTZb56nzPVu0swD+tmQfedvCCt2BKBJGGUO+6srhDDfujkck
	04N+PYWXM0rriLyuyp+aUUwIdTOTLwQc4jw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241488; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UkrUB+bcaUshTkFRCqUA38lLFGdxQXnhtVAhixbwcbE5vPq
	vBntl26DAn6rZa9BUlUnPmYJ9nL32PWcwPiYzoEetrQ7yNok4dvTsuGctqaM0r7c
	vFPL/G5EJ4iP0nmStDr73tOAhlAir5UIIkz4ltO7WKexTXII+5EQOrGlQQMBaS45
	PYcmSUL3U50Drk/Pi4oCfgaPrDZcRJtWUppgTZPdIzzRmNVaEpJRIASFH49CjLs3
	dsDEh2/j5+E6BwrWxmEMQiPodewPYD5vE42c+3Ma/nBu+6kxqhTahxtrNSwheSRB
	2XUxwvQxKSBcPts5OUfhTKzpaMxM897YZuTyGqw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2UuTPLV2mmL8ZNwhsFBLf453lCDJua0PbbBrFeDmHUM=:N4kagxvUOWDWXsLv95FM/X0xAv62UqSSAwWcIy7shsc=;
X-ME-Sender: <xms:j7ofa3FqNkcVWEeAXHrHJngAUpVvckO35wySNiKogqih_veunfefXQ>
    <xme:j7ofa264rIah5N1IwxPGg_FNhOXpOFWY787hZfbwb-Z0pVIjlWqGtVFxdXvM22rJ_
    muoT1YYjTmq1YqOWk9U9Q-HbGrUKH3V5aV--AKcrTGJBcvydb6pWg>
X-ME-Received: <xmr:j7ofa8wvw3WuDfwdEAA8yvDiDBfRjX0gqWqa8uYPiU92ezsSdUXQKg>
X-ME-Proxy-Cause: dmFkZTGRRzXF4ypVoFrZbntYWotD+lE+cOYf61wiw99GMWnTitzPSUidPJASMoaEd52pyn
    RhFcGNpuiOIAicQT1xK0J01uB+TgPUlEPIpQjc1aORZY2XZfk5YDNY/leX2A3xeWpOG3NK
    Oh8xy5R7+AhKcdtBfIubHj4bLRnyUk2zyLIkSrkQQ3rsSujC9HST8e1tabUWMdNuJNc2XA
    1nzrR5eWupn21Ckbqp4zNKR+KghjpcfsJK3ZzlhuqInCDqMgyN1OYlkENi58cbxRTUGe/c
    yuIqU29ErCdQN8PeKzYe7uC+wHJs4VWZcb7Y0rbwdkzs3DC8MSJWtOip9s8rq8Z//FscBQ
    uB63E0MQXjHEs43IRdiOUgnR9KYMMrRrKoHoyCARzPjg9bkHvQ7GOUQY0Y4pIfvveYvDmW
    QZCiz5QJw066xPVk0Mgeds4cMi23jvDj9ERz1yr5NUmNo/7Ir1QkFFsUEI7FczDH8dVAvR
    EmcPuQNxTAWSXmm1YBn+YttuDQeQlKcSgBentkT99gqVlOmHkhXQTxx99V0n0EFfYtjYnC
    lk+uroJWAlZ+ylbYIE38wEv1gASyoaGQuagBERB2LU+Q3tImUtPp5kL5Y0dZRpSmaXUroF
    PaXjnGLEJXdl5wXtScrUFQqBcve8rODvKiutf37KvxQZu0N198O8mqGttXWg
X-ME-Proxy: <xmx:j7ofa1NXqYbw_pc0Y7C-ma3Ui7CxS6wfnBF1rb_vpHkeWQeVMgFMPQ>
    <xmx:j7ofaynwknYb1n7JHDm8ZsnVwioGDXqR3Kuusq0uvmlmG1Xjq2AYgQ>
    <xmx:j7ofa6TNwoXa6nkBHzm6IA-I3YZ92IAaqT00gpd3E6S2iDzpSW9d6g>
    <xmx:j7ofaxXj6Yx5bibyk8NTojulguVVbMOaKd_p_VoFEqiBpB4FPoHohA>
    <xmx:kLofa64j_ezF5H8bAZhigwCk78UGM6aixPdnXvY3Kp9FqT-RyeDFJxoW>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:44:46 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 802d0e74 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:44:44 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:44:39 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 01/10] loose: store the hash algos in struct
 loose_object_map
Message-ID: <ax-6YyS3T7HtWMPw@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
 <20261211145301.1583113-13-christian.couder@gmail.com>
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
In-Reply-To: <20261211145301.1583113-13-christian.couder@gmail.com>

On Fri, Dec 11, 2026 at 03:53:03PM +0100, Christian Couder wrote:
> In the following commits `struct loose_object_map` will be used more as
> we are going to introduce new functions operating on it.
> 
> To prepare for that and to avoid requiring more arguments to these
> functions, let's add new `const struct git_hash_algo *storage_algo` and
> `const struct git_hash_algo *compat_algo` members to this struct.

Yeah, makes a lot of sense to me.

> This allows us to remove the `struct repository *repo` argument to both
> loose_object_map_read() and loose_object_map_write(). While at it,
> let's also make `struct loose_object_map *map` the first argument to
> loose_object_map_read(), and make loose_object_map_write() take a const
> map.

Good to see this interface getting more self-contained. It's been a bit
of a sore spot that I wanted to eventually polish, but I never got
around to it.

> diff --git a/loose.c b/loose.c
> index 5d9cd77512..d235f9aae9 100644
> --- a/loose.c
> +++ b/loose.c
> @@ -284,9 +288,10 @@ int loose_object_idx_merge(struct repository *repo, const char *src,
>  	int ret;
>  	int fd;
>  
> -	loose_object_map_init(&map);
> +	loose_object_map_init(&map, repo->hash_algo,
> +			      repo->compat_hash_algo);
>  
> -	if (loose_object_map_read(repo, src, map, NULL) < 0) {
> +	if (loose_object_map_read(map, src, NULL) < 0) {
>  		ret = error(_("unable to read loose object index %s"), src);
>  		goto out;
>  	}

Okay. This function still accepts a repository, but I assume that this
may change in subsequent patches.

Patrick
