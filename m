Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018802;
	b=5Wa+rZWEzyhmqHsOypW9bxr0g5w0kDyVsuIYbH/m2XDJREGqHHo4HargWp/6SzFFnvo1
	 nNazkuljDBO2m0KQbc2oDJl0BAh6nItEQvY8wbqoZ62kNetpqXBkUAi4UFrnzajgIp0Yd
	 g/9ilOvX7ivxqHaG2Y/HGbHcynbIyoV6rnf8izJmOFJ+mkpYhDBjK1Ayc0FcJ9019BxlM
	 ngUWlIuq2z/LUFPE8b93ASK56KbaiMNB+EVicbeaSl+vITVCyrAa34aoxww2MFIzqaee2
	 us/3ZsHMm3SdJ5TI51WUWw/748iM3+Qg9eOqN/hJ9DTk9ZSwlpS3fVC26AhYi940EEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018802;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=7VllHjvBt9v9Hn84FQ+4MjE8ut8dGNL0toAyWPqU2FE=;
	b=RAMNqpLsxGNi3SH6ExoGBOWNVtUDSev3Gsm1au1TX3wzfivoNknURVIWfZnOS9vx39wx
	 ocG0s7ceHl7P/5FkhKOQyUzuoTfkZb1Fg9ArC9ilPrshVrKHeRb5tsikUEx8bx5Kekypp
	 VVBj4YYnIdnm0dOh6kduEzyTAZbIDyaYA90mtofU1+uNB4NSn/KtC7U0oCu1uU7fgW/VZ
	 KpRmw7PUDLsVe/5mPLu0QllMbF4hZSLxnClI3A2Siqozf9Nnb+6EmAfzwtNgLecAhomrp
	 ru6+xvEfbUCtPkyYHy41TNy+YHK9nFIbTR6sKOsrxoC8X0xr93y3rbOj7/cbtifsu1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=j4crWw+X;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EE2606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EE2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=j4crWw+X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796018801; bh=GijT+P86+76mwaWSJTawn84NUvMa3Ec5rXiqxUFR+Zc=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=j4crWw+XPmUTcdqVz4LSI0LLFVoXsurSzZfViXsi5QHzJ89ERpkEHs+btiRMPSB2i
	 pxd3kCvsjNf6ihDCHG7XFJgsZZhr8HsXU7RG3C0xYmF7+XF9uZr1KFemSy8mXkG9ug
	 NRk4JaPVL2jTQYm+sERkPxU+0r9a39XoZ6iJKDeE=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 607DB63C81;
	Mon, 30 Nov 2026 06:06:41 +0000 (UTC)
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
Date: Mon, 30 Nov 2026 01:06:15 -0500
Message-Id: <DN8BIR6THJMF.362GHKQUV0ZTA@lfurio.us>
Subject: Re: What's cooking in git.git (Nov 2026, #11)
Cc: "Beat Bolli" <dev+git@drbeat.li>, "Patrick Steinhardt" <ps@pks.im>,
 "brian m. carlson" <sandals@crustytoothpaste.net>, "Xiangfei Ding"
 <xfding@google.com>, "Aniket Gupta" <aniketgupta3001@gmail.com>
To: "Junio C Hamano" <gitster@pobox.com>, <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <xmqqfqwjcly1.fsf@gitster.g>
In-Reply-To: <xmqqfqwjcly1.fsf@gitster.g>

On Sun Nov 29, 2026 at 5:27 PM EST, Junio C Hamano wrote:
>
> * bb/imap-send-openssl-set-verify (2026-10-17) 3 commits
>  - imap-send: prepare for OpenSSL 4.0
>  - imap-send: let OpenSSL do the hostname verification
>  - imap-send: use the recommended TLS_method()
>
>  imap-send used to use hand coded peer hostname verification,
>  which has been replaced with the native API OpenSSL offered since
>  version 1.1.0.
>
>  Waiting for response for too long, stalled.
>  cf. <CABtdbsnrQ61eJv4GhawiFSHkN01tJhV5tYj8MNQT8F3zf3PgYw@mail.gmail.com>
>  cf. <atW7CLcWmKRk4sMv@pks.im>
>  cf. <atW7DJZwHYK_hABy@pks.im>
>  cf. <atW7EcdjIEodXMD3@pks.im>
>  source: <20261017100956.529225-1-dev+git@drbeat.li>

Is there any progress on this topic?

Regarding OpenSSL releases, I've recently found my machine upgraded to
version 4.1.0 and am facing function deprecation warnings when bulding
Git - so, 'make DEVELOPER=3D1' results in errors.  I doubt I'm alone here.

I started to prepare a patch, what was essentially a copy of patch 1/3
from v1 of this topic (imap-send: prepare for OpenSSL 4.1), but held it
back once I noticed this topic on seen.
