Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255737;
	b=4z8EBctxDwWmHAOnLHFufZDv9yxKDTQ1rZh5A+U3Wa+IhJhgyL2Dk7/SIPSErqTTrvgH
	 B9msNG4wPnrB0z1T95Fnj4nCcmZHesAp7nOy/D9oA+NYs2Yw57ptHi9iKHGa2BSFoTJIH
	 8wBNPE72k3Q5f/g8W4rPQ8XKnZT39CaBQstM7YBwNhuKN8z4Aq3ByVGOuRqMIOPzqU31u
	 DmNBJNZWLrDzmDDttgqOFCH5J5WwCE//tATHPCRxVaMPS9clsZ41tY/iW/WaTBOc3N84F
	 ECd4hhc21GJfAyYcHXO4NlIfXTxWsXSTuQvzDfc4gIWtz8J8QTQy8YlmdIdWm5Q3zsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=a7Pge8h3aksWkl7jvx9I2DLoyxl+omIztw0vBJ1eZjY=;
	b=2wImrKccuLyCcjQORJSDwE2X3n04GXtCUbcgcWMgfE83q0154yFkcnqd4V20i6DRrXvH
	 YZMR/zN0j1ToVwb0fzElX8vlRMPio/8/CcTM5SloknIbCTnZL85H7i75AJcSq2o3b60Ow
	 zfHgf+v6OUmKfdJFLfAl2L2OnqGum0U9IRWP3ODvm46pOhp+xl6JyNYfd5upZMrWO9xxz
	 /hyCbwLmZoVWIKNzAxi7QjyCbGcdZ9GBYosYqzPMfCcISPV9A7SZ8tvoQMPBCHOVAeoKE
	 bqvgyuLTqsQqx8snY+SxVLSwpJTs4CnTS1D5Jeu0CdeIeD/7KOLDWWJjMzdniX4kwVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Flk1s+jk;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5744606A32E
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 03:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5744606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Flk1s+jk
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c3441515fso476583185a.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255736; x=1798860536; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7Pge8h3aksWkl7jvx9I2DLoyxl+omIztw0vBJ1eZjY=;
        b=Flk1s+jkUIdFiBZJxmDL79yXc71muPu4mo+xJKUZd8CyAZ7/gFyBgyd2DvFaq4+15j
         YBS+gjYNlK5INZ101Z2leE6UZ07+3McuVHW85NUclu2+xlCS2icOO2kPnqTniqQTBXDz
         IbvRZim0GnkuObhgojmAOAd5wnBboRcJdgirlGOFpUcSKpwOdLmpLtRFyH0txQfSK6AI
         boBqD8He4r+V/bCl8Rn0+yLgwBmXxLi3uGHRsoCh71r08dQ1E77a6tJAWKifaVB6AgAv
         k1WLZNBaXvQizFz4zim2s6EuLBaW3GfbSvhnuLbBujrCv1cdYQJiavTr/7F7jiAnUUV/
         a87Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255736; x=1798860536;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7Pge8h3aksWkl7jvx9I2DLoyxl+omIztw0vBJ1eZjY=;
        b=qTSFvghn9YQHgFzP64P44DYM2bXdzJPOQxY+3mhH3x+ZwstdMr4LL18vpPX98+WK1j
         XQxcp/5J4Ww8buuPSdrO+l2LdhKkpexlz31y+/+sga/RJF6nfBqsDXTBW/UqNWpsG6pD
         TMAtH1Qxqd81VRvq4kGuGgR59Kx9fRcRLF+qDq4nIyI+TQ4TbZQ/56vrxDoFGIFNlrF6
         80ZVdSRE7qduOh7w7DFbNtw8UqwCbKsyFmbzdKLdS2CmXcSP8vybM7rF1UrRrWtvhKoj
         awgPm40ybnV9AcPR8Vx2wXT2vWoRojJ0jEn9977erZmCjsgRoZjVsvvBHVCu00Ztu1aB
         4/NQ==
X-Gm-Message-State: AB4q+uHR6+b9t87F8099MzXAzxzGYTOs9DNBBhwhNRLHx9zdg+uRSe49
	2wyfWz+ZKsRL9cxzCuTqFgMBJBTuaZymx2wrX0jeoabxMnPJKt9M+lhbP6LL9LTa
X-Gm-Gg: AZFdTZd6ywOlzyHp57UNW5woNTT3hU/0/owTfn1ClbQKf28212UctKrz/RD1U4MLJqC
	q1GLjaQud4BJFWRsTkRXq7DDkdl8N9wsa1SkgxGOnHoXKlG6QKMaKQ5pVIK0JgPpAHN8VKw+8B0
	mNyC04IjGOAE5GoXDmaQGPhs1tkTWjYztlDlBKX3GVIZMVtHBko5LETugZvju0/PkkMhqtxAP/6
	KXS6QfS1u0/PJYuA3f9jc25hJ7KxtbQHgvB0fFKksG2ZP9V0T7fVYCoABUcCazQ8Ulv10WUeLJ2
	6VTiL2PMVQiQ90id/Fe+RgUd52zNsy/bxLs+yf+UHWOxXMeV1obNP6mXBC9icgCsPTw3q80WpmS
	tOV6oeFlKS64/uhYZ7qRzwrA8iH8TpV8bHsvL/MLCdjJIOrRaNK82KILS02txZ+Yu47UdaxiSWj
	WQg96hpiOrrN8TpFDjWKp8qixIMK1nPIoZvG9xIDITBhcDTI5SZUN3UPQSUcNy8gbA2070683Ey
	fRuhI2V39pI9vp/SeeMdTO0a/3qB06H842gTfO+YNfwB7vVNOoyA6bn6DRAJ0AHAMpntHSGzB9e
	FHmLrFwoY544akx0nAmg+BuZYjTaEkdi8o0DTtdeHG8sIITUzEuUf8nvzGuuUPZfEvJRuXzx/hI
	=
X-Received: by 2002:a05:620a:4712:b0:946:1dc:a276 with SMTP id af79cd13be357-955a1c826edmr2673543985a.18.1798255735618;
        Fri, 25 Dec 2026 19:28:55 -0800 (PST)
Received: from [127.0.0.1] ([9.234.181.158])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm62518826d6.38.2026.12.25.19.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:28:55 -0800 (PST)
Message-Id: <d31c3a050344299381898fcd1a4eefa73c9589fa.1798255732.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 03:28:50 +0000
Subject: [PATCH 2/4] sequencer: use Q_() for the squash combination header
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

The comment "This is a combination of %d commits." written at the
top of a squashed commit message is translated through a format
string that is marked with N_() and later passed to _(). That
gives translators a single form for every count.

Use Q_() so translators can provide the forms their language
needs. The count is never below 2 here, so the English forms are
identical, as in other Q_() messages of this kind.

Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
---
 sequencer.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sequencer.c b/sequencer.c
index e0bfc6305a..83e07f0653 100644
--- a/sequencer.c
+++ b/sequencer.c
@@ -1916,12 +1916,13 @@ static const char first_commit_msg_str[] = N_("This is the 1st commit message:")
 static const char nth_commit_msg_fmt[] = N_("This is the commit message #%d:");
 static const char skip_first_commit_msg_str[] = N_("The 1st commit message will be skipped:");
 static const char skip_nth_commit_msg_fmt[] = N_("The commit message #%d will be skipped:");
-static const char combined_commit_msg_fmt[] = N_("This is a combination of %d commits.");
 
 void add_squash_combination_header(struct strbuf *buf, int n)
 {
 	strbuf_addf(buf, "%s ", comment_line_str);
-	strbuf_addf(buf, _(combined_commit_msg_fmt), n);
+	strbuf_addf(buf, Q_("This is a combination of %d commits.",
+			    "This is a combination of %d commits.",
+			    n), n);
 }
 
 void add_squash_message_header(struct strbuf *buf, int n, int skip)
-- 
gitgitgadget

