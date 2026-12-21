Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832168;
	b=tXfjrdB1iDG/6e8I5dQDICKODbtRDK+7siAYbZOxCFQg/q57qjQmbESTXH+AsSYQNVPe
	 AFKwWxHcg0jGiL7YpsXosSnLkfMUWKU0+A+sAhDjlBzzRCGsU5FEyanaMDDmPWtpS5ISs
	 6YwDSDix5bsVd6waOM7qdyHW6N0EotpFZqs7Z1qCdWlq2AwqiE6osZyLpcGdOGAoKe/Rq
	 MJF6bQI5IHpaBd89LwsV3qUctLIz5ZZd+u39GbOAXwXd2/1rZ/Z5KtY2KTQbLWrHDFxxF
	 EWqLor7NNngyovV1MXdWRPTKhoAiyZU+QMiqqHslj7paI6KBrmTh3bB9F/qhF4/36Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832168;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=QeYVaUb7niXkjWTnr0cQmjBrBcQV/ShLekQvIwCnghE=;
	b=Oy/5BOSPcHgAIgr1BDS08Ta66M2wHGObXimcYKQlYrZD2V7/wWM1JM+TOZIbQah2QAY2
	 Ayx4U9WGTRgdecT5NU964JfqheTxbPF4vWw6EQB8G+t2XfWMwawfoMYsNFIu4CMDzWgWi
	 9pE3wzFXoAWGI/mNdvWbiWJcrlZvYzv3MMDSxETBpjXcTW4oEqDD+QedaLICJJhPva8tI
	 6KhBDntudxFAS4GDMjkFHgPj/FEgAfGv39eFKVO2+IqYG+H0qB95FvdlvDV+zPRHCfcDx
	 pFNJkGYIcWi5Ux7KPvxd3WoQXB7AEPCd9T6xgdKxju7SGQxJHExQ5M6wpE3i6tMJgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MeU5Dz57;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=amsQoF5n;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A6A606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 05:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MeU5Dz57;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=amsQoF5n
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8F06F7A0115
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 00:49:26 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 00:49:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797832166; x=1797918566; bh=QeYVaUb7ni
	XkjWTnr0cQmjBrBcQV/ShLekQvIwCnghE=; b=MeU5Dz57mxaXNxZ2k/8rkou8ow
	5wgP1WCF/UKhy8L0WbM+q+LwgYSOAgFiwinrRvETfDvGpeXeZotQmmIa+ZPZBCmP
	vuGUnvGCBK1tAG2umY6RKRCMk1W7q/NlNV44B4h+w8/kQVZ/GjZpEx+o1g7VzCp2
	QW3arcgfOo1dT4m7C9JJxfPrChYKiJniBgMcGGTIMvpO6zlAptZtLkF0aUS8+HVK
	/NAscBh+ENpmjFR6vX7oB2rZJhjn4U21WCUY6ah/lTIELOnVVOxNaM+DdWqh8tBj
	iBtY/6qhKNuGnaT4dgh1K2eFWelV+0U5XuKHkjIaVkyjHlM96I8j+8VFenvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797832166; x=1797918566; bh=QeYVaUb7niXkjWTnr0cQmjBrBcQV/ShLekQ
	vIwCnghE=; b=amsQoF5nw3QaixkaQDskKxLk6MMwJPiYmIHFJNENPoOaP0xtq0B
	sdqpZH/GShdT1XHde7J+swzVmE6HZGkV5DJdZvXKtMZUJ3eYzot3t2Y29uCOfgMu
	PduUtkyeTzukWgO9ikBJ9h2aG8g8+viNHII9+sF+5lcYxfuK/DdFvTwZMQW8nbva
	oR5TKm2vyXsLOk4IF2AzqP1Nc2rcGUMs9ONh1vyxrCoQEJ/pnA0I+HFGXN8ZRPnT
	7OBTPWBcM5fmfssiJzW79SOniF3DGkuFMsTblzSteudnmCCSgdCzr7q/M4PW8sM+
	0K55CCXgAQmomvI469HsARuzHU3uF4h5+lg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797832166; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oZUMxliavkI2pjvqa8lZe4JXlH6D/xiUPJ9+Nj4fubfCce+
	1rmj/y8eJSXwlT/Rg3Rl2kLPEzxQbZShF9FS33HYClSdJVdOkn0VPlZz1JBWejN9
	UoOuqOCAkQ/JMObfg++hsdwKbz/cAWxNIlJkqckMKIPSideAEpg7DmM0hw5sjgdf
	NUZUaRyZvtnU02JXx0brz0HU9YazbNE0j7RnGLcXOEYHS/Z/QmdQcWwDqBgFIemA
	nuIML+fV7AIf+UKy1EfeY/yvQiKhtlLnthjxCZE2JoA3hcm/2tsqK+n0dcPxSAuJ
	UlpFbYiNlhRkgTq4kmLJcUD7nNwraRyObesV9Og==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:jCV36fJ4FSbLJf3XGyoBOoC5mq9R21POCzF1PSZ63Zg=:hr5y6qGPG1/1I6xMyjO8wlzxegaGLfrBtaB+eO0rhGU=;
X-ME-Sender: <xms:5b0oa9xX-i0oxgieolQih4ZePDkMTlIb0r39roHPGsZ-IyuB2gRGaA>
    <xme:5b0oa-w6-MpS6096BathIvGWrIGQB-oju8itsHURor74xNWzYajv8uk0kSRUEgAZ4
    v2XLErerTW2RC9p1-w2VLQ0m_AFZ43R3MyOUyLVbFli-rxx6jt-Crg>
X-ME-Received: <xmr:5b0oa3bbRp-UWEP7iLbb49emUS4gY79YRk7AUFuwZEwL7AL7_1M4Uu9QX9yGuV_M32i4sXe7s280UAeU6TQ8s9AmaG0M8nVviA>
X-ME-Proxy-Cause: dmFkZTFc00TbCGha6tI0flBlyzDRVdvy/f6FyoTB9winPFKR516B3RLrA2Er7YflVg32ZD
    82aoM9iI7XQbJfii14apoL1bAi8bRzcVnIWXa15QVChSoc58UOZKyPBRYAwwkx+SGEnCfS
    X5oYuskw6YBAQV4VJ/GPTd1dj0LJLn0Xqndj6RwYnbLnvvNPaduiuXIH3VH93UBE2a7EnF
    NS7joRR/aNPox+HJ6gG8CLil/OPOLJ3+iwLZDBeYY2ZbpIwCX9e2Gj34cJhyEXqny2NQKT
    +Up6wJHrppC+gcBc8VUATD+TBvOPVd6DqauRD04zBzxB521KRg132C/lAqMZ+QrnV9RqD1
    eaPaaKsTm8mrb/OxcXiWuGFxEdRhAvPcoP/FS3nlZLTAEQilymI5cSjSFz4qnQ14WYJIBe
    8kgDnDAWsrN7m9NEeyux57O0ABgz/hwcYM6VURKEzDV6xe8i5iDjrbSRZrJ8qMIRSUQjTs
    bIyRh1DT3VWy2sv54f7V/sdzQEb1/oyk+XgaKwJ49QMjRu9zr2HlWEMfzKKQb7ibA2SL2j
    tbcrWCPByqdiJfbsHkgf6z+3KWJJpWEld2/J0wjeRQ4zdV5V88fPRL8xyjROrwNKPdOj2k
    vx9gW+l3oDHTK/xZHE7ssyNU9tawt8X/GGHpcDTYHP03s8MnaVTok4kr0dPw
X-ME-Proxy: <xmx:5b0oa_XOGyN71NdNRhC3NHcgqtCtO22PmwAW3oub_VibQH0FIh2JPw>
    <xmx:5b0oa1iE3ITvhzfYdGWcBSS8Rn0CnXRvyzwFo61PVCVYgDZCKUIQzQ>
    <xmx:5b0oa9uqXPmKakopb64X_bMMcfs3YYheZpv7Uqz0ZFZur_5-QudElA>
    <xmx:5b0oa-7bnCInSw620QwNo3UHoSKhI4OIiJ2IFtrpBZ7z8gu55hf3sQ>
    <xmx:5r0oa-kXM3VvdLCMP3wI0bDTg4zqjPeUWyHJvfFnKXUo3JSVO-tCyjHy>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 00:49:25 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Tanga Joris <tangajoris@gmail.com>
Cc: git@vger.kernel.org,  phillip.wood@dunelm.org.uk,
  siddharthasthana31@gmail.com
Subject: Re: [PATCH] apply: also check a "diff --git " line of exactly 11 bytes
In-Reply-To: <20261220021916.1602688-1-tangajoris@gmail.com> (Tanga Joris's
	message of "Sun, 20 Dec 2026 05:19:16 +0300")
References: <CAKrRMNo39+LZu1KajF1TUSfd1USdmYU8+BjhpuBhCw=zWgTfSQ@mail.gmail.com>
	<20261220021916.1602688-1-tangajoris@gmail.com>
Date: Mon, 21 Dec 2026 14:49:23 +0900
Message-ID: <xmqqo6afi3oc.fsf@gitster.g>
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

Tanga Joris <tangajoris@gmail.com> writes:

> 1406cb9253 (apply: reject a "diff --git" line at the end of the input,
> 2026-12-02) only compares lines longer than 11 bytes with "diff --git ".
> But memcmp() reads 11 bytes, so a line of exactly 11 bytes is already
> within bounds. Such a line, "diff --git " without a newline at the end
> of the input, is still skipped, and the patches before it apply without
> an error.
>
> Compare lines of 11 bytes too. Then this line is rejected, because
> parse_git_diff_header() finds no file name in it.
>
> Reported-by: Junio C Hamano <gitster@pobox.com>
> Signed-off-by: Tanga Joris <tangajoris@gmail.com>
> ---
> Junio pointed this out in his review of the previous patch:
> https://lore.kernel.org/git/xmqq5wx6f1ry.fsf@gitster.g/
>
>  apply.c                    |  2 +-
>  t/t4133-apply-filenames.sh | 19 +++++++++++++++++++
>  2 files changed, 20 insertions(+), 1 deletion(-)
>
> diff --git a/apply.c b/apply.c
> index 627f2fcebe..fda336cc94 100644
> --- a/apply.c
> +++ b/apply.c
> @@ -1659,7 +1659,7 @@ static int find_header(struct apply_state *state,
>  		 * Git patch? It might not have a real patch, just a rename
>  		 * or mode change, so we handle that specially
>  		 */
> -		if (len > 11 && !memcmp("diff --git ", line, 11)) {
> +		if (len >= 11 && !memcmp("diff --git ", line, 11)) {
>  			int linenr = state->linenr;
>  			int git_hdr_len = parse_git_diff_header(&state->root,
>  								state->patch_input_file,

Sounds about right ;-)

> diff --git a/t/t4133-apply-filenames.sh b/t/t4133-apply-filenames.sh
> index 43d67f2108..a9cb75953c 100755
> --- a/t/t4133-apply-filenames.sh
> +++ b/t/t4133-apply-filenames.sh
> @@ -188,6 +188,25 @@ test_expect_success 'reject a patch with only a "diff --git" line' '
>  	reject_empty_git_header only_header.diff 1
>  '
>  
> +test_expect_success 'reject "diff --git " without a newline at the end of the patch' '
> +	test_when_finished "rm -f g" &&
> +	echo 1 >g &&
> +	cat >no_newline.diff <<-\EOF &&
> +	diff --git a/g b/g
> +	index d00491f..0cfbf08 100644
> +	--- a/g
> +	+++ b/g
> +	@@ -1 +1 @@
> +	-1
> +	+2
> +	EOF
> +	printf "diff --git " >>no_newline.diff &&
> +	test_must_fail git apply no_newline.diff 2>err &&
> +	test_grep "lacks filename information" err &&
> +	echo 1 >expect &&
> +	test_cmp expect g
> +'
> +

And the test seems to do the right thing.

Thanks.
