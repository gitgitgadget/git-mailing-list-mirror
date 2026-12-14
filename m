Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797279625;
	b=HAo6+3Bys53G75X+dS3n6lmZoDewFjYsFyV3zDikGKwAi9Z2pd1JLqXU5PHGmKMYrGFZ
	 YodKalsoA5WNxhLD1i1xFC38zaVm/IWshfsmrGx5TTMUV4GtTsdcF2coi2BUbBugOwmMw
	 ao9SOmQXE9FkpbRxaIYiPAvMCI3b8EYywQHUxr3a89WsXy5hOPVhbiBD1qGTOwsFbAr9P
	 1b5KBL7GXd5wzjMnUyJvcppDHuKUvHf3yOe7nowtcdHnISj5cQlwvNvy8RQKmNvD7/Hzo
	 51H8yq7EUvxOLHM/EPHhCMgRdjPG7D9yiGH0yuJXdyRtE/LNAqw6hxpi4qQlQ51iCUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RhvgOIT4dMs/Uptn1CIokDwzszpJ9ocu/rktSLjpm2U=;
	b=CA2uNCCdkx5Imgc8nehRofiox9fG5KQwJAQWhgLGq+iQQ37R2bklGYzGMx/XWM+7njYm
	 4AiWYCP/GJW5peciG2MLn2QoKk1aeHg9fqB0vgEfNSp05fJ1Xfch86mBs/t5SHnOF+g0C
	 0i5KMzVtamzDsRzyhd0xzyTlGrt63Y5AklDYsZTIFxpQzQhhSzGb7CMezd16k7+vWGNx/
	 Zhw6oy/s09n0Q6p/gkGuf29sIOZgHoLuz9gbn5mHxUO/hfw26J8aG0TpcDMVPC+oEhOqK
	 Sx0vxa1tXKqsxkq8rj9F5xZKPBcjx5Uzykhfau/bkmHOjwZ74lwCKK3iGJ4Uwdfvetw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DrZrd3Jy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980C0606A321
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 20:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 980C0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DrZrd3Jy
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e2fcc300so38247447b3.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 12:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797279623; cv=none;
        d=google.com; s=arc-20260327;
        b=QMoQXtqltB0uOYicB+6/7A48O9QTZfO5CKkLhgVG/hcVhbSz+0Wf17Pz76TdjF9Ss6
         ylKZ1fW0qMxC+dtG0vJvW1O2c9nY7L9wOTxDrGNk3b5DvqqIRu0vurJ0xNU/XUCCh4wp
         9U2eMALNH4Ho202afsN00NcJds8PXgaFvldmNU5ZCUGeisLfEn2oLjamOCbyZcucAJ2R
         o6o0Pye/twBC7+itZoAeha2LNko/pxo8t5i9uqUcqvUSSvXpJwNG2r8pma/1qtMcJyUo
         5hMedFPWAXdj5BM1qvcznwtnawR1loH1TYkq5g9MljDDvxbOhI5AjUVY64X9jDrZlqJC
         s0dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RhvgOIT4dMs/Uptn1CIokDwzszpJ9ocu/rktSLjpm2U=;
        fh=1/3dtt18tXnIvB8syWQ2wTvDn6umrk66dlnjmb+I9bo=;
        b=HNCEv+XZc+Tup4KBmlITQup+nmDRZ1A3YqfH1HBpkoOIXofNub1SYP02//s5F3yck+
         2RioejCQDtsfPmBfPBnUKeXySJHJ/mAZE4BiQjQYgOqbHPo+uX8v9ULH0JSZw4g6A0z+
         wKAZWmITVmxY3efOKzBy04x+gd97t9thU1zuOHAIURV28eG3vqIxQDSAaoE8ZIl9nUkE
         n2tQhEqMNHHyMct0Vw/Cbvknqew/LP5M/6HOcS2KxNVR6GQCWIo48zW+B8OmSWAHURpH
         qZgQKTPngGdhG+74d/L2kzBG+wC25YhSW4tjT+xVLdygAv6bjrq6i0FLFiKrNFKb2IdA
         CZ/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797279623; x=1797884423; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RhvgOIT4dMs/Uptn1CIokDwzszpJ9ocu/rktSLjpm2U=;
        b=DrZrd3JyjTucdwqVmXEgeNNzRpxnFOsbz7QYBcx6TOuCW516DieHjz3LAlzo9gCyIz
         puBBOaJwPAhZHvE+1Wvnl4hVmAhbfTKQEVoanEWoILJvDzROAAMNvWPZ7Xvd2J2whgBQ
         cZRZR60y3Kp3otck/REC8ekHXWHxDzN1a2xNIv2p2VmKEtU7H2lHMZmAipoS1aPwwCYl
         SrFWsMHFkJeDqewc7AVyzssA5VBecP1uEkDuNHFoayvekiAopDQAMNvOgu8dT3+WSXSF
         Ef7jBSuxa+vTKHHBqm3NeIpUXjNhRDKxuYdFoY8Q4ZSu+1YFZW6Y6PGtCqB3zU8GwdhS
         ZTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279623; x=1797884423;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RhvgOIT4dMs/Uptn1CIokDwzszpJ9ocu/rktSLjpm2U=;
        b=cRhtEbm9V/GWMB2W572RClWcZAtilGLElXsR1kTR9VXZuzZwB5Wqj9QzGpVKbNlN+/
         clUJnvuXbojaHKtBcB+teXByRteByJ65ZvghYxZmM5KPBiDnkBHUvavXNFgw1gmOAcIW
         RIgJrIUhVY0kyXNbAVp0U6YKAhxHcbNSeEE1A/KWueD+II7Ic8RiDTajsvu0h3WA22JY
         EAcNcbLSndk1FselkDAgz4hi4+BjOfGzEOngtTgfnRN0yaIHmRQsc6d2+i2HFy8P/Fcv
         DMlW2G1CBwiuLJ+Y6e7Bv0iklfqfkR8X+zgXwfmP3FglxUrtRuH4VDrX/kgENydFcagz
         7b0A==
X-Gm-Message-State: AB4q+uEYXhajaL+2NaUnImEznqhJUe75ktdlNfFYeN9tAtWHbvAPhafx
	vJEiw9M0cdQzuS9W4sQxBZFmSE5gxQMriEHjxXTvBpuwVB41Yonir/YuD3eIKQb5s3VkFvueZbh
	61ZFLgGx+9fOJFrTTteU7cCsZpf4rlex3gwDi
X-Gm-Gg: AZFdTZcypZibo6TvTbVHBI+8NIzWyEHucTPiuV71dMxEPJEIn1GO6FvCMmC+79hsMS8
	GS44nTtk5sJoMtOLJPXs5+syXIu+fEPQXW/71hMkrt6PV7MIkazg5XrlblV1qwxMXaTJH5Q5blg
	kOgydm9SLhAaja8O0CoIMzxHQdvW2oJtzixOjGI8+2QBz/G658MBgLXpA/nNrBXSXQQ+TdcFu8c
	tNN4WzOHKyMS4bD53zNoCLUbZSkrbWogB9WliVSw1YIc7DbvofY3mTHG3MgIGTwaDok8DkLPMT8
	bqxD8+0B038KBv39rZj6u0GLSHCP1Ol0XRE1scjXYvmuGL4a+dQ1XTZSu7J8NlLTim8ojRBeVa3
	G4cL7ea91SF+S9G5N2/qqXv1t6klLUT0tDSi1rXLZbSjJITDaAJgwtGEhSV4UahTiBdhnuGeAmD
	TAgsE1FiwSIumIOI3A9w5L/uI=
X-Received: by 2002:a05:690c:d94:b0:8b4:e2dc:3f11 with SMTP id
 00721157ae682-8b77748b4ccmr28717227b3.19.1797279623589; Mon, 14 Dec 2026
 12:20:23 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
 <20261213214408.605485-1-vanshambhatia66@gmail.com> <xmqqse00fq5u.fsf@gitster.g>
In-Reply-To: <xmqqse00fq5u.fsf@gitster.g>
From: Vansham Bhatia <vanshambhatia66@gmail.com>
Date: Tue, 15 Dec 2026 01:50:12 +0530
X-Gm-Features: Aa3M54rs4vEm80P-dvHyPBVUnqq7mt45UvpFDLUhRGvx21dvMSi1waEo0sOyerw
Message-ID: <CAGA+K6P-dtRUvdk8A20taAdbOSSCach4N7fvGKEVjp5T9UarvA@mail.gmail.com>
Subject: Re: [GSoC PATCH] t6407: avoid suppressing git's exit code
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:51, Junio C Hamano <gitster@pobox.com> wrote:
> An extra 'out' file left on the working tree in a script that tests
> the behaviour of ls-files means authors and reviewers need to be careful
> with the other tests as it can affect them if they check what untracked
> files there are.  It seems there isn't any fallouts from this change.

Thanks for the review. I'll keep leftover files in mind when I change
other tests.

Vansham
