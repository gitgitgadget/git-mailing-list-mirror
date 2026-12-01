Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138358;
	b=HtYZflprWy4IcASgZJBhKpvrEumUATFaTDqW2CUSVXmWnzybHpR5LtV9+OxqT/O0EZQX
	 aamnqM5cnGEwJq26Rjn5hRLf5a9vjy36McpJlFnxi2LwwN6jNtViJps8CqhMHXqCll1+C
	 1ezrEpJvey/Nvuua6f+WomE33Q/2SwAi4mZqrWw2iUk6vhSVB1jgYXrrSsRlIwpxzlOly
	 ZAvJ08BvvHmqZpAQP2ljMYxMfYiiYX+xbDN24GrVWqYvYyFw6rgxSMdA93B/X/VDm735I
	 ab0NNU6tuhUlXAOntVw5SUNzw9HcUDo/66wuwt/DPngXjuoTGIMfIMAy4+kAiMYNm6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138358;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LAJcRR7deh5jTjeqgIfnw5RUvJUY5NV5R92wl5unRC8=;
	b=qeJab7aWuL0nn7Xjy8FvmVAwrQeZAvQWUNdWPrlDSrnz1ojgHKolXfSu4nHFU+Y7N7JX
	 Rj95JV9N+DDXqf96maVYdSrQ8I1g2TN862vWWKu9caiE0lwc7Afo6ZIIUu4tfSJY/GiaB
	 6OjcsVX3I0cCmX0vyZAXwuarQz6tBJ+g7UCKIuk/py/xPGt1L62VIFoX8iHS2XqP1ZqLB
	 sJv0PjT8vlDa46ra6qs8UNKWfgFh8dhzCcGwQJyj8ucXCiiojZjiAEaN2BdNZvsW2J86g
	 sZgHCQ8G5f9BX1bEdzP83qprfByCeS1gm0FANhvughi69eD7QGQDU6vvZMoE8pnysUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=jtyBleRW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v8sGbyg3;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BF0606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 15:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=jtyBleRW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v8sGbyg3
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DE8057A0546
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 10:19:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 10:19:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796138356;
	 x=1796224756; bh=LAJcRR7deh5jTjeqgIfnw5RUvJUY5NV5R92wl5unRC8=; b=
	jtyBleRWZUZXQqR22f3R6LPvXl6YAjVGu7Qi9WGld7ygXK5rTHXHXcRTWBFWpBFE
	zz7+PihqqpsxuWRNba2jL4i6MdA5kCATXzJqhiARaJsTI/UeyeokbFrJ8gNnxb8f
	JQeGFEjAdypFYQnkVjmCFm/Ilf5X15QrSALklr8W/I3OsEoSzBkhYlrnh4Gkcx8x
	pcnVgFTZyrHhaMGvUpOOW0BcxXxxCkGBECLvKGgw0Xrmy5Vn7apLWXZc4ykkN9AW
	Ab3HxT5RYKtCxi6Aujhns6uf3e6vVLb4msR8c9khqfN/tHKo/+bdl3qa6D5bh1fi
	xioqd2wlspzqbQQjvuiGsA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796138356; x=
	1796224756; bh=LAJcRR7deh5jTjeqgIfnw5RUvJUY5NV5R92wl5unRC8=; b=v
	8sGbyg3sWiw4gWqHaFuXoIRfxXpYsBJuUGsY31/THu+0+Npuox2EqBEmGpuLcuby
	yZA/f78oT2jweFIzBxvli/ojUCnO0WY9wyqLRmvJluPEu0T+NraVXVmSUYppJ37i
	8UHHmaP8OAiQVRGytGWCWm3KLXR+HdJtReitxw3W7vl1QD5SDd6pGuwpW4ir4Ust
	pHGBXzrpXFKaTEuk3yinS4Fno1shMZUD4zH+cR9OfVXcb78giY0iP1a47M8qcBKs
	LmJqV1DYrmKfVuDWjpcedSLpYDCcR1V+hMJxKE2/FKfz8nZsV7zTAyMLiXLS2gQn
	mRCWQKufWa46MT7ThQrnw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796138356; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sUFHOUgzT1opJMUsVnbv8wIFuOzPgjWIekcdCI64gVxVUUD
	9nBVX7WFf3uT6OoRgC1dSkpER/12m1Rvh9tIkl5TxHT3uiO9iOphqX38wzhZBnmZ
	0fAugwOHtBiIitP1P9r7HWfOLv/mZFsHrEIP5MvExURHnuBhguIkFvZfHQC2uZJV
	6b+BCu/e8VWwuaaNr4oiSjYWMAbSz1fwXnkY01g1FwgqwIbKlcKgVkxoWpDsKSx3
	uOhotE8Z4J4OEhL4vnJchx3odBrTkRtB/WJC+P7iBoeis6AlX9uSd4RN6ix0Wfhy
	lsQ23JaZEO/vUtaHF2dMaOoIgiOMd/qoS6w/+iQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mdwrhavCQIND9PGNgXYGzjaOluLK90MSmPZRaiwbl/U=:i15TdvR+UH4UnLPi87LHJJaOcphhvcXKCRbaZBGYuXk=;
X-ME-Sender: <xms:dOUOa6PQkL4ZcqrlTBfmJpJsQBDSxkjGRZfwTVM5NJ_Yv4JOU3g-QQ>
    <xme:dOUOawY_MaG70MU6vcN25xS_hl5P8AvbyfALOLhs0JrKzJ16athK_yK2JkwDiHpwr
    YqTVq92bZ1zFlwr87pZTpg1IaJaY9y9ENzUbNakxxWHvdQ-IIKxE2XQ>
X-ME-Received: <xmr:dOUOa-pBnWJzF1dxrt7tz93sy9e5QxOft54-ueQlwpB8UlY0xB3Q-cd-3HwZ2oYLVgkJIQ>
X-ME-Proxy-Cause: dmFkZTE0b3G6ZNJ828jYDxjId7U3prIWIbHt45sen3Vf5IECuCflSz0/ZTnZlQPr6n0f4z
    AWvRM8bwGusxtfBIiD/ZhF/3ZmeUK4HqbPIUi9ZxmrfbuTZo/+Eu7gPOMiLLRDL8BJ56De
    qtR+HBaIE+zUs/mU/j6LvqGnEdOcnZcTBcqbjGUqxm0oy8BOpnfmX8zBF1okLZnb0YsZjw
    ETFjA8B3dDlXw4FKB299ebesFMrTdUkWdW0JmW4jsLblNMPY5uzzlQzRkEkx8WFkReFK7N
    1NArHxDD15oIj1B/aO9ep0lzuWb9GajUr+g0+52ADJzkiay424oWo3isGTWqgBtj/kLHLX
    6DYMsY0DHe36QZ6Nuc5VmoVIt/jxbFFwtQigtxMRMjN6XyRBF0AHYoxAqK4VhLumxGqNqs
    A1DZ1HZp0NOAGvcBunQWJz4bs831PfUxf9e+akckY8rJv5eGDrOssN8d359X7Emq/1/1zx
    +DHNDnVqW0bpD5OvcKbe7rQB5MRIMXDyn2keke9E5YOlnxQJa1AhfWMqsauSHztE7p8oev
    k55iWNpdSHW3j5k+t/5lacbUDYyZKt0sSyJ61p75RLeclCuCfzyVzzNjc8ysm9w0pHsgsb
    Oug3zGjTjZnJnrzI2NDpbOVcRxNTYvP6Fc3zJaC8/JnnSnCY87YQHh6tf15Q
X-ME-Proxy: <xmx:dOUOa0bQr96Lx4L-Xu_IJiwW3c1wM2gWy4sG4gvTyNklqypRzI_FZw>
    <xmx:dOUOa2QN5OT5MKTAOaCmzrjO7ssyPXikCiQ78ACyS5IwJowK-2qPEQ>
    <xmx:dOUOa74M43PFMS5x9ylS1e1nw7PvKKCsOMTUuJFHzpmVdWQw4fprcQ>
    <xmx:dOUOa7wqGkYK4_BICTjL7Kc9MEtYrTe51x-8lpP-eCjNCA6QIYk4LA>
    <xmx:dOUOa60XLwQj1b0gsZLCCUNJwMkALex8mbzXQdZ-2pdu7xes6z6lvbW4>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 10:19:15 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 0a3d3cba (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 15:19:14 +0000 (UTC)
Date: Tue, 1 Dec 2026 16:19:11 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH] refs/debug: free the wrapped ref iterator
Message-ID: <aw7lb299-Z2Hb_uY@pks.im>
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>

On Thu, Nov 26, 2026 at 03:37:43AM +0000, Onur Gündüz via GitGitGadget wrote:
> diff --git a/refs/debug.c b/refs/debug.c
> index 639db0f26e..96bf9d55d3 100644
> --- a/refs/debug.c
> +++ b/refs/debug.c
> @@ -200,7 +200,7 @@ static void debug_ref_iterator_release(struct ref_iterator *ref_iterator)
>  {
>  	struct debug_ref_iterator *diter =
>  		(struct debug_ref_iterator *)ref_iterator;
> -	diter->iter->vtable->release(diter->iter);
> +	ref_iterator_free(diter->iter);
>  	trace_printf_key(&trace_refs, "iterator_abort\n");
>  }

Do we maybe want to also NULL `diter->iter` to not leave the pointer
dangling? In theory that shouldn't ever be a problem as we'd free the
debug ref iterator, anyway. But it might make sense to do it regardless.

> diff --git a/t/t1405-main-ref-store.sh b/t/t1405-main-ref-store.sh
> index 6d8f401a2a..e414b61c10 100755
> --- a/t/t1405-main-ref-store.sh
> +++ b/t/t1405-main-ref-store.sh
> @@ -55,6 +55,12 @@ test_expect_success 'for_each_ref() is sorted' '
>  	test_cmp expected actual
>  '
>  
> +test_expect_success 'for_each_ref() with tracing' '
> +	$RUN for-each-ref refs/heads/ >expected &&
> +	GIT_TRACE_REFS=1 $RUN for-each-ref refs/heads/ >actual &&
> +	test_cmp expected actual
> +'

This would of course succeed without the patch without leak sanitizer,
but our CI also runs with leak sanitizer. So this test is good enough.

Do we maybe want to verify that `GIT_TRACE_REFS` does anything by also
redirecting stderr and then doing something like `test_grep
iterator_advance`?

Thanks!

Patrick
