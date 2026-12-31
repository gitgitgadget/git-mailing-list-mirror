Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738825;
	b=yKbQ05mrlzMAXgrj4L6LiaoTqFpZE9PAXrkMiVhGNVoL6xk/E2KmtI346L6cHZ6EtCsB
	 FXPQtL0KBq2RnJDHMmj+hurUwPpFGsozIgdLJfta5xOHPXd++COUKuKTrvWOJTfzru9eU
	 giqUTaSzITi9bspiUSDB0x4j9eryQCgqw8vVOhMzyYE8fWtLPDgoy3EyHPU3lKW2bAuDp
	 7nHxgSqpNmWGb+Uznn5eZCvX7ARHDB2V3UwoL0kZ/173XYUBiwj/PSYAHKJkVVfAGJa6f
	 dhxW0BO1YxlSFnukUlExC6+qZCWDkW4SH5KCkmKg3/KEwhUmA27+D3onwCfxsaEzfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=o4mG3Yqf4zj/GH8QBXbVmYke/WBSz72YSEF+Jj9VoyA=;
	b=JIMqZ8ZXWtZnkpIU+/QO3Hf1gkkKNpbUuRg3Nhj020gO1DC857cCAF4m0wLtQ5zxvAZ5
	 9JVbkwcEEkdm/H15B7qsuAa6zA3yy9UlXkWsf+rFd3L+/ucehIZ8aIpNi/qpc6lGliy+4
	 JyPlkTSSiNVLAvYukzRwJyop3TCrm9NORwT11D/l6WFYBLJ9Sz6ROPy9RrbGKzcZIwRFe
	 g3MyxwtvoMHLgElpv2l5/KpGPLMLfnRj80nrasYtBk4mHwLjjuexFG+SXqaLJTMnbM/UM
	 h6kIWak0iAsvIiLqOcHi+CqhhBrn0WAt4n/eJYiNnbMQBJTtKCh/LmOkb+5L6livfZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APFCny48;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DEA606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 17:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05DEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APFCny48
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so53417055e9.1
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 09:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738823; x=1799343623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o4mG3Yqf4zj/GH8QBXbVmYke/WBSz72YSEF+Jj9VoyA=;
        b=APFCny48xY0pY7aksN4zHOr3LzFjFyScpaFYTfych8wtryI+dIFXdXnGvA5LebumYJ
         Pje1PnZQb/IR+dJk8Y2WNFfZLJba2N9L9Rdv5aXV1auzPTEL+KTI/qu8G2io95c6hD/2
         +q6YwK6KLbU5RWn2lrqxHmzGp9SEj4WwY1izjFu6Vo/snOyh95/0fPVsxyQ8alKIQ1ev
         yR5wUGdzb4pFoXlBDDrGxYT97MZSlfEXTg0jqnHKMFFuac1T1sL1Jnwlb0nCpUgEg0Ou
         lZbTfw/Tf5RaGMkbb+/tL/hxoYABQx8upN7Ky+WsTRAE0h4Im90OTPwOPGY4w+O7+kjZ
         7QJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738823; x=1799343623;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4mG3Yqf4zj/GH8QBXbVmYke/WBSz72YSEF+Jj9VoyA=;
        b=nsHli+VR4kjPfYBLOQWCOTcKIT7WkEFFM2ngbQ1JTlMYTbU8usy9z0803lmNGag8x3
         i4cnYMH+ThxiPrBvDmBkX9TDBhuWqx92LrjlX2Mn7CXBtu8eqBiefQGyIIvgk0vv8Rxt
         xk0f8XuIpgg2C3SYFp1kzID7H/0YOjpwvptd18dtsZK/pcIxMuTUq6pW425E3Fq2jwyq
         QIJ0INXXGJsxMu3Aib277xKQpy+Afs24GNT6r7JtLoe+uAPnEBzfatZVUYAIpnCxebot
         SG/6507lFfWZlfExq/laQSA6mVFLNIZBswsfiekjCp+i3trMD+8BcUSeq1ZJr28ekHFL
         r1TQ==
X-Gm-Message-State: AB4q+uH7OqixD4kyVlhzPtdlLxU0kOIjB53e1hSNG9msXEemU9Omayfg
	/xsLVD+40hzOtC3yEDlsQd6BFFgtLrQiv6AhlE433HWMIPw2hysiU1I6
X-Gm-Gg: AZFdTZeU2bOqMLt94c3ngvZsfiBWYvTjp8lQYficyK/6OXLfsWwxJgLC2u5bFRayx4y
	D5vZMqdQFJ1bAWc/mFmd5W3eKmtlnqqHkL7irQbK6lMrYaF0fNb4lSGegXXSaFI/vPv4eiZqza7
	MMFgf/6s0+KfluP03/n9p8VwdcMB02WGMZrfL40OQDchRFNqZ7ZhEeqlBsBpWveKYqtDJkM7gdF
	FP2lJsOLP+065k3KAGNICm9ulvCSzBmbs5sOwgGuudPZwXXaihD2ELDqgWufKS32UpTkPMVmMDI
	TyjrYLQKv8iv8SxTnasQc18k8sE8tjmfOZ30dZ0FNiuKU8rfy+ZS1LzFo0eXz90F2pvJe8HdlHD
	RhU33vSvrYLUylT6G8seyn35ABX3iYIRlFiEUdSa+Hf5VE1nFPmmlHAofpQm8dqaHwyTNLT8XRW
	7OQ6V/zwHJsioAKD5EzF01txiUdoBQqn+wsXNaaA5kTz8t8C/pf/ZXkV+fVidYB8Oc4a/kTcTex
	UUID5KVOMMjOh5Rs53US+nJpLDXae5WzXa1mu4EyBO5V/wnQLrAR9tQJPMhMIK8p9qyReZ6gJyC
	erYCCCBg9So6B8KDnYZSoubCh3pL0SkwGrbaHETRfHM1wB7OtW/SI2sQ6X0uuIkgwt9iLRPrX5K
	jr5qwWBh0F7XHBa17wHHlJqJxH1tQ/uDLKaJ1DZVOgPs=
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr440859055e9.35.1798738823167;
        Thu, 31 Dec 2026 09:40:23 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm1031269865e9.13.2026.12.31.09.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:40:21 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Tyler Cipriani <tyler@tylercipriani.com>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"D. Ben Knoble" <ben.knoble@gmail.com>
Subject: Re: [PATCH v7 1/3] push: check pushed ref for --force-if-includes
Date: Thu, 31 Dec 2026 17:40:02 +0000
Message-ID: <20261231174003.1423122-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <20261018203255.2343005-2-tyler@tylercipriani.com>
References: <20261018203255.2343005-1-tyler@tylercipriani.com> <20261018203255.2343005-2-tyler@tylercipriani.com>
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

Hi Tyler,

Thanks for working on this. I ran into the bug when pushing with
push.default=upstream from a local branch whose upstream has a different
name, and this series fixes it. t5533 passes for me at each of the three
commits, and its new tests fail without the series. The other push tests
I ran pass as well.

> Allow deletions, e.g.:
>
>     git push --force-if-includes --force-with-lease origin :main
>
> A deletion has no source ref, so no branch reflog can be checked.
> Existing tests already enforce that deletions should work with
> force-if-includes.

I noticed this came up in the v3 review, but allowing all deletions
isn't the existing behaviour. The "should allow deletes" test in t5533
does a "pull --rebase" first, so it only covers a branch whose remote
tip has been integrated. Otherwise, the deletion is currently rejected
with "remote ref updated since checkout", whereas with this patch it
goes through, losing any commits that were fetched but never looked at.

Could deletions keep checking the local branch of the same name? 3/3
would then need to handle them explicitly, because deletions skip the
fast-forward rules, so the failed check would be ignored.

> +	name = refs_resolve_ref_unsafe(get_main_ref_store(the_repository),
> +				       remote->peer_ref->name,
> +				       RESOLVE_REF_READING, NULL, NULL);

This causes a minor regression: with topic as the previously checked out
branch, force-pushing "@{-1}:topic" works without this series, but is
now rejected, because "@{-1}" isn't expanded to the branch name here.
Using repo_dwim_ref() instead could fix that.

> [...] But if ref
> does not resolve to a branch (e.g., a detached HEAD, a tag, an oid),
> then we reject the push.

Rejecting these makes sense to me, given that there's no right reflog to
check and that fast-forwards still work following 3/3.

Would it make sense to move 3/3 to the front though? As it stands, 1/3
rejects fast-forwards from tags and detached HEADs that currently work,
until 3/3 allows them again. I tried that order, and the push tests I
ran still pass at each commit.

Nit: The paragraph on non-branch sources in the commit message is a bit
repetitive and could be shortened.

Regards,
Andy
