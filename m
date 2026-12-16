Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.44.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438702;
	b=PT8aaZ826KIEK2C9Wi+LMaYpN2vSe6Wk0g+2f4PzIsEVFDirlDPpHHpw/ILA4LcUscsV
	 5qM+NWCxDXmIVv2JZXMFMtM8jiI3XE/hUXJvRcHQ8Nk3E126y8ngMnHP62m39pb9FbNyr
	 iZg/cg8J957d2pzo2QLAn1h7mmj7/jtR/kOD2Yt1eHspo2dBacyrO+lGPuAw6gw9Q7UBb
	 oretfqjj97yUZZG1nKqav9DI6/hHxlxgjICBfOumOpGNFuIaqzv0HWUS+VC0DhJI/GQuq
	 4LCNn7a+goTeWY1TYIb9IDtiE1pfni3fH+dl7erRn9E15AZrgynYcKYh2+Y5ihildhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438702;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4RsVDZ+57GgYnxfZMlsgoRmBujjprNhQAWbpZgjtoQw=;
	b=ZjNtQsSqzssneHQGP9PP3Q+XYP0aYHl+5uUntJ/HhGfQjfGXJTC+jqlFSZpF6G1qTiER
	 KY8G0C0+a0p0eULv7Est/Fdh1oiskZ41k1vbR1uhXv0C+c0P/3e2zPmum5iI5LImjN5TM
	 GkL5l2oIT8K4t4p+2QabmFv8VJhO9YIF7R8xN29H/bz74poPTJ20sYiWFjJCejAGXl/jt
	 Fi/T+9ZmgpAlxSm10KlZ5S8RBeXQyGH9YC9HfUiinSfDfJHsu+iJci0NaQ9WVlslDRpB+
	 FaYmEInFfDm72I8ARMGCOtJy5tn+jCM1+HJjJMNTVp7rz9FI6DxhZ369VreUrUbFB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luehne.de;
	spf=pass smtp.mailfrom=luehne.de;
	dkim=pass header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=Lv+bfH0H;
	arc=none smtp.remote-ip=188.68.44.187
Received: from mail.luehne.de (luehne.de [188.68.44.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877B3606A337
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 16:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877B3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=luehne.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luehne.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=luehne.de header.i=@luehne.de header.a=rsa-sha256 header.s=luehne.de header.b=Lv+bfH0H
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=luehne.de;
	s=luehne.de; t=1797438699;
	bh=4RsVDZ+57GgYnxfZMlsgoRmBujjprNhQAWbpZgjtoQw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Lv+bfH0Hd/3aROfbckk890h1rc7TEJj2moBnE93sQaNpOqJuY1bfELOpw06S9yMj0
	 1BU9hdN5Eu5lAdeZNGDxbLhk5ync3UpEnlBCAYYJW5eGiYVVkI0gE7aHTvvSmq6p3W
	 WVm0izHlPTcJbfoukj23VeIZB3RtdydbacNVmZ4ER+EDhdett2uRlFGOwhMWjh7yBc
	 DqFEAqYXlM9x5exjJTWpmnXpvBZTkf3i2B2eGuqzGozvJ8ebsvDE6Iv1fCdV4/jzVu
	 +0yjQ2nL0UGNHWLBEO6YphPAtbpbfHn6UTjG+XN0lr+T7dGS2hqEA4kXJqHFFfpbXg
	 2/hVUBtCohQehL3kvHJYhHATvIgxT4ryp5AaasUVYu/y05p+eQLvCkL6Uks9qnheOi
	 wDVvsHYMp/o/iJkKWsOi/ELl2J6vLIj+SWHFBQOnYVZdgSPPxjT4tbRcrcNUqIb6YL
	 9OdtOgt9C1NehzOvwZC6hadiOuM+seW9JMA9xbgwUCBYr+O5o9AC9e49B59QR80WQ2
	 TEFrzUcktVSm3p2k12cjKOal+Cb4f2sn3GsfY0uAUDcq8JTdV5JQbVzlleG7I58YdP
	 kUBT6NpKQRS7EfMXMLclR8a3CCDEYdotXU6SLjsMoOw0ocGTisBlz7HVfckyJhYoA4
	 AJZ5BAx02qKYALNlHtY+n8zc=
Received: from [IPV6:2001:4090:a241:82f4:3c4f:36c4:8a0e:3599] (unknown [IPv6:2001:4090:a241:82f4:3c4f:36c4:8a0e:3599])
	by mail.luehne.de (Postfix) with ESMTPSA id 317721E0159;
	Wed, 16 Dec 2026 17:31:39 +0100 (CET)
Message-ID: <32b59c43-c20e-4f15-8e30-f3e791af0960@luehne.de>
Date: Wed, 16 Dec 2026 17:31:38 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] commit-graph: die instead of BUG() on a missing
 parent
Content-Language: en-US-large
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
 Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
 =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <394accc4c1d650241e135102814ea8a446733842.1797264867.git.gitgitgadget@gmail.com>
 <ayEFrQrnNOkaXrqi@pks.im> <0cdf2c62-f2fa-4dfb-9547-304fa11ff49a@luehne.de>
 <ayJSNXnaHu23rkcO@pks.im>
From: =?UTF-8?Q?Patrick_L=C3=BChne?= <patrick@luehne.de>
Autocrypt: addr=patrick@luehne.de; keydata=
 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 pw==
In-Reply-To: <ayJSNXnaHu23rkcO@pks.im>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-16, Patrick Steinhardt wrote:
> It's a bunch of assumptions that we put into the test setup itself, and
> it would have been great if we could verify those assumptions in the
> test setup already. But I guess with the tests it's okay-ish enough, so
> I don't mind much if the answer is "no" here.

Thanks for clarifying. The key assumptions here are that the layer merge
reaches commit X before Y and that it drops X while keeping Y.
Unfortunately, I don’t see an elegant way to observe this from outside
the commit graph write, other than through the “missing parent $X for
commit $Y” error that the write reports in this case, which the tests
trigger by design. As the tests check for this message specifically,
they would fail if the setup no longer met these assumptions.

So I’ll leave the setup as it is in v2, unless someone has an idea how
to verify these assumptions more directly.

Best wishes,
Patrick
