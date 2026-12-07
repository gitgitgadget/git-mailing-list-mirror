Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661005;
	b=RYtu+C5w8vQX92CL0qF6fbOjDpEmPRMxbdAy2J/G4BmPCHWXJDblbALBwstYKJvHVAWG
	 bvyiFf0XalbLYdNnZj9f8hDyby9fdAVb4L/Z+OLdZP7otpJJYssVE/Gm8+5+d/rWudF86
	 B2CFwVFzp2qQkJ3ktIiwQSB5+v7Fby8uMcbnzMHakoMz/VHEi+ZpILiKx72vkR8eyWTBJ
	 gflViyCoFk57UhJO9uNolknQcbsmAQI+UIlZMgGr9xiylthcylLe4qHKFWYai6FNLTu7X
	 oZ+BsY+R0s/y2Snn2XzD7ZsOrZ5P6dcR+zZQG139W+EkplfvIvXoaU5lw79mqzdm1oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3tmZYKHeyFiwaeCjPU3HIY/eSbOi6RJYajjm2G6ivlg=;
	b=Q2u8Vk1e3YEdTRBSBVkd/8Sh8es9Tsi3/z91dIdAsW6Y7izLLa04KT4prntTvMPaiCeb
	 cll/i7hnahSp99e9ovhACc7fGunZ3i9ryAjBDnX38gxHyc9yp9evXr3zfkwRY9q2mU8q0
	 SlbAnZnNazzkje9nSf3vda1MOvJvZflWbSnA6mtJ5OkrjvFnhd/IykPY9UN3VJ/WJIcmo
	 hiRFiW1ZFktT1T5eDfFo5+hdyqy6W14VBRxbwrh8g4rKF4GH3/lDUC3/uhUWQTt/AisbN
	 8AmGo+rVww0rhfLLjOgO5kaVumReTizrlgkapO8Iu84C8FB52pEs2icJZGn57jQzclg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFvImwX0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD133606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 16:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD133606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFvImwX0
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso1342202a12.2
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 08:30:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661004; cv=none;
        d=google.com; s=arc-20260327;
        b=CY1bjK/BHeyVMTh767Hj2gnmDjnm7NIuwySSiuHqyAspbo7xSNroysUPtTArSv8uj7
         /5O7B7RjRuKhft/I6U6p6+9SZoo/5It/sOp7tjGy+OjdE7x2RQc7E6XSgqy+aqIQ7p8Z
         qTvHHIRwZyYdtuJZ8apbCpmkJg1NUGrnPWDL3e9HFrHp4Qu26lqjJ/8EYO5fZ+tnulHX
         fjIWvIKsaS5T/nk7N4uc7ovrjR8dPBGPc4vQDRXniRB1XGgkgdsFGDYawZJP8ThGcdsP
         BPrUTKe/jt3mWT5J+83XJKbo4nzx1E9awYEZn7MHWdmfC1276vuG2+uusx2/6KpUjkMN
         scOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3tmZYKHeyFiwaeCjPU3HIY/eSbOi6RJYajjm2G6ivlg=;
        fh=QgE5X2wq8GrVKtngpbiP6XJNsIG9tk2tQClB3BvIqyw=;
        b=q7krNKUawuAsrgMC7pawkcopyzg3vLUwIowUW9bvTXBLB+TwflJkkxdriBICJDAqkT
         bFeULU9/W8JnGxD4HHZKzWE2cgC3yte023yLpCHskPQkRuvXNWq/UVejid8xJ9sOcXvS
         j9dtW2+wu0vv09jkuD6pm3Y5HpbsF0BXWGkD65qKhVg53HtZAZ3dwGlExqhf0u6PUUHW
         JDg1DFWi0OGmQnzOX5Jp0XHjEP6G42UWXJ8IwOvJtUdM9DbIgy1C7Txn9TvR4FccBaCT
         YpcfFJFcgcJQbpuN/A0+d3b2KuPf+hxF4lRx18BLvuDzt9oEqsV8zYVTGTZAoC6DdMb7
         f/ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796661004; x=1797265804; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3tmZYKHeyFiwaeCjPU3HIY/eSbOi6RJYajjm2G6ivlg=;
        b=PFvImwX0jpoQBi8BScdbVOLWp74wC6vUw6oT+ZlHiSzgDEvbd6lgj/+jzitti2UV1X
         fDlOeBMUVcfj/a1UUPOeO4Eu7mwe6ouxDKEpw9X0dUc9gHYGLYdFlZlezKkWsDW/ZbVq
         Dx2PG1hV10bTdBcChaiju95id9ORaKSSXjhUtudrSaSv07ZKg82vYegHrgeBSjeyXoBd
         EA7P3HNFZ7f7uwpkBgAdLwcP3D4f8vXGArflRYU4cSaxDZkgbqPnFh1nJNvm2jsPF9Wb
         BONKK67hg+dgSBuaSYdTrNi6ooEM76NkCkHQgZ2Nh5lR9ScSX8988S8fH9Z94gx+tYw1
         4Gsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661004; x=1797265804;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3tmZYKHeyFiwaeCjPU3HIY/eSbOi6RJYajjm2G6ivlg=;
        b=YRN0ba+Fsm7ehaph7zzwaXFrzLZ262AeltmryWFMzf7EoRLitISezUcdeOLCIBEo1Z
         Uuz611uFJa4PC9UN7MfsrcTFqVSIf6a2UtHtcBDrxapU7i/OVoOJ6gLhW+fS1Y30/hsn
         tKVXxRQ+6/Mkjgbov7Otzgn1zWZFl3y0uGNHv3xskvrdW7NYerjwUJyeOBG6akJy2eaT
         vwO+ZfsiM9UmgbFXM+fQy0HfdCE6x8SjVnbjFAlVqgquffGyf8cuqgGx0LRpyJm3ssE/
         SGY2+kOuSv3Rdn3Y9Ry2O8wR/M4K2Zv8AgG3q1NxsZ1r6IkdRCytDdgTWo+JIsTjRIZf
         xIWg==
X-Forwarded-Encrypted: i=1; AL+hErFnbXSk1ZQRMgPFxedyIL0KDm5PT5cp/xZOD5uofMoQvwpWR44Ii9w+1gJy2oDlWdV/eCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R1ZBNq/2blq0NutgctqRzzQ7epMS+iy8S+/7baXwzt+O/10rQ
	JEpN7TdLLAtlsaPooPI7hzurvX6sd69waZK3a2X5YEQp1YMNeuSxagA+e7RTTsISFAEXlZNeCfb
	k/faiTAgTneKXpM7UGUEMPyNpfzeOKiij88uU
X-Gm-Gg: AZFdTZfCO3SyzYf/2UjrBU/ffjt2JoIp9BSGhE7sZJe+Qq0t04+lRNJERE2LAIMb4/m
	boN/U2laJ2LwOEFD2SNLHv7hVoanNzbVOtN64wozKQ6Pipm+FqCZsGrDrx600srIlpggonrPUom
	oPAG/WKEsAkaKABLKfpMkajWOaZ4CZveV40R1gxqnIWkP/21gSI3fzybsU6TbVl6foZdfHn6/UX
	Bs+91YJhGS9/32Ovr5WncQW/aE7Dgw8nEgd8jkbiXhmRM8hX/y3EnIw5VxGvBe5vob6IUGPKVmA
	2PDjLPZoxC13Gb2pkVb4VscwuRlKvvzvnMY4T08B1kCVvZiWWyZWMjgyoLHsiZTdRl6PE74PbCe
	qvwzpE5hoPIVIwgLJEpp8vESwQ9vO/mx6vUMdZ87NTnXQvpMexs8iySp0c7yo0rABklvluZw=
X-Received: by 2002:a05:6a21:6b85:b0:3fa:f23f:a1d4 with SMTP id
 adf61e73a8af0-41561b2a455mr11977582637.44.1796661003944; Mon, 07 Dec 2026
 08:30:03 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
 <pull.2330.v2.git.1796640003170.gitgitgadget@gmail.com> <axafjZuL5afOfrhv@pks.im>
 <CAPT+ZcrHu1ja+mCcOXEYW+biCHO4BO=Pd0Or1E1p-HGqMPZDtA@mail.gmail.com>
 <axa8tpQuG4HCM8lJ@pks.im> <xmqqfqw92m11.fsf@gitster.g>
In-Reply-To: <xmqqfqw92m11.fsf@gitster.g>
From: =?UTF-8?B?T251ciBHw7xuZMO8eg==?= <ogunduz@gmail.com>
Date: Mon, 7 Dec 2026 17:29:52 +0100
X-Gm-Features: Aa3M54rv2WOj5dHZ9BWKFa_VhvxGrlGYwpiyK2aYEHEeDD_Haj8Ic_HE9UVXozc
Message-ID: <CAPT+ZcpBzaph-PjNPR3gYe0e261B1i-gZHcspinKeFVVpF8Qag@mail.gmail.com>
Subject: Re: [PATCH v2] blame: free the suspects slab at scoreboard teardown
To: Junio C Hamano <gitster@pobox.com>
Cc: Patrick Steinhardt <ps@pks.im>, =?UTF-8?Q?Onur_G=C3=BCnd=C3=BCz_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks, Junio. I mainly work on private repositories that are intended
to be used by coding agents as much as by humans, so this level of
verbosity hasn't bothered me for some time now. I understand that
commit messages in a project like Git serve a different purpose of
course. Thank you both for your feedback.

> Did we make any progress on aligning our acceptable AI use policy?

This sounds like a broader discussion, but regarding the project-wide
policy, would it make sense to add an AGENTS.md file that points
coding agents to the existing contribution guidelines?

I noticed MLX has taken a similar approach:

https://github.com/ml-explore/mlx/blob/057cdc9ecf4e21d9dbf2be7489c72985404e5843/AGENTS.md

It won't enforce the policy, but it might help reduce unwanted
submissions and remind people like myself that there's a real person
on the other end who has to review these changes.
