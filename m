Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280968;
	b=KlS7FtYaH4JjFXGslPOmC5TFOj2JyJ5cjib7Bu/CbbrKL8HV5lbDVPOGIJDd/Oyj/hw2
	 QPXqWuStYx3LXtxDFUJRqvLHBq1E5El8j8ICMjhSyMof6fudl6XBrO8CBUjHBHSBIWAoT
	 Ma5bv5I0SGC2pA/WzDVMx4MkUOvSqakGOLavFDmIGNYaa2j3KZuKfpkVOW99FNAk5OwQg
	 jX7LNkIq9QrDkNOCNditfvolk3EQ5qpn/kdiUeZyvJvn587CBFk3SwOg0+UFBbEuRwzr5
	 W0wZrJ3C7iRPDX2pJ6Hvgy7ln5UG6oJULtpmQJk2HPPKAXcH+ypA2tYBUzcZ3ujnZuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280968;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=wJnpeBHz0+7dkKG+tsZJxc067qQ93mEsFgDkr1KtzSg=;
	b=nOGGzO/BJa4d+vxKtbzyqsCOvxDGzIfxLAV1BVlIvQIr+yplB9AwbWcZPtn2wyS1mf+7
	 iCh/E93mkrosAlSmZZxqzKdUamdMgo4NsKs9iACVQVDLLMPIImDj4UUnuRiHweZCgAzWi
	 n9GKgCEF7aLqWdGY318FQEW6n/k9x/5eEiZO6PKIU2rJwYn2H1NinBYrFEVz/l/Mum2U6
	 c4Z4Nj12Vc5q9QoUOzyHLz10+uQaUwAlLq9ehOycCMuSMgUZdVdEoAc3UHCWXGaAcfXjV
	 vKPft1qrlmCAagtCpEhoV7+OJxQDluGXcMrLIM5t0Ohm+0nEbrWhQO/Lanh6qDO4j9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=Bwh1k3a4;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618FF606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 20:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=Bwh1k3a4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1797280960; bh=twoYomO3V/jT5oTE7J2pNEIJOn+JXx9MwulJhdHan74=;
	h=Date:To:From:Subject:References:In-Reply-To:From;
	b=Bwh1k3a4zzKI8CKBrm7p3VguvPcBBjTFwRf4UZFQQMHi9eAYpVepfngSFWU2+B1/5
	 ee3kWR5u7UZ0pxu5gNPFtk4CwYMHod9eKFaNLxVOVhP3cy/WnksTuSxwxtVzLANeY/
	 24WEHPlSnB+eiydGhi6Cw/FgA60+dEZ5hnvor7qc=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 79B6E644B3;
	Mon, 14 Dec 2026 20:42:40 +0000 (UTC)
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
Date: Mon, 14 Dec 2026 15:42:19 -0500
Message-Id: <DNKQX57BIQE1.20FCNMO9E1O5P@lfurio.us>
To: "Patrick Steinhardt" <ps@pks.im>, <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
Subject: Re: [PATCH] t/lib-httpd: disable auto-detaching maintenance in CGI
 processes
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261211-b4-pks-t-apache-fix-racy-maintenance-v1-1-1dbcd89d3081@pks.im>
In-Reply-To: <20261211-b4-pks-t-apache-fix-racy-maintenance-v1-1-1dbcd89d3081@pks.im>

Hi Patrick, just one quick comment at the top here.

On Fri Dec 11, 2026 at 8:35 AM EST, Patrick Steinhardt wrote:
> Starting with 09505b11153 (t: fix races caused by background
> maintenance, 2026-02-24) we set set `GIT_TEST_MAINT_AUTO_DETACH=3Dfalse`

Repeated word "set"

> when running tests. The effect of this is that auto-maintenance as
> triggered by many Git commands will not detach, but instead run to its
> end before the parent process can proceed. This has fixed a bunch of
> spurious test failures that we have observed in the past.
>
> One oversight though is that this environment variable does not
> propagate to CGI processes spawned by Apache. So in theory, we can still
> observe this kind of race when Apache receives a push. And if that race
> triggers, one is even more puzzled than usual because it is triggered by
> Apache, and because one would think that `GIT_TEST_MAINT_AUTO_DETACH`
> avoids this issue. The result is an extended debugging session with lots
> of hair-pulling.
>
> That being said, as mentioned above, this issue is only theoretical
> right now, as none of our existing tests seem to trigger this race. But
> it's very easy to hit it when developing new tests, as it may happen
> whenever a push changes the repository's on-disk shape in a way that
> would trigger auto-maintenance.
>
> Fix this footgun by propagating the environment variable to CGI
> processes spawned by Apache.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

The problem makes sense...

>
> diff --git a/t/lib-httpd/apache.conf b/t/lib-httpd/apache.conf
> index 4149fc1078a..0706b772f2b 100644
> --- a/t/lib-httpd/apache.conf
> +++ b/t/lib-httpd/apache.conf
> @@ -97,6 +97,7 @@ PassEnv UBSAN_OPTIONS
>  PassEnv GIT_TRACE
>  PassEnv GIT_CONFIG_NOSYSTEM
>  PassEnv GIT_TEST_SIDEBAND_ALL
> +PassEnv GIT_TEST_MAINT_AUTO_DETACH
>  PassEnv LANG
>  PassEnv LC_ALL

... and this looks like the obvious fix.

> =20
> ---
> Hi,
>
> I hit this issue several times today when writing a bunch of tests, so I
> thought I'd just send this standalone test fix to plug this potential
> race.
>
> I was briefly wondering whether we should extend this to always pass
> `GIT_TEST_*` so that our other test variables propagate as expected,
> too. But as far as I can see, Apache does not allow globbing here, so I
> didn't pursue this any further.

I spent a little time looking into this too, and came to the same
conclusion.

>
> Thanks!
>
> Patrick
