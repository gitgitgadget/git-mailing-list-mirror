Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.209.179.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231175;
	b=2wtgF6mXkeWAw6BwWnOR2AeJD5vrJWj921y4TzAlfpVgSTKPHM+dwnVoD3V9T399pdVY
	 TOrc2jY2RUAbJkgV8WwgahmmywCPOSjc2feE4Y4jQUF27dMlNeKN668EUCmNwia0qZIwF
	 M1L8YXuH5RMbtQrIjdB3Cmw+psxgXird8GZeOIxwUKO9bKVIGvUnYMRTgtlgDDqP9SLCD
	 Y++uBWMJVxMLDT/Z6IVkAabLvWxdftGK+SQeA8r6/gxgi1nI0moymrcaRzgh+3pi2mz16
	 ky7z7yy2dCC2H1m2JnpJKqBAhE8UfsJHKZcoINAGHFBpfjmwCC1ofv+BfgNFLs/QS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231175;
	h=DMARC-Filter:X-Virus-Scanned:Received:Reply-To:From:To:Cc:References:
	 In-Reply-To:Subject:Date:Organization:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Content-Language:
	 Thread-Index:X-Antivirus:X-Antivirus-Status;
	bh=z3tYyXXlZ/hKio2n5TXPA7pELoZA9oznI0PfRBqme+w=;
	b=op+WiADfAjpNyCWLLxeHcelTy0Xw4Z1gCDWiSG4U/ZqS9Etrop1AZWW5J7jDHiS+QQeX
	 lCB3w1BPSkIgacQ/OxsY5DmIb46MTiY9SOh8xOtX4Aa0pqX3ikT8G8FPh5MSchp4ocenv
	 5K/SzFKi+l0tmsbVE4/03j1n+6kapZMgkB9voHfQQ5PtrRRHgzqhSCPmKsDlLmz9zuhdo
	 Yri4ToThzUO7VttUodAP+d9Ggx66d8xmM4CjHEI8MXDpppf9EUloMi7jXA3E93jtlaowP
	 Cb+O0FsNTGIZTXAdPf2zcMC+kkrESWYQeWN/uzl75Vs/BvbvckPycMhCVnwJ+lyOo0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexbridge.com;
	spf=pass smtp.mailfrom=nexbridge.com;
	arc=none smtp.remote-ip=185.209.179.11
Received: from secure.elehost.com (secure.elehost.com [185.209.179.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114BA606A33B
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 17:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114BA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexbridge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexbridge.com
X-Virus-Scanned: Debian amavisd-new at secure.elehost.com
Received: from Mazikeen (pool-99-255-187-253.cpe.net.cable.rogers.com [99.255.187.253])
	(authenticated bits=0)
	by secure.elehost.com (8.15.2/8.15.2/Debian-22ubuntu3) with ESMTPSA id 6B2H64343040869
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 2 Dec 2026 17:06:04 GMT
Reply-To: <rsbecker@nexbridge.com>
From: <rsbecker@nexbridge.com>
To: "'Todd Zullinger'" <tmz@pobox.com>
Cc: <git@vger.kernel.org>,
        "=?iso-8859-1?Q?'SZEDER_G=E1bor'?=" <szeder.dev@gmail.com>
References: <059301dd81a0$a9109690$fb31c3b0$@nexbridge.com> <20261201230524.W1hmljSP@teonanacatl.net>
In-Reply-To: <20261201230524.W1hmljSP@teonanacatl.net>
Subject: RE: 2.98.0-rc0 Does not Build on NonStop x86
Date: Wed, 2 Dec 2026 12:05:58 -0500
Organization: Nexbridge Inc.
Message-ID: <061201dd827f$69f934a0$3deb9de0$@nexbridge.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Content-Language: en-ca
Thread-Index: AQKbl86wu8Tf/41+uKIjQ0CxEB7wdQG4YLvEtcALvpA=
X-Antivirus: Norton (VPS 261202-4, 12/2/2026), Outbound message
X-Antivirus-Status: Clean

>-----Original Message-----
>From: Todd Zullinger <tmz@pobox.com>
>Sent: December 1, 2026 6:05 PM
>To: rsbecker@nexbridge.com
>Cc: git@vger.kernel.org; SZEDER G=E1bor <szeder.dev@gmail.com>
>Subject: Re: 2.98.0-rc0 Does not Build on NonStop x86
>
>rsbecker@nexbridge.com wrote:
>> The built for 2.98.0-rc0 fails immediately on NonStop. This appears =
to
>> be a portability issue.
>>
>> cc -c99 -o tools/precompiled.h.gch -c=A0=A0=A0=A0 -g -O2
<snip>
>> tools/precompiled.h
>> c99: error: Invalid input file extension"tools/precompiled.h".
>> Makefile:2947: recipe for target 'tools/precompiled.h.gch' failed
>
>This seems like it may be the potential issue mentioned in 8d3a673147
>(Makefile: precompile "git-compat-util.h", 2026-09-15):
>
>    Use the ".gch" suffix for the precompiled header file, because
>    that's the only suffix GCC looks for when searching for a
>    precompiled header.  Clang apparently looks for both ".pch" and
>    ".gch" suffixes.  If we ever encounter a compiler which only
>    supports a different precompiled header suffix, then we might make
>    the suffix configurable via a Makefile knob; but until then it
>    remains hard-coded for the sake of simplicity.
>
>I don't know anything about this, but some light checks in the git logs =
for
2.98.0
>pointed there and it looks like a good place to start. :)
>
>You might be able to confirm this by changing the suffix from .gch to =
.pch
(or
>something else if your compiler has a different preference).
>
>Alternately, you could define NO_PRECOMPILED_HEADER to skip this
optimization.

Because we have no precompiled header support or gcc, using
NO_PRECOMPILED_HEADER=3DNope works fine. Thank you!

Randall

