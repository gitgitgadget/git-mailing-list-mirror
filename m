Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238082;
	b=nu8XOsDBIdiKQJZ79mW4ndKr7nTJGFzV+BN9bSMjLTgwhPCCSpcmWBwA6DGsGa/gnOdg
	 uM+xqnIzRiLvH41YGst5Xb1i2ukxvoq6ODUXeOa7TbenNeSSPqgZWEnUT8JvyfmDFPGnR
	 Psss2VdmJcxv0XQ+3XicodPOtLXr55gkoj+XtsIMdlwDVo9T7mSialDjEPYvF5Igu7WC3
	 NOP9KhyQ+X7ZhVG5gLRImeujvhHvbR13KK2Lx8LMjKwNZfJuAFdy8kSFSZijARir2O6at
	 qOOjzLEqaD8+riDgxwRAEfXjaZyYenPvS5EyvLDW5ggN2Lk7ffvIpRnYkYf8LHRJ3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238082;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PiIU5KH48G6YaEq1SGyNuWahz86NV1ZVbOkKeduq7kU=;
	b=cDEbmNFPWkWsJssh5b9K0kLdrykSIG6NdxFXRY2maW0ZabJvj2suLh+oNzhsLTkraymD
	 /tAXbW/Gtu2Xi86fG7yF+wIuW3I4HUEUNsnqPWmpG0pn1IQtDFHlXVuXxERYqQR7pEYxi
	 F8ha3Izm3XPDrecN+Kq09hb4PsJCbHtVHuJe1vkqJhXbH7dSj57Brk9Lt42IGoIxxnjxB
	 MWHDdokQg8tloQXwAm413tTUW/nE7HknDLLIIDvjMVrotDNRHvD32hJLiN3RUE2pLu1ff
	 6ZDi2EIfjOeh1BIv3GvY95jm36t7PRs5NpCgyJGHUY/FqAvvj1eWmSaOWKIXLKL1e9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NODYFP9M;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3MWV4GmZ;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BF3606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NODYFP9M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3MWV4GmZ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BB4AE1400159
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 03:47:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 03:47:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797238079; x=1797324479; bh=PiIU5KH48G
	6YaEq1SGyNuWahz86NV1ZVbOkKeduq7kU=; b=NODYFP9MnuKsdEvxPIo0kZ9ocv
	u4dBfNhbA0lrhV4Mz5USjOBMmvwvsmTnOGa5F7QfdRW9TffdkfSwjJBy/MfFP83c
	GFYuLEQJumI8jrB4v/iXOq+jPA0YPpngr09vESGUB1JasH2L3U4kKKZKpcJpRrHz
	1s0F+mGM8ZR9RF8jvBY/eIvVTPDKW2H/kR3jOV2q2bU6Gtn6RmqJbO6TVKq8N6hh
	8S9ZxtwFwFYIoTLJd5bQ04eNdeXZeKzW/B2+vOJ6aul36NwxUTulk9yS3n8KadyB
	yNHpkl1Ij/8EZaJq0Q1Y9GXxRjME0IxQ/4inNDR4WJP12jWb4FaCtlqP6Ugg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797238079; x=1797324479; bh=PiIU5KH48G6YaEq1SGyNuWahz86NV1ZVbOk
	Keduq7kU=; b=3MWV4GmZtdcmmV5bz9cobXhlDGO0f/N57tSOc1YUfJuA4lDprtF
	Ifqbw+fU7COlbdAMHgGeKtF8yy6ShoJ0nw+1q88FKCzOqfU2CpM0XJoTxccyxQ+L
	i9akmNoOZAsVh0L2m3QsP9sos/0RVqleACCJi9w5vLK+TIibPl5KFIJjwI2gWlRp
	DRkLGgdxI82PMV/zx08wrlj8bHbCKeXxYU3WeDNm6N8b/4xCapnQcECj+kZbGzLI
	ivWMWgBUorC7XFbnlD+MwoQBJXvrZ6zVfI6hfAcQpCOBLMrU2cY0939dOBcCEHkr
	+29pH4JhwngB4Hc6aU41q9falGN+wByKKbA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797238079; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:DOcy9mmnCORC1/37Rgw/SBly3kJKO7wjDo3/hJdKwt482LA
	g8FEpPrm2G42TrCSdrcV0NIeL6wPeEgEgRVvwwbJMUk1D9x9QhIUWtcUtMwvHP1q
	k+KGqCDRxwfGCJ3egK7M6ImRkzydX5kzeFgEMljxtrUJHDKtH7xqjIXpGmAJwHiI
	zIYgruuu3zplqy6qhO8OpBn0BHAVD8BzTuJMM1XJKmRwIxYs9Ow6k+dxcQK/49W5
	uK+uYRcDlIucD17MJ1eGXe/MMwsqbEc0bt8WBz4h9uta5T08beFde2dyc4mDhYQX
	abADuxhwNXuMmv193OPhZERasK3Csa5nK80cSWQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dXNoCiXLB/OZAbdQxd3E9iYr8hvV4Aco85gRAZxOtPM=:niny/1MjNDhveHnkjvEn92dyxTz9nToEyg/6Unf/Hc4=;
X-ME-Sender: <xms:P60fa-QfjusiSf0ltMjF27jjOxXNUtmYyn_k9E9RkzaRK69P24nP2w>
    <xme:P60fa6pShzVUq8PRL_7OwhGxTH092wI5q60uevtYlQkRPF9tuoc4SXPSn8MDcS_8d
    RFplggWF2T0Pa8afSzEwvuFgmLl23dNZYrAjU7HMpP2yKQ_cSdASss>
X-ME-Received: <xmr:P60fa0KBraJEtwJJ-mUPIGqaK1yDJUTAx2xeKmKJmA7cXsjwT5FJWA>
X-ME-Proxy-Cause: dmFkZTFd/cGdZVEkz2OmwsglSMcde3yeSOV4G9gpWDLRsplf4tfn8rWQpgUvYFnsn+j+lt
    FYMa6pL6t2yFkIGthXMlWKC6eRrJykzF0258ppUoeL79m69K0+QztUzMPkYuZwRP85TbGi
    uUcgs2YXXik7MPZnpr74aiZg6nGcIVhATpgD45p1f1ST+WdrM77JgwKOwecIrFshGuvxKu
    paoqrJ3St1+18t4mP6NvsJ+0ZXh9lCtovBmeZVNyJb6gLKtK+gsn4DYK55SqU751KVqBIv
    jByc5UJqA1GAJrewHmLIN1IsvBJnikRrcd4MYfCVF23CKA2TrA7Ok11Hi04pEtFtYMN0gp
    zeeX5v1pm9pnEiZzXrDjEI9HR1kq2wbCiiu885vWQh4gyfqiilLzfaI5u2TykXVSkdkgdH
    WNyS9XyWpWWQLEAJYdkZQ87yRVJbkQ2R6jpDX0qAjT01Sn/3baKqpD1eR10s7Vy4zEiFlg
    S088Lm9sFt3MBR+WIK1pWxZQREHgGbKwwLFnha30w0oy2/aGtbuulINhsVzYyyTloZTpY8
    hT+qMZuS3G7ysqOQEWv/43VQzz8eID9OXVXA8AVYeYcaak/zp5Qn5ks89l++5a+pmx+578
    Ck2zoy2HBtdtzNLpL3vC9tIYv1mleBtTCo/za5kbEfczj3OixXYqryHZ1Uaw
X-ME-Proxy: <xmx:P60fa1p_ehBo1WqIOb2XVknsOxEotQN_X4tom4MpFKi69ySMiwq-8w>
    <xmx:P60fa0zSoLrYz0yZxRTpdYFcRTjnW9pp-KlK87Eern5oTHzP89fUgA>
    <xmx:P60faxMsdr3RV0YEcOUqSEt3egOyW_PP8VqxYVTVVzzytyhS3d9P5Q>
    <xmx:P60fax4ep0j-a2Lo5Tj3kWE4aUwUFxnNub-kFL3PCI8yy13iz-oT8A>
    <xmx:P60fa6Al9URlca094cni3ZhkDASQvshxja7_D_S8MZvg0MFRF2ufy5Ek>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 03:47:58 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7d3ea33d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 08:47:56 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:47:50 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v3 1/4] parse-options: add OPT__JOBS()
Message-ID: <ax-tNlugAzkAm_qQ@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261212115016.213564-1-agab0323@gmail.com>
 <20261212115016.213564-2-agab0323@gmail.com>
 <xmqqa4m8haaa.fsf@gitster.g>
 <20261214035521.32869-1-agab0323@gmail.com>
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
In-Reply-To: <20261214035521.32869-1-agab0323@gmail.com>

On Mon, Dec 14, 2026 at 09:25:21AM +0530, Abhishek Agarwal wrote:
> Junio C Hamano <gitster@pobox.com> writes:
[snip]
> > I do not think it is a good idea to allow end-user facing set of commands
> > variations (i.e., 'foo -j4' and 'bar -J4' are the ways to tell 'foo' and
> > 'bar' commands to use 4 threads), but allowing some selected commands to
> > say "sorry, 'j' is taken for something else and the users have been very
> > used to it, so take only --jobs without -j" may be a sensible escape
> > hatch to add.  So from that point of view. OPT__JOBS(char, int *, const
> > char *) may have been a better design.  I dunno.
> 
> In v2 the macro took both names, and Patrick suggested hardcoding them
> like OPT__VERBOSE() does, since all callers passed the same ones. And
> no command uses -j for anything else. The only other -j was the one in
> the test helper.
> 
> If a command that already uses -j for something else wants --jobs one
> day, it can still use OPT_CALLBACK_F() with parse_opt_jobs_cb() and no
> short name.

We could, but it feels rather awkward. Alternatively, we could also just
change the code if we ever require it to be more flexible.

Patrick
