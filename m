Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944727;
	b=OnOoUDlMHq6ucdYAfOHfaOtecx8lSONsW523gndFLkq2B93TWyd42J5UNeFnJNOM4i0l
	 ckvLeR7H2TqGolUFU/jrM2ABDh5F96feJFn+Q0NMe302q3RVYB9JafVjbRbSjoyR5VToD
	 Upk42OiojMp2CnHdqnAtw6VGjBQ2XDcVK4y+gbFU8VW9ECMdxlZ11T7Pm9deJJ/69fYf+
	 I3SPzg7f6KCEb4VdGfjuuvlbimoyH9FB1+osuVKcSiR/CjH01eTXGwM6eLSiOh4n0jE1T
	 vJE49n9swFExbS3uM5bt/11GRxzpN/WN3Fz678FBxZDhPVeSekc/smliNOa2dfA40LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944727;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5CCkCDV0Ju1hQEIEir2ei+K/SipIsptM2FLnBqG7nCM=;
	b=iAAlStCwNBvi1gMY4mj7K/cNRreDdySnbqyhoq8jRieFx5NRrKZgmqoVZtpwEkFpcrTr
	 nlK+GhkgmP5n8el94Rd36F/2123obXhx08fCKBj4JxV4KZmC8+c/bbAye8wwVZSxymGRL
	 P1PQEtQkb7CYk7tiP+tqQJK93kLDBZy0MyK22gzaV4GWGjCg/lVKBKQY6/dT1LU9ZVQwZ
	 g+dMs2fWj178JYf97rWYIZaUAsp50z/ASc82bjV8mqSEaxv3b2R/teHemvZF+Yfj8ow6I
	 wbIyPrB+mamsOMPOf1jHnKGE2MCeSanqdfX5VyyaUOsJA55wNmSwIusCcu3B9pQmgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bOkEMLEP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xqcKaNEW;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AE2606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 23:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bOkEMLEP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xqcKaNEW
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 7E75AEC0179
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 18:18:46 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 18:18:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796944726; x=1797031126; bh=5CCkCDV0Ju
	1hQEIEir2ei+K/SipIsptM2FLnBqG7nCM=; b=bOkEMLEP16vrbwp6clFl9l2QlF
	0w0qceYB53gbIT4z9NeqL/yHF4xhRI5NQXM1u8lD4VU9gsUY3T+XlIIS+RtDwMaQ
	UP0LxgR0c/wLZPe0afji4spIGyq2kcsTUs55Bu9yP+TSymbfijRZTCTNqaAMqsrJ
	62u11HTUokF72jIS64HX5XkaqYyVk6mBqiy4kinr7633uWANwwojXUipgS7+YRGL
	yQMBVeuuad6RCAMJ0L3BjPghGGDJ5FGl0cevQmEOVIIFch90dfIotWe0gY7/Me0H
	Eprlz1ms9/bVlKKz84Tr1BzpgCUZrwhkhvolZsrg4GH8ANKGuV3wMRR/dDCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796944726; x=1797031126; bh=5CCkCDV0Ju1hQEIEir2ei+K/SipIsptM2FL
	nBqG7nCM=; b=xqcKaNEWM5ViSKBtYfJHK3wUm2Ts/nRdvyW410Tjm1siYvjrTvi
	hccQ/NivG2357zZVO3YNscJcVldHns0tthYl6zJ1Y13KXhzHyUh029H8Xp1iMleY
	i2v76uoeI4cgc4u4qHchSaNj28tsJlLaoEOFM4PcwbIwVPc6z+0PEC+En4ogp2Zq
	cCd2eT802B5Zy+Y364mBi37nZrliLol5ZbTHFYUz0rVI5qLFou9iVogadzakfOyj
	Laxe/ZuhAdcQa1FL5HpQcefbjW0enb32Zsy0oeCjHOLaXpiwb5Ut8icvGx8oTZ0g
	woEwZ+VDCqFp2kM1tKGoLBLs5nqQDQfZGGA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796944726; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:W4/Yd3bL54Rg2CS1Ng/tItJ+33UTUsz4dh0MpZDNGLJ4uSo
	oYYDmpN7EA3BEtTJvBBcyJqg85qKTX7+GD2Dgbo2AS7VUec6zqSW63g+akMGej0m
	IfvBfbEiKRBaNWzGaFxCcavCpxFO+wp6ZpPiR1QWZsbOdAGy52hNts4EIh5zvrDy
	7q3RvDdQNEE2/NqyhNgV5PXcsLF6n8XGpDTxvSgHrxH62sD6B7vo9uVVzGgQRQis
	IA6QLjiuElwcDZuS8/55PdnnL3pb/ppLB4PbL08KMC13yp2Y6o9K58moOJMvVS/f
	l5U97MW+GyhWAnlqMnTBzShndSaVNBl7i0ZwQ/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:D6hzlOkjloQOLC6jU5BYDzUKy4g4hjS1gD1z/RQtcf4=:lpzHLDHGmNFu5vjGk9CdzGhvPK1nb4BPWtacT6gXP4g=;
X-ME-Sender: <xms:VjMba2EAg1GH3_yCU8-wTcn1EaSf7pN1xF-LkvIG4zG-e3Ktrd32FQ>
    <xme:VjMba-UPuUH0lbGsaSWB-oDrYsYayd2Uwzv1wCyiq-fxISAQpxnyYuzudtKmvK7Ch
    Jc3dygC9TXV60OsL8F378wh9JYEVCqJgydP6psFegosZjidr6p5Od4s>
X-ME-Received: <xmr:VjMba1KQGevhoyOumdLwZrMsfDeW4YIv8NogH8BMlXX2tgLmwvs28pl_2KgEKiDxygoVSjoXFaw-uTo60n6QTs0awh0SzRjQkaH6>
X-ME-Proxy-Cause: dmFkZTGtl+Sj1w0pjISo0372TyFrf33tfqfGmXTXoETepchPX4XIN3VGjfUcp7giVzbHtm
    T1EqNWDi5Ryg9G7Z1VYNCa8zXgAFx0cqlDA5aN+QGiziUMz8i13K+dgjNpI6EzN3B9oh3/
    BdubAXMzptBryury87NLW2n6uq/6QRygMpcyNnexor5XnvAVTINJNUxPq+wCvrBoNCJ7pa
    O1dvLjY2SqHux8vPXGfs1XWShPzqTTK8htMN1/ELK+vAH5uBZO/gmVDLz+Dd013R9AMAXS
    vNiTPcN8fz4ol8d+fnJxkQ/04MmlnncFsHzv9nsGEc4NIijW5z3CLoV0M/rs5VJHHx1hRf
    q5aigJHNZ+WDloswRS7U6qEkgewcrE2z/SaF0gKc1g0RSsz/Je1HZZ3lWIgTThKqU/PeoY
    0GSnPq2jnlCc5QgEVb1Pe8JmxERI21wZR7wujvf9wgQ9uWQJlufg++EKUb8cOEnWmIbGrb
    6rM+Lb+HsxNw9A4xMMB57rCMuhUbiZ/pXjLgUhfg/E4TZdoFWNql/81aCNBJvX7ytJ0HKl
    uA7hnf8hcuNMeLq4j8HvxOPy+CBqfPN/0aLmD9pgfoM1EsRRa+X6l5aAyG0wawU49N/OV2
    BLYOw2A38EloLgkNzGljMuQoUMAbJ5JyQqBTzvmwyobhd8GzQtUEeo64eD6g
X-ME-Proxy: <xmx:VjMba-8sRBK8tTBOhuldZr6R7JDsKIP9dKHlYfzbOm0tsic9R182Vw>
    <xmx:VjMba4IR-2LFwgDbNyvesVfaXcbXj3X6_RGAfgZP2u3LdGps1eAcYw>
    <xmx:VjMbazmOD-X6HKWNAZYeD3TFXACuyLeuwqvW4PGD7xKGZfzzE-qdVg>
    <xmx:VjMba8PX3ZONq1RJvlf2GeGEBXFVKRMMY6QY6xCC2FPPO0AlxxRXVg>
    <xmx:VjMbawqRo2f7kdtX3EKUSrlNmXT5wResadoZgKn6WKe6KOasxgtH8c90>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 18:18:45 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Justin Tobler <jltobler@gmail.com>
Subject: Re: [PATCH v2 2/7] fetch-pack: split up concerns of
 `fetch_pack_setup()`
In-Reply-To: <20261210-pks-fetch-pack-honor-fsck-v2-2-d6e98cb12fbb@pks.im>
	(Patrick Steinhardt's message of "Thu, 10 Dec 2026 11:56:19 +0100")
References: <20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im>
	<20261210-pks-fetch-pack-honor-fsck-v2-2-d6e98cb12fbb@pks.im>
Date: Fri, 11 Dec 2026 08:18:44 +0900
Message-ID: <xmqqecboiv1n.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> There are four call sites we have to worry about:
>
>   - We have a call to `fetch_pack_setup()` in `fetch_pack()` that also
>     used to configure consistency checks. We already call the function
>     in `get_pack()`, and we don't access the configuration anywhere
>     else here, so there's no need to add the call here.
>
>   - We have a call to `fetch_pack_fsck_objects()` in `get_pack()` that
>     also used to call `fetch_pack_setup()`. There's no need to perform
>     setup again though, as we already perform it in `fetch_pack()`.
>
>   - We have calls to `fetch_pack_fsck_objects()` in both
>     `fetch_refs_from_bundle()` and `unbundle_from_file()`, but these
>     callers don't care about general fetch-pack-related configuration.
>
> Note that this change requires us also reset `fsck_msg_types` before

"requires us to also reset".

> parsing the configuration, as we'd otherwise potentially append the
> configured consistency checks multiple times. This is quite ugly as it
> is a non-obvious interaction, but this wart will go away in a subsequent
> patch.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  fetch-pack.c | 17 ++++++++++-------
>  1 file changed, 10 insertions(+), 7 deletions(-)
>
> diff --git a/fetch-pack.c b/fetch-pack.c
> index 8e22bf2c89c..0b70410f74c 100644
> --- a/fetch-pack.c
> +++ b/fetch-pack.c
> @@ -1965,12 +1965,12 @@ int fetch_pack_fsck_config(const char *var, const char *value,
>  }
>  
>  static int fetch_pack_config_cb(const char *var, const char *value,
> -				const struct config_context *ctx, void *cb)
> +				const struct config_context *ctx UNUSED,
> +				void *cb UNUSED)
>  {
>  	int ret = fetch_pack_fsck_config(var, value, &fsck_msg_types);
>  	if (ret > 0)
> -		return git_default_config(var, value, ctx, cb);
> -
> +		return 0;
>  	return ret;
>  }
>  
> @@ -1984,8 +1984,6 @@ static void fetch_pack_setup(void)
>  	repo_config_get_int(the_repository, "fetch.unpacklimit", &fetch_unpack_limit);
>  	repo_config_get_int(the_repository, "transfer.unpacklimit", &transfer_unpack_limit);
>  	repo_config_get_bool(the_repository, "repack.usedeltabaseoffset", &prefer_ofs_delta);
> -	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
> -	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
> ...
> -	repo_config(the_repository, fetch_pack_config_cb, NULL);
> +	repo_config(the_repository, git_default_config, NULL);

Dropping the fsck config reads from fetch_pack_setup() while keeping
git_default_config() preserves general setup without pulling fsck
handling into unrelated callers.

> @@ -2136,7 +2134,12 @@ static const struct object_id *iterate_ref_map(void *cb_data)
>  
>  int fetch_pack_fsck_objects(void)
>  {
> -	fetch_pack_setup();
> +	strbuf_reset(&fsck_msg_types);
> +
> +	repo_config_get_bool(the_repository, "fetch.fsckobjects", &fetch_fsck_objects);
> +	repo_config_get_bool(the_repository, "transfer.fsckobjects", &transfer_fsck_objects);
> +	repo_config(the_repository, fetch_pack_config_cb, NULL);
> +
>  	if (fetch_fsck_objects >= 0)
>  		return fetch_fsck_objects;
>  	if (transfer_fsck_objects >= 0)

Because fetch_pack_fsck_objects() no longer hides behind did_setup,
resetting fsck_msg_types before running repo_config() prevents duplicate
entries across calls, and dropping git_default_config() from
fetch_pack_config_cb() avoids re-running default config on every call.

Looking good.
