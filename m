Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247275;
	b=4QGi81QtAdHsL+dn87F8Wo1NdG/qtqpFDJHrtVhWgrplfEmX+UFjhcnP0y0N1udIif8E
	 4WfUxvE4NAAPVKwz4K53ThbX/Iif9Eg8CnqibzvUQunvTFYpcQ4h3Ijyp2dYAYnNOSzNh
	 zRCy1mFx2KVVfCp2vSPL7FiAaMEFqSYd+bHD4iEWs2+j82PHCdjjfU9iQmayDKaCVQKIe
	 fpontIPQT3B3ZaFgxeJNPuJ3bPDBNjnuj/tkWdorH9W8oXn3CyS+iC44N1SjStAVz3WHE
	 eDsLjG2YbH8ZR5QDgKeNRPQaAOlzMu0k1LA8JU2zbyiqmp7LTbrJhNX0cL6meXoUcEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247275;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=PKJWLgG3VqzC/jouzamL33ZLJVX+yfjaqVQrTBKy8QY=;
	b=XoYGVoDD/OAIokkcaHU/X/COCd/xemWXUNdZkn8u24guHiw1zWTV+wnEQMwnB7ky09eL
	 CVvKHW6Jc9cLrt9A9iMEjodKFgDP23fcT0qx+bo8pYRLkMwDR0KQYM77ioP6JnuvhpU+Z
	 oCtzFWie9y3KtXxE5mttoMrlfHU174nBafBrwMCplwOVaK9/tpg5m85Od+1skuS3ZJTQe
	 OHmjwGfZJrG9GFlaxDzUQkMLhw4zHxWXipkSbFemXuOC7RGlNEXnfAsEs/vKRcaewbNjl
	 oD2f+ewWmlk7Ontpzy9xuf6f37OkLAbVN2LrfMwC1HJj1go8uedzFyaeq+rVWjAIzdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=ORiwieYA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=IW+jXDiq;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A904F606A32C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 21:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A904F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=ORiwieYA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=IW+jXDiq
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 13E0C1D0006D
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:34:34 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Wed, 02 Dec 2026 16:34:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796247273; x=1796333673; bh=PKJWLgG3Vq
	zC/jouzamL33ZLJVX+yfjaqVQrTBKy8QY=; b=ORiwieYABRzKAQz0b8S5eCvxlq
	JqKX3PQ62ng27bdzU45DIKsdDf0zfHq9C38M6VAPxTlLZoUJ65bmTW02/XKydNf5
	z6le5j2AEkrB94BfocdvMaxP6N1iE4vmzAhG2zbeQOPT6EtdT1F2XGFqGeHfh/fW
	pT39g1Voanz6MytkWsP9NQ48vv5AyCVwkC+0LP05moVg83RRMlko729YPdgY6bMt
	ZdOJ6Z9ear/5VdobQt19ohkgRHNfzzt1vieqLnmA3fzLQ+Tu2Hg11GOh3A5DVKf8
	Ybkff4ZywLnDP4udCa6O8FdnJCFRYiko9Pg5MXwSxTK7Uodxidaq2Y7+bG0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796247273; x=1796333673; bh=PKJWLgG3VqzC/jouzamL33ZLJVX+yfjaqVQ
	rTBKy8QY=; b=IW+jXDiqU1RgTYuKjAU4Ncrys+kumPtXeGH76s2hFSttyHTWqAl
	O0T5XLJ80TcWAp4cdAhlAYFd9ejsueFwud00WZw6EsE61CYM4Ta7ssXu0YdS4uuD
	5lt65HrqjT7MYAL8BN2iJJTof/0IC+cXQz5+20HKA5d+Ard5dXEnA+3y9vnU7+jF
	ZjbjhWXDdYUGKcl8TXik60xk7CjlhlSOhKOi57W/hLSx8YOhjhPwRFA5cYH7rwUn
	5eBhkzsEmXmvf8TKkNjEk+SkZruUIZHZMeYq49onx4E9NVISrbELtGn+gJVtzaXq
	eNdM2zuoRGTBgXeLRawsyp7NAh5C7Kl9gdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796247273; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:XEZ4MxTXSlZjMA6VUMiyqmqwOB2YCK+8a0SLNQg5GZWY6eo
	RhFp/67AAxWQchNOggZJhewldosW6zxHyRRX9uRjn2sr3Qyishux21SMKIc2bzOP
	QY8vIk8m7DmV0n4z3Ky/rJX6DvnnBp03PpumLZzo/RadxQ878Of6qeUDpo0fF9Kr
	mjeFdrmlkPoFALBP0tV7q7225ItODVWyFEt6s8U2j3x3vLs3NpFXKwIP44Vb8u8b
	i2pmwPHhYhVoen75AjmLBU9eNpZgaAKk5xStzQTW8+zdcK3rSV0fxywaNkTSVW0i
	XYywu4Oqzzrzo2Fu55fA2447m6Gu9PJuHUcndfg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:h+gqG6T28AvHmOuD9GBLx9Lu+pPp0PtzfiY6tSCPrOw=:OliYCin6ApJO2dQ//MTOXg1qxm2Z3KcJ1QtqhIwPzTs=;
X-ME-Sender: <xms:6Y4Qa0wUom0H6JZI6wGFrKIA3yHAHFaClLeSEF5KlXrhGwVymNB2QA>
    <xme:6Y4Qa_LSewUCUF06IXtOwBCMh0yTsDpizrdZZszQrTx7WaYA3kmWMFqcL1w5TAKOs
    Hwcetf1IfSCxtmTprXNGzqkoC6wnDc1Df33kZWac_VCJSGLW4e2BGU>
X-ME-Received: <xmr:6Y4Qa-rPaIseyRf3vjp3msp5i8e1lh7pYqV_ExnT-NMXlBt5HsqvzCAzH37uCsBUebUucRkecI93ejxorZTge21BlaouthdYxg>
X-ME-Proxy-Cause: dmFkZTExBh1nNV/UxiBHyUkTpjCB2n7GAUXTErVvNvQUT6ME8iVhSF+Kemanb0c8vAcQ87
    CQMVGNtTOYnv79aMY3HVNS+MwXOVlJH+KuKgZDIOrL9JpWWS9OJkmLNR6yFNmuPgUTe8Qu
    Vd6MpiPW1piuureSvpdjW//7OCbnWHcco/qpHAfzwAX56cQEUl/ZGeXnYlB/jb1lsLY/PC
    EWdz6RJII75lXXqrBfZjrlW+4glPniTMwT5G13ruldKaoRK/C+Q5u1artl8gPypELmJRvn
    pwTZb2FOr5mZynQuynAIWmFFkuEmA5AyK+LHGu0scpNf17B8MjV/iCmMM55dsL2atC5iKt
    XZIS7HUscdpe0dd+B/5+cbsaAzyehlLsB3A0n8I2oBPrRzGRRA50BTNoS/pFe5FcbZDcmA
    bar46HcR2LMtqrPaxzQR4x3fXg/FawRMGWLx22LwkFcL4/vNi8cRRbdcUixAcATzTlJUQc
    P0QcfS2XeASAerZ0SoqSZCYwv/F8lTkM1asoAvi1NQdI94k72v0OPLfVwhNwpFWlX8Y63s
    LzLVnc0L4whVVZppveydOg4jl850uRoxhdUJGoKuLU+b9Nk9IvvgtjWZYQz/Z0hP0XqJN+
    l/+mw8u+yetofEn0DdU3GLoXz5dvsWsDcvKyWMwRNjj5BTDh8HnEILjqfLKg
X-ME-Proxy: <xmx:6Y4Qa-LsxaMwS6o6r5eMo5Clf-EDvQTpWeKbeKGnI7YEWBxJ3upuzQ>
    <xmx:6Y4QazSlhh-MzRGWx3W1lblsoW7btNKo-iGBi8gqEZAy0JmR11YArw>
    <xmx:6Y4Qa9torcx_AdnXxORyq__V_13WxLRzlpgBPKxpvqrHEfSNMLJoFA>
    <xmx:6Y4Qa0avJ9zMTxLBrq_X6PJFeUS4SrQP1_n1S7ipcSCgH3GRFu1uOg>
    <xmx:6Y4Qa5Z9lhrCi6U5J4O0BevOcIXhV16IFd99zyTTIm1Ji-z42WUPgL4m>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 16:34:32 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Daniel Zoghalchali <daniel@latchkey.dev>,  "Mark
 C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: Re: [PATCH v2] pack-objects: handle missing objects when excluding
 promisor objects
In-Reply-To: <20261202-b4-pks-pack-objects-repack-links-with-missing-objects-v2-1-23ad4a9a783e@pks.im>
	(Patrick Steinhardt's message of "Wed, 02 Dec 2026 09:48:05 +0100")
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
	<20261202-b4-pks-pack-objects-repack-links-with-missing-objects-v2-1-23ad4a9a783e@pks.im>
Date: Thu, 03 Dec 2026 06:34:31 +0900
Message-ID: <xmqqtskvz7rs.fsf@gitster.g>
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

> diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
> index ca3a891dfbc..61f2d8a067c 100644
> --- a/builtin/pack-objects.c
> +++ b/builtin/pack-objects.c
> @@ -5084,8 +5084,10 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
>  		.source_infop = &source_info,
>  	};
>  
> -	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info, 0))
> -		BUG("should_include_obj should only be called on existing objects");
> +	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
> +					  OBJECT_INFO_SKIP_FETCH_OBJECT))
> +		/* Missing; assume it is a promisor object */
> +		return 0;

This "Missing - assume it is a promisor object" somehow felt familiar
in that I recall making a comment on it, and I think it applies equally
here, but I do not see it in the list archive on this thread.

    Screatches head, goes looking ...

Ah, I found it.

  https://lore.kernel.org/git/xmqqzeuwwmt1.fsf@gitster.g/

Are these duplicated efforts by any chance?  Can we squash them into a
single series, taking the best from both?

Thanks.  I won't be reading any more until next week (still in
vacation).
