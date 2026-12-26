Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798280991;
	b=tsYuPSCttTMRTy1kDqQjZ6cOoZy7E3m2/CQXSgjk7IaKlGOxdZVn4d40BOKNvs2KzLNw
	 NdEneg29f/Z/daSHtzHAJkiHcEJGlhX7kmFRiIxyFykuyyv0OVjrrwQVl+W1uqNKGrlbE
	 sBlA6YM1W5ABWct+Vx0uD9u8xwjX83VsN/VYrBQfGVgb6Gi3Y5Yaby0gF6q6QmxV5HBlZ
	 ny/U8+cxpOJpBEyoVxM4XfS7hCiryUl3CpCLzppvqAy1S8TJDES7aqqVtoBt1ZP2gL9Dk
	 Bl8NK87CwlgCZwkiORp8QUxiT5+XGwrt1cs9p1WzHciPmwGJhQk2zcMJfV5gqRVSyjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2+wDmBE/uqH9a19h2qHWjDzL3BzXGIhp8L7K/NFH9MA=;
	b=bzwqbTeEm8qKHTKqgy9qe4o/7NjcgOBMypHtGN/uX47HsM4IlKBoLsEgf0EpFvxK72LV
	 3OPTBAe/cCgPknzmqhkhiH2LPsS65nyF0hV4vEsNRB0KW1nRS5JnjPSfyxewko1d/KeHh
	 K71yqpNRxZ9wWMGEolc6iVABo+7mQUz3cvPumnRyqYewJ9lTI662ouzqLDumhJsD0qiju
	 RsqXSJ+s8i0+iaem+uPxlkBHs653edJl1dCiLrICJUrSoDEUeEVYZfvnc4x3A/yzvwwsQ
	 EPnU76j+3bmD6s8Bt0B4oenWtzPBJMeQjtpCmcQE4kF7J0dIYjiXEX8HboHQ2B3uMUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHh20DZ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0EE606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 10:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHh20DZ0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so9252553eec.0
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 02:29:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798280990; cv=none;
        d=google.com; s=arc-20260327;
        b=VsMGB9Gn6hT7wJ/XgqXEUeBICbNq2xDfTDNY7E9SDiGpfitAlGywL9L9+Q3NA09TeS
         ptctrsXXcDQ5JCvEkZI6kmaMD06A0wyJlqRWPXrX+3EEFbi0Y17z37LbiAK2XY4BpoKP
         prM03DymO+EieExt5hPl9HFiZnRVNU+xI81NwBdxTdt1UUGUWoxDWDJ8BKSYSpNoRsHt
         t5sW+YXUor4+40rgN6WqmwRW2glpDroQzA3jQiy4UcfYdu60uzkJ3zx+jPiEdA95f0U2
         akY7DJmxF15IeUjTwhqCB239nvRMTVHvEJMDpXJSkjfyjiXbV6JwYQbDAwLfDBk6HnBu
         3AFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2+wDmBE/uqH9a19h2qHWjDzL3BzXGIhp8L7K/NFH9MA=;
        fh=5xwrng6K88Nng0/rWlLcjEyk0IXGxVH6HP0UNpZbx6E=;
        b=R6xtJwYnJkvhsbb3UppmnMYu7fmPIKRAiOlL4ck+sEJYzX/fByUeetgZKIZcmWE0Pe
         agWGZkf3vPSJVcVnk3yjBU/p3t/41HmqAkLxb+DsjcRWYDW4XDTuwDCLQ6y1gGAowkUr
         vJs/7j9jDhBtdUK+8JPCi5A1+c7i6qoouqPqLVN4rv9ElVGhocteTJGhIMX7XDpz8nnz
         7Y7zu6Ie+Qg3YkDwsFQD7MsK5j8+EVzeIrl54OS3e2WZhaJ0AR+aXFgOUhNubcbgHRd2
         p/JQrtdj8YeCvNWRKq5t6d0zUozVj8VaiwkLNhE+fY4DPVvR6MeKUcWUHcmGIxp5knah
         +Tqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798280990; x=1798885790; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+wDmBE/uqH9a19h2qHWjDzL3BzXGIhp8L7K/NFH9MA=;
        b=lHh20DZ0z/xY6l+ZprNbd0G2HBPr6BKYv5YuRw6xqR4NLhTzg2F9U+3OQtWkhYrpXT
         p2JFs5P8YRArpoPFJM7znFVpHSSAO61NoHL11UQ0qg3TpSITLs8xW3tRC17frbIfmV/T
         +YMZDyBn/pgAz7BJd+sDwNwxxcTVWkWVtgMcRx1g5b1R/oOcUp9HUZe606HO65LkHd/N
         AQmxvJ2LNfz8KeDIgCDQd3eROQnLGCEBovhi9mJTr65RicvvLaF/otlEVJ7o+6WTpWBK
         Bfsoi3/0ApmmuCMzT7gWJA5hmMsBE7saXoVQlIKeZ2lh0O+OFHFn4IGVN2UxsMH6icm5
         k3xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798280990; x=1798885790;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2+wDmBE/uqH9a19h2qHWjDzL3BzXGIhp8L7K/NFH9MA=;
        b=klI0iwCAlNQewtcIVICPPfz5nWbWHSsOFSrugRMffE6HWMfuxtfoIpER81E6JydIds
         VvYlL9jxEDIqSbYS8fH1EKan58gebIT9GSQxa62J8ECjxapx/2smCT/gph0dgCrNQoCP
         HcPYgibYUUbY/lVHcyluIN88K4j37SKvDUKjI6jbkYAyhNemP7YBOlHATaB7vq/E4B9M
         RN4V7OlkVlYhXDykplU09WWhF/odgubH4ho4JOqB8TeKVb1JoHTUOo36riClbUpFwLZv
         E8MqBuOzBeXnkR4w+fKUjX4fpqK4lFJaPkA+moE1w2Pqsf/MAv2ji4OFqxK2rQhdZdk2
         0zjA==
X-Forwarded-Encrypted: i=1; AL+hErF/Q/9F+tbMDWG86+6ifpP/tQmTqJcwmdvUKYZ4oX5l2sflxrugY+o5qwwaLkI3/jKr1+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFljGhc5rjdRl/OGEXM0XM7yDKESCj/HmngMRnCtbjZFD1CJMc9
	Dq0Q1XoE6DD94mvJSfH+B/UcVlyGdU9fXo/ixD3YG0LEzybnUlzzjilz33S2AnrNf1cyDbsbfUs
	xez3M2Ip0BKYSHJKq3cNqmGwGOp6EXx4=
X-Gm-Gg: AZFdTZcKsp0b9JbU5316tqO5e82QuzTBLRlHKQyHzMb6Y5El1SGHTTNsJ4SAaeP2raR
	Tzlcx0aBTJzzlsyDET7lOsmn3oHohPgw18O8E7S8Z4XfYCM0mHZ0hiX4bNaCrCM+81ROatX+2bz
	lkKfYJPzsx4fFTG/2zsEMiz6tQk9PNicgcXiLncn0tzH7YdFHGTkudUVkv+QSYlXPp2tGjiKmLv
	GVOhy/XscaA9WI/AqdZ85HiL4ELknhe2y0E/vm7EdYX5FwpIHtFQ0NHRTNtAmZgQPYS2Xo4bnY3
	TkKzb4srJCW4DuwIc/jZLMUejBGGb+sOg/gWQfEttg0ET6iINGfIw2svHtIFdHfpliTPzGead7a
	2FJSEMUC9apwbCfeVdm+1P5634rFwJ0tTDf9Jfh2se/TyTkNboaSN5o8LhoX2GRdkgZ/+8WnoV1
	HJjBp2hgrmf52Y2A9x9qNxmPBYQ5Y5Yr5dE2MYBVJJL3A1/mHbelZuOKvXYavq2NBKi7e5Xp6To
	DnStLXXxq5ftxsg0ZclBSXgMvVfvg/Z/jKxielhakuu7aMQv24IQFY=
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id
 5a478bee46e88-38b27895efamr18358841eec.6.1798280990190; Sat, 26 Dec 2026
 02:29:50 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2397.git.1798255681328.gitgitgadget@gmail.com> <E4BA6859-4617-4446-8FBA-06F8286FB0F2@gmail.com>
In-Reply-To: <E4BA6859-4617-4446-8FBA-06F8286FB0F2@gmail.com>
From: Sumit Kumar <sumitkanpur2005@gmail.com>
Date: Sat, 26 Dec 2026 15:59:38 +0530
X-Gm-Features: Aa3M54oufNTHN7Brrvv7oFBGHPzZ9S1MswpIGVIlUNVsk0XfFAoEsT1Lv6my8Bc
Message-ID: <CACTEQEmrW35=fUAunMymh8mjvr711Y3y8KRXvO93sPOC3E5GLQ@mail.gmail.com>
Subject: Re: [PATCH] rm: avoid rereading trees for every path
To: Ben Knoble <ben.knoble@gmail.com>
Cc: Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

Thanks for the review!

> It's not obvious to me : are you saying that at each file to remove, we
> check for local modifications by checking the entire tree ? That would be slow !

Not the entire tree, but close. For every file we start again from the
root tree and read each tree on the way down to it. So if you remove
1,000 files from one directory, that directory's tree is read 1,000
times. I'll word this better in v2.

> Does the proposed code check for changes long before the removal or
> immediately before ? I suppose either way leaves a possible TOCTOU bug,
> including the original code, but a narrow window is better
> than wider :)

Same as the original code: it checks all the files first and then
removes them. So the window was already there and this doesn't make it
wider. If anything it gets a little narrower, since the checks are
faster now :)

> I'm not sure I understand why the diff command would report
> a change : this is the first time in the log message a merge is
> mentioned ! If referencing the original report, providing enough detail
> to be self-contained is appreciated.

Good point, that part is confusing. "diff-index --cached" shows every
conflicted path as changed, but "git rm" mostly skips those before this
check, so it only matters for conflicted submodules. I'll drop it in v2
and explain the original report in the message itself.

Thanks,
Sumit
