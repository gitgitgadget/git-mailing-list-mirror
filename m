Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064695;
	b=VE/Sgzee+nHWnTlGwCBGZUhRkNmyrqXhhVIj7hd2xutkZ8Em8p0Ku+yKnHyRUNjpJy5p
	 nOvF0AjNlmILREIVBmnA9X0+afRLPp4RLLoZiLIU2MJHuaFXG8Kw6bsvBd1fDr/nrzy8w
	 xsY4590bflZTeL05N4AR8SdlMBNrv9yJ+ZGgDNgs+pu6XskJJu9j8lkhhCYdvuMknYLuY
	 juavffgjZzjn3vPV/8CcJnEyuia2P2gfnTJJpyPSPXNwb5DInF4pOnIJMgR7aZtRYfBO/
	 clhe+qaPfEfUcjuGYlAZzflzVnqQBlM6j9T1914cojdXG+u8QrOcK2scWbgcd9XyZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064695;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=fsMpIhtB0z6crRFR3sL8q2UOSpELBJpr1Gh+SPfhwxk=;
	b=wsmTTBaFuqUmMpPNziLLiHBdUrxxG2oa3fDfOkaBYhI8V5KoFGM+rg1KSGrMsGbpjNTL
	 CAvE97dVSVCZx+9cjHR5wbbxwf7K5+IT+uGmp0SmHafSKBfZoHvsHyTMHeQh3d7g0Izkz
	 uUFzxqC4KhoNP9HS3jkXA2wGSVg0HpVvEsMsU4gMqokwi7QcNSvSEpvAovWMXC31ud8G/
	 FnoekqStUmv2KlM/RPZae1oXYgg3MZS+glnkBGWO/oBIoXXOtv0BdAGV6MzEt3Wn1FO2f
	 yYqEAPM5Xx2u1Cbl2MUsDKNY3ZvKaBlsdvlfop+J2x6sjhVQUn89BHna/mNGodv0aOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=NXsAXMcU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MberjgOA;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7ED606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 18:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7ED606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=NXsAXMcU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MberjgOA
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id CC17FEC1362
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:51:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 13:51:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796064693;
	 x=1796151093; bh=fsMpIhtB0z6crRFR3sL8q2UOSpELBJpr1Gh+SPfhwxk=; b=
	NXsAXMcUZMKIXOhtqDEV89hSHtLhvYr5yAE65SST0Bsb4vujJ/7GoMgBh5nJH/NX
	kQ0pcSUCY20ucX65XeJE3Fdm9wZjqAMYBQo8Q36t34mFzNL7hC1IX3K37fXaTSRj
	2Nl1gjlUW2kxMmTf341/TL3dXWM+7OjuedLtx+dOesHm361LUUP/yE8BI8j7Qa4L
	S7fmtK6ufs3u633yf16s1vkj0KwT1LDRNjXg0w3qJJH5W0j9HTI88GkyTot4z43K
	yeyzcDNF6VbA33mhTwipnufC4fPBPwRjDWoj9w9BV88nYKjWfP63vCR5KUjJRqxJ
	ebrhHGRGqQpPma9R/NJuSA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796064693; x=
	1796151093; bh=fsMpIhtB0z6crRFR3sL8q2UOSpELBJpr1Gh+SPfhwxk=; b=M
	berjgOAGLpZXZqjvxAUi49ZyAG1pDks1d1o4olh7mbXAzY55KNUn7FbEhmHKTpmi
	BURrtVh/2Z8nSUcqelbnIUGpWB3S3TvbvI79hIT5mu5xUMqP5O5sltxlRl8ZuOId
	WZmvV4pFav1kMyqB99Xip2wYyICIWTtAsfXqibe8aFpLTXA2cDMP7UO5ZaihehvR
	/IZPsiKaehsgmJLi+8O1ApPmcSYXGFGSo0BM04G9KXbWdyVo4WuAgXpgsT3pgb3c
	DjbEqkWbr7dqaAfjOaDzZWIq7DSjrRnu6Q18tWBFNsiI2Zpolir3nI0o/0kLX59Z
	1j2tDikBOVCi0If0BGn+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796064693; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:k7jsVg0oeAXQGnnOnOnpTyPpfzUc1zwBu7XLinb62ZCzbPY
	YzMpsBa19hORW6GqgZ9xlCv2nNWbZCRxw/P5HuxMeWoFlAtb23m5J4eJI7Huja0C
	8dyHpE5rt3HNSrfCnvAXeG4q/dqaM04RONfQ26C/+bfm3BhBVkMiJR702dYVtzLV
	hqPO7aPKg4e8tSmpNsiuZMpQtzblhXGF3PwVSDDksaHLxBQZVknaOLw+F1RuXSsH
	SqvkA4micz0l8eX8q3i3n3bLLQjphx0kGs+XS0u93J0TL8136FDf5cMOAp7Ot6sP
	dwP6FtqsjADCbrdxKmQRdRs0C4GWe6lzZ1zm78w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dYTI/MPU7bF0xtIqoTRYah6IsfWxqlPdxq8aee5b6ig=:+2r9nadBmemoR315TBGOHgrJtEgeETEmoWukrKNJ4pE=;
X-ME-Sender: <xms:tcUNa6mDK4KHxz2yk4a4xm44MBY3tFU3Ij7B1hFc0MzdGgfpN0nAZA>
    <xme:tcUNa5TcbiSAz4M3M9OCP62ndviUUb4CVQRdtHxKjqWi6yy2f3Xy62QIDUi_F3wTR
    gC5COmbp2yUKqlOFrdObYwBK7PtxsXii-wxrFwYimvk3GuxybY0T3VN>
X-ME-Received: <xmr:tcUNa2DrTgKdv1VTVVFhTnKjltO31bIO2ltC8QfHG_oggT21O1FAb5baq5EH7eMlWM28RYwUqbM1QDor4O5Vvrju>
X-ME-Proxy-Cause: dmFkZTFKXcIV5It7vEFK/77fuvAXc6K/jtq03/VoqXP9/eop1WKrM7MZXscHlS1QiMdVN6
    kmHoxsVSvsGK+iF4xN2lz1eFPaLK0Hn+dNmXAt5Wd/knW9EDQ0ItgDvOc7Rbbs4Bwo/+rK
    FknEv/58ONhkcRRZKCSVvfvS/OZ/AHWB8JPDypTa9V1gac274tkiQIaHbd6++HXlOJJ3Ys
    xSpw81o/HnDL/HvJ2JDPiJe6JGgNbo4oEDDMLwIalMqdfU3DOahy2sv3J8wlNXI8JTkKaI
    ZNtPZcErkXWCBwbjwhie2iNBNSvABwdY7vFJugqjgsy47An76r05Xl1HcWpGioZrt/MACc
    uzSMriMIAM7K8o9DxSaAGxBOE4KDftJgXqalWYziB9rAVaycRZ7lRDgC1qH3BdeFQMwsgy
    1qrfVT6/9BXJIN2AaHVGzyhnLzaodi6mwjxHnCamktTtiwUwozVNcWvYsQLJJS3kRghm/L
    0TtJeaKkg5dMNhIlFzBqZyrO+Wj4zNYzJBCJrspTBx/nM+c0DUYEWRU/t0U1ReE9KupxME
    NSGsrzUVb4VZO9nsgDjUMhkyPmidaHpdbJxtVExiQxFm1TsAsC0OIJIkv70R6EloOuH1BH
    3gZfC6xeUI6UQ9w0GDDkQjK8NKa6XWZsf2tKvBhdsxNLLfVeHHY4FW4hPP0Q
X-ME-Proxy: <xmx:tcUNa4T7XAjpFcX58JBG79RQ-sT7dWDyJiVLlG5k3qj5btjMoJE84A>
    <xmx:tcUNa8oqodkt6zLETnCxMMKpBsA3pg0T564cpi92IUKB3iegujtFlA>
    <xmx:tcUNayw12h4MdR9G47spQCcZL0s6Kh6g8FmIXILsPFT3YBnUotpxJA>
    <xmx:tcUNa5I1EclKYgh2MPMytrmkWze2cFRGj0ym6flpx6o975bUPxhgLQ>
    <xmx:tcUNa5YkWKZmp-J2D__UxUU3bJ33xHkZeciihMDkbE7jPlBfCDXxYPbg>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 13:51:33 -0500 (EST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 13:51:33 -0500
Message-Id: <DN8RSPIE1QRY.1VVV43E8RCG75@fastmail.com>
Cc: <git@vger.kernel.org>
Subject: Re: [PATCH v5 1/2] repo: add level of concern reporting
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: "Junio C Hamano" <gitster@pobox.com>, "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>
X-Mailer: aerc 0.21.0
References: <20261102-b4-repo-structure-concern-v5-0-2d8f37b70b75@fastmail.com> <20261102-b4-repo-structure-concern-v5-1-2d8f37b70b75@fastmail.com> <xmqqwlq8wqqc.fsf@gitster.g>
In-Reply-To: <xmqqwlq8wqqc.fsf@gitster.g>

On Thu Nov 19, 2026 at 2:44 PM EST, Junio C Hamano wrote:
> "Mark C. Chu-Carroll" <markchucarroll@fastmail.com> writes:
>
>> "git repo structure" computes a set of statistics
>> that are useful for diagnosing performance issues in
>> a git repository.
>
> By the way, I find it very troublesome for this feature to squat on
> the name "structure", as what *this* "structure" gives the users is
> not about the structure of the repository at all.  You are giving
> various stats on objects found in the repository and nothing else.
>
> From the name "structure", I would expect that we can learn various
> things such as:
>
>  * How wide or deep are the trees the contents are being tracked in?
>
>  * How many branches are active in the repository?  How do these
>    branches get integrated?  Into a single 'trunk'?  With many
>    maintenance tracks?  How many?
>
>  * How are the names of these branches structured?  By topic?  By
>    contributor names?  Something else?
>
> in addition to counts and weights of various object types.
>
> And more importantly, we should be able to compare these structural
> characteristics across various repositories and projects.
>
> Hopefully it is not too late, as "git repo" as a whole is still
> marked as experimental.  Once some of the subfeatures in the command
> prove useful, hopefully they will be given a more appropriate name
> and UI and migrate out of the experimental "git repo" umbrella.

I basically agree with you - I don't like structure as the name for=20
this. But I'm coming in as someone who's enhancing the features that are=20
already present; it doesn't feel right in this change to alter the whole=20
name of the feature.

I think these are useful tools, but they're awkward as "structure" commands=
;
perhaps in a separate change, renaming them to "git repo statistics" would=
=20
be better?

       -Mark
--=20
Mark Craig Chu-Carroll (@MarkChuCarroll at gitlab)
*** Software Tools/Math Geek - Software Engineer at Gitlab
*** Work Email: mcarroll@gitlab.com / markchucarroll@fastmail.com
*** Personal Blog: http://goodmath.org/blog / Personal email: markcc@gmail.=
com

