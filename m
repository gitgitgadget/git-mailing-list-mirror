Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439042;
	b=QbGZprdY2mXxyqF/+Cb5ONSYcVGuVbyy6KRuwYy0xV4a/r1VkORAopY/MiCXhkHuuhkk
	 RhAPC9d8ytubMd9p2Uj4JhvlJVpI5dSniXyYoGZoauRhwiqVnie6p8CiNS42HObTR14Gc
	 JctN/DVtqgH+yKg5g8SlKQ7c+shC8RmeVejYrYgauk9jEX/DtNoPEusSmb7Q7cUv1kG9d
	 SXQpe4UrWk3+L6v+0jSq8nDqR4WjES8Ua+VKOW1iGZ1a4ntM4OaJ9Aw0XitL2dcbCPrUx
	 C6g5SjAEVYyqI/blR5njomuSsiomSLqq6O2RRocx2CO+DDbD22drlK13qOSorWBvDDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=WimDk+yMd1cQBatSZrqseP9qrM2u264mu8r6wm3T4sQ=;
	b=ZUK1pA6ej9WlmjzQgYod2EoSFpE042DhH5VnauW+up2viX7iF9KrtDsvn9JBtyPiUv/3
	 sBfkGtOBrfPdXdbSBZNMLF71JvaoNOLpeX84qIX/njnMo1eTNHWHRPZGQ4Y3B/5mrwzaf
	 VgVefrVguGd4726Zm3VgB8ScLVtL3OLX4JefUT6pJfna/LhVZY/raQlzEAmSCw2v1zWyU
	 kr+nnOHOrw4mv3oRRzy1NPsn/OgvAPUrovMRty1cXFLiYLg8IMt3R7SG0v//AI0wr5107
	 5WTi3spXT44VBiSRXhWjSjJNqusCll9lNbXw60PePA4izlG1fGZV6nUrMfzP/wYdtog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZ4ndls2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0F5606A331
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 16:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0F5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZ4ndls2
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b1c496b6so467088d50.1
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:37:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439041; cv=none;
        d=google.com; s=arc-20260327;
        b=gj29n+5oP8gGpSgYhfrz3yHhGMLmqkszuoau92zjWnU+BVMYfgc9NQh5iCi0uDt04O
         YdkX6c6Z5QPKLPK899ho+ALz+ZWiqF8QV6FQvrsMEidAoRSnG5dpaVf0/CQUKxpVZBCo
         mwd8Ez4VZhl/tKiQk9q4z+u/3a9qA8cgk16oBlWPuewiJymEKun1nItQRkz+c21tM1HV
         5Hd+9DfOFuYxZra210UopNCy1d7QGVQwSu1dtJuC6k2RnfQcpue5xgMzmFFJ2Ohe3ON0
         nIJZa45WUS9wx/0aAI0oQ0LppaiA8seGZ3N9OtkX7XxwjyzqfpDbG7F9tkRuYZu0Tji7
         tY2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=WimDk+yMd1cQBatSZrqseP9qrM2u264mu8r6wm3T4sQ=;
        fh=sct8yiTYoOp5iI4TIg/VbFF+jSIJTFoWH2ung3F66JA=;
        b=GKfcdvyp3g3Z0KAp8Wr4m01c61lvHwUBIdQoXN4lcdYeaduf61k1AB6t/i3T8Cbxmk
         lTZmKNrvKm4IpgjLw0W3wq6yYWC1p8Xfp4aVzKxkWdy27Us7gdlFCvHHB35TTafCAgq8
         1SN94Ty//wn79fRAyrOIzlIpz7Kc+taIzgE/1J2WAeZ5rql45nRLcbD5QZR/UAd8Xt8I
         aEe+iFR2L+/oyHMaXzW+Ne5BPoy/U03e0I81sOmjd+bbkcmb56l4z4wwqb2EUu0p5hXb
         ACiyb4oiVjdUEUuM+pXVTlGnBVW3BlCzu05z73SUcEmJOfMj9Bz/ExdFRFCzPa8KGmYg
         8S6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439041; x=1798043841; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WimDk+yMd1cQBatSZrqseP9qrM2u264mu8r6wm3T4sQ=;
        b=xZ4ndls2VPjbH77Iet1yTOVqM5gFc1zKOEbnURG4YsEpqB25TlRfZXkS04jKKBne5k
         8bzyeIXqgOODfVu3Hc15RN+ZdU4NTHFbsJuqwg9oEriKQj6QolzfUcZAhqSukJxGNKkQ
         TKHS6FDkpsSdrQDt37TUR5yM5H15E8yX8fRwdnsilWM8ef1AIB+Nhc4AevvYkqK3jQ1U
         wrthkBWwwNuIkrQgaBhlrrjhuyf3af2TqwvrcX1r1WmbAAj/LxGw5/9BMjPcoPhU0Lrm
         K+Xfdcn6jqL2eVmMRNYAkDNxzihGLxGenp7H5RQKHfojMPNedKGxhFwmUMI2e9tNSqrr
         DJSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439041; x=1798043841;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WimDk+yMd1cQBatSZrqseP9qrM2u264mu8r6wm3T4sQ=;
        b=BZc6Z2PPySnAD8Bb3sLRwbpdC9CwZ4h2bVvRc7WpNvZTuxJr9z1X42OjMScSd7FOzX
         6N08PNFX1OP8jbu+uGaIq2sxUwQ1aozLSWLDxHsmd2gBgrm9jLRO0ZzfmmyVjNaZDBB6
         GrJSpcI22Xr+WGcZ/0ycxXN/z7WzJAjYB9ruG23w0Ddbf9tlyua3fqlklGNMjdp4QKT4
         PANO775CR546my9sy3RDRx+NcW6m44P49v/JFaOiJR8AjzoJZK6GDfl7XMI1G8YkjyaE
         llj6MR39afkFQymsdlD5cLSnhb4m7MFfyiS0jGSpjQ4e5CPq0AAVXa47R9XeZiFkGRhG
         utHA==
X-Gm-Message-State: AB4q+uH0qTNmNKQMDSO5melSP3atGrnkbC4ZiyfelSwhxh9fBmPAHykx
	2pgzP65NNs0+sPbcDKGXQBvbKaXmrGtem+HBLnVM/7PWQ3iGE4Jpf23+aomJmTa7zHKCvesBY9e
	GDPp1dlVncTOr2yhPHMISnJ08AKa3meYTW3RP0KQ=
X-Gm-Gg: AZFdTZe6TBvQ2E/20YcnWdQiOz8FEkokZZ82Hv7o/2yEkLfoHPFDCR8UACJHZJ1QPPA
	6XuePn3aSujU+1ljL7eXfTei0DswFBn/laMaN7nJCA1ldE1s2H0SHrw8rHwao8QAEG0ue2EzNpk
	b66R71b/qItVk8KRv/xFXYWiI5dLU7uRAwvTdKr1COKDFMoFRXJA0qfahC4EnKeryKkhhOlR8/f
	Dqoa5B7y4IYI0LD8CLm1sKY2WnSHTPDnKetGrzz4VeLr34Dh0R0bwsJ48zHJhpPE8e3IecY6jzV
	osI8m/cd+pfP7J0pEDrTk/Zku33yXdyh5ckAVZoHKa10BaF0A4aaxEz8TZpsRAGAszmpZ2RC82J
	7H9frPioByY346urfDmpyy6agl2FO9GbSg4MZP+zxr+gdOhyYbdlIlU1LKnc5fdQ/d2nj7WLUAy
	3YGgImz4lrPF3fgQi21Cy7yp/F3NMwu/w12qhIyK3E9KzOhaKuCztps9bOIFYOsboXMayx1ETKf
	JeU+DxhHpfNQh9YT7dqecBE3lKf2bt0d+Rs5eAVWvI=
X-Received: by 2002:a05:690e:479f:20b0:67b:efba:9b8c with SMTP id
 956f58d0204a3-680a5ac9477mr740657d50.90.1797439041040; Wed, 16 Dec 2026
 08:37:21 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Date: Wed, 16 Dec 2026 17:37:09 +0100
X-Gm-Features: Aa3M54qgvmG_vcl_tbATUIWpyGgoYhzQdCUhAQobcwwpaBI6J6lQ2WhqJPErYeI
Message-ID: <CAFpMFfB-E4eD8pOqp_-eiYqQX7G0zzZSDKHYWRKnFby+hxak-A@mail.gmail.com>
Subject: [Outreachy] Blog: Reduce Git's global state to enable libification
To: git@vger.kernel.org
Cc: Usman Akinyemi <usmanakinyemi202@gmail.com>, 
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, Christian Couder <christian.couder@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hello everyone,

I am one of the new Outreachy interns for the December 2026 round,
working on the project "Reduce Git's global state to enable
libification," mentored by Christian, Kaartic and Usman.

I have set up my blog [1], where I will post my weekly updates,
progress and challenges throughout the internship.

My first post [2] is about my first week: getting set up and meeting
the community. I will reply to this thread each week as I publish new
posts, and any feedback is welcome.

Thank you.

[1]: https://okhuomonajayi.hashnode.dev/
[2]: https://okhuomonajayi.hashnode.dev/my-first-week-at-outreachy
