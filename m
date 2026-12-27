Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376343;
	b=T1cm+4nthDso1LEY5DOlb6gyaqIhwM3h9TIOz+MWKRjEpMfG/43yrOME8nM6QqhOoXTw
	 /y5todEmwqCQwB/khZagLyQ3LfmG/8oG7FkN0PXhjb+5kTVC5mJPMd8jidQGk1k4ReAd3
	 8+pAuNS9bJsL03RG7zEDjkRna0Q/WWP82XLr6wEQiIuRtA3nv+XUMissXwWjCcAZCpTm4
	 OorUmvpA3fiD9ueOzHBRoyZDfWrrW2pAiTCdJHMCa/RWGF2iiRCLNAekBw8ppNKvFJPI8
	 qQso20PhqDpxS/HYyl7SnAooUy3xbAiGA1vM9gxbqANdAcy4M0yE9ABFNx++h4LVU8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376343;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=PidDY03+4brSl4OeBMA9wpuxssolGKLRjKbJPSFgtW8=;
	b=ISOyWjHX5AmAfryiXfzk1jnBIbqJFgkdg/ilDyh85cfTAoaSpUwDpNPbLLz7zAJ0YhyX
	 fkMsNCKj2FBOIpLrxO0JASocXpfZf3BmtEGbAdVqrIkQmbaqriNGHN8mFQxcGw8MY/bUS
	 mU0iEokUmQ86ISiZjiFOQ5zwpuftSCNFXGK26zJtYFPE0mSXhvXbOUT6FabqmE7I9jNVw
	 TAKsRgeaR09xu2g+perBfzY/q6NcF432TAb5vtNC6m3k7OQNt16/9xBQGAarB+FxG6jni
	 j0wkkMrwB+1sj3DWYZGQ7I8IvhIe0dKbUnSEH8846JYUXW0ZWCFuLawDO1QfbB2qCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=dflvbee3;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86113606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86113606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=dflvbee3
DKIM2-Signature:  i=1; m=1; t=1798376340;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:DKLK8KjaI/XVS9n1fDesBLSC5LU4
   sdlH8pmpkKmvhwu6kB9nDiKrVn/nSjZSeaZAc9vkskHsqn9Kr/1GDvL+/74rKlh4gu3RZW55+Tz
   t0PRj6bw4mtyWPBHiY3aC2nvr1n2W8Ywe8fAlvYXlCo0AvuPAFMh0vbym9TmN39FL2VLDsmqLT7
   JwrYpsGgJJTMtPLzwujn3K3dbFChO1zOIkltySUJo03AR8ST3VbxUGx+JpG5YdyHT+A+qmqTR8S
   LwnB9TfPbk06LfoQeVD/0+6stGzD/AsFdaIM5ClRwgGRh2keLCHGqOdGQyTJ3hCR22XgKC6WB/i
   QL2CesmmkblkZg==;
Message-Instance:  m=1;
 h=sha256:
   jl0uRGAbCCJjMq5ftVJqBhNkC3KOWFmGGLuce36DIww=:
   9OAZ1BegIOuB1r+dI3GwN/A/2gNDCn33LO7wfS6EVgc=,
  sha512:
   mrhgES768cVGjQQQwSGeqMroPyLon8H6yoMjKGM1eA7TbydeUcqCTyHZGg5LD+seTUfXvFqqYHCAwBt1KSnIxQ==:
   brib6lLWn+pxo1gGRqsuB0GA8gmR1AtERE0Y0KXp6udknRwrmKQqK547JgRwhrsh6dglaFLjb1D817NMUOSvug==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798376337; x=1798981137; i=l.s.r@web.de;
	bh=PidDY03+4brSl4OeBMA9wpuxssolGKLRjKbJPSFgtW8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=dflvbee3C8DsDAmYhNuR/OBrWcLB6DP96fHmYB4PGB0PjFBDBmdpvo8ldMr3mP6e
	 ke7gxb9hPJHFtKDCH2Kvf3vN8tsRBkhcI0ha/3akiZtMsotdo+YlrfRO+GCP5BkCn
	 LzUYGyrfopcDDE1faVOzncW2AgPos9kHQWzVi4KEqiPPSZ4rcPDQI9KKmkH+BqML9
	 /m4GUrycuuaHzOQhx/UEUX8mUQ8d3k3jtNRJsXOOIKo+ut4wq5PIyXu2eRUM6DL3k
	 uApS5k94xnw+4m9Mq6x9v42un086NoOPrOxC1IgOPC0dS2I3RXf3CksPxkli6DF4R
	 m7estxb3xKmwh/TLrA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MYu1C-1xmK6D2c7s-00W8f1; Sun, 27
 Dec 2026 13:58:57 +0100
Message-ID: <196a6d1c-988f-4cf8-9b0d-c8e540229c36@web.de>
Date: Sun, 27 Dec 2026 13:58:56 +0100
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
Subject: Re: [PATCH] grep: fix matching of ^$ at end of file
To: Junio C Hamano <gitster@pobox.com>
Cc: Git List <git@vger.kernel.org>, Jeff King <peff@peff.net>,
 Johannes Schindelin <johannes.schindelin@gmx.de>,
 Olly Betts <olly@survex.com>
References: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de>
 <xmqqfqvinbqu.fsf@gitster.g>
Content-Language: en-US
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
In-Reply-To: <xmqqfqvinbqu.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:0maawUpLMtRe5BpzjNXUcX/5U3wGLutx3e4r1XyE/Q7eeMJXQdi
 0/S+jiPmP9yVjalUINGWk7QMcyBExmHlsDAhu8NblDPhBdY5KnMecmwxbdXSeVq9q8fBidi
 8qfMI0ZHC2HSg06Gkgyo/P5uJQoFocDc7FrAWtmVsHp6w/yb6XH3NtRkv43jR1LJuJvvRmd
 r1GRdqc8jIo/Rv62FFzXw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ZEAqofVro4w=;Us2Pw4vFGpNwV1ZaznVQQHiCvSZ
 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
 mUY/9ye35EpWBdP62iHwIn83IhfxmcWQX

On 12/27/26 1:34 PM, Junio C Hamano wrote:
> Ren=C3=A9 Scharfe <l.s.r@web.de> writes:
>=20
>>  grep.c          |  2 ++
>>  t/t7810-grep.sh | 18 ++++++++++++++++++
>>  2 files changed, 20 insertions(+)
>>
>> diff --git a/grep.c b/grep.c
>> index f9a26e30b69..56b419c80e0 100644
>> --- a/grep.c
>> +++ b/grep.c
>> @@ -1649,6 +1649,8 @@ static int grep_source_1(struct grep_opt *opt, st=
ruct grep_source *gs, int colle
>> =20
>>  	bol =3D gs->buf;
>>  	left =3D gs->size;
>> +	if (left > 1 && bol[left - 1] =3D=3D '\n' && bol[left - 2] !=3D '\n')
>> +		left--;
>>  	while (left) {
>>  		const char *eol;
>>  		int hit;
>=20
> Decrementing 'left' here hides the final '\n' from the rest of
> grep_source_1().
>=20
> Wouldn't that break the expectation of the show_function peeking loop
> for "git grep -W", though?

Yes, this patch needs c11430e9031 (grep: avoid hanging on trailing
whitespace with -W, 2026-12-19), currently in next.  I should have
mentioned this dependency, sorry.  In my lazy mind this issue is already
solved, it seems.  So this patch is both two years late and a few weeks
early. :-|.

Ren=C3=A9

