Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255737;
	b=mUXDJUCbYB6Dp+xQNxn5jzpUVr/3toRvDlW+rPQwUYsp25HLzI2lDnefEsw1ikZuKrPN
	 07WrdFFDCGA1rNO3V7KBGdFqw8qkoIrBijP6dQ7kvpwvFDhlj0ZOhg5JozmHqimoW/sjA
	 wuk0j1nDrbx/now/uZNc9NjW0Qk78abdqYagCh2VaQI33Jldi8LAA36N2QGfvPQfBGFbQ
	 BvKDjzrw06vyUu1xxJ/2m5pITjWcmg9HWzLaXWaEsCYXhau0iZCN/0YIuDExGNLjDrYrC
	 0JJSLtN7pfo2ufHh0DyzFrbxSsRsyV8NPwwpqdIdK86ooJNy12Ju8VRVXHval6q8ovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=t0hN8htoq1AZCxM+sQyCHUvBL7W7uGfcINonFiNmT5k=;
	b=2YTCIlsXND+/voL83JyV/gQQpeMatQn12uCJYORT+xPr2Tdx7xm6rzNPBMUy6TR8+z4k
	 1ZwbV5+DbvrFDToqsrSPCKV9Vjq/8J0Pq4YVIio6Ar+o+6lrBatl4F2AIQHGBwhmzeU7V
	 IyEg18RR34DKQ5kJXesK4VWNSPqAGd6LMJAqs+PmUKOjLVrXIH1aX2omhj6dQcMVCybtT
	 Kw+csnnpCUYjqoZY1F6C0nSs3YWFTfFufm9iYYKxpsYmqCVKjDlRlVG5EqkSSXl5IbqKy
	 WFFiiaulEJ0BW7wqzq6qXawn3aG23Fi46G04LNfpB/oLvV1jJ1z+eJtHWrQ2IExoqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjar+zEB;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A568606A337
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 03:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A568606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjar+zEB
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5604f82e240so50496941cf.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255736; x=1798860536; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t0hN8htoq1AZCxM+sQyCHUvBL7W7uGfcINonFiNmT5k=;
        b=sjar+zEBB+PMFBC1MoKpZN9N2217QMzZnIqWin//mGooVQawFuCf1DVKjs63z5VqeF
         /Ex4UH4E4xCHGAMywc64SRa0QS0IXXaE3MhTeZB6fpWqhL0cmzjFHNCR7JPe0Ll0mUU2
         mDIbTgFtxhW7PAnxItDv5iNkn71rdhemyltg59sSq61nK9XMQwl35qvZEuJcYDIsFYlK
         t/VEHRenMSwSWuZHXclJ83M2k5zfXN+v35hXNrbfs3bBjDNt6zzrLvnfuiQCRnQBuxpb
         efYTfnHFKndRHsMsFaeSwey+kNkd9DKwxJfkNbhTk2Mlhosds7Znq7eilKZZET6j+j4r
         SeBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255736; x=1798860536;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t0hN8htoq1AZCxM+sQyCHUvBL7W7uGfcINonFiNmT5k=;
        b=DlTYftqqtaX61YhrDpu+Q7DyAtifOnK9q+CtBozHv0mEIfUXyxjhOq9+C3tweZiop5
         aUkRGBjyn/CWcTz6X4cTVLlVUbr3XU5EqpXbWsMKu+kxWVsX8CIhXMwTO2M+1Q5+cpzl
         Mlx7GLpXDUuza/67Z0ZLfgw5G8xtp+zI15k8faPowxmsPhpzrqEMt3/1pJXlBEcRYdjQ
         c6LUDyP8hCYDlR8Q94iwLatC57qbWQwb/Y3V1JCVfk/S0ThvIxl9DPQUmYDvVH1CVyn1
         7n4ZvegyZLPG/ruX5v3cD0ysnqzw7oey6BfJUgYdQF1efzuWcPvDbpBl/AESkrBau762
         Khww==
X-Gm-Message-State: AB4q+uFnsTbjvzfw1wFOamdPLdqRS9R2RT6sw+UGCu6+FZNQn/pd3C47
	QN9kPsbmkK4o+FRhTYjNWOeGCFAMphFK5Wa8y+Leyw/pNhqyGZKayysj26yAGWMR
X-Gm-Gg: AZFdTZdpIueZ3cb1BSlFwTfP5OEOV0DnD10prDxwatQGG+JdckeW6MAzV+5HZvQdj3W
	ExKpxRaV6JFrvqZ4lbeACUVzxdJJDnCMg199eHzhRJDmNWJNC1TFO1K3vcHZM0bu09UWwevabsF
	qAaOSiV776bpVm0UAa4oJDYSMzGRXSkKeOM9r6Z8yvI7vxskdzcvv7AjB2BZ+bjpya6LUVsXVhi
	U27SjaVTtnXDiLrqarseD58K1fgwECqX+jNhFFQlMaNWbgLNXC4Ui00MgoCWevU7cqH4/pyvoYj
	t7kykWYvbd1sUpQMRpaxzyWJdn3uRW+py5wXYWbmMzGYveim4nryk0qsIurTJQ/Kq1zjIvHhNJy
	nXldk2x5SQTnERzayEvWj7J4wl1Ld7bR+EU1S+GoiP0YGeIIgsfQvocLJAnX60qsdn9Yz1ootQK
	EJzGcAznjLF+U3mSIMo7AXRmWoEWjtk+xSLMNTNMKnZW/2HQVKxyJZB3XVix2fU0apjXSKC76Z9
	motDPEzkPFgyRQxDKkTiDUmjlzAViZU8Tv5kw4Qdr8gDtjoXqgI2vxPJiYgFGN/f8lWzoYZ95Wz
	yvDhn1/J6E/eG+/VQx0Ey/QzEX3Ow8Mczp1dQrVVW1aOX8oBfVQnoA==
X-Received: by 2002:ac8:5990:0:b0:560:4902:db83 with SMTP id d75a77b69052e-5608f47b340mr198250581cf.39.1798255736406;
        Fri, 25 Dec 2026 19:28:56 -0800 (PST)
Received: from [127.0.0.1] ([9.234.181.158])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56092fcebf6sm97111261cf.11.2026.12.25.19.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:28:56 -0800 (PST)
Message-Id: <7b7d374c2945e59e6ae8d53a228382e564220d0e.1798255732.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 03:28:51 +0000
Subject: [PATCH 3/4] cat-file: use Q_() for the remote-object-info limit
 message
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

The message "remote-object-info supports at most %d objects" is
marked for translation with a plain _(), which gives translators a
single form for every count.

Use Q_() so translators can provide the forms their language
needs. The limit is currently a constant, but nothing in the
message depends on that.

Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
---
 builtin/cat-file.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/builtin/cat-file.c b/builtin/cat-file.c
index 8870a210ec..2a0200fb10 100644
--- a/builtin/cat-file.c
+++ b/builtin/cat-file.c
@@ -834,8 +834,9 @@ static void parse_cmd_remote_object_info(struct batch_options *opt,
 		die(_("remote-object-info: failed to parse command line: %s"),
 		    split_cmdline_strerror(count));
 	if (count - 1 > MAX_ALLOWED_OBJ_LIMIT)
-		die(_("remote-object-info supports at most %d objects"),
-		    MAX_ALLOWED_OBJ_LIMIT);
+		die(Q_("remote-object-info supports at most %d object",
+		       "remote-object-info supports at most %d objects",
+		       MAX_ALLOWED_OBJ_LIMIT), MAX_ALLOWED_OBJ_LIMIT);
 
 	if (data->info.sizep)
 		results.wants_size = 1;
-- 
gitgitgadget

