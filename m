Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855592;
	b=BXKKQQJK2QEzhB5BrW8ePKE1EAeLhzGha7FaVlTDrxGCp2ar+fwfl1jl4RlJU/dfs+ti
	 ShDNfWo79aX5zZFE6KQlehTZrDLw8Lb/RTjRVRS2lAU5NQU9w+bn107KfAmw+n3SZGHFV
	 UxQQ5J/DnnuxQOtbHunbqpXk2WoHRfG/KX6hAiaaJ5D7s47nTeFOUG5SfWxJ6r+9s0SYu
	 1mpIWLHUsGIkF6hBfFoi2XMED92XYtKCsWhXBWlL9A4IK6y1lPmQheJARmCmExOVKMMTz
	 OGoMkOdc2EADCs2jvQGfSA2Xi2zuq6X00cfUJyU15RXyzGD27rQD0H7006WJurQ9qEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DpkD3pkanLWHaB7tfR98o/vwvwVcmRr1LaEnJxHs+wY=;
	b=zfYSpKAyNJEOI6b1ym6sp7Iwsmy2+/jui5eQjwEOJv3nTKCkGvMZxNDC8+mLnlaxdtm5
	 M+WuTHDGfBqAwSjwAhMe7tw7JlpyRnuviuF3O0+SIDzUd/1zgkQZVqVj35FCwIxD4bdCw
	 +AjZIIwzKgToXgwfV5xjx/XzB00Mx0Pg0HHbrtNDx1fu+Cm5tSFBcpb+7ALmgryFmYXjK
	 egIdT/h12jzaMhcMTKfEqxMoe6k7ijKr3//kcJ2us37s3ge1f4MvU7+psz2TmxM9ufigm
	 xmKGpxpvD0zF8Iees7uSItPCXhcxMNbVCS625Npvr1qZNLy15wDHf8g3++oDS44QhHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HJqEJ/hU";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA48606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJqEJ/hU
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55abbe80d3so657037666b.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855590; x=1798460390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DpkD3pkanLWHaB7tfR98o/vwvwVcmRr1LaEnJxHs+wY=;
        b=HJqEJ/hUHXMLUmy7LkTGrOuA3X+YuFUva0nTigwigiiMhFoAWGGINcHaBwhVmP51Pm
         R8Tn3muEG+7EXd0c3jsCre4IQjhGPTowhrRB4Q7Gxx2WXIhNS17FivA1JcrQpOzAuB3R
         8YqrB09PQKL+vV63pxxL+EvVtdvIWuH5dVvDQIW/kbF4UkKdQnt9NCcStsj9gJpeBsLZ
         lGwId8hTnqV/9IEOoMCJ7KrzY5GrZIb+AGdD8PYDKbxybRQfvRmPudPBHwVMngeqxbNZ
         Is9Jer7rG7xHYVz0axhF/wVEgYVK0SEuCAR405Cq0mIMB9EMj4pQPia0GzZs/a95f7dC
         qgyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855590; x=1798460390;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpkD3pkanLWHaB7tfR98o/vwvwVcmRr1LaEnJxHs+wY=;
        b=ii1IgOO8XFSJg01MNIY9FlWgkWfqDrA+xjJmxs3e8OjvSaasGQOBJsMwFdab+BLwn4
         RFY3ylf17jP3XSWzEH65yjZjwHhrnCDzuRfZct7bwcHHsJaakGkW9PxiemfJZyrQegxj
         tp2q2IPsTAa6+7z08eS/lgeuxZwulm8BlDLVlM47WCoztRSTdjTKtZbrG4Ht7PHY/ZHW
         ZKRZIZSpobQafP5PZSv3Sq4TWcFt5C22KNbUcC67OlwU8ciKBtFwryV/EpmwFJfR9bh7
         jXXWePRjoxOQbybzfnh9B1Q6z6p1JOrTAlxjufO0vJXjy95T8J3b56QrwrN1HmCwZsvw
         l9+g==
X-Forwarded-Encrypted: i=1; AL+hErEO9TlMRb/IBgEUw9zCvKui80armljslzrQRnhhFXiqW9Du/UDTqNkrQvUBilciTZnXWLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg8fa0yiDgqmnnGLLaJ/rYgrJyLI2qLM4lFFj9b1fXgLia+e8n
	R1G6eYipJQQTzYIxMliF3LMXDathaYhOPJ60VWHDAyVWSd0xHRdbcm1iqbTafw==
X-Gm-Gg: AZFdTZcOHajIn3PUWPPhPgndVUSftLFpoQHB2JhzohglNo6CJ67CrA3Ue6MVzuDnhAX
	3BTiXnuKpKt4An7meO+8w/bG1p8Tg1XLGC6IlMU+j35s18RtgqcJvUShv0+ber1UPpdhW/88sfB
	I9+XSD2RlSmna3ExZTbInnR4BiF16QM/qiFK0QN4WO3eitDcWDCmy+8ajwnIPMXOHqfAmjAHaDS
	JQM1B/EaTaN+APBc67L5xdXw/q6ckyUvpoFU+DZy+z/Ok/8afEX0aLhQ2TO7EmWkZa+xKbUl2b6
	vEu7+FrFaz9ME6Pv1AeuQF3T7f02upLiIm/fims+7ybnYFK6Vigycfoz1AJEJO2h9f076mLC42A
	JTnuotWCBD54BT3nVMTnz5NO8C1Uh0gbziqnF81NAlIcB28rdoqAM5t0nDXkmMDCzwvWNiarVol
	iVHreTLnqMs4tTbJBM7PpJ55YAaikgAe40q79ESFP7dM3PmP2PI3K2qno9w3sKop0JHK790XkSH
	iNE9DfJ9wsFE2KMmnR+O4QRhLfAhQGnx8pFUbCK6vWRQ0+N53UfkwsqsT56uyzxIaqThYgsxsg3
	1PI1bfWzwgzEjgBimJfim6XgNuqTHmj7oSmwM7rZEcbIk7HAxxA4bdjblSyT9XqAbDIv+g5g6R2
	gSUe3eCV8O/kv3RT4a7iO6d9/Shmt
X-Received: by 2002:a17:907:60d1:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c599c6d92fbmr387319066b.30.1797855590034;
        Mon, 21 Dec 2026 04:19:50 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm167722566b.63.2026.12.21.04.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:19:49 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 6/6] push: suggest a force push after a clean rebase
Date: Mon, 21 Dec 2026 13:19:47 +0100
Message-ID: <20261221121947.24316-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqqzfbs8to.fsf@gitster.g>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <78571ebf5fb578852f8bae35fbf7cb3eb3a0bd46.1791270504.git.gitgitgadget@gmail.com> <xmqqqzfbs8to.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, checking only the local tracking ref without verifying it
> against the server's rejected tip introduces a stale-ref hazard.
> [...]
> Consider what happens when local 'refs/remotes/origin/topic' is stale at
> commit W1 while the remote 'topic' branch moved to another commit C1
> that is already in the local object database (for instance, fetched via
> another ref or tag).  Because odb_has_object() sees C1 locally,
> set_ref_status_for_push() reports REF_STATUS_REJECT_NONFASTFORWARD
> rather than REF_STATUS_REJECT_FETCH_FIRST.

Agreed. We can do the clean rebase check only when the remote-tracking
ref is at the tip the server reported, so the comparison is against
what the server has. In your example the hint then says
"git pull origin topic".


Harald
