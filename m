Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981958;
	b=NY4M51hHDDGemJDabnA3bEP5IG5yWeuwHpm4TjZ8xVbHXkQAD5yhghoW7s63dOUXQALA
	 qp3W26lAixGPNprhU8zlzQWZ0JVg9Y3jjmg4ZPLzrViDyClmC3khi+Jbb59ev4L8q6PRX
	 DK0QyrkubWXiS4wdoPSyDC0CiBuoO4KhRTDI7b+oyy2neCB+JcrJitO1o2funk69Y+nLT
	 PIXZYlju+f50D9Ikt2mIJsC8Huk8RZUunz+7uYBhxqITd5TEYX/oMi7Efl+tkEvpg33mz
	 9xL5gbxIuUzD3+68EAk50yqVnupFGhvotc9pZtmEnLIMB+Im6BxHgAGULTk0/TYLzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981958;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vl4Y8pDYN/Q/bGtoTOGDKTwrqOLjECtHkyk5daA4mBw=;
	b=qaPO9SVvWPSJtEhq0i6xsiHJcitYz5XsEQa9dKvcpclBPATB3am7Bl8eLVx0UgWmF2Vu
	 p5z5Dh+IY5xvkog2aqB7u6UO9mMeVFf7b2pCAJvRNmKDjRZuVgwU2i27g7WBCCAZF/Urs
	 Q/QWvxekOc41cZoXRuAqn5nAVAhJ9aBaRpOvaN2nivUOZKl7+w4BilTojOx7K8eYEwm4+
	 qmUKaPD/Ir/wtNuz2fXbCSV1JzXHs5oKFgczD+MG6ZWiZvrzHEJst1G+o0nPQrWJhcruR
	 XYs5Q5oqMsLr2BLwGBv8MNm/ujRxPZE9Y/XcNTIVyQ2gnAfhdnyOkupN+lFQxtbHVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ca8AGLpK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JQ+6Kkay;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5482606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5482606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ca8AGLpK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JQ+6Kkay
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 2DF4B1D002B2
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 18:25:57 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 18:25:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797981956; x=1798068356; bh=vl4Y8pDYN/
	Q/bGtoTOGDKTwrqOLjECtHkyk5daA4mBw=; b=ca8AGLpKyIyfTgWYutDbtUFYeg
	dH9EiJE8tIwvpVBIKd9Nm9Qc/nXv/8cQYZopvpcVTmrTYqeigG70ig758OOeNxWY
	UbUZ8+tg0zH8qwMd8wFywNDAxZA2WeKSOOdG7In9YYdCz4iq3TiCIGfrx72Lsw2H
	oV4gs/yK3hvzWy6yAXZ+DqpljrfqSDbelSNG2WhS6zRNBoFFy8GqK5c6Ie69MchI
	tH1M7aJjNRss7e3epeNAZltAv/aNHBvtf7gtzUec2d75Na8OqnGQwDpRhnFYhUik
	qCRuO26EoGHPNssZ4ZZIFdOSTaaGZbMN2uyBElN8J+oMTxDa4Wyx5obmk9Fw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797981956; x=1798068356; bh=vl4Y8pDYN/Q/bGtoTOGDKTwrqOLjECtHkyk
	5daA4mBw=; b=JQ+6Kkayz40evK5xE5QbuJSvtDtNP3kbMcacZiyyQlNIiNgZLuq
	X0upal+eEum7XKWje9eH3HuJonNakSykCPU4Nfro/Dtz6c2Czp4JMdw4tYggCQQh
	2NKhs/GVT94EpIaqTTjFQMcQfANxHmxi87dpO9MMyMOm2I8m7NG7d85Io1JjWaPm
	9taied6hbRnnulPBmcAp5o5NxJkKGrmZ0v1ou6uMB3PX+d14hfsZcN7yK32SIAch
	f0V0FKG1oH7TMzveBkTghR3khkiWh332EFVh/1DqGMl8bpnPTAyRY7w0BN5GsWl3
	nRYFJECiMVP1CUrH0718iVoGFMN66JpeD+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797981956; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:j8VD8lqvLaQTQGtLdMywTY8MA/mk833ryr6xS/9XinmVaBa
	dJqiCpMuhfGI0xKX+qL5JI4l+3X+gw+mdKZmjP0csAs/uP+vLoNmGIM6ZVVjjiZC
	ncdLron/7Sa9FfaGVW0qTmU2kf2pt4yObgYIAd/0rjm88o4u92KCivb15Vma7PEv
	B+qLnIc2w/WbDL9esyKQNdlEQyJJYh3DyFw+6A03d5P9LzZ6f9SvYxd63uLocY9c
	863NhIkOkFU4E1oD2IpZBDfVF6u8GffRExVoCnNQQukQ07nhYmWZtnUQBbEistpl
	orj6jV43O8NOzPrdJrBw+Yu/QJ8cqNTG9QZvMZA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:8pk3okL5FZjScngNq2e2WVewFD1eLco5XH5fzLlOiJI=:dJEJs1jGpTye9kiAjdMcpm5b/woEiZg/BNMT3B8/VUk=;
X-ME-Sender: <xms:BAcrazYuf_9uWLiI3zyIM5sRbqT0C8C2umPZO8QowNNo0Eph4rhBtg>
    <xme:BAcra5bxod36BxXqehU4K1NU2PpcciShB6SJGyuX7C_M_BG51hPdJRhHrrIwgCJ8a
    IKQAEf4wZCp7pNqkZ_txWP6-c02QoYXx4HpK66yjyFklsHrpgRcM9w>
X-ME-Received: <xmr:BAcra6-uMhXhoksaEr4ScmaDXomRQC-r0t9Z6YQOqnt26iSX_hVFCSuZPoR9tFManeqqPJ0pXki_XOFRAtmXB-xH1yuH2zrNEQ>
X-ME-Proxy-Cause: dmFkZTFrly1wKu8VUhwn5ENbuFII/RYlJAubMOAF6jcFjaRdE+wdQFFTFVrdtwBCsIAHQO
    RBPNxg7nbPOtgJRzUI1T5bTi/ntc8h0t0njvBVTxMO2h0X9aGOJdDFbk5hGaxhJFNPOBgR
    BbsuGxL+Vz+ed764Vy+rQDGTTYGN3tfljQ8n9zRjtPhBJCWuXiqpfMURvr9rxDgOV9EPnt
    095nnxIkN3X6qsCXSiU17k1Xut8qyk8H3q2Ytp92BTxyw7kA8GJJujXrwP5HWdO1cp7YZ5
    Dn6/yJmvd9YgzSLmXeaINoC3HTku8zsnU73AB4Zw/Bx9ulRZKU+xvKRfAUdWzMzs3Qumcz
    KAYN81hOOIMF4SfYl+j4k5gJNqTucjalFK1pgUk7sL/QJ8EhvJlD7oVCPbsGdVtlhJnlcu
    U7p3E6xQMEYgwYEe6Fjjo0Qad/uz+TZMY39xgWEiIzh/PlQ7VG2uZCbbUlFamTnS81vZME
    ATE6ovBosyonsToiQxMNSx22RHBI9wNvaYWOWTrgbl7TfAKZSSUfOEeLu3wc8/4N41+V8M
    3TSM0lhchDyqUOerR768g3FuJKgiQDPuYr4cUpF8V3h1iQ7BIm6/6rFe+e6DfuCVBWLKBY
    q/tPUeMCo9bEFpN9810R65cyBfd0QK/LeT0Iv+HQ7VqHloT37m3van6gZvYQ
X-ME-Proxy: <xmx:BAcra4io-TOdynyUCWpXDG4QCgEBMGdLld7A_HNJ-IZvQqwxK5MBPw>
    <xmx:BAcra6cnWGnMkNXZf8piaj9_LZOk2DIB2gmoo4K6Peyj4jvWs6A4LA>
    <xmx:BAcra_o5s7wmEdvzyY23WmudkYRJUqifsiDl_-9CAm7m1pZ8v5Nkdw>
    <xmx:BAcra_BeySTUqccksAnJ5h6-kRgq1ZtdzvBCGOquy0szaYNwkE0HBw>
    <xmx:BAcra6tgNNxJj5SeiODZl7GUe5UssHWRr89npX80uJ-r1Qg63Ak8Nigd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 18:25:56 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Matt Hunter" <m@lfurio.us>
Cc: <git@vger.kernel.org>,  "Windl, Ulrich" <u.windl@ukr.de>
Subject: Re: [PATCH v4] gitignore: rewrite wildcard description
In-Reply-To: <DNR7FK7PRZVA.IULBR9B270BS@lfurio.us> (Matt Hunter's message of
	"Tue, 22 Dec 2026 05:54:40 -0500")
References: <07b3498d83424cac87221724b371839a@ukr.de>
	<xmqq5wyjxgyn.fsf@gitster.g> <xmqqh5hx4jz3.fsf_-_@gitster.g>
	<xmqqcxrowzjn.fsf_-_@gitster.g> <xmqqy09hztro.fsf@gitster.g>
	<DNR7FK7PRZVA.IULBR9B270BS@lfurio.us>
Date: Wed, 23 Dec 2026 08:25:55 +0900
Message-ID: <xmqq7bh0sxrw.fsf@gitster.g>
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

"Matt Hunter" <m@lfurio.us> writes:

>> + - An asterisk "`*`" matches any string (including the empty string)
>> +   except for a slash "`/`".  A question mark "`?`" matches any single
>
> s/for/those containing/
>
> Since the asterisk rule is talking about strings, disambiguate whether
> the slash exception is talking about '/' (character) or "/" (string).

Sounds very sensible.  It also gets rid of an annoying repetition of
"except for a slash".  Will adapt.

Thanks.

