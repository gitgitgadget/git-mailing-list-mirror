Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777272;
	b=hElyNGfgkK9IrRFTl8Nq9ABdYl+jdvFE68w4XJintvgnkZFRgNVHllCPqlyjvspSWnxl
	 A0UOjY8jLz/KwkrdfoR26o4m+K5pC400Y9gTg8Z0ByQPvpGLG/BLaGIh4PYZicX40kFRm
	 9GFb/TXx9Yzn1PSnpCQGYw/wKMgm9kKODNkp14VhsS0fNIEmytaZizW+iZNytgnq/Yx5G
	 4Fu5J1Gp4T8CBpbNDwtU6afEh6MwWaa/k4gTusb//0T7W0W0bm5uyqulPBnPE2wRBFS98
	 DGXBNfqM5C6+DoaeOaz1MW3RwCIMuijAHxg+u/EdNUexvGatq/din6QQ7J+llOqH2Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777272;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=/XewTrBmAVad8rHvAHqdvuY2/x9Zv+3qH5+SY8xf5wA=;
	b=idzLXm8lYt2OOQkYzH1ZDGmnugAWxxkzXA6ak18GJFHjwf9AQtScc20Gy9+lTzmank5y
	 CFjP3HKMqc76xU4vRx4sCKwOC2bRvyXUuOdZX6j2X3q09R89J/bkdghAied/q51CV2nQD
	 eZGTF7e1RDE+URli6y4scesyzdnH3K5vB8M8NF8GgKo836bk+BIDjdz1xdAPuBnLOKrWh
	 6w5x1+RdUJQxHZBS8VLo0h3EewV6dapLsYOUB3wK1h4VHE+duYgVLvWB6qHa+s/Tb0l92
	 j+bOnBOrEfADEwitDHyDcLoztAwJD5p3TxZ1WWnJamSdPRDmZ+BulMI2l6W/nklVYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Xvtwmmx8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="0/O83icS";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E007B606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 00:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E007B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Xvtwmmx8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0/O83icS
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 90D4C1400169
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 19:47:50 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Tue, 08 Dec 2026 19:47:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796777270; x=1796863670; bh=/XewTrBmAV
	ad8rHvAHqdvuY2/x9Zv+3qH5+SY8xf5wA=; b=Xvtwmmx84F3ycs0+256ncS48+o
	oVBSERX+/TvHZ1188gveIoiC/C4idLqeumZLykqibeXmBTwah1hzn/NBX+1432TM
	nAWlk5buAnTBX1PCKYESskIS3SKKDh3PROBdexWjz0Q6juCDt4n0DHPnM/WVSn8o
	GWW7m+Gjq9IrrO7BA7FZHvQtYfiF3VUrIW6UfdJ1TUnkcjINTgonY1mHj+odVNzS
	5pSbzVia/4veTVmbUzVKkXvTVuscNEZfgSdH/S7oTUl93PtSfDBJTwVPGs66J/MH
	gcGywxNTjlpwKutG9dfZB2MmjcZvYaHc+u2fegpGkCZFoJT1gMsBF2l9jXGQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796777270; x=1796863670; bh=/XewTrBmAVad8rHvAHqdvuY2/x9Zv+3qH5+
	SY8xf5wA=; b=0/O83icSaBEpWiUZ4D555lwQp6FW+WK0P5Xf1I7A2Zhu5sD6S0E
	F9nQQ1DwED3ykDLBn7E5DlkOTqT0NDc5V2aa/6FrEkoXxcJAPt64VP1GsbMWx3vu
	Gv+lGkKpI7HzHWJaMqtJylT98VBJhWwGFeFgwMW7HKmKz0lwCXHbqnBTcMeIgRuP
	rz5FBWx+SECQhXbHJzfm6IsngEQHMkl9cofKaH4YF6WrylGupG5NCxJaVMlSN2rJ
	B7bJiRxSr1EjmzsrgpdtgWqvFHXvJDq81IB/RiTLwla67bw42eUcUa5esNQigeO6
	QCz+yk4Ql6aSiuP19nrFzK0VhBAiyCD8Z6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796777270; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Z+BpYmGAcqsHSBXlBGhiY8dDmq8APT19KkrWPC/XYugQghR
	/a9s4xz6USb2sSTgzbW1iiF32zeyv+vZvxOUiPZr/6GBESyWdjnopellP9jAZ/lR
	8CZ8aksN+8syjhgg94+XlTJrDjakWSDOJYyWIDMl6Gmciu7qiaOHjf13j1EjJADi
	dXozDsTr6hdvl1qBDSIOClfKrT31/xymwWzOY6sN92+Yx2WFLx8iDXj4dTMr6H+C
	xINGaYTnyWQX9udGk882q83cmGK2ocH4SkpIkZZCiVbD3BcPSSl4fdQgMdaaju9h
	jv90ozx8IbborpLVMWqmBOxjuWqLpXPntyAhGbw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:lssS6Jtm2MhHnQy2GlVurcHFJ4sKPL0NUTsZcZ+/NTM=:uCktlcJm4jjrOLDxm3BpN1ir8a/4r9yX8eAqffJJA7E=;
X-ME-Sender: <xms:NqUYa9hV8NhXHT09FazfqJD_nbV7gByIppF4YGgyjCyER283xForRw>
    <xme:NqUYa0ShYr1NM6EdAMCZzHhGBm8zutW8jkvYz8WroRtFZWTvRUZE5v4TvpRdb3XaW
    HE0i0YezzIXo-Ej-j9o-JPz4eN7buZtolV1XUY8xIxb7hx-MsrAVe0>
X-ME-Received: <xmr:NqUYa_Wd1c0CoYue8m7q6yoosj2y5msL92vPoP-HuwD-pn6ncEzwNDXv-VP4mQ7R4Pw53PWeixxwnin-6YbIbzHspAumtr9HzYdA>
X-ME-Proxy-Cause: dmFkZTFDXZz8ocPGHu3wxqNOLvNfB+VxbrhmYSAr7hvmJsa01KfgEmlP207UDhRXl1cQWT
    PR6RbEC+fcU5NfT3n4Dr2ZlDEwQjFqyOWyby20nbeU1pGs3puAmf/6X4PnMtWD0Y2Gdvi0
    HFu6SddslL3axUXqhLhU0SGJx3RGZ7xLpFi1W4Ibdr3eTHIK3cAKScdFfvt0aURYxEiL20
    t54id4stO4u0V0yD/9iE6nRP+Kkl9EwTKBasv5iBhXJkPnY2Zo7Y3xqy/0Yma+8MSaWN4f
    IOOevzJiusu+U9hj/HqDHHwFwegy567mZXT/loZBiP2JJkgWxOrptFUL5zjK5zKg5ZZpOt
    Ye1aS5UFmvpImvoQWvTmyeFq8jU5f9tUJt1aTjXoHgHecqwO6HwZlKj55Dn+DBBhPpif00
    TQguFMRXcPA3qA9MqLkNOZu3f2Lk8GhVoQCTXrIAjf4JPZaPwdOC258Zxt9Nclh4hfCw3t
    G6a8xl7lsyNuepOK4Yx/k0HTwbu99JGUmVjve/AIrt3B4rqTCt2LWvO92gKHUAB1FpvC9B
    tJzk6ocg8vfq/Yeq/+jltkBPVKpatvOGq7OoYRdZ/f/ei2yVZziIBxtauVaHw05ndCS/4b
    a8eVJOe09dKivS7MmC5XPEgvea2Ls90wAXaCOy9dxQ/CHMylxgzpBk6v1JFQ
X-ME-Proxy: <xmx:NqUYa4TNaTKRiqTECdbF3NkTwhdR1UvxktmXLs1XIWfODz4ARRKwZw>
    <xmx:NqUYa5ntFbssKaf0MwvqYFBQrI99SLeRSFaNcgIAmFq1NfVcD0nOOg>
    <xmx:NqUYa-7_JmU7kuhkpVSmBCuq6Fqqeuf3UUbq6FeHw8AQqDQhdDsJQw>
    <xmx:NqUYa_gnzeLG2bB47sf7lX5XzluBBKTRwhaKyTieOp6PHj0SF08pTA>
    <xmx:NqUYax-0LEWY7lAtQnfQFJrhxf5WZ8atFLLZGNGoQtx2FcdC2v6cmh4K>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:47:49 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Ravi Mistry <rmistry@google.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>
Subject: Re: [PATCH 1/7] repack: do not filter non-promisor pack with
 --drop-filtered
In-Reply-To: <CAF+mdidOd6isZVkfqhUzJVTduBEJsnszFNq7W8cTB9DDeFK7=Q@mail.gmail.com>
	(Ravi Mistry's message of "Tue, 8 Dec 2026 07:22:23 -0800")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<817654ef5948f8f42fe2e4e7259c59a6887ee29f.1796672422.git.gitgitgadget@gmail.com>
	<xmqqjylkxie5.fsf@gitster.g>
	<CAF+mdidOd6isZVkfqhUzJVTduBEJsnszFNq7W8cTB9DDeFK7=Q@mail.gmail.com>
Date: Wed, 09 Dec 2026 09:47:48 +0900
Message-ID: <xmqqcxrbwa8b.fsf@gitster.g>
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

Ravi Mistry <rmistry@google.com> writes:

> I will briefly mention --indexed-objects in the commit message in v2 so
> that part reads more clearly.

Yeah, that would be helpful.  And the "--exclude-promisor-objects"
option is also involved, right?

>> Given the error message that is triggered when the "else if (filter_to)"
>> branch is taken, it would have been more logical to write this part like
>> this:
>>
>> 	if (po_args.filter_options.choice) {
>> 		if (!drop_filtered)
>> 			strvec_pushf(...);
>> 	} else if (filter_to) {
>> 		die(... --filter-to and --filter are incompatible...);
>> 	}
>>
>> but it would force the strvec_pushf() to be overly deeply indented, and
>> is not necessary with the code after this patch, because the check done
>> by die_for_incompatible_opt2() near the start of cmd_repack() rejects
>> '--filter-to' whenever '--drop-filtered' is given, so what was posted is
>> probably better than the "more logical" alternative above.
>>
>> It still feels a bit brittle, though.
>
> Makes sense.  I will separate the filter_to check from the --filter push
> in v2 after the rest of the series is reviewed, so it is neither deeply
> indented nor reliant on the earlier incompatibility check.

Perhaps catch the combination of --filter-to and --filter=<spec> upfront
where other die_for_incompatible_optN() calls catch other combinations?

Thanks.
