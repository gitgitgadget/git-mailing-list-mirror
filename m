Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006292;
	b=SJoJ+skWVnuZx19npvhcaTNHeDmKkcOJgjdvxsp+N9MdbdY53dnDyiW3aEGDbptXVEkV
	 dRhhLLSd686qwdkkrGJpkKtqxHVxiddoZzLSSxrK5yOZo/9NJn6lTnKd033wIhap3yPty
	 QirqWgQYoe87COjkOb7qcN9EHRN4tAiWxhBjI2EilY2D69+xfoREE7rma4m4WDEbxpAHJ
	 k8kt6g4q1B/RsTC/Pipo1FIpxctc2gDcI0y+60p7kS9LgWV5khiHOkIOO8oeBRoJAq7/g
	 xSgQFTsTgr0mQr8BeQcu7z03fMPh081CHFOQtTJC/gYlC+rGLUn4vH176d7SyZFVYow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006292;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ylS7f8HY31EBHO1G1o6LecopGSpMav1VCTVFkjsYdgw=;
	b=UrWsVas4r89akctKEkZazyuybrZiZPvrXQTDbsIiT6k8FZsBdc0ERqdH7h2DIBcN7F5j
	 8jcAtLJF68+jbUv72KY6qIxzxKyqHjcauIwfjVbhsbsjq6i1Ka7gfdbeVGnVGq+YG+sUW
	 pjQF7/g0dQMj9fJWlMNqg80/5FXVrn9uEFxM5+Oa6c0yEZAt/wi/6dyW6AVUwrVsTCt10
	 qM0JQJFDpNKsbJKQwTXMgWEQbdAMH0myyHj+BcG7eUTa6oJawOEj9WYz6S8uopWMg8QBU
	 q+Xaw8kPTzYgeg8/2GW2tEDmf/DM98DLYlgQ5nzBF/v1qDa3qgsRSzwes8MGcHvPhUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=LU9yM4iz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZxnUxdtk;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513FB606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=LU9yM4iz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZxnUxdtk
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 8BC3CEC041C
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 11:24:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Fri, 11 Dec 2026 11:24:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797006291; x=1797092691; bh=ylS7f8HY31
	EBHO1G1o6LecopGSpMav1VCTVFkjsYdgw=; b=LU9yM4izFi/nn1oCunPN4MPPyp
	/hNaf5qh/xLOZJ1dqI8hauPezq7Lvung/GLFNZIbAVyEXoabIaOg2jZsR/Ca/q4m
	YX0ZINdFijEnE2R4M0BQzAC6FKfVURq6/PIoot+OR9AiVMSB+Yuhouwl9DMucw8C
	5aXODcJCSKa4UtEoh7PErIOJc2poW7psk8CubuIDwFPTuUyvkhhtVQLSnqUm/jHA
	LWC7NfLJIh6lg7EyKR4fxJQ+7LIayag5btjnNMp6zhOD5H2mOfDN2X++fCt2qNLe
	vyH5YpsvWLf/F6pxWClM2VUKhsTIV3CnVUeNZenRt0pSlEEorLIjBq/7cy0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797006291; x=1797092691; bh=ylS7f8HY31EBHO1G1o6LecopGSpMav1VCTV
	FkjsYdgw=; b=ZxnUxdtkOf3D/2g2EG9BcPLBRTCnSVnBDxLWEO63GRFi0fj31y9
	sM/5WGB96g/I4ZknNS5mVbWxy3fXpQzz6MiKMeNpaxBmc7PzwU9zJPp2nYVghdhi
	RNNFahC3yJhF8PUGoSUU7Z1z6HDUcHXZBTy8l6p6Ec+Vau+21wZRBUNhpQqazvQR
	5cx2j5eLumLFAOXSj+GMvFFyoH5dy+mz8jOV08fW05IM1GFbbIApJ2FbDUemhWvy
	/G8yVd0rimc4DXipOd27cNtXI8qn2HSKLp8g+GtO1L+8z1+Zf2H+9ZN0G78lW+YL
	st8Brjk418yd1c4cT5NkfV9Zt1fTmFdexwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797006291; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eauYr8d8QhyoDlKwqELgOSEUDhBkxbMJo90WSJOKisSCafB
	NxMOik7/l8vO7oF14VUdFRXePHWaoTY7OEHmo29+q1TJ/+zjIULaTy3WQHLvzhhY
	rbklSQ5T9XGxseD5mQQtJBsATHgtYnOeNwPHeapShfwo/T7RJPBMXKp4toj6u4b8
	hOPZWTletudLMgK5i52ZJcs92xV8jy0bxdVLxKUVloa6SNdSzMKgfn1QX+BGIXrg
	oYZJgcxDK+Uc9HkMBGKeSRmvDVELI2NXOWtOlrYG0EBeJ+3aJwunnsn/FETTI4y6
	VWEgV7FStntT6Yo9Liof3P+YbUziqrJCW9HJt7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:vvpUWGVJLuZ35/9l2QAx8157G1ZeE1l6zIjDvsRk2QY=:jYwjdfFh6e+K9zgMugIhk3BgL/WbVbnX54Mko3WW7+4=;
X-ME-Sender: <xms:0yMca4vr-2ORDttFKZCED9JYKYCOwMMDU1IGV2VdUplrw3TNgTshtw>
    <xme:0yMca3sw1JRzR3uO2IbgDWZ8xqEk5u3fA0IcQp6aOOU9Z97l9tXZ0WVcxPZzQJYrA
    PDs_W4iu6FXNTg6riKDkuyyPIf5PkdImvzJdvR7XfZYJoaHQBQoNQ>
X-ME-Received: <xmr:0yMca2ACj0h4_uG2jjlJOwDoA6MdO3VLsaya0O26znJLtU8gjOOrr00W0YFw2ILe_5gua1F1G_6extrppi0DM3PeWb5oY60YxCKa>
X-ME-Proxy-Cause: dmFkZTEBFvFws6VyVVUePqPDANyyyG9UgyC2BBDv5n7MlDeg5Qq1jHgC1s29xuvQcxEFpG
    mdnPT25PFBe1WAO/9AdlK7Pt0WfydUeMVLTyNYJ9hNr6F+rGbvOyNcJKgzR+Y6kDSR0Iy0
    vQLQwy88K3r9yYlWjeZRYO7gAPrvqMblyw55B582i5RujEm1LmOZ3XREL2LK1WhQ4Uv4Bu
    YACOztA++sv/LicZ31HyPo2s+nWUF3jBEC5Ul+v76vdzZ3K0Mxnqaq6X6GEp9rK8nYR5fT
    MPeTCsS59/PWcvhQz9i/6y+BZvTazCdquQk0WJJQhh/2lGDUap1L69Z20dHzpQef1fwteO
    /dQbGHM3ffvtycGND62FxrlLCaxoQ2OfE5HSSa65j4rMSgVu7rb0UkulovoA2ITcPFpVLz
    IwEDgAOHCfHhWclbX3MOHz5MldqwXsWo1fRV9rIcMxZ+mUH2X3k3Mdse0xrngc7BmUuywl
    JbBDA0bxjrQq8p2yegEkdWCvOJGUuixvZcSNFs2dxEjgf184GDKMQAI3CnZ3ax+tXQf0P7
    Z15PtgTT4BGR6yol8HrFCnD9NWMHDxKcd50pXoa8dI6QG3xAuO7Seg+hWC5mAS964aOKB0
    hQa5sUi/PXAFpTaS6VtbfvoC32HNO2lrLKroLhuainUni/TF/DUU5uPFX/qA
X-ME-Proxy: <xmx:0yMcaxOxNWDsrrUqemit7TVbrIzT6LAWyPaZVVGZt1DHUPoX1m0OJA>
    <xmx:0yMca3xLLDNNCflgC6PHtRLVylcJW10pXijsbcV3hS7t02pL1NuoIA>
    <xmx:0yMca5XrSgYV7gkhKCN2ybGsckYPxRcvlOFIjCXSzvwBHi9_BD_vmw>
    <xmx:0yMcaxOIxNQ2TvoVVDta4oIlEFokYD66j8NTiXFujfEFPEVPULrA9A>
    <xmx:0yMca1UAh3LYtfrpkuA5VP6XEA79qdtAY_DbVNMj5XuKu24rPI5h4nx->
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 11:24:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Elia Pinto
 <gitter.spiros@gmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v4 2/3] tree-diff: keep saved base length as size_t in
 emit_path()
In-Reply-To: <7e8240ba4a0149b570533854e685ab96b80adacf.1796918733.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Thu, 10 Dec 2026
	16:05:32 +0000")
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
	<7e8240ba4a0149b570533854e685ab96b80adacf.1796918733.git.gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 01:24:49 +0900
Message-ID: <xmqqfqw3aipa.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> emit_path() saves the base path's length before appending an entry's
> name and restores it via strbuf_setlen(). With entry paths longer than
> INT_MAX now preserved, a directory name of 2^31 bytes or more can
> make the saved int length wrap negative and sign-extend to a huge
> size_t, aborting with "BUG: strbuf_setlen() beyond buffer" instead of
> failing cleanly. Store the saved length as size_t, matching the
> strbuf's length type.

One small wording nit.  Unlike index operations, tree-diff uses
combine_diff_path_new() with size_t path_len and does not reject entries
longer than INT_MAX, so avoiding the BUG() allows the diff to proceed
cleanly rather than "failing cleanly".

> diff --git a/tree-diff.c b/tree-diff.c
> index 38ac465666..2ffd1d1275 100644
> --- a/tree-diff.c
> +++ b/tree-diff.c
> @@ -209,7 +209,7 @@ static void emit_path(struct combine_diff_path ***tail,
>  	const char *path;
>  	const struct object_id *oid;
>  	size_t pathlen;
> -	int old_baselen = base->len;
> +	size_t old_baselen = base->len;
>  	int i, isdir, recurse = 0, emitthis = 1;
>  
>  	/* at least something has to be valid */

When emit_path() recurses via ll_diff_tree_paths() into a directory
whose name is in the [2^31, 2^32 - 1] range, base->len enters the
recursive call with bit 31 set, so saving it in an int wraps negative
and makes strbuf_setlen() hit BUG("strbuf_setlen() beyond buffer").

Using size_t for old_baselen matches strbuf's '.len' and fixes all three
strbuf_setlen() restore points in emit_path().

Looking good.
