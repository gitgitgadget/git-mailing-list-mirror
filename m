Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350826;
	b=NYOJlLxaWCdRyY0uJylSz1SnxWd6uMNyP71uyu7DuBf6C7rt2O+CmLD9+1q3PEMfFYJu
	 9/nfkos1DGSxgJrOkb4OhTA7NyTuo+juT70rI6AH9YDgVGdwvzeO4FvQSX3qvDk/vorQm
	 leTF+rLFpf0Z7hIKsHVNMTa4Qf0NrZjtTXbb1G68CqpIOVSgQ4FH6za7OGRtuoyIOAcy6
	 FrLXFnHHh/WMBExG9V9pRhW7A675OS6tIK7Q4qDTt1dFBBtEjwZCMY+NGlLSkc+B1pDRk
	 EXP4qsf6fvEueymyciUUjs9XL8DTub+aFQfYYNv0KRHcXzD0QGZ9L+N4eo5OjXOi9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350826;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zVGNdkFlDVHQO8H9qhDvCEAmUXiI/0SIHK8VSjX6PzM=;
	b=OKyb/oJLg1/kqh0LJK+j3KE2lhWjzdwjHzaeONRkthcvzPoy15Q2BekFhNyNWay/jGO3
	 2/OfSqSzaZJoLgOKypcV5TAYFzBledXuYsisRVjYmeEcEeWghfByWM2J1F/kJqaw7CsZl
	 u3rhFY19vni6xn+zhA/1a7lBkopS97A38AkMKYgxZUSEmBkrxf9M154LigqGZk/Qe0shI
	 UcFEOF+jr/3JusRTOnfpeWSDEzr5EKavV+VcwRuu+a+/tN3UxJVMWgu/NQbnLjTam/7zE
	 /wqDf38VQKXTF3VkoNM/wD9s1UeZa7a+IsacHCOAQzdqMH7BAaQFDKqmnhb7DzvEgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VVDzLQMN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AbzIWtSk;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DF0606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VVDzLQMN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AbzIWtSk
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 180FC7A0055
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:07:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 11:07:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797350824; x=1797437224; bh=zVGNdkFlDV
	HQO8H9qhDvCEAmUXiI/0SIHK8VSjX6PzM=; b=VVDzLQMNQFvkK1MDhdfYaq0tT9
	wOw6V6OGFXnHxLc4AgY1YP2H0J0Aan88NDab7oH1sg/2Ae1qleKHjVTbsRtep6Lk
	MFGlMJMLKSuYdV/z8NkiQ6agWUJs3HMLu4IiqCQbrbEGZzNVMBZh73GcLW43gpTD
	l46UM9vJO7lWnMArBVsShb7hRQguePwKxiP4L6QPO8mvfyyZFD+CfUtnIgSpd5Au
	FYC6hEl7/JuwPuf+n8PKAXW94gd2CegM8Nz0KdWaYKsBnB9HPOWUFSfoyZ/7tByX
	Vwyg27GurNF8EnvT6hqnkLEBIEtqAvYbYluepR1IOLms+UY7PS31RJXjkPvQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797350824; x=1797437224; bh=zVGNdkFlDVHQO8H9qhDvCEAmUXiI/0SIHK8
	VSjX6PzM=; b=AbzIWtSkLr+JWxSAece5i5Yf0oYjOnvCnkkAAKDZA8VIZbB5YDI
	4uXdzI7E/lJxjlMckGilA4dS3b6acLORxQ+JA9EAsQAUBKSSTSYpcGJEpt0dllfZ
	9iUCaMoUrUYuJOSsrEfuUm0510Fidoj/bBd2gLu2CKDsTXabX8p0UR0Gid92OtaW
	kEDzRzMNbVyzDatjL2iz8EQjOMhhtvmPAfAR9hMMz5ucaTxZZwbngMtmRCl/TrZb
	Jm5vq1/JIXTMhyY/w16XLsCUD6qKq6cbhBt7oVDCld0NDTsp1AbwtaP/WuW56NEm
	LwuP0/WDGtdlgH3LZAjCSGxgls9Uh7JSj1Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797350824; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JbDshzZvNoNQp+8jSxMWsZQyXCi9Sdb3DoL+Bp0UmYDPpvM
	xU7nSt8AQEAs3c8ruOviyLkRniAB//mWKJ2ozFyY1kNcPAsom/pl5mTPb8XbX3a7
	dl6kDxXEhFpbTW490hbqbR/PQlL5haH8NCHYru9+E6KFmwCraTMS4uf3zjqImOL1
	go2sv6K6r+vkKe6z9DFnBxnArZlkqD0APu5NSOV7So9ynUaY6LYdbdqblDTfx4Tm
	YJGXjc4xKa7ARME/iazjZUsmpPJe/P5HrR2NhZbi4OzrwKAXRkLknObay38y+F/U
	oCXbTABCRcU6Jx6QRKRTSEMl9kl6gKaGV6irvDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:w+lCxgwt7uJrHbimKgMpRo0toFBCpNlEVVLrj//fASc=:l2N6OC9g7R1ImMJdzuA46TkKDarGti2LTHL050SGY24=;
X-ME-Sender: <xms:qGUhaxPhuiRgdRQs4wG-Jc7QLiHRuE6vZh9_6UGJ3fTtFsMWSHFasQ>
    <xme:qGUha6-ne-QGrlzlpENdNJ4YerGhlCLaxB2Ejy_ht2QFQdab87HonFhgkwK9_pK1r
    KpE7Xw8cK2Z3LHcXwn-k49WIgZfpH-HX6_rod5GZvT-_qJF-pogSCM>
X-ME-Received: <xmr:qGUha1StiyZgzFTr5C37i7_YZlmjumJohumWcE66nMuKu3B4X1UY64jP_SgmIUPJgYQUiw>
X-ME-Proxy-Cause: dmFkZTEKEbi4BAEd0NoP8uA8LxPlLs5NPP0zhD3q9G+iyU3dlakhs/n3s+2T4h4rixs516
    rAJp3LxByH9tUeEMm7WvSwwa27Gd5ZP0FL1BgccGhBzzmDjHRIqowYUpUulNVQ5PNPFrg6
    hSH5hUh5QuT2udszgDBY4alHpTyf96wBvGszdXUy5goe0jAbNmQITqAOqyki7fL6uI78WZ
    BILvpKecbidhnOm4cQxKSKic0HVM2bbopQW8DW+hvrXznYKKW1GqdFWy4CL4Fit+tDIKea
    tYNL/qkgVKkrOm5FXNEMUmUqq8CkuHCVMj7g06cDl/CgfGIiPksNeRNo/4MQW4ordLPbn3
    d0r04aqjRS/Z7Sf9xW0W5xD0JJsAJdjPx2HYzG+9PAmGJ/HjCTDjAirflXq0US10+f7cT9
    RRPbmFdm+xrYW/VymUUmDm9r+2ifXFQ/i8THa21qCrfPJRUdVHQ9hBnrc4I71H63brs/01
    XZXJogfBhiqxQnQ8LUzGTQTse1dPN+uK5iw1Y8DyYYyBcojZPkw7SAeMOBSykTWoG0xTBu
    U9I+snLLR2sZJQC3G/KnM9PDs5HszVwlirv+Np8hVFw9KJjN3kQcn1l87XGjKIpZGr1zQl
    +Z3FxUxi9q+9zRho3kSC1WcdIdUTa4HyDdK7UuJiyusOqjyvh5vomyjV7SEw
X-ME-Proxy: <xmx:qGUha8lSwmGsXLmq5jyBw1_w-Ti2NrdWMoMNbgxzUdMZHBQCsiSC3w>
    <xmx:qGUha1QLq4LvWOEBoej2tUYYA6zVSFXsur7klA_Xmcy-U8iHEPqNlw>
    <xmx:qGUha6OYB-fCN1AvhIom0vFEJgdk31MzKvSJYEkq-AabdTlfdav_ew>
    <xmx:qGUha-WCjclJActZGWvpPZO6R7_XFiZPhb4kOc_7C27vl-2ocePKVQ>
    <xmx:qGUhaxiEm0pqG-wdwbhDKmrc0miTg6kpG-JdYzNMN6pVTNjTj7QS9l9V>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 11:07:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 9f13bde7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 16:07:02 +0000 (UTC)
Date: Tue, 15 Dec 2026 17:06:58 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2 7/7] packfile: skip closing packs marked as
 do-not-close
Message-ID: <ayFloo9wGErLhFGr@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
 <20261202-pks-packfile-global-statistics-v2-7-bb8be4aa552d@pks.im>
 <877bhar2jg.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <877bhar2jg.fsf@dev.null.iotcl.com.invalid>

On Tue, Dec 15, 2026 at 04:23:15PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > When closing a packfile to maintain the maximum number of open packs we
> > completely ignore the `do_not_close` bit. That bit is only set by
> > git-fast-import(1), and as that command allocates its packs manually it
> > wouldn't add those packs to the list of all packfiles, and consequently
> > we won't ever try to close such a packfile via `close_one_pack()`. But
> 
> Well, sorry about that, but it's `close_lru_pack()` now. ;)

Oops, indeed.

> > that feels like coincidence rather than proper design, and the result is
> > rather fragile.
> >
> > Skip over packfiles marked as do-not-close to reduce the fragility. This
> > should not result in a user-visible change in behaviour.
> >
> > An alternative would have been to just drop the bit completely, as
> > git-fast-import(1) is the only user thereof. But we can't because it
> > calls `use_pack()` indirectly via `unpack_entry()` on its written packs,
> > and that function will close a small packfile in case the mmap window
> > happens to cover the full pack. But we also call this function on the
> > pack that we're currently writing to, and closing that pack is of course
> > counterproductive.
> 
> Thanks for adding this paragraph.
> 
> Overall this series looks good to me, apart from some tiny nitpicks
> which might be ignorable.

I've fixed the two commit message nits locally, but I'll refrain from
sending a new version just to fix those.

Thanks for your review!

Patrick
