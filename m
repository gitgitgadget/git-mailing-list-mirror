Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798019562;
	b=m+/nuTctkc4/PmGLRNoCtMC50s+Dv0BaCxOWA/dy99PrU/xILrEIgR3vlzR2Ymip4acZ
	 ryV9oMe5QUrlHtrkTP8x+FODAK15BftDQhK7t3YBv/XJDHUSU55G5n4/QeLQF64o1svbJ
	 ei+4qbdLlCL+ma+QLFEB0aksqyNrVhxb/qXa4iarw4+YH3yj6w2nkT35WCfqj7DiSbA6u
	 fOTyOqF7f64JHa9kO6L6Zbh9yGh6yQ+7VJRKZzjnbOc0AG9nGfejb1LslCRKrueJhhHAh
	 V+//nRK0gkL0UtRFGnQSVu68uDUFJ+RKjMS/1bqLSXblEHUXttyjf365Gdf59IWCjfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VKTPsuf3HcUSJzUlHLd8J1sY6yKw7k3tH6mTky8/eqk=;
	b=iDHdB06q7wiscHwuFTE7GTk//rhFv+upeDbMWS2sOuUs+rg+uB8GcNpwD5OIRek0++E/
	 PW11xJ53at8w79T7LUCDma0ejeN9eFvi3s1WLWKUmurm9nQEccMuC5AXZ+HV4m3yxcju1
	 m3DOj+zQyiyoHqc6Bo0+92nruiBUV7U+CzMFyQ4pcTbTQtYVluOLs+KZrDzZOsH83QNbl
	 QTxuNPR8kHcy9VWR9qzpzko03j+7PTf2LT6Usl9y+8Zq1Av7MSRGHdC0R/8fJ/s7RvAb0
	 LSZN3/XXl2lt+VvxJxgNXNfEWzMzK28/W0WYTQ5biEAg5AZXBEt5BIa/Sq/XKJOo9iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4w3tWYx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7CF606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4w3tWYx
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2023638a12.2
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:52:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798019560; cv=none;
        d=google.com; s=arc-20260327;
        b=JXqbBiWrKtmyFKduSvyXQNKyRlQjdE4+lc0dCTgE0AboBuI8Jbun9Z5ckmJGobFFu4
         wdlDEJKFr5vhYqypN9ztynu6QXPjnxUJTb7Rlk4RE8cyrow1mKVFjDWnbR/mysxlPwn0
         FnfYbD92FiqUCNikXRRui7OhWVcwmT5AiWY0tQiHaP8QSYjinYOhdu5MVWC/G+44rH3R
         tMwYQeSH/W0NgidJMiRWWX/YPSEvUVjNcDAUtGAkLsWTictykGHJbvMVnXW0a49gCpLG
         Kc//qKJXSc0Hwc+woK7xN71cuJAj0xIOqG3nt4kHFRrlyiSIf+3rZqWprWIg7x/hcwbD
         JHUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VKTPsuf3HcUSJzUlHLd8J1sY6yKw7k3tH6mTky8/eqk=;
        fh=/Mn3fgdNnbR3S2m/Bqsmwn8VBMu/M2jd3otbT+EkN20=;
        b=YCGUjtTsKp7BX0oN0KuSFTujnUpwYPbzp6493gbG5CYGeM04gLMKSmSnuzclZ+DM36
         KQTTls+32hiJEq/gGDAxVlL0GtXB+fjEkaz3mFTHeW6txJ5IRbOuA2XN3Lo/hDZPi8xs
         SSs0GvyZr7cM7cPK8VVYc0qZRUOG4n7Bls0hOEI8G5HmTK/aMr2aCBNRObUvgrhp4cZe
         9n34deEuZluUUa23F5tqgwH05eDKyAwnHJoCD9VZq3ud1e70X/QeLHN0gn96x2Kb6csA
         H/W0473ZdnN8gGZhWF+W7RNgR9aFQk+4CfSvcFHNKWbJL0wBUoYlCYH8xTRdTgeVyzdl
         Nuwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019560; x=1798624360; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKTPsuf3HcUSJzUlHLd8J1sY6yKw7k3tH6mTky8/eqk=;
        b=V4w3tWYxVdx05VTf7oNIzhBHlh6thvZpA9Y8E+uN9qpWVearBkerqYkOl4FY/vwJUN
         hyPnuknoY+5BgIDNIoB69tXlwiKfwgfOXrI+hGs/6wJdwgfhEgH4VdwWK8dJQCum4qdW
         b6zgPf+JEhA4mhLCl1Vil2AqYj7rArxV/UhTsUnR1mLEJQ5ecIc6pGMRr3YTt41PbbaO
         RBs9YEF+u1KDC57mId64lTRPBvgbzpmHm+p2fZhzxwkBQADxsmuRCVTybKenZ8N5EZF+
         vnT3kh1TrL1k2w3WnATobj885bjOsMPRSy+vkhN6byXFNBolnyoLLJXXUBJ8BCohIDs0
         CYMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019560; x=1798624360;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VKTPsuf3HcUSJzUlHLd8J1sY6yKw7k3tH6mTky8/eqk=;
        b=I/u6qF3VryNlr2NENlacwO0v/32BtOe9JM4n38QzkKAIrMJ2l2ZTyowIpKfiyakrvT
         Y2yyEiN8A/RsWIS6a0ZFc6SbwyfdTZMQTLZQX66Aiwid/zrKMG1usqjygBc9JDic0kqB
         QvurRhJBeSI7WyvvE/PHBkqrPCmKhoYFkJ2G5lYo54i9yfQ/ErWRByHCNqLO/CbUEPTH
         31m1K9ok6aRhrYaEv0bBdm+p/Hs2z27EbpTbwKlGvH1a6AHZuU7/catoP6aL378W+JAZ
         CjedoqDpK3eGdoRyXw8aEJhAQqJQ9Ar/JPpIoB+pqChE25IAOqfMdrNxcouYvjwxRKMZ
         Lyvw==
X-Forwarded-Encrypted: i=1; AL+hErHyy2FIohJeuiXVf+EomfLq1RnotsTeiZo53d0eTpVux9k44MjCsvM5SYzJJREJP4yxvco=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2T8L/Uw+XZIOb4VXyfeoCBj2wty9Bzbf8h1C8SU4EPew6J3TO
	TR9nhoP50dBM7CMgQpUBAjn+GxhmCFJCgDkjFjAO2IgS2TUQr4X+4j81dBnzik04aKVJOZ1sfka
	P1eNJmEcMVvj39SydiP8zg+NgwAmsXmE=
X-Gm-Gg: AZFdTZdYFzctSq6iCJj0qMQ1BNQdvPYZRlmyaXJseWgAHD13lD7rb6o/aGZFEo+c7ix
	KPYa9fjvPelFaWYQJlYr8Wzb5GCudHzFxra0PVOAaRQz8ky77sf9w8ht/GWOEZ3t+9+6D0Wh+QK
	pIml+ZL7zGcfPG+fFAi0mrixMcglMqksawlrslLGiCk3uSc3lFDeke8p3G+UJ6XeJVJceW35hH/
	nLAXLDe4CY7CW+jjPpo5pWUqV5BlPU2dwIdvMdEahQPcNnA3+XGWbqxR9OXHn13tRjLJrFAt9BC
	8t3jkWlGBL8P1z28w4dK9XfyUEUuRmwle7UV74tl6kTnnW/Fe7MmEN7AdYrqknfLV3JGhUfdws3
	RwQ3K7fqJCrQWAZdzV1trBLVOsQwTWdHWE6P93UZQh02tqoHlX5ZLrB0dM9EmsRuXPZ35GbdO+z
	Mq5J8=
X-Received: by 2002:a17:907:b40c:b0:c50:4a70:b7f5 with SMTP id
 a640c23a62f3a-c59ea801c67mr368705166b.17.1798019560108; Wed, 23 Dec 2026
 01:52:40 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
 <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com> <xmqq33roh2wc.fsf@gitster.g>
In-Reply-To: <xmqq33roh2wc.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 23 Dec 2026 10:52:02 +0100
X-Gm-Features: Aa3M54q16EOo_VxQ5TlnjVABKYqXy98F7o8XQlKHx8lR27qq6iBQPCBXp8Qpn_I
Message-ID: <CAHwyqnVgLhVmDs+B5ddseq_g3mJ9CRs2pqM=iCWb=uYAvYqkWg@mail.gmail.com>
Subject: Re: [PATCH v18 0/7] fetch: avoid fetching every branch of a new
 remote in a shallow repo
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Phillip Wood <phillip.wood123@gmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Matt Hunter <m@lfurio.us>, Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Content-Type: text/plain; charset="UTF-8"

> > Changes in v18:
> >
> >  * git push --force-with-lease now finds the remote-tracking branch of a
> >    remote that stores it through fetchRefmap. It was rejected with "stale
> >    info".
> >  * git branch --delete-merged now keeps a branch that pushes to its own
> >    upstream on such a remote.
> >  * @{push} no longer resolves for a branch that a negative refspec in
> >    remote.<name>.fetch excludes, the same as @{upstream}.
> >  * git remote rename now moves the remote-tracking branches stored through
> >    fetchRefmap and updates fetchRefmap to the new name. It no longer warns
> >    about remote.<name>.fetch entries without a destination.
> >  * git remote show <name> now lists the branches stored through fetchRefmap
> >    as tracked, as git remote show -n <name> does.
>
> The issues from the v17 review look cleanly addressed.  Unless we hear
> otherwise soon, let's mark the topic as ready for 'next'.

Thanks for the help!


Harald
