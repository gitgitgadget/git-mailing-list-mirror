Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989199;
	b=Uae7JMY2vEDB92tUm4aTr6GBcAsjiFQWWNl5xeP6GtI1Fd+Ks9JrAH0ID0PBfhISHM00
	 2uvF22omG/ig+f+U3qeHgdwsm4kNH0Cf6EV17ClumND/Gw0t7ZVvnAsBgXn5oSXKgL+LG
	 9hDqMUhMmGNdVfULsmICvtOvDQmws54YTWQIJWgIjz3zE9WJ4Cb3jpl9GzPCFh7dM+1Zq
	 ItrlRvyZBd5elJt23VWnesk/GrKXm4lOIMVFjS0SVCEjfdFQhxif22UvtfRSbyQ/0Kzoj
	 hOKMbmsQ3CGIDECydsmBAkTTNb5DNhKD4IA8GAv98eLEv/mEOaza/yxFRt2ScKgZPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989199;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=NCQkN79ihBZ1XMjxttkST7DWQUotqHmQ5wcf+Lry2cs=;
	b=3elbP10xB15HWzaZ0AS4JoQ0UB/S2j/8rtxjPATON1vvwyDReytSYxLptO7HhsTipN8d
	 tbw7zsfvOHKB+I2OOBddo1H5cyVJSBIpQaq6cAg8p04g6ma3dMHqNf4HML6vMyWi1udjm
	 9eKhz+S79ba73AGVR2UPAoA6qIlm16zqgF3Nt48PJ+oWhi/qFG8j6zAtqZkCS5/E75/eE
	 5SxelA9d7M3hUMK1X1bv2O0cXYQWuW1qLCn6jgrZvZ78jCYRHwlnWvYBm6MAsH//gXpqo
	 v7aptdFbqy4LJedaiKIzLP3GzJnfscqZ4bCdjdUiFYjoeOajnhUZHM+1U5YyPVSesnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=UtoLBors;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="qTm5j/yL";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B89606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 21:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B89606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=UtoLBors;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qTm5j/yL
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8E298140023B
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 16:53:17 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Sun, 29 Nov 2026 16:53:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795989197; x=1796075597; bh=NCQkN79ihB
	Z1XMjxttkST7DWQUotqHmQ5wcf+Lry2cs=; b=UtoLBorsIn0LiO14lP+gBNwqIn
	QIjkm5WmbjChCb+Uq2XOPQ/vfGDHk0SP+OQrRKKoo8KyBzS30jqPh3O1tWWC/aGL
	BBNBj+dD6/L+bsKMd8hCGhrt23yPKg6k8eouTjUzqh5fKsFBYTZEvttNEVja5uQB
	Rj/stfE5xdzmIAYivscZDom86uQv97I5oSmWwGuKstOU+nptraMaIaTr4OUPDSMo
	v265NTvVereDB1PoxqJPNZnY6pkIs5fRU6E/KR7j7l9gMiZbtRUomYLfKs+0aEgp
	ueUhxGG4OEvGoYtlUzv5Msv15+L7iT7cQO+ZHpufSvgWm5fAuIwTOB0j8wAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795989197; x=1796075597; bh=NCQkN79ihBZ1XMjxttkST7DWQUotqHmQ5wc
	f+Lry2cs=; b=qTm5j/yLw8HqxsYT1PH6tLQxqaiHoZZoUXGqZuweGpF72DGJXVp
	Wy4W20SvgAja15oYd8gsA8pj/1QhDWizn/HgXSf3Or7U0bmPrCUbVhR1g/n8llqU
	yws36hUiFxcGv/Q6aGzbsiOmDbq50LRM+IBiSlxMdCtNukDjptNeojF/pvjYJhgE
	9UHZDTmEcNK8aonz7jg4gshxeABJiutyCufjOYj7h+1qRlYJ2aX8iSs4rS/4S6sa
	fMGHBa5ie6fpzrSe06N4Hf2LSAnrlFOD1BgI0WlrEFevujRtBrbqdUZCg+Aggzpz
	7tm4wjLKCzkd2PODAZJJaupUYog0wmtpbPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795989197; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:K5E5532qlqpGUJm3TcrLj8PZp2ztgqgEQylspHrbwj0G+qL
	hGNHu+BteTM1b8uhgxAb+zcbXOJJ6Bd/p/TJXAt/jKaryW/38zzX6OqtulcUVCg7
	BntNchEB3T2p0/uhKKOl8C2jRHI7W1/wyWAHvtmPHgTqeMeeGVOuJbYO76242Cp5
	Q1fayv8IcNaxAhoRIy40EbdkiOxF1t3bd3C+/C1KbZ2+1n8G/kfl1AEFmbtnLYIe
	ph4R7Lh8PQAg6GsFeSe3nOKx+QSapk66MnBYc/ceuNbDBFdKQpMEapv4nrgPeiDH
	G27H1Aj9ifxS1oON2gE0AvYhbwM1pqSd8RhNDBg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2sdOAlIlEvZQgW3gMJF7yHL7P0jnOohsVzMk07w9GG0=:GAvFOQaKNLKXRKZeApVYSfpfw4+Ykf+fD+qaMFgKKYM=;
X-ME-Sender: <xms:zZ4Ma2ooQs3b4-JITNr_YBwy1KFITHDosFZhWFbl4adi_PM1J5rOZg>
    <xme:zZ4Ma7oxYWYtIj6xC_8Y791iTJy27ruvaXfm_V4x8s_cWbMS9R9tG5Tr1xjo3cyZU
    boTzeZMDjeow78UTrKqscyvjKqZBE6s0VcPGT1pugQbXEOk_kjbpgw>
X-ME-Received: <xmr:zZ4MawNWcXvMJxAleCUXJVhYu2nFdSuUhvr4X7u-a28ZVLi9F_eLQ2DuQBHmBJ3Rfvh9qmb2SeW5Um0d8B8JoUXgAeglEphvQw>
X-ME-Proxy-Cause: dmFkZTGhF754zlgMB26xR0OpmtVUvL2RU1SxS+hyzKT0tTXkWT2L7rbWhwmfK31XSN7hDF
    nWOqeZ1TwXu5CBlXa0yoGLOjuHEzu3pAxzgcoefAJnouLdJkLmcSPszVss9PCCBiKLQ0m0
    mFiyyhrVm4wDV4Gq24UEOOEXhpdwG3VwfjmvZ6KHcYQukmr3H2klUT/pF1zJKGL7E3sw+f
    iIeR70BvtJwJctXTYogJFAUGhopCHqeuwnyYJy7OM1EF2t9EZxAWJzUXYIp9Gm3DQgcHF9
    94eE6yQfA9iks3NQGoKUHD8m/5n0q50Ix5NQ90f9FjBrehn6B/XirQS3NGwWdWyQqZGRlP
    bHU9WbCJhVScRD7iemOlJnlH2Tgbafr68FujDTQTpMmOvk9ZbMzOO+IZetOvBHOuT7GQqc
    7eITsdJi9NYZeTVl6lfUoM8EmW67rbuQMUWRB7hUC1HafzXIOVGSw6ig7ZC8QoDBXR3XpW
    Yus22qpvllOTj0njvR9+v7y3aMJeZqL2RlOMJJ2t+A71393OEjMPwMXJeMilsEk/fFeUrd
    ob1Z/JnTkwhCEgmbsBIg9cwJE4O6G/alp9TLmwr7m/KG2bRHNPTdbPyJYuHoYqGoTagaRj
    YssgksIDIKVxUlhEyeuIHiQt2jV6S57TdEKGx6I2NY8yTxJiBWBw4D/kEP1Q
X-ME-Proxy: <xmx:zZ4Ma0xfbCBNyb2FqHsAk1ZNBXiwpenJ7GaoJ2G8eF_UImw10-xgJg>
    <xmx:zZ4MaxsRFJuQjqfeMAArRAcLyL2VhK07yLtriU4qY5U1UxW94XlgXQ>
    <xmx:zZ4Ma17YY4zvM0KlAvKDHrYcw1iI9ThkHC2Shz2kLrwIKR-w9wb0jw>
    <xmx:zZ4Ma4Snev2YLoXPsR2MlV5KSf6MmfJCHJoi0SfNXv-Q_LJjlOPvcQ>
    <xmx:zZ4MaxNjC5_98IVA728uE5NsQAx4ztOIbUwMTr4TcXZsiVNPZYusmbKi>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:53:16 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: tboegi@web.de
Cc: git@vger.kernel.org,  curtis.allen.smith@gmail.com
Subject: Re: [PATCH v7 1/1] read-cache: do not trust a size change when
 conversion is active
In-Reply-To: <xmqq1p83flbg.fsf@gitster.g> (Junio C. Hamano's message of "Sun,
	29 Nov 2026 12:13:07 -0800")
References: <xmqqwm1no29m.fsf@gitster.g>
	<20261129152805.758456-1-tboegi@web.de> <xmqq1p83flbg.fsf@gitster.g>
Date: Sun, 29 Nov 2026 13:53:14 -0800
Message-ID: <xmqqh5gze245.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> This paragraph describes checking only paths subject to conversion,
> but the diff itself removes the shortcut unconditionally for all
> ...

Sorry for a doubled message.  This one was sent by mistake before
completing proofreading.  Please ignore.

