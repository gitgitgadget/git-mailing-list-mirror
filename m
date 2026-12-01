Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097405;
	b=VoxbAT2o3uZV5DqWJTivg73bWycUnCjurXncPgI+oDNUkGSNbF1lWDHPcWjy4farzsXp
	 KKYAGiWT88yzT4z7TKJVnPGTK0kERiUlYIGi+XNps3PnQK7SbQAumHZwknH+QM9E1+Wws
	 D2OY+ZQGu73QO9nqJxxdWFh7YCzsYkwP/fhpI3oGtCGFJcfstG+c9Fefs46HPkZE8azJU
	 uo7vhQ0c652MCdMHr56DHj04HYpClHoM4lSo9TwKmHMpaWDWitg5QtZU+EToCzp9tTTn3
	 0AQnUSARAMw1H3pGW83IkVElgCMYQ0MwTHljwDAwgzUxm4xOox0jvdtBTyDQH4TwqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097405;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=cW7yJFY+qosGftp2pqLFs/VHLOa+I4z3ZOptUx2rfzk=;
	b=SAWMkO2OD7vYOrm3Rynb9e/CHsfGqCP9s10gNG1qP0WGcjSjtikPkxGYiL+tnY398g0A
	 5CUUhm/xp6VL0WYOM0hzCsX0YpHCsus7mlRp1u9Os1rn619jSIKnGcI7Aql2Xu+jHITcD
	 0z5flc7Ov7AqI1vf03ZL7mP9qQ9IdJ2S0b5K8bZn8JIH1173DGHBxxR1Uz0H8Lk0xGp7+
	 IpmcI2rYU/vTqRvauMgpgRljo++8/ZrPNqLqRZ4UDRA4QsSB9rGm4mq7mU2u84LO4qKS/
	 T2Y5XlfJCvDCgCTgV2PXEwCf1WXH5OrkofQVfIBZyVc8E5Vax7U3kXcKzJBixqiei9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=JP8iT8fA;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3245606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 03:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=JP8iT8fA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796097398; bh=Ffvhe1RUpHIxcsw14o+zUPzRm1wkPDZ5aVXvvfIRZLg=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=JP8iT8fA1A1VgBh3LJu3SXVz5+oBC9w4s45fvl0MZLp2q0/qTUCYCDbEcFmoMFIsr
	 yCV39vCUOrfROvGkPtkAsuIhsU4Y5h0yyHvZnfeZBwM80108RZCEyysQVCy6ImmElT
	 4NFBynhx6hueIePNfv2qNtSqLCSsSAf0BIzPMl3E=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 79BD1600E7;
	Tue,  1 Dec 2026 03:56:38 +0000 (UTC)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 22:56:13 -0500
Message-Id: <DN93DQC909LO.I6BD3JT8RV5O@lfurio.us>
Subject: Re: What's cooking in git.git (Nov 2026, #11)
Cc: <git@vger.kernel.org>
To: "Colin Hinton" <colinlewishinton@gmail.com>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <xmqqfqwjcly1.fsf@gitster.g>
 <DN8BIOM8AOTQ.1GA0RVPYOPYVZ@lfurio.us>
 <CAHeTm9O_N6Gp7bOp79tdKOh0b6CD7MTxoBe_7cY7Nd+=fsZN4g@mail.gmail.com>
In-Reply-To: <CAHeTm9O_N6Gp7bOp79tdKOh0b6CD7MTxoBe_7cY7Nd+=fsZN4g@mail.gmail.com>

[mh: adding the list back to cc]

On Mon Nov 30, 2026 at 7:18 PM EST, Colin Hinton wrote:
> Matt,
>
> I have been incredibly busy lately and have been unable to complete
> this patch, if you want to take over you are more than welcome to do
> so from my perspective. Sorry for the lack of responses.
>
> -Colin Hinton

Completely understandable, thanks for letting me know.  I should have
something ready this week.

>
> On Sun, Nov 29, 2026 at 10:06=E2=80=AFPM Matt Hunter <m@lfurio.us> wrote:
>> On Sun Nov 29, 2026 at 5:27 PM EST, Junio C Hamano wrote:
>> >
>> > * ch/remote-defer-follow-remote-head-validation (2026-10-24) 2 commits
>> >  . SQUASH??? factor out parsing of follow-remote-head-raw into a helpe=
r
>> >  . remote.c: defer remote.<name>.followRemoteHEAD validation
>> >
>> >  The configuration validation for 'remote.<name>.followRemoteHEAD' has
>> >  been deferred from parse time to execution time, preventing commands
>> >  that do not use the setting (like 'git push' or 'git remote -v') from
>> >  emitting spurious warnings about unrecognized values.
>>
>> Junio,
>>
>> I could take this over and submit a v3 to the thread if you would like?
