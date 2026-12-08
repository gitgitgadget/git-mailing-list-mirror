Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688209;
	b=W/jZTYNLyOrFxku/wj3l9Tq3lzcQs5qub7cW+CHKWH6tDlmL3ibGq51Ge16QGxVAqGjn
	 z3dqV5x2M+xK9UZaIqSSyodBYRUnYSDTK73bSNqg4GQUIvTeWXFIuIwGenWNyaA4rHcFa
	 2KK1HKYWH5C8tjxDr6nkrgmaYb43yip0Bp/QdSm87NfAQ6uFBWxiY6otrMKemDjk8kWbd
	 XTb5MrRhxNkXtfflAD7/eHTJFkArRMm5w2Eswqh4lHz9cehlHtwhv9CBqHraFxgek+vhg
	 JQ7j3qI4i6wi089f9G/iDnovFdOzMdUr8rwvDzzovzfexHmIpazuJ8DqyUiboMqoYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688209;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=BIkD/AmlaXn5OG//NU35Ny10rwx6sgMTNucp335JOsA=;
	b=QKFd9pEqAJ92KqpvCb6VsET6FraQ/bAbo7eqyTg5GhjuqLaFU3lJygDRjNEyYBxWBe1J
	 tx+x0CYwlWvA0+xzVM67nXcD03m7zsiZ9cI16A7k1a7nYJ7lVzUqrNOFjg/vM+352JFON
	 YXDgBySjMBgMPrS+cmFa2lQmC+IbijYqpI4LQksiDI5n0NtlqYVFGMjZ94XNr4day8z0Z
	 ubcbdhgoAMgQRuQZ3dkRNrg4CbSPc3JGX00Uev9p8g4Y3nQnK34iJkgOEVSxRg/OROZtX
	 AxJlUH+9SXCRk18DmZA6eKIVp6ruX65rJWU2FolzPp97TK7Cfiv1CC7k12AKle0S2Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rX0p3u6n;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jyfWf40b;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4464C606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 00:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4464C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rX0p3u6n;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jyfWf40b
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7F4FD1400085
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:03:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 19:03:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796688208; x=1796774608; bh=BIkD/AmlaX
	n5OG//NU35Ny10rwx6sgMTNucp335JOsA=; b=rX0p3u6nq0zBau1Di5/QwFLOg8
	+8yrnxoc1drnR1jSYu2XgpsXtufGIuEYY5/+m+2nvOoH65hsQuri/A8WPk6S+n8X
	YSdddOYk8gvvsrz9YNP6PjRetI3QOL2XDP31qUq1AhmaIVlFR5xZHCv3nVHtpoUb
	YbJYmd+8OVmZKl8Z0Cc48pxXK8Kf89WESI3s5JQcygJzUrGbs5vqUmm6fP8rxDyp
	Vd3hHufo3HmaC7n2d+iN7jf5Bp2WIZ8sPlpKS9nMfAYJ+PdO4kO46KxqwJTwfwH6
	urOgoaaHI0G3vzPH5c++ZDX4nP6n3w/s8c5Og9/j6UVnu781naL7zqms+t5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796688208; x=1796774608; bh=BIkD/AmlaXn5OG//NU35Ny10rwx6sgMTNuc
	p335JOsA=; b=jyfWf40b3774/eLMEfBiW9ztc3vk2W8bFuEhagOservPCYKjqM4
	FhC7BUGr7E7Urvr35xqSez8TlrSSj1rpQFWjWumG8W7RJ5aW5613CE6MVA7qCmg1
	hf7GcrUW0IZagWxKIo/JLHVQL+wE3Jny4lL40NEZemieYMmwOe6GDQa0BAnXFNjQ
	RvdxsNVphhbUDJS+Tr1g0dfG91SczJ2hDjK+3P4aRwZay+Idb2n3l/TnYcsfdfje
	VNGV2Dl767zqtXBBwYoKL7S/HM3OgThYloCVkNX7kE7ewLih3txnq1np564ZzoLw
	eURvtR+b4Bc+Rc3PbqSNXvhuqnKbVJs3ArQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796688208; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Msf5YFaL7CP9M3apa6+DSVAK9GqIweHwLEYmTz05zADkNWf
	hFzqI2v4j1UB/fbnBeGnlUd77X4w0Yz3+ohHtT/G5YmLYxR7qw+FVzI/FsiDMSp8
	EUjYJOnTm4gtBl4sd6Z0YFk3ffT15drORjmluvPon8XMsvo8qY//ItCHc7GwV/RC
	U3Q8YTrav0fIVUwsi32vTGPfbL6CqAjSI4DHoNBbhm6jfua2xfw7VGKjuTaI1whb
	rkRTYKwK07V9sfeI6vIUCqcMc7xPgRDSelh70/MmoO2bPua6b+Tnl0lwvHZTOaPV
	sQBeIe4XBkGbgkN1hrExJ1oA/CKd+hfVPxEkMXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2yfZPnr7Gf9jZGDrUGNroqVQSlb8JnVUG0lfdoPFecU=:QqK078V2wVT8zjcXL1iaMMCJuK6DPnzRiwZoCmAXbJI=;
X-ME-Sender: <xms:UEkXa_AUdjVOoQr-pakGmR8OVYHdUzd2Pm2A2lpr1jtt5rOV_I71CQ>
    <xme:UEkXa8-BKPnXbRoK4-eu8HoWkweDmPz4eon84iBaNOKNE_gBQ1a1MCgxP5JalOiU6
    y4bvg29xSOeqkgdyDe9qTU4QC2_dzL40cO31x3eXJmFevOjuy2Zww>
X-ME-Received: <xmr:UEkXa39HMdz4ki5STOmSejxHtLLla2D4hbGmq_lqT9NdbWT_mFEKnm3ONv9uo2eNgRzg0vwVoTJCkc-eJ-ZoToGVR5y6tvPVD0wn>
X-ME-Proxy-Cause: dmFkZTF96SPyz1jKgYc6N0O0afnaLDNE5BIjMvRXIC8M/s1g6zoE3jJxQTIDtQ68fdOo1j
    sv1ez8u0g/R4VZGy3tLAAvJAjvjjf7J64fXQ6N/Nwc7hd/50d1DETg+cJN0WADxvJeJVgp
    ULdfwHv8Ku3r5nCIjOmnSyf+aUpq4LRFbEr6icwvcRbDrbQ39bEOc5P8m11qfPaH+NkYSE
    8OOkXvJVESNPDRAaldjCqxEql8RGJwRPcdbqX1o0/aaULvy+d9ZUeD+0YT+xGXfmW72M9a
    sDM2rmnAcQJDCOOLgIY9Pf9yhE8KKbxuFPSGcTbOCEOegHjTpu9ErbZI+W2tngMLQFXRa9
    j4IdoiJo41SxGNq69YbOzYZkcIGCbakF05Y6bCTYCHtOlS0ARkfaGjcDBOPf1VAL6QOTZ+
    o9l3EJJxO1Bda1LP/17MxntJgFrQ+DjO0xKenzu13m1PbbgL0qSUvSh9TOaEAgI95iWbzw
    xnJz9himYWLZDZZLpwdiUJwGjwoD7ZNZROoZSz0oCUFXlF8H60Qol9mOJGf5E3WgU6BXZj
    l/JZlDftF8MV51hNKenrSUTBtmkpMJjedtlwXsf5BOP24MDUlAgmtP5xetEjMOqSflHwCQ
    aTiNVViV1twoe71ZgpUbnLmgCfedAbmU2SCdIQNLRg7AX5MmbDglUPpx/9XA
X-ME-Proxy: <xmx:UEkXa7cOFvtUIfFGc8ZXIE7oV5Aai-1eiFCuw01yVoOz84aUOnpdgQ>
    <xmx:UEkXa4EpsmaJjxvf44GUWtFZf-D91KG_5KM_HnBrVTAK8_QsaxYD0w>
    <xmx:UEkXaxcTo_b2UHAOKb2Fni3KzSUB4FYL6A8mh7UnlAnIi7R4zUuPgg>
    <xmx:UEkXa6HUnH_JeFotXomQBcuI0B63Lnb2YvN51psdzG0fyqGXjgxQdw>
    <xmx:UEkXa8_kLcHD42R-JKQRDvvrplOXgDRx_jo1Ty5u7jns-YTS_OjCEMiv>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 19:03:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH] ls-files: clarify what --error-unmatch matches
In-Reply-To: <CAFsHQ-bMu=9X=j7m3rDm6y6Ax4hxN4vYV2eUoh1F9Lx5HebpVA@mail.gmail.com>
	(Christian Sagstetter's message of "Thu, 3 Dec 2026 05:41:16 -0800")
References: <CAFsHQ-bMu=9X=j7m3rDm6y6Ax4hxN4vYV2eUoh1F9Lx5HebpVA@mail.gmail.com>
Date: Tue, 08 Dec 2026 09:03:26 +0900
Message-ID: <xmqq1p7s1vw1.fsf@gitster.g>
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

The very early versions of ls-files were without elaborate set of
selectors, so "if it does not exist in the index" was a common, easy to
explian, and reasonable way to explain when the command errors out in
order to catch mistyped pathspec elements.

We no longer live in such a simplistic world.  As the spirit of the
option is "Tell me if one or more pathspec elements did not hit
anything, as that is likely to be a typo", it is a reasonable way to
explain the error condition as "matches no selected path".

> Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
> ---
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

This is a good end-user facing explanation.

>  --with-tree=<tree-ish>::
>  	When using --error-unmatch to expand the user supplied
> diff --git a/builtin/ls-files.c b/builtin/ls-files.c
> index b044520f9e..af403b3f5e 100644
> --- a/builtin/ls-files.c
> +++ b/builtin/ls-files.c
> @@ -651,7 +651,7 @@ int cmd_ls_files(int argc,
>  		OPT_BOOL(0, "recurse-submodules", &recurse_submodules,
>  			N_("recurse through submodules")),
>  		OPT_BOOL(0, "error-unmatch", &error_unmatch,
> -			N_("if any <file> is not in the index, treat this as an error")),
> +			N_("report an error if any pathspec matches no selected path")),

The term 'pathspec' is always singular and refers to a collection of
pathspec elements.  We want to error on pathspec elements that did *not*
contribute to the path selection.  So it would be more accurate to say
"any pathspec element matches ..."

But I do not think ls-files documentation or help text reveals to the
end-user that the path-looking things they type on the command line are
pathspec elements.

The usage string begins with "git ls-files [<options>] [<file>...]", and
neither "git ls-files -h" nor Documentation/git-ls-files.adoc uses the
term "pathspec" in user-facing text.  Writing

    N_("report an error if any <file> matches no selected path")

would keep the short help consistent with the usage string and the
manual page.




The term 'pathspec' is always a singular and refers to a collection of
pathspec elements.  We want to error on pathspec elements that did *not*
contribute to the path selection.  So it would be more accurate to say
"any pathspec element matches ..."

But I do not think ls-files documentation or help text reveals to the
end-user that the path-looking things they type on the command line are
pathspec elements.  Instead, as you can see in the message before your
patch, <file> is used throughout the documentation, I think.

The usage string begins with "git ls-files [<options>] [<file>...]", and
neither "git ls-files -h" nor Documentation/git-ls-files.adoc uses the
term "pathspec" in user-facing text.  Writing

    N_("report an error if any <file> matches no selected path")

would keep the short help consistent with the usage string and the
manual page.
