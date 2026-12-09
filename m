Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809060;
	b=1ysP5w7aHzTP0hGcn1HnYH78jIx/dCaszKGt/h9jcTJkROzZri1VhbCDVd1KQcGSPgOf
	 reJOaRh05XnVPquD26bXLVVkbjpHdpFwjcBUPgNqH8qORlIRewxl/laJmA0qmMgevUB3W
	 5Dn35cLrTXVqbkz/d09l1+p5ZgnxAbKe5t8DBR2n377Jbe+hHodISl+RypACoD/oxD1Ur
	 eWkYoxJgz39pUGCV3O/41d9lA8VvYq65taZ2VuoizNvVIIzjWXLP+vMDgLot1kOfxYsim
	 mucJLXkWuU4Rc4QVL4dgRJfrEPyvfkH97GAU5JcBWK3jsWZhV3B/dhXLkJXzSPeLp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809060;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=v6xgnq7e+E6Vl+i1xo+gx0dfZsz8X8PufrO218qe2mE=;
	b=fiJs5WMfKQYrH6uK2mzxb6fAYAA3ZtcgNmxBVwFL+xVfwPeWI0OUna3rrYuofoCKklLT
	 AJINsyc5cZLBy1DP/Naey6wgNv90T6TRnff9YgXD8yw55xmwGPXO7I1uh6qgrWQCVxEtl
	 J384xu3im27ocwzJ9O++XeQkBopmXXskALu5NJGQRXCRFdybATrL8sScKDsJM5S41zW1C
	 /6vwIeb1PVcTfeXEqp4I7IaKEb3jPmU1kEh6aCdvgaWgotrt6D5Q5g/dRZMNtheaJFndD
	 imKdIn/V6KGpC+Z/LCmcsnA8+vDTNgXGsSNhdHl8dkh5HgotZJiKfqwZSiKKr9Md7UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DFub8450;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OQlESzV3;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1623606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1623606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DFub8450;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OQlESzV3
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1FAA37A02D8
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:37:39 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 04:37:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796809058; x=1796895458; bh=v6xgnq7e+E
	6Vl+i1xo+gx0dfZsz8X8PufrO218qe2mE=; b=DFub8450ivBX7DT1+zFxxHPeMF
	19b0IJm7zsumfnPnzdJr3wSF+gR2dtYYIwj2Lp3m2mTTwHi99nA9dg2hAK7rKjSu
	LkbjtJleHKQxbp0rEJopcprmL3HMIDBbo3/CJ2FkRoVGKeDNFwhV9+yUzicbAjDG
	oOkLZxV7cAl3fABzClQ5FN6QPWE/a6VOBB7Ha8RNLNLhzkSVDeL75+aA7s8r99ql
	j7HnQnEJH9gipL5WPghStMZgevncNynff9OEKhOPE/GbthR1XYzbmPs6IADQmwJw
	dPIleidy97Yhk1mpVK7ZLrbJ7wFk5D6U4KnJpepplPzqlWGqUUt3I/sNH2cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796809058; x=1796895458; bh=v6xgnq7e+E6Vl+i1xo+gx0dfZsz8X8PufrO
	218qe2mE=; b=OQlESzV39KdIgLAjmp0Eb3TniQ7luinnkrSvt068+eyCgUyuQn8
	/lHTZvA3c1tXv+kyIayu6uGeVq2Iew4br83H4GNvB/z+imTV/IsOOIfKK9OVXyI6
	P/LiGDK86EglcfCLmWWdFh9acbEDtGXXXaLxz6aWD1zxDXiqVsRANggKij52FltE
	Xbht66MInBurXKzOpUGAieCZJ8z20UD89CRttTUxdw6QXBdAd1CtbjNte2xJf8gP
	zNbNaGKT5BRmjYbDx0ge2eXgSkY5apU5wXe4whW7ZCsFWpGtUxvR9ZrcYt9McQ6o
	tYYKdsJc1PumoUCmMFnjgKLvOT4+jPeqnEQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796809058; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OCnzERuMGytE/3WPsHErfDWYxkiD33N+bs5OqApqbK1+u/6
	5cLqv0FpjLD+PccHOF72JLrITK5vMoGMzCIOSpV6QIkCTIAbzFeTnl7gmcE+4lXN
	2mOOCYJfWail4QLekpyZ7Iq87F1TTItBUdiO6CREFgXfNYk+3iaqLACoUiRcisAM
	IyVy2oaCwdnqRSjTT1vm5p5EE2TY5Hszpe+TyIwVm0sYsfmZ/1ZNzwCUof2d5dcy
	qNol6/3yxXzSFuiWK73twJBYCVPji7YBFk9Byj0qx+TEBe6KA+t/5oFv/P9Wt6CB
	avGOsoRmv6DwZgIsG+RDD4l0Evg56gqpAvKGCpw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:wR1foHGJB6lfkFqnq7GnOqkEuKzo91xkFFFbX9b1ksc=:1X3ZgiGWyqUdW1aYH74NbH2vRkopDiw4kvVeS92hKZI=;
X-ME-Sender: <xms:YiEZa7W1GcRtz1MeOawfDX9ptVAumsjbKcEKX9F7JmtNaVEh3of9Iw>
    <xme:YiEZa7wMgdNy71ZDJ98Fqhj6w9OXebVIX3d_vELE-PgAfH_myp3WLN9RjylIXDCoG
    mtqJL4M4tVGbnTa5TznR3hItLiXnjhKOxoSvxe6VNyZg6xLU8mTkQ>
X-ME-Received: <xmr:YiEZay8WLk4IlhUmZfnANTj_r1Z0cWCKYHIrORhL-LGTTtUlwZFc0Z3CujErb7aSzKW7-k6UMYSaJ5-dXlTQYUn9p_Dw7EdK_3AF>
X-ME-Proxy-Cause: dmFkZTEx4dQ33eydAuk+P3Nr4QUAtnCuKY+RbdMIZsmEtdSCF5U8E26z7mgNYzcBRrAxCZ
    1+1zeE1VjMVSKv6uyQ8rIzimTBekitl32JSF9Vk3wi4LFGw40WS/90J4Vqj+PA8kVzMPwv
    Q29hxH0pazfmbA3x2Cnv57DMmJyQ1Lw3LnPSrcqmtmOTWygi6+HsnCMWs6AcrHdrnWKOKV
    FXx/Pc0e5JAKP3s6cBsxzyA0g9vQRO2Dw2vpwdtx2w135zMe8QUQoOMWqd2wPRZmMhBcx1
    ybhj6YaozhYSqejSzSdaHw7o6EBuIjHlONdOPHrCKlYD768RjjsdBPQheqesF2m9meyYF+
    Dzrwj6JFnqtQcYaiUWVOYL692mdqIN1TG0bmVR7OLMpzNUv6F0pgOzUlfJlr3difxaBnTK
    9TYyxslZcH1DbCIgkNZV5yfKDZ7190GHr/41BAilQ19YE45vYM1RVVJYYLDccU61cmUkJ7
    v6mw07sg3aN2+fBD6aWb6rHFKSMPVr+dldOpK9FyVIwHF71Li1GGi34163zOXmlqoStuX2
    6h/fUKplox9VPOwBSXdu9/C1xAU+06+25shJJz9cMkOyk0EAkdR3hLHNI0y/ZAOx5NOqo6
    2jGnG31FEx6J7hgaQ5VcJMGj3XklB0h6eIIybZFE4GCQCKi1YBFj2KDzTHTA
X-ME-Proxy: <xmx:YiEZaw8yWkmEox3SRCiJadN2GYl-wkqft9CisQHZXyDG7eaaeBvzqw>
    <xmx:YiEZaxUOg2N0us1B86XBNKYi4f9AVogvYKH4GX0K3IdfW9Fe-OYY8w>
    <xmx:YiEZa9evtEW8sN5X6NBV86sW1Zf1b3UG42zmSYBQGgluVs1Bm3Thhg>
    <xmx:YiEZa6Yj6V9wLkWVeah3Pk3HY4W_fzUkqEHxB0vokPAWVkAZxdwcWQ>
    <xmx:YiEZa2frq5gWnsMrNGluy0nD4zFvscForp0712D4sIFWM3AeMBefdK7Q>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 04:37:37 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Johannes
 Schindelin <Johannes.Schindelin@gmx.de>,  Jeff King <peff@peff.net>,
  Christian Couder <christian.couder@gmail.com>,  Phillip Wood
 <phillip.wood123@gmail.com>,  Toon Claes <toon@iotcl.com>,  Shuqi Liang
 <cheskaqiqi@gmail.com>,  Karthik Nayak <karthik.188@gmail.com>
Subject: Re: [PATCH v4 3/4] convert: use size_t for buffer sizes
In-Reply-To: <efadb06246faf148f8332966f9c80b22aecb1d2e.1796723455.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 10:58:27 +0100")
References: <cover.1793439137.git.gitter.spiros@gmail.com>
	<cover.1796723455.git.gitter.spiros@gmail.com>
	<efadb06246faf148f8332966f9c80b22aecb1d2e.1796723455.git.gitter.spiros@gmail.com>
Date: Wed, 09 Dec 2026 18:37:36 +0900
Message-ID: <xmqqld5ysskf.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> read_blob_data_from_index(), which feeds has_crlf_in_index(),
> get_cached_convert_stats_ascii() and the reading of .gitattributes
> from the index, gets the size of the blob as a size_t but hands it out
> through cast_size_t_to_ulong(). On those platforms, "git add" of a
> "text" file whose staged version is over 4GiB dies when core.autocrlf
> is in effect.
>
> Use size_t for all of them.
> ...
>  void *read_blob_data_from_index(struct index_state *istate,
> -				const char *path, unsigned long *size)
> +				const char *path, size_t *size)
>  {
>  	int pos, len;
>  	size_t sz;
> @@ -3585,7 +3585,7 @@ void *read_blob_data_from_index(struct index_state *istate,
>  		return NULL;
>  	}
>  	if (size)
> -		*size = cast_size_t_to_ulong(sz);
> +		*size = sz;
>  	return data;
>  }

It is so nice that we can lose that potentially narrowing cast.

read_blob_data_from_index() has exactly three callers across the
codebase.

- In attr.c, read_attr_from_index() passes the size straight to
  read_attr_from_buf(), which already takes 'size_t' and rejects blobs
  at or above ATTR_MAX_FILE_SIZE.

- In convert.c, get_cached_convert_stats_ascii() and has_crlf_in_index()
  pass the size to gather_convert_stats_ascii(), memchr(), and
  gather_convert_stats(), all of which now take 'size_t' after this
  patch is applied.

No other 'unsigned long' buffer sizes remain in convert.c as far as I
can see, so this is a very nice endgame.


