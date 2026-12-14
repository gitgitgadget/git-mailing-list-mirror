Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208896;
	b=nuK14ufj0wujRE00xMoplPltX1Gx7QsfvvdMnAlaBEXCVMYNjEme2+KBFpVEqiibLbiX
	 AmNFoiqZFvv2Gqm64RY1CAIzOq3g5R3hphT3/uU5FFzXhfccikkIPm27lztv/jZl2TZR1
	 pV0g98tST9ynzdQHOl0htHwHi/qP0jkDdpDL4CdwtX1eofUFO6h4abYD14KfqtUXJgdcj
	 H1iriJ81MioE9v7BtmTCdY3yYEi4ktKXYqarmU52CjOSL4yqs51KKVZjALk5H/8Si7Ocs
	 /oB6QQXOLZJkjCrKUnHr6TwCw4+VNIMQwEXg0CUJqpGW8EwJB0duZo+1hMlQOhZbCZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208896;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=qUjUh9h6ZudmSFVs3ICAbd7VP3897KxElVoVi17RBC4=;
	b=jQgG9J97M2WnHSNpl7HNUdRa5xw4UD6qanDfCy/oMYp6nTrYTuI2pOIcbbpbRJaFXgpO
	 wX07H4FKymDwuuc0QJEpg7981UUWnuI/e1L33Ajc0UFXAsZ7Dekq2TD93uGM8iCsQMBum
	 4AUwS6kH2M/Ybl9/IqcM56GDKJkhOJciRuKlyULLwP2Zqu1OE6oigw9fL+hrebQQnSy12
	 nnoS2Warqlyff5d7iXxrnQxnNY6USPHuEFyiyQGYuCqxWR4yIK/hR3dveV88UDgjZ9S8u
	 JxgMGXIc+5miTxty6lvIn+qk22r55cn3lAK4gsxVmAQJZz20aML1Gq/cPqteKUryCsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fHgu3jEK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KAqew8uq;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4920606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 00:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4920606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fHgu3jEK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KAqew8uq
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 163017A0029
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 19:41:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Sun, 13 Dec 2026 19:41:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797208894; x=1797295294; bh=qUjUh9h6Zu
	dmSFVs3ICAbd7VP3897KxElVoVi17RBC4=; b=fHgu3jEKpaZjzxAUD6DG7+okb7
	KozLNbydwh67fJE0+ZzVDJV50O6DfN0pdM9PJTW8xw6Ry5IJk3BQGDleqmjrEjHy
	DDKlCJwqyPHaufgbgPDrMgtCkXvefhCv2Rv//1BtUnAnjtMtu76CIDNE+z2LQLU4
	ohD2wbNmEz5vHnQFY1J8pYWa5p961z+efLwjJ928+K0y8twyj/2IDc6zfRCJe3s3
	vHVkCW3qSyu12arcK3qkjDZdO1sGKXGJU2oYE/DxuMDmE5EJS7JZXVJzDQUWLilm
	USeKGIJvGfuHz2YFE5q5YolA2cTbk+6liqnFt2kSYKyEntODWwLNrZmhk8/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797208894; x=1797295294; bh=qUjUh9h6ZudmSFVs3ICAbd7VP3897KxElVo
	Vi17RBC4=; b=KAqew8uqQs/BUScykF3Bw+g5v17hOJkmluWNB263LJpmzsGf9VZ
	gdFc6qpcj++8HbYFpDmeWDLwcUGPRmUidDUaJZO8yX++0pRCaNdEEA/I5CkIQXoY
	WjFGExivB0DhlKN0OixDmge/dMBSwcyGaS53cEgOsCtk95t6FSMR1PsHMbK1vMF1
	nG/MpRwGZhLh2lCV7K0ahj1IxRkVG88GcE/JfB/yttQVpv+kT5DZfqHDoIE+hgAq
	LZoo2k9vjPIictEuI/J/qtyFbudETsZFzA8MliZVhgQO34StsFZJTpCRt5ta83T3
	qyI8QaMaZzO0vEUaNDAzfkK+SezAgFDdWGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797208894; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Cn0uYsrtJU0UNlXxu28hYBCBygUvaoS83nvqKWTBaNhV9os
	ujKdX6SjMySLEqBYqSmWQxLO88LPwHqBIikH/YAPcEdSN9MxvbsMGhYgSzvjBJuI
	qHuKhNy/+j2KyWY6JZaGpJLh7DXG3t1Nhv/lqXOs8eftlA8VKkyfIxJbx+AcNHCw
	MOMM6gvh7II/D3kMUETVp999R7X/QgtzHIyaS+YuAIyoW/r66DHltlBs69PRD/Fe
	yIFFGxwXDzEyDYKAOG9FeQlZhOAbopVppKN7YAIGRu3bcvRaozuxXW0ELnhKWHWv
	dT/YJ68zSlqiuYY43BRDCqUw8YuHl5AOLeIW43Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:F1xPYB4OGoLXWZCIaHoFcuyt9yO2QMN8Jt13q7G6ZC4=:h0LX/9B0+w1/sgNivLlxImvtvq40/3S/22BZhFB0y9o=;
X-ME-Sender: <xms:Pjsfa9TfcAltqvGIsPVBYOOXCAMVG3Jrd5GIaj4VExT7d7A6IPvHpg>
    <xme:Pjsfa13AACxZiaTKXiGUY0ZH62hlSzKYw_nNvTi8nmL49tacWBGgrXTo4P-EIA9Lz
    cGV5NZQ-VVB1T9cfahzppE1gbX_tqZi0qffxRkPX088T1Gl6gXwTEg>
X-ME-Received: <xmr:Pjsfa5Azbvh6WbfOyPTPjrJxPmtVONT5Szda_vHc1LQdl-W0lPlKTxgQt_RiQLYJL-9XkhG3ymn0dWgloJ2WC9OBispn03b__A>
X-ME-Proxy-Cause: dmFkZTGa7XE83SUDar+sy+RACPDYRr62eB8gQNwu8E6mPuKg2ykjYG2OlGUb1ROn4UFaB5
    4OTqU1WLdXcjpDH6UJAt1OWSrxcGtUgSifq7P1AQa5nYkqm3iWL5b1AvFjECshsD55DBvg
    W8eEVKZVRf0hsw9b8zvytbN7awWdImVdGzSt8sIV5E190Ok+FfWRDNoprYxEH4YIwrw1fT
    HnppouED5qp0nU7aGrPbl9vaJ7C/gnDnd5bSUbnQZs0ak9qMPK2XMslPrSj5KJMwWTS8fR
    i630nrhN4rc0lPt7Ba0f76KwNSzxLx1fYksc7MYu9Mcw2NZzinv2JrUGNkYcSYSO7SixNW
    FW4IFQH29VzTBonIO622W0Vo3HyWuMmxaAANStl+KjuNUnU4gtffnWEzxdAT62wArG2NYO
    fKHVxcAek7OO38v9A7wy6DwaDzJIC4h3qTR4QJ2jhpKROYba8m0siSwROYtUuD+T7aJoKX
    pe1JxeIl/KiLsVLHTJNRksnGb5G7+Uoo1Sb8ocqMAsnoTilFrBnzOds24uYLSqNBuhwK2J
    +ztPL5DIFEyDAleKEDmVOdVaO3zY3NT6HkiIIgtCYFyJbBho5QA5VbCNNYag27NnFo4VC5
    TKe0Yr1tOA2FY0hFGZmXlSBOfclLB5IFC5sxp9/pU4MQu+/fIGlmu3L3ZYrQ
X-ME-Proxy: <xmx:Pjsfaxhy6KaoWJbAuB3Ck8_MQ_Q9BK6VVIJbH_lbn___wfmvwJlckw>
    <xmx:Pjsfa7Oy2A1LP75f0xQXDFfnUuzeL5L2HH-TSUX8E4AA3UtHes7_tg>
    <xmx:Pjsfax_mjG2qztvcdrg3SQ4ATXb4FQRlvzjJS-Z7xqSCaaDnDrWLeA>
    <xmx:Pjsfa8clFcU2g7cSiULzHKXyOzN1CJ67ZUn-HAigt-lmKMdny1UQTw>
    <xmx:Pjsfa46s2osnHghWRydYAhBZ2vrHB3S0rc83-B6ATcAb5oDrrV7L6o-D>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 19:41:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Siddharth Shrimali
 <r.siddharth.shrimali@gmail.com>,  Christian Couder
 <christian.couder@gmail.com>,  Patrick Steinhardt <ps@pks.im>,  Taylor
 Blau <ttaylorr@openai.com>,  Ravi Mistry <rmistry@google.com>
Subject: Re: [PATCH v2 6/7] repack-filtered: iterate promisor packs in pack
 order
In-Reply-To: <a3e66fc2d38d0405db62fdfcedcbbea01a44a38b.1797014251.git.gitgitgadget@gmail.com>
	(Ravi Mistry via GitGitGadget's message of "Fri, 11 Dec 2026 18:37:30
	+0000")
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
	<a3e66fc2d38d0405db62fdfcedcbbea01a44a38b.1797014251.git.gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 09:41:33 +0900
Message-ID: <xmqq5wwwithe.fsf@gitster.g>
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

"Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Ravi Mistry <rmistry@google.com>
>
> While scanning promisor packs for candidate blobs,
> enumerate_promisor_blobs() iterates objects in index order and performs
> a separate object-info lookup across all packs for every entry, silently
> skipping objects whose type cannot be read.
>
> Walk promisor packs in pack order instead and request the object type
> directly from each pack entry. Also fail fast with an error if
> iteration fails (for example on a corrupt or unreadable pack) instead of
> silently continuing.
> ...
>  static int collect_promisor_blob(const struct object_id *oid,
> -				 struct object_info *oi UNUSED,
> +				 struct object_info *oi,
>  				 void *cb_data)
>  {
> -	struct collect_cb_data *data = cb_data;
> -	struct object_info info = OBJECT_INFO_INIT;
> -	enum object_type type;
> -
> -	info.typep = &type;
> -
> -	/*
> -	 * Use OBJECT_INFO_SKIP_FETCH_OBJECT to avoid triggering a
> -	 * lazy fetch while collecting promisor blobs.
> -	 */
> -	if (odb_read_object_info_extended(data->repo->objects, oid, &info,
> -			OBJECT_INFO_SKIP_FETCH_OBJECT) < 0)
> -		return 0;
> +	struct oidset *set = cb_data;
>  
> -	if (type == OBJ_BLOB)
> -		oidset_insert(data->set, oid);
> +	if (*oi->typep == OBJ_BLOB)
> +		oidset_insert(set, oid);
>  
>  	return 0;
>  }

Because enumerate_promisor_blobs() now passes ODB_FOR_EACH_OBJECT_PACK_ORDER
along with an object_info request whose '.typep' is set and '.sizep' is
NULL, odb_source_packed_for_each_object_wrapper() calls
packed_object_info_with_index_pos() directly at the entry's pack offset.

That reads only the header and walks delta bases for type resolution without
searching across all packs or resolving delta sizes.

> @@ -135,14 +121,18 @@ int enumerate_promisor_blobs(struct repository *repo,
>  	 * contains promisor blobs. Direct enumeration via
>  	 * ODB_FOR_EACH_OBJECT_PROMISOR_ONLY is the correct approach.
>  	 */
> -	ret = odb_for_each_object(repo->objects, NULL,
> -				  collect_promisor_blob, &cb, flags);
> -	if (ret)
> +	ret = odb_for_each_object(repo->objects, &req,
> +				  collect_promisor_blob, &all_promisor_blobs,
> +				  flags);
> +	if (ret) {
> +		if (ret < 0)
> +			ret = error(_("failed to enumerate promisor objects"));
>  		goto cleanup;
> +	}

When packed_to_object_type() hits an unreadable or invalid object type,
the wrapper marks the bad object and returns -1, aborting
for_each_object_in_pack() immediately instead of silently skipping the
entry.  The new test in t7706 corrupting byte 12 (the first packed
object header) confirms both the error message and exit code 1.

