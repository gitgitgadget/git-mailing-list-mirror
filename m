Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790310;
	b=VQW8D6UFZ+oIEOlOErR9tfHRbPerGALbAwHVw/hZj8wTQEhm0nUwNRsYzKQMDUY2fZaV
	 wquRocv0lwdXRndUmEbDL6kEZ7CA/YaMEMymQZYViHAAVoUdpt3eOvl0eygURyhdjtHAD
	 dERNfJOBBdjVwUs0KYr8g1DNv16RCwkZyVUXY1NwQPW+dK3GwGTCwCLDW0ibP4K/dUkMe
	 LbWqFFq2h8E4jEifNvKu1gVkjOPJ8le+k7KXc0IFjc1pU4X7cLnv8KLLIPU2B7HIv4eLy
	 y3uIcMoO1iNMWPrvHhUyfjCcPom8qOFyR4k12NZB3iTp4cQaAK4imK1TQ9DXVZVQyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fqLnTY6iAZrcoNHwqiD/wDMaFNZQcRuCDrVvOXaiLNY=;
	b=IsqxlOD1Wsv+BsiS3/kyQ96sqgQABu0nsGYwE5XZHVCQiMfLxPZKrTOsAcEwqKabCK5o
	 lshdciQDNI7/g1WEm1iScawlmK/Oa2Pn11gWng9LyUBQiJPWMYb6VfaGuQsW5er/xKaG6
	 XizBTictWLmvohgFbrfl09rH1O1EY1r5EKGMygr+CdFYTp44sKjTQTfbXsXK5mFDcxAtx
	 1U9HeZlg4kqJ1NE8j82OqQxgiGPi2ahXnmDcyvmH8yRCA4WeX4pVs9uW1kW1AeMbYfmKs
	 K8hqeD+NJp+r2eByv86MlWuOuCwVRULpp/IWhMlZQhTJHLck5pwH6mDaGFC9BIacEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=LxfYl432;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CA4606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 18:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=LxfYl432
Received: (qmail 9521 invoked by uid 106); 20 Dec 2026 18:11:42 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=fqLnTY6iAZrcoNHwqiD/wDMaFNZQcRuCDrVvOXaiLNY=; b=LxfYl432RQ3eMz0Rh3SmtuSdBQ6/vcZ2NDJ3Y4P5Oh6+uBV2oi7plIf1jGais38bdEUyKYu/FqD8QtCG7n03oo+CscZhIvIugNylMQV0zY9WOx5D/X8ZyafNaRivkweR2BcTlR9GIBkPO9nMvb3g3gsl4ZEcdBILUcSvnXSmi+SQXJA0nWsomDuaLfNFjbXQAeergDeZm3qSToIKlU1aEAHsVMVT3DmwqcQdo2in6qY1mbrgatZLMZwfhC+YhjoHPRC7+IiL4RoOwkEFvxruNH//Yxd2BabcTWykM2rPtajc6AXMQYSLBs8lYuTtaPIj5oCNIuYmzNyDAqTj9uxwOw==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Sun, 20 Dec 2026 18:11:42 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 90207 invoked by uid 103); 20 Dec 2026 18:11:41 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Sun, 20 Dec 2026 13:11:41 -0500
Authentication-Results: peff.net; auth=none
Date: Sun, 20 Dec 2026 13:11:41 -0500
From: Jeff King <peff@peff.net>
To: Vansham Bhatia <vanshambhatia66@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/2] apply: refuse --no-directory and --no-whitespace
Message-ID: <20261220181141.GA2782574@coredump.intra.peff.net>
References: <20261220163930.666956-1-vanshambhatia66@gmail.com>
 <20261220163930.666956-2-vanshambhatia66@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220163930.666956-2-vanshambhatia66@gmail.com>

On Sun, Dec 20, 2026 at 04:39:29PM +0000, Vansham Bhatia wrote:

> "git apply --no-directory" and "git apply --no-whitespace" crash with
> "BUG: option callback does not expect negation". The code behind these
> options cannot handle the "--no-" form, and it has a check for that
> since 517fe807d6 (assert NOARG/NONEG behavior of parse-options
> callbacks, 2018-11-05). But the options are not marked with
> PARSE_OPT_NONEG, so Git still accepts the "--no-" form. Mark them, so
> that the user gets a normal error instead of a crash.

This is definitely a strict improvement over the current behavior. I
wonder whether --no-whitespace ought to do better, though. The callback
ignores the unset flag, so it may pass NULL to our helper in
parse_whitespace_option(). But that helper does handle NULL, which seems
to be a synonym for "warn".

But here it gets more tricky. We also assign state->whitespace_option
from the arg, and later in set_default_whitespace_mode() we treat NULL
as an indication that the user didn't pass an option, and apply the
config default.

So what should "git apply --no-whitespace" do? Does it mean "cancel any
whitespace option, going back to the default, including config lookup"?
Or should it mean "do not show any whitespace errors".

I think before 517fe807d6 it was the former (and that commit
unintentionally changed it; it was looking for spots where we ignored
"unset", but here it did so _something_, though it's not clear how
intentional that was).

I dunno. Nobody seems to have complained that it triggered a BUG() for
the past 8 years, and given that the outcome is not immediately obvious,
maybe we are better off continuing to disallow it. And that makes your
patch the right thing.


For --no-directory, 517fe807d6 was more obviously an improvement; before
then we'd have segfaulted. I do wonder if it should counteract any
previous --directory. But again, if nobody is clamoring for it, it
probably doesn't matter much either way. And again your patch is
strictly improving things by turning a BUG() into a useful error.

-Peff
