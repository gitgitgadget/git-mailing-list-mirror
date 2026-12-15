Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348207;
	b=qWnTepQpAyPSI0Qm1cRKEXCeUTnKjBjPwZZRt/ZRS6AuTs5N4esGXp/JjGdfmfVmFlmw
	 JjiJCb62l7pdudFrPufBnLzYWYECNBBZUQ9dyhT5g7Agc8pKE186cFAgKTkjg9mnufg+9
	 b28RgqXGN65J2AA7WsXP7TBzz1HCC/Ck/ugEY1Yy6GIaQvFQgKoWYbisty+rYkpbhSm5g
	 wB6T7imiscYCzmIkEZ8lA6S3+yEIUGlWhBtb+nMPR6ROgiyd9w56LOMx23pBm0pNU/R+N
	 dWFH3bKppLH9BYEpUFhxuKqB9VLFjxNWlU4TTUzRCtwGwtYNzxgoN/fx/lhhvLGV1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348207;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=/BK2fETlc2rUvKtMSvkSO4GT3Xp4FfZ0Pix46ZZmNGM=;
	b=KVmfpxdhBFeT7SWTrJuanQA64k4A0kdbQ9dXQqGLgHCeRoDZYvJUlkpCmmFIGdTfQtGY
	 PKTnFqRA5vKu1oRJ32HgTHSnUSnHGeeeBvk0Z6eOBd90g5qAVpBHWfQ/olmHSphSfB9Vh
	 +kKOPGqgZcMhsMSg15K2vPMbUH9iFBj7WIvQ1DtT7dQChgHIqPopRklQj6G+3Dx3QoCTu
	 0qMxc2SM6UK3J0EldQ77q4vUGWco03T1MnO3VIGEnSxdedMMEqlxREwNM/y4E+3h7avAS
	 wne/4CKs+hMxeSBbzhADW4QfrSmfsg9TI+dktS/Mxx9uOAV/ll5Pwgu0PjFFC9P05FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=Yr5SFC+F;
	arc=none smtp.remote-ip=95.215.58.47
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692A4606A321
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 15:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=Yr5SFC+F
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QwCxwK1JYMVQzz2bRn3FgI3R4zKLACrDZncXVaRrhyU=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797348204; v=1; x=1797953004;
 b=Yr5SFC+FkiFW4dUR+Wu0Y85HPXFiLlmr/6DpSomf7SakLC+AoVTvYJ0EIkzkGr4D7jcBw0AM
 AQkip+ufQz0sstTiZIWB7fcG2TmWKrCnDETBJtv3Upvg1xMdzrs9EaG/wHYISBM8fpENRY6rvoq
 /ZKj8jM5ECECpF+b2YSNU+jQ=
X-Envelope-To: git@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 5a857ec953779116;
	Tue, 15 Dec 2026 15:23:24 +0000
X-Mizu-Trace-ID: 5a857ec953779116
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, "brian m. carlson"
 <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2 7/7] packfile: skip closing packs marked as do-not-close
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-7-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
 <20261202-pks-packfile-global-statistics-v2-7-bb8be4aa552d@pks.im>
Date: Tue, 15 Dec 2026 16:23:15 +0100
Message-ID: <877bhar2jg.fsf@dev.null.iotcl.com.invalid>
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

> When closing a packfile to maintain the maximum number of open packs we
> completely ignore the `do_not_close` bit. That bit is only set by
> git-fast-import(1), and as that command allocates its packs manually it
> wouldn't add those packs to the list of all packfiles, and consequently
> we won't ever try to close such a packfile via `close_one_pack()`. But

Well, sorry about that, but it's `close_lru_pack()` now. ;)

> that feels like coincidence rather than proper design, and the result is
> rather fragile.
>
> Skip over packfiles marked as do-not-close to reduce the fragility. This
> should not result in a user-visible change in behaviour.
>
> An alternative would have been to just drop the bit completely, as
> git-fast-import(1) is the only user thereof. But we can't because it
> calls `use_pack()` indirectly via `unpack_entry()` on its written packs,
> and that function will close a small packfile in case the mmap window
> happens to cover the full pack. But we also call this function on the
> pack that we're currently writing to, and closing that pack is of course
> counterproductive.

Thanks for adding this paragraph.

Overall this series looks good to me, apart from some tiny nitpicks
which might be ignorable.

>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  packfile.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/packfile.c b/packfile.c
> index 5b1358182c1..6323c44c1b9 100644
> --- a/packfile.c
> +++ b/packfile.c
> @@ -414,7 +414,8 @@ static int close_lru_pack(void)
>  	int accept_windows_inuse = 1;
>  
>  	for (e = all_packfiles.head; e; e = e->next) {
> -		if (e->pack->pack_fd == -1)
> +		if (e->pack->pack_fd == -1 ||
> +		    e->pack->do_not_close)
>  			continue;
>  		find_lru_pack(e->pack, &lru_p, &mru_w, &accept_windows_inuse);
>  	}
>
> -- 
> 2.98.0.rc0.245.g55e557da3a.dirty
>

-- 
Laters,
Toon
