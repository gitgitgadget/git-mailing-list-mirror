Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587236;
	b=XkByXrnycb1EwRwo/JINrNSUo8e7iZ6oWZC9+8CWDT3sfc98iigt6yJQTcct4GUkOE3B
	 cwtBXcdtYpPACp0wz7UHstq6M4kMMwphLzrSrBIMGl8f1YvUpwcKOoyo0nxnrEabx+18d
	 PmZ4au0cAwKqcSxAxGj6HupclZGAAGt2bDnp12UK4MwdBLLaZfie/0aYhf/vb0b5GyVPF
	 yQAcSDTUKz1J6GXKFVpOTRuK1WzkA2MgpUdfEkq46afI3raqZNT8xxWuMaAA+ec/VEzkd
	 ToAmLlPMSQPn96siM2j5kfuMKI3qV3YWb7HB39jYotNxdo6Ktme/2Chc8phlMrljiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EM1+WmTitr03KtbIT4AHEICoDT46PGXBonyUDIj0sU4=;
	b=iih9o/GZ/Ws9Z5AuN/7D3sKg1cvzzX4adCUe/xz2BRraaegdjRNtoWxIvgJi7Cuz1XgK
	 S9Gz5gyf9zNQYoyb24FH6z64Zq83lBRTtBBiUI2uW+vIyPgWV7z3mLQ7/gpj9vYvgxU+8
	 VHuYBnZUJ9fkthsAF8NfieaWhTcV8IRH0XoFG9R0lbOBG71ETT66+KwfZVwaATO18la32
	 uuNQWHsqBrGJoGNQ3JaK8JLE1UhdDrVULcL7XajL4k8587a/U/4QtDh76m6pNG1NajcXE
	 Rpge32JP9mU1Ns93aKuOGwPXMdDtyLaiRC8VkLxAEirFeLptGrFyfwcNcElVP/QZLhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9RCBoAV;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65353606A321
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65353606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9RCBoAV
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4469723c88.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796587235; x=1797192035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EM1+WmTitr03KtbIT4AHEICoDT46PGXBonyUDIj0sU4=;
        b=V9RCBoAV0VUyBoZdzCnUwyR9m21jEBiO15tl1DhTXH56Z+IjhGnZdMugirUpIL/6mj
         bYGGlcU2rgO/1UmNsyo0iv4saf21X2mx/C5gxXlhJhLBdJlEXgba1p/9Qz/4185SY51X
         P17IPpX0ATZeCMjtrUb9OB6PdfCrI1AuM4YP33IOby3bUlMialyiQJi+eJFGlpD2IP6V
         gjEF2xWmn8cw3nyGLl2fLPvIu8PbOFNfn4xtO4NuRiBJiPbeScOdS9LzuCmHm+6iqeXh
         ckAzL8mYOKy8CEWdpDAs1bMJvf5XuyCi/+/wisC4Cr803HFZ54OM9KUh0VNVkUe9mxjE
         V3jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587235; x=1797192035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EM1+WmTitr03KtbIT4AHEICoDT46PGXBonyUDIj0sU4=;
        b=KVQWEQBnx9fc3dd3mwNLiNou0IweynvGI5w9yxDN3hNXT7voW6xqMNOTFGvxNMaTi1
         Wc0P0fymrhzSmGrBEY9JGCZSGDOmFxJBPYPofXeT5EElf1moBsj+v7Bvtp1ADtg5BYqB
         f6isk4ewfTpAWuIOOf4edWAdocpSOkMBhWRsOmwLhC01UFIY0Xn0hAr/8k31/80ICXns
         27KoL+4T9CKToLQqn9EDNjxbBbOJ1OJXyJPiek2n60160EL8aiGBlW5a2GA4cLmnGzkd
         9tB9WTBa3tiF7YystnIj9HUW9lgPG3M+Pg2wPEF0Inl/67Kmqf7rg56NJ/TryO4OLAys
         DOrw==
X-Gm-Message-State: APuU4Z8AYI6DzBi8O9AMXebsIwDv/fD+bJG+0hRqiveFqCo8gYRVDhgh
	30juaW0C0Hyt6bNuW6bglFdI+AH4iWxKvS9c5mHn5nk1x8AJocp2Ix3kVU+/PA==
X-Gm-Gg: AZFdTZf8n9I4JDNTF3b9bSNRMqdpnQH2sx2igx4St5cvMKrUa2D7SGz0ipkSHnfPSA6
	06FIc0J1DusRZsBgE5Dc/Q/BJlPjPNnMJH42IU2iqf2jxtGiiw4NmZwuihltzn4vf8WKSBX4/wi
	wVxhHZfZIinNPTerOrK6BSc//9QNARtkbSJB8wH2/rdg7DMVNVR5j1Wi/QfFBAmpBgOzAlXdi6R
	jQo3IobGxN+4skqfTPU6PZd/UZLsnU6NP6ndsC19Ckjp21o8PfKGuI8HA+D2XOn7zXwNo7oLbbA
	NtbNuwXFbudril+SAWE+leS/RVMp5eVFGkL2K0fSLRsgtWTp/UBY8dkcOTXID0tgusfJLLM2CBE
	Li2tM+krNOPrjYKGYGl6/vID9H7+XgrZZpyD9u64DddjIDyzLT/njEiheGuUG2B5zn71LEKbZlK
	LzwgKerF0Of5oBZLdu/kJcC8n0T3BbkdSJJWIdAVt0I2M/GCcBHfQKWlT88rOe5uu7rKArUFpK/
	utzsDRVfgHz8w6ojnTFpRlvnEdIGOdNZV0CkrZW2/btp221J1mZMjt4mzeG9rPfmuWIHfjrnCxq
	jgPN7kUKb3pPaD2OnfbAo6BSwCn38y/aFANgLeWxrJcZYkMNNl5krfRSC8BjaLBtOhhyvHgjlV/
	Gwax+3h38bbOcBGvm2Yt9GQ==
X-Received: by 2002:a05:7022:b1d0:20b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b5d70c47aemr8181219c88.6.1796587234738;
        Sun, 06 Dec 2026 12:00:34 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm28158336c88.13.2026.12.06.12.00.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 12:00:34 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>
Subject: Re: [PATCH v6 3/3] bundle-uri: do not die on unresolvable relative URIs
Date: Mon,  7 Dec 2026 01:30:28 +0530
Message-ID: <20261206200028.98326-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <axE2I1w-604KzDV9@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com> <20261202204608.97770-1-aniketgupta3001@gmail.com> <20261202204608.97770-4-aniketgupta3001@gmail.com> <axE2I1w-604KzDV9@pks.im>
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

> So my suggestion would be to simply drop the comment.

Sorry for the noise. I will drop this.
