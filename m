Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782792;
	b=Ac+Wa4Yf99bDxs8+FC77IxCwUZt61z1eC9n/gOZ7ADBfgYDQbBz65qj5+QGtfUItI3h4
	 BLX3yeX81zRABhUUGpP7/Ha7QAcEtGqswxz8/HcZR2aeh3SkwA5z0th3mTjRNWiurmGA1
	 WuDDRlOqJuIXonNreCj9D6LJGvRhc1yEW+WEPaxd4701aw/jzx1wZhFRyIje2HXsvhcgf
	 +9w5YZjh1UqKhou02W3a5jfe5xxnIaoPh4ESKlNz/9Cp2RRZWmTU4xL0JF1SQwkVdZ2c/
	 8i//ztbHKOSps6/jCQRuAzhkWMaa4kn8DG5POVM66BjfprXZf0H39nLwwqM95fCG4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782792;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=a0Ya1FFLXvDS2bsNbA5ryQ000g4i1a/FWyAy0XsqhuA=;
	b=yLUsRzefyXjcbfM7jQzVeoC/E1AyytNayrIFBWO5mVy1NJFI+lAEzYkvB4l7uNqa/iq4
	 iaQABet9OswuhSq0lZpyDfF26s6+H4FBHGk94DHBdX1yr1Lfzt9XY3hoE2GWsIlnwOGjT
	 OkMvX36lgxHF35lTPj594zENRHlEV6S3YPMKbdL0ztoP3w9ZburVYbRuRwZh8wDprmgI8
	 vcutR0gNEXt5pdBqXlshZQJxcVQqDmVqSg2kTumEb1No9qunskhtXL1WUJdSBKaLeLdH1
	 WQe7SQHV0wUcrzTO6aFEwFAnORIywbU/FddJ9St1DKQiJ4KG230iVPDwdKr4mkvDCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MlDMMNMX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=znh69i2V;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC6F606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 02:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MlDMMNMX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=znh69i2V
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id CD6D6EC035B
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 21:19:50 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 21:19:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796782790; x=1796869190; bh=a0Ya1FFLXv
	DS2bsNbA5ryQ000g4i1a/FWyAy0XsqhuA=; b=MlDMMNMXb5BrE1o82fioWkB3x5
	sHv1KP1G7tSzRoe01G9B/7BY2mP0c0c8EtaeY+RYg+Ch6z3QvatO4HDVssHXankE
	iYF7fzfHYcxegTxXzO4UDuGC1yf0YFqK0nfin55wS+CnRWcVurVLfCW3zAVyCcjN
	nQ2VWkwnEKPc3sXLRRC5I9LBu4TDb77W9FdiFV93YbE6pPOz22UC5omPm7SIeM2+
	9CJ/OXRcMw9qbcC/WEaR1i7v3PXZhqbGCZ6UqH524utVJ5hwDiVpqx8Nr9KvFgcz
	bnDbMWdx+oRL0hXHBLtpvKLMISNPxwLW52M7oTKmtHfUexlh3S6bsgC7eebw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796782790; x=1796869190; bh=a0Ya1FFLXvDS2bsNbA5ryQ000g4i1a/FWyA
	y0XsqhuA=; b=znh69i2VlSqPAZ7SbFjL3WZoishvnAvLeqh6Ajy8KIcSMp2Zk9g
	gQGMbYruEIyEN2sbmPVQRDBW9n6GgsrS3MjBliIOVvhgbEAiGO4YKi9E+2QNGkhT
	B1WKr+dV3H1tbFR7Uq/kIdteyjlpR3W6isdmfpjPEvViOD0gHtqoPw4zzOPjvuy1
	Ohqnm9sILa1r/Kt+d6RuGgkmxpXQfl3Tdzjsk2iVQlgJs+0sP+SxSSbVzud65vUX
	Ie/IBUPM00It0rRQG3sLgYj299ptMgj6QWVIPFk3jge1tGpZ1DNckFitRNN3U9mU
	lNYy5DwhPt3/jeE7wQCYTip2RzNiwi9yedA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796782790; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cM7dfrvJI3bxdAfQBcG4CbPbrOanFEcEjbLQtsM2wIUu+We
	sIHji/aoqmHZIv8Y8mIMZq/IdVFsiu5VbKGqRukuwgjk7TC/Gr7v3rD+g9qw9hMg
	C1ZdR8RTcdyxGeUnPC0jZZuzroVGukL8AnbcyelrTdA6XAnsWc3Q5aWy0UtL1bGl
	UA3esZ7AHJ5eA/LtCKRXMgy6DqoHeibxZhpZwSgCaeePsj4srxROMCsXPzz2gQCq
	8luvPPPA2H6A0ijISsB05Wa4URymJSQz6EXPaM7lqXw3UXig/UIgfD2JZCBUB2xp
	sYUyNfYu+bA615szP4yVILe8hrHm4IaL9LuxA4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:E9wD81O6t2PGQ2j7pUOlyATUyYFarrtv0qsXTnM6FeE=:sZlXKXL8126RY351AARZ3zwvXXi544hqVCzbunXHqZM=;
X-ME-Sender: <xms:xroYa7E7qdzh0K-Y_HkETjnpuayavT3a3diiSb9Q-k8imsfyxbh9Vw>
    <xme:xroYa_NWCKDN4y9vgGhf_Gx3XMRQRxhVlFjUA6ynT5Z1qhZWOepHPH-hYTyfvzQSS
    TZ8aMvy3sON7ng_hV_l9IaGNb3l6hTdxf5-ztuqJoX4jzzCfwBD1FM>
X-ME-Received: <xmr:xroYa1fqwSaU_mWRFFBIV6Ww4FesYflRRoVYD0JrUz63gkH_pwL9H0L6P8wtpQbfvunW8GA0fXa_Q15Ne65fVomM705Ch8oI5cYl>
X-ME-Proxy-Cause: dmFkZTFOMztiwyAt9sH4R9iA/v1/ftomqPmSNwjXnH9oDYgP6WUEO+YFkdqwmh2vsOiPYO
    6v38MYjkzr60AXVirIhN0hXnVr68x17sdAchX5t43IpP6763zvlryNdY80d/qrl93ovSap
    OoWfhzA9oNfTwpMFsCysCzWU+VSCfqHqAUL8S9cGVgidzh3QZKt/ZJSpAfoF0n9t6y//OA
    Twhd1aTfu0iKaw1aO/YtB98HZUh6ncCk/gnieJr/bELHai/3FF7o/sgfVz/JYJxRoNqv71
    YZP3mFgLreTG/xKBX2Wkc3U0G9W4wxJrWxDeRBHqL7WeDYN+BttsKXODhcj0vrjzHBaYj4
    R0HKETn4z8VAdT8DlwQG5FSqk7+ZVcTfulv77d7DbLYG3XnZ59XRWaWVYL0Vz3yj9W8utM
    ircpw2TPF8ecI2nKuQB+aUoYSSQ0Y7JwkYGSoE8U/0rIvJAyHnBsPwo/OFOrPwcd2hssGf
    1sGXZoa3uo5dIDQNTPmdBVQ8F5E6IwvA4B8840ouoKdFzf8Gmx2CZHZitr+s0anghA+SrJ
    CY0443/38LOu+2ytSC/xOpyaL2o2cerjAbsS9P3mOLlkXt7Zsd7gVkorZvc/dDArMhZfOq
    201ShO22W4XWJkuWLpYlKVHn++jeIn95T0+bhixYpFj3agUCbN5O8ag3YD3A
X-ME-Proxy: <xmx:xroYa0sb8Lgyt7pbOD_h6ldNP-8w6RJR-xDOmGjO8u6yGT4eA5ipDw>
    <xmx:xroYa-m9-t7NXarAyKfD2UgeMPp1sdO6Wcw7E9f9mwxWjwaJ25bOTA>
    <xmx:xroYa-yLKlyTkXj7hsxCh2K3NlgTiDoEJ3LvXQG_gaaQIpiwW-YgSg>
    <xmx:xroYa4PjnHNgqZ4Jnk0ChFQv16argYJiXEfAgjWiaCRdo3mXJrfYEQ>
    <xmx:xroYaz9p2hYKOK3iDm_4PvpKBlu6u9m524H-OfrNSMZZWkAHgRPrfYyd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 21:19:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,  git@vger.kernel.org,  Derrick
 Stolee <stolee@gmail.com>
Subject: Re: [PATCH v7 0/3] bundle-uri: do not die on unresolvable relative
 URIs
In-Reply-To: <axZb-yuCfcFKILQ9@pks.im> (Patrick Steinhardt's message of "Mon,
	7 Dec 2026 08:10:51 +0100")
References: <20261105152842.566318-1-aniketgupta3001@gmail.com>
	<20261126115803.30015-1-aniketgupta3001@gmail.com>
	<20261202204608.97770-1-aniketgupta3001@gmail.com>
	<20261206200044.98397-1-aniketgupta3001@gmail.com>
	<axZb-yuCfcFKILQ9@pks.im>
Date: Wed, 09 Dec 2026 11:19:49 +0900
Message-ID: <xmqq8q1zw5yy.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> On Mon, Dec 07, 2026 at 01:30:41AM +0530, Aniket Gupta wrote:
>> Range-diff against v6:
>> 1:  0f15f6c89c = 1:  0f15f6c89c remote: add relative_url_gently()
>> 2:  bcec8bf453 = 2:  bcec8bf453 remote: name the original URL when relative_url() fails
>> 3:  16e6441992 ! 3:  1d3af9cd8d bundle-uri: do not die on unresolvable relative URIs
>>     @@ bundle-uri.c: void print_bundle_list(FILE *fp, struct bundle_list *list)
>>       	for_all_bundles_in_list(list, summarize_bundle, fp);
>>       }
>>       
>>     -+/*
>>     -+ * Remove a bundle from the list when its URI cannot be used, so that the
>>     -+ * list does not keep an entry without a URI.
>>     -+ */
>>      +static int drop_bundle(struct bundle_list *list,
>>      +		       struct remote_bundle_info *bundle)
>>      +{
>
> Yup, this version looks good to me. Thanks!
>
> Patrick

Thanks for writing and reviewing.  Let me mark the topic as ready for
'next' then.
