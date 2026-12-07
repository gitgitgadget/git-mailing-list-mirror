Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648185;
	b=kb1wjdejWXkyjKwX5BWcmmPUSouI++EltHvHEfEvR6e87Pt5MBiY0TWQpNRelhjP6MPc
	 x3lhxMlQJTXlqhEz7LAUW8kbmu4UNIer/kpB/pMFEfJjZTZ/kufcnhZEhyTmMxtNd+VaC
	 41lOMXfTmhFxqedO17/OsGoVvLbXUqdiQV6dBCedlIXmC1/aY/YLGtwL5jojRTViUF674
	 Xy3nRqIvuiNozMry1Ldf2houB2MATR+JevYyx9hcknYOWXbcB6YzW7w+cfC4p01lhNBAx
	 yjV4KbmaZqJXbr1dWLb8IMafyAPMlxQeRvOOrQRUoTPa00gPOlGC5KU6q+JDsH3wh5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648185;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pwakLKncTUbUIdCx5etBBWtP9tA3vXpkz9IKbIh2pUU=;
	b=RaoNjrv8WEiQEFs09g3Ep91UN7z+cE5/EE1eYcn0VZxiEuv7ZfVQhBJAgiDCQJ6/GBNh
	 yXaLayWlkZ1B5qSc9yNCowaaN9qsFchVsTJhlfSSZ0G7vqhNYUql3fKsFJxUtaKyt4quv
	 wdf/XpNOxLGYr21Yz3ymqUyBIumErWsxPjbP56Bymo0jMbGq8TmSAknmPA2yycR+w6uVo
	 Rkzh2Dub9MoA4AOrFTo+KqhDX4NUjlUanVmanmLLlQ4YlKHSuVuEKoEEBoaBYSu6bEvMC
	 ptZzjgGdp9h5NPlZcNyQSyTHc3HUCwPEzxRFGlJu3gVPQu8bm6uayCN6gbe4I7OOxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Wzh00hhE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I0gH8h21;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176ED606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Wzh00hhE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I0gH8h21
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5654D1400120
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:56:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 07:56:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796648184; x=1796734584; bh=pwakLKncTU
	bUIdCx5etBBWtP9tA3vXpkz9IKbIh2pUU=; b=Wzh00hhEDZhBdZm6DcSPU/YggH
	B9dc0ozEiakLVUc2cDJEJbpVZ4vCcf/5l13/wtDkwm97BLNy/JTG6/5UuAy311zQ
	YknKYpWt1Dt0LwTVX99dw0kqSRn4tbFGTQZlZRncD7cI30BDFedzFKNo8/sVVSmB
	iCgbm0Xo6QUcl9tKAjf4vItFYuk/vUkLiwhq4FTiuq+Os6n4mbbbXnyslRzAnSuF
	fzOyfmKUkiCZ8vHrKgZNU7so7YjOHMRvc3kpn066TNbhSynHuSjnu17+V9lcKl18
	m6o5wmXDrJmTR5UPUUdo+/TwyiF/QJ01OxWoa41SR4uB6hIjbBUd7iqNBJTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796648184; x=1796734584; bh=pwakLKncTUbUIdCx5etBBWtP9tA3vXpkz9I
	KbIh2pUU=; b=I0gH8h21n5+PyyAxwJLHB6gxG7/yfTnsV4qkY8+lSQeRx8yruh5
	zaC7n/OGBDzffGzmi+QMZLfjX8YmqlNTEyKEk5DF/gPYdBBVOYRP/3YLiCfZhpW5
	6oJUV/YXYZrchzVqskmxTf+qeRmUdEMTs15iYYgk/9zjtrnDWc0jmyGFlVkbtgGl
	ZOE7XTzLt+9S2GGKCdpwEGroIVf6XQQvnTxm2Npk4E/H8OZlJNyOrEj+dbsIkw5I
	kaFbYOKKURlGE9vb0FrgqokhALcz9ZCB76ZhConWwkXhToXb0DSy00LBU3o4zFrj
	GUekF0WXzuQ69GF4Ut64i+R3s4QFrav4PGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648184; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:esDHd99110+Ba9vUfs43WcZqncC9+upas3QoQLf1nMI+Tpn
	RkPEOab5uam6M12ecBxwSD7WSklTLqj4NxTOluVOS5aQoOT3xQnKeLFWXcgl0p/l
	GQz0k8h2Wso9W6Lfr4HjtLwsfz5YXHMlBzl6PILeLzugVhika2Qq1n6ui1I59oQQ
	5tyFM6RQjSpTbJA1oQYeVVUtGTcYgI+5KrS0GAxD9NZaDuljwCCU7JYzJgZP1qHq
	Ts3IULzLNiBwGU9yORSOomFB7nmk6ndwcKve5y6TmDIscFKGdGDu6jEKwOpteMXN
	z07eM9AZc63WuO22l7tQIfOhmpInHSQb/1CNc0g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wi91pUj7eYSb+7ZMWJoMJjgF9kvFcgeHx685r20jqIw=:z9wOVoaSuIwqk2aP6BsSTukKt8ZxSTqW66MvoyQYlUQ=;
X-ME-Sender: <xms:-KwWa8ILvvDsqD8Pcr4oLrt1mpibDlZakqA6zsCTq9YaGWiBZ_p2YA>
    <xme:-KwWa-ZRIVExgDlJ2ofu8t1D8xCKEfKrm6oKhmQl9jfIuzz0rhRSVtLSjk_2BvkoA
    pkztYhxFmQx0IeigLoLTopqdUV8m6D7bNKRn-adJYRbzWIo3X7Q7dc>
X-ME-Received: <xmr:-KwWa-9eEFozLkXvQZe6Dig7Ark7RyAd-QlwbTfmJX5wmBBHA35kcg>
X-ME-Proxy-Cause: dmFkZTE5Q00kISsp8mLWetkXjoo3YRkWtU6Z0995OJgYCmCghmZGBtiUg6/XbBUBJybg3B
    g+cy4rMiuGtpa9cf6TydwtiITl2JamMN3zf5bzyfLuvwapLf2F5Hk9Q3YOdzPqbZjA1G2S
    J5fW8mA8T7Xzmqcc3C80cAHd7bZL2odA7ju+1PjzVB+rSm5MVmjxvPBMQRjBpTYtRZHX67
    BKKi0FfCZ+6uT/5rjUPIcJ7UmISHbtj9dYSkAzTt8Ui8TqDnEXLY/VfAgkEujJ/174ZaXX
    1M3lV2L8ppofZU5emwGHN1nzmL9qFtZWaLePqxSS0b513IgKAGTB8YF5juBiLUoNmhnKen
    jwp8zxAABYAp1uT9mYigKHj2XE4VoEqHuaHfsiuKFzuVNd+oKgqw+044QdpegprN+u92de
    shDY7CwAdua2eQKXTtEOedhQUAbXDGd+kPdH/o6EkYGA5qen+Wkcwj6NyanahayLTeXyGI
    GkWmbu27UX9x8cFEm8x4TD5w/kc3kPHyxaAmtdJMoiIjnWDjC0++6mQFqc+8I0D6n7rduJ
    EN+QJhD+pKp0lo0Z8XhDHrdqOSPINQmLL8dDiP8yk1Y9UQ1l5SLP7O0FRQtxaEVqGU26C3
    uG1PxMg5WjMT8ygl+55keR2fN4xg1UbD6JoDNSHD7z/dYDhLLkuvymDAPLvA
X-ME-Proxy: <xmx:-KwWa_aTRmOhape1OXNWFcFZcljTUC-nbya7fMxNHcPDjLDnqMVE3A>
    <xmx:-KwWayPYeLC7gZ5Kb158FLCixImD4cxtHSniE-nlfdrvfRuie8_LQw>
    <xmx:-KwWa7DYNKJIYLvG8UwFWlhfr1PHT2VZ_1znlBz33z6Z-L_VgTqGUQ>
    <xmx:-KwWa5K-SGFivswOv0aOccaOaziB7O-esoPHuy1FmPwQlOFpmhSOWg>
    <xmx:-KwWa0XQoJYfQYcH3Bd2zkadhmlWAvh8d_Yi5wH_5eIK7HFLQRQt3r2E>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:56:22 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 9b84b2bf (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:56:21 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:56:16 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 04/13] odb: implement interoperability functions
Message-ID: <axas8IHKLNRK2GjR@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-5-christian.couder@gmail.com>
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
In-Reply-To: <20261023072559.3204273-5-christian.couder@gmail.com>

On Fri, Oct 23, 2026 at 09:25:49AM +0200, Christian Couder wrote:
> diff --git a/odb.h b/odb.h
> index 0ccc47ee73..70af2c7c78 100644
> --- a/odb.h
> +++ b/odb.h
> @@ -649,6 +650,29 @@ static inline int odb_write_object(struct object_database *odb,
>  
>  struct odb_stream;
>  
> +enum odb_map_oid_flags {
> +	/* Reload this source to obtain any new information. */
> +	ODB_MAP_OID_RELOAD = (1 << 0),
> +};
> +
> +int odb_map_oid(struct object_database *odb,
> +		const struct object_id *src,
> +		const struct git_hash_algo *to,
> +		struct object_id *dest,
> +		enum odb_map_oid_flags flags);

I was initially wondering whether it would make sense to instead make
this another field in `struct object_info`. But that of course wouldn't
easily allow you to specify the target hash algorithm.

> +enum odb_write_oid_map_flags {
> +	/*
> +	 * Serialize this data to disk instead of persisting it only in memory.
> +	 */
> +	ODB_WRITE_OID_MAP_WRITE = OBJ_MAP_WRITE,
> +};

Is there a need for remapping this value? In other words, is it possible
to just have the `enum odb_write_oid_map_flags` and not have the
`OBJ_MAP_WRITE` definition?

> diff --git a/odb/source.h b/odb/source.h
> index 1867347dfc..e1f01359ce 100644
> --- a/odb/source.h
> +++ b/odb/source.h
> @@ -300,6 +300,42 @@ struct odb_source {
>  	 */
>  	int (*fsck)(struct odb_source *source,
>  		    struct odb_fsck_options *options);
> +
> +	/*
> +	 * This callback is expected to provide the mapping of an object from
> +	 * the algorithm specified in src to the algorithm specified in to,
> +	 * leaving the result in dest.  flags is a combination of `enum
> +	 * odb_map_oid_flags` values: with ODB_MAP_OID_RELOAD, the source should
> +	 * reload its mapping data before the lookup, as another process may
> +	 * have written new mappings in the meantime.
> +	 *
> +	 * The algo field in src must point to a valid algorithm (specifically,
> +	 * it must not be zero).  to must likewise point to a valid algorithm;
> +	 * it must be non-NULL.
> +	 *
> +	 * The callback is expected to return 0 on success, -1 if the object is
> +	 * not found, and a different negative error code on error.
> +	 */
> +	int (*map_oid)(struct odb_source *source, const struct object_id *src,
> +		       const struct git_hash_algo *to, struct object_id *dest,
> +		       enum odb_map_oid_flags flags);
> +
> +	/*
> +	 * This callback is expected to write a mapping of an object between oid
> +	 * and compat_oid.  flags is a combination of `enum
> +	 * odb_write_oid_map_flags` values: with ODB_WRITE_OID_MAP_WRITE, the
> +	 * mapping should be persisted to disk; otherwise it may only be kept in
> +	 * memory.
> +	 *
> +	 * The algo fields in oid and compat_oid must point to valid algorithms
> +	 * (specifically, they must not be zero).
> +	 *
> +	 * The callback is expected to return 0 on success, and a negative
> +	 * error code on error.
> +	 */
> +	int (*write_oid_map)(struct odb_source *source, const struct object_id *oid,
> +			     const struct object_id *compat_oid,
> +			     enum odb_write_oid_map_flags flags);
>  };

There's a bit of asymmetry here between these two different functions
names. Could we maybe call this `write_oid_map()` and `read_oid_map()`
instead?

Also, shouldn't this interface also allow for multiple object IDs to be
written at the same time? I imagine writing those in a loop would be
quite expensive as we'd have to open at least one file, append to it and
then flush it to disk. By allowing the ability to batch we could likely
speed that up quite a bit.

Patrick
