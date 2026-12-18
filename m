Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633080;
	b=g8J5Ky9tXgKgkh3UwwQk1wyK3/ERQpSZ+1dZbi0HzRQbFkCtZ9UnhciQKE99bCfflbfT
	 yffeSc8T7iDPBll57mVf5aCmGBd0nF4shRPIP6uJtK+9xRwBE8FNasYYW9zBQdhXonhUO
	 l/GDCDGhd7BEBDbpmGfqoDjGk34wRkIRLcUwbRdL2mqxNPn/nYLnMbGBQatnqxo3OWnD1
	 lf4hdLUStt71R7CfoQ1S8RSHg9ZLvhGpfF9wBycsJm4CHyOdfcXGlIrosqoKqt4RDK+Zh
	 VOdAoF/0KGZ6bxKBJyo2N3etBYwRyBiv7sVBihPu5zyerbCVTMuwgvE4bY2zZgrpIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633080;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=FupKC4igiuZ6BkMnnzjvs7tlGP21tRaZxG0T86o+Xao=;
	b=qBdJb676BMMRqV6omW0D833po8jKenHqMeJEnPONHeqmWvdhNdvdWENWUra4dwxkJq1b
	 nWN3O3xhEl2CmtWL/BKrbMhWdtsptUe57EyYyY387ERkg5xfMAbCAbIxJ0YzXPASojqUd
	 lpd93MrvUigwSMQLJ9Y/IwPdyhRTQs/iVGviQeLPj64ddnGFnDNv5GKrCO/SXI5Qr00/4
	 7KIch+ESHT7TJVnaTJhGfV//+pe1ZUB/7ClklPX9Z4JWGpMV/0vFdTmuonnnMI0W4mc+W
	 9lFVQB9j5zEs0/cwqfYZDsGEQpCXzo2+O95NONAubX54Su7RQiI+z29cHgThP1aGq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hFE73yZa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iwIRD9eX;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE898606A695
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 22:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE898606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hFE73yZa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iwIRD9eX
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 122297A00C8
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:31:19 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Fri, 18 Dec 2026 17:31:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797633078; x=1797719478; bh=FupKC4igiu
	Z6BkMnnzjvs7tlGP21tRaZxG0T86o+Xao=; b=hFE73yZa8ERruVHW5kEQUsTXWN
	oapJIop+HLUOq5Sitfxj7plNR7UlV7VUv1V8GHHvnWRkoCmlR4Nj6X7mL1RWp8Up
	xUlDGyJMp2qjfN+TMshtlXrjMYeq+zJFikt7gqt07MFGa4Fy9ijkRAfYpduNhRah
	hWEpVVTKD/HsueeVNY4Rd7lVP/61t9HCgfrbNIpORNawC6QJJV0HAYlcRTzAjZZe
	7zN8lveHLanZjQIP8M3x+UyGS30SFIL68FCZj2skSXAZta67jeChWiSko1Y9TYoR
	mkhHoMtYyUbMgFPv7ssSn98H1TVBKEfGe5DwWm+faXOsAMgBC40mqx8xJ25g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797633078; x=1797719478; bh=FupKC4igiuZ6BkMnnzjvs7tlGP21tRaZxG0
	T86o+Xao=; b=iwIRD9eXla5Vchkhzv+/V9powEF/qgRLtZC62XvuYspi1vjK8rD
	iKdh3HSgRBT0g49SN7EHL/DucPPs/ZEIP0xy01DBc0d2ejxcDtfGPXjfqiQXHpQE
	2/PeVtPzQhP8f/aSkisDuhaFiaZUVNVJKtwo+hetTeRRaHJH8SjmYTsFjcOxtwsu
	ZlRjhd6eQrRgkYYVqP5tL1ibTgfrocQ4OxG9I8D2dkNVeGvqUDsRHZk/KZHK+VZb
	anCGGgrlykv04ZVpkYZvwoyMeigAR4LZ/RVEPiz7uyf0ku11StaOun8dNme5LXAF
	Erb6ZtuUqtSn5G5gD08PsxxGqCY7g9da3Uw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797633078; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:NlBiw2j+9061u8UOIXZdVZd29FTvU9yNKRZ9bMaA6ZZlG36
	6RzI/EvSlKQ2X3QmMlkTYoba1hZIES7HhKppQ487tOHOBepCqUfBSZwryqK0iFEf
	6BWpyN6TVjaUbp64qC0rGQ9Y5QxyXyCTOLA1MOvVjGWYhwZwPeZ33GRYBuOPIUWe
	nQv32HrzPnRTEzmB3sOGW6b/A8vYf/FM1sKXQZrPPHljJIF5J4gZ+yEGfUf8BVuY
	/jNdxsZvO5da4DyKhlcBs3hu563SM+2Hl3DZCu5UnpNbUFLuXhz6Sm+HCarJStIN
	VFxmV7Xp264JeAZeZ1bFiRyshyL1GuSUk/2NyFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:rjqX/tP4kHO6HKt/74LBSu4yWoE2l8IRMmlVK2eqgBY=:FupKC4igiuZ6BkMnnzjvs7tlGP21tRaZxG0T86o+Xao=;
X-ME-Sender: <xms:NrQla6Dak1n7Vrpq9FBDPvXR4yyrDnDRUTJlcWz9V_DLsJfnm-NvWQ>
    <xme:NrQla7a8DGH21mRdx4xddvH_XyDr-V6Kqrii91qk3Cp7XvWUldvQtncRAoBaYVpL6
    xlsY27zoonxr_0hI8SlFQEBBAO8zReMlgWCqq9obn7fvookdyYYcg>
X-ME-Received: <xmr:NrQla15w0jL2f-mr8EX71F0jeL78liHnFXyMMZa8tNj5IymR8v9JpSY6eS4EpWPQyDVTzM31cGDxDbdvsj52WFs7IhnOfaGNag>
X-ME-Proxy-Cause: dmFkZTEYLa4GzqWA0EaUF07ku4DVxPsQjMVa/tpmiIeRlvbC1GTrrppenFOGzEIVZ7kHY4
    ZTEMAUGuVbC5PM72Y/DBq9SyWZtMeJSSZuRURn7jYsz2hRn6Hi2nE4bkKAllJ18/FAdaTV
    y/E7DIuYS2wMu/YZta8eYYBxmUbHUCI1ajbT7U542yD5/pmUFgfv+Jb/JasVBNDkgPvowD
    xw8eKsAMOhw+YM1JIIjAu0gnwzDg3N9NOerW3unOcfu4O168LNPYzFhqEdc+GwSWIhp1es
    pTTi7WBft9RVUNlS02xfgW6nOhadW0IFrw2bXJU8oRLW5onJjBdctgVuhQgR5rsvs/aZmd
    bzbO033xUcZvs+BXuetCXwMOnaQsZDPANMsnj/VniTRPgzDqGJWWNlvdCh7ZiX+WXiYZ+l
    BI2CAcySd4Vt17+22W/oY6HnK90+qw3IbJHE2ITZ8T1MHr/BVEKtIgiW34j0e7xiwJNfJX
    nQ0iRRrmj8E+w2cjNa9YWXylCSnI/hWWm+Bv7uXpLKLOBrWht97pSJFGK6kILs0x93X3xY
    w2dsEGjqj6wFOBssqbsoR6gB481sNRmszH1FLJbZe1vOZ0s+dHrgB/LYvPHo+3N73zQVsj
    6mh+7NTxC9LNvxFyNE1zNN+RdmSPpa2cRPUU+qpyQQsOr2i507ruVQtbdWhw
X-ME-Proxy: <xmx:NrQla0Z211S5A_-ja1wnXjcgKhcFm7MZZ0tr9NXncyI3c_opjt_y2A>
    <xmx:NrQla8j8naWL874RmOtFkUur67ai47MB0vC6MNpdBx__cAs_jr1E6A>
    <xmx:NrQla9-qvPFYMarSv39X9Iyg7YWz4WKYDghzX2sY5cji-As6tUguUQ>
    <xmx:NrQla_pipqy1qCzPE8nph41V2lamEfKAnLuNjAU0D6HlbSStnncxyg>
    <xmx:NrQla52GpWsR85eit8AVOETUOGnZjFTYIxcxb2ZgZYqs3MknFefWUGLf>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 17:31:18 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: unlinkedbyte <ygm03@protonmail.com>
Cc: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  M Hickford <mirth.hickford@gmail.com>
Subject: Re: [PATCH] credential-cache: do not return expired credentials
In-Reply-To: <BeloquXLIMhppcuBdPbtITqe05CfH5kBJDoSjDmcKg49WCPa0lWpRRocE9ahZqLOrXkq1RJM_fsmMUwz-yQ4z_f5uBkoCxeeLn166Bq8uxw=@protonmail.com>
	(unlinkedbyte's message of "Fri, 18 Dec 2026 22:17:25 +0000")
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
	<xmqqh5gcttfe.fsf@gitster.g>
	<2j_1Ic6m08MFJn5FbrxrnH7Ky7sN0N6obz_ETQZ2RMaIaRVHZGcUEOj6uaVCvHGkno5miguP5NerYQ3YWGBMz0VvzP6snPw1zh_uawUi1cE=@protonmail.com>
	<xmqqpkuyp8qt.fsf@gitster.g>
	<BeloquXLIMhppcuBdPbtITqe05CfH5kBJDoSjDmcKg49WCPa0lWpRRocE9ahZqLOrXkq1RJM_fsmMUwz-yQ4z_f5uBkoCxeeLn166Bq8uxw=@protonmail.com>
Date: Sat, 19 Dec 2026 07:31:17 +0900
Message-ID: <xmqqh5ganruy.fsf@gitster.g>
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

unlinkedbyte <ygm03@protonmail.com> writes:

> Junio C Hamano <gitster@pobox.com> writes:
>
>> I still do not know whom I am talking to, though.
>
> I apologize for the confusion. "ygm" was just the display name set
> in my mail client; it is the same person and the same address as
> "unlinkedbyte", and I have fixed the display name since.

In case it was unclear, my comment was primarily meant as a a reference
to the Documentation/SubmittingPatches document, especially the [[dco]]
and [[real-name]] sections.

Thanks for your interest in contributing to the project.
