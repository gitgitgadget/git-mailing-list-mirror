Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831288;
	b=d4+trbQn49oVA2nYtFQiWLv/G3r+RNrUlTDjPaLuSiGplyNKBEQc1zcvmmyeONNsDNNy
	 hnHwPZTLNwqlDoowv+TOuMAnvPLraFoZEdSnjbNkVLO3DGOGuCA2R6YxEqMTfgj2NrLce
	 w6wXCVn5xxIapzodef+GyLWUhDeVQdfXAcGbGSvMmReDsvR0xs6qPZkFd64dQrcxAPcgN
	 iCJunWAer9bS9qFhLYBHE126n5NaCTuDr87h+SX7aNJ7NBBDZ9erJdOgAH1c5T2hgCvSm
	 /dGyhR3xhey0KUe/8f7CxhEPARowgNASHIC5XEkjQx1qyE0dft5GB0P3JBWWuGDjwMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831288;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=H/j8qAtXIdzE2ZIrHOX+UX89sPJVrhFly9uPKiATuQQ=;
	b=tjLXu/xw04tqv/JHD+iP3K2EYQ6qZhkGU9sAWwDwkD9KpjOHdewL5HWPqANsQaxAdLm4
	 SW6KDr7F/5PtcDjVM9i2oZCD6ypejrr2raS5WPq4aqB1E6OLFA6HRpALIOehMdejpswIm
	 Z0uRBpa3OHB7/1fiwsQXXanOUTf1tzcw8UIElnhshslTyVIxFTZYZKuknbphLMfRoMZqA
	 elVeZdJsfbesyIRyx2BjyLZdGbS3rfXQbCbvoO5PgZBqHEbOOpkOM4SkOuMr06k41SwD8
	 VEK/buRY0BAi1ZCOWRsbxGHUOIx3yI0+LndD3WEzQ0Zvl6XQHFuGNgZRnb1tX2mFDYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=VraeI+Wm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HVIBTFbY;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9DA606A32F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 15:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=VraeI+Wm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HVIBTFbY
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0D37C14000FA
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 10:48:06 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-01.internal (MEProxy); Wed, 09 Dec 2026 10:48:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796831286;
	 x=1796917686; bh=H/j8qAtXIdzE2ZIrHOX+UX89sPJVrhFly9uPKiATuQQ=; b=
	VraeI+WmQ6ckgCngnBzXoaTUsibnqe1r+kSN+D8zxHI2XE2xhXj+I1rYHIne4PMl
	LIjDgSsnK5FzXzYvqmWorUieUvHEbN8WVDiFhxJuyJE0mIWeGUzXqps0EOggJwb9
	LzUYkwy5MyPI0WVppjHoGSbwJc7+k5PMDkV49TnxOxiTsaKmZ4iJ5Vzfk2swn+ro
	CqIIc2hkCZno2aHhZlpVht2GfICBtzHP+Uq7YKDE3AUPQ4oQdm9tJhmx9I0YhnJP
	iDbduZwjl9fOXNKr35f+w9WuIJ/YJSujASwJS0dJxZ8xDzqG2Ufa2gOeix0xogfE
	eMP9xSUHnv9E/aa+CPvm5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796831286; x=1796917686; bh=H
	/j8qAtXIdzE2ZIrHOX+UX89sPJVrhFly9uPKiATuQQ=; b=HVIBTFbYF3RsSre3V
	KCQgsY0SvRQR5ZrqFlUwK/N8ijCl2IufklAvZq1PFJMHE1kNa7lQiBsNy4QBvuwl
	nrVpC8S24jbcD4T+2cBFmB1y0o3N75v5N+zZlvJondDnw0Lv9IrGiT65CYNErkeo
	0tYtGcuLOFn7oCOVY7yXTukuMqqNKe6VOy5MMTjJk8ZGMWAbmKD0z2rXBeO04R5t
	gjUotyipEcX1VEOL3CG6Xfebz2/gtyxwEMI+9yvL/G+J0V6oN93QkSrtedHNlmnk
	ZOP1KlyCkIl2BxDKlzccLTc1eHQO6xulY/KiPYRoBW20xkE7wiG5e3cwOiQ8byTd
	P6ltw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796831286; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EAOyrCd8C653pksH28i4skeOddOPruteLAPRVmTkI73PsH/
	cjxb9k3MAKBFEYxUpw50HnOHjq08QY+GusuaojSe/JXzQWX0btT/M2wIXq35hbNM
	Z9hYdMSZz+V8LIFwePfaN5jSoN9oJDKy6K8Qffpk7cDWDHT/I2fXVeX51JNhXKv6
	MNBq0lZx2Pdr8gkRkKjKSg3q7sNBz/RZDFaj1hkxms149aWJoQLwVvsWoEeD9pcG
	UJei7uHjUmmHzY/3RqaD6mrTr46QXpQavau7vSeLWS5dO4qypEQRtVpSsJ+DR8Ui
	jLuZqJwVyv5NFmqkJwd9cWBV6xwjoYe4r6ALbug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:px+qE6pwh7+DhMC7IE+7t0/RjtQ7SBgTPwWF4IXvz+g=:ONThfUcb692c5r5Mih+W6AbAB6fK6dCk2eoxYfLPCw0=;
X-ME-Sender: <xms:NHgZawiryovklqIgfeSk1eTR8tppbk0zfQBMt4E9xfIpK91IyovXbD4>
    <xme:NHgZaz3W4hFYctYZvbTDiaW_Uruy8z3OXN5DHtYqtsnK5VOdfGiIw793GQwl8iz3j
    ImDufl4HgvcwHG6-N_lkDMxM00xVQgR-kp8QYNxHHUObSiuMPhFYXA>
X-ME-Proxy-Cause: dmFkZTF5KV+MC6/AjVJDLRUZ/qjq1jpx3cAu5Y+CTYNU9oSdfWd7Ek2SGSF7R2nq4B+Rg7
    3KzNteOyqG5B4+ykbM/ljDuhexbhzW5pSyRbeNPZC6AJXepgG64/N/Wt8R0ulV2AiOLS9k
    ne1whWbNKaJthB0M5Yh+VUQCnOUC5c6laelZf+KdMXyF8qj/dSZJ9uOjM66u+iTqsUHJU6
    zCS2hIxFYSOsRX/Su4O+BQz3qTR4X8RqlocXEMe/zSsyzaAIZlFw2KxM8JyWHYeulwGx+s
    F+AY4Xpn/Gv0BubRi3SJMZZLD/fSwnhhUMFaBUmAk+cbMk/ByRr2/CzQWxt9kA1LKks1GN
    NkV+BHb9V7Mmu/dwuMoRsHOM8UdbRBG6SPWcmQGClmUr/VN43AV9f+pgRZSziG0NNanw/r
    UqD78XEoNmske+eQCd639LimU6jUzRPvQCCp9pwU65dVKCkkdtZEq23T77PAfi/z4nhJbm
    j55nT2CbKuAXjlX8fTVNpMozQcvVU+uzvQsdaIA8bS8sxYsed6L7MbKqbVn2qCQvXi+3tD
    HouS9AkLJhoJ5CWMPqfMJNhtNPgXbcfQSKhs2MgPZE1d/hZP+i2lyJObA3qSB7gGinPdZ3
    1Mx27QBhzVwrvydmBkJ68bu7/+xaUzNFr+tDZooCwZG4U+6QwFVjGcnvZWnw
X-ME-Proxy: <xmx:NXgZaxwYQhGpQvRenW6xvufSi2gXXzE4hcLWqFP3HBRBKmxCVARA-g>
    <xmx:NXgZaxPtEqV5G52CfsAlyPM42uUmpm6QOxUV3_JLFdlS2-yAHctSAw>
    <xmx:NXgZa4P4tvKcUPhTVYkvxXESx7kbtQykTA6tuVzg0FFukpuxHW0FWw>
    <xmx:NXgZa7RunC9O-7oYVqFPGDafYFWFN89OjxL0o4tydAkTCWyhEIJvuw>
    <xmx:NngZa0HZNVF8ATugOVasJaRa6iAYz0VGjzcSeSfW87OiCI9Dsha3c17P>
Feedback-ID: i83a1424c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6444E22C009C; Wed,  9 Dec 2026 10:48:04 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQz1Fh4YvMEZ
Date: Wed, 09 Dec 2026 16:47:44 +0100
From: "Kristoffer Haugsbakk" <kristofferhaugsbakk@fastmail.com>
To: git@vger.kernel.org
Message-Id: <e71d31a9-ae1f-40d8-8807-ab1a596676fd@app.fastmail.com>
In-Reply-To: <range-diff_suppress.e05@m5gid.xyz>
References: <range-diff_suppress.e05@m5gid.xyz>
Subject: Re: [PATCH] range-diff: learn options for suppressing diff output
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026, at 16:26, kristofferhaugsbakk@fastmail.com wrote:
> From: Kristoffer Haugsbakk <code@khaugsbakk.name>
>[snip]
> diff --git a/range-diff.c b/range-diff.c
> index 3f56a4f71af..e6bfb546f05 100644
> --- a/range-diff.c
> +++ b/range-diff.c
> @@ -24,7 +24,8 @@
>  struct patch_util {
>  	/* For the search for an exact match */
>  	struct hashmap_entry e;
> -	const char *diff, *patch;
> +	const char *diff;
> +	char *patch;

`patch` loses `const` because I harmlessly modify `patch` in
`patch_diff`. (See next)

>
>  	int i, shown;
>  	int diffsize;
> @@ -489,15 +490,51 @@ static struct diff_filespec *get_filespec(const
> struct git_hash_algo *algop,
>  	return spec;
>  }
>[snip]
> +static void patch_diff(struct patch_util *a,
> +		       struct patch_util *b,
> +		       bool show_metadata,
> +		       bool show_diff,
> +		       struct diff_options *diffopt)
> +{
> +	if (show_metadata && show_diff) {
> +		diff_queue(&diff_queued_diff,
> +			   get_filespec(diffopt->repo->hash_algo, "a", a->patch),
> +			   get_filespec(diffopt->repo->hash_algo, "b", b->patch));
> +
> +		diffcore_std(diffopt);
> +		diff_flush(diffopt);
> +	} else if (show_metadata) {
> +		char a_marker;
> +		char b_marker;
> +		truncate_string(a->patch, a->diff_offset, &a_marker);
> +		truncate_string(b->patch, b->diff_offset, &b_marker);

And here=E2=80=99s why it loses `const`. I truncate the strings before s=
ending
them off to be diffed. But the original `char` is saved so I undo that
after the diff is done.

This just saves two allocations per commit.

> +		diff_queue(&diff_queued_diff,
> +			   get_filespec(diffopt->repo->hash_algo, "a", a->patch),
> +			   get_filespec(diffopt->repo->hash_algo, "b", b->patch));
> +
> +		diffcore_std(diffopt);
> +		diff_flush(diffopt);
> +		untruncate_string(a->patch, a->diff_offset, a_marker);
> +		untruncate_string(b->patch, b->diff_offset, b_marker);
> +	} else if (show_diff) {
> +		diff_queue(&diff_queued_diff,
> +			   get_filespec(diffopt->repo->hash_algo, "a", a->diff),
> +			   get_filespec(diffopt->repo->hash_algo, "b", b->diff));
> +
> +		diffcore_std(diffopt);
> +		diff_flush(diffopt);
> +	}
>  }

All of `diff_queue(...)` are repeated. I tried factoring it into this sh=
ape:

1. Use `char *a_diff, b_diff` to store either `patch` or `diff`
   depending on what kind of range diff we want
2. Do the three options
3. Truncate in the metadata-only block
4. Early return if none of the conditions are true
5. Run diff
6. Untruncate if metadata-only

But then I would have to remove `const` from `diff` as well since I
conditionally assign `a_diff` and `b_diff` to that and send it to be
truncated. Okay, that doesn=E2=80=99t happen (only `patch` gets truncate=
d), but
the flow analysis doesn=E2=80=99t see that.

>
>  static const char *output_prefix_cb(struct diff_options *opt UNUSED,
> void *data)
> @@ -571,8 +608,10 @@ static void output(struct string_list *a, struct
> string_list *b,
>  			output_pair_header(&opts, patch_no_width,
>  					   &buf, &dashes, a_util, b_util);
>  			if (!(opts.output_format & DIFF_FORMAT_NO_OUTPUT))
> -				patch_diff(a->items[b_util->matching].string,
> -					   b->items[j].string, &opts);
> +				patch_diff(a_util, b_util,
> +					   range_diff_opts->show_metadata,
> +					   range_diff_opts->show_diff,
> +					   &opts);
>  			a_util->shown =3D 1;
>  			j++;
>  		}
> diff --git a/range-diff.h b/range-diff.h
>[snip]
