Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796253988;
	b=sIuSirunReM9go7ht9xChDFaV9jc3c/E8rwAt+9Y2i5fjjkRYW9qT7nJrS99XGQ8uo4v
	 RjJTZw7p+6d8kBKGx1CFewjfVBHax4ZAhAXS6ShaETRBFarm5UDw2lFN2XeR2R7K7l9kD
	 rjdjh4J4wDwiaQ3i1ZSaE2TE7EX2fhSYBeHcYxBuSLJSGe6CmAh08Zn9oXqZgtlzqv9h3
	 xeDZHERooZgj6fHDhXipM06t5OGYZw5tBizNQFmsTFOLCG6k1LGsKkzbpcHpq7661GztM
	 aUZ655jlHoW2W8Zlq7mYsfSebrcKDHpwkc2M3TFjypC78k582L5lrcxsppicRyEuNWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D4J5CfLDBsZZ2+x9neaBu1GXYYMuQhpFvmAcbGklVt0=;
	b=1YK22dmR0Vm3ec1CO/puT+/0dbn9pNauL3Ld+l/LjzudFSjZcTkNjRmN71WDNxJmzfw0
	 xPRwhZjon/s6W7Y3vOSjQdTFkEgj9dAaij2K1JRqvtvuRm7XnSaMkLjptSZGxYm2Z8CO8
	 /pyB7KA/VOhBKwDLD2harSDhOFknAFz+qnbp4unapFZjT6UtlmhIPSTzDCX5PLPvDBxUe
	 hn/MOGBDijd3oa77rOPLlDWZzhrvjW4vcoPoTf8NVwg5r05YBOOx+9/Rc4bgGdeavCPsj
	 DNDAwWI5w1tgVY55OBBv4SNCjFQIHnn5sySDWYpeySaDHX9vk2GdV0qNdkstLZ0bjVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJhnUIH9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EA2606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 23:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJhnUIH9
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4d7034a99a9so8371451b6e.3
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 15:26:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796253987; cv=none;
        d=google.com; s=arc-20260327;
        b=EpbTEGiTndAnFK+yjTkJGbiKpVNNBg9WnpXNX5Ymt+zyNlqf/Gd4HxwxZapaKQnGac
         VQufSQZ2zilcUrwJvneY2bgxxhtoIbX9ialmMMCht+cOklHHqePRxQGbP0qFwaP8MD+/
         4o8P36FyKxAdmrIh2K8LsfkYPvbGlqOg2cXMVLxVEOT2rTRSAaAwFXZgEv+WWwb4Wsa/
         +roRrqNiS8lkzd1MJ5dqWL5oFk7xQGhTJU2ZBhD6rtDohMJo+iDHtyMSNNqed3hE/QJx
         CAmiJaO4EmYvW1Gs1VfbPZXgtrQwpJyZBcA1SQz64mKPFgw2TPbpTAEIGZDZjki0vtiI
         +3Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=D4J5CfLDBsZZ2+x9neaBu1GXYYMuQhpFvmAcbGklVt0=;
        fh=DgWyiv3QoDqfpx6DH1zjfBpBPAnA6bMrtkbFCxHak+M=;
        b=lLFH79OxHQE9nXmrP1MZH5+EyFnnvNud3xVOfMsZ16QelbybNfIYxC6BmLEww2zIj5
         XtMRT6v1AGKYbNsZ/nMp+nfNDMwFoT42s2vMRw5jDTai8bm+cxxVKkXKXzrG12gbQNX9
         LIT0kfCok7v64NlL2k5QKx7rBttsmiD/7YfkshVqdvv8QIAX/4/G9BtxT/p9RWYoKVp1
         oIn/IPJbGvDGDvszzbxgfssyvTomi+EtEp/NAt/qeQjm0qgQSHHLp76cjC5q5ULOfLpY
         2nZfdJ7AIHF/A4GlOWDRvioevgw/5Xq14aPRLBv/PhD8VjIG5PSa39t4T7Q//Z4rmdON
         tWQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796253987; x=1796858787; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D4J5CfLDBsZZ2+x9neaBu1GXYYMuQhpFvmAcbGklVt0=;
        b=VJhnUIH9C4+5MS0OcIGIeGnvB0K3ZEegQVPalTy0lq9CLQIOAlF91Xy0kp1RZEVpGN
         i5ByeAKVijZgUzUf4Hl8tjmYCRpSZC9wWqpzv0LwsKrOYZ04fgho0Wx7JaykZ1NeQoHK
         WDNly4Uq+XMML/Zg73Mi0GfQCh4m9AbovVe7GL36KJ7M2TE41gIn4q/lnsBfJPA1mlxm
         G5uC3wiW6Hj5KTEHzjJ+Qpg+2O1FhHpmFsWL6bAsf38SEIZEXyuGiR9XBfspJo2BxRvv
         Avk5iEY+njZpAqACkKEZVnyFnY/fK0iAZhhRhba/LMK8TZpwCk821+bhF5D9W/szM9YL
         MvWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253987; x=1796858787;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D4J5CfLDBsZZ2+x9neaBu1GXYYMuQhpFvmAcbGklVt0=;
        b=YF6aivHqZZFbY+yge0muieK2EOpZyzT6+S2Yi+0hInePQEoJd0XXrt+FWPeCsZa+fe
         3DWElKsxSmoSno94LXGkOl6qRJ/VP+J26HZlaL64f7HRSPhh2I82N+mpfoiKNnpyaIBC
         tPLZBXSQOtbqx4MXWppi82PwBsziIV9gkWDGqCW+t4nAwr6Gx3uO8cE78cXv9G/Anmn+
         zGW3LrLiS/zvp5Pzxl0Qsgau5zbYFMIi432adTFiU/LZTGu1PYpN3XWNZl5IfiMP+uPr
         gGhwRoLktDrgXGBYPWTOCbObb2gQsN92d/l5smFCMrAAL52lERme1+sd//c1yfy7V7br
         h4Tw==
X-Forwarded-Encrypted: i=1; AL+hErFVtYciKAWBHxp4nkvReiX7CH4SxK4W38kjgbMlM6PhIPArug7eFBNtK33YuGObMlbZVwk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+k/tfaRAeRyZZOKRyPg1X2hFCy/h+pTntPG01TlnZzeaJQQK8Q
	hfpjpURpK4m+Jh4Y8lnJhVaJVKAfRBPHBJZ3PELz0ouM8yUWZ5S8qYF9/02jw56LQEYd7aT9dhV
	cjwlpxUUKgBc7yyhGUr1K89okYRgaCoM=
X-Gm-Gg: AZFdTZdjCKKPTk6v9/njvuFDoinQ8FyY1U2B5IK13/D0zxcKwu//YKfKtJP+NXOZDl4
	4JreIKfpL4NFS+EdL39bzOwYjLk12fLexXlUvW8r3JmCoIdVr2aCCXRLBWqQ8q+DrYmAd4dxuGN
	l2gQzt5W2qZTV8uvz/kS+aIux6ai8ZQnuozzdkM7TvZ1TnTx5rLfb+mgQRjWyZomWdOf+axCLEy
	FCKRoEIrWD9UnVWFb92bpsqHSPxUJszDQLqV5IpQjH+obOlUx5vn0oKjx+MvIXxGdnp29k3PkD2
	jy3oue0PnsppF2cdfQovwEg+CbcHQnWF9c03QoM8/cWfxgzZ7z+FAgKCBJD+Lt83GjJjuA5sMRS
	MOl2yVpY0Z7bpNEw2G8gOcsGoNBPOC/uOONcqWsiJaz1qTz7PkvZ4ClCubuvOVF13cMxxkvJemz
	/B13+wVRzN3xF4eQ9Rb+yYt/ZORXa8kdontve1/heSvU3AfNd9eeLgBw==
X-Received: by 2002:a05:6808:c168:b0:4b9:e6ab:d07b with SMTP id
 5614622812f47-57a0a40a176mr43219893b6e.27.1796253987082; Wed, 02 Dec 2026
 15:26:27 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <404de366-7e2f-4fe1-837c-03ad9302bba5@gmail.com> <CAOcE0wKbpUVz_2jF9g5vJKxEF7PcGPJJ+DvfMHOx=YKBZHOh_g@mail.gmail.com>
In-Reply-To: <CAOcE0wKbpUVz_2jF9g5vJKxEF7PcGPJJ+DvfMHOx=YKBZHOh_g@mail.gmail.com>
From: Tanga Joris <tangajoris@gmail.com>
Date: Thu, 3 Dec 2026 02:25:49 +0300
X-Gm-Features: Aa3M54p-AW-CxIScxCllnRvzpSDsFltC_fry2SgZUOBf9drZSlzZfjut3kU5yeo
Message-ID: <CAKrRMNpaHfq5beDnjsyF8_EBq3Sb+B8+k2KaA0H2VY6RR8Z+jA@mail.gmail.com>
Subject: Re: Outreachy project results announced
To: Priestess <herroyalpriestess@gmail.com>
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, Git Community <git@vger.kernel.org>, 
	Okhuomon Ajayi <okhuomonajayi54@gmail.com>, Christian Couder <christian.couder@gmail.com>, 
	Siddharth Asthana <siddharthasthana31@gmail.com>, Usman Akinyemi <usmanakinyemi202@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"

You're all welcome:) and thanks!
