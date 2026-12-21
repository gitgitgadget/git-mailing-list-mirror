Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818287;
	b=uhw7PF77y/a1gfbsRZmWdj5jcyD7/CA4UB02m9pQbe1C827Mmxy6p8uRj2icSCIYb7RV
	 bpJ4NJiNhRlqMUQO67VGMAc+I4FcMYKgr5XMLh1qCrwjOB0bGdzpGqSyignAKUKh2SHbZ
	 WFD4i7/Q4UzGmhojTxd4c7jVKe5k+7b03sEBNVNgdhdGWKU9l15H0XqAHaIJMuBSUXprk
	 uuqWrz38PceahyMugmFW14coJQmGApILdJYfaCpq8xvDLifIEEI/Mk7dMMdqz4MjCA/JV
	 6JsLSEdEDLjQUquXrtH2PNe3I/eGR/a9TYI4fIQOiY49anRTDslw3l8Tbzav9X2tEKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818287;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yjz+2Sh82bPUuz0EZPaPwGY0G4AG4nm4G6D4efdSx/U=;
	b=rk1ktqG7g9cxgErKiJOoHbF1QewUe6R8/l5GykIDnuy4fDvAf2d3hkObWrZxZZHFh5Hu
	 VYaOmNhwcuaWFN+30+Sh+AbocOcszB5fAcuPlVLKQ1BEWzJcXHGLSFEXG2IbUfIecEs0R
	 15/g9px6YZAMA3uRQXRMZK9YTZPyc2GgehAhK5Ru+CsIryaoUHevg2XFGeV996rABaqhQ
	 J5dPrHR9mzD6SfxK3UagBsK5ONMUDnYs77YT51yzsY5HxHV8a6ncbJujr3GqXBNSN9xE6
	 zYEWrNHXpwc5OrmloHHPM/VnixhLwjzb6jr5wcN2kdL+tYH8qK2PtMiY7qwoazTjTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="rHrv/O6Q";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VCs+U9vv;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3B9606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 01:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F3B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rHrv/O6Q;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VCs+U9vv
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D49537A00CB
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Sun, 20 Dec 2026 20:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797818285; x=1797904685; bh=yjz+2Sh82b
	PUuz0EZPaPwGY0G4AG4nm4G6D4efdSx/U=; b=rHrv/O6QhJRnqdt2kcpsQhaJ21
	rRkczEGnQ7cjnSdhDdhw8qr0UPQLt9Or5vpTcRmKYXYOwuPoF8xSWGqAzANdpVxc
	Fn9VJ9a2ydc+SYHgzdfw0asmPAPGUSgX+H03bBJhtGIIVjHd5n7FFx2aptjbDuRO
	rSa5yIuLcwH9+ajSgPAjOzUCVthmq7zQ5faFJwiKDalpJaVY9SFcoK7TZnvkoPMS
	rMtzeRrhlrvXFy0D2PEpyA3Qmx6qA5CFdLDsG/xFkUMz4sEthNoOkidzofKUjEnS
	/5S7UqHV6h2nBH6yJlPBrHllD5NgdKBOEaq1iigFFPUCBfgByVoZp4QnvNdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797818285; x=1797904685; bh=yjz+2Sh82bPUuz0EZPaPwGY0G4AG4nm4G6D
	4efdSx/U=; b=VCs+U9vv50Ndm2EZMuWwzJyLlU2AhG9Ixc+5rclnzOm0L51QWm/
	+lZrZMv/0PNSc0xeeTSX/e4Tm3dv9o/VagOKzxbqAJb2QkyqoA9kMErf4MvJv+3y
	cPOvcXPRSwba6UOsumAS2bTcY6dkK7xkICc6D/E467L13ElREpl6fPydxUDlvIx1
	T1r4tjSiOUxQ5pTokCMqdI5MdvUN0mTM1HEsFUhhtcNHJCwUnt9Y/AsVrNWf/O3P
	U9Z5kdyUU5BScWJQZz0l0UC9mJockAuh63/hBCkju6kV9uqVJId3MWWCkLUNENTH
	ecU/sf7LFjWsc66dEJ4lC16nCtrqfxsJ+1g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797818285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:QinLediokzwS+xAjHGvA16rNyIjaY8wLHhw6jv/nuwdEE4U
	24O+BlGM6zS3lTuob9/YC4qbVjd5BLUwbfi9b9a6iTZhedvhxuGUNDAotrSwspcq
	ZXtPXq+tw/bBnNCp4umECaMaZHIZ7PWQRlN199rxxaJq6pLmc4mTkbtKCHzKoPdl
	EYRfWxbaN9odj3S/rBME2Am7HUOvvjCbje1M2u+T2utChuzTSYhPoOF+VdGhL0/S
	1EOEMAfsDlQ2iUXdrlScOPLNROIJWv7iiHbbh/WFP5CoP9wZvu49tv0cw8oRkyNC
	hAxe9pPABTXOI7yZ4wEhG4l1SI4g0cKO3MOcGcQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:6tT1gS+FDr95w5nmRDEUxr9K5FSEYNoUd6MC1C0E4Vo=:yZ+q34+Fpd9jG1rWp1PJID3tH/ha/0CDemDSLzp1hN8=;
X-ME-Sender: <xms:rYcoaxvE1XZqB1MFSJJybXC8xItCWk_ZPxKPclx-XcUNKzcuQOfMAw>
    <xme:rYcoaxWoRfUyz-TLtVVNmIT6QbjbB8t8WtGVU0eOFo8gSsc3Uq1f_i659dgxFKoGq
    KK7gyDqYXKL2CiDaABu42Rc_TMSxzifjJW_bprBgeP3CgM6ghk3ryc>
X-ME-Received: <xmr:rYcoa9EBGtC7PdMN0sxOBR7rnA3ZlZKU-PJdjXzqzxWwrucMWZyVZhbfVu3HL_V-9yW4BE8Q3E_7IFX_2AYWR83Aikq54wZISw>
X-ME-Proxy-Cause: dmFkZTGeOnwYAqT+b8VKNvmbxcO7RA6XbrDKmJheVZuyry/hGI/HV6Rtp6JurbjRRuyxQN
    /dLQ41eto2sc3O0Gy0bv0Pvnzl3Jsmwr2WJq74lpvpb0bAnmcTuLx62ZsOnZ+1co7+gpH4
    d16Di1Tmj7vc8YRsDG7JKUCIJlT/wS1XE35tFhDjIGRbuBqi7lf2Ft7OLcCqoTWP8Qu2Qk
    rdn6/M/MT3kt31KM4zL0qS43Z5C6vFiBdED3CQGPreXIAcb3NJbBngim9L/ONLOzMinuHL
    wEuhgsAiJk9Z52LRvWcmPcwfSE2Vo2MdgXWRix+c9lvDCYLa2FyQ/9pD7pTv5cXY1xyFa4
    /bXAZtgutpZPmpF+NlgweLh+ExCATlx0EMDyR7kIXRUUPKP0rDuAaX14d0/U1ER8iy93AN
    ak22PAwZSzOCjr3FxBHDc9MgbZ5lbGEgjK557Lp6e23WCwZ7JHcDHSZ4hAUGCiFo27+x3m
    nafVSREngANU0xh0RDWudx92ZRBADC2MmjlW8Ysonu0rjoIm7XAzm99qDErEezAlFtti1R
    kNMISJbWL9IZAx53i3vnH+evWqGds2sQuzEbylLSy/UQDhZBU0ew9Yw+m7S4K0tmGjw/to
    m0n8tPRerT9BnmIzAo64MByZY0oIDa5GL59aNv4aSk9IvKc/IqU92sXzDT7A
X-ME-Proxy: <xmx:rYcoaz22AWlJs8ygvSjSxvNKFv3XZzO8T1deEIo53MF5ONZUvN8evw>
    <xmx:rYcoa_Mix1qh8Zlr1S-fVJwHw-0tmMjxuCMtenVN5AQ6IN7446emTA>
    <xmx:rYcoay6NMIaB3lt7Xb_iEy3uVhld9WxOk8bnA_texSv4fEB7SsdCZw>
    <xmx:rYcoa524JCKodKU9VFymH_R1DLF-hcJuoNW9dbpI3PDhAnXc6tSP-g>
    <xmx:rYcoa-RHshFJTbEAOF4N43lc68Hhwzdt8naCT-mrhQ2n70ZrB7PQDUZ8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 20:58:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "unlinkedbyte via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  M Hickford <mirth.hickford@gmail.com>,
  unlinkedbyte <ygm03@protonmail.com>
Subject: Re: [PATCH v3] credential-cache: do not return expired credentials
In-Reply-To: <pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com>
	(unlinkedbyte via GitGitGadget's message of "Sat, 19 Dec 2026 21:55:39
	+0000")
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
	<pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 10:58:03 +0900
Message-ID: <xmqqecbbqtsk.fsf@gitster.g>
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

"unlinkedbyte via GitGitGadget" <gitgitgadget@gmail.com> writes:

> After resume, a new connection wakes poll() before its timeout runs
> out, the daemon serves that client before calling check_expirations()
> again, and lookup_credential() only checks whether an entry matches,
> not whether it has expired. A cached credential can, therefore, stay
> available well past the timeout the user configured.
>
> Make lookup_credential() skip expired entries, using the same
> comparison as check_expirations(), so that lookups check every entry
> against the current wall-clock time and do not return one that is no
> longer valid. The skipped entries are removed by check_expirations()
> on the next iteration of serve_cache_loop(), right after the current
> client has been served.
> ...
> diff --git a/builtin/credential-cache--daemon.c b/builtin/credential-cache--daemon.c
> index 65cc619bec..4e37260cfb 100644
> --- a/builtin/credential-cache--daemon.c
> +++ b/builtin/credential-cache--daemon.c
> @@ -35,9 +35,12 @@ static void cache_credential(struct credential *c, int timeout)
>  
>  static struct credential_cache_entry *lookup_credential(const struct credential *c)
>  {
> +	timestamp_t now = time(NULL);
>  	int i;
>  	for (i = 0; i < entries_nr; i++) {
>  		struct credential *e = &entries[i].item;
> +		if (entries[i].expiration <= now)
> +			continue;

This matches the explanation in the log message above.  Looking good.

Let me queue and mark the topic as ready for 'next'.

Thanks.


>  		if (credential_match(c, e, 0))
>  			return &entries[i];
>  	}
>
> base-commit: 03b41523c576f26ad34085378717a0c1b287470f
