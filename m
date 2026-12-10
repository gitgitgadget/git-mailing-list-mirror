Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905069;
	b=IltHRSKiILirqUnkWzO3XQwP3FSv3upxAuuUKi68t3iaWDUcRUsmAkt4PzCeBikjT9X8
	 FBfP0JK7WPxlS8UNeCuSYmhrQkb3RBk251K7JIT2zb2+8vIwlFNcJNUHkhZsoX3rZb8uC
	 gPuPNIITl6emHJnMJK2wp+hsSANmtNSnnw2Vdyn5R0wH8p1ZyirpRGGUVne16O1ubhxNr
	 tRjGp0U4JCld2+U1aQuv6jbx/VM4q0RFr6GZFRoo2vydBN1sFXkT582No7ai+wB+HUrow
	 ZkU0EtgjGIMo9N27JB/dkFzILLJD2WCgZoBpgmLGpDPK6HsHST9DRwjF30JDxneDGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905069;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0X8G0blFnm7gWfpdYyJc5JQWr6r4nhchU+cdTdPiu/o=;
	b=hooC/XNtRV9yfzeVy36YhMuXP5nOh3/AMko3GUZYUTpSIL3BxIZPP1SHdlytQhV9mZWJ
	 6CX6uBpZ6K65lt2wHwJ6PwhQvPgmQZnQ/bhMCUCyILUzjt5/yLmATUrxTCdSti7tUMkHp
	 sZAe0+yD82mCmivpuqFhAaSHqiTYFuUe1xEqrPZ4H3Bm60VsTdgRA4+VgvZ4f4U7NGT0c
	 3jAAL6iz9DDI9MYUW92t/LC0qrQ4nh78IkYKzzU5YPFdkm4efs8ypr/wHtYai6iexKGrl
	 34UsQ/PZjwZuGpuHcUy/DsuQQOhpot6BfLuY9YRZ4n3JSgGJDvRDI9M6Dd+grw2nS2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=HQy61Fdp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1kqiWm1d;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA9B606A329
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA9B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=HQy61Fdp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1kqiWm1d
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 045D91400141
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:17:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 07:17:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796905067; x=1796991467; bh=0X8G0blFnm
	7gWfpdYyJc5JQWr6r4nhchU+cdTdPiu/o=; b=HQy61FdpgpOH8a+lf6tQ0yLs38
	Lj2M3cGGvTeSYyG58KIafH7siZE48wxcLz2rReEu9VFk67ncMF44IWmjSZKdrzRs
	alIgx05ejNHMzNK78gEyPXzhrWo/iaef1vxsy19C9jjVx6uBe22xT2SbAEtSgSBp
	2BwcD7A8ZWPVUOFfZ44JXkEM63dldYpp6u6nt8cxTiGBQkEsMQCb4Vke7N3NIJz6
	ZvQ3n4g4ZkQISmc9Dzwc8z+uOw97RToCmP8gVkksxpXU2G4Nw+BfnQfCmMNTfOPA
	ycjPeHmfPxPKjTz4ezc5vKymuQ2HGTjlh0u7EMcrMeyikaY4JcK/oi9sDGLA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796905067; x=1796991467; bh=0X8G0blFnm7gWfpdYyJc5JQWr6r4nhchU+c
	dTdPiu/o=; b=1kqiWm1dhbg8gM2S8Xih/J+vHI8TcMnGXGf54ne12Nl3KXb93Ba
	9xQzu2DQ1KReLU/U9MHpXtmm6nM7kkny8gSGd/J8TTxt4/FmhiQ5A5mrtX0UA480
	lEEju3+Q0G1DtGDoqPRzslfMpVjfVL381fa3yyZ1Xvz224b7UuJT19KD1f3hLwm4
	xPVqqNobLx2wnqZeE2Ichp/k0L1RRz7E9XU1StFqoXYPgbTt5SiUNZvwA67o2eXS
	4EgbWCGY9dtNbHaZEkPlsDhGw0pjwo209bXaf1ipDJQhBK1nNXtaFZ3Y/+bQpb4e
	ovojv0vBnMUl65s6WbUJEs1XfOaAVmuGG7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905067; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bexlnj4GufbTf/K5Mg9ls5fCVBwtSwl+DmwA/LybDU1qObF
	QKGFsQV0sqh1JlvzhFGJ9ly2xH19npiEDcMyS659XO/Q3LAfeWP6sbfyLVudaXr+
	3+CKYtR4QlkXbWFEhqDeUasN+nDbKH6caB250y+xmOWN8t7WwLqp8gxvDK64Qrgb
	NFLCcp08QR8JA2fskbGHBWGNQXqa1uSLkIWIUfOt6VugaDgczijrGsBdKaBi4UAQ
	0qIr1aosOlwZu+ubjdPPS23xSTngbgsOcBGYppNKIvqnu72+u2SFti+ggmGDOxt4
	RqPepyB4ozid7fToM+r1aNusE0z42IOQ5PZ//XQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kPnlsufAW4xCxo+riqf7of1i8AOkJb1EARBuJMwt4rQ=:jduNh8BUT+2vklOT2iTQEUz1liTVyLmpoC0tkr/k3bo=;
X-ME-Sender: <xms:a5gaa7KxbNFp9IZ4-yPHITOLxR62gCknFpnm2wQ5rdJF8ICl3UaNng>
    <xme:a5gaa1I0mddI1ZuZZO9An1FWRy2LbgVAtGpxBYu4DA95n-ahh4RRCYIgZEp4j4o6U
    KCIKqpxYBUBdKVhYOj_O65oAfios3J3xkIWET-GODM59qMx4G27F2U>
X-ME-Received: <xmr:a5gaaxXpHf3jwbgLn1l9rH1Gs1eWpFLTXReuRBbbeOap9R-ouoJheg0P7_BFiwnRpcu5tQ>
X-ME-Proxy-Cause: dmFkZTEwnXDSNKAf0RaN7yvjb0GZX5IYLzZOevVxWEh7G4LZw9VKIFT64Xvnuorvo5zGvv
    erCeFo9GTfN20MT/9qvhUUe+nGEzZq9FjQbnYPpuNXUyO/cOMkIsJDl8zystXqWMXIiS2W
    Nn4TOgipBkVJPSIOQhq6Ky1by9Vtgj9lnJJQn4hon2YJwbIwKf4zc8JpYdlwGLmHy+eeMe
    JAhGe4APZA5DLJULrbHT0dOutipbUVdtIXv9T7+kH3h+8kinv/QHJUDg11O+ciq5tN+rxS
    JEM4eVc5xiRlzkAx55E5pBuILVqaHGHSj1aQvCbqQnlhBWeJ2/jxLj5RPDawNm4+4TMEfF
    HjN3JPYC/dS8lhzU03SNq310xI5xTHm0G9kurIT1kGh7bXPieVHlmStPeLF1b6WUe7A7I5
    8V5+PUEyDcNvGO7Pr9sQcaFk74rhlsAoPSApvdMxcg2TMKblg0aXOfKVpJ9IFmlXNIGFlu
    3DW9rn0lCU27iSMgLLdEIWPGvUo+xEPZAlAI8vwsdtIwSyPC09iRML9FmchyP1fvpQ5ICL
    dnHU9BnFgE4mdeifIdRfDJh2vCcZhuF6Ol5xP0fejf4MfZP1BINlHr4ZqG0VZF0iakELvt
    28Jmzt1Z4n4yx+DNOarihCkGect1Yu+KeiCUiWq8Wlgi8FHjiBtFxUI6/97A
X-ME-Proxy: <xmx:a5gaa_hkW-LQTBh4VhzhF3R8Jv_dIipPi6h9hoKni4i1OspvcthV2Q>
    <xmx:a5gaa09LB4whwnzbOWesDWzAgEjXPS3ZDrrE_uVWMRpi14uSg8wuwQ>
    <xmx:a5gaaxD2L7ny0KU4WGp5Dte8MyPdZTTJQVJodHwg9fauwcgHBRwMtA>
    <xmx:a5gaa5LX0oKmDmsmRCbywRWbuCKmDJq36lBToaSx200xfMpQTk6rFA>
    <xmx:a5gaa8738zb6EM3w09ORKCUjnPJVd93joAmTiF9XM2pAT3qWQK-BrVQw>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:17:47 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1b5bfdd4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 12:17:46 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:17:41 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 3/7] odb/transaction: introduce `odb_transaction_abort()`
Message-ID: <axqYZcZ9Ihs5urFe@pks.im>
References: <cover.1796848278.git.jltobler@gmail.com>
 <ab9be6b9740aa84c1e560e5c21530a0dd292af88.1796848278.git.jltobler@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ab9be6b9740aa84c1e560e5c21530a0dd292af88.1796848278.git.jltobler@gmail.com>

On Wed, Dec 09, 2026 at 02:51:48PM -0600, Justin Tobler wrote:
> diff --git a/object-file.c b/object-file.c
> index efa6f8b902a6..bb0d6b2c4990 100644
> --- a/object-file.c
> +++ b/object-file.c
> @@ -787,6 +787,24 @@ static void stream_to_pack(struct transaction_packfile *state,
>  	git_deflate_end(&s);
>  }
>  
> +static void discard_packfile_transaction(struct odb_transaction_files *transaction)
> +{
> +	struct transaction_packfile *state = &transaction->packfile;
> +
> +	if (!state->f)
> +		return;
> +
> +	close(state->f->fd);
> +	free_hashfile(state->f);
> +	unlink_or_warn(state->pack_tmp_name);
> +
> +	for (uint32_t i = 0; i < state->nr_written; i++)
> +		free(state->written[i]);

I was wondering at first what `written` even is. Seems like this is any
pack index entries pointing recording objects that we've written into
our packfiles.

One thing I wonder though: it seems to be possible to write multiple
packfiles into the transaction, but as far as I can see we only ever
unlink the packfile that we're currently writing to. Shouldn't we also
unlink all the other previous packfiles we may have written already?

Ah, or do we implicitly unlink those via the temporary object directory
anyway? If so, why do we even explicitly unlink the in-progress pack?

> @@ -799,10 +817,8 @@ static void flush_packfile_transaction(struct odb_transaction_files *transaction
>  		return;
>  
>  	if (state->nr_written == 0) {
> -		close(state->f->fd);
> -		free_hashfile(state->f);
> -		unlink_or_warn(state->pack_tmp_name);
> -		goto clear_exit;
> +		discard_packfile_transaction(transaction);
> +		return;

Not a huge fan of the bare `return` here, but okay. I always find it
harder to reason about code when we have multiple different exit paths.

> diff --git a/odb/transaction.c b/odb/transaction.c
> index bfeb12dfff98..f62dc40c0c10 100644
> --- a/odb/transaction.c
> +++ b/odb/transaction.c
> @@ -37,6 +37,24 @@ int odb_transaction_commit(struct odb_transaction *transaction)
>  	return ret;
>  }
>  
> +int odb_transaction_abort(struct odb_transaction *transaction)
> +{
> +	int ret;
> +
> +	if (!transaction)
> +		return 0;
> +
> +	/*
> +	 * Ensure the transaction being aborted is still pending.
> +	 */

Micronit: no need for the `/* */` to be on separate lines for a
single-line comment.

Patrick
