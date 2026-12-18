Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141DD606A684
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 10:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141DD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=OacEAeeP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1797588900; bh=sbTi+1OnSqoz3m1XVgDkvvGnt7OUICufhi/xiXK3Va8=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=OacEAeePHcGf6EnQaYu6hJ0gnWSlGO0VT9f1qJzFB0CbFlDbnq6F/CJpcCUTXuVRv
	 ZdKfHnvaTlRltuG7IEPhtoPcYUePTGMWy18ZEOxbrnobGwKBQTLct4of0dtId9KiiD
	 O7SioDS0ILN7m6BxcTryCUxa9NqbD4R08z02Thqk=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id C040D62DF9;
	Fri, 18 Dec 2026 10:15:00 +0000 (UTC)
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
Date: Fri, 18 Dec 2026 05:14:40 -0500
Message-Id: <DNNS2RI3OOS2.13M5NG1W030S8@lfurio.us>
Subject: Re: [PATCH] remote-curl: use Q_() for messages with byte counts
Cc: "Prashant Wadekar" <wadekarprashant733@gmail.com>
To: "Prashant Wadekar via GitGitGadget" <gitgitgadget@gmail.com>,
 <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <pull.2364.git.1797353182653.gitgitgadget@gmail.com>
In-Reply-To: <pull.2364.git.1797353182653.gitgitgadget@gmail.com>

On Tue Dec 15, 2026 at 11:46 AM EST, Prashant Wadekar via GitGitGadget wrot=
e:
> From: Prashant Wadekar <wadekarprashant733@gmail.com>
>
> Two error messages in post_rpc() report a number of bytes using _()
> with a fixed plural form ("%d bytes of ..."). This reads wrongly in
> English when the count is 1, and it cannot be translated correctly
> into languages that have more than two plural forms, such as Polish,
> where the noun form depends on the number in ways a single
> translated string cannot express.
>
> Use Q_(), which wraps ngettext(), so that translators can supply the
> correct form for each count. The plural English strings are left
> unchanged.
>
> Signed-off-by: Prashant Wadekar <wadekarprashant733@gmail.com>
> ---
>     remote-curl: use Q_() for messages with byte counts
>    =20
>     This is my microproject for GSoC. The two strings were found with:
>    =20
>     git grep -n '_("%d bytes' -- '*.c'

Fyi: I tried using `git grep -n '[^Q]_(".*%d '` which finds many more
results.  Several of which (but not all) could also use the touch up given
by this patch.

That being said, it is completely fine to address only a few related
cases at a time, as done here.

>
> @@ -1095,9 +1095,15 @@ retry:
>  		err =3D -1;
> =20
>  	if (rpc_in_data.pktline_state.len_filled)
> -		err =3D error(_("%d bytes of length header were received"), rpc_in_dat=
a.pktline_state.len_filled);
> +		err =3D error(Q_("%d byte of length header was received",
> +			       "%d bytes of length header were received",
> +			       rpc_in_data.pktline_state.len_filled),
> +			    rpc_in_data.pktline_state.len_filled);
>  	if (rpc_in_data.pktline_state.remaining)
> -		err =3D error(_("%d bytes of body are still expected"), rpc_in_data.pk=
tline_state.remaining);
> +		err =3D error(Q_("%d byte of body is still expected",
> +			       "%d bytes of body are still expected",
> +			       rpc_in_data.pktline_state.remaining),
> +			    rpc_in_data.pktline_state.remaining);

In both places, we switch out '_()' for 'Q_()', stating a reworded
singular form first followed by the unmodified plural form, as stated in
the log message.  Each message only formats a single variable (its size
value) and this is also the value used to control each message's
plurality, exactly as would be expected.

These two fixups look good to me!
