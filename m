Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796438104;
	b=NIhEKRmk8+/DJ30bBFGc5Lqzptje0BNcGBCDeygSa3Vg4iXIr71sdm84TkhLUJ518uK9
	 9OuTIpHEr6hWqFOf0ALGRBCXu4HpXXi4P//Jh/fTcRUKT0u/r0dC0tWhRzmO5FrsTYsQz
	 fu5OvalTPtMZFOSiIzKwJQxI1F71GqYMm/tAjs6oRzWadCOU8N0fj95FRzoMA8PrI1Npv
	 fNfc06NL3/a/zZEkw+4rkVjDn+MiuxOjKx43R3a13wF0Nnftiry77QfRWbdsOEwGtMwpb
	 zpqLDWceACJyum0L07dkvGPayvxCQJ85Y/kn0bZokvim0dYdycFLLF8g8iYQLZb7jKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IpKbi6EJApBednTKKv+Md3ALxruZllqAuRd1bBbRl1k=;
	b=G3QaWr+hKJvGpGTghtFYInpUK77+Aqcmp0xJouQUYRtLaHqEpVIeGna5aTzU0t24cV4o
	 oZIgCXEiPpHB6JUPIFMpB5yBwvri6m9ueZHSUpcKBgPRkPYqoSyxyQ9KnPESkB7+fpHm4
	 Lrnn8GBZjR/SmxpwJ7t4eVBa0qIp0Yjq0n9tKYix/nYqE4Z5QaJmobcMcwB3e41UvpoSm
	 TjOsAn9K+UITUpl9uL083XQrdZBoKNcC2rDOliCF+gCfmAXsw3rGwen+nyPxzzst9QZR5
	 0s+AdhCeBo3LBuu0HCgRoJ436AlzQ+zSNAMTyxI4krETrjBbD/kjbJl79MhEkC5fLEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yY21zq97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFC1606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 02:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yY21zq97
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6d68de53053so972992eaf.0
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 18:35:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796438103; cv=none;
        d=google.com; s=arc-20260327;
        b=TsQioXWwc/owHPwDJlfKu9c+/LaVUV0inGGyUSUsTrUpc13UNoXiER6jGwApZS9X74
         NlTl+gkH7XS9Pgltp317NQQ5yYYX6eI9cx7gIwf13PpDAE9xUgg7GCCPS+027GMEtSZC
         scKQKY/o8QUNxvYRbFhbvQcPEo2AvQJ2/DI/7TepJU4dhCfRg72t+jEnZD5HvP8ULl2/
         H+w1vz+FD+TzIivqIRE2zuAprzqzj6tBAVor3LccnPlZIJap6e7vQ6WVErwj2IxNMthH
         LyZq4bWZiFEQ2+ARvZWzubf4ICXb6oNpjhqY67/9gcrqWH5NM++yyVDOw3EsZfbYd77a
         AtIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IpKbi6EJApBednTKKv+Md3ALxruZllqAuRd1bBbRl1k=;
        fh=84mS82xQVtsIwHKwNSf30Gp+JqlBI5qF1YmZkC7WxVM=;
        b=hoS2vUKnP7yQ+CvIPH+zN2Ey3xypr8uznss5r8LJ+ped3yKeTSbrDj87uIevvB3CGU
         5Bl/xj39rTq+CCqw0bFtS7EQgjBmUOVig4Sn2VTF5T9fEHJjol304cixEEO4orjs/5Id
         lleMu3XYpHm5PY//z2dPQXdELPXgd/Xjcf19JIQ9T/if8Gbina9uv+kBK9GVCNBXded0
         CQNgJAv3aWPXtMAO8selhxmRdzVtHnUaBaMPATujnRPCA0ZLs4kjeOpVP6FnSDkDBmK5
         U3LnB2MtGqshKKPTftzbyQSytKGbj5sMkAHEjH5FTU3XlEskON0uz1V0AXvnCJqkachx
         xI4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438103; x=1797042903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IpKbi6EJApBednTKKv+Md3ALxruZllqAuRd1bBbRl1k=;
        b=yY21zq97uzFbN9jhm4Z9Lay6LHvQTr8D6CboTpSt0kIOQ7X3KVvz+imd5HlbT6uLbf
         kA7YQ+SvDoGR4qki+6uzbfPg4PYF4TmqoofwBBMeaYz2EQ1uSbRNl1iDFOv0tU4DM62a
         s5lAdYKKnDEw6b62NoJvA2GwWgdCkj1zbRXCA+X//WTItwdiDv3t+KfhIWe/1+SiV7O2
         Bc8a9b+3mJCLdyRa5/yWeXLx0uJ/rLuwCIhfAOZ7ZbSwJn4cWSzA5lpmoWIPSjcZKWhs
         GqP/cDC4BYMeOIJM5mebpnDROjFlFwG15mPtmdzHMU2hh4qLafUhBrJxeFaAQKha9FKf
         kttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438103; x=1797042903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IpKbi6EJApBednTKKv+Md3ALxruZllqAuRd1bBbRl1k=;
        b=aDXb/u1TW+hsqRZZyWMqevkY9KltkKHiLMacckQqqrqefU2oppptAKkBcSTU4TThwT
         0JKkUhSWYiyf8z01E68zl4tF5EJuoD7BOB1dd+bYJby6hPIlgtH6rs7+R/YAZpm3w9Pa
         pJDRmikrzjUKq1boKahze9jgNSVsL5ArdnhiWxO4VycmMMkBJsqo/CqaP4OK7LloXZX7
         ywEqI2ZhW4AQRZEhZIzR5w4nqpXI4HVfmO9Djv+04JFysaP8aGKz3qMV0tQUQMfsEjHS
         r6fIYa4mY4EjrL2KN8tNjrNDD9K7dwiL/UlpGWO2Uvc6577F8tXeALMcQI0ck0iHbiRw
         9zpg==
X-Gm-Message-State: APuU4Z+Pe85JQVYI4SQZzPsHx0t2ZCsWgq+J+H2SO5PA2Lur22Ehxpx+
	TBu+8qaLsAfKNIcsADXPjy9a1SPH4pNdNE7kvTLV9rWtJB7CelyMaM+QOYfL5OQEYTRlg5npiqI
	78WoKrqk0+Xvz5pRN2Mpx1dSmPXDmzLQ=
X-Gm-Gg: AZFdTZcv7opuIrSoppRyWcMGg4iv29cHcX4JP72VGjtX0g1omavlokzjF+brb0L56oL
	LxKy9VtG02+IsxXm2Ycpndaf94LVyTgKkxNnK0MmJloAtcq3uCG4Mpo2Z28+Dch0t6/BbIPkmTA
	vwP04hPoBhnqWcbDFJs/rXPWjRUc4I3hMZxRJ+wtTSID2zbieFj38b1X9bgnjLcoLJQeRDCPy8Z
	pRlvKiVS0zXTTpUqoqCrcu3X0cvkW4B1ZkLnFSeABwzgDoK3ESVVSfLJddIr+zJdsQFoHBMnXFP
	mdKITWbcJWIuZULpLQCCsEVqJXbYyi/jXCPyxlTYxxxmruQ6L+iO5LZ6ToLInYl0A90YRqcirtm
	TJTIXzf+v+25nZred6RtvNEEJ8SbUuPzV0iJfvx+5DC89EPZX5tEFB4kGUBdZ0+cSCOpDIocLAu
	LaRTvYIrqNp+G4oahS8JHqJIFu5dsmwcssZ9PTovZ86w9utpA+ekEPNL1f+4w=
X-Received: by 2002:a05:6820:1502:b0:708:c97f:5541 with SMTP id
 006d021491bc7-71bf208b293mr3601955eaf.37.1796438103287; Fri, 04 Dec 2026
 18:35:03 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2343.git.1796066735611.gitgitgadget@gmail.com> <pull.2343.v2.git.1796422378001.gitgitgadget@gmail.com>
In-Reply-To: <pull.2343.v2.git.1796422378001.gitgitgadget@gmail.com>
From: Elijah Newren <newren@gmail.com>
Date: Fri, 4 Dec 2026 18:34:52 -0800
X-Gm-Features: Aa3M54pOlkG2DyLyVvttpx3cEv4ese3h4aB7OMfUQ0JRwq3hMEaO6zgufsqUdWU
Message-ID: <CABPp-BGJzve3Ci7srGvJYfJ8Bb01VpvKMHocfhZVWoCXEPOrkA@mail.gmail.com>
Subject: Re: [PATCH v2] delta-islands: revisit trees with new delta marks
To: Derrick Stolee via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com, peff@peff.net, ttaylorr@openai.com, 
	Derrick Stolee <stolee@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:12=E2=80=AFPM Derrick Stolee via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Derrick Stolee <stolee@gmail.com>
>
> Delta islands group objects into "reachability categories" and help to
> choose delta bases using those categories. The idea is that if an object
> is in a certain set of categories, then its dela base should also be in

dela base -> delta base

>
>     Updates in V2
>     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>      * Fixed sign-off to match committer/author and .mailmap email.
>      * Updated motivation for delta islands to start of commit message.
>      * Mentioned change in progress indicators in commit message.
>      * Added doc comment to set_island_marks().

Thanks, reading over the range-diff, this version looks good to me
other than the small typo above.
