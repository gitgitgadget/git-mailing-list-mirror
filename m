Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795137;
	b=EJeSEQQaRVwKD0Pg+W/aXAQ60M/6bK4Ad87bqQVrfIF43grY6aNdVrVJXDvjsJ3x3cpd
	 SKHRoWXlYh8bj9JmLZISjbm9q1lOaTRGdKPPqvgpL31ioYX31xXnyaRFm0x5gRzM2ikFb
	 8t5Tqy6Anm5qXNYDKQR6vJ19kYu9BMa3caP0eiUpVkgW9QEzMKlzFc+ckBqBuUD20YjQL
	 81yDSH74I0USWvar5ICC0qZvFKqzF/D5WTmktJ+hGivagd1fBNczTU/HeuypJOOTFGkRH
	 gHvwTHLiixyKe1oLLihVvOp69dXpKbrVD7+LFT3UiY7nyqt3xMl/pL0cPUNbZ6dGsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795137;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=QlUR9wTgMdC8uWjYT50/6I1wLg7DK8IPvuCOwzatPBM=;
	b=AsxD6ok41JNVnN6bG7EoiuRAwPSrE04h+7WP9RHxsA5lSmz8597IVQOyjo8rRnHHXqak
	 YDrXJvvrWnWO2n6VCv1n1h2KtSZEIkwBMRMW/BQY01nTYhdLaTRTTeopMZQgvcnrjRLV+
	 MDnOjmQLGTBI4hbaorCEXAbBgtzmNElIB7Ye27BJIQYZ794bjZpgO4WKKg2UXvxbEtcQM
	 KzmHWDQd17NQ+0EbDeg3vKxR/2J7OxGIQ/BuoNHgOakyG0J4zfG+4EfaZpLv5BxFQL31k
	 NS0UYOm0XZWzpAsQNFyhusIj3BQz6bS+GewE7iRGZeeHCBttVbopcynNkoT1JoVbngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ZrhZ1I1J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i1jiUbwj;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DB8606A320
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 05:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DB8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ZrhZ1I1J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i1jiUbwj
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 653F1EC01A4
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 00:45:36 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Wed, 09 Dec 2026 00:45:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796795136; x=1796881536; bh=QlUR9wTgMd
	C8uWjYT50/6I1wLg7DK8IPvuCOwzatPBM=; b=ZrhZ1I1J6TfBFpeER3Vj7r64o9
	8WaFD+2gApavNklVlUmqhMeOBJY2t6Yr69LM2UHmpmjC2MiLU5OF/mnAGIGyP4TF
	55aBlzM77H1sS4C1rgLK1j/ymuSPyCFLSLs0Nf7KMRWTg/PNutykgVRODfBBqeyx
	YSsJYeBZJzUIH8Dq4WxJImdytKzol2iG5z+W0Y38N9dE6dL0UYY3TAc+Ofh7iYca
	QvRzobnwemhU3LZfFbiTU9SwbY6bZ62lameKqdYborqYrCG8widYFeN4RzAqlBrO
	2fk/2m3jAQ24phv4MlS2KlPHq0Q+DTTl/q8fOQeHg0+3aJmTQEqi/J1K1OAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796795136; x=1796881536; bh=QlUR9wTgMdC8uWjYT50/6I1wLg7DK8IPvuC
	OwzatPBM=; b=i1jiUbwjWVRR90rBbJ9iz66xoDY3yCashqfa0m0dqX7UM9DAw7l
	fnWbCpm9b/tZNtffdv+ov4Rw7lT5MSsEMaBJqZjuWij0n16iN3Y4V8ctmA1ohOD3
	bONHDDTmJFXzfP1yh/AyUfZdLwY3wKAdE+ZKjAI3BCEedIri62HlPQb+f9akbwHO
	wFxLaoSIAWxFMS4BPtsxN5AQymRluVWDnZjeZz6DeqjTatphgAOCvxODckeKAWSW
	7+eI/FPMtaVoX6izoBhZUVmgmGAT05JH1IdnpCCRUWl62KoooYL7Lbib553B8o3z
	gvNkCA7wQGGC6/An7htiG+n3WGZVnGZARJg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796795136; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:iPDpkazG8O9J/ZvkeYdUQ3W6zanhHSbcppwbNT1ywe4bq5K
	VkTCKNrwheuMzBk9CHAFO9fR/wYwHc3txNplndSwsxCpH4lZS8zq7pmgYQoAw+oR
	rg5FVG+W2wJkBiNnmhe/lm+zBGyj2gjtokmnldJR/wzh3dZsAAMBSh+EOqMzoRyO
	0qdo0snY9Yy5HESbless3+A+b4BR2r+dW3Yf5q955vPqTNxBhdrvZNHIUFXZMpIZ
	owWwD5xu0VWnkGRxzxG/+fv4SxKhikbUS6Z76E2RyaZ52ba13lgNdHeiJ7pJHWWM
	qXn427s8k9CFqKMMNoElmYaEklYl3AmbRPQFHGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/rwKNSFLkYVoEhD+7Ph2R3DI9rbAU+eo2eAl0asb6P0=:A4ecmR9PmqQP7BNEZUgXxnXfisrKhadEyDsjFFSRn/Y=;
X-ME-Sender: <xms:AOsYa8rEEsM3pedhKbt-a7u5EgTAn5loSkczaM3tnHD8sNnJUB4RjA>
    <xme:AOsYa6E91TN1xkyCQSoNOSVna3GyprRA_VKV5PCucMTZ5EwoUCIcbFlOPFSlu13Sn
    1CyNtuPV0roA5iS5gpHcrusUuJ_NSaLHC4eKA_24B8RXW0sA6PVja0>
X-ME-Received: <xmr:AOsYa-nrE0qUf4pY_sCuckR1Tsg5dFxLjwnC3mBRyIHNgLHva10A1Cq5dbhLy1VIsyvTUc_EPckUfO8Ng3sraVz6QUIPm4jN_TrM>
X-ME-Proxy-Cause: dmFkZTFyIhh0IUe/384luNz3HBfq4v+pK6JOhqaIG8EjQdqoQkidcLx/SeCJnWycugg3Bq
    Ysg0aEjJATJepVzyzzR5USBW1SJ0DuVT0sipQYDtMWR8NISYuxMW1UK883VfD9onEDifHN
    ILlvGQkOrGVpsN/msO6LFPYqs230s+uMQ06K8R26KdKC5uRwmOES+P/7w2ljbpvYPu70dt
    oISRjIe4CctEaLRNCc65ukToZ7PK97hPKK271G/KZgiM0cBcDmR4H4g4H3KvsOnt25Ijwl
    w1ViP2C7jJ5JBXww+AO4Gh2CaegkcIFu99EcdW4ZmjZ3IfPhMLm6nBWHyNSRkGGY4adoEr
    bxZaxnksvg5zrs0JFpjNUzNA/jH377LKujZG3I440Y8SXJXyG1zOgAcmnfggBm8hXaTrFX
    TTBoUfFyCLj0Da5xgXgt2ddMAY/yoIhUjda0WbeQfYMTMg+Vx3z67b31Uw+rTt2o7BFha/
    Nk3mTyHBGHAQxDEiAVrS7qZkXaVynXvG/Ft7wFvcbOMn7Mi6n0/R1JDSlBBDpuahCEvIC5
    62QH/dsvGv+42kgQ/VbFjxqsGzX8qSfvVHJPU4aqBPHC5UKYCoBujjgd4rmbX7gSuqWNeb
    chUXmPeTnVaTMTiYsmCuP/r9sG0olQGIs1BbJeT3bnFiqr2f4aE/eYWIVQfw
X-ME-Proxy: <xmx:AOsYa9lLBeLiz3cWOZ9e5o0NnTWKW6fLcUKirp7xD0XcHf0dbYcHYQ>
    <xmx:AOsYa_u804JZp4J49WN62OraGyXLvf2m4BG6LjOKS2JAHDJ0sKzPgw>
    <xmx:AOsYawl65tviZEL96Z6pc2-H_h9mYovtGCTUJlcRWZ4SB_BWNw8kFg>
    <xmx:AOsYa6sV5W6axynYkQqL1J0cw0T99FCuOkeFAb4G8jcMMl13zqo7VA>
    <xmx:AOsYayHbmslc0Qms2QU9F2qZDU0QMMaRdUJ8Ol1l2gmp6uHgL63Rk0W0>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 00:45:35 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2] ls-files: clarify what --error-unmatch matches
In-Reply-To: <CAFsHQ-a=jtgm3pftctNvMgw3Kv_CrsbcSVV8wZd1qhvOZaysEw@mail.gmail.com>
	(Christian Sagstetter's message of "Mon, 7 Dec 2026 23:33:13 -0800")
References: <CAFsHQ-a=jtgm3pftctNvMgw3Kv_CrsbcSVV8wZd1qhvOZaysEw@mail.gmail.com>
Date: Wed, 09 Dec 2026 14:45:34 +0900
Message-ID: <xmqqwlpjt3b5.fsf@gitster.g>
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

Christian Sagstetter <christian.sagstetter@gmail.com> writes:

> The manual and short help describe --error-unmatch as a check for
> index membership. With --others, an untracked file satisfies the
> check. With --modified, a tracked file with no unstaged changes
> causes the command to exit with status 1.
>
> Describe the check in terms of the paths selected by the other
> options. Both cases are covered by t3005 and t3010.
>
> Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
> ---
> Changes since v1:
> - Use <file> in the short help, as Junio suggested, to match the
>   usage string and manual.

Thanks.  This iteration looks good.  Will queue and mark it for 'next'.

>
> v1: https://lore.kernel.org/git/CAFsHQ-bMu=9X=j7m3rDm6y6Ax4hxN4vYV2eUoh1F9Lx5HebpVA@mail.gmail.com/
>
>  Documentation/git-ls-files.adoc | 5 +++--
>  builtin/ls-files.c              | 2 +-
>  2 files changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/git-ls-files.adoc b/Documentation/git-ls-files.adoc
> index 14ebad8b71..87b3b7f5e3 100644
> --- a/Documentation/git-ls-files.adoc
> +++ b/Documentation/git-ls-files.adoc
> @@ -129,8 +129,9 @@ OPTIONS
>  	in each directory, and the user's global exclusion file.
>
>  --error-unmatch::
> -	If any <file> does not appear in the index, treat this as an
> -	error (return 1).
> +	If any <file> argument matches no path selected by the other
> +	options, report an error and exit with status 1. For example,
> +	`--others` checks for matches among untracked files.
>
>  --with-tree=<tree-ish>::
>  	When using --error-unmatch to expand the user supplied
> diff --git a/builtin/ls-files.c b/builtin/ls-files.c
> index b044520f9e..1ef77b59d1 100644
> --- a/builtin/ls-files.c
> +++ b/builtin/ls-files.c
> @@ -651,7 +651,7 @@ int cmd_ls_files(int argc,
>  		OPT_BOOL(0, "recurse-submodules", &recurse_submodules,
>  			N_("recurse through submodules")),
>  		OPT_BOOL(0, "error-unmatch", &error_unmatch,
> -			N_("if any <file> is not in the index, treat this as an error")),
> +			N_("report an error if any <file> matches no selected path")),
>  		OPT_STRING(0, "with-tree", &with_tree, N_("tree-ish"),
>  			N_("pretend that paths removed since <tree-ish> are still present")),
>  		OPT__ABBREV(&abbrev),
>
> base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
