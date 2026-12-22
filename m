Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971902;
	b=0aFnXydNVOH8CXps5ii8xmol4shaVn47/OG+VlnHwt9NedE94yq3T+emsz2aaMAxOJLP
	 L8z53DNwEA0oO0QUYPcnEYa8dLaN+44atJv9R+f9pXkXuIU5PSujSKW+SibpvMmEGRdR6
	 ZEhwyyfvOej2u7sa2KboPGOpT/tCIfsHwexcAtuqcqa+WT/yz0OfU3BsZZbszt7AOdIqw
	 /31gFLsVcwPWoJius4kaNZK9FqZmACfa/c1LcuaiX25aBGgK6BbH1vUCC9hFoqMfK607u
	 E31wCVGVXyL3sHbGVJBJfhDMA3Y13mvRH3KeC8VOmyw/aqq+1FeNnkeZrdaYzEwdWQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971902;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=XHJzF/bqMEFPvLHnhP6vsWkqlfGsm5lZXifnGodF+hw=;
	b=nO2k5QfbqCPzm8nw3iWEQHwJD85UZKMeas4E0SP4CPcgjw1iOnnFweqo+VrUyIfujLiz
	 6xfdWk/eex3s67PcWC7Z7Izsx7LweXXUmF6pHr41F900obIHWT+s4dsO4u9FPZB0Ie5xA
	 TM71jT/er7cj1a368vaYFRFgz3MUdvSlmuBSEUbKFmeTZGG37h0DcNsTsTVXr/bfnZJ2G
	 tJrKE48ioehYLt7w6hDFSoWr7KI3b4sSV73yGDYmoiAxoCxtIxYa3BhjDwmzozceBrYGK
	 eJfr+kJi3PvE07kCNOtYUpOkrmOB7S1hpMXopvkhtFNtDASccmhsQCHx2xpuWva0FNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="WJ44uyC/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WXFuMgtw;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194F2606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WJ44uyC/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WXFuMgtw
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 66C647A0160
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:38:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 15:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797971901; x=1798058301; bh=XHJzF/bqME
	FPvLHnhP6vsWkqlfGsm5lZXifnGodF+hw=; b=WJ44uyC/pnSK54AGOk6d+xmmxL
	UTiKWDdS0XqJZtb/ghGD1yMmc8fKuV10zn7o7z34AK2bBQ7d8AOPOKk7quKbcwB6
	MsOipee/72DyVwdtHncQfr3AXtONgcWz0jt67Hlrp2G78uD5u15iYZebYwLG3RB/
	lGbKPis8t7Vbn2uzRpX5+7+sJPRdHoy2lzdLh+ChdzzQq8k1S5iePFT/y+Oz00go
	l2Jxv85/pLtRX1cAsFl5A3QkjJDQj4UmsR+dyJP/9+xazvjSmIKlR1Fm3H7nJ7VD
	1gNRtqfa9s8Pd6zwrqJCc3nXRHVGvbLO3s4lf/mO1LPXrznherXUySlaRETQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797971901; x=1798058301; bh=XHJzF/bqMEFPvLHnhP6vsWkqlfGsm5lZXif
	nGodF+hw=; b=WXFuMgtwMIdTVy8+dfGAmz2kSzqrCMWYL/QlLMFIbllN1tBm9tT
	z5gr5q1Nzsufw5/nsMgQAmCzBmCXibI0+l8W5X7WVc9qdTj5JobbXMPKrsjIpblt
	5wbjXSBYajOVh+oJ0kTu2B7kMFySE3REhZmFL9JanRominpoQKVO+hM4r6N3wypS
	C8KC8vfPijprNik93hiOLODs2cRAAoywqJwYgzjKPBwr0srfkqJ8metnUm4brUoq
	aYVoIicy1sKKj30ZiCdab6fFGadndWKKRM/bHlw9zSSk2s0n4L+I34ucM6ZM2/2j
	Skr7jqbPxKKblQwAJJpNhE0LkCy6qvmC7Qw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797971901; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:lfofCZj2G2MaywpUQjU7WC5pUYPTkDnsk6aqT70/bd+XVQ1
	/a4iJWGnY4Jb3M5g2D+qxgShsPnqAYlYe56dmfqVnl5I77EjqhP7s02BLDmTthqP
	3Dzr3DIHSd5H/402PEjxDG0gW2ah9LB3pvnqouMZOIyoOiMeWOAf5LHYMt7PoUEt
	7xoYpkOTun/slF00dZTeUZnSyynk4vb7xE2CPoht+EIUMMrH3xuWCzCNcJJtvwSY
	xujl7tWM8AsDfT6fMNiZejUw/RkYD+ZsJ6IwwnIs5joM9V1nLSS65OKaW+TFd/Hz
	Rf/b2ovVkWITTFxIeHPM+C8ghQkGBL0KXAHYOCQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:JgbvpJQp+m6iHSHUA4wnG0Ic6jSf1sMrQlGIz1uylQc=:O1NF11ZRwG2MMRh33/7BoNy9gasm9BTBW/7yR4rQM9E=;
X-ME-Sender: <xms:vd8qa4yn54fq1cUS0TSC4ZvMmGxMc8M2RWCLlKEGh-bt4Ocgbro7cQ>
    <xme:vd8qa_9fq9Kq0ieRO74fBFa1AuVeTVVL0kcdiZ3of7sfTL2fAt8BNA5gnZ4NVUZvK
    uNuF8nfpyEXnQzAaxcyGT7xA_0Hxg11rrEqXDN3nQMEvjqPY7wdilQ>
X-ME-Received: <xmr:vd8qa0JUDpU4cQTeehFWgTunjdIfcW6RxCF9G3IUJQMI-lJIzaS64_D4DUbm6TLIR33KqIYRhhQ7OqEpD-pa5ViBWsqmRNz3lQ>
X-ME-Proxy-Cause: dmFkZTGdXVkOvkqaKKJgEQFAFtjLpv7w8mca8gFl/L+Iu+mqegKvHc4cK2wsZI+i3KEOd+
    Sh/0im+mmne+hklC9dy5t/JVrchBXwOe2b/by7DB0uxeUtwTm2YXxkAoV00P2qN6zN9AVG
    4Rf/5CJjp/1tsVkrc+gt9UpOwNinf6r+0xrF3Q2gWlvctGhN6OGybuzByX6ESvv4I9pp1Y
    NZxFzOqMIsi13ewaDJCqKZIyTzc3i4GZXu4c+M2LUBoM7o6qf9y492Ag4gQoBhVktvWe7Y
    /UmxEeM1fNk8JnS4HpXPLUG1eolrdbdcFNHMSIiybMp4KXzOR6ahiMTHZ0hj1PiqP5Ynmt
    gaKFTu7PW1quuCOJj/81JgYoLODjq4WPfjF+9IgYRkD/l8oJGVB2QM9hYVsb6PMRchYQ5l
    uyFskCRe7GKZk0poMoBVjvBT6z2GoREFexEm7tnxg8Fci/P6XGgUWsZe04olUbTZdqqF/w
    xgejofy+nT/KfLJUfINXD66qvYEwKvDjljmMbe30MEU21AubL82a9dEO+IsI4NCu2XrLAx
    slqNo7MBV4VM00Ktkz+qP1VIGnYOS8vFW1AEETJ8nLKz3UOdnXiQ1lmjwl/nNZWk2ncGvC
    kddCwZ7Kp//EMb1oouVqOcE3hJWfD8pZ6k7QA0mHMAFczcbe4m9b+nlqAquw
X-ME-Proxy: <xmx:vd8qa9ebkiNbHlXq8f_1zXYVhmIy3COnb6ZAF54D4aOrHIedBNpH0g>
    <xmx:vd8qa79TGWCA7EQWvj2pYcNlD4qvEsrMcEUQoLa-xMPyvmCQZ-axDw>
    <xmx:vd8qayphShHKoFHbuW4TFH7dUreoCVUVgbUsG7j4UZRzrRYaHPC5kw>
    <xmx:vd8qa4CRtzwAorqX3b4ehxKO-Yl7pXC3Y0PxsKTdCIYJh6WqpmBECQ>
    <xmx:vd8qa7Q7h-jQ9ufFx-8-DnwiuBwyIKMroHayuMptM2mcyB9sU4RjIuUV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 15:38:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <Johannes.Schindelin@gmx.de>,
  Han-Wen Nienhuys <hanwen@google.com>,  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 3/5] odb/source-loose: check object size when
 streaming loose objects
In-Reply-To: <0170619868c8a7d086ff2ee8e19b85d3d11dfa96.1796728916.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 12:35:23 +0100")
References: <cover.1795069177.git.gitter.spiros@gmail.com>
	<cover.1796728916.git.gitter.spiros@gmail.com>
	<0170619868c8a7d086ff2ee8e19b85d3d11dfa96.1796728916.git.gitter.spiros@gmail.com>
Date: Wed, 23 Dec 2026 05:38:19 +0900
Message-ID: <xmqqqzf9t5j8.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> read_istream_loose() streams a loose object until zlib reports the end,
> without comparing the number of bytes with the size in the header. So
> "git cat-file blob" on a corrupt object exits with 0, while writing a
> different number of bytes than "git cat-file -s" reports.
>
> Count the bytes and fail the read if they don't match at the end of
> the stream. As with the other errors in this function, return -1 and
> let the caller report it, e.g. "unable to stream <oid> to stdout" in
> cat-file.

Keeping the error silent here matches the existing failure paths in
read_istream_loose() and avoids storing an object_id on the stream.

> Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
> ---
>  odb/source-loose.c  | 11 +++++++++++
>  t/t1006-cat-file.sh | 18 ++++++++++++++++++
>  2 files changed, 29 insertions(+)
>
> diff --git a/odb/source-loose.c b/odb/source-loose.c
> index c157ad80d4..cfb2a35ad5 100644
> --- a/odb/source-loose.c
> +++ b/odb/source-loose.c
> @@ -312,6 +312,7 @@ struct odb_loose_read_stream {
>  	char hdr[32];
>  	int hdr_avail;
>  	int hdr_used;
> +	size_t total_read;
>  };
>  
>  static ssize_t read_istream_loose(struct odb_stream *_st, char *buf, size_t sz)
> @@ -349,6 +350,15 @@ static ssize_t read_istream_loose(struct odb_stream *_st, char *buf, size_t sz)
>  
>  		if (status == Z_STREAM_END) {
>  			git_inflate_end(&st->z);
> +			/*
> +			 * The object must be exactly as large as its
> +			 * header claims; like the other errors below,
> +			 * this is reported by our caller.
> +			 */
> +			if (st->total_read + total_read != st->base.size) {
> +				st->z_state = ODB_LOOSE_READ_STREAM_ERROR;
> +				return -1;
> +			}
>  			st->z_state = ODB_LOOSE_READ_STREAM_DONE;
>  			break;
>  		}

Stream readers keep reading until 0 or a negative return from the
function, so both short and long streams hit this check once zlib
finishes.  Even when the entire object fit in the 32-byte header buffer,
a caller with a larger buffer drains the buffered bytes and enters the
inflate loop where git_inflate() returns Z_STREAM_END immediately,
triggering the comparison.

Looking good.
