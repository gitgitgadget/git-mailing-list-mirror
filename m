Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297693;
	b=pRDjtZzRlOJ+x7zOg1tTGUPdbyaqQjgKHM2JMUcLzdxcG5EEz9OwTdGLoDNMYYL/sW+d
	 n+Pal7qJ9eiifMW8uTGE0V/9X1n765FMWGsOiuaVaZYezezBd3SgcadYcv1J/ohYufmP5
	 JMzIg0dJOljP5Ft0kH1gT5p4yr/XEdgq3uWqA8ymq+iysTmXccIar9VMgpE/qfjy5TKrk
	 6P8mWvGZ60Uq8GxngVSQVXE3QevF57hJ5b7N0sP3kzUA1DzoTc3gYKYdxkQ7XbyKi59iX
	 5lALybwA2Mz81Lvmz1Db9RSYW0WvQfkn5x+r0y3Te3YA2OosuJrsqeKS8LtTZ04G4sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JfUc97vIhb/sNgesl/EWBcJHEoC1s8tWzwDyKD2NBKA=;
	b=c+xFdANkY/BNI1Ls3XKbqvp8o6B4yDkjFmRy68wuX3K2GDRK2hQ2B9NtL9v7G3R5c3BR
	 V/rvjK1EluKbyU0K4FZPEctzd9N5YoplGYOT4I14++a5X7Q3ROFFM26D8Tjh3qO2XZOsh
	 Ljuxj42G3pkxLTp1siGGxc131JUd53v3J0fjqwkJgWc1E2mEGgwpyKqXRWEWSPjqRhN+E
	 HnvauFtD30B18mDS35TblK7uu3jbAAXnKUm+/+yg6K9VTJND0BDDu18EZ15r+kQdzR84o
	 6p1xldLey/gyziPPEHiZMRd9Qps3HqDh0zF1CzUJPsPlDEAo+arwT0Ek9soh0bwGA4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDuVCh5h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97055606A322
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 11:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97055606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDuVCh5h
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b30ed75a1so8159448eaf.0
        for <git@vger.kernel.org>; Thu, 03 Dec 2026 03:34:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297691; cv=none;
        d=google.com; s=arc-20260327;
        b=SGIrqeB/tLgioNXC2gAwFcn1VEYVgpMpMAd5URQNd9vLmRCIJWehMF1aOkl7K5Yvr/
         hhpObAjabltnfbcl7gJlN/iLtwOEgFZ6yN0q2CHmD6owrn5LInTcOTe7aBJTB7od3LVX
         /UWKm+Y4ulXO9Az1wddCAnS3lMNSHp/sqxpb84wfnSrXqaNTqzjfJgg1ZjrZKqeh19+A
         HXs5PT07RlBp0M/G4Wl+agupew9/Gi9Zh/LYSidZ3+TsTOrFyNsurAkPZIGoUGeEX5lS
         uVQjf6VVAnujuSRW+t6PeHEZb1fCdFk14HiaEsz/6bMgPwgvt9d+y/MLqEH40pGLBmts
         fzQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JfUc97vIhb/sNgesl/EWBcJHEoC1s8tWzwDyKD2NBKA=;
        fh=ghvhJdhpuV5XBwoVpiT9k/+amUO3UTL86O4CjssfpuY=;
        b=Elib7y7K7R6D9QpjbYnO785LrFQu5Mil7eYbwvpt1DPDAi5xjy0sasN/JLvDgooIlE
         h7FWbN+xjcmFFAuDSsJaBZ/vuD5Gw0B9e9LG/6fEbaxjiZF+pIopjJOsNI/6zlX7jNNP
         kBVOHLmOF3NLPRSEiuwtcXRLxbzSU2fJ9ASIZ5z7zO5lcFGguaatWmdUkk0+gzdMyN3z
         xMx6OR0EHLaJncWkiZfH2sQVom7qMmpoNUjfwPjHkDWCdAN2fsSAKaOs29Gcpqy3oOME
         jS+1k+ChpfQMM3He464jRijOglKnIa+GslEC9fTS6tegvEE5lWsmV+KUtbXteF8EKL1C
         XpbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297691; x=1796902491; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfUc97vIhb/sNgesl/EWBcJHEoC1s8tWzwDyKD2NBKA=;
        b=YDuVCh5hbiO3JWlZyk+dPaR0pM0Zf5jXxM+f8pRyo3Z+KeJDIuRWjm8kP2GMa6KRvp
         uwfpoOJVTStinkQ18907IyRATbWoZcMGLyydlXgDHkYLUobvZcPOMzdsjfBmCfPZBiLh
         czP44p1AOa9BrI4p5GLFlU2wEDBu92uHCiMcUVfFuGzhT6DDgXiQIdl2XgtitXl6WUqH
         i4RzYbDLzlI12mJUcnHEmuce2OwUaS2vr4hfQ1ZwHO1cAhusgEIsSXCu3z7/pfYETru1
         H/PDrY9LzhbKZhrtJOoce8QGeayRxIJtRtferr1SyxZX6DXhD0/xWqBihpt6zQAleTJZ
         jG8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297691; x=1796902491;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JfUc97vIhb/sNgesl/EWBcJHEoC1s8tWzwDyKD2NBKA=;
        b=TOl/lRDJ+UnctHpcKnFE04JlZJ/Y/mqbR0mcx5CCb3YZIld4YZJGvBGjICnrqbLlQF
         WVUPNe96PcE2fTnnAd4VMy9jF4umABuejOJA8FHRBCpF4OvLh4bQtIOyS6d7vo6uZFFX
         yKD2mC2TPUA0N60LpuFmtA8i3IPrPXVmRKBOtt34Z4SF+GxV1ZnlV0VZd4Gex+G7PSDP
         r7POzWnIxAI3mSJXBURK7s0p+p8fbPefYtpn3qS9v8TUjBI6EjjqjP1e2FeCiAakIh+3
         GRfb6SbWSyAqRTR/wDOOSBR71XGX5hxtRc/iVGhyUWPAFCk1EAmYg6We2cULLIuyXEYC
         BK+A==
X-Gm-Message-State: APuU4Z+rXf8M9xI1FQ94S5IFFWJNk0hj46GxEYAs0AU6/7UDzw2isW03
	/DVnbWv14CSGC6LiaVc4YsFyfduoXRKbh3NHPCZL4dYbRlijluABuVHxuG+qiBOSM3QAOubWmkl
	02N5lRACaFUBMJK9oqpUyU+W7kxtsj50=
X-Gm-Gg: AZFdTZeKh6JMYh1zk+h+2+m3lovyuD1EN5rT6XAP1ufh2nKHTHfEyr9NXkG6IhrC25N
	SkH59Xk53F4EJmKElfFyuZuf1tlf9/VpCD5783wFlfd0EWBlNwO5Z94jZieyDQc35HDiy9ILKVV
	14QskkUfJh40QVFF4JvnA3+K8dx9enZNPMAzdOBhrc8JHRe43udVIRf15eajmaU3UBVnMdauiW+
	H3zxRO1aErJ+W7ZBLitRDfBxBnSVmgyujC4G8sFVEs0Eeybv+dq8w1g+L20ybmiqV73hvNWsJNJ
	nfcGMA9XEWRrIZmqWwPZhne08U6An21SwezWNRzcJjti4ulq8/GEg49FIscOMDtZ3R7FNjrieOq
	4hzfUQuFLWtAu6mtgBvkPv7qMzcaBcQsYfVJH6ibcxjFr1yvQSRc3/Lp9zJTLqbXBmKlE3yFwv8
	lLz+aN1bafsQsbzyTLN4PHXSJrdDLY5C3czTXq34fu0PFFI9gJgSXMXA==
X-Received: by 2002:a05:6820:2402:b0:713:e404:a96c with SMTP id
 006d021491bc7-71b39484c9fmr29467451eaf.43.1796297691596; Thu, 03 Dec 2026
 03:34:51 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAQS9U+Ht3x=V3e1XJT9V120Tj5jCuCMTrxTnZyzTpsg-G9uBQ@mail.gmail.com>
 <CAKrRMNpHHHHw3goFMwLKF2GRzQefcXJaXZcjY6yz_7QdbgJ_cA@mail.gmail.com>
 <CAAQS9U+76TGukWp+AMWN9CY_tU9kD_3Wzq9k7PzLnUqAd8SuhQ@mail.gmail.com>
 <CAKrRMNo2wMmoQY0Cy9q3DgwUuTTZEFBm2un2Ut-F1LFneBoRWw@mail.gmail.com> <CAAQS9ULv+87_x3AjWkKyucvr=3UDbW28tuStu2ncYnjTGQVmOw@mail.gmail.com>
In-Reply-To: <CAAQS9ULv+87_x3AjWkKyucvr=3UDbW28tuStu2ncYnjTGQVmOw@mail.gmail.com>
From: Tanga Joris <tangajoris@gmail.com>
Date: Thu, 3 Dec 2026 14:34:15 +0300
X-Gm-Features: Aa3M54ojmP-_tl77m8DgwO4AMzOg-7JWnIJrevstTObrSEZQV7jDID5ptXQ9kEU
Message-ID: <CAKrRMNoFAjLei3+rDPT4TDEYu+bhHdSsFUtn95OdfkCmb9=ywA@mail.gmail.com>
Subject: Re: User-initiated recovery for stale index.lock
To: Steve <steves.sk@gmail.com>
Cc: Git Community <git@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Steve,

On Thu, 3 Dec 2026 at 02:28, Steve <steves.sk@gmail.com> wrote:
> That only happens when the lock is removed by hand. The command would
> remove both files, after a short wait for a command that has just
> taken the lock but not yet written its PID file.

The old PID file can already be there before anyone runs the command.
Before Git 2.54, Git's own error message told users to remove index.lock
by hand. Once someone does that, every Git process that takes the lock
runs without its own PID file, and the short wait isn't helpful, because that
process never writes one.

The command could catch this by checking if the PID file is older
than index.lock, since Git writes the PID file right after it takes
the lock.

> Could it store the hostname, like gc.pid does?

I think it could, and it's not a new idea. Torsten asked for the
hostname when the PID file was first sent [1], and the file was kept
as "pid <value>" so that more fields could be added later [2].

gc.pid already does this. It stores the hostname next to the PID, and
if the gc is running on another machine, it doesn't check the PID and
treats it as still running.

[1] https://lore.kernel.org/git/20251203194809.GA13919@tb-raspi4/
[2] https://lore.kernel.org/git/pull.2011.v2.git.1765997966593.gitgitgadget@gmail.com/

Thanks,
Tanga
