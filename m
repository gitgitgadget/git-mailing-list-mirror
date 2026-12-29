Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509203;
	b=hsQXqhqNT/jlZQPhLwHrm+eEo6wmSAHswqOEvwzuM9SR3TtD3RZNbDpwV4i/hcCmb6ol
	 kz0/MrYPVqchterO4IpQhlVOHMMbVjvgRGRBqoreIbZAsWgrTVsIU5Y9udM4/xby+H7Or
	 svh3altqRt27avgzmzj9fbd7WfnJSx3kKNqHxPfc0Zhb8mqp+/gcBzsW9GHcpMpRZgz8/
	 h/6/zwxU06Jyn8h/evUinVjdWP66etfkJpHCtnU+gKpNZ2Wkqjwvvifn+mctbYQbO7LRL
	 oYpDOQtNV9qtAoo9l9LOJ07AdtVtFb+dM62wKju1plLOG01BZFjPbhlU+KdLXnkEYgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509203;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ytogt7TnR2JUSUtZZhVSxYXiQj7pnaB3uEUVME7UuVc=;
	b=LjlsHhsjv9IHMyqgS42tumEPvqUIWObvlt0oNGqPYSNx6rhuc0yfRwUdjy/oWcs4moxK
	 /HrJhxNsTFHNaOuP/XXfecq23usmOwHf3X6MzGN2ziQotMS5PVyv6e0tu06paGZPNek2u
	 N8gZHka26c0Nvfi6DZ5E5JNO6iq3Dygv6wDToCYP4P0IFgXkuJ70+RM+DjldpGZ7vkDch
	 yRFEoJ37vKjE0CzjCBdXiD2fHISjuuAIQ4NSgrnNIdd8uLqN+jFbTzqI6Oj4Nj/FbP0E4
	 e+hgOOlmgD3l1G+Y/w8MoD3aSXu3seBDXr+7bPc1/SawwLbZTl76M+8iBNtNgjpXqEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Q2Ku4ZTI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="V51UR/C5";
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E5F606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 01:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Q2Ku4ZTI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V51UR/C5
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 4EDCDEC03CA
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 20:53:22 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 28 Dec 2026 20:53:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798509202; x=1798595602; bh=ytogt7TnR2
	JUSUtZZhVSxYXiQj7pnaB3uEUVME7UuVc=; b=Q2Ku4ZTI3HmD21d+3YA8wytQ8J
	+exQxig6EnIrWWXBqHVrLF18Sl5lZ6hA0BbMJ9sBXP0d4pmznGNdxiCaeAcdcKE/
	7SjqEQ/A8XrWdGOXdkLoXSLx3WFho9CpjwdPbdewEknSe4UOzEZBSDsRFCLgAT7E
	Bxu4OROUTnEuSnZhw11Eu7+83LcXmeeJO6eG0yM4JNAEM1Etm1qknB9LQqw7dK09
	F3xcnoBoobFmTup6QYYvdqB1KOQkVYdB3rJ+iQ6PgMbMzJvVf8O9jRjcovILyzgg
	ABAxbBd8uNePjoU2khMWqDRniImWmUpTpr+DLph3sH5n/BF/JO6zV2DmCBYQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798509202; x=1798595602; bh=ytogt7TnR2JUSUtZZhVSxYXiQj7pnaB3uEU
	VME7UuVc=; b=V51UR/C5APJ3gKj/ieivHiiwfx6/hu00IeIHhu5J2rSe2aALZfL
	6Gi8U/2WmZpe5/GvQVvR2y65w+R4ZY/8AMt+1MrTCr8pPKnwRAJ4uzI5jKRG+wc4
	duLNbg2FeYMdZCu+kLg1U+T2y8uPOThfXWWj74sIPHvOdmIjLhirToocKh3IIxg/
	SbQA2pGzNCXo49tTqYyEkn64SrFLikiZqQHNoFMV3kUfrH56d2LX6I1m2v38HVhW
	vpjF6K/V88FhGA1Fr045Z/58g8Ghl8XO4aSQ2EGHrohpzCta/Q7pAoCkiFucdjXK
	G5mVIWWfYzEzY5GBh5CvbKgMf+4yrUV49hQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798509202; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:RwWJlXWSggElaxKRDG1FjRBRLz6vfaD3fo+Hd+3//xLXyiU
	Uc7e6ReGukV+5LZBd55yiGt6uCjiSVsIyGSMwb6Z1VcMZdeCngWMRq8EDYkmg9oy
	/g/xAXO+oiUbMIWaPjCWku0D4FUsshYjwuoM/ja6zQvDNPs0+gtQp8TA4MH/6ROZ
	fLuqVWNGQzcRxF+ujGMfyp9bH1YrE0Rvw5UC3u0d6eu3L7se3H83zobb7eXxilAb
	fBravxt1ZxJdCcyV14d5QSrJM3h+87dTxzXpRKlsnOiZekhrkYbfX0V8g2oe5gtm
	yJefiwZpWvnTlbWY8mO8zBomw7HnWKqOjs84ksw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:3/TGWfpvAkkmTK8r4AjRW6ftaOtOZiPQKTo0ob7PbJ8=:ytogt7TnR2JUSUtZZhVSxYXiQj7pnaB3uEUVME7UuVc=;
X-ME-Sender: <xms:khIza5CTbjizvQ4gq2HmLt2dFskyCz_b5wnvF2hgiY6YTWy8bwpyIA>
    <xme:khIza7N12T_rZsRcbrFhr8x3NrLY_m5DmA70wLb8bG3zAzfbpM_Z14QsJUprzH4fs
    VPWj_F1Tf2KHjIGWsl7FGyqPVvDM9gRUV_2bckb3kIcTJqn0fuMGQ>
X-ME-Received: <xmr:khIza-ZJHZOG53jRxu-OiIqFFQb8PUe-IPGmHm473-ZggehHY4GvP2hFP37vbeZIGqF_FFkZBw1EnwVqww44oGVbF-f_M0YGbw>
X-ME-Proxy-Cause: dmFkZTGRiBjQ1JNdD5Z/JuYINspw0cuPdDELKdzQ0QiqNRRWdkWLsE/unHtVH7DVq9gSwq
    OZNO4Pbqkl5YLd5SMZWWpzEgdAx1oXorJQ+egQD7Zt1SK5KAKPiHlQEwE/GCQXWwrQ9Sxe
    mJ66jP3OgWBUkKO1YDkVhufj0pIlDBVL4mqryDnkELvfnfKbM2L+XL3+b5ErKmUgK9xV3S
    a26GC12s/DusKB9z+SvDu0Fb9xNTtM0/1fjmTSjYv8Dtpgfcho0MWUa372G3WMsJeQ1v4o
    NwQIt89GDii5LyQ26xINLK+bBZ3Qbqu6FwqDliR9PgYNiPVtuTZ2GxtkoUrnmCssmj7CnL
    bCiemBLoWK6zVLdvI0qilCdYN+dMp909bhH0WtzbUiuph9bSZ+2IQMD84y7vo3quj01WKi
    dklfft5KG2Y0818Z9/6U4HbjKkVfMPsM4taQOkSsUSDCW53Fu7N0MFnOwWbHlzGVzk/M3A
    OzIXxARgVUFtRs051SbSFvHs5suIDRV4KPrqZuBztin+l410MnQEc4rc9wrgAc+1n7ofcA
    WJylXrlLQiZHAkyo9DaNnXwE412KpKrUuPive/aSWr4z7qEcGZjR28cQIDoHmm75zbEdI4
    A2XSKHwimlwHuonP61hAtj4MnyNHhFzTMO2OUdIO9DjKimDjWrqHvaDxC/sw
X-ME-Proxy: <xmx:khIza6uK0msjbl1gLy4Root3_6K6N3X_k_1odfNvQRHO9XXAE7F5PA>
    <xmx:khIzawN8VJcbboGH2-jr_5ul0whT8gHDnRLvrrs8rVArROC6Ktk7cg>
    <xmx:khIzax6eV9Jrj5It6sLj-r6m4uxddyh_YLpU-1E_rWRBf-kOKbbm9Q>
    <xmx:khIza2S9DR3FG2pEfcBdN5Yh8pdoJO4kKDOdvce0WrG1tdG36RdGAg>
    <xmx:khIzazp4nD1fnRD0dvD9HZwxejNmeYe8e1J4SjczAJToA4-C39Iz4Z3m>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 20:53:21 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>,
  Johannes Sixt <j6t@kdbg.org>,  Alexandre Zollinger Chohfi
 <alzollin@microsoft.com>
Subject: Re: [PATCH v2] mingw: avoid lstat() after writing checkout files
In-Reply-To: <pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
	(Alexandre Zollinger Chohfi via GitGitGadget's message of "Tue, 29 Dec
	2026 00:18:47 +0000")
References: <pull.2393.git.1797963936756.gitgitgadget@gmail.com>
	<pull.2393.v2.git.1798503527297.gitgitgadget@gmail.com>
Date: Tue, 29 Dec 2026 10:53:20 +0900
Message-ID: <xmqq33rgam3z.fsf@gitster.g>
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

"Alexandre Zollinger Chohfi via GitGitGadget" <gitgitgadget@gmail.com>
writes:

> The change is limited to Windows. Linux and macOS keep the existing
> behavior.
>
> Signed-off-by: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
> Co-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>

Because an AI bot cannot take responsibility for any copyright or any
other violation this patch may have made, it cannot be a Co-author in
the [[dco]] sense; we do not want to see their names listed on the
Co-authored-by trailers.
