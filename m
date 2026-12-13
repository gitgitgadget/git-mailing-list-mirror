Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190969;
	b=ZVAJTeJZwdQ6lC/Y4sCEChT3vaectCYEi+5u+SZEKOYUXK3+EDTA1G2d2BKW50mDORoR
	 efkFMY5LqB89tkHR94QRBEwte4+wAyns4M6iXMwcIaz2hWU1x0gPcf5oi8jfZwPji8TCM
	 IHKWPp3VI+MR3gMiqkCWy2FlXl1/XD2roGuWPd3P2S2fhzni26S2s9dBo0H4RobpWLjfn
	 UL4jLc6PzuRBLd33IYLCeMkTKQNOqtv1uYcc4UR61hsbpYYTS880EljMRQLttO/cjWIP5
	 bxjNUs8j6itajV+wjJDEzzg8AG+YtdxRhTXxx0cdMTqNyLLUfkXdWS+hZzfROhmDTAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qgFPJ+750NUxxZPhGlDfuq5s5V5Z5G7JQhejDZNeLTs=;
	b=uFdqkWmhXfFgPeo4KMr/X/BPs4xrfkn2HJgfeXh9QlamH2tItM4+d+8OizA8SFN1OYDz
	 /PHApqXO8cvpFA7jCwbVdzhuUecuZVOgTgRqJMbrlAPWDgD8NwnlFasnP8PzceoH5THxo
	 BRcIIe3+riGMDM69nLjrMzwbZxEPCKEM8It/KNIb4ufgOnN4WeQqE7iphiixobLdpqwwO
	 SYVaietecTONa35/UFvDi5/8ScvBK7sFtrp0RHJs286V3Fwjef2d85Ort1ZdTsD4qTXHj
	 z8okJ7NVcb+dKspwg4nOKtMZyQFZ2TjlgwH5yyaCPx+C+biO1hwmA12NJNCZAmP4gjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmZ5jB42;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDD3606A330
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 19:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDD3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmZ5jB42
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1263416b3a.3
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 11:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190969; x=1797795769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgFPJ+750NUxxZPhGlDfuq5s5V5Z5G7JQhejDZNeLTs=;
        b=qmZ5jB42qdXOCKme0J7A9WH13Ul1bQTNCqOFl4B3VRtyfy6wrZHNuL97HoemZ0bOSl
         sTaqCLSxmr4XswevQJN0PQAHXsJaPDXs5rx0r7IaN5D3nCzRhPQ8PIlfwmXqZX5rfghz
         8qTGAxqhIf4ZODpaeZSlpImyXBSdhlD1HXHNh6Fd6/haKeb8O03Uk/FuLlnUQZlcCQ8D
         2u8/A2J8yc/3RkMN94XBnMdqjPiwJadLgkV4IxbQAxrVEHi6nadZ5JJ2o5IKo7v0kXZF
         Mm7U96rmSPCXolTqjRQNSyds2QMA8IALl8LMgdjEjUvJjXnMQtBd4EV3igEm2AFtRV+t
         N8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190969; x=1797795769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgFPJ+750NUxxZPhGlDfuq5s5V5Z5G7JQhejDZNeLTs=;
        b=X5Yldjttb/yttr7cFHjC1q3tF7NpMH+b8ObnuvxQRR9suw8cI5GegIUpjMH2pc+I9Q
         4x0jjrcTnYrYbklNIp8qohvWAoqKrMMgrjdUwxjEvYlXtnz/3MM+TJxJuGfrSgQEMsmy
         jY1whM4BxftjbVRfc+knBQn94HQlpZICChxhKRWyDfKCsPV3Tc8/OTKoPSkPT2bQhoEA
         a7GDkMxK9N4AMDcDNhQuFLA/5MX/gOeyaP1nI8R3UCsTC1/CCtwV/M2UUn6akDompH3X
         CTOTChe7LCgbift+/BQFSyOhK2Ia8qUAakRhJ/VdkA1sT8c494d0LFYPO+RSThJznypu
         iItA==
X-Forwarded-Encrypted: i=1; AL+hErFIxRkPmHKa9oSW7eBqw/DnwQ/cU40oBxE3fT8nXDBvQHWLBM5WeSs6EsxbPpJEcq78ij8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa6HuhlmhcVCNGsNgJ22tkWprI8F0IwzXcrhBT3d0n5dUNssfx
	JuqguidFneCgUTjWSeFPkJs14o2Ka2dfafD3hr8Ceuizypm6lB+b2R4O
X-Gm-Gg: AZFdTZcX+vKUa3CM+jc3/rfX982Lyi3nQwSEGMB77fxHIUUZGs4g1VdBumMT+kys69s
	b+MlMDwNtdLm+5CY1/s7vMIR/llQuSwkKt1XVsYc3DXBFMtVrfwjeFj2RUhqU19zV9zDQ32lGJV
	X3vY5ZCLMmB0DeYndVaNeuNJWJwuiJGhZg0GpuHiGpj7quDpwuWxTdQvEK40UrN/Qw/Q/gQHPPA
	hKa6pda20kIKL2Hq86eQLyhPrqXEnvSa15vbC7uIRexN8PQUr001ZG+1UtyGWOO+f4ouz1FmWSy
	Q4oxMOEvxLOd5WQKSrFiVN0o3PNi7B6ByqLnwFNEKvdHzmiZ0Ma8xzUjppV5WqDUU0BZlE5fw9P
	CPYSudGVijhbHGnWW8ceNiOxc7NrqJTcTsI1SZsuXP3eEk0XUd6gEC7j1w4O0kuqE+l+e5lahGk
	uTCxL9NUKon0VOs5pJlwK/micJoApd5swS9rECR4ytB/N55BfgvNZUktueHOEI0iGH4711zVCN5
	DRQLDS6DEJItoTddg2aszPxs5nEg6KxxF5aPeU4Rt7G89FiyL7AoZ+Pz8Z0dten8eZHwoarq16n
	YHTyvlY0cyZhUZhHbjmw3E56wSqHGhi1qho79V7c22fk/pVFM1sU9+k2/bf12y2hDN2JpbzeMcw
	I5VXSEtPqtgCp9aS0X/oktA==
X-Received: by 2002:a05:6a00:984:b0:8e0:5b4b:309c with SMTP id d2e1a72fcca58-8e98440c841mr3366109b3a.44.1797190968545;
        Sun, 13 Dec 2026 11:42:48 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b29b9sm1715781b3a.16.2026.12.13.11.42.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 11:42:48 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: Patrick Steinhardt <ps@pks.im>,
	Phillip Wood <phillip.wood@dunelm.org.uk>
Cc: Toon Claes <toon@iotcl.com>,
	Junio C Hamano <gitster@pobox.com>,
	Nikita Bobko <nikita@nbobko.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] history: refuse to rewrite branches used by other worktrees
Date: Mon, 14 Dec 2026 01:12:42 +0530
Message-ID: <20261213194242.61457-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206205115.72822-1-aniketgupta3001@gmail.com>
References: <20261123103911.98860-1-aniketgupta3001@gmail.com> <20261127173252.7794-1-aniketgupta3001@gmail.com> <aw7I-t56lb5S1Z49@pks.im> <3d2e9653-87ce-48f4-a154-2b5a1a31a84c@gmail.com> <aw-5UoMbP0WOg25l@pks.im> <e526719d-7442-4641-bd1e-10529108efd0@gmail.com> <aw__FFq_lbwE9iTB@pks.im> <20261206205115.72822-1-aniketgupta3001@gmail.com>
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

Hi Patrick, Phillip

Just a gentle reminder on my doubts from last week. Can we keep the
early check in this patch, and take care of the other checks in later
patches?

If that seems fine can I send the v3 with other review points addressed?
