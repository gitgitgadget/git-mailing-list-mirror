Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793327;
	b=BHRWYxLvI5b6kncJIHVsQv9N+NV0EjRvr4yA/Z5MAAXZEKZaE9X5dmY0BXXMacyAhZmr
	 E73M2fjq9AnUXgeVx5lINESlRG5feKNAfaCJOjIy3gqVF8ShFgViUFYaZeX74TNm5H12D
	 gCzCMxjmJaQdaXrO6yeqncAniNNUZOvXV60KsNjRufbkT+zvLrdq849BAuJf90VeMsdlg
	 6MXRSRt0sxa2mLbUS1lbHS97MYfBdRFhtzuNscbBUxQDVqp4mBT/Mi0fFWdZdQZeSv76+
	 H2iCmpcIMKvVfxmBublqpYqU8MkHsKU5fQ0tQxL/y3+ALa5GIGZl0/kwr4e4DEnoRKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793327;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CX7079j9at9rtSOVgeeaO09GpYXwTzfhDtqgAl7VjgY=;
	b=SHBwPZ36wKrl5nvOs7GudMWy2OoCowfFvPBPNx5MbRbVCq5Fdyv6L4TBPc/TOh52qaj8
	 qUZdtlLXliviEltAqyvG+BgBMb18fZhciSsdf4lT5DOflpGPScpWp47lITqCyuo8DGJBm
	 St/XSntMb4muCmtZQAVUU1/uLLx3nXo6vNDU6YBtzpgOrJZjxQleEoCjaalTS8x52Qd3j
	 PMAx69FWMdm8d881uMPxtdNl9ybySqU5QrpqbpnbvdChLcwoZPrR7EdciEi7DCOLycX4W
	 X7iJ63VQwHNTOnSAOK0qekgjI5Xv3Q0/NJFpSEoJog8Rg9xuj0LiB3H7RZr5j2NcptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Z9OZzRL1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dx916H4k;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16919606A333
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 05:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16919606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Z9OZzRL1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dx916H4k
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 1FDE0EC01A5
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 00:15:26 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 00:15:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796793326;
	 x=1796879726; bh=CX7079j9at9rtSOVgeeaO09GpYXwTzfhDtqgAl7VjgY=; b=
	Z9OZzRL1WTBbQ4vEKHJ3V0EHJJSGWp2kaEEJs5TbP3l0bIkgkXmlEZK8mPDU/1EO
	UBpsDtATvp9qiHrONnFjJvCq7+L3rT40e5BcuQxqLdyXR7Gh/gpo1cDri1KG+CQt
	11l4xf6J7Y9crhrdKUBXFoT1zUZUCjKYokFUApi2V7XgNx/r2PmNNKXWbG+cefMa
	d20hbVGSH6++bMr6+cb19JkDB1Geu435ZCIvmbMS2tXZ/u0QLsMbLXgFEkqwRuBr
	e279183nk7efcORbQtD8dkk9tE6brv2yeSFoAFi7Y0I2tNLCIuk59K07VON9ASHL
	m2f2bPOQ27bBwrPszRt4mg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796793326; x=
	1796879726; bh=CX7079j9at9rtSOVgeeaO09GpYXwTzfhDtqgAl7VjgY=; b=D
	x916H4keOGl1Je4Sgu0YemxY5Wb3YMMWKcMWkQD7a49M1L1CXF6MXfeVlebobzaB
	mT0bhoss0xyey1ZMwx1Dm3anmvftRmopJ6mRLKTCBtnb62RvbvFr2Y+x3s/1z9PH
	CQMMtZzk81EmMWsP7Cx5D/rKFGOvsmWeaSeX031V3zLD1sGtC3dsQY7Q+k3LRpZm
	0BiQgfCA2e9aFaRASXWJlB9+2KCEIGFtqmL8dlHooR2faD6Bs8iXEmXoG5TnJmzc
	P7ls5BB0acjhLOy+AeSKE5ry6gHHkvPwz4BxTCE2lfZgMwODSkpZ7dCVJR/LKsLj
	hHYzsv4FDV0t4jOe2L/kQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796793326; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oVR8qA+SJNIy4u5PKM5+tF8bqRD6zcqyHH5ZlJ2VylhSTi7
	/ubcoIbvyi0kzzxWbWvhgKNJjd+PJkiUuM0S50R9dlqj9oBwLcDMYOdtcy0dapI4
	9MlsEBiPs9Bls9VIzyliT4Hh5mI66X1IIQuFOqsocW6EGylbao++ZYjxSKciIhGU
	GpsURnn35imdMptWIAyo6DwsLUcH6UnlWtA0VK/MEvHJ1EpW1ZqHSsyK4TlJ1FVa
	cRpyQLISyUmQvJKVKXvdlxdA9SEzwglnk2X/ZoR/UwO5/NY4MItDbngalqyuiTbc
	bcmZfOH7FjPtYCzCNcLtx3roInpUohCibarJRjQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:V83TJWKDBwehbD8eFzK1iKv0OULlU2QieXOllLHHH8A=:zO784P+di6SYf6Lia3PsAhpQjyvOctwLaFed5+rmvg0=;
X-ME-Sender: <xms:7eMYa6Uey8dFXfhw-tldWhgbVFgKzWRH-xVR-uPbWN4VRJlJImZigA>
    <xme:7eMYa9kKT0hu-BnHiplvDpI0P_I7b6ao0huklCNDxnj8-8hUn3lQ0QDTGx3NqUSYy
    zCUygU1Y0rTCo1KHl-ZMzZy5t2oBIbfwjDsQmvqN2uLOTqQN5reJQ>
X-ME-Received: <xmr:7eMYazaiXGl6Zh8PAfz7_lewwxHCQKISI_-Nm7UzvLmXHwGTuhaFS0xCVuWnnE6V9paaETvOJsU3lSzccFRWYFIOMythKoTd37YI>
X-ME-Proxy-Cause: dmFkZTEZ8CA2JgZWSubM4OzuwvPw12aGHKjN0sIHCShg5bbDXgp0uwGg4JXJ2kjt2HU+v0
    4O9vxPTvG8Pl/BnXuDaxhkQFqh98sWsMrYRItjmRaq3zervOj81o+bL700xNYTEKZHJwyw
    V2GGX9iQV++ClHkKE+6MhfqZWiurXux/1dRt2iA5vMz2S3UHXs9CktztVDDjfHIVhHGEPv
    /DkgP2PJJAybMvFW/wfzgxonNG3bntNcfmP3l9Th5rrMvTqNeJ1QjuFTqg0peNZV9WDa0b
    Gjw9RftfvWVr4fHbyJYtTGtL6fC00DZaWU3I5ivlaP629twYfWMJ3IytjlT/dkRR8V3PC8
    vVA6Xkb4lg4Y2NC9UjtIgWv9hQriwkOnOdaD9dlcbLWhNj4PsiUM4WGCtywCjeDn0iNbF9
    ioGdcodAAK5Uo2+hS69NBP3yr1TTHu9r5bVWU0fMEczCmYBfytA2fyDtRCxcNLUyu35xlE
    /LjmrTo2Qj3rZFBcJid9S9Gt6wMmpLrb8ezJkOHmS1VKETXMJYey2jYCTiQBliC1fKRovB
    ZJEmXMVF3QVDASeYXHufeNRQHWWmWtIbVChInU2520ieG5cMCg+hJpFQk+Fa6f6eGYU2X1
    /3o9XnpX0wdlNZ7qJrtLRTMBVO+fTxvCLJhy3qsgItWRHWHfIP4tiLYoGdVw
X-ME-Proxy: <xmx:7eMYawOjFU374OxKuG9TPiflt3tHRElsypzbw7X9oeZJyqKuL4fr2Q>
    <xmx:7eMYawZQsNCZk-vBNl74VuuGldroQHSHnibajWEZlRukaDktdcybNw>
    <xmx:7eMYa23EFYuUaE7jNfqrYx3pvt-1hQwS2KNDl9WPCeAcNtlpPJSSrw>
    <xmx:7eMYa-ejJemqeam4-RvdfgGf64elW0QwF77dmKcGoPmmg7qxs2Lr0Q>
    <xmx:7uMYa5YaW7LQ1-FPnGOiiXMHj-puNXfMConTBzBQW3_mLf1UWXW_FsBS>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 00:15:25 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Jean-No=C3=ABl_Avila_via_GitGitGadget?=
 <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>
Subject: Re: [PATCH v2 4/4] doc: convert git-fast-export.adoc to synopsis style
In-Reply-To: <c28c7b9f2752118c211a292d3d9563b79d596b78.1796588791.git.gitgitgadget@gmail.com>
	(=?utf-8?Q?=22Jean-No=C3=ABl?= Avila via GitGitGadget"'s message of "Sun,
 06 Dec 2026
	20:26:31 +0000")
References: <pull.2324.git.1795556940.gitgitgadget@gmail.com>
	<pull.2324.v2.git.1796588791.gitgitgadget@gmail.com>
	<c28c7b9f2752118c211a292d3d9563b79d596b78.1796588791.git.gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 14:15:24 +0900
Message-ID: <xmqq5wx3uj9v.fsf@gitster.g>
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

> From: =?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>
>
>  * convert synopsis section
>  * convert options to `` style
>  * convert _<placeholder>_ style
>  * convert inline list of values to sub definition lists
>
> Signed-off-by: Jean-Noël Avila <jn.avila@free.fr>
> ---
>  Documentation/git-fast-export.adoc | 203 +++++++++++++++--------------
>  1 file changed, 103 insertions(+), 100 deletions(-)

This iteration fixes all typos in the previous iteration, it seems.
Looking good.
