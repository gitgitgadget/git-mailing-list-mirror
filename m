Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088903;
	b=XJuzraLdRh/GvvVzDV8t7SkN0amLnSOibT7X11tNUstFYEcJdcj+OdxgBKKnJn2PmSBd
	 8ClMCzw09oG6piZMVZCwQxVmSJhShngSoJ0JD37j76AHS58+tT7VLw6KkoQpadACStmUN
	 l9CDWmdgfg6XMWXM7B0c08ZFiIhiBjkPurWcKxamR7tTFVErepz7CgFVEVueqgkAWpxIo
	 WFEudDNWilRUVThk6zp40EIp0yEWofAyeAnsq/peupxxKJj/js+0Wc+NbMvqlh2ZIUdrI
	 nVQSeoOaqHr1gzNnKdhN2iQBBrAVGEOajKygB8X/oWCxjKEY+n9l48jjEhZC6pCRZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088903;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=IQ1YOy7cqvUfMUMo8Z8bAOmKwrzjAREvK9yO2dWXSak=;
	b=U9jvQXb75C8BmxTUmomSYSO3mLFMmRXsUiYQ5nIrrpfJ/+ZDhyBOdn/TeL7eTMVxGzpw
	 PTFOM7jsZATRLhOTBGrf+/63v72+KdSlyXCs5zrnnWNYiu6Ddhjvf1ixMbQv8xbesI4Dg
	 t7nibRJZdnGBtbbi6lzws01MoFCDYJhCz3XuwlogilHSJqHRCix6Hdliz8/UVK3ggeIw5
	 3Ax+DK6IsUn1SiOb7dBAoo+MXX28PL2OK1r/pfSwK0vZHTCMW4McUHHJfY52XfBdFFRaS
	 /7jXviz0INbOIkSD/KQGOXC+ePwg3eNmr9ILN+IKmKtyek7CPM5DWS+EL78xSmo+uFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CqYm0Dnt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bLiIWota;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81D2606A33B
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 05:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81D2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CqYm0Dnt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bLiIWota
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1B8817A00E6
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 00:08:22 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Thu, 24 Dec 2026 00:08:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798088901; x=1798175301; bh=IQ1YOy7cqv
	UfMUMo8Z8bAOmKwrzjAREvK9yO2dWXSak=; b=CqYm0Dnt/e8aSTwje5tXUukZy8
	mfbT3+ooYkikY8RVvioHjGASrBGUam3Zoy6Ve+uXO+QKJKpcOFW/z20KyhzG3OE8
	uHJqVRxTmEDHCRoosqmtxG98vnq9wT6xX0mhSrv3E3b5eTknAOqbGn7I6VarKEXv
	nYxhjlvFxo7vcdyeOr2NqR5ABhKhRp25aDjUKjg9viOaiUl5MCG2P6iXclWEPoYX
	HfB7jOtKh7p8dR3ColxV8mMA2J3QbRTqHOXB7AhxfQbV55y0nJDK3/B9/zK+oboL
	eIK0ri3L+7zuX0MjCbowKZa5GjSdabZwXrdwIvKcGVS4SAcqivTBa6FsvP/A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798088901; x=1798175301; bh=IQ1YOy7cqvUfMUMo8Z8bAOmKwrzjAREvK9y
	O2dWXSak=; b=bLiIWotaFfE7aH78hPD1FeygV9iUEzQ3SAtGSiV7dGkWov1RyXd
	gcQwu4Z4iqTKa7NDEXuSXn6GCooZvrwB1khWSgnbU03qOknt1crTIV1D+o+dXbLo
	DmFHof/Cz+Zec6cOcGCgjVy+vd1kqROLBpoibdy0DA4w5wRHGpwKFBPqLYfSWFS3
	G9snb6HdkgZr+0GkNE9vwbMqxj+AiEotpBpZajkk/+TaA2N5b6ESRYo1glWovbma
	LBXpVKwJZVjdqj4EpJt8vEeMIpwkI0Q8wtzPJ77KmGtPlZq/l5FMHR+s0IR9BBVc
	YGn5WxJG7IKAc7Yfx52pvLfDFZHH1bmDvPQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798088901; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Fl9tZ+97e2bRCDvHRNowqeBBjcPBgN5Z3hrTAvBxpU84Ygg
	m8uy57Pw1zpyvBAATPZ2iw+oyLoLXzDE3CaROMP2gHYiiNSjEBzOoIDI4u4QI1q2
	06smQkyC3+CO7hRmNQBRnLAacEOO9qYYMpnNoYgFeHD3r/4/xtkqvWln0HzPykN4
	O5kVZO44zv4+qG28H5xvviYozUw9qPYGhCDbEvzmpIQBTppEm7IhSLSA7rr4KntY
	YkSYEV7LwhA0Mf8cQcCEVcaW1KVuFpLh4rhKkb03hiXdBS1XDV92abNDOa9CSDQr
	+WMK19s71aTAb/yabJ1OQ7pfR7YtHVI/45lBmhA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:uGjCAe2sZlX79TEJCuDdyKXqgn4M2m6sl/UYbz3EEdI=:/Mquo2giOCXnQsbOa81RB51Djc0x5Ti7X4jJ4JcQTmk=;
X-ME-Sender: <xms:xagsa3cGQyvari3oXqN_4KN8Qr6652Dd9ytdoH3MswvyUryfcBjfPQ>
    <xme:xagsa8SldVkBXnB-H5uL31C_BG3j4lyqDpZkmWMTX3KtzJpXaWugusf35V3vQWQal
    J4YGzenIXSISx5QYX_1-d5iNpUeZ0aLMCM86DGuqdnBMiVwwgUK>
X-ME-Received: <xmr:xagsa2tqQiYplLrFxDNYxCaWEy-G3XrcZTFsHwoTSHEJbzRDaR_pzOshW-hyUJV8RFQ2t71EerEdurREZvpvU2_2xltCPxYdcQ>
X-ME-Proxy-Cause: dmFkZTGOjGaH81aXkDLCvpqtixm58kTfKwgmhR2dty1xf0mlXMIv5uz42nuuYEDZ5osav8
    6x1X6dg3wP5DptlBWiBaP2PeKbi8OPVtf70LnvzDC92zhZOmCisFUwS8xl2zvXPlCooZSl
    LLXpqBW3oYuBJIxyuzCK37AwZ9IFINtJuBrjkepyDw1eWmEwY7FAlFpAxLJGJIZSBPAxfN
    HgRo8xX6idwaHNB/AawDd/O/Po19lv97San+wvsxTbUlOr4Kn+dNelwzQ8UGPZ6Zdgws9G
    9NCh/FMBVyA2skNrBNQ5Mgw920uFnqFyL1pkfjA0ePVcgy8HCKDBgGsWeK/kHasDIPgole
    TknkUioM1OLwLbExn5moQNXbzZ8stFrMgI6ITYelbJ1fERxtItffk2K3Ulqg/wUHQ5gzHf
    fiz9rvd7GLDFl6XS7T+a8weAoaXYnI7isxGNxB2mgvSe/oKEjtb+jnLBtYtbIQvbUdzsEf
    lWefj85I3xjo6BnxgUbNfqROGc/n7p/EhlW3YXrGV7DYqaNecCsGHbfkvbX8Au8OBuUzEn
    Wg/hz9fDkwFUU+8piPjFn7C7RvxSQQ6k+9XCPd2CMMhROeASn+qhVEXQ5cPmcXcwNiXfjW
    ON+1C2WdKR7uKhDEC0JtdJ6mTrgJPcNohaL/uGR95CJsNKcmBYQf4NFWo1XQ
X-ME-Proxy: <xmx:xagsa1ePcE9gXpDnVxhRBUECaw3Khel7OOVWojgVyWQerYiehmJxeQ>
    <xmx:xagsa4bAJ7JWVl9fDWUGvW6XPwdJZFki8iF6jfz8fURbhB-7qaXalg>
    <xmx:xagsa_ZaJSJKioHbG0xs-D0EA6ASPvvVUtxTf6nXzvoQctC9jm-zYQ>
    <xmx:xagsa1IPLMvoTU5WlpLBlIhiu7P7a0VTwlPYBx_NFblTgbSAfNExSA>
    <xmx:xagsa6hsfAR7QmhgCx4Tgir1TkwJ71uUkljHeiX0syGSNEyo3CyyXaqv>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 00:08:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Manthan Gupta <manthangupta109@gmail.com>
Cc: git@vger.kernel.org,  ps@pks.im,  jltobler@gmail.com,
  lists@haller-berlin.de,  peff@peff.net,  newren@gmail.com
Subject: Re: [PATCH v2] object-file: recreate vanished fan-out directory and
 retry
In-Reply-To: <20261223090839.12178-1-manthangupta109@gmail.com> (Manthan
	Gupta's message of "Wed, 23 Dec 2026 14:38:13 +0530")
References: <ayP507UhZaldp6f-@pks.im>
	<20261223090839.12178-1-manthangupta109@gmail.com>
Date: Thu, 24 Dec 2026 14:08:19 +0900
Message-ID: <xmqqh5g35kqk.fsf@gitster.g>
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

Manthan Gupta <manthangupta109@gmail.com> writes:

> When many clients push at the same time, sometimes an empty objects/xx
> directory is cleaned up by git prune-packed (run by auto-maintenance)
> just before the objects are moved into it. The push is then rejected
> with "unable to migrate objects to permanent storage".

The description is somewhat misleading.  The breakage would be on the
side of 'git receive-pack', which explodes a small incoming push into
loose objects, in response to 'git push'.  Even worse, 'git
prune-packed' can be run by auto-maintenance without anybody else
running, so it is unclear what "many clients push" has to do with the
symptom.

Isn't this about a race between any object creation (not limited to
receive-pack) code paths and prune-packed, or is there something
specific to receive-pack that makes this failure mode more likely?  In
other words, if you run 'git add' and race with a 'git prune-packed'
that is running in the background, don't you get exactly the same error
message in finalize_object_file_flags() called by write_loose_object()?

> Recreate the directory and retry, up to the existing retry limit.

'ret' came from either link() or rename().  We may assume that the path
to the original (unfinalized) object file was OK, and that the filename
(i.e., the final location) was the path that the system call had trouble
with.  If a directory component in it does not exist, we would get
ENOENT from either system call, but is that the only case we see ENOENT?

The log message must explain why the code checks for ENOENT and no other
error status here.  

>
> Signed-off-by: Manthan Gupta <manthangupta109@gmail.com>
> ---

It is expected and highly recommended that you do so in the review
discussion of v1 by replying to the review messages you received on v1
before starting to work on v2, but if you failed to do so, the space
below the three-dash line after your sign-off is the last chance for you
to explain and justify why you sent v2 after seeing v1 rejected and why
this iteration is worth looking at (e.g., "I improved on points X and
Y").

Thanks.

>  object-file.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/object-file.c b/object-file.c
> index 4c3e9d960e..f8afdaa06d 100644
> --- a/object-file.c
> +++ b/object-file.c
> @@ -430,6 +430,10 @@ int finalize_object_file_flags(struct repository *repo,
>  			ret = errno;
>  	}
>  	if (ret) {
> +		/* a concurrent prune may have removed the empty directory */
> +		if (ret == ENOENT && retries++ <= 5 &&
> +		    !safe_create_leading_directories_const(repo, filename))
> +			goto retry;
>  		if (ret != EEXIST) {
>  			int saved_errno = errno;
>  			unlink_or_warn(tmpfile);
