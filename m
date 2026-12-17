Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466244;
	b=ek3x6Xj9mZQ8uXvkuKLWRF5v9vEuO2+k52RaZ7voFCtKIX/4RBhOFZOsCAHOwM9MKZv3
	 8VfGmJRN47u2xXuR6xaCAw23HLKO+MxutTkG065ybGnk/z7lrnybf5dR5NucrL+5hf4+7
	 OlnRzYDQVQGlJRXrMQyPWvhfmFun/jB5+Pd7bFmgK20QA+978I/AcjsUk8UuBxRbioy4K
	 1CVDv9ZQGSY5eWwh5t3EGQbontnCV60vuqs+d2M5SEf+VitAc3IUlIFOsUjN+ko7p/TQP
	 3zBTOFil7VD8F5cTQIB0Zd5MiRfPF32e+nyySTjyJGOLattIoD3vuVUt75XjlJdSiuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466244;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=ijuoTpQ9sZoJHcdNFhN863iPLQ70z/JZPMXQzCxU7m8=;
	b=rNZkPKDJzrcxl/dZ9EC6grIp0lICOLhx4gH1eY1iSLLxRk9wwR9OTd4YHfHqa0CZfhYq
	 jHIwua5cN0n6vol0mktkWb8NBRMTVcrzQ0jrRcT1J+7NYiK/TeZz9eWCfCtCq5CFtCNxU
	 VCkQC9icUrtizL3SYUGD7ffSY4zxdWjI3/PshPOGIudOhXyOpxmZqBkuFZODt/8+1RPdr
	 fwkvVhqqeoTToSRc3FvdBRaLNoI4ZUgA0VLOx0o795526GYH7KwUXNCY74Mxp78aGhvKo
	 9pDg3n5mQdJgKNtaJmNG0DHd6Bi+rXGB+oa9LiJUZq24s/S51VIFHg5m6OMm/nTG5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b="CW/Sucwb";
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E54606A322
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 00:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=CW/Sucwb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1797466237; bh=t5LR1MW/7/gtuJ5UFz9QuZMZmSTt5bMUPoaCNHxEmdw=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=CW/Sucwbzmt+Wsmjo7tbKaTl60WKXVJ2CC4Yh5OLMbP3jKhF4+mMbVSfT8oRzCpGO
	 8g5ov0fnj1+4tf3FTvzPMOucDlRb83JZo3d+aHnrH0MSLKnTukXCG+dj8H5NWK7FEC
	 278VmHDkJzGjIq77Phn4vpFzqOUfVGjUB2ijCmvk=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 3DE1B6458D;
	Thu, 17 Dec 2026 00:10:37 +0000 (UTC)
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
Date: Wed, 16 Dec 2026 19:10:16 -0500
Message-Id: <DNMKLGI4FMYG.1AGZCPESMUAYJ@lfurio.us>
Subject: Re: [PATCH v3 1/1] imap-send: update for openssl 4.x
Cc: "Christian Hesse" <mail@eworm.de>, "Patrick Steinhardt" <ps@pks.im>
To: "Christian Hesse" <list@eworm.de>, "Git Mailing List"
 <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <ayJ-KK7QlCB8UYFg@pks.im>
 <20261216150613.161763-1-list@eworm.de>
In-Reply-To: <20261216150613.161763-1-list@eworm.de>

Thanks for working on this patch, Christian.  This takes
<xmqq7bhhmuce.fsf@gitster.g> off my todo list :)

On Wed Dec 16, 2026 at 10:05 AM EST, Christian Hesse wrote:
>
> [PATCH v3 1/1] imap-send: update for openssl 4.x

Do you think it would make more sense for the patch subject to name
version "4.1" specifically, as that point is where the breakage occurs?

>
> Replace deprecated function ASN1_STRING_length() with
> ASN1_STRING_get_length(). The former was available up to version 4.0.x,
> the latter is its replacement.
>
> As the old one is gone already we add a define for compatibility.

I don't understand this last sentence.  The old function's deprecation
(I'll assume this is what is meant by "gone") is the reason for the
patch in the first place.  The compatibility macro is needed because
this function's replacement is so new that many users will not yet have
access to it.

>
> @@ -223,12 +223,16 @@ static int ssl_socket_connect(struct imap_socket *s=
ock UNUSED,
> =20
>  #else
> =20
> +#if (OPENSSL_VERSION_NUMBER < 0x40100000L)
> +# define ASN1_STRING_get_length(x) ((size_t)ASN1_STRING_length((x)))
> +#endif
> +
>  static int host_matches(const char *host, const ASN1_STRING *asn1_str)
>  {
>  	const char *pattern =3D (const char *)ASN1_STRING_get0_data(asn1_str);
> =20
>  	/* embedded NUL characters may open a security hole */
> -	if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
> +	if (memchr(pattern, '\0', ASN1_STRING_get_length(asn1_str)))
>  	    return 0;

This version of the diff looks good to me!
