Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631797;
	b=xJ9rsSO2pTCKsVatlksQMJ6QItkTHHqBsG2HnKOhA96fh0BxGcEbCSmvd+6hM1oX+Rk6
	 UGDkjigmdP922Xz3rqeYi2oFXfe4Tr1l5UJJCoY60gkjbJBMxSi9LA4ZlppUqgkLqPXqj
	 UViVjjWvwQ7mQqz+CgV7TyuKmh62Wu2uONVdCjT7IO6Fn85uzJIMS1d7kiRR6fJ/8RLx/
	 pGiF5p+0PaUx2LhhQVzJFR7OWgxGJ9AX9ngTwEGl4vBTsR5CvuvS/vigBVLFLdnFl2HgD
	 mHsd1TTnkGlwIH9LFIuxOk47Dk0d7zT4reBZ+ZhEJ6OmR/gFXtZ8MHSzL1MHUICNUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631797;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=+UQe8mdk6kLD22pOZ7MuEwR4gyG7/wzYCrS7Es0FjdM=;
	b=Jm4zAF+3HjAmlSiDqbgBwHNBl88Kg0xSDMDqGTG4+N+vlPWRRxNA/34j1b4Yd8tv3uYm
	 cteTlpXrt6QAfz3zLY5AedzIuk4anS3hACt4SPk3rJ8oScoQkcaLYP16p5+HdBLMH7dLw
	 s4CwG9CGe/mPsHs6xRk/TN5aZk/6WlWRCE/jU3YyIZPXuwI4Pdvnsb1U8WQhzpdP3XsN7
	 APDAwFqkFeHuooXzqfhBXSZu0Tbky63fSmcnJCowNzse2gSMrV3Ih0I7glXl/Pm1B3kbs
	 z6zKChwyXFrwkDafjw60pMxQYL0Q/nwwUfglfHmf4Zl0/uIPNPmOgNKSANjHji04Y9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TWHXIZNe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f13sbBXj;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D956B606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 22:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D956B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TWHXIZNe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f13sbBXj
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 18AA11D000CA
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:09:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Fri, 18 Dec 2026 17:09:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797631795; x=1797718195; bh=+UQe8mdk6k
	LD22pOZ7MuEwR4gyG7/wzYCrS7Es0FjdM=; b=TWHXIZNeEUoV+ig0e+TcQCm+85
	dv8wcxCIfh+JTU5aHM421qmJEcKaG5LsQ2XDectOq0ofAMWx8AYwSxvQYmeJrjO1
	NpLcM7TcClGZS7b7BOE34A8d94seHGwMApBqsL5Qw+d3kYEYfEUrBx51/8s7bFNa
	8WS2aS9UgOJa1xBLznZZmzWMCGqSbbJ78l9in5Fml7bPYstqP8iBpQLDorxpLEqA
	dr+CvPLj90sZVmuibc67z9sJKWUUWNb3oceUVb7U400gslzOIwTGpWL0f5EFC71V
	BXh76NxmLwukVOZ0XAOEYvJG3X1+APc6Jc2KbzKSmIIfQGGZNxCLD8TqmN3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797631795; x=1797718195; bh=+UQe8mdk6kLD22pOZ7MuEwR4gyG7/wzYCrS
	7Es0FjdM=; b=f13sbBXjqV7UEQa7Cbc4otbh8npOAVu4uZYxQ8zBQzQjPZPWNRJ
	cDDCx/nfw1annxg3c1gGVWAqH7o0scNXYu3+DI+ZU+R7v4JKP+BhyUqcwZ4v77ej
	uhdc0Khu9D0dCSgrVjRDj3bAT5I5YofFUWLoydbKBQMWjxdfGFpq7WQLdF0T/e1j
	EEwrj9gQS3+qHkqdCbeEGm3FNDoWByhyTvvad8pAGkC38u0tguTU6hS+IsofPraw
	HE246bYzYvUz4fc4VhLz+O9YuEGu6NWgtDyL5+U4yhA3pGiWIBPNWuPHzZwc6aof
	bWnez9jbhzTai7/lrbkqiztHK4eyoO77rMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797631795; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hRnjbSykjjjfDcgtUZeS+dL8Bg7y6rJQ/Y6emRvINxy5yTa
	Cffiv8vKjvUM44zFgJgihF7NvBYk/2aQb9qDYlRJMR3zJ50DKGAn7shDUFSYv9Kx
	G19vB/saZNIQUmOAESUqwxqYIGwSdROePZEd0Cjv0LXMVs/ICvo2JCG8VF2baqra
	PV8vbioZzMYFK7uXVc2QH6X49MZrWNMNdxjeCvde5kAyvq1HOUMMzgKHM3+GmBj/
	8oTTEwY+xhOLUN9QFYuIzGegcTLuUnQvgkWjpcCj2T+7tYKHkPaDjzyngx5i6cBk
	mjdpjCqEN9Nb47aO8QrWi31o1hZXZVTo+DeTHOw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:WH378s1Jk832/Qo+PbGjlU+S6oKoigMDx4WMb6LIXFk=:thIgZ3xqhQYo4tKukcM0hjrRZCTCynIpaX0NmAOy894=;
X-ME-Sender: <xms:M68lawifzyqSdGvENkSMzgxLyX3u4damtfKFSSLa6ZWtC8zHzpodZQ>
    <xme:M68la_7M1GkQ44lIbMCC_Fjv4ohSzTPQgcOYSwZuujOToO3gppOG4bFwxqT4Aamb_
    xJsx3Kc2TSqNoPnyFGVM41VSJ6S02m0BaVbOt4y1baCe268WcYO9Ww>
X-ME-Received: <xmr:M68lawYPAiHe2w6Oc4UveQZudVKerg-kzS4vHMIpiBE2qSavdhPAx-35M8b9zrjy63somCbXOqK2zYB5wWd_ulAv3SdbPNdURA>
X-ME-Proxy-Cause: dmFkZTFdy/xCc82M2qHfCk14t89vcMs6sRjCki5e+7DPSUtazLM/W2zcvFJ1rCl1WUyvb8
    xZJpANTcG/1Ui9nR7+e4lZc4ImAHYTgF0O45NTC6DWN9iPQzPbVa0nE2s8/6ClkSuJenOh
    c60E4M3L7buU3L9lnfP2Z2VV4NZg2UmN978UoonOKcOonX9ban9gA2Sm6dgKUIFJASr7N3
    gMLqqzn9Nt6UXkWwe6woslDgs1VEWl0TavU0AjFjsbmt7CJ6Xrp3AnOTKOQyixubIs47gq
    Sw4672K7awCFzSmMOmhG+s2wbgv9nC4ZIsFKUcLAlW4EJjNb1cXTtyIXQb34dLm+aoexJJ
    mGqc74ef2nGjJRlVxwxyTtQJ6zSiVh2ZdnF9fVhF8gQHJBlYHsaI51H+YzVa4VDsfI85g5
    LssrvCLuEf+JJiLP/QEONh0JMi4CBNyzjrSqgomgai9b9y7zHJH5PDQO2IbWb98at1ZA+N
    ah92/9IvWBcXKHN9Bp1PTAqqFPDT/h2imIVph0VT6rgyqoAlwWZ9jf3hOXfS5QlEFImgvs
    toiy+DER34hM5fNxXPNY2EHk1My7KtWxpg/LLQGLYUfkEeH0k3RyWhsJ4OmLHnYoRtMcp0
    h1iZTmhPFNSXXJSmYEnD8qenAriGN4c7SGIHPGy16IxJc7c0YWNGJLAbhxBA
X-ME-Proxy: <xmx:M68la87ziHruPchWrwn4WV1Jb2zaICTQ5s9bPDkgycT6bFHW5tt_QA>
    <xmx:M68la7CfWNJ1q_OGtTalmOG3VjqpTDVr_rmo3g6ULa3fjzfWav75Hw>
    <xmx:M68la6d3cAllytk0ra6-zfCb627nskqFdZ6JWZADxQf26kRy50PnjQ>
    <xmx:M68layJEkIaMwn3GyUzqVGzBzpX70OlFDLAUAuhL1SKuHuQowHiXjg>
    <xmx:M68lazXAWWVH_yX4I5kYZOuSoEZDonBFlTN6swXi3-KuQpxZmmaNGOXr>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 17:09:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>,  "brian m. carlson"
 <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 0/7] packfile: some lifecycle improvements
In-Reply-To: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
	(Patrick Steinhardt's message of "Fri, 18 Dec 2026 09:34:02 +0100")
References: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
	<20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
Date: Sat, 19 Dec 2026 07:09:53 +0900
Message-ID: <xmqqv74qnsum.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> Hi,
>
> this small patch series polishes our lifecycle handling of packfiles a
> bit. The original motivation of this patch series is really only the
> last patch, which fixes how we handle process-wide limitations. But I
> took the chance to also polish this subsystem a bit, as a lot of its
> parts feel rather dated nowadays.
>
> There's a minor semantic merge conflict with "seen" that can be sovled
> like this:
>
> diff --git a/odb/source-packed.c b/odb/source-packed.c
> index 77f8227ae52..e24f6cc7ef9 100644
> --- a/odb/source-packed.c
> +++ b/odb/source-packed.c
> @@ -898,7 +898,7 @@ static int odb_source_packed_map_oid(struct odb_source *source,
>  						       &hash_algos[src->algo] :
>  						       repo->hash_algo;
>  
> -		if (open_pack_index(p) || !p->num_objects)
> +		if (packfile_open_index(p) || !p->num_objects)
>  			continue;
>  		/* Only v3 indices store object IDs in both algorithms. */
>  		if (p->index_version < 3)
>
> Changes in v3:
>   - Address some commit message nits.
>   - Link to v2: https://patch.msgid.link/20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im

This series was already in good shape at v2 and I do not see anything
questionable in the range-diff below.  Shall we declare a victory and
mark the topic as ready for 'next'?

Thanks.

> Range-diff versus v2:
>
> 1:  e7832dda77f = 1:  8508d1bad5a builtin/fast-import: stop reporting packfile statistics
> 2:  43ecb48e716 = 2:  612b8767f33 packfile: rename lifecycle functions
> 3:  5dcddc10f1b = 3:  d9909bffcd5 packfile: inline `open_packed_git_1()`
> 4:  b69cb8d6fc3 ! 4:  7103792f0bf packfile: fix open file descriptor counter when fstat(3p) fails
>     @@ Metadata
>       ## Commit message ##
>          packfile: fix open file descriptor counter when fstat(3p) fails
>      
>     -    We keep a counter file descriptors held open for packfiles so that we
>     +    We keep a counter of file descriptors held open for packfiles so that we
>          can close packfiles when we are at the verge of exceeding the maximum
>          number of open file descriptors.
>      
> 5:  030a5fdc0b1 = 5:  be22bd2781a packfile: introduce function to free a packfile
> 6:  613f15ad8c7 = 6:  9fdc22ce5ec packfile: maintain process-wide limits globally
> 7:  c78a66f9757 ! 7:  1d44c02dfd5 packfile: skip closing packs marked as do-not-close
>     @@ Commit message
>          completely ignore the `do_not_close` bit. That bit is only set by
>          git-fast-import(1), and as that command allocates its packs manually it
>          wouldn't add those packs to the list of all packfiles, and consequently
>     -    we won't ever try to close such a packfile via `close_one_pack()`. But
>     +    we won't ever try to close such a packfile via `close_lru_pack()`. But
>          that feels like coincidence rather than proper design, and the result is
>          rather fragile.
>      
>
> ---
> base-commit: f7de81456940dd6f3274e461149bba12965de609
> change-id: 20261120-pks-packfile-global-statistics-92a9be97a11f
