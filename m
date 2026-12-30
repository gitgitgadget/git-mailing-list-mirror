Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650545;
	b=YPaZq2dk7EARJysNhT6bWUITwbSj/0DVaxwvA2Ikx2oySIBsVNcjvYenftJPWQn+4DTP
	 lk28I8sG1qJyuvGvocOKg9H0dH/CRutTwmC7FmNUTwD7hRERZWy9HOa88OqIPeZIVmr1f
	 DoLBywcNyFL5Pn6niCTA54FOfFH+9L46xvKMWO8WpQRjf+lD3CmSZiHpU6VJGh0LcueJ6
	 sWCahyuzpKoj1BlP1IDrL5H++42mjU0W40tsV70Fb9x8jKHWbSaEmQSJ6WOKUXMlGYrMC
	 D4dFdFdWZXPl3Dmrtrm+Byy1MjP6mhpMc1KP0ATR3vM0V+YCxBovBveJcGwV6bZDvtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tJFg2H2drGmDUsHEy/aid5ydr2UZV8zSDNhyIb9g4GI=;
	b=N2TRzJrqnQpiM5XlsDrHOgXsDt4i1M2etSFIj3JblgPQ4pR/0p8dKPQxLpr2gof9jssW
	 VV1p2ZlIY3nHgmqAuyl/TQDcYz4UA1Ft0JOEb0V+GuF0IVhaFDYKbsfpSWnNh4no+CbOv
	 5dgNIeK7X0RBrkQLbnqDA9a8gAPVjfwCbgUHwn8ZoNUGUZHBu1ero8YKW24v5dABIukVe
	 XmWvadYE1ebMlnmjeEMIscOkG0JGJcSiwoPKiXMWPwCtWxAiV8BaIHBF60k5OcHgIJ/gH
	 g7l8WYgQo3hBgnxEsZHhBRMOqq0I31c1KektOuF88ykfkaaNkCU9RDhFekeZWEphTdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JN2TgUnR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2841D606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2841D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JN2TgUnR
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so8818455a12.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650543; cv=none;
        d=google.com; s=arc-20260327;
        b=efu+Evbhksfdt/rjDyz3UfTBQyUs8NS3Vjw+9aTdNfoT9zjAg0NL6M+Cuf1zoHBB97
         Ufl5hx/ctQRqAGrypfUsiWBMSrRTv6y3RSrVy1mFFEI3vxkDMmj2h2oclhsF8i1jmnKn
         shx2JvDuXmZKul26t3UaK3FrAVMhHYC2CJlgmcWG9rHDQzLPddURINQxAh4/36v2Ntis
         1mVb53ra7xcjIX7Flch9xdZRBLG7zxEDR8KlcoTIDaQ70Xtwf6sEkDyyLqzmDIwOGYgM
         Ec9THFhWVQXyvworauj+DNbN2pyXm/rSM8Ja4dv/W+esxaiE2KcADlVqFyrYWlqk11/x
         TAfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=tJFg2H2drGmDUsHEy/aid5ydr2UZV8zSDNhyIb9g4GI=;
        fh=eB5Q8qx2mQjRO5Aik23NdYbXSEZ9Gs8VkjFGYg5BeFo=;
        b=LptVeZczk16pFZc5nDrTrYyJvNsoqkp+q0ZNsokEv8ZBwQ92xEbe7EgiBB0kKxbviT
         NYqx6A4f9gpMQbO9ElqzQJIB04aPp5XgOIHgIT+EhvKiTXzqIFnsN/RcsC6Bd4jHFx8B
         MqNoYORwInB4BZSXIezsOT4BtImMG08qrfbqc2CvqmkGlkG+l2RApWig3yIn7a9kjgpw
         Po7Fyza5hh2kE3bQoO3K8Vx9Ey+2J77zVdDhPiG7W787j/gk+XoA93IRG6T19sVaXzbH
         icvMW6pPxV6z/dIq0nC9FtLWlUWlUQoQ2xcLtC9vnhWPbdr6sUfJMYc+Aa5yZeVsulao
         eTxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650543; x=1799255343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJFg2H2drGmDUsHEy/aid5ydr2UZV8zSDNhyIb9g4GI=;
        b=JN2TgUnRWnOtlxDM/uPm3lieI7lK4Z84qvoaQw2E/I6Jr5HVp0r7x6BhzgBPjo1kRH
         Ot6+uYVWvAsIpJnSCXCiGvoH5EX//xgGeSixS8vP2h24KCWTYhobfAingdRxbopTdFlm
         LuYcGKZs1QfnUXMOyaIaCuHlrLobygomezHlGNx3RhwLlJTXNt77Ef1xiRJD7f2kIw7+
         cNb8Fl/L3qRUhaiNyWBGB8lS1fEvobZslYRTjd9zOuYxnJa8RG4aKYIM/xTuDVE2l+RQ
         T4VHkyOOEiopZrFUMMolN7Lhk336TKwtTklTU3rWO7V6KYXNgAD4puRhwsmAwMUu2B4K
         aFUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650543; x=1799255343;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tJFg2H2drGmDUsHEy/aid5ydr2UZV8zSDNhyIb9g4GI=;
        b=oyokJjHq0yTGZ+uvhIDve+clzpkD27473Y3bNqrKhMOHYmZVuCPVHPheomHfcmdfX1
         X+tj4tvwaWMS+I+1+35kFlllEp0J13yoOOG5k/byS0E4L6f425B9+YzAXdyZ8GbgY+ca
         l5ANCE6KGbkE+qF7s3V3aNDkRByTCTZAO2nOA+hRBgAMdqCeq8P5DLbfyuzgfbOMxaBd
         S4cUFJ3NIYCkVIhjGQb4JyBTsVg+fG9PTxSavvigYKRgnHHG9Wu7pqxg6bDAVpKvcx+8
         7iQ9t3IS/dqMg72TovEfFJswkoluimafQHZ421j7KXHaHHzMbVgEOCgbSVd87itKo/kR
         IW2g==
X-Forwarded-Encrypted: i=1; AL+hErFw3/pQdDIuhPQEhPt2bgw19RROiW2W019gUWskutPkNKWD72s5TCrsrgaIm6MNbTwrnfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uElOZI78KtFOghJOnlKy1qGRJCDenMoYLLpnlu1+d+zfpJdtj4p
	evj+KdZQt1fjv1B70akXxhbMS8OvY9didWXxsX626WLiBNZylYltWZDnSgLMHGSxIAlXz2u3hy3
	y5HrpVGaTS7aRq6+Yq9ELxZeqq5aIZ3CioMprnNkAgg==
X-Gm-Gg: AZFdTZdPwJFzmwUFxhQvBv/8b19iyJdeDC4xio4MRo5xJI+wY4kIfMuHrbSfSDFAOrF
	6UIEs/AyDccN46NQYHdp+hAsGFddKQR8E8Vt6FzaLSu6ZxyM5yAylXYa4DwNnups25bPsV/dLS0
	13TO9rXMQceIer7AscuYl6lWDi1U98Gw9e6RSdM8/ubNaOQ6Le/UsMN0R58UGsMQeoIDl4pCccE
	IqcXj7/9R/7YZITDUqesagiYKSbs2dEHYeJCy3Pzn88nmJc5lnKMtVMTSclTh6vt3npkGhfrGtP
	InHG1DiWhy3HXS3aEkeu4alsfnqaAEvBQGFB0Mt4aDengL/t0mYap9XLA5FiCeA5G/Uiw9sSjqz
	eaG/3DnjiuNucvu83sn68MTGujOMEyx2Oof05qhpdeNh32OBCw3Mx9HOLH0lrVxFOFf/A75gghf
	CjC3XdJWzAEJRapRtoipIgmnxzqekfJ8/DFT9G4oFVRYS1/A==
X-Received: by 2002:a05:6402:510e:b0:6ba:eb4c:aa6f with SMTP id
 4fb4d7f45d1cf-6d2ff300388mr12918192a12.10.1798650543185; Wed, 30 Dec 2026
 09:09:03 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 12:09:02 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 12:08:47 -0500
In-Reply-To: <CALnO6CARipt-ktCJX8=zE+5nqEo4DtQm_FZG7u9FjY=-F4q0+w@mail.gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
 <AAA9778E-0D22-46C9-8F37-5E912909AB44@gmail.com> <CACP9AfdrrytU2M9dPjwNKBg=012ECAq+BUyDrxiFOdkFVvBx3A@mail.gmail.com>
 <CALnO6CARipt-ktCJX8=zE+5nqEo4DtQm_FZG7u9FjY=-F4q0+w@mail.gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Silvio Ney <sneycampos@gmail.com>
Date: Wed, 30 Dec 2026 12:09:02 -0500
X-Gm-Features: Aa3M54rfRFGCV-QuJ9-eLHetJrD-UksM9qHbAe2Ko7XcohzWh1v_gjePUDztMYA
Message-ID: <CACP9Afcx7zqZUVH+cPA++-VSFksRaLqV2+FM-HeSEu7nTbHt1Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] pathspec: index literal pathspecs for dir, tree-walk,
 ls-tree, and ls-files
To: "D. Ben Knoble" <ben.knoble@gmail.com>, Silvio Ney <sneycampos@gmail.com>
Cc: Silvio Ney via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ben,

On Wed, Dec 30, 2026 at 11:45:42AM -0500, D. Ben Knoble wrote:
> Anyway, the first item doesn't hold up for me:
>
>     diff =(git ls-files t/) =(git ls-files t//)
>
> (Zsh syntax; use <(git...) in Bash) exits successfully with no diff.
>
> So I'm still confused ;)

Right, plain `t//` goes through prefix_path_gently() and gets
normalized to `t/`.  The difference only happens with `:(top)` (or
`:(prefix:N)`), which bypasses prefix_path_gently() in
init_pathspec_item():

    git ls-files ':(top)t/'    # lists everything under t/
    git ls-files ':(top)t//'   # outputs nothing

> I didn't (and probably won't) take a close look at the code, but I'd
> definitely avoid re-inventing hashmap code in favor of reusing
> existing code unless we simply can't make this work otherwise.
>
> One other thing: I've just realized I have a hard time reading the
> performance table. Partly it's the line-wrapping, but I think partly
> it's that some of the annotations aren't really explained (what is
> "ls-files 10k miss" for example?). Some formatting + a legend might be
> helpful there ;)

Thanks for the feedback.  I'm reworking the series for v2 to reuse
Git's existing hashmap, memhash, and mem_pool (cutting nearly half of
the non-test code and dropping the custom table, bitmasks, and
atomics), document the real-world callers in the cover letter and
commit messages, and clean up the benchmark table with a legend.
