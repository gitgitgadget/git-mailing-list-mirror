Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867951;
	b=5jKzRyHPOk7pOVSq2KopEGGI3fMdGP63XW8sN+ha1+Za4ygEBeWK3XqYXrU/PRv2KJ/b
	 63wYNK7JVFjVKGUdpVlAUGKNw/e3nawZEcQXhMjXnEjrIxKj8T9fayJwn2ghhrMJMtQ+P
	 FuM0vWHRZ1WUbO9BA7l/G7+CA8FFWdtVzRRkrXxVtb0Jj8Ui5RHXP8cZqCWslM5vDy4Qz
	 +0SHgd6oU9CXdV6CsVpUvYgbQlp/AWiO296WD99sD6l4U/X7t7ukqsICYl8fNW7aLndir
	 9JKS9o2hYDw5OYl55DHkfcVqcrvw3NLWCdUqqsp8V6hyo+LPvM43pQHCvNCbCLvYS9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dgHDoChGlZuOyAzOIZpKkbctdqQJtHfT8tsq/5tyZeU=;
	b=nA1/b91hjyoMYqCfvjeq77LZ2jtglHi9xdZGM1rO7pFuS9D8LiJ0hYQuS3rWerKMK5Ve
	 ccQwS6yOxeRWSybM+FYpWg2btyJVdVHhmMP7+e0r3NxXtj9Q+sxWwtkxH3Xn7s+bvh3ci
	 rXSnCyCA3UdvTFiMYw48oQj9di2zfvHM9RS/GxfozWlrz+v+Ce48fMg+vk9lKUlFE3lwz
	 PEcJ7idXdeu+TMR2r33rLqA4S0LcRWaeMqhPPl+m+BDvqD7S2FfqJmHQBdtTFvS+d+Qlw
	 +M3UhDeuj7Kv3yUVG2d4JEmeF6TZzPHRniilTLjDn5G2DBEYP9ouIH2hxvZKhvtzgmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsPMifBO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B49606A323
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B49606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsPMifBO
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-85a5455bd3cso75715a34.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 17:59:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867950; cv=none;
        d=google.com; s=arc-20260327;
        b=d5qDTCUMWpagrYjMtWc2z+93F8CWfsNdx/K6WZML/+EsrfcHaLS2GHW5zxmDGY7DpJ
         P3e4F7+U1Lcc1wb3EROB4J2mbg/yjF+ItZj+usUVynTpqu7GYspMRD/0ZpVGCV++CaGx
         cdmBjs5jxidHVzyK0Tl48byrPjsL6YeoJKSDWv4wKZXXgwd6mzSwXUTO6MAZnENFeHaR
         o85GuUNePcnqr84yrifthNbGynG00T8rj/2zUUUudvQKhnoOPD+sN3rpM5EtnE0t6fpX
         l1Pco8LYbm6dcEsmWukvAJ922+yGSBzrdVE568rsh3kPchYynzwe9nlt5Dpyu+1mL/FG
         +NeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dgHDoChGlZuOyAzOIZpKkbctdqQJtHfT8tsq/5tyZeU=;
        fh=TfKbuAHGVS4d89+00h401ApPjsy5UFhbk8vBADoTETA=;
        b=Jh9tKMftG/EGuhYuZdvmDpBLU/5QHKbTfvlmgzRj4VScMPEfxORcQnjaKiQrWISoGT
         Q48eOyCs0EKQY9VUZcpSFyWT/BkmxKKi3c91F2vOBArG5+xHA/XxWQVl8stqiQjPBPTc
         dLjtnL7+mvi7prK43xYBDdkLI+cDGFoFjXgDVETLUdlBrOBFEi6NdVmMuaQD62vKdcYZ
         07hsxGiul4L5mMU8lQMK0HbRP1aSvuEogb4hl/Jb5ABbTHa03Xi/EL14UtW4FTQpI0OV
         7ntt903KoVSqnB3hNuf1TKO4gXZa2Y3JpT77sMp5dTiTrievRs46fKHQCcGdsw/ZTv2/
         /3fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867950; x=1797472750; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dgHDoChGlZuOyAzOIZpKkbctdqQJtHfT8tsq/5tyZeU=;
        b=TsPMifBOf3sS1lk3DD2wDGmnP3sVAmy/zBn952ivkk60S30fDsn9m63OuOshxH85Bg
         fNe9K2io8dm1gk3pjCyLZav+OZffDnyQjdYHOBAfpq3TrVaAcsFW5uHFLea0KmsqXXR8
         TfKMhbTN1AMYzv6XX8tDIbQUieKy3uQx63boGPC+nwA/tjch/Uvo70a8pMU9s4XzBXZp
         VhX1wUdfCkuTfe8jGsTZupAVoHk/erH8Qs185YXsjzqG548Yp8u+jLB49fY5TmnGrn5d
         zRR/2tD3c5hlZsqdjicEhl6YdDV2c+H3FMy3lYXbtym27p5Ef48uvXhalPx6sJjSz3VC
         WGCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867950; x=1797472750;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dgHDoChGlZuOyAzOIZpKkbctdqQJtHfT8tsq/5tyZeU=;
        b=0NfVd1jMGrNQJaUSO/GRz6SrKkIjtcwCD+ZA7utLiqaKw1YNw0wA1TNHXQC03Vqyfu
         b5XTe5hfCOKA6HrNwAeMpxmqSWnkFSARuMRVdF4tRC8ewq4xKtHqTUaRedCWKHw04/aD
         dQ+B8EjjTppanWEEhGd/z9Ev9f6/6b6koAYTKDshHdt1wkP3ZtzNd3K18Gvw7d3cqmjW
         dgKhbKUVYYAyCyyLSoJvPJ60EdfJ+D3FXfMISQ2u4D1wBny4QIALmT0QelzEYpRjqGTu
         3mWIsOQWB4vZgrYcuZQnGQjkVpeWAB9BCbBy9D+Nx7/w0Zz8of/Jxt+tspxi9L4eY53v
         zgOg==
X-Gm-Message-State: AB4q+uEN2qK/AHtcIFVMue5TuwZUxZt/euyZs3t8zpMZhukkElVRN19z
	uFLkSDM17w/Egq0MpKO9ULWedjkoMT0NHslwb7wKopv9KgMxPNF3nr7ur3zPvQ6MqPpBP7MAY+Y
	/pYBdV79xYKB567RBi1AyqOdtthV05ybhs/Og
X-Gm-Gg: AZFdTZfoVWyN4NfYTRggpp0l8L9nxGEGXYbJr4MtFmYItwRfiasn/a3trwgZoK6YlZd
	TIjLBsvc00pA0l0awRq9QmIyzlcVaZ5rFlezG/j9VmoKwQATNNgpSoJQjdE1014y/Kr4Va/+3T8
	0PmEgyrdlnKXVOe3Nafg3uPFwNwsQx4OwtE50WMZNZ/lKceNvIOtTFg2efdHWgNz/N1AbUZl4XH
	yVVxOr1XD8aS4ZTU0tT4bDKKEiiaS6nl3zd+fcoI6OKoxvIagW/v+h+5vH9P6V8/QrxEqBQtpy0
	PhuDo8cbZbWWu5zm1SEOwXnry4/kBKyeAlXGnQcBjx13Z0wzk8J/lBgRZieqPivPMgNWEyL9gsR
	jeLw7GA6g4/NlnNcJkJGKL2cJS55Vx/r45wJzPpkVvH5AoFIimxZoKcss7hjAHh2keQkDEf5FDX
	3dTrwATi0w49FYCqvc3Mf5JQZlGRwce8ZtuuXrY524ITDgOZSX21CZ2GVPbEpN3cRf6B4LbsDEy
	LQew7nWaRKQ9QNE
X-Received: by 2002:a05:6808:4f54:b0:4d7:2721:cfb0 with SMTP id
 5614622812f47-57f93e75164mr4725001b6e.31.1796867949764; Wed, 09 Dec 2026
 17:59:09 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKrRMNp3TZbejSgiJYo81=sgHK=xZzr2bu2jut4Mq5wZbrr+3w@mail.gmail.com>
 <20261202021845.184685-1-tangajoris@gmail.com> <xmqq5wx6f1ry.fsf@gitster.g>
In-Reply-To: <xmqq5wx6f1ry.fsf@gitster.g>
From: Tanga Joris <tangajoris@gmail.com>
Date: Thu, 10 Dec 2026 04:58:32 +0300
X-Gm-Features: Aa3M54oc831av0wqvZKsNAtStz-Wsh8vKoXAyjZdrp6j1OYG4V-jwu_6WLnBhi0
Message-ID: <CAKrRMNo39+LZu1KajF1TUSfd1USdmYU8+BjhpuBhCw=zWgTfSQ@mail.gmail.com>
Subject: Re: [PATCH] apply: reject a "diff --git" line at the end of the input
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, phillip.wood@dunelm.org.uk, 
	siddharthasthana31@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Junio,

On Mon, 7 Dec 2026 at 02:05, Junio C Hamano <gitster@pobox.com> wrote:
> Checking the length explicitly in find_header() is cleaner than relying
> on the SLOP padding added by read_patch_file().  One small detail is
> that memcmp("diff --git ", line, 11) reads 11 bytes, so len >= 11 is
> already within bounds (a line like "diff --git\n" has length 11 and
> fails at the space, while a truncated "diff --git " without a trailing
> newline at EOF also has length 11 and would be caught by len >= 11
> instead of skipped).  Not something that needs a reroll on its own,
> though.

Thanks, I tried it. With "diff --git " and no newline at the end of
the input, the line is skipped and the patch before it still applies.
With len >= 11 it is rejected. Since the topic is already in master,
I'll send it as a small separate patch.

Thanks,
Tanga
