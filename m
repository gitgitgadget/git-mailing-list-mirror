Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325431;
	b=Ie9G4d9BthNRmOWxGWhdJDzn/yD20yTj20AJXuscgU7eX/F8gfZrwjwmSTvZdQYgDmV6
	 oi9i1keX7v+MKWiDleYCmyEFGK84hZga81Jyox5J44JtUO1MITQ9SirNKHhhhA1vTYoex
	 s/083VWWrJphliErGQYO6vMM8i3ze6lySk2EUdaL09FCJnygv8I3G2LhtFQZhbGcC352Q
	 4aSi4DXiBUYRkHFIurrGLyUqBZCpPlkJ2xln30RHgRwWdCu4BxtWlSEq74u/vAK1uqgm1
	 nrm90G8OoAX2p6Cp50Estol2IXof1dj86rGYChNJyV4v3LKfrqpntvaU3TMaNxleb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=2YCuWdqdlJB5fsithUY1+3P78qo+aS7Sm4lNw4GIpb4=;
	b=lB9HNYHasy4CFQSgNQFMNxxrEbGfyRcMJF0c9egkTKhmOigtMxwNjVB17kk9o3Fs1R+Y
	 DymIZK0dwCBrO+Jek6SW+kYmcqNbQbY8y5lQMoUor0WsmaJrCc9kwC2Ka+tRXS+AsVHTe
	 X/iHnXGM/QaMyeqg0DYV1KpA2s8NGNCcTAHHsxXZ2oxRlzyo91EOqVIVZ9svZJU2p7svw
	 Rz/p7Ji9BljYu5mE3SDVdOxf7L/cFG7OYtQt8sgA+6zNx38Lw9yN9pT9OijhKGgMP4ifU
	 rpJDWMN82oW+PLddRd78KRWSnG5csSkf9b7yBJb2k6VIUyWXEhuSFNom2q4X6MkziRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/t252mM";
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438CE606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/t252mM
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5981c4834so5092357b3.2
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325430; x=1797930230; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YCuWdqdlJB5fsithUY1+3P78qo+aS7Sm4lNw4GIpb4=;
        b=k/t252mMMS48rZpfovxq52jPLbPujTVVAJ9Jy6W6A2cAw4bJFk6PSqxkALDr4OP04D
         tAorno0HWcIPH1hClKAh4GCdecPYGfts/HmoX6rOx+SIHcyRj5+Y0H2flBHUcjxR7I6m
         F2JRAvdCtEL93VIdWiWRvKzK4nDnNRumfWBvfMNT9ECCOvRrtekhIbTzyahX5WMuJP24
         PUGVkty+DFcx8gSBnBSoI1o6CA9MBDvNHSHyDRoNShR050GZdrpUUEZncsty5gW7E96d
         mKQMNrunPb9TYd4Syo2iCi2gxdOPGgQBYEZFrA/lH+UaPjM7luUQXjZwqh8INAcTYY3i
         0ZEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325430; x=1797930230;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2YCuWdqdlJB5fsithUY1+3P78qo+aS7Sm4lNw4GIpb4=;
        b=AVTniNNUjod/E83GuXEmtlz8OFImCWnNCrPvzh51mxot2sc1Nb8LwpElk67n5K/8Eq
         is7/RjiMiAfDR50UIUIS2T9c0FuJI5mxTw0EA8tNIo/aXgr87nILlW3piG+tdhWjOOs4
         Xs3HlKVx6bd1mmET/DhtAuoEbEYGdsA7IMBLGyQJNcLXnbfEiBPGfnuMIdrJ3kQasCNz
         FRvRktMib55Hq8oUOx6vde26clCepILdjehXXu9kcvaqe2UUKr8So+2QBZySZY/4if/O
         sNpKxWl0odKlB/KZstrheQ539uqy6GFjv5ct/8Eqz4M1jpisCa0XloOgDwXWo7LHfG36
         FPcw==
X-Gm-Message-State: AB4q+uFOI/LgkX6VXvdhQFAU2+TAmflRC1haQx1paZFHuuxddscnTGGu
	Lv8Grva5lOcLjEHebe8/RfAcojH70XAHI7fnQkThZEfqO8YEpMFXtaSH+ZzIfzmf
X-Gm-Gg: AZFdTZdFfcsoTRPG07s0Qstb5RHhwcNk/XN40nQEkTlOyIRbuM+HGHjlmkLgBJLUodk
	8nkHSMph2Ic4+ja7whSWdDe8QXCQN/mUKV61HwACKdgKnFnKeBUHWrq6lc6ITBVfUW7pQlC0ywe
	owqlp8XaTPNnKCFn/cLXFfXFsKpAlBOE7b8SHzvLUPCJAXbT3pnYAxuWkPE+gvkult46HfOeQW7
	qExCdbiObioCJEOyUHwQ77Ic1cfEO0cjIUGj3K+MVDWgtP2i4oYSnJa9Dbmwf7C3Sy3ZHwCpoWb
	2yu+cSOPG/Hayu5hfobgUZlSIjckTIIlxMyNdY6nNvC4hFmzQXS2DYZEEqgXNQdDyZBY6LOIPig
	q5zZ+9OCPZhUNukSr86nevYoE5+PefZnzvWYNKGSNqrsrLNQiE40f0XSvVHOD3nyPXZPvQzUYgd
	QT7AE4+0cvc0WVbpuuhG9K31Vybtmk+NhHkooXpss5GPv7hFrX5wagzK/0mObvgDoTkry4e23zs
	vz+Y6QZ+UvAxW7+Rr85p1ZoQmPg6XtPKHmtzcujpmMOsGAJQI/WiICQ91cnIDK4kbmg2VLwbNe0
	3qHTZNyQgRPP3Kwh8tDiWAVjztB8ZoAdvbnElgJtOXWDuK27HXNZKQ==
X-Received: by 2002:a05:690c:e:b0:8b4:cc58:78da with SMTP id 00721157ae682-8b7774c9d5emr37113037b3.24.1797325430022;
        Tue, 15 Dec 2026 01:03:50 -0800 (PST)
Received: from [127.0.0.1] ([51.57.153.172])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm6020137b3.9.2026.12.15.01.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:03:48 -0800 (PST)
Message-Id: <pull.2369.git.1797325427693.gitgitgadget@gmail.com>
From: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 09:03:47 +0000
Subject: [PATCH] pack-bitmap: drop redundant offset_to_pack_pos() in
 try_partial_reuse()
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Daniel Lockyer <hi@daniellockyer.com>,
    Daniel Lockyer <hi@daniellockyer.com>

From: Daniel Lockyer <hi@daniellockyer.com>

Since 519e17ff75 (pack-bitmap: prepare to mark objects from multiple
packs for reuse, 2023-12-14), try_partial_reuse() calls
offset_to_pack_pos() on the delta base unconditionally, ignoring its
return value, before branching on bitmap_is_midx():

  - In the MIDX case, base_pos is never read; the base is located via
    midx_pair_to_pack_pos() instead.

  - In the single-pack case, the same call is immediately repeated
    with its return value checked.

This appears to be a leftover from splitting the original checked
call into the two branches.

The call's only side effects are lazily loading the pack's reverse
index, which load_reverse_index() has already done for every relevant
pack before try_partial_reuse() is reached, and emitting "bad offset
for revindex" on a corrupt base offset, which the slow path reports
in more detail anyway.

Drop the redundant call, which also avoids an extra binary search over
the pack's reverse index for each delta considered for partial reuse.

Signed-off-by: Daniel Lockyer <hi@daniellockyer.com>
---
    pack-bitmap: drop redundant offset_to_pack_pos() in try_partial_reuse()
    
    Drops a leftover unconditional offset_to_pack_pos() call in
    try_partial_reuse() introduced by 519e17ff75 (pack-bitmap: prepare to
    mark objects from multiple packs for reuse, 2023-12-14).
    
    In the MIDX branch base_pos is never read; in the single-pack branch the
    identical call is immediately repeated with its return value checked.
    load_reverse_index() has already loaded the relevant reverse indexes up
    front.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2369%2Fdaniellockyer%2Fperf%2Fpack-bitmap-dead-revindex-lookup-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2369/daniellockyer/perf/pack-bitmap-dead-revindex-lookup-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2369

 pack-bitmap.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pack-bitmap.c b/pack-bitmap.c
index d3c7997fb3..522cee160b 100644
--- a/pack-bitmap.c
+++ b/pack-bitmap.c
@@ -2315,8 +2315,6 @@ static int try_partial_reuse(struct bitmap_index *bitmap_git,
 		if (!base_offset)
 			return 0;
 
-		offset_to_pack_pos(pack->p, base_offset, &base_pos);
-
 		if (bitmap_is_midx(bitmap_git)) {
 			/*
 			 * Cross-pack deltas are rejected for now, but could

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
