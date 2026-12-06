Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598297;
	b=ygduD2r6qJ+BLxurM2tNBiYcjUvCNWseQ/1iC5Gp6Vd93SISqDZl2nFk5+k2y+aMRjGk
	 DODRgjF3Pm9XNFqFU+DDZlI2ATL1gDUmwlmXqezRs4IYkZADVRHEF5o74Z4gaYv4Z3HaP
	 oPKYS3uKRluRMBhSjlcUe/XSdaHkFZRu1PDRBf5NirSuoT4i0dt5xlOzCc2JLd/aw/+xS
	 7nj+dCXWMh8AIB/W21JCfQbIDVXZugXnFNQvvt+hKrCXOJiwzgScnMj9rvcAPjjjt7W3D
	 4owNivBz627wVxQv3TDQqyzlhnkiYHHZK8FH5iRtsRlbS/qNJ5pVEBWVDCLEijhd0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598297;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MzVp/Ej6+gcE4bqClnOT7kHrC6PQQlmwKwy5aB6tshE=;
	b=gjad4BHdQcXy2DI7Br6b9afVx4fs4iPwBk7SsmA+Kw6h7tHMm+jHjQnEuWzoScordW2i
	 dTtK0UWPxSr66kLc4hSES1ItyvFERvGhU6sRtxFlK4JnT8eXJWPloFsUkBN/oBBmKckcS
	 AOQ4Wn6DWBsybOFn4QfGZ1H2qA9Asq8lt1a5AMs642+YKgWxa9QfpAktaNHXyqjOPo2da
	 RvkGLDIeIuq7kFaPLPcKKuoch5w2IsV/7D03XHAzuYHOMtVeccoo1vkfm3TA6lXgMaauy
	 NORWtGqnrhhix5BdqnigPGYsMXlumVgmvF87LoU3Zt1//inRgSUSSKkw0mqmzTWup6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qQuLD65y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PmB03puA;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FCD60A2606
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FCD60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qQuLD65y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PmB03puA
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 718B6EC036E
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:04:56 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:04:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796598296;
	 x=1796684696; bh=MzVp/Ej6+gcE4bqClnOT7kHrC6PQQlmwKwy5aB6tshE=; b=
	qQuLD65y7BOMzsM8rKlP67fPLiFQ3IZnNj2e8qWD3cV1BNLDHkkuo7WX1LAUYfq+
	5MMDX04TTPH9BulQlc0Kfj24UOujNOq4KJWksXHR+kTV+CCrl0NmbK8HK2qAXb/F
	znM+jyjjTH+GvgZ6xxNuNjYaIDci44H8yZAY/izLQX7egc1fI7+8vYCBsZtlbZh5
	FeQmkG9M6wdMQNcwoaeqiKSbxWo7t5z9qjYXjrr7r0t5uNLIv9DFvktF7itctM90
	D7g/Qrd7zgvbBWZdEXcrKWmlqqCoa9t6jsFlUAE4kPbtxU+kaIGNBTaIew+cH1u3
	MO6OjcvT6KEFwUo8kWS1NQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796598296; x=
	1796684696; bh=MzVp/Ej6+gcE4bqClnOT7kHrC6PQQlmwKwy5aB6tshE=; b=P
	mB03puASDrTG+GJhpM/2BapaD1VgkDc6DNKOYgw8xFJlJuY2lRRo4Z2xHxH9mY0M
	zCIFrlZdRccUb8Glxrk7OA4JEFUoSXQ7mrmLKt7VsEYRUC3B/XohENPZm757gZsR
	ZqPAXe7vM7n6IpQmnhIPMDcIojo9CLALOUtqVtQWsAU/qDCVN65T2fmruvn5wZ9e
	ul+o7Ch/n+kk49XfeQLdgiFXhI6DbhOIYJRDbHZNItjrsZxzKLmiN/9E6GTiBy9n
	GV0cwX8vaTC4ss783mcdWmSizQ4RnPGaifpz7a7Z5Ijhsx/Hmmzn+nyIKVTeuhCD
	MpepZi0aM/8byWbEFI0Ew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598296; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qZ6JmMibn6pyjXf60oV9NYhJYxrRzc/hog68D+9BN+E1fzn
	ljySBzEtPnvnQ8r1nn6o0leZt1fYJOTaprdQpTxajK6DEmAcenpo+CtgQjVFlyK3
	QoMzYnw3UqJ/Qyk4i15YLn8m34DBO+CnWFSa27h2gDH8vpN5ALiIi65j2ruww0ci
	J8IvtLRe5L5OokHE7Lk2orrJL0OEHPdsl8TbnpxoRp+ZV4s1rmN0EGOTyS6bOf7B
	L7a2UrUtSiIf26w0Vg0XhZy+A1LMsSWCF+rcQB+UcLNlAHdXJM6egolpJkLx8/qd
	R5om4ADu3wiFdUCkyWwWOw/ONZyoxl21submI0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:07H8uSp8Re3iLfxkIDYw4CiFh1I+IHwdEPx1lr7n3bY=:Jaqcgxfj3i/MKHLV9E+5cl3o+mEpnL4VvpLKkVGx2T0=;
X-ME-Sender: <xms:GOoVayD1peoW5H50k34ElsQRiQC77cVzBSvKifyUyt2kcJBYNDIEGA>
    <xme:GOoVa-wiMrtq6A6R-qg5x4hK1Axwl6B8m6oiE7WEKvgsCr3SAIBVqcxvcXbEjlAkx
    PIoXOZ8LVnPwTL03lI4xvytbHKcK-AHTYy2Ku9oKrP26_TU7grtKQ>
X-ME-Received: <xmr:GOoVa33CjITT6Amzc6NcoVLRMwnnEgz25Ckf_WAGBd7ucey2lQjQC_Wkr-wjiMZ5jA0HWfZOCMJjPzGnl_1Hdz7azK2fwwlb9533>
X-ME-Proxy-Cause: dmFkZTEArHPpJAZwUwEsM+w5duULO+JjtpJUi4qLpALsUTuCPfWPcVxEtUcqu1mui3Uyqc
    eEC1YJbK5/03QL5kz+xbyQ+xywAI6wXlX8yR9I6JGx+92W0qNH4tdjNKVmNkLl1RgC6xA4
    tb4VBUKjU0pCo8/nzFm4puVwwDro4tyGlQO0G7Jiwqg9csS1Q2cZpTpPdNbtV9MR4jWAUg
    qdQZo/k2zT/HytbvSps8SOme/exhGPdnjdOjmD5ou4XIuZplYkymnOcCeceBEAn4b9C1Td
    04rIzz2Zv+rtRClrcJmbM98VKzDa28Hof1w0DMvGVtgvqjDjG4hOe1PaxH0gfSbzKZnjuI
    ZhI8q1Oxnc2G5DYur8aQGfeEC9bSA1edr7328tXUxUB3mZIch27dVsBuwKCkTV+mfxtq1X
    dj9OzYDbpBeSADz8y5ADM869ph5PJr3u/DfqogwF1iLiEaj7W+lul2qHIlcT540dpE+wqX
    oB5QNFN+dE1OIGek3d4bQjLdmNNaq3t0Q+D+hAmaV/vDC+2S47S9STnVOu5IhRqheZbmD3
    2rnQj/N8vOY17HKBoBYmXfylfWRkYctvo+5Ugfw8ENfRdMEq5inXfCf+x4wNpl9Ag5/8cF
    5cVBnK+i4KvTGd9kmAZoys/JsrjjS9Cats+H4OWt897Q82xKF4lPzbAQCt/g
X-ME-Proxy: <xmx:GOoVa2yLliaJW_HUBLZ4OaLtkALNVd52xcbk_oZhAcXPDGUZbNvdrg>
    <xmx:GOoVa2E5oSYGWd1YSjt8eLLq1L_6X_wU3Px_3DoQvJsGli2GARlJEg>
    <xmx:GOoVaxb066Ft--zqbom3M3i6FGM9tsPcpsJhM9nCljkqkLOEAShZXA>
    <xmx:GOoVawAN5XrVE5y48tc2ZbqQeNBBuIWPaSM9iqggRL1wGRwDN9pN4w>
    <xmx:GOoVayeSMYCN7ClKJqOc9y3VpigwKCcoMLUdbXQdhv19pF_QShnpiVPx>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:04:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elijah Newren <newren@gmail.com>
Cc: Derrick Stolee via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  peff@peff.net,  ttaylorr@openai.com,  Derrick
 Stolee <stolee@gmail.com>
Subject: Re: [PATCH v2] delta-islands: revisit trees with new delta marks
In-Reply-To: <CABPp-BGJzve3Ci7srGvJYfJ8Bb01VpvKMHocfhZVWoCXEPOrkA@mail.gmail.com>
	(Elijah Newren's message of "Fri, 4 Dec 2026 18:34:52 -0800")
References: <pull.2343.git.1796066735611.gitgitgadget@gmail.com>
	<pull.2343.v2.git.1796422378001.gitgitgadget@gmail.com>
	<CABPp-BGJzve3Ci7srGvJYfJ8Bb01VpvKMHocfhZVWoCXEPOrkA@mail.gmail.com>
Date: Mon, 07 Dec 2026 08:04:55 +0900
Message-ID: <xmqqqzfuf1t4.fsf@gitster.g>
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

Elijah Newren <newren@gmail.com> writes:

> On Fri, Dec 4, 2026 at 2:12 PM Derrick Stolee via GitGitGadget
> <gitgitgadget@gmail.com> wrote:
>>
>> From: Derrick Stolee <stolee@gmail.com>
>>
>> Delta islands group objects into "reachability categories" and help to
>> choose delta bases using those categories. The idea is that if an object
>> is in a certain set of categories, then its dela base should also be in
>
> dela base -> delta base
>
>>
>>     Updates in V2
>>     =============
>>
>>      * Fixed sign-off to match committer/author and .mailmap email.
>>      * Updated motivation for delta islands to start of commit message.
>>      * Mentioned change in progress indicators in commit message.
>>      * Added doc comment to set_island_marks().
>
> Thanks, reading over the range-diff, this version looks good to me
> other than the small typo above.

Thanks for writing and reviewing.
Will apply the typofix and then queue.
