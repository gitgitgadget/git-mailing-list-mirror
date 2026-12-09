Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840699;
	b=brmr5MMYXlE0/YP9EvxSLajFEtL91OOrm60XP9bCxL9J53VnaCjH32h94CrHCvYKAavm
	 5WMkpePFoqSg5pEuvLu4YtglwG9gJmWowTWhUe0GogQCaxiuFFfj9z2r/QMjRe2BO6mzr
	 N8GKSXi39zwwPc61KuG0CRzYRrBE74dfF0Vzby3abH0IJjfo3+dJ6htqmorHWshcqdCJ+
	 z9/dkMMpZ+R0YtE9wEGrAUWAbtvV7kGwBBpbPZuEU3ADBpzVEM0/1EIWFEQrxcXJSZ5df
	 TyyTHE6vFliTZJyAO2ocBI5SmFRGKQq8AgdzF+u8tLJjbYKz86C2FF3l6hc8xU73CrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=36SOp/qm5VscrlJC5iLSqLS44qpXgIpLs4s/QUjgPhI=;
	b=Od5Znryhya8rW7CqUelch3XF3wiNm4nFaQfpNqnPJYBcMiEg906o+p497lr7WTh+WD0m
	 TW8uqpqw9fhneg1RdyAJ67kVBELNEVYmIoBtYMhAtAj88vLlCzEvwSbXj+FW2UaajL2Oz
	 3L4hwhX/mNA9DIkaMuk8uUYWXuGevoz+K9vdMDSkqX9p7QWrCgP4zsd+1rqhgJSM63AWg
	 4YXWyt2VyP3L/ojcXq9HIbC9kjlb7ZleM9BTcgX+b/L6/Dwa864s8+agvuVO0oQkCNP2A
	 K8RITpHrT6Qg3ciwT8m5Gzy0HMxGOuWcpTaAc41hAotqfek6XUMPE/Y70KFvMzuwopw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0n1Qe+G;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0DB606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0n1Qe+G
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso2587195c88.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840698; x=1797445498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36SOp/qm5VscrlJC5iLSqLS44qpXgIpLs4s/QUjgPhI=;
        b=O0n1Qe+GyGu4M3nCQGYaVQ+69jytdP/pag4EkIpZjAacMshT8fs3XUrsQdQ/TLxpPP
         nIH9bf2Il77qwGf/rohAOMxymWiHePqQeV1dIgXK8aV9nLzr3h7HCdX+HZlqMWBiZFhc
         m6OAVMWBqhBYqCNQj1qWKmgRxSZbw9h5D2qL3c6WqiIoY7ObeiZz8gGYICK/eMWev7gd
         YGO6c49insFL59Vc5W/mCoR8YThOKYFWFC7ypZixqTMLLtgvdEJX3GVCmbfU9AMyi/XI
         KZwL0m01E5admsruPIemXEWhaU/x5zPswJLrgkELxElJAEhfTOUMwQScBphQwdEP5G3x
         rXLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840698; x=1797445498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=36SOp/qm5VscrlJC5iLSqLS44qpXgIpLs4s/QUjgPhI=;
        b=BuHj9qUqBHqq0JPfDzii5JDmvDwqSSP+TRWtf4uXnmKkeOvabmz8Uo7I57lItsDoJE
         ASaEwuCt4bwRXKOo/uX/mAtIMdnZ/c8NdFxWpki05yQQ/UTBNDmB2J7vH4DjrfMgXyd/
         UZBfxt5tRY/JyzUZXjOf9nO4EM2zdj2r4IfYCFJlAiSrHApArX2p2FWseMLiJ+QDFkum
         ZRDlH9G3CGr0yEZ9GBCPIhHF7yN6NgHe2lUkS6/nQoQ/LaB8ENZfI6Auip/j//WQM7SC
         fqMM4LEAKr0Na00UXpJ2cSq9e0QMOLKQ4WhhrEcJbBzk3YPpBPwbAjrqvsTfwhk8HRbl
         HRzQ==
X-Gm-Message-State: APuU4Z9YxU9REA8iDNcvqIf0p8ac/QMbXa/3YI/eRKIsJBzlQ5nTUQOY
	t6oeYrqeF+83wp+3l+7/qES86nLIS+m9gRNV8XF5+jVHo4MecMGISds/WTBr/LdTk80=
X-Gm-Gg: AZFdTZc3VYBPtd+SVEXga2vDlMDyMx8/gws8n+M1Y7v9EcPkeIcG7O/Yocc1pOrRfG9
	Q51ram2xf0Da5lF6OyiOE4TiPou+CdwHrqAnGHRNFUxkj8kZSGw27ogpV8VGdC3p/g9S7vkAK/H
	tYARTiUmi6uKiCscm4iA7q9BMmhFE/Tmd/oAzQTwzWgREZN5LmM137nOyP4xkKqAgv+T7ATJGsY
	klhu4dbOYA+ET5BxEN9TAmXKo0LrS71vOe4PYhpBmHk6466zVeEKJEnMjQDrkq7IetdBTtrv6nM
	WIF9EKPnf9v3BJ7gYul3j2jJcgxVcnDQxqsVdLn+0kZE9Eom5kz0YicTylyrHk8DItUF1FEKUMu
	h1faWlIBDCNczjdLdnqt2NitFWi4ZmCb3ppeidPElZQcKWfh/4qrD9/tOjYeiV+57J5kkZdMQH7
	mcjkfVSlAwBHzwPZFkVCZZO9WFaCXknZgF9OWZBhjg89y8a9irfTCM+DozNqRa3ZfRqmW/MwC9j
	TsK++ihpJ81sL83RcyJ2VDxUr4IytNXSdqvGGyVKCyvnq1dRPreRuOvQ+z+QN8MZfeJpJzTmSqY
	a8VQhkYXoIE9oDlQEzFG8YMHZ6yn7+z8YlaeqDX3YtrK31JQ1HU27be+MeJPdI+G4AOmsVxKmwi
	CFHAQ/sgzyhpVEA==
X-Received: by 2002:a05:7022:b045:20b0:1b5:c3a5:3f1 with SMTP id a92af1059eb24-1b5fe8e0fbamr3270121c88.38.1796840696652;
        Wed, 09 Dec 2026 10:24:56 -0800 (PST)
Received: from localhost.localdomain ([73.162.184.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm9948336c88.11.2026.12.09.10.24.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 10:24:55 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: Re: [PATCH] reftable/writer: fsync table after writing its footer
Date: Wed,  9 Dec 2026 10:24:52 -0800
Message-Id: <20261209182452.51912-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <axZZP8SYw2bzX0tw@pks.im>
References: <axZZP8SYw2bzX0tw@pks.im>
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

On Mon, Dec 07, 2026 at 07:59:11AM +0100, Patrick Steinhardt wrote:
> Let me know whether you'd like to work on this. If not, I may send a
> patch myself.

Hi! As discussed, I worked on a patch series and posted it here:
https://lore.kernel.org/git/20261209182341.50308-1-amanganapathy@gmail.com/

Thanks for letting me take a stab at it!
