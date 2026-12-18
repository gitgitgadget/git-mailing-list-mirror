Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582442;
	b=RPQeY2hoUY9qR7KbAhVB/GpejAZ+0EnmgtS2BxUxtMi6K/vCx3CSXiTZ9qJazpDRxkTL
	 PUXwHNmkmSSzRupot/uHu9y9t9SslvHWoEEA4uuwt1usiZWiWiRQPlx0ApLTKSAl/KenN
	 BTa78IU5gQxtm9+5G/TXOCgyhn8gSej8Nef6USZkfYIir7SUfBdPD68FtztmKjZ/5Ol7D
	 Uigwk38B9hehEcVbs7TJnb7W+4bwwHypGzowN2k4ipxDHgTlemw5z8IylMnJBY8q2yzUL
	 UpIA/86wFQpwhbzgVfyADAf3N9iR8e4EqTvTpmtvdhubGpU9x6nB2ktFMXR5h/SnXaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582442;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t80OgeSe7tfDT4ZuSK1IVWfpNzWtsRhGIZHSeZhnCEk=;
	b=KtTW3MNp01AjBajRD0qAiot8E0DdolSO3e+9dKQaAElIzBwsZiBIXWsuWpeaf1BhpFsh
	 C/OnyJFPqXAXtLlIgdSbfxK6KQjLDQ2v/9vD6Hu/sXM41hbb1Yo77/PKX6U8MDKAkT9Tt
	 fAW4yQyX8m4e1pjaqBbjAIyDZgsYT/TUtufT3VvCZ3rsH+lYL2X8PZ4f1dawmWKPXBD/p
	 kD3CyN5ohojrKdxsGpSmyK97Ni8O1RvGLxz1o+FEOUX1gRxU/FGhYwJa8n5ckfaZm7q3+
	 bFlSkUxvwswYvU31w+D09mwgmlfDAvTG54ylak+UCcvqdHi7TMY6FFX4OOA/qxGO2GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fF2mx4qS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XGZtYitZ;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C71A606A32F
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C71A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=fF2mx4qS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XGZtYitZ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 3A3C3EC023C
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:27:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 03:27:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797582441; x=1797668841; bh=t80OgeSe7t
	fDT4ZuSK1IVWfpNzWtsRhGIZHSeZhnCEk=; b=fF2mx4qSBFCwf+d5PxEB/dR3jc
	mBxqOpdQxSnQs3edC5dQrm54YduOnNuxP/thDFyvLdySopMcZhXkU2MiK0h398KQ
	qm2n/whTNeh35clqMgLq0ZiUfi0o3duGjFdjq2rYTt5S3nLxSlCoT40drGW3fH/T
	HIX8FIwlvNewiR/e12nFbpxUH2GNOxgz4umPSiULZeTAk01I2ZAv3D+pyhM/Yzmo
	M7pGWgT2T6LqPFeNgohveUp74UPL325vi+yYlxZpMOcSN4YQTZFQSvadzQlwyqVC
	DmBOA2186o+WxihNk1JYmmV8Cq2kTKsGDzihNe9BAHp60CHn+1nbTSGyGi3A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797582441; x=1797668841; bh=t80OgeSe7tfDT4ZuSK1IVWfpNzWtsRhGIZH
	SeZhnCEk=; b=XGZtYitZYjU69VtBFSeDnu8o5T0Zx+/I4/pD2OQBhTcPW/6d/AJ
	VdVedEtsliQC4I4lr17U96z4QkR4F4N96g6yk/J8SzWDR32vuZhkLSnqO3eOIC3n
	FOKBSKgPZsCSAqATF4ph099YkGgTrp+/Az3O4tKnQbRb8IvaWSXa+usuTBfy/wRi
	c+jta/Yaz5MHta0oX1q/z2oI/4fLcCtqjP1uzFjis5HImu4QJQ+a43j1sprOkEcu
	YailE3zHH+4JlY3imuI42Be4M+bO8GM3V4Bgu91GPJszky7vtDY+lm6rgz9UJc1j
	DfZTmC4v3nBqrrDp2XEOnwimtpKOOS+UHbw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582441; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Gk7GM5uXI6zV30AmVKjahMsHUQxFdIW1FF2a3NcTffqASXg
	oOFKf/+fNuRVRo9MwjFrerAsqrny5B5omOu+FZPG/MMPH5zR+CksvB686/BLUjjk
	vleseLgB3jc6RuutmtO21CmqsiWoLA1qaF+ccDl62wiGjvvT9gqYu2r5oFW5gUyW
	6G8ezobgd+qROXFEk56Qyl4Cq/GtSFbKRFBoYIbqIpWATHw37VExDg5wBE49izoR
	w2v59U3MrtFYIY3hRsk3tWL+bkAjSrf8Uo9gWvp2+ZgLSI1st5Zn3CK0wEq0Na8D
	uLGhVChTSZzuXF8cUvS5CDN3HcJZJekoLNYozzg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:c0p8humahLgy3pTz0q33c8uHNyh8Tlc4fdbSDihvtnA=:Om4ai5OMwDrEI9Kqpqy8hMcS8VQMpsVNksU+DNAUVrg=;
X-ME-Sender: <xms:ae4ka_NBoV3BKRmeeG5b0btRHSxdcFTo6hAOru_2QMsVt-FrI_I8nw>
    <xme:ae4ka9qnXjwfgt_fmFbSG_ffafnMfrYEOHQ2dvUZ5bFmcp2DupyaWjK35ZLB3qikA
    pKBz6eKBoEjUWeVppW_vV3yV95Nf0as8gtqv6HifrKmG4WhF7M-7RU>
X-ME-Received: <xmr:ae4ka4Gu1tBxtP1lZ9izfkeUjvL3RrwdpBUGUHGYBnNXgCX7lavSdXXaXK8B5Guel91Y8g>
X-ME-Proxy-Cause: dmFkZTEGUkbSZIMiABvf9ba34oQHWnWd8JJ8TdHMpJDN/Nbn/4ptM+V/I7eBwKQdLoK5ye
    Nen1RqrRtnEhhXuFLqYSATvI44R8Th4XmdFUfsLO/A0wU96naXp1Z+ahKEAe58kakJ3lr6
    WdTRjbr/gH5ATFOBehbUkwOoHPEd48dFkNkkl7YNYkZ062cpNiCJx6casBpdw6mekJlT+S
    3uf3IBTHUuQHDgD5CANLV8n17iSIMN6DNx2pb8TDObljHjr5q3ayIC54AjtSX1GqMcF8pY
    x18k66vnfeefPFewlA056hl1z1anSsqS2EVnx9ggnKKmGbNYOgF7i+twLdqPxTs47QdvVI
    mq663ATLjPEpFVPnmPRbZ2JTyqYZnP20o1RjiD/c9iIWrSBnu49NcLO3V+syOfb6iRZbsB
    2uLL8XJyXJbtE05pVWuYEjfoWQnhXt+UWGNiceQl9ONv1iQ9AfGr6z44fN2JBfLds9vvzj
    CfPJuHOikGm9npUQ7kSMufh066uzn8dBGi+WvU4YaMmyrEQAjWLQZkDKjyLszm1D9K90Te
    MKyjqUUTDG4ftxZ4SdWmXlyW6vQjgMW/EJZILv8qguK4U1JWoyzyrucYRlyvfpSlH5kvKr
    tZ+BoQ94Dw7qOva8DcOlqqd+nOveFlJDiDVVXnKC+Z+2dgPOS3s8A+DER59g
X-ME-Proxy: <xmx:ae4ka6qiCW0ONDGilX0KJ9VGo4iDDNkmSAVDxx152Vomm-KmGYK1qw>
    <xmx:ae4ka5bNbNxcEFbXecrkHtG9dyeynjcrp4qIPjWZd2SjSOKXJB_Q3A>
    <xmx:ae4ka7VrgMT-cVjPk4rVq7Wzr-GGWUW_kuZDYODpD8DeIuPr06OJ_g>
    <xmx:ae4ka6_wVlrqZa-sEkT_COWI0-xFpToczQYwbCP5pgCP9hrBKit_FA>
    <xmx:ae4kaz_GUY45WwS27fGh7ZYig4LTvdfGVltE6cXQ3AgiIw6kpuPz6ia2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:27:19 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 893d6d89 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:27:17 +0000 (UTC)
Date: Fri, 18 Dec 2026 09:27:12 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Orgad Shaneh <orgads@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>, Karthik Nayak <karthik.188@gmail.com>,
	=?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v5 2/2] fetch: document that --prune-tags needs --force
 to update tags
Message-ID: <ayTuYKp0upwa_Klf@pks.im>
References: <cover.1797497491.git.orgads@gmail.com>
 <cover.1797522525.git.orgads@gmail.com>
 <fe82cf84af6cb9e162b578ce30730d86a190faf7.1797522525.git.orgads@gmail.com>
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
In-Reply-To: <fe82cf84af6cb9e162b578ce30730d86a190faf7.1797522525.git.orgads@gmail.com>

On Thu, Dec 17, 2026 at 03:49:05PM +0000, Orgad Shaneh wrote:
> diff --git a/Documentation/config/fetch.adoc b/Documentation/config/fetch.adoc
> index 00435e9a16..c939e08251 100644
> --- a/Documentation/config/fetch.adoc
> +++ b/Documentation/config/fetch.adoc
> @@ -48,7 +48,8 @@
>  	if not set already. This allows for setting both this option
>  	and `fetch.prune` to maintain a 1=1 mapping to upstream
>  	refs. See also `remote.<name>.pruneTags` and the PRUNING
> -	section of linkgit:git-fetch[1].
> +	section of linkgit:git-fetch[1]. Tags that changed on the
> +	remote are not updated unless `--force` is given.

Yeah, this reads better now.

> diff --git a/t/t5516-fetch-push.sh b/t/t5516-fetch-push.sh
> index 0c65d24e4c..26fba72a7c 100755
> --- a/t/t5516-fetch-push.sh
> +++ b/t/t5516-fetch-push.sh
> @@ -1191,6 +1191,29 @@ test_force_fetch_tag () {
>  			child1_tag_matches_testrepo
>  		)
>  	"
> +
> +	test_expect_success "fetch --prune-tags needs --force to clobber an existing $tag_type_description" "
> +		mk_test testrepo heads/main &&
> +		mk_child testrepo child1 &&
> +		(
> +			cd testrepo &&
> +			git tag testTag &&
> +			git tag oldTag &&
> +			git -C ../child1 fetch origin tag testTag tag oldTag &&
> +			>file1 &&
> +			git add file1 &&
> +			git commit -m 'file1' &&
> +			git tag $tag_args testTag &&
> +			git tag -d oldTag &&
> +			test_must_fail git -C ../child1 fetch --prune --prune-tags origin &&
> +			git rev-parse HEAD^ >expect &&
> +			git -C ../child1 rev-parse testTag >actual &&
> +			test_cmp expect actual &&
> +			git -C ../child1 fetch --force --prune --prune-tags origin &&
> +			child1_tag_matches_testrepo &&
> +			test_must_fail git -C ../child1 rev-parse --verify refs/tags/oldTag
> +		)
> +	"
>  }

Okay, here we now also verify that the old tag gets deleted. I assume
that it would have already been deleted after the first fetch though,
right? So we don't really exercise whether we both force-update and
prune tags in the same go.

I think we're getting into diminishing returns though, I guess this is
good enough already. So I'm okay with the series as-is already.

Thanks!

Patrick
