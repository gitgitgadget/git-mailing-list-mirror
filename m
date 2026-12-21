Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841688;
	b=aCOwuvSrxW03NBXZcSZk/Fe4vXUUMV0+SrgBZN5rMKD0x7pHnegErWYESuryFUWadllu
	 n1XR3NGwykW9l/eeMl0oP1VsXu3GteMRr2CVVPmjI4mY1JL3cfi7WBk3lWm1fqbUV0wuG
	 NGFYhFFJC2+XqKgXv/HU+u+fmKY06hiBg7kfj5pGImj+PGpdDYGD1cmdgQDJJNo/4iMjM
	 qKGauT+G2lhV5Z7JiZypCLhbxolBEIxsJIJYRs3ke/stEn8RHjLJzzGTF57qd+pkdqnYK
	 S9dPsJZ1hon9qcrj4VSOdWiJkTIZwzkur6/PCw6egX6XZsP+SRcH8XKW29iWlrzNY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841688;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yPsotuonefZKmQ4wfwLxJREJYSLt2/r9QWEnIf4N0m8=;
	b=N+wzC6HTn/InIWmE4dwDkUgg6hL+A3xzH08BJzleVmlbcmNmgXqy849mNK88T+dLk35H
	 MvFFSPI2kkuMxKyrrmVMs849Q9kiVXVI6WtIZJduzWQELtWRB8C6bEuNfX/yN7BBv3dqu
	 gr8r5NvfLZtJARvWX+Q89PRK4Wj7bW5DHtx6aSAVaYPVIjrX0SFfb6R3kreAZXiOdugbr
	 FOJBs5laWIQMQ55pEKHqGQaqAlKEtLfqrmYZ82XQ74q8I+mTjWK7tBau/DkZ5WECzC8Z8
	 +XvVhpCCr2tyS7D9yUVy4dF5HD+5iVFQ6g3/JzIPBLFESBEswXEeGVafGHPbSQ1Gs6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JZApPxju;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fIbESACX;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE29606A685
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE29606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=JZApPxju;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fIbESACX
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8E8BD140048D
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:28:07 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 03:28:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797841687; x=1797928087; bh=yPsotuonef
	ZKmQ4wfwLxJREJYSLt2/r9QWEnIf4N0m8=; b=JZApPxjuBM7kkxWcB0IwS9AYCF
	y+tO90d7GoQnNBDMcpQZTh/Zb1ukrNIlqeBcocxAPgX9c0LgpUH735lpRUmeTdG/
	PVezx19FCKOgUKFzV9SDPG/dKTfAftMrHrTmv0OkwXseJ2TwccDxp7I3g+s6d8hx
	dqUS7r6KGiUvhmCd1zb0XzFeQybuErCUfRXIc8Gc2G5tj9MQwfEgdeS1msg6/g3n
	x8FZye0QU7LVi51+Q5AdLM3xjr/Ca9kft1xrunGI6Cg/z+eSuIon1PqnqIFMNzud
	Mn+gXpfOiuVblios4t7uv0LgH4yy5Sq3H7wroS/G+tP0MWoBBhNdvsmROcIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797841687; x=1797928087; bh=yPsotuonefZKmQ4wfwLxJREJYSLt2/r9QWE
	nIf4N0m8=; b=fIbESACXT2qCm+ezrdhVyUu/8l+9HM8MAfZ3kxwEMIqLiOj+Cw8
	4z+pAnX9mTB0l1OwZAdH/Q9tNdJivPflXV1VTJi5d9uTuiY6tpnPOFFjl61Zn/le
	IAK4MW/pFkNOiPHyYo2SiERAePo0b/QdaHvAS2Y4p89lIocoLj5B17ts9ytakm5p
	HFBG08LR8hkgvVOuHdm7jljSW+I2IHce2kZ+qL73yroQng6LYJhCITMVKqoDDRaI
	wGtvb+4hvGglvhNEoPqbcXECsEn8pRYMJjeJF8QnZKMxYpRt5/XErw3Cr9EcxXTv
	XV9fnKTZdi+yLJt22FJ45Aka2IWz4dyRtRw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797841687; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:r8v5kz0oRFJG1qDrZ2JpAU7mlbAd5mtr8NoTOU36hWYNynR
	XjNBroL+P02RrX/9yKsa6aU5foQ4cgrV6XlSOjRsyhZpHncmofxbEkKrxQljHV/H
	0SRYx4CGuibDe6yeewFVSkDAkTgHEnGFNtpJHqz1fyh3rUtkslX7HfgXuAUAxNWS
	Ded3p3bX09uISm1b6GS8HvaI6Kr35Q2fBDQdGJQp4ywjo5jNhpUDVy84n4LM1h95
	WdFQ1twc/vDeb2fCUT7W/8U8i254KYOUuORS5Qqhm183tcy2s9ftKMRql85phNav
	0oLTKu6LTd4OOIq4PfNJMEJc/IyEGpm+JFyzUCw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1Bqql6E7ramu4F33OofvqIjlfK69EpUwxVBTz3bpF3M=:cxMzimCzuXRBX24jGiftVcYqShteitj0ihgmzJuE1bw=;
X-ME-Sender: <xms:F-Moa3OKem36At5aY08vL9gQZd7ugfQjqrzY_uX69gpdNepu2W819A>
    <xme:F-Moa40rwSxuuXuOaLeL5wDA8NmcyS-gKPm09IqXpgCj8mHmQqh-3MATYbc9Q5qL1
    lL9b5i_QoC92-hfs1mCqFpzGbK4T5Mq0tkeEkRyGZA9gnkOOQ_rcsI>
X-ME-Received: <xmr:F-Moa-nLbqpdZbpYDOLCmaQcYP4hU-vElX5fUXCRWUQFVRMbAKi39d7DS82BhjNwG3xRpDDSqGwNGlj7UHfW4r4IK_kuSkl5Hg>
X-ME-Proxy-Cause: dmFkZTEHgjp+3wd3MFtZWW4VXPfpOktTczwV1tK+jr6v9Myd+Qgst6ua6u9TgHRCYxWCxC
    CdpqIak4WCM1IEX9+bfQoVPiD8aPUX+yKcwlafFz4FEEGUKJQOcUJWSPJefstS0El2IuxM
    Txxgp/MNFjpdx8oadhRhAvLTFvlTtXiB8MIYzmaCsXTAB1x6fjLprL4dxrDKopwHHB8v5l
    n1NgS4eNfoIdEAsXNRndVAH0zfg/jdEJcGa0azK7ZV7+zFLkD4ly251x+b1t/p/DCbcsVy
    /SPzVC0/DCsYiskAQRqkH1I6KDwZLMz6IVcg4cBQan2Zb3c5IBOJkVk8JrIfEI73a41QAA
    gcysp/PhjjEhZRBkmTxy0rYXQcNkjFIGjfqDRkfAwC2QaugqiMzqLJlrEZf3XSQG/d8QSC
    Jb5ON1sIt40vLkqymZe8VmEjGkjTS5iRwe4KSba76aLo6az23q++7wGUwAOvuGkdN3/nlr
    poJVk2WrVO2la3hkX61DMu+ddyBIlUj+Mk/GrOiToV9Pc7TkxTvOjDCvzZaOccFq2oPFos
    roO/r7JocFCRBkHD29tWVB0wnFNsTIHucgh5To+jv3YLSsf/hgsn6AUzZ+TkVRfGbs+Vd7
    rQ8HUfDL+dQ9xHGaJYyZI99W75x6UefouEClbQ+habkcpwmJFNKKNatS563Q
X-ME-Proxy: <xmx:F-Moa3VSzaqGzEkTMYJSPtzawCNzah52EH3Vev3QnFaHcZkErLuf5w>
    <xmx:F-Moa8v2cuALszPKc-2TmZ1bSzDkBl8hpy8MSsOGi6AJ_oj_rfp97w>
    <xmx:F-MoaybQzWtBD41g5CHBc_6xCVnzy8ZQ5r88tghIFF8VHjCLdx1HAg>
    <xmx:F-MoazUM5fz7D65JxdATWtiWWCsKPWZirdllVJZ_XVtM6QDwBjqHQw>
    <xmx:F-Moa5xEn4TBH7RFENtC1lCiCJNNySWVKIj9aPVo97jSqwcb87nWuIZD>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:28:06 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v2 4/4] rm: stage .gitmodules removal on --cached
In-Reply-To: <78184163313a544b76afa8568b8f7d2160f077ae.1797355022.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Tue, 15 Dec 2026
	17:17:02 +0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
	<78184163313a544b76afa8568b8f7d2160f077ae.1797355022.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 17:28:05 +0900
Message-ID: <xmqqmrpzdomi.fsf@gitster.g>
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
> 'git rm --cached <submodule>' skipped updating .gitmodules altogether,
> because remove_path_from_gitmodules() edits the working tree file,
> which --cached must leave alone.  Use the new
> remove_path_from_gitmodules_in_index() instead, so that the section of
> the removed submodule is dropped from the .gitmodules blob staged in
> the index and the index stays self-consistent: it no longer declares a
> submodule whose gitlink has just been unstaged.  Both the submodule's
> working tree and the working tree .gitmodules file are left untouched,
> and the command now also works without a working tree, e.g. in a bare
> repository, instead of silently leaving the staged section behind.
>
> Update git-rm(1) and t3600-rm.sh accordingly: cover the no-working
> tree case with a test that runs the command in a bare repository, and

"no-working-tree case", probably.

> diff --git a/builtin/rm.c b/builtin/rm.c
> index 081d0bc375..c3e092f7e1 100644
> --- a/builtin/rm.c
> +++ b/builtin/rm.c
> @@ -410,7 +410,14 @@ int cmd_rm(int argc,
>  	 * by then we've already committed ourselves and can't fail
>  	 * in the middle)
>  	 */
> -	if (!index_only) {
> +	if (index_only) {
> +		for (i = 0; i < list.nr; i++) {
> +			if (list.entry[i].is_submodule)
> +				remove_path_from_gitmodules_in_index(
> +					the_repository->index,
> +					list.entry[i].name);
> +		}
> +	} else {

Hmph, something seems seriously broken here.  The loop building 'list'
earlier in builtin/rm.c currently reads

        list.entry[list.nr].name = xstrdup(ce->name);
        list.entry[list.nr].is_submodule = S_ISGITLINK(ce->ce_mode);
        if (list.entry[list.nr++].is_submodule &&
            !is_staging_gitmodules_ok(the_repository->index))
                die(_("please stage your changes to .gitmodules..."));

The check for is_staging_gitmodules_ok() exists because the non-cached
path edited '.gitmodules' in the working tree and then called
stage_updated_gitmodules(), which would accidentally stage any unstaged
user changes in '.gitmodules'.  Now, under '--cached' (index_only),
remove_path_from_gitmodules_in_index() never touches or stages the
working tree '.gitmodules'.

Leaving is_staging_gitmodules_ok() active when index_only is set breaks
two normal workflows.

 (1) Imagine that a repository has two submodules, sub1 and sub2, and
     the user runs "git rm --cached sub1" followed by "git rm --cached
     sub2".  The first command updates '.gitmodules' in the index with
     zeroed stat data while leaving the working tree '.gitmodules'
     untouched (still containing sub1).  On the second command,
     is_staging_gitmodules_ok() stats the untouched working tree
     '.gitmodules', sees via ie_modified() that its contents differ from
     the index, and dies with "fatal: please stage your changes to
     .gitmodules or stash them to proceed".  Following that advice with
     "git add .gitmodules" would even undo the removal of sub1 from the
     index.

 (2) If the user already has any unstaged edits in the working tree
     '.gitmodules', "git rm --cached sub1" refuses to run at all, even
     though '--cached' should only care about what is in the index.

