Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796488348;
	b=q4KDuVc0Ab+eNCxLqjX7qodmV/9K2B1eHGHF4ucelE5LE6MxYcOX8Yjewai3Q8IG4JUL
	 8x8V0utVYH0l5Uxo2YRdBTRqHgnnOWZc2QQM9Bt5DelmUCb1hCtMkCnQbqQBoXxieSue6
	 zNXw/VnhnNScVw2m2ZxyVWlt+WMi5WaYHJzphUByjaswRq52IzYRRrysxz8PTh6IT3w1n
	 NCa0zZhRkeUgSW47yo1QzpawvKq6OWsd21bLTILrTvzmNVZ/zXFpUx/c81EvGRkbqyK+5
	 VD6AQBrUQJjW5IfVc7dZpO9UK+wKDr6zS9uIR44cUWypJGJ+9Axe2we4nqTEZX9J1Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7s2P7B+o2FbeY9tG8XbhJE0oEaSdVCz2Q6bIXtw1Ypc=;
	b=ePsZw6WyzkEGImw+Ekm84B79wQQ6FTZ5f1dq9hXFJE0UrIPsx4oO1E+Noxml03rUCbN1
	 FstuwpTgcpaF6EEy1NEJQermV4bBNdupYUl+21AOpJiyN6s4o5sEcj912x5E/hD4aqg7R
	 xMNm692c8EEJ93rsUgGXk2Egkfr27eG3T2q8MsBsboO9b4GgCsQjYWATaN8pNZNGktvX4
	 6bMffsiZ3MPRA2wAq9HvGy3f2aaapQAOT7BuvYX9n2rFY4OmdImiHGopkPVMWgA1SIOWh
	 4paFzk9gdc7Row0UrCiPpNIciPED4ybwA8weMmG5CNPRSwrSfqIG2HcDKYb9JeqSZCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXml7Z+H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDA4606A31F
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 16:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXml7Z+H
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so2522726a12.1
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 08:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796488347; cv=none;
        d=google.com; s=arc-20260327;
        b=kucLoevaBRt4u/p+esKylE6rXe0+K/9Tu82IrGW/TA0XRA27GXXqIHdzJiyqqtu7dU
         nVWvZN1y24g9E80dCvQ/3/R7t1B4AuudsjnAGuAIkYZ7t8PLLG8at3MbPI6Mvc/uxuxz
         N0tv7kN6ylB/PHGrXSZShZx4bkXQ5YMChO+ap8X4drUskMiPOZH/3W+8YJghWowG3bt6
         kCLEuXcRqouAlMf65FqOSG/IbqmGaaXrfrOuYKp7O7vfW0zuLcB03e2XQ64P0neJdyv3
         yYfN2Hjmrz3r4eHI1pMsdjsgn65T5FW4Iu8sRcbwBfbWB0JqDs1krlNEhjPBSMCs5lZC
         qtTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=7s2P7B+o2FbeY9tG8XbhJE0oEaSdVCz2Q6bIXtw1Ypc=;
        fh=EvyV4gJdX9o6vaLZIfrRhyv820y7J+ob9OE9xpRyVwU=;
        b=pwh707c7qJM3MtrhnkFqAnwRpF6mFP16+ZHJMdNYy5DQeRUklk7cwiBfM38Fxeuzm+
         aGfuIivzNmtJlEFjsnk64JQG9hI7rXpfdYbbdFPlbxhW2/iEnY/QOe1ZvwF1yYja1nbV
         2+2JxGvSY7RlAo8/pQ2oQC5TwFa3Q6GuCO96cnND1Ug8FiflcBQsAJ4jRlrdunHiPo3C
         T3wEwADGDmWJLxy2xTBZP0YFzxoTmFI6PXd7rSzXGQKDLhLuXITf9hmLbeUl1jt51a5P
         rSkysDLx/fARVTEYx0PvY5VqnBbwpqZ60c8P4xw1WW3Gw9zPcgDo+M7Q0NfYa+SHnZaP
         tn2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488347; x=1797093147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7s2P7B+o2FbeY9tG8XbhJE0oEaSdVCz2Q6bIXtw1Ypc=;
        b=hXml7Z+HP990RryN80PfUDXRDCnmqlUZA1J1q5c1rSI88sJR2vZxbLjXzykbqOS7HN
         W7tbu1aTD/6VVxcoIAtVGvPAAtNJB6/3E1x8owCbCm2LSGPVgHeQ2LMfW8R5wB5m7kye
         AeUdz1hq0a7HRwkdYQPb5uUq0YlGQO5X03+oqUASX+yVMDXa4MpCWwocthVE40i3Mjzp
         PxrpW42xBGJ6wsx5SfzycHDBhT4XgQ/j+H7rgiFyDFPztjmq0h5DC5epOlCMthC293O3
         8HlIGn6PebItaIJKpUWRCz1UGAsoHpKtzmvTb6p7w3+vpS9QL5AXormzaJJ/v/3Gdk/F
         trsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488347; x=1797093147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7s2P7B+o2FbeY9tG8XbhJE0oEaSdVCz2Q6bIXtw1Ypc=;
        b=CNGBDm8gkQ7lN5ZXN27RC1DdMdAasMX34jG7S6YVOl9P3JNL/C2OwnxGEu2AMpPjHv
         nUo3JcSEOvFEZkivj81y/XEssdGDDFpxGSMYdeUMh8mNghjQh5cYn3TTXlGY/IUDET4z
         uLGQgE/9/DvsFpbstrSVLjudwD3wHd3bOmMSf8mhih3ktIOpNdGN1IopK3Ysq8b9H5wX
         4sYOBOGaORwhNrjR+tA8pmK8FZARZcDx9plPRA/DAdMg5m322vUyyRqqpwvuPUW4cXk8
         UgweoJ/0wT9LA4YOJCiOT4ocnd7vkdeBrsZNY/UmC4WQab0ySzv7HFP3YFDwwBLsY840
         TIaQ==
X-Gm-Message-State: AB4q+uGC7Uib1cm9E2D5ajLq2NRPDBpFe/A9HkjKB97WMzFfLohkGRXC
	OyrIy0ryATCzd4XUNDzV6Ph7VlaErhLrpGsPiIoSChn6+rYvvVBKNuDg3ErFY+Bdhn8eiHB5fTu
	NYKNXyaRSx21obryN5rUievE6tU+krN4=
X-Gm-Gg: AZFdTZcRvusaLt9BsoRdJxDUKiaiN0ZmVfLpir4uhAS4zM+quwdS9vhhXLUbBim2IBA
	zDsaqOgRyjQ+zBAPUal/qrw1k4n7qvHIarbQ6v5WpKD6TLEgdRrKjauKPCl+0eae6RbR8Fgzpow
	JRLmP4XULtwFXkh5UorAvOPp9GFYXuRyi4wfmKbP/IjmB9cRt7Rv2KbFMNqSFzUSO2AuUjNMYuV
	SL5pDaZOvNgtg17qPsZTMnrPM6jod93wOq5pbVjhKRwaOyKsUGB+ZFst0CUe7adNzboD41ztv9a
	eCOIZJHYw0UcCmeATkUgD/WyOiEYoj8Oxevnb2oazYz/jXU353iKe0Fwho9nMShCOn+zO3vOuyX
	/Fm4WzG+/EAUwpILFet2C9uJQ3ioG76jrdambw3ykS3EMLieexY0NFwG8T5gxDPrwzKbAOg==
X-Received: by 2002:a05:6402:4509:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6bcc16435c2mr3225558a12.15.1796488346482; Sat, 05 Dec 2026
 08:32:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 08:32:25 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 08:32:18 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 5 Dec 2026 08:32:12 -0800
In-Reply-To: <CALnO6CA_wRpOBW=fq9SHA0h2uzdJOcYWiUN7qYesuJTUOnLqMQ@mail.gmail.com>
References: <pull.2349.git.1796455144.gitgitgadget@gmail.com>
 <66bb3de1d1caf138cf04d23bb8e6dcc9238af4a8.1796455144.git.gitgitgadget@gmail.com>
 <CALnO6CA_wRpOBW=fq9SHA0h2uzdJOcYWiUN7qYesuJTUOnLqMQ@mail.gmail.com>
From: Adam <admr0805@gmail.com>
Date: Sat, 5 Dec 2026 08:32:25 -0800
X-Gm-Features: Aa3M54qojUs34_wZSA5Kd97IfO3_6PCUQyisU_H7wVb1-ABRblsyP3-iJKGbpYg
Message-ID: <CAFsvVTVk+w4dbqjfPymgRzwR18n60XUDD08ZieLwCr6R+fuD2A@mail.gmail.com>
Subject: Re: [PATCH 1/2] rm: add --staged and --worktree
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Elijah Newren <newren@gmail.com>, =?UTF-8?B?Tmd1eeG7hW4gVGjDoWkgTmfhu41jIER1eQ==?= <pclouds@gmail.com>, 
	adam torres encarnacion via GitGitGadget <gitgitgadget@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:15 AM D. Ben Knoble <ben.knoble@gmail.com> wrote:
> Mental note: "command runs --option" is not really how our docs talk
> about a command line, is it?

=F0=9F=91=8D

> Hm. Do we really want to lose this limitation? It is more consistent
> to not reject "git rm -W" without "-S", and I suppose we don't risk
> losing data.
>
> I'm just wondering why this existed in the first place---the docs
> blame points to 25dc720077 (Clarify and fix English in "git-rm"
> documentation, 2008-04-16), but that doesn't really explain where the
> limitation came from.

It seems that the original git rm just wasn't designed that way. Most
of the core features were decided in 9f95069beb (git-rm: update to
saner semantics, 2006-12-25) by Junio, and this version of git rm
didn't have a use for -W. But now there's git restore, and adding the
flag gives us the benefit of consistency

Adam
