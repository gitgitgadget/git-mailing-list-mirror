Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241525;
	b=qOe/DrFkLKQGn+K0wZP7loggeLmw1uutiZvWfJW7V8JLrYcO4URcMgdkIGZzc+C2I1qd
	 UaDAJwbX0f/A2ZH3U0AgI0XlP5pMuOuxsR9csUOgiaUlTeAiTAV35UcBNTHYo4KucMBRu
	 h+vo9lK96Guxm2SCPvgyIkLb1UN5Ypmx4QXTn/ay2dFQ3pU0tp/s0W1j3CI6tGnPd99Y2
	 39JJBrspZGNr1Tmvo+bsKfU/kKlmzMK0q3gxu2XlQhx4an0Ka7rIuDu7zbpYLTiyb4EKs
	 Uy1cZM/ChJhppfhU3cAGxtrPDeNNu9pAfOj5p5gZqXs8udx41FgemN6XHCofSjDG7Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241525;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F1TDLX9i4+qYOLKGWKUTEDcaw1D9gVlPHPYTi2eEnKQ=;
	b=vKe6UIS2yM59ypHgnC5jMzc109ErDrnsR2ofxaGZQyOK8uGFhHbLZHWVs8UzuyYuzobp
	 5TwEshF3VYPdG4H1GvgwKdIlXySXsbEea6ap3BlERDdTJvDa+TtnuBScCtRb7mF6hpUZ4
	 WHJY4kdtYXyyCu7d/nSAaFiKVy4bgS8ObPGwoWRqWB0kDKc2vlNPrfER6riwRgbxystbX
	 bLz4C7taUlenBm0q9Cpj4h3Su+y0mkjmVbTHRgD/QKrE06eMzgiMUriEwYs/ep30Xcy/R
	 ew/x94JaMf62AY/1Bk+hbyvXzuZHJ/daZaWUaLC2shq+gPkDbbUR7Sydv+3jby+LE6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JExQ6+se;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GcbeA0PV;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B00B606A32C
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B00B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=JExQ6+se;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GcbeA0PV
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D293C14001A8
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:45:23 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 04:45:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797241523; x=1797327923; bh=F1TDLX9i4+
	qYOLKGWKUTEDcaw1D9gVlPHPYTi2eEnKQ=; b=JExQ6+se9YldBk9K24sZL0FfR1
	WV0hhghnJmXzMN4sRYa9G+HDpXS13GOC/W7p+JLZEhzmQxvp55+6FRf6EHV6pfeg
	wu91FIcHYWrlwYiMg5cdxnv8ZKPX9JTIq91PQmlIVZolriTOZpW0NCmB14kIfCiH
	bAvdaZc8ZCkP6ZzJqDiFBZUiaBTPwrPcdWtQ2kAn/mfwq+NfncXdsAJQNx3U+vam
	pMnBN2hivtvb6q7q504x6iw04rLovpHcV4ems0Nzl5Faz04ITE9LNGPoVgIz5E+X
	BryeEG8xJ0A9xzTOItbknT0kDvfXBVzNLAp3EGIvrsVFtHeQaDdICL7rN+cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241523; x=1797327923; bh=F1TDLX9i4+qYOLKGWKUTEDcaw1D9gVlPHPY
	Ti2eEnKQ=; b=GcbeA0PV/ZWFxohBhZ0ROTyJNJEUIyOaJcpal0f6/eynjpDVFwa
	xPXr0hDMxEe7et+JPNTcckU5MISkxVCoiceTC28dcDAHDp/+GhVHrflIUKcLVHKY
	19s1O2qOLnMRExm9YihmVwbme4RZZpPvgc4+PwX6J0MSttm7yr1sMGoyFrl4t+va
	pPxHMM5gSbwLAFckJeFoTvWqLmm8x05ypQyX+Q8t3a8MLKpb/6o3h5KVHej3Vkga
	nCdTu1rW0sKvzadN3KZ/mc7qdz7fynb/l7KbCTaijS5YM10QFKKK1VkL7t25YPB4
	H/bsUNfk4Wp+rfUGa5TbnELzCLmMUrSGfBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241523; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bb42ZcHmhHjwX78vg3wIVAlUGmsOWxRJ9+yhlWzbtS4FZmT
	wUTpuOdk8zvPrml02pOkKgY0rMvlSDrcQVSLQfLWCh54UDhu/wOO+Z8PnONuNwlV
	+NNNAn11DLqcWnbL5Fv55IxiRSpcgenq1ONqmUpA+CprkmMtieVZqNPBh1F9Q+7z
	D7llwUsTNfX2HB66BIRKIsqIvah2NbxCXlfKkqCCuJF1MOgd5A7FXG77pNUNuuFT
	bmo1shd2lgUSJfynDxy/DBUPoBjvvZlT7AC8mfrLlbdTYmK1F11JBzjkpqFIxa90
	OsDsYR8X/uWc757rzorkKlXXLIYxhwfMyU2O49Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:J9a4iU+Co7xeLM1l9tlzUv34eN0oY34jdqlYbyI+2dg=:HoU1jyAdFy9/0eMZpuaJc6e1gcuUEP+HGTZ9kPHei1g=;
X-ME-Sender: <xms:s7ofa0ZF_lmOv8k3YqekTGk38Uq4fS1ujSt3hlOp1gdWjcHPt8PgIg>
    <xme:s7ofax9DvIaFVqsH6W0-_OrehH7N4uWrk6D3j2jPll5rrzplJqR6wlLmpnEIimLmk
    uqOqmwHz7ktKITkCfPK2mrXYWmhRkZdoMK2OZ429becQZ8xnZ3bMg>
X-ME-Received: <xmr:s7ofaylDKMwpC_nZZrlrrsW9tx8WIkR7NW03ljMMNU-wAKQEQPFiIw>
X-ME-Proxy-Cause: dmFkZTGAo6q19I6bgQUlWt7frTU/vyEZgUKwgOmwywKJgDOYAFyvRpoh2a+efyw7UWMkG0
    yFCLNiGDshiCLMT/tHjuiO42+iaaDkYTyK38PrLiMa9W9JtYGxlQ6O/oR2FPs0by/GQ1M1
    yjoUKcQ3UL5vPXvUyEryUb/mnkuHDZUGbgVpdOOzKGFuem9Nin3A79Sygk/+bL7pH+bkws
    Tn6ih17c49MszH3WVy+SD9RYjl2U2JKttjuzazuZttTdq+xVPA0uAoz+KZJI+fhbUIvE1v
    xHRrG7cTV1fn2ll1xd/TSwyci0kA74jysDmMIyNt1kCqTWUMopoeOzAcaD+TdX4hw4vIH7
    muIZl1oPzWlPUc9/GLJILawCesIVqEbtFOJlC9rho2sWEsF8vzEwIf5qHAgP4pHh62Kkru
    0f5Y25m2Q06dXsFVYZPdtop2eiZ9ZyxuB3q6zYwjr3MlSrfP348gFHIIYFF37OHciLXvz9
    puFBbkTann7Tqn6+0ijfNAMxXqm4fzNnMFc1F9H3HocHyZVs2QdGK56asYHYnzC7gX+530
    H/yX3S5meJoiNgCjwYio4EIHdKsejFyMRERRSVPzh6LaabTkMs0sAeTyMOfv853WNDkd4n
    +OV80iuqDaDN09f5wg9DGr7fGq146DQnq+0HHhXxTGetnDnd/Pot0SpUbCMQ
X-ME-Proxy: <xmx:s7ofa-wj1J7iZosUnkJvnJ3u7jr4fcMqJGaXaoCGYGhcTvLniHUkbQ>
    <xmx:s7ofa06DqX_0maOJ1ltXWc771UfSq463vE0vqbWIzg_MhRaTpqzSSA>
    <xmx:s7ofa2WyrmizATWY4i9bqCeZtZuzbpIxnaz4pHQzMaiNQ7O0BefGwQ>
    <xmx:s7ofa0Kvy1rDZEwy-N4Jku2vzwvjauWxPAGrpCIol234lzGhee_03g>
    <xmx:s7ofay84ektsxVIxrEflHVuRD31BxPMvMMr9bL0_HkG5yg7kZdgIRoAD>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:45:22 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id a9910063 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:45:21 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:45:15 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 06/10] odb: implement interoperability functions
Message-ID: <ax-6q4mLL-Z5ymhH@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
 <20261211145301.1583113-18-christian.couder@gmail.com>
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
In-Reply-To: <20261211145301.1583113-18-christian.couder@gmail.com>

On Fri, Dec 11, 2026 at 03:53:08PM +0100, Christian Couder wrote:
> diff --git a/odb.h b/odb.h
> index 857637f980..7f29138fd8 100644
> --- a/odb.h
> +++ b/odb.h
> @@ -650,6 +650,29 @@ static inline int odb_write_object(struct object_database *odb,
>  
>  struct odb_stream;
>  
> +enum odb_read_oid_map_flags {
> +	/* Reload this source to obtain any new information. */
> +	ODB_READ_OID_MAP_RELOAD = (1 << 0),
> +};
> +
> +int odb_read_oid_map(struct object_database *odb,
> +		     const struct object_id *src,
> +		     const struct git_hash_algo *to,
> +		     struct object_id *dest,
> +		     enum odb_read_oid_map_flags flags);
> +
> +enum odb_write_oid_map_flags {
> +	/*
> +	 * Serialize this data to disk instead of persisting it only in memory.
> +	 */
> +	ODB_WRITE_OID_MAP_WRITE = (1 << 0),
> +};
> +
> +int odb_write_oid_map(struct object_database *odb,
> +		      const struct object_id *oid,
> +		      const struct object_id *compat_oid,
> +		      enum odb_write_oid_map_flags flags);

It's a bit funny to call this `odb_write_oid_map()` when the function by
default doesn't even write the mapping to disk. Would it make more sense
to instead call it `odb_add_oid_map()`, which sounds at least a bit more
agnostic?

Also, an "oid map" to me indicates mappings between multiple pairs of
object IDs and their compat object IDs. So should these interfaces be
phrased around adding a single "mapping" instead of adding a full "map"?

So:

  - odb_read_oid_map -> oid_read_oid_mapping
  - odb_write_oid_map -> oid_add_oid_mapping

The flags would of course be adjusted accordingly.

> diff --git a/odb/source-files.c b/odb/source-files.c
> index e2b7b3e334..dbd4f98e8f 100644
> --- a/odb/source-files.c
> +++ b/odb/source-files.c
> @@ -1291,6 +1291,51 @@ struct odb_files_dir *odb_source_files_find_dir(struct object_database *odb, con
>  	return dir;
>  }
>  
> +static int odb_source_files_read_oid_map_1(struct odb_source_files *files,
> +					   const struct object_id *src,
> +					   const struct git_hash_algo *to,
> +					   struct object_id *dest,
> +					   enum odb_read_oid_map_flags flags)
> +{
> +	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
> +		int ret;
> +
> +		ret = odb_source_read_oid_map(&dir->loose->base, src, to, dest, flags);
> +		if (ret != -1)
> +			return ret;
> +		ret = odb_source_read_oid_map(&dir->packed->base, src, to, dest, flags);
> +		if (ret != -1)
> +			return ret;
> +	}
> +
> +	return -1;
> +}
> +
> +static int odb_source_files_read_oid_map(struct odb_source *source,
> +					 const struct object_id *src,
> +					 const struct git_hash_algo *to,
> +					 struct object_id *dest,
> +					 enum odb_read_oid_map_flags flags)
> +{
> +	struct odb_source_files *files = odb_source_files_downcast(source);
> +	int ret = odb_source_files_read_oid_map_1(files, src, to, dest, flags);
> +
> +	if (ret != -1 || (flags & ODB_READ_OID_MAP_RELOAD))
> +		return ret;
> +
> +	return odb_source_files_read_oid_map_1(files, src, to, dest,
> +					       flags | ODB_READ_OID_MAP_RELOAD);
> +}

I know they exist in a bunch of places, but I'm not a fan at all of
these `_1` suffixes as they don't really give you any indicator what
they do differently. How about `read_oid_mapping_without_retry()` or
something similar?

> diff --git a/odb/source-packed.c b/odb/source-packed.c
> index 7fcbbb4fe9..3a30db839c 100644
> --- a/odb/source-packed.c
> +++ b/odb/source-packed.c
> @@ -854,6 +854,23 @@ static void odb_source_packed_close(struct odb_source *source)
>  	packed->midx = NULL;
>  }
>  
> +static int odb_source_packed_read_oid_map(struct odb_source *source UNUSED,
> +					  const struct object_id *src UNUSED,
> +					  const struct git_hash_algo *to UNUSED,
> +					  struct object_id *dest UNUSED,
> +					  enum odb_read_oid_map_flags flags UNUSED)
> +{
> +	return -1;
> +}
> +
> +static int odb_source_packed_write_oid_map(struct odb_source *source UNUSED,
> +					   const struct object_id *oid UNUSED,
> +					   const struct object_id *compat_oid UNUSED,
> +					   enum odb_write_oid_map_flags flags UNUSED)
> +{
> +	return error("packed backend cannot write object ID mappings");
> +}
> +
>  static void odb_source_packed_free(struct odb_source *source)
>  {
>  	struct odb_source_packed *packed = odb_source_packed_downcast(source);

Instead of returning errors here, would it make more sense to handle
this on the generic "odb/source.h" level and unconditionally write an
error in case the loaded source doesn't have the callbacks defined?

Patrick
