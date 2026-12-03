Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290091;
	b=WWDYOQSyXOu7+XLjbbQ6NDkRIAu4/7vEp+6IkFkTbhpgwT3+9LMgNfBQnr+JXx2Pa1yl
	 EER4cYfdeSyoztEHvyRwxKr2w5CQunS+MEp/1EkH/hsxqpcJ2+xwWobcxT4J9ucUUQ/6w
	 i+OfTJOBKbgixxVM9+MoUz7WYP45tcNMsjOK2DXtzpz447BqsFU7DQQcGc0mrH/v48XLC
	 Btd1DbP8qqf2Xv4k0q5Db8leApn6AOcgtZRh0em/rfSfhEa5nycv192w3ePXDPoHjCkjr
	 hoTsO9myW0jMDBkxAK+k7/yLNjYPDBqPzRi8JhQfSlZ7fYw2MAYnfgFTlJ7TscTNATQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290091;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9e6OkStVYmjDFJY1Mbj0R6q9J5GoNOjcDSF9d6GfnvE=;
	b=PXYiu9lBxwGF+6unK5nfpC7QE3Ic1OZlnlB7w7tUdz15ifzqJAXvRSjoJsO550Dj5XTA
	 gV7iWxu6pXkHAyZ6CydWannoQiaPoLZRvPi8aIqEZG/WoMa8tGGPRXGdZZG9NqhZit8Rp
	 uCeYN6MddhVJYZ1Uj/rxpx0vfKcJharm9pUCDrShap/SAmjtGs4KDqv9GTd/0e3nI8nyQ
	 OEXZ95uc2F/T5K3rTyNUbykTOYo853k8WgfnVHloZJ72Kxlv3A2B133E7NzmYT29I0cdg
	 zFCVHHAh3RX6AdkN1gDh/W9p8wPUIOy9j+mTLED+C4ofeSbmTBxLW3aUxLi0n6W3lEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b="Mp/YzjPi";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=PLeYNxXv;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9447F606A332
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 09:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9447F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=Mp/YzjPi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=PLeYNxXv
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id D02AF1D0021E
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 04:28:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 03 Dec 2026 04:28:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796290089; x=1796376489; bh=9e6OkStVYm
	jDFJY1Mbj0R6q9J5GoNOjcDSF9d6GfnvE=; b=Mp/YzjPikOOoEcghyxgJ7DFmXh
	zkIsutORujmC8PaCfKmZPge//6IFkStG4HPfelWhfvalKo0BgbGpBR3MAJSoR5to
	cKQgTuZtVvTVbxLx19lg16ThIaI/728IpvD+cOFKcRJSidb+AP9Rd0gZsme6bppB
	NzeZqiqiAFpxotxhrWIP57b2gL3SnUBdcvvcoHEO5jF6T0pRc0L8u7P7UhSh2q87
	xsYHWxDZkyxdlJsKXyQf5b4djVe3v+Wp7dNo64WUhUkc117aKBDf5jMqqkfy5Wfe
	0YSkJjC+CqpTWwepbIvSwlv2q1n6uESp8H2EXlp8DZ0rjBMo09OlevAX+2Cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796290089; x=1796376489; bh=9e6OkStVYmjDFJY1Mbj0R6q9J5GoNOjcDSF
	9d6GfnvE=; b=PLeYNxXvlQ65eujvKSRwCV1JqSm49Ze3aUiTBxQTOFbua8Y2ikI
	AZYn12pQvI+l1eJu1KZQJuamEQapclnJxI3iGnCI8wId3kzHC/Aj40z7xB5Do3Ur
	LW9pbF82odYVeZeNGkm5ypB/9YG3n4rbuonJRRgt+nXnOo3IsWS5JZeHkvynEwAz
	QGR0sn7J4wpCOVWmWZ5oD4A07R69kTdardfgQ5L1y6VlWZyxELd0aGvh6Oj+tDwV
	LYeiVi/TBs2a1P22H2ccy0YsS8ATwwWnxU1GTLpdKZ/LqUwX5d5y6e/9/x8RVCMT
	KHoumKlOXLTCsQmZxuBNw/r8QuPWFfJL6LA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796290089; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TdW6+XoP23Z0KSysP8suaTF8YOS7paT59Dm+Apsu/xIBNq0
	DL2XJS+MO04aKLrPWHnz9c0mPn0vzXvqp/62kJOpnSBljb6HOFbU6NRDkeVQ1LZq
	nj4jRseeSv8cyYwUA1ztEqZSyJoT8T+Q56sOXisu+KyjqosribPlBuYmkxvA76f4
	Sz+02S+Dm4GzTjXXdo031yLxziuM1ehdIKj1mu4rAe3VHEJ2ph7EoVzEYodTsIYb
	agDYh3SkkpUQcgjdKW/6SSFT1ZCjXN4P2K3pyq7Q0Qijajawnj6Ti6yreNf92Ldi
	6VrK41oP9cqS3e+TXLcxTzHmQE1dhvsSOnrRPYg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:smT0G0Y/FkCMkBgYN8NPZlCn6AhN/y3w4CYfaXchCvo=:JErwKOFDdzvD5IPYar2g92+LaJ9WKRfw7vJBhjFVnTM=;
X-ME-Sender: <xms:KTYRa0uquqlbEc2O-Yk2HSe6XP3x45UpHFiQzFmjr_XVZm1CvSWnVw>
    <xme:KTYRa4ekzGOijudrwBfwFfiCM17s5-RCypYs-JFiTBPa31XacO3vuW4K5qBFMD6hZ
    MKQunxzHswYfgls-YhrqHzljISF7-MOF3cOekiAqr5anQFRNmlhnFA>
X-ME-Received: <xmr:KTYRa0xlUYb7AlzDq7ryCv6lQjMMHwX6caxwBcXmgrjPSvXqT5RB1g>
X-ME-Proxy-Cause: dmFkZTGaO9btNdbhQz+z9Gqd9oKbft8Zvo61WQfg5PelA9QjRKNDEMfebfFeqV+OitCqJ3
    IsdswiSP2LHQspZThWA5V+c+bgPoVyf9iD+Sdx4JMfO7ZVQ+tOpXo9EaK3PgxE8z1Tf32q
    6UFSDbrIDu3VJ9QIH0tSbjBZbOuQMRUsF5G8egpV+VN39cWX9Qv49U52b0sN7JpV173zTx
    EcqSCAInDv/lL/TjDTxAlLtxb7Awb2aL7XZz8vZOVrOuKuA38Byy3GrFA0h9qbNbbLJGcN
    Nlm+WL4lx55KP3SV33AVX0J4DpRRgfp09MFM6cdq+veIj9LQl863dRosbVsghJgKgn+fof
    xrtTioPYIeS3G+vKZ5v3FUGvlulcF8haHNNbiBwaQFWWjkGorCdOEce+ET31c607r6EO4N
    k5IQFxg6FL6OMJkmcFiQQxXd0cBRV5IjMiTMVHo8SJPOd8oJh+OV1mk8XogKAss3fkBAr8
    dqG/XRIMOlxtXCv2ZvAP3+IwqvZ1nrWpSs11LeW3a43PKPK35ws2ZC16GU77wOmTVKAWKN
    /Cnml5EsrPFo1DUBLT1tVjB2opogjzhcu6EzGvAbwLFRDS31rw8D8SyK8UVpw6jJi5Rz4T
    6QIiSg5/5p3VkDb+3wY2HBE+Jf1Bcu34Pmofoey8LsLveeiB4iYiRvUF4EFw
X-ME-Proxy: <xmx:KTYRa2F32nQUan1ENaS4afWqXJU6xLeJAO8g_8RRLmqkGV6QlPsxYQ>
    <xmx:KTYRawww8-DAhq-R1Mble1cArTOc7LRarxvn_XCxFF3Cp4f1RglCDA>
    <xmx:KTYRa_uKXEac7bMxnG5bCxyg00HYWa9V9BaAr2z1ePd-2ryPMQJMSg>
    <xmx:KTYRa13Ck2vgx0SJ1Dnm3b9dIbNOL8vy414IZ64mc2A6czI0DfT1LA>
    <xmx:KTYRa4Si36Fx4d9bjw1OuFzLmnRxVBPVOJ_2ZuomqZABLmSyOs54iq3E>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 04:28:08 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3b5a0161 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 3 Dec 2026 09:28:07 +0000 (UTC)
Date: Thu, 3 Dec 2026 10:28:03 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>
Subject: Re: [PATCH v6 3/3] bundle-uri: do not die on unresolvable relative
 URIs
Message-ID: <axE2I1w-604KzDV9@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com>
 <20261126115803.30015-1-aniketgupta3001@gmail.com>
 <20261202204608.97770-1-aniketgupta3001@gmail.com>
 <20261202204608.97770-4-aniketgupta3001@gmail.com>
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
In-Reply-To: <20261202204608.97770-4-aniketgupta3001@gmail.com>

On Thu, Dec 03, 2026 at 02:16:08AM +0530, Aniket Gupta wrote:
> diff --git a/bundle-uri.c b/bundle-uri.c
> index 41c817eefb..4cb5014968 100644
> --- a/bundle-uri.c
> +++ b/bundle-uri.c
> @@ -134,6 +134,19 @@ void print_bundle_list(FILE *fp, struct bundle_list *list)
>  	for_all_bundles_in_list(list, summarize_bundle, fp);
>  }
>  
> +/*
> + * Remove a bundle from the list when its URI cannot be used, so that the
> + * list does not keep an entry without a URI.
> + */

When adding a comment, the question you should ask yourself is whether
the comment adds anything to the code that is not immediately obvious by
reading the code itself. In this case the answer is "no", so all the
comment does is to add additional noise that the reader needs to digest.

Even worse, this comment documents the callsite because you explicitly
mention entries without a URI. There may be other reasons why you want
to remove the bundle from the list, even though we currently have no
such other callsites. But once we grow new callsites the comment would
become stale immediately.

So my suggestion would be to simply drop the comment.

> +static int drop_bundle(struct bundle_list *list,
> +		       struct remote_bundle_info *bundle)
> +{
> +	hashmap_remove(&list->bundles, &bundle->ent, NULL);
> +	clear_remote_bundle_info(bundle, NULL);
> +	free(bundle);
> +	return -1;
> +}

Patrick
