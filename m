Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146618;
	b=Ztr2ZMMJfD47YTsobPTicgnaQXqSvKQuHFhxMjHpwVtvHcoK56ENPPq1yf59tGeCx30u
	 xAoBUdTGNEqdQGa3OakPW4PZheEqCdjrvgsrlYPRmRpgxujYhBUkuegMDm9ED3osfscA6
	 3xVu3UKM8wc5V36CkXrUB+fi2a5zbHGleN+Gf8NQ6LGlxaK4lZHu0KaT+2KAQDGVYJux0
	 IJ0TNV+IWwSTUGYu7zupOGyN7UpD/pww1FfDdSN/b9Zc9KZ7MSlJlTTs9QRFtPtCUoshG
	 +TGZ/gcGq9kn9tcVuUfwEpZ/oBiTPbS2MczmFIMXCY3cjwgkfwzDg4ECBUQqbSxo+kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B4NHNdLkMMdbiXcsdVsbPNtYuvNWemhsjpV5euwMFyE=;
	b=gvBZyk9r0P5DR8JJwFUY3yU77mEmd7V21fMUtn4K3rlVvpXK9zUbzzC7LSQeEL7th1KL
	 F8JjdFrOLBAiL3O4xWSuKSxWMPciUxcvlvotAQnD9kXJJQdX62cL5qFAvl8hnMoCNzr6V
	 XJbNN1YeB6uAQqf+Jq5ryAtcuUwMI4NVCqPeQovwjHu2i21nSm0ithNPpDgZd7vuXDp0D
	 zv/r9bZUi6U0+5Asl2RpGVz3UM+tXMViiENuN2i3gUnfv7Y1K7A4DJSguTQg0lzoG5G/4
	 4z9ELNyPb+gpF0UF1XYtX1+kN9CajK0mvWRBg82OIX02YtH/vAz0LwcUutqguWcG0WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GZ/M8n1Z";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA23606A322
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 17:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZ/M8n1Z
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde1479f76fso6437714a12.0
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 09:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146617; x=1796751417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4NHNdLkMMdbiXcsdVsbPNtYuvNWemhsjpV5euwMFyE=;
        b=GZ/M8n1ZvYMcnXOgRycurmS/hPJQCqOukW3UGDP0PzkSkTdGZ4GuzeXHOg3ZdKq00q
         PRGCp/Oo/1oYIrKm3YUrK+4zXmwJwcS3uVhDyeFu/9/IzfTvbUfgX2RAJD4BIFWPXvaj
         9NvRVoIpgUe4wIECs7Qb85MtfMhRTP8W7sKLlUEq/avR55iDLJ/6FYLNBByvRcd4Ebsn
         qeou/f52Z+4FPsj1+x6GoTH/qjhmw/3wtdRZssdB5xaFyNtP3EYr+eD383Rl3FPr3kiM
         MnyBhvOKbAhSbO74UiQhLke0eGA2RiJeVPA2XwOhVs0vhnylG2vQIbcWuON6uxg8+zFy
         9lpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146617; x=1796751417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B4NHNdLkMMdbiXcsdVsbPNtYuvNWemhsjpV5euwMFyE=;
        b=dSCUMlTr3xC0N4eFu1OGdxFhMjQ3G2pkKdS7LcLKqzd2rW9Py0NtQg+OX0ixRFNnWo
         K6qjQe7o214wSzyvo+LB16ZLlxg6Mi6aKG71bUH/aDLt2CVUHPqzTneuVZ322cNd0RAX
         4fmYhxjzaAuzBHrF4woAvgspGHXyG2SU/uqEVjn28rhIsdQVcN5vZ9NXsz7i9IbvBojX
         7EnF+7J70R7qlMVUxy5uZYLEy7BR1I+aQbAMOVZJzV8yPM/wxhsjYEMHGceZqudc6+iZ
         /Paig0DSbrQctJXizZ8sj03rDd1YG9w3N4tqvPVtf6Mi6XK2cOp8gU7DnjIuKcjsM+MM
         p6CA==
X-Forwarded-Encrypted: i=1; AL+hErEnIigm0j8vVHmVXFjuFcdc+Q0dJhyo/IAvkYq+iLPihYKUBHOyJoOaT1M0nv2JCRlQKQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lAGx7woDBhRDCXLNU2P4Qs7INegLW5/CNoOIkcub/qFHNfdt2
	zmTQBHcuHmelkwrYLVIyjJt8LA4Ucqs4/u9VHWPgxtNsITnDBOGcNPGJ
X-Gm-Gg: AZFdTZdNPcOz7+Wwi7zJzsH10WYhboMNyhzjan7YKSgGaqBlN9+Kap7Dz+DhHkGnlcr
	EctHN6nHahAt91xFUKLBZ3xKeZM6se5KXsKjKnHRQwWFLLJeVl4JGGxhfn/Ko6dmX+AYPfQJZK2
	SdA0UfXT4J8IN70rQX+POmC/UpyfKmaY69//nqf83c3fddQtvsxg5aWD4Bzmo/9ZR6iY42tFN2J
	zdG3lBPcAG7dpw2lNTOhuNTOYCcD/w4Xh1/sYt2xD7s/x3nLVyNXXkK4m8sb4mv+8c7fGaLX1Vp
	6YIDPqn1MVb+h2vUwWccz2YHv8MKRMtyVUO4dbN3njWuMhYt6Expkr1hFjfNT580kw3RqKaydHr
	Pf1Oh1ux2JuN+spSn3dIZb09ImrR4Uhd2ckOJnOROyujTh9TimmyTI2FGkCfOms/W3WGWQfsk3r
	vPoSeHt1dZuUiWYmEvaB1W3TYM91Epk0bFgYUjmUGjnGVb4xTMNGgvFzME07Us4geX783Rb2P11
	bhFf6K+YcIa9Q4SIY8/JrZYMiYxrCYY+eaUsztHnTCDFMrJFGFvbI8BBUfH3UKyVb6VN0Mcbf9t
	HrkDz3b18e+FX+jYFIXjXoq87cGpb/wtaM22+16AiHhjCYSjH0tbYE1qh/4pjdXRwSfxID8gJGC
	9/Jyy3vigmXb3f9IRLV0pOQ==
X-Received: by 2002:a17:90b:3c11:b0:3ac:8fff:5a1b with SMTP id 98e67ed59e1d1-3b41c905970mr38639949a91.34.1796146617272;
        Tue, 01 Dec 2026 09:36:57 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm29226589a91.2.2026.12.01.09.36.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 09:36:56 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: phillip.wood@dunelm.org.uk
Cc: Toon Claes <toon@iotcl.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Nikita Bobko <nikita@nbobko.com>,
	git@vger.kernel.org
Subject: Re: [PATCH v2] history: refuse to rewrite branches used by other worktrees
Date: Tue,  1 Dec 2026 23:06:49 +0530
Message-ID: <20261201173649.87751-1-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <c41b3014-be88-4966-aa87-add5d48c26e0@gmail.com>
References: <20261123103911.98860-1-aniketgupta3001@gmail.com> <20261127173252.7794-1-aniketgupta3001@gmail.com> <03c0d1e1-83c5-4324-b1c9-8023edc4b09e@gmail.com> <20261130171318.65085-1-aniketgupta3001@gmail.com> <c41b3014-be88-4966-aa87-add5d48c26e0@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> I'm happy to keep the check if we have a good explanation as to why in
> the documentation.

I tried rewriting a branch while it was being bisected. Bisect still
finished and reported a commit that is no longer on the branch. I will
explain it like this in the docs in v3: "A branch that is being bisected
is also refused. A rewrite gives the commits new IDs, so the commit that
bisect reports could be one that is no longer on the branch."
