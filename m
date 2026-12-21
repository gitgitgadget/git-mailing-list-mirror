Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817901;
	b=ks8DXYlh1a3RlXkAf3Qh9cMJEmj8otnMGrHXsSDxiMUrY9aXeBioUuT9IsPAH4I3YZ/P
	 YAYeGjrcp0CEbN98jSqd31Etx1QE+gVi+Dw3Xivyah0yoIzJdtlOKUwGh0tojw64OWspd
	 +GDoggEb6bbkR8NcfT2IKDaLU/d9MthrUfyL60cs+K2Wyn8v8hFWsqH+jVUd5Sin0Orp1
	 yZ+nCyOnsRtORkqVfI6fugzSm8jA92Cp/rCgjxzTtcebOxIo63lmDo1Y/QNJcDJ1JAGuO
	 Xw4/jBhG39EFmgUgACMgq1wRJvTyAswTJb1O9bkrfrsMhQqu4VbiNjcWdRHJfxLptgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817901;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SbLCqQ/Z76ErAoxNKqm/gKW+EObndrLXLlgCxqdn8gs=;
	b=SgfStEBM08sm7pYru5voZcZngKhQxa8rrGFb/6DxiwfIVeIhQW3ZwgxwSjv5QrMSIUJF
	 PFpbkfo1xZ965WUjwDgJkA8QKCaVKr1btys/R2zHwswvSB2hBmdjA+197tliFtNK4AHfM
	 hu7q4jgEbk6WSVx7Q8X37ZNDojph/NgAbvL7mUoucQ3nBayYLSVcszuUAHi9qkzGaSrn+
	 ptxF6e8GBA17BRzkixgYxufvNWSU/mD8b/0NsrV3adyw/49+MyuICRYupusT/P685EGTz
	 F43+CGTcRFPI1ZQDFMY2DPRaLVSSXtPhsIFdvr/CRx1pL2X7dlkl5UR/uiZFYeShtow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PbSLmsvX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RYBp32wv;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36C7606A333
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 01:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PbSLmsvX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RYBp32wv
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id DCFED1D000AC
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:51:39 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Sun, 20 Dec 2026 20:51:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797817899;
	 x=1797904299; bh=SbLCqQ/Z76ErAoxNKqm/gKW+EObndrLXLlgCxqdn8gs=; b=
	PbSLmsvXAs6U+C7DdlpcsBQ/kL2O9vgJhGnXlgqwGvDu9Xp7N0jPJ92o/KYVqQ7D
	C4GNgGlEcL1UgkrO6DgjJ3dIF3/Ta6dD6dmdPWD3qR8HBlFdLj3/eo4U5esHU6Ap
	ysU9UQ+EzGo4CLj57ANhYIKDJ1/A8rLdzr8ZAVsaNPVV6WsOdQ8nt83GgWEz7tCG
	6mb9/uanVALxXx5TNNGR5ZXnbuQjz9/JvaSMcqWzVCJfLwHDaXHGPYq7gaMr4EyM
	3X6gzqwcU2LELuX2ah6LfUSrfVhiMYqPH2HrfM99RqeKWT4C2jdIaSEope4epytI
	knvUo1Mrtf/jTcJrMnUnhw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797817899; x=
	1797904299; bh=SbLCqQ/Z76ErAoxNKqm/gKW+EObndrLXLlgCxqdn8gs=; b=R
	YBp32wvzD6hTO4eHlZc4x96cKDibdzpnUAde+D3T/DHZqNJsvMxXKw1VjHFF9Xal
	1Tjl/UTkI7W6K1wJV9bXI++tnE4hvbkB3S7CkWIb6oWtuRntbhBM7yUralQ50U1b
	Bo/JO8Yd0/1GjgwfXvd+MZRv1bovgGerGo4yhSY6/WyjD4+86xBTntG7CSDYhnMN
	vBrih80nHrSuIw4PpkyQjyokznRO3JrqJAh4NmCNWRGPb+me7TP9/AwRFVN8+YxX
	dlYg42pWtGyDae2Yrz+MfeVb+vQGnol6YFM4j0k4Jh+bedrjy/M1RG79LSi8534y
	N6yo0e4gewRF+Nj9cuvhA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797817899; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SjUXSEZe80vsUQK0ZAg3LUGEBwBJcnY757krg4hoi+uoFHd
	d1yloE1GkGsQKK35szsqbpiwHlxn4n+97hr7pF9Vr+QnN+lzN2P68eM6kSuGav9g
	XWaLp4uAIS9pdVe7aZUVwhQ5HLUZVxhUbKazt8ychreinSA8JwBhf4VsZg8HR7f9
	DR38Wi1hDxxYCwngf3nIRvST6Ku3Xvry5R4IQ32dNxuJIje+abY8rtrYNzdWMDcn
	2CkT9ClB5WOX4PYnNpxV9oHzk0lZVKpQw5UeXwCEqR1VBza6Vqz5k++Q/yNR4o4I
	4x4tT/WFj4WkbAMOETzkTKpBP6iXmDyg0AEE6sw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:Yb4jMPxIoNNum03gv+pIV5hR18E3Osu1aGo7RcjVeV0=:oUOQyNexTijw236hBJfqgri4+EsiwjrVQYspdpJeRWw=;
X-ME-Sender: <xms:K4Yoa_y2N7vcXrv8ViBZshL8kqyA3xyvKy7N6BX7X51j1ZFn37g1DQ>
    <xme:K4Yoa-QRnmC5HgY-F5TTBJP6puYTEQAWEUYqNqBz-NAGBclM1dVIjxLuQdSOzw38r
    l849lu3RINSJWxks43QTWaWNVpl4h3yUepz2DAOz2E6Fsrc_cUUyfA>
X-ME-Received: <xmr:K4Yoa-WDessY03WrMWbyPo1gg8Sb_g6hoPYt-P-bEOE77cnFO91E82bN5FbjVMRAjBDB5jN1g8biq3SkTCfKRIS37kMPOrjnzQ>
X-ME-Proxy-Cause: dmFkZTEgw414Mc6qGExcOy0DAuEOr95B4edP3TvSSn+e/bzLnjapnow9WL0h+7L/xSoqzr
    Z+GsIvS7fmy8rTf93UDlG5zI2Bn0bijBdJMIgEu1WonBjQh8LV2obFZzOjUA02R45EKFQ5
    mCk77kBuQcUYqiUUV4dickGu9FZSmwnu6vfI0unqh2/enXjxdKpY75ufoFqZ+NCpv9BsVm
    /rKdWMyYdb/G5DUtBCauuCTopQtWDgOqBnJlPh59lo+hseWo39y/mTRkm2DqHI3C3SwMsX
    +YxeOrl5S3pvmUx4f0z4S5bFY7L6fRkboQ5SrYbp+5U2qImxwtD8vlkmHTciIKbB2ddRhU
    1u8ArQxdmFSE/0liyiaCu9N6LSKYPx/89wFTgcUI8W8Vn61F6qhwQ4vf9H+PqsrDQANjol
    STyjPx8gwauI3nKAD78T5vw74uTpnLFZGAyba5UYOLu3/vEYEw8efd9hmm08sHLaHZb7Rm
    6e6wkU7D9Mct5VKbo1u97VbLDcqk75BcDLC2o7De6+/fR+ivz1lA/K4ZBWgj6PxSGvVfxN
    FVnzCeLjOfN/GZGazByA6GPwc0x/Seq99B9evvT/Z9z7JOorP7FPaCmzU2ll6gWD1kJqbE
    9XQ7FLClEwdIF+LhnG3wBD6gnSddhM6WM096SGR0WQ4aW3b5HB1I+CyoSfkQ
X-ME-Proxy: <xmx:K4Yoa4b05btk6EIrm24TSj6N5KmndmtYc8Aab1M2Dp6AMvgCte3IRQ>
    <xmx:K4Yoa822YucEOMFHv0rfZmU53fvJ5yB9iG7ZntVIvQIVIAfdgcCrKw>
    <xmx:K4YoayhR1s46jZRvN25tovmEClXhTtd2wHLTwfl-lysJ9rBBYmHXDA>
    <xmx:K4Yoa4aR9aZh7FoGusJEaJpKaSIVwcjB_mALTr1aawkhZGmpu-azRQ>
    <xmx:K4Yoa9Xxvtg3isx9t7M-9CEq9Xjx3n4VyITJEdm184_NmhCffMDnppdj>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 20:51:39 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v3 0/4] doc: convert git-svn, git-fast-{import,export}
 to synopsis
In-Reply-To: <pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
 (=?utf-8?Q?=22Jean-No=C3=ABl?=
	Avila via GitGitGadget"'s message of "Sun, 20 Dec 2026 21:24:43
	+0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v3.git.1797801887.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 10:51:37 +0900
Message-ID: <xmqqbj6fs8nq.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Jean-Noël Avila via GitGitGadget" <gitgitgadget@gmail.com> writes:

> This series converts some more manpages to synopsis style.
>
> It also moves the config described in git-svn page to a dedicated file also
> included in git-config.
>
> Change from v1:

v2?

>  * address comments and uniformize use of where they appear.
>  * better explain config move for git-svn
>  * Fix typos and misses

"use of ?what? where they appear"?

It seems a few things we discussed during v2 review were missed
in the first three patches.
