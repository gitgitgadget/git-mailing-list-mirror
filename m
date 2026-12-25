Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174127;
	b=MDYgDucPuyNzyoKLQxmghFFh2DrkJHhrYPIS5bcimJHaqy+Uz2BpH7prprDPpf6q9qQx
	 dW3fGPAAsHtpuWW8cU5JGZkYrmmbrC1st7XCJk52uutkJoNG7DRvkWapEVS7WYq1Bb+12
	 WKPyvXf6b4r6PR9H7C3ItUPhEf7DfXn414vf/HvcpDdbDrVKV8AC9BRAcKOYOSMU+ItA+
	 8kX48W1wZiu6Jjg07Q9h5fyzgJZQ8Q61e9slQX7jKh8KWdG2BEzsXS5PMnciUFVHS7ZzX
	 YfA1WYOuI6BlI1zu3kBdK+HzC06Hfkj98wnzqC10UdVDeMSFKXlpM6rSIYcKK0GSMFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174127;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:X-Gnus-Delayed:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=jsoaTeiaJj08ip8ZmQn1yLHd9+0nJTYWMQ8421fCzYQ=;
	b=e6W9EWrQOekZIIElpWSPl+mB5/Nqydm432dEFmeaNKTfidSrPKmKObp8befOIxHRZq5c
	 4clxvb/cccRxo3mREupTA9PmnRDD15lotokfkICbzUww5wwt5ejEcVb1darOESag0djCD
	 lFHs4dcZJC1FNxpkLtyrQWQuNM04Yv5c39LMphBc9Zih/6qX+rL56gceKzpwGr4CBDSP6
	 yNYKbJENv1QsywLcjCf2KCQBAslP1KfscB4a3VYclEhza3pESyCW9ZFADd/AjYanZiJ+W
	 zlXeGfcdYUVOY0lHe61rkeebSr/7telDoejUQK1o9G9HbTEhDzS+jChaqDJzYpINF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eH2UA4J9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DZqS7PDC;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2483A606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 04:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2483A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eH2UA4J9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DZqS7PDC
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7D39C7A013D
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 23:48:46 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Thu, 24 Dec 2026 23:48:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798174126; x=1798260526; bh=jsoaTeiaJj
	08ip8ZmQn1yLHd9+0nJTYWMQ8421fCzYQ=; b=eH2UA4J90S4TlhI4SEY6HckKj8
	pJv78YeUHvAF9goh9KTqrTzRAPyDA26xH5L+5hfCdZTEGvMpjUmPW29Pofgrhp9/
	CAOUlFSn2jfe6qyCdXvZHfrP46L5p30uNUVZM8pBgwFLTP/dvPv3DPr31iPgUJs/
	t6hXJEx1iJmdp8eMlrxfo664irq4fDiT2WEPmNxkjq+fFNcd2dfNAo/LPDTco4Rd
	Og5aodA34Bn6HcXA5FV2003eg0B4tBMmNMLG1bDv4AL81/qQUERyWkQcNrCci6dQ
	+oBZVRGyy0Be8aszjiPzcL3/VubjeE/ydWV1UAqij9Mqalnv6eiwuog4AVng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798174126; x=1798260526; bh=jsoaTeiaJj08ip8ZmQn1yLHd9+0nJTYWMQ8
	421fCzYQ=; b=DZqS7PDCfwcPupAWrBSGnzvt8rUvdErSo3eU/fNzPG8i6lezqXM
	9Vnd1nSPu2MeXz0O5ViVrCTM4eYghvbYGekcohdefvhynBRMY8GhVYvC0lc8rubN
	KdExj5lxW3mebJsOxJHo5spoGUpzYQcnOXR6g0nwcRI5ZBqNk+d5kOzctiRYxBHo
	m+rh0HDD5l3BrEpSu9zVN5zAyvsQdMJOINjgPmFaH0f/tnBXubRrSrIPtsCEu3bO
	p6o1BJn9rXFV1Y4BdG0RfAV9jFWeR2IuzCutjwBIp28HrNGn/a7GXu6V4Z6JOZnA
	Q7geMzBGuJQWU35IpqWHua1HVdTxjaKcZ9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798174126; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:JcFIZJnUKONcdtN336DTf1d/a8pKdSHsPUFtFRXRZ2fXhli
	42pAaSpJidAXmLnu3YqbuPwiAQhs0gpLpfHPWkoBDjdf5Yld5WM27M4nhb3mAd+R
	p2mRSHihiEEgWbee4ueIgcqnbpdLU/Si1KnTRdZPUjiu8glrCXEde+VKfgdXw3Xs
	uNaG2yeVBI/HspZ4HZqyPDvMfcVZ+OFuiAd1TF3PHZLuiGu1baT8iD4eKEp9/6+u
	4yQJi6GmMxKuGncRd474f9RKcqM2qpm+A+W6cA7N1UwWs004Kj28PTVVpdjDu409
	ZP13728k058z8kPqZuRn0souYhjtoaDltcAFs6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/QgfmdZVHL1qTXxzwVPJ0TT/9n4F06CGLYOqWFxZqQc=:j+Dr1mLTGO8nRjMZysgxJOpxoCxEkNP3ysFo0rXH7D0=;
X-ME-Sender: <xms:rvUtazNqgYy3izisPNx1q9bgZHe3peIy081-hXKOGmghTTUHpCpARw>
    <xme:rvUta0_Ktpw_y4aHq3FSvSFksz-tyNaxZKj857Vl8q_n7xCdn9SXY-EK1uub6a-Ij
    ETrYvWGuo5tS76cD9zDlB2YiScEZVmZ2bUr6KlVLlHdQrrlGDOiHQ>
X-ME-Received: <xmr:rvUta3QrVWSYY-tKabeK_n8YFz0UFpczS0Kd8sp_laLVuPX6tuztDT51mArRcoi2TUIEr-abj_SiNAShhwYBZ6NjeAkUcI1UeA>
X-ME-Proxy-Cause: dmFkZTGWtQFaDPWUybf1PJkuzRBoiTSu7MQZkmWfPfEeIAAF0LO4+gTya/mwYEs+0ueo3P
    uNZeuIJKTwBsrD3HxmQXdz5MqdZf7CLefk13NqxOX/z7echAB2a/nAWZlRJLiP0Bzav1Oq
    FIKxHWPvnhEDWDh7cDpAggqO3FcXy3nCab/kFjHULA1KtHSPZqmdxJcdYs7PsJccprtMt2
    TeNRNz4ZSZM1PG61qI9lYpGVXnlfV51N09KSjv3twZ149l57nllhSRSLkR50I7vEABJpVX
    dDwSCNwuzntUho3Bt4MMF7oEvGWneS037g8sMZRIh8JxrQQ63AvPjDRj+u0psDw0zS1sjE
    ts2hFs+qGED8DhfcVUVdnsXpKJZpgIWUDmKiYrlAMT39tIGUUPyiEjRXJFCoEcri+AplzX
    uikl7cqG/Yt2D23xoGtkZD9pXmU91juYaqZj44yBKOAh6KWHKIO95LsAPW5Bjn2A/DH7ld
    QTsaZ57lTvnKDk5wVo11iSju0nX4tFCuvLFggforfQQV23vLtzlVN4itL/Q43UCGKFBr2L
    PLqFFi6enG7QD0uwnzpSE3RHvZ7ISJHZSaPrT9J24ufbTR+8K4GX4fqIo8UnXQH7uoiuAe
    KCKD/W5JRWquwSSp9NXdo7nxxgzzQ5qcAaxPkQweIS3UGTTGFfUBMCXbsVYA
X-ME-Proxy: <xmx:rvUta2nGXb2Escvv_6AIWqee8GqyOFzIwomgPCv2o5w8KBRhcKrI_g>
    <xmx:rvUta3QGPYXKt8dMV1GfvF49z03eJE5acSa8mFl2s3cXm8D6UA6X5Q>
    <xmx:rvUta0NFTmg8vRFINm3ng6Iwn87gbfYHJnxXQiQA16_NA_yDrfe2Dg>
    <xmx:rvUtawXDPDdmstjRwm9d9V-_hCn0dn8EKMXgVLLSTC5lBSuCA405Fg>
    <xmx:rvUta6yq4dCFQ3JhyqPq96X9sObwdQi4MzPShcjsKB-pmMhSSb42Xt0f>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 23:48:45 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aaron Fareed <aaron.fareed@gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
In-Reply-To: <pull.2394.git.1798023498629.gitgitgadget@gmail.com> (Aaron
	Fareed via GitGitGadget's message of "Wed, 23 Dec 2026 10:58:18
	+0000")
References: <pull.2394.git.1798023498629.gitgitgadget@gmail.com>
X-Gnus-Delayed: Sun, 27 Dec 2026 10:16:01 +0900
Date: Fri, 25 Dec 2026 13:48:44 +0900
Message-ID: <xmqqsdzm2cer.fsf@gitster.g>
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

"Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Aaron Fareed <aaron.fareed@gmail.com>
>
> When adding `git-psuh` to `command-list.txt`,
> the tutorial requires spaces to align and separate attributes.
>
> If tabs are used between `mainporcelain` and `info`, the build script treats
> `mainporcelain<tab><tab>info`as one single category name, generating that
> broken `#define` and redefining `CAT_mainporcelain`.

Please decribe where exactly the breakage happens.  I think it is in
category_list function in tools/generate-cmdlist.sh that uses a rather
inefficient pipeline to parse each line (which may want to be corrrected
regardless, but that is a totally separate issue).

I have to wonder if a better and less error prone solution is to fix
that parser instead, so that an input file, which looks perfectly good
when printed on a piece of paper, should just work correctly as
expected.

If we decide that it is OK to keep the error-prone file format as-is,
the proposed solution looks ok to me, but *grumble*...

> The example snippet in `MyFirstContribution.adoc` actually has two tabs
> between mainporcelain and info even though the sentence right above it
> tells you to use spaces.
>
> Replace the tabs in the `git-psuh` example with spaces so it matches the
> surrounding entries.
>
> Signed-off-by: Aaron Fareed <aaron.fareed@gmail.com>
> ---
>     MyFirstContribution: fix tabs in command-list.txt
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2394%2Faaron-fareed%2Fdoc-psuh-command-list-spaces-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2394/aaron-fareed/doc-psuh-command-list-spaces-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2394
>
>  Documentation/MyFirstContribution.adoc | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/MyFirstContribution.adoc b/Documentation/MyFirstContribution.adoc
> index 6603c7127b..5029db0616 100644
> --- a/Documentation/MyFirstContribution.adoc
> +++ b/Documentation/MyFirstContribution.adoc
> @@ -630,7 +630,7 @@ align and delineate them:
>  
>  ----
>  git-prune-packed                        plumbingmanipulators
> -git-psuh                                mainporcelain		info
> +git-psuh                                mainporcelain           info
>  git-pull                                mainporcelain           remote
>  git-push                                mainporcelain           remote
>  ----
>
> base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
