Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255736;
	b=xY55hbsxZc7SLIybepiatk0yOa/uVh6py2Rg1XWLyvUYAKGi1NQjMvJVg2wTTS1HSuK6
	 SZ0zvsqayw+m2YvN1sHaRpkae6MG6UMoJogCXy4px7/wufBhMOTC+t6dJXZuU6mQFZLeB
	 lnSJLBA0nYmcJUBWWdJFPO8n5LRtzO3Dle+Y0jySvviYG4KjdaOyjESScBYy2aSWpwLHC
	 AQTfyqfdMEgRpOAcr2tNPL7kcX6fbjepHpwsSIT7JH6YgUePnRd/VdzQnq8C8WCbwtIhO
	 MkM3BCWjjCEnVTiaOXDF1Ycah9Ugz7QMDYTRA5W+cfcpjIYXjvgJabuzP0BHQH80mtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=r/21eErB6rd4FqMpiW9ts2TtMrse8e1A8xbwQrwpaEI=;
	b=2LtwceTHpE9CRadE5yVxULg0TqMD5qN3A/fefjjAX2y5U9qV1/fFmMvCT0AHXjenp74c
	 /OR5LS6Ayqem97B+6dq0+Bhq+UvZKkTEWnRW5gPrvhX4d34lurJiNzmUWsUusIKgw24m/
	 L/kshqxx/B1Zl1xVamw4VGsBZ1ZCtxsEYV/n66LBPZWZbWvbBTf1cRoM9RvufXuor/isH
	 nYlknl5fdfuJtNlAxxorYOyD4AIhDWMpbwwKgKFLkThEuXjUSEV1YRKbdLH5iyrZxy3dl
	 lHyFBuk1L5f1Z1hntogObRnthOwjBXpKFMpwshhZXSXxCvWNWPYUlVUoYzB6Mm0pG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFCMSqDk;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F47606A322
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 03:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFCMSqDk
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9265d3719feso17973046d6.3
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255735; x=1798860535; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r/21eErB6rd4FqMpiW9ts2TtMrse8e1A8xbwQrwpaEI=;
        b=VFCMSqDkfffiTVGmYFn5pqLywt4DySW/JJBoZDQNOZQ2BEaZkS+slfbimzAQCUMBpK
         ukI5QMgSM/r6Oatq8t/UsqBzrUMg6wjmoSGHAEsY0fLg37Zjx29R8Wslco6VenVOIX4+
         B3jJByr1w/ixtpGVPjpTcy095FCFSr5Des0r/Kce79nFC0rQZENsb123AN3tyljPGqoA
         GCkMebYnW3lUULAKfZLOEmLMmOINeyHu5uWIUVPiEvV5qEe4VGOti2YVZMmy1BpwF4rW
         yZMzW6N6OBCt6zdBk/2QXcn3JE4erdQ1cfEBg+pCkCfY4L1CMlaynFTHBy6TWBIyrmLU
         ZpbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255735; x=1798860535;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/21eErB6rd4FqMpiW9ts2TtMrse8e1A8xbwQrwpaEI=;
        b=RV1Pe7Q2nvbso41bZQEl7IqzMymbesicC0P0UUOIpNT0pT/A6//sUkfew4ZhwspI2c
         rebNFGQTPG8GVCxOOYZ6rDdXLXuE7N/kTTC50qdIjLyxRQcgN2E4M8ZjFAr/LC1Bk3WO
         ISwMSA4MPw8X0OUhp04sLrMtd6W2eOXRnADdeObyP3cuKfHDqhffEFSf00yoXiZEVz9u
         OOsbBbbDlwaKrVgccG7vIuLowauxMWwKUS5fDuwtuwEp7WsJ0h3IUXQRK9chhpiHwp65
         j5Yt2DVDmqxnaxihK3g/fEgtrRG3T05sbiefh+882zv/FDIA6n5MCcCceRSGkWXgYUop
         Y2Sw==
X-Gm-Message-State: AB4q+uHVx5JfC50yl2deRvUzZ+Gr9VP5O4pnpsdUHh5ywkTls3zzQm4R
	D1BTzPfyqSGADqBsByXIHk+qJHb98isNMXBGYusCB0aZXp3VTXutxeDK8DcMjmsJ
X-Gm-Gg: AZFdTZcM8WyGfyKbLFQx7Pr4yYKnkOQjU62kxYYiy+plfzLK5bhMDN/gLmUbsHrtu/z
	6zynBTNVudtBbG7nXt0/SPInYPOK34GcbuD57wonkJ3Gr1DI1uzgYmzrZdYsO4MeM9CB38uIA2C
	VBXN+ueSKEqV2tF2cSpf77UoXPxyvKC4QltPUEkQlc+5xOzc5tjOk6J+HpR5cJndUpQSuQ6HYmr
	fmz9w0PZzhvKpQ4bVeScwwz4b4iZTytvMVelTAodLUinusE88SpZ9Cf4DuY8t7xqt8Up6t8f753
	qvAZ66T2RTenQILW7F9Ei3qREdOCLwQqLg2a9CFR0xPGLdb+Tfi5+ux78uAvA4mmpXvWvM3w1xj
	4077NeG16C3UhaUVqz3NN9YApXw1e/DcSIAJINSJfqI1uzhxhX62XGa1/i594GBSdF50NLttGAH
	8kNi515cd9EUD4o2IApsACvx4BdHF8PPDdQiYn8zcZDPuihtnfzF2uZax/H10LE9hAqz5pqWH4C
	eTd/9U3nytKm/MnT4fImJVvmumkgaKySvql+NsJvzL3ml92kb/3y0/xBVbSQnCKedrYWflXEZAo
	WV65LG9X0QhJyF5+zrV5GuTAccSm9fVHx6DyGxo7mYJm9BRGeZIrKA==
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr246487136d6.12.1798255734774;
        Fri, 25 Dec 2026 19:28:54 -0800 (PST)
Received: from [127.0.0.1] ([9.234.181.158])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92499e66774sm124579976d6.44.2026.12.25.19.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:28:54 -0800 (PST)
Message-Id: <6b2ff2f29ff01aa2968432be9a262a471f4855df.1798255732.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 03:28:49 +0000
Subject: [PATCH 1/4] add-patch: use Q_() for the split hunk count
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
Cc: Sumit Kumar <sumitkanpur2005@gmail.com>,
    Sumit Kumar <sumitkanpur2005@gmail.com>

From: Sumit Kumar <sumitkanpur2005@gmail.com>

The message "Split into %d hunks." is marked for translation with
a plain _(), so translators can give only one form for every count.
Languages with more than two plural forms cannot get the count
agreement right with a single form.

Use Q_() so translators can provide the forms their language needs.
The count is never below 2 here, but that is the same situation as
other Q_() messages whose English forms are identical.

Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
---
 add-patch.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/add-patch.c b/add-patch.c
index ad581eb4ae..cdd2208b5b 100644
--- a/add-patch.c
+++ b/add-patch.c
@@ -1942,7 +1942,9 @@ soft_increment:
 			} else if (!split_hunk(s, file_diff,
 					     hunk - file_diff->hunk)) {
 				color_fprintf_ln(stdout, s->cfg.header_color,
-						 _("Split into %d hunks."),
+						 Q_("Split into %d hunks.",
+						    "Split into %d hunks.",
+						    (unsigned long)splittable_into),
 						 (int)splittable_into);
 				rendered_hunk_index = -1;
 			}
-- 
gitgitgadget

