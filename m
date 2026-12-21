Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842286;
	b=YvQ/11qV7vBt7iOcPkNSuGSZ5uo/xazHwSva+Ujhtnm6STX/NiyPUPjaa1S77hOAk56z
	 WWprShXPFIsI1Xb7DbFAG95olAWsGhshmQ8xCK2J6q3frrwVlbf3JGB1zcMxoeZZ4vA5v
	 G08BRha/FhnWCQ3YWnlUEGpEo75y000NIbg2YnkMRIEUTFPKPEl2Nmwgtj2jAY3NGWMo/
	 qGUOrdBuG0rc+cxFCRs/d2RC11eK88TN9gK4i1egOstsLkhkVEVANR4JdWFdT3XdM/EXy
	 1V6jb7HlGAtDTBZkM8Y2HDAWBLlBdd+pq9rts0swsaxasmVMl+n4r6vHKLGy8uWI5MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=2LlexZ63oyz7+IWJEq6z32ffp0swk9W8nCJMOvN6Hu0=;
	b=1ziDs7ZMxwmFEHZBdOkYnx8STC1EUc89VD18LkiAf3A0AzdT7SU24BVgjE4lrbPHlOge
	 N9ZDAY6HzyBnScQBapUH5eUKJA7rpAuJsRxM29hU0zB4xAB0P1BnnwsdXqcWpGnNSnTEX
	 mTXOcdnPoFuxzghLHLicVHP7uaoVW+/ac0eLyoxpKLjP924daBfoAr/zZxQ3DvCMvVYq2
	 t8jv8zKp95m/RpjlNExqP7xWDZ1C85Xakxjl7nB/LWV5Pk8fEL+Gz6OxULtOHrwMCEmeA
	 T1RwEItIQoSm1o2D/ka6LNblINmEaZVdw2/IWE5mYQWvdpDscRKDomZ4fR2pe0BrjWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=J9LdB8Ji;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OdFKlmy1;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624AA606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=J9LdB8Ji;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OdFKlmy1
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 7EB3AEC0667
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:38:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Mon, 21 Dec 2026 03:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797842285; x=1797928685; bh=2LlexZ63oy
	z7+IWJEq6z32ffp0swk9W8nCJMOvN6Hu0=; b=J9LdB8JiWRpuSqophrAHExM1fM
	rSv6vRMwx5Y4zNuxSwTDqMCz/x7hSSZ47BAuwLYhr7qtN8hItQM5gDLgw845m3r2
	C5M7lhNUQgpfEt3Fp3DBWeBkYtUD6HRbCmqyWjeHjAnLkoX/KK/7GrShHQI51zyS
	xI1MZOMSclraEmU+qfOYmRWBZVLNi4nVZOS/gBhdYKNo7YES2EdcX9BFGyoA3jcG
	8wyJeqSEmKt7I1PAoU8v4E0eYKhToULToQTJQh9Ji0uyoS0oS4K/xxU/ZKfCKDYb
	wosTCDSNSGz6M5yp8ZH0bqW0sq6D4b0IzFs0rcs1OF6B9oSG2jhIcFKAZLXw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797842285; x=1797928685; bh=2LlexZ63oyz7+IWJEq6z32ffp0swk9W8nCJ
	MOvN6Hu0=; b=OdFKlmy1vZlT567+q7d8sjil2DDCPELAAajMm+EoxrQkQIjPZB/
	dxgH86Mrv9gfAZ5YLfvgJdKIjRRzNuif2+TABj2U6o1/VvC7Pm3go9aW90dMS30x
	bfsI16uxqa3+qxqQXysU/k08T3uV18crcMwfgZot+r1Ev92TRJesCz9/sQWvakhu
	tXgpqFZqcLBPxTg21tLd0+ykioyr0mH7B6UHYokQayeXMy77DuFuFjkiLmJ6BMbF
	pcrxjqcPbACaj9cfoXRdVstdGoblzF3M6/KLMZMaA/7f2mRgfjGsBBMd09V2X+oG
	8egqhgk4zKLUT8EVrfIXreamSk+3I7EX3Zg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797842285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LGheL5X+BfjJq3A+6DMXbsEjLfAkOQKDGsZ/vmBHdz5nbnp
	/sWDmXcmUmS8HVo8tv4oPvjqQqTnsbL+qnzkD0WMpmGev4DkgZGYa7GSyJ5dcuPJ
	I0V6V2hDYzs2/J7ermYsCARpQqLqztlphJDLCegtAqG3WitCLsrUG/smhcXe+M1q
	x1DTY5pavnZljgbZBavtfqgiWj47FEp8fbXImuOf8jpLc1FAkK/6ehAL2uRD47xc
	haPpX/iV/iyRPHziHvQzOZZ/R3IbES402oH7GNWJGfPmnIL3dGSycXZbj7pH3qOF
	6qDI0MDWUDSVtSJGphmN3+/7kA5R5u4PQgqBlvg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:OLiYXWgdALgr8nNuwGFXhfiYUbJZ74PSspgXYsfkaL4=:2LlexZ63oyz7+IWJEq6z32ffp0swk9W8nCJMOvN6Hu0=;
X-ME-Sender: <xms:beUoa90d2uhtfKqHsWWLD9t8BGDE_3cjH991r_h7P2EJTISX2rs5Tw>
    <xme:beUoa68rnGSY5dkUZBn4ok_SYr15kcmGgcZRSZm1Qos-XHGyjgCDEkxmCzMSIWYu8
    sPhdt0LeWUK2Lh9XT75lP71B26s5gBfcXr1agAXGd43oIFa1V6gjFY>
X-ME-Received: <xmr:beUoa2NmJNCO_XTZJtQ1W7oZaVBFlS7uNDbzX-0ZpC9pMYHTjfgolc00uRO-JIHEIeEEfD5bhYA1VVdyIVPFs4VJA7zHi_gcHw>
X-ME-Proxy-Cause: dmFkZTGLHlRtnYGk0wm7NV+r2i96O355ATx7zUDdr0sawnjsrXJyabPppHiJcUZ9w7yH4B
    OrI4tUQQbf7CN/Q/Y74Qtux7llvonFkgWSITOjhGog1sRNIjvMvGQPjlupfky1SqE6B6Sk
    h30BL8T/BAqh7PsY1osEMqhtpyTBOvXf+ckRyC0fhiZYuQ0Tn0CB7ngsxnHsWiMlaALunW
    1bpP+nS+LUeQDXi9XDwllDyWseJuAWJYWLBmerHKBAn/XUU0R9SYADyM31VgFgSqxilBC5
    qRyQ5ytlQrPnnZauFjIq0QH69DNQYcBexxSX5tRxvrQ+fP0zXjsGJZOkhcNiL4KJPJMshW
    4otuCY5D2Z/0PbNZQvSYgwUiSJrq39pxSTV3xvx6kVb+99EZGxpEtwXJVtJYyfUtwKIl2f
    AFvQbS4sQMJPceAkgAyYu+dedUDvY5g+MDOQ8+NGao7Eb7SjUY+RJXaD70dnF6MYWg2ruS
    GS4xhphiKMRHScILGjDm79LSfy8L67wgkyXQqKOUjYj8aOjXvMD0kI5y0SFzKLddgcoBsZ
    GHucqeuZqQEj7tHMec3lsCFX70z5WC5jxDpFIQ6F/w3rW/PWsmArK0VhEJSLeZucnnf9tg
    WRjXPLLBzlxdCskL2ahhVxGGiIA1371Pebn7PwsM6xQoQv85gIHMC5483rAQ
X-ME-Proxy: <xmx:beUoa2e0YRYzDDsIX3mJybhc76MDyOncQdadPgxm76uSD69Hww1DqA>
    <xmx:beUoa9UWuCWqfw2jEIU0XqsSrL1ejUtLIj2drV2Idr5RmiXWQi6yQQ>
    <xmx:beUoa2hwPToY6j9aNo44JwUs_q76uHTaJd-hWBc4VvkAYAoyRtlFUg>
    <xmx:beUoa0-UPyWKgmDdN1lJ30Rxmi8Kesz-kWi0uvDenwGZn_LReCmdFA>
    <xmx:beUoa24-KoYAtp2mjYjpDdkQg24N1t5aVaXIdnUso6uOp3ckfLpmCvro>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:38:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  "D. Ben Knoble" <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v6 0/4] status: report when submodule URLs are out of sync
In-Reply-To: <pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com> (Alessio
	Attilio via GitGitGadget's message of "Fri, 04 Dec 2026 12:58:06
	+0000")
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 17:38:03 +0900
Message-ID: <xmqqecbbdo5w.fsf@gitster.g>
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

> When a submodule URL changes in .gitmodules, the URL cached in the
> superproject's .git/config can remain stale. This change makes git status
> report the mismatch and suggest git submodule sync.
>
> Relative URLs are resolved as git submodule sync resolves them. For
> populated submodules, the check follows the remote that git submodule sync
> would update. Local remote customizations are respected so the advice does
> not suggest overwriting them.
>
> The warning is written to standard error for long, short, and porcelain
> formats, follows pathspecs, and is suppressed by --ignore-submodules=all.

There are still a few issues left, but it got much better than the
previous iterations, I guess.

