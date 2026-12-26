Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262717;
	b=f6TPSY+sixz5SdAznj1bmLS35pXIqYHBmDo1zWloGX11qauMGkWbQJr/nAJ7Pmw/sqc9
	 cX2Fj7IiOuNIWvW9saCVfN586xzqldWO/Ju6PSlXqrGhs4HvxwlqyhYa7bHeZeR3Qfwrl
	 aVjt3SzWEw8cbUovTojM7iwDe0ndmxviIAuk3TxKlyVjqBqtoeUWhGsy4xUh+EG7CV6Qy
	 nicPleFpcvBJ1xvmJkU29ZB6Qo3lVuDK/YBmd7gI0fIlJzBm4sJzEBuSHVDcgNbSXq8VK
	 BaxEtQRqqpf72RiGKB3M7ttFxlhYG9PdSTp2ESJIhkCpS+1niM7AiLD9PoVJdRN5PxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=t0hN8htoq1AZCxM+sQyCHUvBL7W7uGfcINonFiNmT5k=;
	b=Ew62wpDLmSWPmFggLDl6HgSCRx3VsKkIplJ8SIr+9HMgMfuNsO0qyjbrPcOMk8hfwZSj
	 JOSkVBeVzBCcWOyoegJb0JS1KV0toFYlw1Gqnvf3fqgta+mIcG6SWl3epA1Q/XNTjmw+Q
	 VZKu0tEFNQNtS6+Iqs3Rai61vVuseiruzOgDBYcExRzjyFeFJIkerQM9GKddg3sCZgOiO
	 ZkczJcs3QgAkaf1qtgIc2BVSM4xug5VG6lBtQC6HlwbKwX9YcnhpQ1wvZEyknZzCA5MAw
	 p+1M/8Oga3LRp7wcyL7pI1jZag9YCBpiDBjfgibYMdJ5ykS7THG0BaeXV7rHYvitjWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Thci1Pk7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBA6606A686
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 05:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBA6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Thci1Pk7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so5167106eec.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262716; x=1798867516; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t0hN8htoq1AZCxM+sQyCHUvBL7W7uGfcINonFiNmT5k=;
        b=Thci1Pk7v21xVO94VPjzPJRU8Y8oFzzvNuu2sNvbC2R7aTWc1c2E4xIy4Cn8mhdRu8
         MN7bf+eGV5vsz5drpr8ujme8WPUYYGq2Uy9q4CwycPqMTDyXc8zFT2p2DHq+Cfq094lx
         cQYigXnb5gKO6lbsqQnD/+XbAgRsUG7Tpf/QFwl85LVN58LNe/XMaQARgipvDUUopoUE
         CqGHZe0M9oeDXz2V167ggX+IdWzG/q7y8BWOuHE2cxVJdaLIe+/d37qMx8l8wBTwrnI1
         MxGNNFrZdrlNCDJcExsX7ddmE/BsEyK8zwnyIRxNsb1l5oNAEeS7BF6/pw7UPFdvTIcn
         Dp+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262716; x=1798867516;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t0hN8htoq1AZCxM+sQyCHUvBL7W7uGfcINonFiNmT5k=;
        b=kwuAtFy0P/lLYxpcD2PcS2ck+8GtcPEIxllCKMAK7XOik+CGxRuSb7WV4B3bb0ODrt
         8glaPhnMENgs+Ew4wrcXRxhWbU1mnfIRIGTGJxE60PNntv1eMJ4wUXUC8kyqXv0hknom
         qXVDKCThwkZaQwHBtFRgUU1tu9CVpuyvNTUBcoPGXcuDZPY9OIzZ5+y9FV3dlcI8E/wF
         n27Y5WXyo36uhjbdUiQSivZNqlczWK/JG1kV1meT31OxVeQF1pGl2QsiOELmUcF3UhG3
         qqRAOzJw3/0PTNC6GXEp7KG4Es6OpsrU6jifRNthixfTp3h5ph4D0UQvlnZWIQKRZp4W
         ZQFg==
X-Gm-Message-State: AB4q+uF1I0Jg15KirkIhWuOMdEiYedADW9MfUGHTdTZD3QHx16ScnCsb
	jzBnx9dKATeD1/A6QDNPwqg7Xb//fIL6dYDnLTT1zDBtTOhsJUxQ4tB00TYNXAd5
X-Gm-Gg: AZFdTZfbr6vjYigwGNX2F5/gm6h4bXiWDu06a23j4AHRiU/nhQ/EtWiwYu9LxZTA3ua
	e3UzZiNo20074BYGcuDZyFTLxsZqWgEHBQQqU2SGv+zAPVlcAgfLH9pZaNXSWyk0nVZIItuX8/O
	0ZGVbMaAEuvMk8tTca1umbhjkIspLxWogvR11QGnWe4AeW+JorhvrYkXKPgne19IkT42JGf7svU
	47SeuHY72jXgMpf8j+yUMWTDDAYpBCF01IjwjzM4oA625wjX9sKAjvg+6ojLKXViamv5MgrOkEW
	w9kXnQabrM0wmOYYp3dS+aZcFrLvrKdGwmxwQzAjq3Nv0JG7lxE8CIT2y88Vxa4FDg8jEIe5YFa
	AZln0fQ5sqL6aReEsm+PiVePxs8t56CEBbp/VcROaa5yw6aLHMICKxurA4EkUMQawbZ7q6s+lHD
	oAMsFmWzZxkpT8zmRThck3N8E9ms2bsVV11xRejflaWMGAYGjAYV8oAUWq+5ure3ucbzIgUxstV
	ekH1YskS6Bmp475k3F5YffUlp+TVJ1fBuZWXoy4DVfsYKZrpHLK/qttFKeq8rvjjAGLcpwNP5zr
	XQw5DnP1FhAYVsBNhaJdkC8s5OC/BaVdTmlGZeCCo94nLfT/0Wqo
X-Received: by 2002:a05:7301:9f04:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38b1822f3a4mr18870879eec.9.1798262716199;
        Fri, 25 Dec 2026 21:25:16 -0800 (PST)
Received: from [127.0.0.1] ([52.148.3.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm21731660eec.20.2026.12.25.21.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:25:15 -0800 (PST)
Message-Id: <6642734f2030aa412127f1c7e97a3c4b63edf862.1798262712.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.v2.git.1798262712.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
	<pull.2396.v2.git.1798262712.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 05:25:11 +0000
Subject: [PATCH v2 2/3] cat-file: use Q_() for the remote-object-info limit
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

