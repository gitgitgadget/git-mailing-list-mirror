Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646453;
	b=q/UU3u6RTiEW7WUK/sa9ZipezGYivaIeT1CUPBhj1aO4WnLR1V0n61TQ5o3/uTm9Bnhm
	 uD9rwee9UWro683Ow53vUvA514nnx9tiATHr6Bs6G9ZhXpJCtNIM397hPUmxfbzlHuk7k
	 Zd+njuTPK7g9ltYDkIAN69HfoSRfYE7CZr3SQh2XG9InyCUpADrkhcIU6tTXMvlVrevzn
	 8LTG1NqiFnRDdsBt/MzjvhiUOBYQ9MoTAQZZRXvtTJk+HVe1rsYrJ3ulCJ5NlBkSUrdOL
	 zlDU28BIuGXApz2Wj6u+ISysJY/EzkvdVR0711Q57OXASgIVEudVoqvdCszXPahR44Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ETfCnAZRENuH+hkUHh1vGa69zbTX6DrG8JR5LqT+omg=;
	b=pLW9hngq2QINqGwTjB49vQCT20j+9JStw+0MuKQVJ9aAaPI0VxFsaLW3S2rRva72jxvS
	 1jjq5oUO+I+/JlLWiNejPeACjaqEbZtJp+KNjOeK87N0wEh/18y8mxvaR/eWfXQ4qjLtD
	 kB/exYgp2Rd1CIRzO8T7yvnVFumdGXFg2Jr6zpJgcfROrMeYfNJZ3WSFzCqbJetdKO2kn
	 7IBgmYTSqkhaSP/3TvnIyyxM+oi+1RGEey8NTlv1+zenAQu8dOiK0dI45lDDUwIWcMEN7
	 DD5ONZ6tTaanpl4GZfMh296iRGTI8SqxZseElNeUKdHtW7cfMMtgU8QvXt6vtXpRJdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu5ROS7f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA11F606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA11F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu5ROS7f
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db3a48dc6so2893733d50.3
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 04:27:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796646452; cv=none;
        d=google.com; s=arc-20260327;
        b=IY8YqAHB1gJmMH9/w2MT10kaFTlC2Mmf6kz7AF3FOywjY3ofJQZGIihSxrElZBylfl
         RMneywvoILDWBCBoB1yQgF963cR6qrTph9mauYqtbeNCfD2jzNHlhH8QrWcok6X071Xe
         PYlt7J1g9zi0Fa+dbBCRrne0+EhPfbssh3PXVE4h4VxMLqVprzXsjhW03pZGAk/AwHud
         kQe9R50Ae6lFU/EckmzBSCAVeWW7ky4VJWqsctOLN/yp6uU6+IDAGc1ESbXXv0tT2i8O
         X8QFPyqavHA5aqThBwvMlkHuj0SMMuaKUGaYw4ttRf2qTzmfpgj+KD8UeL8A/vZ7pVdn
         63CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ETfCnAZRENuH+hkUHh1vGa69zbTX6DrG8JR5LqT+omg=;
        fh=1/3dtt18tXnIvB8syWQ2wTvDn6umrk66dlnjmb+I9bo=;
        b=L2huSkgUz2AVrNKrBQKN04YrFrLcJUrdW3Qh0f3tD8Hm0vqrQ5jKjcpgkJdt0t10vs
         XdEqvWGcO+c08YeYqcT0FqzukJin9eopuefuqyx/P2E57R1ouGAAvbyG6vjfS96uNuQa
         3+cmzAqsa61pZYbix6sm6ACmR5kmpv2/51+K7nHLR4wFHQCsUXW14AZydDV+TtNfDDAb
         MCfubKYWK+teciL2yp5SzRoG7GrNxjmiFnXVF6SgHjaen6ZbuO7e65L8Bn8FR3L2td+s
         OMyg4GxvnomDZsQNWByFpIAL8VsIBY2VPl9bR6tM9dy5Jm7fcHD907XXxGTzq9cN0l1+
         Iyig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796646452; x=1797251252; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETfCnAZRENuH+hkUHh1vGa69zbTX6DrG8JR5LqT+omg=;
        b=Gu5ROS7f7IqAGVjbOaPvnKrc6oZNq+4wMn9tEntsleLivv+15Qo075HZ/bk5lvH4RO
         LAhxSUUk25V+72L3eb8GP0F8SaU3iH1IxPP4u5z+YRcMHHuHoW6gxVRgxT70YVShBnAN
         HOiT8W/fCVdhVLD0UVTMlyn5gVrTX7E7S2bm8beiZE1yzUlh/ajUdWAkze1xv72gLBI7
         A2c+hBI7M0TvkU6U1ZjcZK+cdBft84VfcpNCdpIMiLcvwAjFaZ/6J4OceGBpeK96TxzJ
         i4oBzmeoq0LZZ5lv/jz1eDiPSBTpcSA64vQVpNWsOv4WkZvZGICq+svpA6X0IUvpEe6G
         DY+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646452; x=1797251252;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ETfCnAZRENuH+hkUHh1vGa69zbTX6DrG8JR5LqT+omg=;
        b=1H29hN3YvTtw25caXb4zyhRu4hdSNpG4JTN7xZmUhVd6QB5OhXTE17jAA7uU7PiQJV
         rzsdpOgMUOOEqngYcAE31JRkWE+kPaNZrkYOxrROK7IYei9ZXx19e4xMOFgPXlnY9YgR
         69q20B7bhf7tUUftIHExnsQFblBDSbbb0nLwcRlyaxHuH9Rj79fvx0bVpk94O3ldRcLB
         hwMJ92wGlWkjLKlJe531AWW/Gf7RmNJTvUYVc6neV91IshJDoWFkMAAKEuo60DhfwkHD
         4SaW5dGnEi6dunfjcRYmcQIqBkDlOoyp0ULmAmNSp7huyNEf3BTf5eRxlb3un2A8oSPq
         WemA==
X-Gm-Message-State: AB4q+uHovkaZKTJaQd6J/SodvQB3Jz/Vl1rlwayb64YUthCqvcyQPUwV
	LGr3CHcFV/PuQUi6lhAOxfMVqMd/D1qMotpGFYx1WW3QWP2CyMpn6SacBA1kLnQFGckFhXpkHHX
	BsT8yMXYz/TpQ5iCgL78sWVi1Zn1UN2k=
X-Gm-Gg: AZFdTZdk4ZBvH/O8Q2uL5RnzvWwBLx5rWVM0KQ5rVqf9yFgl+swj0UENNqgAl2Kqwx6
	TZX6NOFB70arLcIKf0Jt+mq7oqx9vmcq8IpyHLdYf5lIGxaiDD6tQgaH1gwZSyHYjBaUA7I8tmc
	IsQCu1qAONcDHQpDdUIvlH0aOlVFrFbqClXz74uiedqSGXuL53L4f02IUsWdHIgcNec0zf99C7F
	H9mLDNtBvRph2BOliWM/IyOWw8zzYA6nQtTZuAsunJf3h1qhDmXP1L9Vq+tS5XrPRhhR14RaAuH
	uLy6wUR0WNkIFmUH/m/2PLD/n4q4a6ykD+65SqT2zSUsAYQ2ZFc1PGQeQx9jv6OFCag7Htht0u/
	X+n1CvOYlG2SmIk6Ujj7u6OWIqgdSLMOZlap+ZPhuHMw0A5t1AWOrR7Q4VhGYMtRs/BDW/AG0bg
	ibMu+rPnmebAw=
X-Received: by 2002:a05:690e:144c:b0:67d:bf51:7016 with SMTP id
 956f58d0204a3-67f6ec5e2e2mr4665128d50.45.1796646451699; Mon, 07 Dec 2026
 04:27:31 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA++gwosYFaOLD5nZjKUUFtp1ryezikqAsD6vu=uqBzOwyszASw@mail.gmail.com>
 <xmqq7bit7l68.fsf@gitster.g>
In-Reply-To: <xmqq7bit7l68.fsf@gitster.g>
From: Johannes Welsch <johannes.welsch@googlemail.com>
Date: Mon, 7 Dec 2026 13:26:55 +0100
X-Gm-Features: Aa3M54o0y7ptmbN1Eedn0Tn2-dfBrFco4OEbvJ9KwaggCXl1MJ38wRdTFiytQow
Message-ID: <CA++gwovNFc-stxHWBAiY3wgSmhHdU9CdQKKMX=FrqznmBcb1pw@mail.gmail.com>
Subject: Re: [RFC] git branch: add -s/--switch to create and switch to a new branch
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

You could have asked them why the checkout command wasn't sufficient
back then when they created git switch, yet it was created.
The problem with git switch is the same: "git switch -c" is where the
mind tells me something like "I'll drive to that city which hasn't
been built yet" or "Let me open this Word document, which does not
exist yet". It's bad for newcomers.


On Tue, 3 Nov 2026 at 20:46, Junio C Hamano <gitster@pobox.com> wrote:
>
> Johannes Welsch <johannes.welsch@googlemail.com> writes:
>
> > I'd like to propose adding a -s (--switch) option to `git branch`.
> >
> > It makes sense semantically to create a branch and to also switch to it.
>
> Why is "git checkout -b <new-branch-name> [<where-the-branch-begins]"
> not sufficient?
