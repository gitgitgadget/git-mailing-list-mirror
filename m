Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905056;
	b=iYi6S+N2DsdYP4i9CDirEqkj+JToaLmVvxGIAXENoyo53YtONxyFw2xwtxPJ1KoGgjR9
	 DJZm66kUUEJ3g4BatFakWugj6c79yjuB77x8VfE74pimhEwlZZcg0vpMqE1Q0eB4fYSZ4
	 Rxi4nSeG0PTiXncg49GlXgFjAI0RfLVqFryXiw3qKfH8ZrF8YFn4TG2e3rMSF2OYLt1BH
	 /DSubrxwJJb/OswxMTGCmbPcDLUAG7Nd8tO/l7nisvLp3afR04Woa06gA8OxK+GlMpo5S
	 +OlIQq4l21zHqXewz+CASOl1OQzxdWvARjy1ma2cltuvJz/PqHuuIZoDnfDGnBd2Mjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905056;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QK4OE+DKtrHytPsirjuauf5DAa/ehcMkFhsAmx0GjMs=;
	b=Ud7abhJGqluO99d32KtVy8oGB685ZTNc6/yMXmmvj3SL1zk4M3pUvKO0/YXOYZSakgzF
	 4KQONiHA7QmHIyLrYFsuY1Icgbb3KqHuax2dDSMRhjQkZngjoE6Jme2tVvUQNYLrml54x
	 RFIae2GR1MN1s/biqXVU5obL6q5p5B6tfC4a92ErCCOE8DdcPWOWVB0whDJt3/nMAGCR5
	 dtamdvDr7cY4xJvCisAujAecyiu5KgeE30h41rXPa+XBj8MsQpUoYclAFvwWybckXmvPi
	 LXoqTRamDmmSn8p2drH740pthrRBxprR4+ZPZfzMv7vuK6r6AKik4FBE78Ufp9eMzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="DtAlN5y/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GqWqFqAl;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52071606A31D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52071606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=DtAlN5y/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GqWqFqAl
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 72CF6EC0407
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:17:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 10 Dec 2026 07:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796905055; x=1796991455; bh=QK4OE+DKtr
	HytPsirjuauf5DAa/ehcMkFhsAmx0GjMs=; b=DtAlN5y/Xne/IKRxtkfAIX5ISo
	4xfetg1dxALqbKXX7zMrEP2aNhZ7Ivn9AAp2OHOxplWRUNMhjw/dPP7vEL+bKOp1
	ocJD+9SNjpx0M7xVnCvp+2i49FoRy/+Efg/UZKc09ASQNTsev5sAHe1vffnsJ5bf
	96ZbqDZkD05J5R92P0C3+lM46IIWzkCw02ZCkZBlO3BFUvzWMtfYOPr+czW8YGo9
	ERVGUiiQcKXVaD4cj5Hsnb2qP+BQvk77/GrMHmiYIVez0TzAIvBmooK5av2pBB5v
	2OXxNKIbZXK+UEMF9Z4v77l94THnNbP5BzGG+m5fdJYXpL5QBCI7AUdnhctg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796905055; x=1796991455; bh=QK4OE+DKtrHytPsirjuauf5DAa/ehcMkFhs
	Amx0GjMs=; b=GqWqFqAlbN/R2mY8nopwe+2AxcduEHZSpw4QihQUjhxYrnun4sh
	2chD9TtURh2+pWxb7EyvRlzvHJRxKMEEqweqATCPHBSC+Vz4pIdU21kwsyDBCAFK
	sPqmCcr30BetWI/030bWUHtsK5T3FzOOLg3CPBhTDAxbTJ8tmcvKpNvzxBIH1sTM
	lEsVpKRaFZ16OChbsDh1WC8HV4D1tK7aF1WLnWMtf/3OgSaSczvQ8wPf5X0QMAQ3
	3prCXmKo4F+lpfHOqEGVOGKvye3l6mQl4izVp0j+RohK5uciEFW1tFf02+jP5gSj
	yr4YgdZ7cL3ErzipVYBZ5jnjf4rNkd+zHNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905055; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bpRieosTVIggoLVQadHw66u9H3zBL3Dov5uNtcCwyqxe5d1
	BLDrmIwDWLyE0Gu9AoRgFJd+wNvT+Sj5OLNtzhHD5pDT15xgiDBAFM0Juxb9LPhe
	k6wBMRMasfVFrlwt3OEBoA1Jnvzk0W9umL0yulmYAGRQB8BNjwZIgKYecTdSJaLF
	Yb4o9Ggt1cLMNaR+QoTaQpsK8tIPeB9859kudqHakhkTXo0b0Yltx5LXxiu1auF4
	QlSixIm/nanuVHJDtSU5vB0LwDszNS+mlGqMlqNNbXoyd4F+8XUZBNZ6kP8zqRAf
	eOFheUWYrQ0LiSoiUXTP/oXpU0Py3pxitgGDLiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GTsCAUAUPv3ebRi++MFdymVZSejnQkzPGqdH6d2IGhI=:txHg2f64saSmFqxeY0Yt/vNnkwGX9UwGjqTwxf2UQcg=;
X-ME-Sender: <xms:X5gaa_f1zHZYDHxegh3EQgmHt5uiOtNmkj4epWpxG1E5x-pTBeazOg>
    <xme:X5gaa7NDiISURItkb6ZAne9XGRzXMhTJrHE-xxiY_ozAwJXNypdMTSYxaT_VKsp3Y
    0KrhT6NJrajwpoIMI2QP6-eGxyEIMtwjKtLiIQ-s-CVBrFtqyx5brs>
X-ME-Received: <xmr:X5gaa2KbJLIs3mhPWVVuETNwU9YKJjWngW3UnNSrHDgsOBHZA8OZApH7CwBmGAW6J9PwNQ>
X-ME-Proxy-Cause: dmFkZTFEVBXtBP7F+Md1jNjoRZT5BYQLDHQilUzCWmvaJs+/cdrXfMDv5e5AgM28aZCI+c
    yeuS5Z6j4x9wQasPFszoC8ch2Djfiyr9QoRCGm0x1ZfT3Li4gZQH41YIZAF4dkyDhXB5RQ
    12jXIvje/Xs09/NnEMAcA0qZM8/U7cgcSHsAot7FMm54cdgiP611QE/YZKOBslc1fwDbL8
    zmjYEoqFegdYHJFnps+EN7fBnX3wXGmR9ZCSvtulfh83hewLC7TlANnqDfkLikklczAjbl
    E86S6sn7ju6cgpZCq/5Lvxm4vpRYXE4quvbmAsxQ9jeJySpXXR0E6g6DKpn2Y/5YWS34T2
    8D+NDzvhdxhuUJEQwg7aYUJPKt+y4/iVumQ7epQpnYtLC4KYcRx8PSvLaIu3ucw4WDE8PP
    Z3/wJ4lHlk5rKOWL7QkZTQk6MZD5Cz9QwN88Imijw9oq4cAHfDtXAfNuw5LyIWkywgyB5M
    VBaqrhPjRD+vH4RZ4TNmydfk/9SY82ScT3TBtqxL+eQNcQPfskXQpbwfxF5C1uyPuPdKO3
    yp/A0THNqE6p1ovamEgsx6rY/4PN8ZOxjaojcy3riJdkpYiTrhzzCE9xFMXLAhtI9cnwnq
    SldMwAzXn/ypU/8nr2bCZRRj+0f6ldnkl33U5b086O2doGzjqWo0Ijp2nQmg
X-ME-Proxy: <xmx:X5gaa8F9Yh9_6KEs1F4k2m0kX_2vITQrP72wEsJdGrzCnr3VEGa4ZQ>
    <xmx:X5gaa-RunQ8Z1wlR-bNSzDGCGs33cohPf0r2J39833YaxICOE6OWeg>
    <xmx:X5gaa4H6cKcHzCoaoD_mCUWjNh_os---_tfpT3Y8z2F4s1reh4fWmQ>
    <xmx:X5gaa69Bq3TOsB-harGGTn1SL7T6q7JiZOCP9VaGQ9ANdNeYwn-pXw>
    <xmx:X5gaa2M4eE78lA_Mw9HvCvZdpblasmP4YtoFhZ-qLQuQ26spIDpg-EyI>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 07:17:34 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 72f0bee2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 12:17:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:17:27 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/7] object-file: clean up after a failed transaction
 commit
Message-ID: <axqYSVsmAtOgHdzg@pks.im>
References: <cover.1796848278.git.jltobler@gmail.com>
 <09af56257d8aa966cc81315414d86d72b52ec103.1796848278.git.jltobler@gmail.com>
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
In-Reply-To: <09af56257d8aa966cc81315414d86d72b52ec103.1796848278.git.jltobler@gmail.com>

On Wed, Dec 09, 2026 at 02:51:46PM -0600, Justin Tobler wrote:
> When a "files" ODB transaction commits, ".keep" lockfiles are first
> written for the packfiles it has received, ...

I guess the important part here is that those are written into the
object database itself already, and not into the staging directory,
right?

> ... and the staged objects are
> then migrated from the temporary object directory into the main ODB via
> `tmp_objdir_migrate()`. If either step fails, the commit reports an
> error but leaves things behind. Lockfiles which have already been
> written are only removed once the caller finalizes the transaction or
> the process exits.

Okay, so on an error the ".lock" files remain in the object database
until the process exits.

> And if writing the lockfiles fails, the temporary object directory
> even remains installed as the primary object directory until the exit
> handler of the `tmp_objdir` API removes it.

Ugh.

> In a subsequent commit, finalizing a transaction is only expected to
> happen after a successful commit. Have a failed commit clean up after
> itself instead by removing the lockfiles and destroying the temporary
> object directory.

Okay, so on success the user is expected to call finalize, on failure
the transaction cleans up after itself and the caller is only expected
to call free?

I guess it'll become clear why that is in that later commit.

> diff --git a/object-file.c b/object-file.c
> index 4c3e9d960e3f..0d691a94d15b 100644
> --- a/object-file.c
> +++ b/object-file.c
> @@ -1308,6 +1308,16 @@ static int write_pack_lockfiles(struct odb_transaction_files *transaction)
>  	return ret;
>  }
>  
> +static int delete_pack_lockfiles(struct odb_transaction_files *transaction)
> +{
> +	int ret = 0;
> +
> +	for (size_t i = 0; i < transaction->pack_lockfiles_nr; i++)
> +		ret |= delete_tempfile(&transaction->pack_lockfiles[i]);
> +
> +	return ret;
> +}

I was wondering at first whether we should also reset the tempfiles as
this logic is invoked from two different places. But the tempfile API
already makes suro that this is idempotent.

It's still somewhat weird that we'd iterate through the list of locks a
second time on `odb_transaction_files_free()`. But at least it's not a
bug waiting to happen.

> @@ -1342,23 +1353,36 @@ static int odb_transaction_files_commit(struct odb_transaction *base)
>  		if (batch_fsync_enabled(FSYNC_COMPONENT_LOOSE_OBJECT))
>  			flush_batched_fsync(transaction->base.source->odb->repo);

Makes me wonder whether we shouldn't also verify that fsync did the
expected thing. But reading the code we already die on fsync failure, so
nothing that we need to do here.

> -		if (write_pack_lockfiles(transaction))
> -			return error(_("unable to lock packfiles"));
> +		if (write_pack_lockfiles(transaction)) {
> +			ret = error(_("unable to lock packfiles"));
> +			goto out;
> +		}
>  
>  		/*
>  		 * Make the object files visible in the primary ODB after their data is
>  		 * fully durable.
>  		 */
> -		if (tmp_objdir_migrate(transaction->objdir))
> -			return error(_("unable to migrate temporary objects"));
> -
> +		ret = tmp_objdir_migrate(transaction->objdir);
>  		transaction->objdir = NULL;
> +		if (ret) {
> +			ret = error(_("unable to migrate temporary objects"));
> +			goto out;
> +		}
>  	}
>  
>  	if (have_packfile)
>  		odb_reprepare(transaction->base.source->odb);
>  
> -	return 0;
> +	ret = 0;
> +
> +out:
> +	if (ret < 0) {
> +		delete_pack_lockfiles(transaction);
> +		tmp_objdir_destroy(transaction->objdir);
> +		transaction->objdir = NULL;
> +	}

Okay, so on failure we know prune all lockfiles and also drop the
temporary object directory. `tmp_objdir_destroy()` is NULL-safe, and
hence setting the directory to NULL ensures that the call to
`odb_tranasction_files_free()` is safe.

Looks good.

Patrick
