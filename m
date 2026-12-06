Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598346;
	b=AkqcUeKGyAltjWlyN9LyhdoEHY6/TgUgHh0EnX1ISfaRLJ/JcoumEg2AsUPRwwMTzYIr
	 oJCnyalEiULHZGN87JlwUyTE0ekF41ia+xkXzXDP/DH4ZLq20Z5BNRyZ1UGrCYbhm9RyL
	 65RTW7+9OFHPA+WnaqCRXc+B6BUTaAgxk0Izt4eMfZOAab+0vldqFBDXsk1LItWg948rE
	 rpR7LRUxFIant7DneehUsAbU54B8bj/WQjlJqISZRr5EOgQ06/b/03ciuqdqTPyNScFK3
	 jsoQo0eykVfz3Pg9C9PNmFkShwS+ndJBmB/PY/l4pAnpwUUHW2ZGbdgXflo3Jyz0FhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598346;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=itwJII26Q4PAUCtuGVMW4jHlBXeX4RSU2iyqMU0MrC8=;
	b=t0nDjASobWx4YjYEwcOnAKVbk3yH5JAcGIhqUwMVHP/FoTEz5H2gUsiM10Jar9fKDeaS
	 KwahQ0gYO3bawckHVlLB7uHRIN1hIuCoc1W52xgr6tm8h7hg8A8w8blsve1NPOxGt5nuM
	 p0adqOAz43mYo8sFH5N3ZC91t7Pl+e8IvjhLmr/eEQjiPvw3zD9nqG5IvP+wzKsZnXZWl
	 g6/uPRkas08qoexm/SpYpt7DWgtmervj3/3ItYi/04m/83/6hY4mYxhHITJDpQihiWyll
	 3p/T8JcIs/dSn4E0wnlezdSwJIDjqjVzqQSTXD8NTmt2kVyk1EJQsndWyWK35B/saAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EXurSyPf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K6XSoOsR;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6B160A3833
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6B160A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EXurSyPf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K6XSoOsR
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1DC47140014C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:45 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:05:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598345; x=1796684745; bh=itwJII26Q4
	PAUCtuGVMW4jHlBXeX4RSU2iyqMU0MrC8=; b=EXurSyPf4aa5ibBdeFGFKu71gc
	CYf7FEiUJYchGI4e8ycQ6joGgitqspphvnVQOTdo+zFFCqxLObUpkvc06WzcM/qX
	xZaC/MRebWRDah67pc9wEqVPsmIYK7mBOqDhjPEWaa1bwqKNfe9eIPMQyKRLbZot
	Z46Bsu/+uc30aMdui+YW5xAvRJtXQHknPXaYeto0sLF/BWIuWbYVhWHeyaAe0l7M
	2Cir3ORmB0jBryfdLa9wOP6iAIvHd0oeFxj+YOzy7773m0mykevF/HDxglyBtY6x
	RXKu4uTdJ0YIkmW+pqd4BnEk5vF76veBAYyhPVXBXCBQ2x+voGViLlsC1y2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598345; x=1796684745; bh=itwJII26Q4PAUCtuGVMW4jHlBXeX4RSU2iy
	qMU0MrC8=; b=K6XSoOsR3dqr9CEvPGfrxZhhXgjRQpWxlvVBV6JrL5pDaIQR5ry
	G8fYPtl9syoztsPZlY36+MiCocsWR1et3DJcQaR70ttCI2XeGWpbzquilHBSDFj3
	LbIWS9L16XAK7sldH8DLdkBuI30dSe5wAnSSFrWxtUg8bF38MatkLjarE0JDxuVK
	GXNH7d1ki7xUtDsbEiB2s59jGMH3iw2ezKgqp+2dxr0gMxapPrn7CVdyytZwwU8v
	U8vSUUHebiVyJV+rQrzsB/S/ZkLVAiJjfrNaKX5hAGX7O7aXbCeIV8J6agV3pEP/
	SpvU9coeftVPskcaAQVJc4yukoRldsu0VyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598345; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:WtLuohyN1IZjiR/uoUfSsMuG4d8LPA10IcnC+t1XonoprMZ
	LzadNGyIBQELHyzL1Z41JDVg1XtET5XNZYgW2v7pq9VoK2ikvYj3qZC/hd9Dyj5q
	cteov2NixYFFANoGhJcIX7kTrOEahq+/UQwcbHVuL22iRl/OubSfxhMrA/fQi5Ua
	EvwLenag7DTNSbOPjblXts8A2NztjX2T0PfNUZlt6LKbieuNsD9Olz9YfP+aH+VH
	9xX4eVcWl/zmIi9OJCty/6nTAuf6vP85Tzm2tB+KP2CmFc0Kq2ae28ZAYv2E9KC7
	TN4dBTuKK3oEvoUJS2XzYG4kH3MQHMvJCf6VPlQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ObJFAHOxevTu52gmbYaSj4hD1SQGFp6xfM6XsT+UgvI=:6+9ZIFGCjYqwqZ07qc1kepF9uDWSh6Ez6d534VRf+uk=;
X-ME-Sender: <xms:SeoVa6Mvg7CbPZO5lPnUHj0xjyM_sFqqQ8D_pzO66vGqAS6V4M8lFA>
    <xme:SeoVa_96GqzaoOMn18dv2Zj0CF-pEGIjOLDffe5XRrWi2CgLbu4Uh9nuIyN8JSh3g
    eodiJ0O5zIu3u4vV_dvIxdCMFFvjTFdggGeY57Sfn1ejUlUhevhjA>
X-ME-Received: <xmr:SeoVa2SGxQRmKj3hct4NNn7oeiZrVwGbIvQZq0-I9jCpSngVc_WMJCbsEccFtVBwSU8Tr5ufNbFvcrq3_hKsi9FA3CLJASAoSt1i>
X-ME-Proxy-Cause: dmFkZTFMr5lbeeVhtDpEauCMN+EKzb4NFMh6LMNwFDEel/TDN3LIVGZ2KGUk+Xy9nYDtIp
    yNKfHz2gBoD3LIZUb0fctuzUDV2kkdPvlgFas84V09QM/0jqeqv8D+c/icXVKjm5XC0PAP
    qeXB+i+4vcLDjVcXi+e9eacbP85Vm4NUOmr5348rTar9VFHwEq93NPuBusbM7CC6301YVo
    nCiQP6wXGU5yA6k2SpbwPvMzHCNvKdWsN1D0Xx2tKP3wIvKrsaPIpmR1nn/wY6fnkkNlVP
    M22ybEuef2R/88IfD9m1pU6hFQgPLuBtcHNgPfFgvdj1RNtUQK2/umr63CQyE0m7IbEcMs
    bkUbSUaHkHxd2OAcdBD0OoOGF8dWTZMBVMc6qh9VCJZNFdvVmImQ5S0sSWyb3NubNJe2Rz
    EEMwD95ELisr4CRPKI/Sf7LtUsKh7vQgqehKCSqc4OdrPJUJo/7KRfPs7Uiz5rxJcMH5ys
    oK1q6XogkAsgxj9wTPDxlgLZv4Cej6/moLAKJvrIduPIlye/y5W5k4TwRMULABMrMDQnbF
    zJY+lriYSW8n2Zx4DfzT/saD2NjKZhWVu4ntKWu+zQGEATLcTapG5D4/2kXRcCeYpE85pi
    u7AByKbNCnyk/b928df1PqUFTy0qHu1kaMvjuVfPmrKAsil8bMVR9EnLUKLQ
X-ME-Proxy: <xmx:SeoVa5keKPRcwVpw0UQ5Dy6MPIPKqhmbTTep6Ifw-jmXAkun8IHFNw>
    <xmx:SeoVa-Sy35CdxhiNRx6wesc7f6mJomEpd7CtUvz52w5-fQFErPlgzw>
    <xmx:SeoVa_NQvpp9WLeftesm7_L6GgfYWeZBdp028ibNjiacTs-6x1QMbg>
    <xmx:SeoVa_XcscHyOAEU0t3BurYaEu8kCDmnlMTVqlhDVENmEkJJ4GicCA>
    <xmx:SeoVa3OFAzdrU6zupXFxUVfoYOjVv5sir-4IvzXBTveO3bMLCUFl2j97>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:44 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 2/4] refs/reftable: don't write new table when expire
 is a no-op
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-2-17b2d6dd4867@pks.im>
	(Patrick Steinhardt's message of "Wed, 02 Dec 2026 09:45:49 +0100")
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
	<20261202-pks-reflog-expire-performance-v2-2-17b2d6dd4867@pks.im>
Date: Mon, 07 Dec 2026 08:05:43 +0900
Message-ID: <xmqqo6aydn7c.fsf@gitster.g>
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

> Skip writing and committing the new reftable in the case where there
> aren't any changes, which results in a nice speedup:

Obvious and trivial, like Columbus's egg.

> @@ -2696,17 +2697,24 @@ static int reftable_be_reflog_expire(struct ref_store *ref_store,
>  				    logs[i].value.update.message,
>  				    policy_cb_data)) {
>  			dest->value_type = REFTABLE_LOG_DELETION;
> +			has_changes = true;
>  		} else {
> -			if ((flags & EXPIRE_REFLOGS_REWRITE) && last_hash)
> +			if ((flags & EXPIRE_REFLOGS_REWRITE) && last_hash &&
> +			    memcmp(dest->value.update.old_hash, last_hash, GIT_MAX_RAWSZ)) {
>  				memcpy(dest->value.update.old_hash, last_hash, GIT_MAX_RAWSZ);
> +				has_changes = true;
> +			}
>  			last_hash = logs[i].value.update.new_hash;

Use of GIT_MAX_RAWSZ made me wonder what happens in a SHA-1 repository,
but because reftable_be_reflog_expire() zero-initializes each decoded
reftable_log_record and the reftable decoder only writes hash_size bytes
into '.old_hash' and '.new_hash' (with merged_table_init_iter() also
zero-allocating its subiterator records), any trailing bytes beyond
hash_size in a SHA-1 repository stay zeroed, so comparison may have to
scan 12 bytes of NULs more than needed, but it does not hurt
correctness.

>  		}
>  	}
>  
> -	if (flags & EXPIRE_REFLOGS_UPDATE_REF && last_hash && !is_null_oid(&oid))
> +	if (flags & EXPIRE_REFLOGS_UPDATE_REF && last_hash && !is_null_oid(&oid)) {
>  		oidread(&arg.update_oid, last_hash, ref_store->repo->hash_algo);
> +		if (!oideq(&arg.update_oid, &oid))
> +			has_changes = true;
> +	}

I presume that checking has_changes across deletions, rewritten
'.old_hash' values, and divergent --updateref targets covers all ways
write_reflog_expiry_table() changes state?

Earlier in reftable_be_reflog_expire(), reftable_backend_read_ref()
leaves oid zeroed for symbolic refs and missing refs, so I am guessing
that !is_null_oid(&oid) here is to skip symrefs like HEAD too.

And when a reflog already contains only the zeroed existence marker, the
read loop skips that marker so logs_nr is 0 and has_changes stays false,
avoiding a duplicate placeholder table.

Looking good.
