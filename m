Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798262527;
	b=UEU1yWwubbzFynXkpy/auEH/qesVIU3WkkHQ4mbjtFeA8YEtOtE4yw9IPJGmJ/uEuq3Z
	 ho5OQ7uS42QG9ACqVwilKB4+4gqNs4kJG8xGv726MAX3CZrLnZN2NaoVZC/dULkqMUScf
	 A5msAlxSUQXJdmNmTjXz/Vk3MLe+pW7AJx3DKIduDMRPt5P0FCO/9yJ1iLGYILdygA4AS
	 Txxn8SwA2K2xLEBxcr3Ogmqez16/6ChAxxEQm/vO73P0vzOYzL4zc73aOe5qu2R7gwIOp
	 FL1ccUMpxXoFGlOm2qwF1xm8d3B9juzG9AFJ4jbkEvaglplW0gr7NO67In/q+ngUQhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=O6B4/A5cmokr52Y3NIdQyHxn5t6V8qmbf3yLm8mXLM0=;
	b=JWCnGo7fuqXnqUZRTIT+Zju3Ds/nHQUJvvVp2Mb72Nm36HD+JlSACHccuwys4ISj/tAS
	 JurxcPOsSqsj437EUfb6V1IJXGVj5GUyicTA3Ykkm7eVzc63neO/3EdhQI1z9g/+i9Vcm
	 g4FepE3rHboIw8k6EqIbIYUaifu2oebO+3ySi6E/gd5hmynlCgOvZSGmWCc0oLtONIeG8
	 IDbFLV9UW0QAASYnwUAfppXMBG2U6Ip7nnN5OwAA9MActdRwk0kzqHkuTZ3qnExWEwfrK
	 aY8R7u6eOmrSEPnWxXIoIM4vQTFBuCi1qZqE7jttS2xDaux9cAv0VXMhd9+rdXab/+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9D9Hyv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77682606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 05:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77682606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9D9Hyv0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso7078157eec.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:22:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798262526; cv=none;
        d=google.com; s=arc-20260327;
        b=dQIOArpgld5XXBN+sUmBSe0y55HE3cijOVL+yatjkwxCBMFDOJeCSqSt2Z9PWAcpEy
         vWx7voN7DT49gaIFRrIjrH/OIamS3LlQbvG37vl9czpneoCCMPPscSO32gfqUSmybC65
         7W5xmLzbEvKne0DxTghQr5V6HUUiBEQhMs1WEoKRvd76Um1dp6IemT6ygs+3HaS7ZJRm
         VUH3Syvzqo8sFvzrEwxF17LGvkVqlnloq0Ruo103fuq32Ugwl9QzE7NKlV7Au4v82d7i
         FOhfU924bJqtzNHnP+Fp+V41XqZPMXtW4Yk22JWYA7xiTiSIptzpQwJxp4DOSW237cFT
         xPmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O6B4/A5cmokr52Y3NIdQyHxn5t6V8qmbf3yLm8mXLM0=;
        fh=imm1zDTLEL65CFUJQjYuVzfd6tcraf0hcPfYni7jKZs=;
        b=FUnFoLW6y9svcNZ4fzabthBuWqSCmPU62qinnsH7UUct6POgLEwzQkptOOX5dbpgoK
         oTY8ZuzZ3AsXMNubQdksgYqvhp67VF4HRq8sxRtS2zC6jmyRl11e+PO7Xq1LxgNN2kad
         7qPa87ivtuQiGXz2cfbDUfSKA3n1kD1LUi1iZR4JKXSlMrWWXGdQN3uJcNEhHvP2vKax
         aHmAOyHphWT4WM68OwG03ujQ/wutzxwgSO9fRj7stBxR0Ku/dBb4ZZUeZrZOeZfZuBXK
         jQ5pOg44xU7tJsZrFIEiorz47+n/WvxqZB7xnLcgnOgsL1I4i1Qy9GfPgzCsBP9Rpt7w
         tYpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262526; x=1798867326; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6B4/A5cmokr52Y3NIdQyHxn5t6V8qmbf3yLm8mXLM0=;
        b=m9D9Hyv0jsIsKZ4bQbgrZkmL2k2bWCM+yqwEEKz1uXg4CMMlH7WgeWeg3Nw7x5kR2d
         TytwnIn7fZ7coDcC8k9IsQ7galwCGCnhqe8xnW+b0T55zzOLIc4fsGUI29s7rKW9pZmA
         9KAYxtzcZv04qT+zsO/66LCK5/7CHiLFBbrJxVaKBjXUOOfVeEXDpLOIFq0m1iuBBwHa
         vWauAYllylYhrYLddWTVSq0nI3vorwoUS1efalSDDlne4eCoGi1uebpatuLfqldAK+/R
         Owq1FGovE/vnYmRYHc5WMF3r4ynY589GCzo6dDb1QBtgd3FCn7wU2uItcdPMkZhUwNLr
         nbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262526; x=1798867326;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O6B4/A5cmokr52Y3NIdQyHxn5t6V8qmbf3yLm8mXLM0=;
        b=0/KznzT2Ec6nuUgptTO5+nrCrl+SNBp15WVlVotRIP8s8pntCfZMVjnmvvX+C8S4DQ
         xoyGb1irzRq6vR4Sf2+fuxBtlAjM/cXioj2TISEvE5sVZLYxa/NgPOtLcez71kkFDN0A
         /c2Hgj/loNc3P+D85vyQCEfMUDe0nIGepcoqFirlUlkbWuDEKIoRSBa9ZDOCBowA5Ai2
         hNJpQ5DaavAPHqwcQ5SvR+s7exJX+QU0xh1sVCabjdU+fhL2TnLXxOm1UKr16qFWPDdG
         qYJ1eX9nWP5boGQ+zGSr3NKB4MR7wUQ04PONLFJj+1wYYuOnPT6hbWNCcjDhN2pU4IJF
         +z4Q==
X-Gm-Message-State: AB4q+uHwcHlNpYmSzlng+7+XxtaQNt6IS675u4q731L/5hELBKJexHFK
	hq7DVdV9DMtIVM8cnX3ncYRpBIUP14modKzjZTO+6d+AE9TZN24nQdyLCOZmRz6/tJGVbigPkWt
	S0xlzc8wIIFwk80/uxfYm2gAUlW1EX3VgD5iA
X-Gm-Gg: AZFdTZdIHHK0DXuxHYu8ZfrJ+NvbUu6ROlz8K+Ow6zhg0GWME4fAHR2lLR3wn7R/PwN
	NJF9PJ3xyTGlJba3u7OBEYd45h48PwOVfw9Yzh4vkgXUhByehv4J7L1w19rNhdzSayiV2OU5c7g
	UzBDMuJLNx2QNUNYV36DzC0vo2l0ONdPdbGkgVmZZQRBX0LKprzN1W1575WZ2k75aMd0cMAINZE
	066H5cXLj8dvYjEIUpoaMsBOS4rsZJyIBEnoEjt9bK8wmdQL+WuQQUrT80H+/2BIriQIhE29f2m
	dnXDz3KrP5MsHIz5CpcFABl2YgqLXZ1smnocS8MBuCiiN4znDqRfEq7kMKeZTdU4JTfJ09TVmMB
	P1toseyEdANLORfnIHaT9sRRYpC/Be0vUok/ce0X9YtjlLUFI+aacfMHynYZqHJ5TZ+P5W/Hvh2
	iAo2+j9/ToZlVQXraPja/cPN4mwgv9MKKWjpE/3N57m1VGYFeN0WQASULIeRgD2z4eE6EKOg==
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38b27880f0dmr18456958eec.31.1798262526274; Fri, 25 Dec 2026
 21:22:06 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
 <6b2ff2f29ff01aa2968432be9a262a471f4855df.1798255732.git.gitgitgadget@gmail.com>
 <20261226050412.88941-1-agab0323@gmail.com> <CACTEQEnV7cWQcHuAktC5HSUNTeoDk+=e+gUBguOPkvSM882eUQ@mail.gmail.com>
 <CACTEQEnNKHjDQgaHFmhDnp+68XDdK40-22dYqeDEh3xYE-V9ug@mail.gmail.com>
In-Reply-To: <CACTEQEnNKHjDQgaHFmhDnp+68XDdK40-22dYqeDEh3xYE-V9ug@mail.gmail.com>
From: Sumit Kumar <sumitkanpur2005@gmail.com>
Date: Sat, 26 Dec 2026 10:51:54 +0530
X-Gm-Features: Aa3M54q1VJibIVj-Pdx6gmjZiAy6I2qOb-InKnbSNTyZdtdloj6mu8ZxnMjGix0
Message-ID: <CACTEQEmCQMM4nVzNvVuD5RZEzRS+Jb5XUkJ73kAp5F+iU+hkmw@mail.gmail.com>
Subject: Re: [PATCH 1/4] add-patch: use Q_() for the split hunk count
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org, Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"

Hi Abhishek,

Thank you for letting me know, and sorry for the overlap. I did not
see your patch before sending mine. I will drop the add-patch change
from my next version and keep the other three.

I will take a look at your v2 and send a review.

Thanks,
Sumit
