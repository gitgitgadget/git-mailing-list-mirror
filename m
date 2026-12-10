Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918738;
	b=hMkmuVGduLeOEoTP+yI5kfZpHlTv57lwrteFJSkEGva+cERBuxg7dSBcGwa5+Z+sYIwz
	 a3PVl9jQ34UaVT38sXJ8RyZ79XaUX9z00uplJpzKhyoDKPlKIEq9MySDMnwlhp0lMFP/V
	 Sam9/Rim+qGa6424kb4p11/cGtDPlQ+AZjY0bNdmW4DD87HXVje4XSUxHjlC18YAkgmqf
	 pTXxYPcF2NgsSEn4eMycqOYs7vqKYay6euQ58QOV9QyenWiGBvjEJIR+GAD06h5UNcIyt
	 XltC9ld7He/89KAyboOOfPcaCg9eJQP2nA6WJTy2fqErOPOlB0yBzVjSPGYEms9NOsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=uqzIwdOxEy7YVJfaS0yHD66gu4BfzaJZW+ntJ39mYQ4=;
	b=05oQ6be9ir4Ki3b5PIefPmJwonL0Sn6A+91JaLiCePQkOcBtf/BTakVgxq5pC2jUvidp
	 HCN1KgOAc4xSL2N8IzktskhvZr5sV5+qgIRmWmOXFUhbI0bq2rTylZVKc8bgRSrI/IU3E
	 XLZtJkE98nAgOZm3I/qiDSSpJSF6jRmelk5H/E1+w9wHUZXIvt/cx4cAasKx8w0BkCVKf
	 d0SE/IvuLzppQv+YF/pYHWnmuILEkVoB4wv+kIxWKu5uzBklWkCoz1Qyj90D51F2zEdUU
	 0BgmfqNS/Gc7X9N6nflQOCZEf6D+q3d+s6mI7N77rREI7ghdF2MPnBXQ7mHLcNPQ3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S5LAH/r+";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8A0606A327
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5LAH/r+
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71bec1453ddso2112170eaf.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 08:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918737; x=1797523537; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uqzIwdOxEy7YVJfaS0yHD66gu4BfzaJZW+ntJ39mYQ4=;
        b=S5LAH/r++eRAcJmpwqtFZYvs+RBS+dkFqDmjb2SVbSuEEnJVeGof02Fj8kkZAt5kHo
         t/HmdXAISA8wlSOLRGannyr2ESPNCJfe5/9XGiQpCajuTv6u90JzGousQvNzEZjchcex
         fYkS9nxJheZeg8tyEx+C8DpyqPFEVnCk1Sp1fNX48VZLScn8fcZ+Sq9MDxY5s41hfmoA
         yY4mwurKnQof/STCyQdPvE9QsmPyg1E78YBiwBkeWTMvdpmz3VMaglpbDyyWAOwIya5K
         Bxgp6coTeV30jj2sEPZYHDu00DyxBUI1IgOFt/D7xQOtQfKK6IqrkEgzEEz4ptP3KoAB
         0gHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918737; x=1797523537;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uqzIwdOxEy7YVJfaS0yHD66gu4BfzaJZW+ntJ39mYQ4=;
        b=EekelUniGYt111ScxPtHbUnzklQyOlfvugXAnqNRhWOIHLfZvgDYUTJ7QcUcirFypS
         eWgjEHcx9omRubeFKQwm/r8Nn24bRZC3w7YO+gRmq9kc2GpNrYr8BkALScdQMjqCEdyD
         vhyTURHvhSicelBezVbb5oARjRqT519gL8l+VDcObrj4oaO6zE5o9fmHoom0qRBTPKCK
         7rp22d+85K9L0Gxc2pUlzc0eKsPnjLLn2hXoxyNR8XNYABOcIwgeG6icJ2cUaKI5ch1M
         msqgFB2lc94U6jTdvsQogta9mMgVQwizIoDqaGOSEHhmbDrucbBYEobslRRPwDfnTvx+
         0hGQ==
X-Gm-Message-State: APuU4Z9NW76w3hN65IgHc7zpqL0h8S0mBD86RQwfS45zt8i0BkPF1YE5
	J32SIU82vip9IPmvdLEpD9FTFWi48Q5axdsdJe+qi4FL+QPWsnXkxQne7iG76A==
X-Gm-Gg: AZFdTZfMwJNWRzewccMxbjLhgC8zXBOc8FMHHwZLlZD0nPvzWYL5NVs4vjBx7n+G/Yz
	0JHF++hOfrfLUhpMo30RMu0pvctQyuyEHAGa9JoT4H8G3KGS95TbwfUbNWKXJaEXC3b0gP8IwGo
	jTPrEU1Fs4US9WX7mL0y0SVw8n4CdjbNvOWixN/vbSlD6Ybgq+iMrBIY/xm4efl+xS1lwTULmlz
	OnfQRzyN/BExlk7LEe4JjztoCC0JmsbnKG0vULAyRHDn+/uAubRe12DmrekANTiFhCk13jYFBNP
	6yRlDATHnzB156qVBKrSLmf1uW+/EYHgtZ39B6frgRQ5786aIUSshJuHBbaZgf5R2X1h08P0Vgi
	uSH4De2NoHg7kOaE+hQ7ALxhVDHrtBNS2C32KyMz+sCUe791Fg9GZWId1KdCyrsTy7sHvtXrJ54
	6wxPApPChHznNvjb7nnuhMQMEGn56cuaTj0GRDHPN6mw7ZQl54r6P+RPc2Tks/cGtUeTwIJ7n7D
	b1+RZEJNuoXcQYqMdLDA2mwG6b410gRSBKSGIug6rqF8PwK2iEESlAfAgpoEjNJ3BbS4Xp97yTG
	I/pJcPsZ+kL1pYK18HXwNTXYXxtmQek7
X-Received: by 2002:a05:6820:2219:b0:71b:8345:c243 with SMTP id 006d021491bc7-71c2998dc98mr5305573eaf.41.1796918736750;
        Thu, 10 Dec 2026 08:05:36 -0800 (PST)
Received: from [127.0.0.1] ([64.236.201.54])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4acdd544sm4072eaf.0.2026.12.10.08.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:05:36 -0800 (PST)
Message-Id: <7e8240ba4a0149b570533854e685ab96b80adacf.1796918733.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 16:05:32 +0000
Subject: [PATCH v4 2/3] tree-diff: keep saved base length as size_t in
 emit_path()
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
Cc: Kristofer Karlsson <krka@spotify.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

emit_path() saves the base path's length before appending an entry's
name and restores it via strbuf_setlen(). With entry paths longer than
INT_MAX now preserved, a directory name of 2^31 bytes or more can
make the saved int length wrap negative and sign-extend to a huge
size_t, aborting with "BUG: strbuf_setlen() beyond buffer" instead of
failing cleanly. Store the saved length as size_t, matching the
strbuf's length type.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
Reviewed-by: Elia Pinto <gitter.spiros@gmail.com>
---
 tree-diff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tree-diff.c b/tree-diff.c
index 38ac465666..2ffd1d1275 100644
--- a/tree-diff.c
+++ b/tree-diff.c
@@ -209,7 +209,7 @@ static void emit_path(struct combine_diff_path ***tail,
 	const char *path;
 	const struct object_id *oid;
 	size_t pathlen;
-	int old_baselen = base->len;
+	size_t old_baselen = base->len;
 	int i, isdir, recurse = 0, emitthis = 1;
 
 	/* at least something has to be valid */
-- 
gitgitgadget

