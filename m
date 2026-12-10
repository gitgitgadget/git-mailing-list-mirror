Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894765;
	b=0PoID38KyGhirMVs46sWzEyL+C4EZtIXnXCWRLyaBcTFHXluKOXUYZvP+CoTHOMzcTwy
	 fUQSUNph5FeHoZi8VE0q3WMPgg2gu3VdZ1nvU+M9QuDuGlDmTRqIOF4DL1GGn1HmVq9to
	 ri4LrPzWwrBIBKX1LH98bo87NEueB9zsGeKtRHNrw6nUj+v6cvo6xG9Xmbwr8VKVDgBCE
	 fs9SsWA9wCbNdQ+fV1z43r2ormhqVONksI4tjZMKfp6rfw4X9BNbr7M6sqJNqwQ4Pre4Y
	 2rqhD9lM1TH4pKHJzWSbMgUoZpOsfV0DOHJ4CcKHsrr/gMK/R8GEz46VmwfpjypELpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kPF3gFRjsqv+rKXH6s9Ole6mTSAyqWljCDaGC/V1qrc=;
	b=rDlzts3sg2aEw7shLMaJyWJfVAvIwHEIBPZ1a2dBBbkqyW6U2IxB7RKYO3hufKrVxGiC
	 FLG7n3kZ2VbzDGLQvP70+iuap1a2/SnMgh+jwWGHGZDrK3kJe6qptQumNbttp4t6frtiu
	 gb2v0HWxgz7vklLa6w1ZBjV06pt1fKa8GU+4FkFV0wsIHYoYMG6qdVjZBMILJ+0v7t+ZI
	 jC6f7FrWHKZHd98Se4DDPMuzLfc+9ykbDKvvFIOnm8BRu/uhDzICkDjiAcDuIO8XcIO9O
	 /7dozPu4vNEW1BpHJ//cK/Gxv3K8fDebvXFwur2JxZw3spUfVSR+nr0/LXzkBqF3H0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJE6Cc+F;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCA2606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJE6Cc+F
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0458cc9easo5327765ad.3
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894765; x=1797499565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPF3gFRjsqv+rKXH6s9Ole6mTSAyqWljCDaGC/V1qrc=;
        b=WJE6Cc+FsdQAHoJkFqFkvI1HKdkRRzTL5EsLynNjj+RTCrLTJHNV3ozsBieEHxEP8N
         mbJOOOHnZt4wSDC6VN0VXmC0sS079mz+pH/9DnCei9K259PZg+bT/oiNFZHaQvSGSZPl
         Fp+0QazQz4aWutpfH0+afkXpktqk4IOPE7N1y/tDBNLmcQaxitY9w/MAmSMIz0/L4N+Y
         sQU2mYTFqhPXIM/YOg7ge1+N+RF6Gk718mYhBeA0t181RzSTy3pTWdsclNPIvyeHoJ8H
         8h3ADoxiIntxUWXvTrJIrJqn76lVkn57BOMldfaqJukBVMK5Ys2xosN1WYCs6Dn0CfIM
         DhNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894765; x=1797499565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPF3gFRjsqv+rKXH6s9Ole6mTSAyqWljCDaGC/V1qrc=;
        b=kzkNtGcus5dOwCUXZ43/gnAUAsrlerp9K7sNcsN37IWOzjqRtP/hLr0FdhfBJwtDGp
         Idq+oYxIk1enxi0RBndE4URxlTNlE5FqfvEQmh+w1cXWKZT1t64wYeX6qhJraTCWX0Q4
         5Gdq69115SpYMlRNAaRbUI82jPXyE5nN5EZcKfiz0e7wxIR0CRrgon5IcW+k0eYs0Xjm
         qf7nQfpMWIbKqtphqw5T//heqqbp8ZrQ0c1dX1gPJ8opztib1KU+qk6qSrtw9k2q+pKp
         s/I+niL+vUP+zT+C+8ZxKqesn81dowCjDiA+dWmOzBPgjqb+Q7+ngNTtu9pPdm+gFOge
         drPA==
X-Forwarded-Encrypted: i=1; AL+hErFGGmkZJ/7WmVzOWwkoEHAW49Icc7jKVqlYwyr0OFlmI4Wuyr50FiSlNUn4Tso0Ngxn+Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYFPA8HeUX53xixZs9hm1ezYQWdzEZldSaat5fYYue0te/rN+6
	B08GVDclNwgxUFAWWlRLzFUmaPMRi+iftqKj56fcVxNskFSrA96p3B7ZibL4tA==
X-Gm-Gg: AZFdTZcVEkKT72KDIHpPGuOVg9HEyTGgg7MOO8hW+kBqMEovRm9BgqJT3kXvRnZ9XDx
	JEqUKu9bxfdK3uzRrub1wqHPJLXpoHm5xerBfDFtxBUiiGhQYxaj1qMfi8N+Aq+x0QHCslpGFxt
	lwM66VNWWJpA+9Uo8g/cTKDNFdmunDWYZbxVB5+oYbFfA2DVmNKfztBip0pniXya3/L2GbK4Xc4
	w2sAW0GtcRy05wllw39PTRxd27AzHHYh3J0VTWie4sc5IyPrawAKjWPrJGLYfpt4SCho4uv7h7P
	sxAZQ7VofbbE3gBQn0zwfYjNWY9wh54nh4g9r38fqc3QooAqajENXub/S0eUHiYv4GUgol5yYWa
	5zEHEeryt3++4/zi88ly8trZsiyRhpaObTgbrZeaGBN1GFSssz5MRym8kJgpXx/ZOAXcXjDnIuQ
	NiZEdxevZk/Bbf1ibz5lo8c/nTd5KhgZjT8O2EpSPIs2APgqbGCKEUEYu1TQfZZjulhNxFhM/XS
	/bKcBKa699IWbEU1HH/EWd4OTUk6Ta8IM1EZ+mcTyUMd46QxiZGDrno3nxMGDl5TaRDKb+K3PHM
	AS2PcZ+qE58k2xwMKgKch6hYMdPlZ4Zi1XLTLqPRN/fj7ZJ5pdVAKr6C4ICqZvYcjlCro6pmmuM
	o
X-Received: by 2002:a17:903:3c4c:b0:2ef:de9a:e59 with SMTP id d9443c01a7336-2f42c43a5a2mr52754485ad.23.1796894764887;
        Thu, 10 Dec 2026 01:26:04 -0800 (PST)
Received: from ?IPV6:2406:7400:12b:a95c:dd96:ade:d6c:9cf? ([2406:7400:12b:a95c:dd96:ade:d6c:9cf])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm35900795ad.29.2026.12.10.01.26.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:26:04 -0800 (PST)
Message-ID: <8f2bb91e-2c6e-471b-bb93-5ac74d2b5cb0@gmail.com>
Date: Thu, 10 Dec 2026 14:56:00 +0530
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] Introduce pluggable commit graphs (pt.1)
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>
References: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
 <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 17:34, Patrick Steinhardt wrote:
> Changes in v4:
>    - Document `graph_read_expect ()` helper function.
>    - Link to v3: https://patch.msgid.link/20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im
> 
> Changes in v3:
>    - Add two commits that refactor and extend our test helpers that read
>      commit graphs. This allows us to more directly test that we really
>      only load the expected number of graphs when some of the layers of a
>      commit graph chain are corrupt.
>    - Some polishing for `commit_graph_validate_chain()`, which has now
>      been renamed to `commit_graph_finalize_chain()`.
>    - Only compute mergeable and chainable layers when writing a split
>      commit graph.
>    - The usual commit message polishing.
>    - Link to v2: https://patch.msgid.link/20261120-pks-odb-pluggable-commit-graphs-v2-0-31f2341a9932@pks.im
> 


 From reviewing v4, I could confirm that the v2 comments have been 
addressed. FWIW, I could also confirm that this version looks good to me.

-- 
Sivaraam

