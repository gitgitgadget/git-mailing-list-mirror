Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851434;
	b=QDWCcmEbk/ujm4v5ouUGnTNB9mNKBYEP1TREhdpcXlg/ynlydzloz5yOQJwRgWQl5Ann
	 2SX09tNL6Lc1UfWDmyZ6ztmu7avjG9xM8pMGQFDsm04r5F6tKQYJ8b1tnNGD/wbSCtOpN
	 5ZvWo5ZyemRTOeCHRXWhdkk3TGq46EaZLIejgUHyGz3qXpU5MgQIh8V9q6Ym8VhncN6/j
	 aVKzXAlTg5VjKwn+O7O5JlwzQhWm5P/9P/OfZ4b7Hc2HkNDzXARpSRySxBXIYF01gDyoh
	 B+8MPz3iCdpE75/Rom5pDvgE6UjE28v788qqm1NpQiASS2PbZvlQqcegUEXhY+HYjeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rg4ABoGEUNyt+BJ5GWqf0SkJ5hG9bJtcATqigt6tdns=;
	b=x5L1hf9nWPn/X1Wv6mzlN+13PEEVSB5TKZdTVvULCutnD667OXTalLpRd/6dzjK/Xw35
	 jASNlk//8xkbveEeCroKFKSTMcts9qPE5dWSwzJQ4Kbgnqel+uq/2roHGapLONzpg/BZo
	 JhCL7w5SNYCJfXmkAX/dZiqX48pQSL6SA9uOKEe0slo1roI2bULmfUME7rhffwp49qdNz
	 n9adfL8PfVZvf/1kTarvVBsVJfO4s9BL3UhZYHK7ZRaaoRhlOsBKYPFXXXXO2LrUGEBKJ
	 PF1zIk7Ohtj6BW5GC7B96LNVYoIfNEJ6qWfXY/54iu+Z+z4ITmh2eozqshLbJX48Xtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT6iBLxR;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6496B606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 11:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6496B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT6iBLxR
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so670203666b.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797851433; x=1798456233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rg4ABoGEUNyt+BJ5GWqf0SkJ5hG9bJtcATqigt6tdns=;
        b=uT6iBLxRZjEYXxi8IM1tdQsZH++2byxCG8IZ3YrdnS49ircKXWmtwAPZV2Q8UUOLfr
         13pvWGkBOXDoMSucGnP9C9x8Ek/t7wnJU0Vw1zE1ZS2ghPuKoeDupx0jzGrt3ALV+gK+
         gqxImbr+3nCwwmON0w9oSke4/vrY6RlXPq+1OtvCwiHLkhM+5Hnof8UNkycPFHvKEAvF
         EH421A1of2Ni1fCrAc/kKwcz7ZVHKVAT1czJm34GRm3RK/syxAQO1V9bN39ZfGFzK/M7
         YhmLsr5+qKN2wbvd6Ep+BYr/CtFpUUr50o5b/jm8WB86kes/gCcywvqaF3/Q5Fafx+WX
         s1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851433; x=1798456233;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rg4ABoGEUNyt+BJ5GWqf0SkJ5hG9bJtcATqigt6tdns=;
        b=i3guztxLVGrGj6En38rf1jtp6/jKjpdYcuafDQkoRKDG1hUkzPCX7DsXr6xzAPn86G
         nhpojG0Q3ifjppEaFf1K1Le41x7KP8nOffF9XRjSe2pSu+HVogAXqwUer7Ig+px0fbjN
         YTMHXj0nLiWVR+0RVsBfIeFaVPB3DR3wh9uwBp/x5lxs5deOp7Q9a0kox4oaGOPqlQgY
         gifcz+qe8K8I0V3H/0S/fapYz0BEH+KbgrK360hV2VyU06Bho66ypOroaiCfBcH7YyLX
         xPTsiWmL9VKowQXY6J8sZEFf3jDbeESa07bhEI09R9gfzl4UET8u+t0xZboxJo11qVNk
         w0DA==
X-Forwarded-Encrypted: i=1; AL+hErG72We2QQYMuIOqUrsILeU0L8C161FV3zN4YmetC/7isoEqFFIIwxPlN9935lTWIbyRwDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYzAyLM806iwDfyMMHG7W+fUyQa2qYh9wp2HUok4icCi1drgNa
	u4913CF2oBlAvebn9hbUBZMKMfq0+kdR1FX/4vxErVpDtNWF9FNHsb7y
X-Gm-Gg: AZFdTZdSFHsFE35TWCJBBrIWhlZrH76/ib+xTXm07XBY/8sJfR/YPA8CqTHnWxkbkd3
	A72UwBg9zXydncEqLvhHXxBdjZ7S5SsWvGr5HeEXVHUYLhqiB3ghJzYKMlzhDbgJNlMrNR3eE99
	xLteUyPF+rUx47zhimljxTcPLWEwHEx2aGWtO/7g1z5BbWMj2dapB9oq7Tnl/6IuC3SIeCoWn5b
	j7vARYLz03TkEpAv8sP69X9l3OXlGengd/FGgM1t8P5JG5zqQsNJS2c4nNla4VIQUrzXcOgcvSZ
	a8YRjRYpMTVvm1i9VgrzN73KQXXyxEjsdBL6lRnhzALUbXkOBXYbbI9iA1YM4oYX7RL/jeC01wm
	k4XqWWm7W/4MkmWCyvQMDkDsXMoeDe6Yn3ii8hR8q5el3hhWS98wcs8e1y0JHT83jzFCLtvz5x6
	cS2NdOM/q6pgb3vdWIUPkT5UyNo8lzFH3Ka4amyMD84vDtkIiYl39FIngrK5kBVSZjEZT5DpCoL
	B3I1YfAOus3wt3tIHbfV3jy4/PelobeiM69YNGQwpZ4TqlkFwCkFz4nJrao4wtpDIJHspQ2wPGv
	H/NPJks0Gv0gHxTl1RGdS+/ho0Ssaw2lh+2aLR96z0L9e/HzCRLngj3Hv08szxw07yiVtu7lg4z
	utCJWCXh2LkgkfUGO0gsIAKc=
X-Received: by 2002:a17:907:3e20:b0:c59:9709:f357 with SMTP id a640c23a62f3a-c599c1fe8a7mr348268166b.3.1797851432514;
        Mon, 21 Dec 2026 03:10:32 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59d2ab1ae7sm32835966b.56.2026.12.21.03.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:10:32 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Phillip Wood <phillip.wood123@gmail.com>,
	"D. Ben Knoble" <ben.knoble@gmail.com>,
	Matt Hunter <m@lfurio.us>,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>
Subject: Re: [PATCH v17 0/7] fetch: avoid fetching every branch of a new remote in a shallow repo
Date: Mon, 21 Dec 2026 12:10:27 +0100
Message-ID: <20261221111028.53553-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.380.ge23ce146f2
In-Reply-To: <xmqqpkuvv7ik.fsf@gitster.g>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com> <pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com> <xmqqpkuvv7ik.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> While reading through the series, however, I noticed two gaps on remotes
> that use remote.<name>.fetchRefmap without remote.<name>.fetch: "git
> remote rename" does not update remote.<name>.fetchRefmap or rename its
> remote-tracking refs (3/7), and "git push --force-with-lease" fails to
> find the tracking ref (5/7).

Thanks for the review. Both are right and we can fix both, I answered
in more detail on 3/7 and 5/7.
