Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895906;
	b=hj1Jg1+ouNbUbB5X4dSmV/b87/EKx1gViMEU6kUHDItdoDdcuLkP6/KAiYvy1WUZANYi
	 tQA+p6Z5LHl69qe4cZVE0ikTXjjVB11n+NzQYFGZ/TumafSv8a+hMvJXZ+q3eV/WzHxqQ
	 aXNYPW1/ubWZ7Lq+wfmeEoquQ5+UfUlemKXrzdf8hfVc90OhxsobpYn2qORo4pFDEknZU
	 B+XP8SiU2p3SWi9EQHuf2oTRzu/j2i5Mn9/d7W86fD2UjwRnd3xwxhD/iAu2AE9AOdxwx
	 rN8tXvyLlXqsL/RQd7KAAjob1MRcG9d8taupwgmoNCDxyCnE+4tOlOp9rLAVXKe5TgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5iD+P5JR9loWEAANVU+r7iMb+y538xN1rrrpZC1c82w=;
	b=ImWwKduVZUN942yOhZemRsyeOD5WBftEBzD5/T3EMOZYEUlTEMZ8sZ8yzzGwkcJGfcqx
	 PeHsWeTtPpSlOP2/W3SWen3HFb6sp3qaG1AQspWA7NSV/k7Z9YxmFQ92VMyO6VqZt6WqS
	 LKDXuSG9iUp838ekfy17P+5gJCVAVWt6R0P95dSOLKkk4Vx6fcFGtn1INP+7ShSEni6xk
	 pKv+MqXIFe8QD+3RsHbLGt7pAssOdiHFSE6mH+3dfH9mD2tVesW9jhpQIM8e67urjwcpB
	 qXkjiF1DGZHaSD0OiguW61RHdsMitpQpRj7Ol6H5/8GBJsPZlMjT20eCDJwrMQREa2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAatMc8D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C936606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C936606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAatMc8D
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5552751333so293904366b.3
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:45:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895905; cv=none;
        d=google.com; s=arc-20260327;
        b=d8qwO0mezYhVdDqhh0QprZRPvFnd1bx9x9OIs2RJrTpe/SONgedaHoz98lHnnfH75j
         CGTrWiWE/3VWOBq4PA/opbnhor6deTDCGu4lEWQLc6rXnwy460BN14wqrnwIjwez781J
         AGUr2s6z7yk8Qf/s1ekOynsYGBmtlZ9Q31G5eWVhpyJ0GRPr3lIWBIizVqrqfBblZBeo
         VyY2k4JGxDIEdBq6Nbc3O9SZnePFJoXBgPMw00OwvbfuzPKt9bE4j09dh2dubnOBEKf7
         VIyUexq5gE+taM8nVCTJ98+YcTe64duWDagtxScJnnXaHVefxnKuTzTr/xKYN1ZMOfFi
         leNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5iD+P5JR9loWEAANVU+r7iMb+y538xN1rrrpZC1c82w=;
        fh=oGxteArcjGVpzG5vGt0Elory9nfSyYgfsQVU1PUHsb0=;
        b=GRO0kJUV0xnAcBMDHqzKnCSfdKlAnMEVvV0jJYnMr5XDTEwZKprpZIt47j+SJ6+xaN
         EuNKOwodw4vJqwwWJVD7FiklCUKFNgFIFYcwFa0Ooz0qwr1iBIR7GrC1PiyfdksHp214
         z81AKQdbmIp9mX2e6NPtVmPywj5NFZ+H03ysox6j42TGy32Q7zNXyzNMZN4EWt/fAaV+
         /KQnN59246GLignEnwzJ9HzctGzmGaqy1pHM3QaS+xMV7/lBH3xjW2NBrH8GApGSIm0t
         BauUzSmG0pAdpk4lgbVRRIv/Sa99HsIRNJjYhwdfUh1ED/PI7XwQ2y+R1nAuiHKgFbZ9
         0Srw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895905; x=1797500705; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iD+P5JR9loWEAANVU+r7iMb+y538xN1rrrpZC1c82w=;
        b=aAatMc8DNhHy0ZYib0B7pfZ0SYiFn5v84xOCThdAJNN/uUJLhf2FEjgLnmmMdO/sS0
         cw83/57Al9uZtb7WaVFevjEFO76ALqBnBm/DU4NcAXYKyXuL1Fp+hwVTPtbxSYvmTRSn
         dDCDK3t2lEs4XPV6GQAaDpWa7R5fbysyByVpXIFVZRP10BGNnqrDZmxRdn9lNU+dMOax
         9/LUxfbHRGsv1saodmVZw/W8bBrVZM2F97dH73U2HQIKsaibwjEE4FuT1gjtnpfrgJI/
         j8MIVqBvkptFTWmlXDADqL1fCnUjJOCgcuLhlt3hqPa3rSYVgwhqb7Nw69mySqP73ZG/
         P+JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895905; x=1797500705;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5iD+P5JR9loWEAANVU+r7iMb+y538xN1rrrpZC1c82w=;
        b=nlB+D7Dx6/clXza65VLGwi7yeEpuzlXYm85n3liSGnkAYrmvFo3v24t8OQGnpqY8y2
         zzvcMG9PXfjofxa8xwWrwMhoils69yk9dBeM8Wt2AI+VqLyYv++MVunvNnizCyZewbBk
         Ea/ae27bPL+kmRyWM/GaA2V2FJEXW5QwZbujhi0V4EmE0w6M8F4cL+tGOPtQpY/QFCTW
         Fr+NpHX6u9s6Pig9bibXiym8v0cOWnUe+OR3NJinl9a+2ALKPlyzw3hiLWTQDgfNxhi/
         ktH60cu7/+jTQTjxkrMzGzFBeAPnFc+ez0nwhdb5LNlQunLpRJ7aecBqpTXcQhM2JGO1
         LLLA==
X-Forwarded-Encrypted: i=1; AL+hErEss1VTHjSN38u9180YIGC/4q+IB9xtdVQkGjpuOR/yxCm1EvGwXILojlmSq6USluXZc6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW+Fh022v0s8+/dNH+zK4J8ZGbaze+S87OU600wESQcIpLrFTA
	oYfx0ZySewXMMKZVs4+kuOSaRLSXUjGBNceT0wfFul/2Odp2VlQli4bV1zgJL8/HYuoQCO9YeN0
	OL56HsYIBfdKgBihyP3MoUCAiP8m28X0=
X-Gm-Gg: AZFdTZeB4epKuZ+3QP/jR8POU+YYOGqwjhPWiCJoU0IGd+6Hgt4AcJNc6kOnFXg+ZRQ
	ZvDRAp8B5Q2wzZ8wcmVtguGnbuJqGCw1saqp8TT123nYzMni+ENHG2F9HzVaooklS5twEpzaKx0
	AgiY3TgfO3kV4V6IrJgsGwLllJq2oyXa/MByOflvZDBLzJi/YBkBryjilfMhUR3RSoUXyM+GNW7
	pni88xiTgpi8kYGMBFlUKdNfCNIvc785EgfQE8OUwvG+HWqd0HTPPkHwoLlyL+K3FLVSaxuQQym
	1sm/3sEvyx+X6bcLNG91EIZfeI5X0XM2ItkwFNAPxN5SCw+8MRhlQEoCSFqBsqXZm9Bk0QZ3wmA
	AEQbJXi+UobGUibbib10h2q1W6pis4vKJ+EKNm5Qiw2Im/9u60qRVReCOEA==
X-Received: by 2002:a17:906:4348:b0:c55:8c17:3798 with SMTP id
 a640c23a62f3a-c55965dd926mr294917466b.33.1796895904544; Thu, 10 Dec 2026
 01:45:04 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
 <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com> <58d75ada680f0faacf9f0b81ca28363bcd92940c.1796837344.git.gitgitgadget@gmail.com>
 <xmqqjylhmyie.fsf@gitster.g> <CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com>
In-Reply-To: <CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Thu, 10 Dec 2026 10:44:25 +0100
X-Gm-Features: Aa3M54roz4s4qN9Nf0TvHgnncODyaIRVSNlv6qegoLVXutZRROX40vDbw_yr-Iw
Message-ID: <CAHwyqnVFzgXN3CBuWAg5DJ_+_JWOYxFU6hCYethubQ7hXwbRTQ@mail.gmail.com>
Subject: Re: [PATCH v12 8/8] branch: let --delete-merged remove the worktrees
 of merged branches
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>, "D. Ben Knoble" <ben.knoble@gmail.com>, 
	Phillip Wood <phillip.wood123@gmail.com>, Jasper Mayone <me@jaspermayone.com>, 
	Tuomas Ahola <taahol@utu.fi>
Content-Type: text/plain; charset="UTF-8"

> > Isn't there an alternative way to surface this useful feature (i.e., "I
> > am done with the branch, so retire the worktree that was created for the
> > sole purpose of supporting it") in a command that is more appropriate in
> > the current world order, i.e., "git worktree", or would it make it more
> > cumbersome to use?
>
> Hopefully there is but at the very least, it seems it would require
> proper refactor to take the branch-finding logic from
> --delete-integrated and move it to a shared location so it can be
> called both from "git branch" and "git worktree", it would couple them
> together.

I think it would also make it more cumbersome. Are we talking about adding this?

    git worktree --delete-integrated

Which would then deleted the worktrees belonging to integrated
branches, but then the user would still have to run this afterward:

    git branch --delete-integrated

I see worktrees as an extension of branches. So isn't it logical that
branch operations go only through the portal that is "git branch" ?


Harald
