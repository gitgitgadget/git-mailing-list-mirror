Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973966;
	b=TQ+SziJ7WKYDZCrLPDH4pWgdbaArXpP9ZfwNvzGio83Bk+UMp8p7Un7m0GotQib9WVMD
	 xDunw5NHtc0C7mNnbglrQCVVIL+qTXq92eMRmxjWBAZkZFfFltZuSiPiyYGBb+ZIfGhEW
	 KSK/MsQPHH7QuXpRtaRRltTsT8PFdmPJtKF3a79mAieYZRFrC7YGTRXo8MNMBuZleY65v
	 lDhF4+G8i5Ad6jAlZ5r2Rs3ZywwTsOV71NfkqCWrkGnsP6bFJ0tCTDrBgfEvTiyrQEDk5
	 ZwSqXm1XyAqrWgoJy23tREtf3KIj0iDgCwj0DpalVXIMufStiwBBnUfw2RKH2hWB9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oYwp3E0jXiKFzoJx2OYZhpAdzGOL270eFBifgpMj0Yc=;
	b=rbF+6UaP+XMkHXlT/kOwWpXbk3UtFIK9nl8ZsMvEVzR94U1hPh2bfAGpj69y2CEL8NXr
	 9YdrjRPm+YWZYx7EJuLOrrShTmuNR/wEpFUnQaLykym4BkowYDehi6UFa/S1+j9lmnC48
	 wTywT9luF3Ue98M7lVMCJUMGdlFTbRV40qMtsvw3da1yl/kA/zfCLjQaRxtKzlXeWRSgS
	 gyG58+qyjLobsttiDoON1kJqlmvjZf9TygSgOGAUTMBbBaXgQe3UMoiPKdeLB3Ua+HAi0
	 +9dctYw3Otou8uO0YQi7IZj8lIs+KaGBpSfU73DbbKoJVO9Pi3JAlwNZx0baZ9yCHHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjO+W0lp;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4701E606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4701E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjO+W0lp
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7309e15a4so10616415ad.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 13:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973965; x=1798578765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYwp3E0jXiKFzoJx2OYZhpAdzGOL270eFBifgpMj0Yc=;
        b=jjO+W0lpxP+QeZkEkUbpJT48hqGj5LJ2kTv3eFFgrlSx0z8IMNfGEXucxz6+NNvvB9
         sQvgc/BtWIP6d/cL+88CcykcmGO8cHRlRokyKe7zSkP4IIVoOQhmCPjCSQk2/nmrG1kx
         RJZOD6yt4CFQcL1QTyf71k0EvNiYrznIqNApuciUmzAb8hD6bkSOl1DPIWwx7WnxKwlO
         emG5HE8ZSLK1jF6tA61M0PYdZyDhM8LzWWKxt4q79x1HO64ZyfPjN0X6ukAKktM00VU+
         I/82FrRvTtW5NPWbeYfzO4mVQt4IbmM5X5pzla48mtZXIx6PqX3Ulf1NqlsOJ4tdptsR
         AwjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973965; x=1798578765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYwp3E0jXiKFzoJx2OYZhpAdzGOL270eFBifgpMj0Yc=;
        b=GGPmeLGsQNqICLvSpyOg7AeIPUfjSO5BLvQpWSG5VP8fl71NXHZd9x9j6MfSFMIKA9
         /3objv1GbtGRKIVkgbnZuFSNqH4NP9rUMGlsz5UTbgiUxecQl/SkQSJ8jjEpTrxV4F4G
         xtf5Gu/nM+j9SUjdJDYGTSvTJnmq2hIJdejw5uuElNUX1F4HsH8/3gUnPHQDSpm8AXU8
         tY5phyCWb6so+kRmg+q9E5a7KdrKDQzAl3OD5m1XczXJTyBoZ2x+ocaSViiFpmuu94gA
         JMHrEeYUYMMaeHWCOZ3CU5t5MwJBm3RVkkiaYr/DyiLzwmxtPOW8kg4JamCy5tzDv0m7
         fS5g==
X-Gm-Message-State: AB4q+uGeLlLc4sAgriNWuJCAyvYRBzKT8hjZBJd1rmHqkjyNlXplkP+1
	wcPBdnL4DQZjRRIhDA0N06KsVfqsjbjr700z3LcjbyZpa9caKZiI8L6cxzQSG0zh
X-Gm-Gg: AZFdTZc2KJXpRyjnZIURvauDJQlSkZ5VIdmsEYbS7txBQQAbGJWK+UBaPXeXnX827/U
	7+3R4rcQp41wriRsfEK2r60KZsQFflEZuVP5/38rDJ2RD7vfYpMIWsmfIre81JwybdqayoH01+X
	ieI3mG3hr+U6/StTeNYqBjNboFREH175ON6il6yyORuOgoW29/RixmR9f1ZpiGvwO72VWTyFjMM
	1V54jUETpQJJzQkZucBnfaBtBYNERRbR0uOc6fqRQyKMf61xXyFWqvWhYWAHQpke7fSH6qa4ltc
	mNviI1DGCDFIKAN0/7GqLGqlM09ryjCRtAh8RNggDq1TbokQnPU4lPQ4GYn79vl6u0od6igj1DC
	HeZ7hixDrspaGCpfjhec2gsrixLGdSKLxSi8A+R13rdGz3v5NBvwG72p1LVQzJsSS7E6gu/JgCx
	XPbFn7o9qGpDz2fnTc+apMLcwt9Jg4eCFrrnfbKPIbpcWSLl1KCH3xq7gipV1Wx9jjLyb4o/ayO
	fdYcxyw37/VyBKw/VwLp0P5lKYAuhgjrqM9Ks4B7TOxxgugalJyiQvyh0Vu8hrAOoRoQx/Ty6Yo
	Gk/dK01HS4W3r1y7jYuGEg67KvDocPxhNKX9bPSKYN4Xmzj21w==
X-Received: by 2002:a17:902:ec8c:b0:2f7:51e0:7c78 with SMTP id d9443c01a7336-2f772372c65mr30974715ad.33.1797973965505;
        Tue, 22 Dec 2026 13:12:45 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm4808395ad.32.2026.12.22.13.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:12:45 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v3 5/5] fsmonitor: remember the watch of a pending rename on Linux
Date: Wed, 23 Dec 2026 02:40:40 +0530
Message-ID: <20261222211040.159899-6-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222211040.159899-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261222211040.159899-1-agab0323@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a directory is renamed, the Linux listener gets an IN_MOVED_FROM
event and then an IN_MOVED_TO event with the same cookie.
add_dir_rename() finds the watch of the directory by its path, and
rename_dir() looks the watch up by the same path again when the
IN_MOVED_TO event arrives.

Usually the two events are consecutive, so both lookups find the same
watch. But inotify(7) does not promise that: when several processes
cause events, other events can come in between. If those change the
path of the watch (update_watch_path() does that), or add or remove
another watch under the same path (see the first commit of this
series), the second lookup can find no watch, or a different one.

Remember the watch descriptor in the pending rename instead of the
path, and look the watch up by it.

There is no test, as a test cannot make the kernel put other events
between the two halves of a rename.

Suggested-by: Nicolas Riebesel <nicolas@adamatec.com>
Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 compat/fsmonitor/fsm-listen-linux.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index e22d8e82a5..d2a7bc048f 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -37,7 +37,7 @@ struct rename_entry {
 	struct hashmap_entry ent;
 	time_t whence;
 	uint32_t cookie;
-	const char *dir;
+	int wd;
 };
 
 struct fsm_listen_data {
@@ -284,7 +284,7 @@ static void add_dir_rename(uint32_t cookie, const char *path,
 
 	/* add the pending rename to match against later */
 	CALLOC_ARRAY(re, 1);
-	re->dir = w->dir;
+	re->wd = w->wd;
 	re->cookie = w->cookie;
 	re->whence = time(NULL);
 	hashmap_entry_init(&re->ent, memhash(&re->cookie, sizeof(uint32_t)));
@@ -311,9 +311,9 @@ static int rename_dir(uint32_t cookie, const char *path,
 	hashmap_entry_init(&rek.ent, memhash(&rek.cookie, sizeof(uint32_t)));
 	re = hashmap_get_entry(&data->renames, &rek, ent, NULL);
 	if (re) {
-		k.dir = re->dir;
-		hashmap_entry_init(&k.ent, strhash(k.dir));
-		w = hashmap_get_entry(&data->revwatches, &k, ent, NULL);
+		k.wd = re->wd;
+		hashmap_entry_init(&k.ent, memhash(&k.wd, sizeof(int)));
+		w = hashmap_get_entry(&data->watches, &k, ent, NULL);
 		if (w) {
 			w->cookie = 0; /* rename handled */
 			remove_watch(w, data);
-- 
2.56.1

