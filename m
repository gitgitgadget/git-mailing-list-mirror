Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391407;
	b=y3WLfDRqHBIQLg3u3BPmXTisH0dDfmLJkORgdHNRIqea8W7sSgY5xrckrOP1JpuumqZo
	 x06fb9Y65xCVJP/UFwy483B+L1OFBqr2YZvIy/FBobRJgAVjhss4AtMdyUixRebY+/2po
	 FUzoNTvOKyJPK+YBt04hpO5nlIZ4pmuhJmaHy3dBvCinjvKiAVkLfJ9qYoXy/q6XeYIoO
	 sFXvESNcnPN9mnTj71S+yjLa3CtZ/qfj+fgZENil1fzO/Y5siDdTEBQDjTmOZ//ovQQju
	 utVTGrJTz0qVcZGLZjjL4GWi6gosUhhjAgDZw8kwpkV3TApnZ3TFfCYHTfzvXIs6t7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391407;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=O0lWhDHIUVOBehvH7zW4ciCXOsKu8zgaQ8JODtsKQ28=;
	b=YI7nfPovXjtgml+FX3l8PUxGD/V0NwsjTU9fiZYmYFpthngWYdnvKxcOsoxnH5vAFAGX
	 oHtpn1u4+WAQy0XxdDhu4yjbwwD+cKAEt3eDl3T263zDX/GpxlhQ5sk7IR3SD4AQXeI3Z
	 xZxkgTUMmiiqkEhVbUlqXM7bXQ+0EvqZRK2XNbTdRUNJ8+YEUtq2IIEbYP+Nib4N0Jpv5
	 +Zma0aM0ngHjlojsAw44aL3AJy8qoCFPerrHcF78DdnwHbwMJHmYq1NwBtkMeOd+WO5tN
	 WCSMc6USxl0dQZFWqhbTdsfi7uw5sqYdY3MNA90/TWKBMicAA34HJ02DNBjJoX7t7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Jr1WqIdA;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE015606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 13:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE015606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Jr1WqIdA
DKIM2-Signature:  i=1; m=1; t=1796391403;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:b7QnwC4TbYA77/Y/OiYGz/8Ati9J
   WXo+mhCpY7yuAHvZnFJ7QFO8EW6HsetVzA8CfJbVPELxhmilO+HIG9d4+h7yREKO75+FURL11nF
   NlT9LsWF5bnWjN1NLtd2fUt7hXIGIPM5DWY52hP3sOzne2aKmu9PhJ0NSZetg6C4JqcdIQqMh9r
   3f+jT65iOLzKAso0PT+ZQFWly+QBwhS1ktL9zUcSYQQ9i185leYjbY2yrhNm2+sOJhOeJZ2jZZ4
   4rmtkHB+Kifj8aWz1i2rwDA1jA8ssyElLLXrfHrwpR/S5uv9C/20+PSN0aZVBXXOGgh6HU3oBrp
   ncr/1Dv6YeiS1g==;
Message-Instance:  m=1;
 h=sha256:
   74+51Sfq+0joPOcg6h5BHpdExR9DfmHpP1OuAP04eis=:
   q2aWo2hKSjri1hmY8oaVdTzjFP8ZYo4EUqB3iIgx+t4=,
  sha512:
   +5eMRev3FEAU9jkLrBgHBnrV4HxeWxZmeHtLIMzPCWX5efacKmAGIl8yigIYLVSHdcZkTigEbHtlBSLPLijPNQ==:
   Ifp7AyQa6qEzFO19c14VzVY+1bn/foZ+6MURhuz+p/H+Z1FTAOyJhvzT+oVC9XAMLhfYkZspuYQJxcnewJNt3g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796391398; x=1796996198;
	i=johannes.schindelin@gmx.de;
	bh=O0lWhDHIUVOBehvH7zW4ciCXOsKu8zgaQ8JODtsKQ28=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Jr1WqIdA3YeVmw+31NSR9kajpH3cdlUKkla60RXMuhfdhd3uQoZtgetFqpMtBgvo
	 yhbh7Uv0TBLk29uEyGYaOg9Vs5jiQiZy9j0by5gDC8Utr1n6xiHs9kIPRNDOYZkdQ
	 8biK2LOE84mq2sGDO5/OIszjcRLM1UJ0GR1DzW9Vs0KxxOzKwq59vep+TO5SBpQTi
	 wSm/1WpwJcsIIWJDgL7M++9snaPnwto5jaykczXV+gbOJeVBVMynknP7BAHgYaVjG
	 2AUvvmcoknoqmOM4tvKUcrJ7t8zVHglvyDJmMCSQGrnAP11LD2NAs6W4kqPwjdNRX
	 ggHstwqIJqrYy/gohg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MEm27-1xfrNl2stX-009tXg; Fri, 04
 Dec 2026 14:36:38 +0100
Date: Fri, 4 Dec 2026 14:36:37 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Aniket Gupta <aniketgupta3001@gmail.com>
cc: Johannes Schindelin via GitGitGadget <gitgitgadget@gmail.com>, 
    git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
    Phillip Wood <phillip.wood123@gmail.com>, Patrick Steinhardt <ps@pks.im>, 
    Harald Nordgren <haraldnordgren@gmail.com>, 
    Simon Richter <Simon.Richter@hogyros.de>
Subject: Re: [PATCH v3 5/5] date: avoid overflow in approxidate relative-time
 multiplication
In-Reply-To: <20261126140819.32139-1-aniketgupta3001@gmail.com>
Message-ID: <81015180-e580-f909-6a22-7dfe175d5822@gmx.de>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com> <pull.2253.v3.git.1795640149.gitgitgadget@gmail.com> <23ec6cf8f08ec63efe7b868d78745940e8475ed6.1795640149.git.gitgitgadget@gmail.com> <20261126140819.32139-1-aniketgupta3001@gmail.com>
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
X-Provags-ID: V03:K1:VO7HdxhINfWqzNxmefF/ZN/PqW5ykEGyTNEIejJyj+MI1vqQWHz
 X31i6mBZI6yXhh6r7fug0LmSrsXGoGn0c2KrQsoQKFuuQi4Ws7Cp9lfu4Lm4S9VcWiiItrC
 oLCAK4WdKMUwikBh2tRiU0YYKnJfC8B+MqFpT6DHf+SMRihK1VyPyGEZNtfmw+0RbbWpu1W
 auIMs4w8nqu+pK6vzswWQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:kS8S/9cTNj0=;Oz+ZYQoh4/K93nyp54+1w7UWsgZ
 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
Content-Transfer-Encoding: quoted-printable

Hi Aniket,

On Thu, 26 Nov 2026, Aniket Gupta wrote:

> > The product must also fit the native `time_t` range. Report
> > arithmetic or conversion failures as parse errors rather than
> > saturating the offset.
>=20
> A result before 1970 is not caught. It wraps around because
> update_tm() returns a negative time_t and approxidate_str() casts it to
> timestamp_t. An explicit time at the epoch, east of UTC, is enough to
> hit it:
>=20
>     $ TZ=3DAsia/Kolkata git log --since=3D"1970-01-01 00:00:00"
>=20
> lists nothing, while UTC lists everything.
>=20
> This is not caused by this series. Duy sent a patch that dies in this
> case in 2011 [1], but it was not picked up. Returning 0 when the result
> is negative fixes it for me. Would you like to add this here?
>=20
> [1] https://lore.kernel.org/git/20111031231320.GA3857@do/

Great catch! But as I only am trying to appease Coverity here, I would
like to leave this out of the series.

Ciao,
Johannes
