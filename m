Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922631;
	b=GCQWTbBvZzC12+8CEYFBW7dAKjBZgT/qRDpBXNVHVld4R2+hnOVb2RKetyJ5YmwjyrE1
	 vb/NPCliDyXXm0n15jIYFlLc4DOKboxpQNlOMacrNamw2ORojzciG3N9094PeAiJaA2K+
	 UB9RZd6TBQNjsVvo7NyT5pw9I9go89tCHb2lQIZGSRouKL2/fuZwJI+cHnwq1NvE1mECV
	 Mq2ReroTrJTPsbNLuxJ2/2FV3ijHi1pLgc/5Zw6pqX+yxdx0yDY6VR111THO55jlQC/9J
	 wAJamVQxf+zXvPDcXUqFKjdaPRwP64dHt1/PD38BYSORI3XcOGuP4LJjR2b4sicxakA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jQtxev8T+0MAgYj83mKMUYvIZTF51kk4N3QCgYwd1TQ=;
	b=vT6sAWRMPGOimRwmCr+oQwtorV/H20JydiJloAZ6UQ7K9/fBzXOG8H5Ux1Att5VoHqur
	 RNOyIc9Lb91cWD1HqQjdFY+gAQEnGJwMvIJ8vMP2dqSOe7p+gizA9aPxKb9hy0mGf4cHc
	 /8EhznzHnhXlXtuqdTF+uFu2z6wtnasM2JrjNUlMCA52yelTeMyLhaTy2leGUuXPTazSC
	 KDhmWGe+mr7s8BL2ZacuBp8OC4LzesVz/OuYCOjgZn4zT3v4WkssSe1GweJ+c3ew41lCW
	 fqfUUZlXU2NKZKlCZt93W1MXAe5L0PC2JSeA66xY9KIZF7F0WNH0nUCQekG5banpazA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0gi2rrD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D50606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0gi2rrD
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso325062e87.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:57:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797922629; cv=none;
        d=google.com; s=arc-20260327;
        b=IKWCEq9OkQPrQvzVXESMPKw0bujOW8kf4IHHBwqipLijlLp6hsm9NgUMIJB2SqGYsn
         8c4fE99Et4Dijkf+wLhk/WS64V/QjJxIH2Oz6XHK3g91HFOdlhwZMY2oolf3w+C55jC4
         frhFoP+sWr9ABhq2rbgghKh02tz9QBCpO3c704T2yRCQ/fRqCjaOLBCFqSo9xOvobeQB
         TFcQjTO9yd7UyYUmAnqQ0h7dBBNhr5MamYy92OF/Xlakaf2gK5TA3Enk5p8CfPILvatD
         SYUR2fV0YWOTVMsOxbX7g+9xVgbh5FQuFjj3b2oNcAskivno3uSdB5txy4WBpjwMTq6y
         Ru9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jQtxev8T+0MAgYj83mKMUYvIZTF51kk4N3QCgYwd1TQ=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=Y+aal77cd08FizfyhjEq6ofXz0TmD0IMBQ6gdCINtY23d0MNve36WMrKlqJVsPO6V9
         pesmXHvqdvm2MZAOSRuTHLstshoJDIK+81LyvdZ7wa6Jg1RTsDnnixR3bL3a4Moe5haw
         WFT/LD/SPzgh28pTuLcSBe7pZCn50JCzLjVDMfbwFX0/sQvCD77E43W8YdjYArcw6EhX
         8o899E3Z5awwoTE7G3/yKnEkTeFuljU3V+2V7vDpZu6GTz5xSVu1Yuclcb+PBS6IDQVM
         Qk71th1evOArgUD0nnPcUVY7BnRWO9gVvDUh0qotHn4roGCDlGXkugIcxmukItVnB8IE
         5c9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797922629; x=1798527429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQtxev8T+0MAgYj83mKMUYvIZTF51kk4N3QCgYwd1TQ=;
        b=h0gi2rrDcfLTFS5TEpeJlP8BbxtmWh1eAyes/y6c93BZJZZ35n7m+J5P3OR7jCE8Qx
         gCmEY6CM++tl6bcxdJRXXiY/gwLfHqm3qPF/ZM55rk9i8XRSAT+vw9RvXjO9ut0Ag7DV
         fDNsG2OKH4ighWvoC3yNiqphCdQgjqp2HgdnyYz+o156xJuiRcCJZrpovonjjfvTn2LW
         134nEiWaPiet93PqfDYQynvmzq+cilxpPha7SyOWQ6t8AbRFfwpqeJITEuyhro8i9lCk
         VMijh5VXLNobEUZ+xls+HJ4Dvd6iKqyAQN+c3s7LLD2ktzmS4LCX8daz8fNWbIiK3igh
         l0ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922629; x=1798527429;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQtxev8T+0MAgYj83mKMUYvIZTF51kk4N3QCgYwd1TQ=;
        b=qjCjWPsKyZpJ7FTJoJbdoFFwmlUddxFlJg2J3Q2ZxkHqZCzvbUK9ogE6xQlxCejhOV
         UbKz+IvvallsN9wJ5exzCGaliMFAXBD5riww8l7iSJYoREL5koGZT/XM54rVXWOCcl7E
         z4YAHCU0B6DPbkXEvVYFlp2n5pm3SHUPqUbLXdhzpDpoJxdPq8i1OqZ2I6jMG0+kDlFM
         C9Dy/xrNySUbMAKGlnsMYLgFPtdlP7ZO/+pfTCtBKWeMBnUeeUFtseIZOppe/HVRyXn0
         vD80fH9VpKvZqZ8nhpbYmaRN6dc9SKtuCiKvUPID18jk/yMQQeadmsZ4KhcvQn5qfSGL
         vn8g==
X-Gm-Message-State: AB4q+uHlVkYp/IxD0pvqCzzShZFEjfQWo031dj+QvVE9Fpm0SId3Ur+T
	MfiwZiaETYaH27X13ctfso/EZ6TaJy94OQ3QH1WFQ9SM21Lbqj/zQ+Tx86+RH6yZ0xW2tBU2xsE
	7hdcYGnd93EE96Lf6udvN7m4S9xcnP9yQQMr+
X-Gm-Gg: AZFdTZcVXfxZc47ThonHql3BWhYmNh3+uvAX2qffl7PLUeaHbKciLvUYK9FtSTEtjhq
	aPdd5UPz0hBdVabhAw4dnXM3twd2NHGt+rnHEnCqi+1/paq//Zi77lrCCXlV4MSnp0rYaNE5TXG
	sqBOtc/7SbJ0ljsW1HLuvlOQUhkPrJbMFtc94oGdxVMxwxTdluVKYhvec8G5ggFMZfzwdwgGimQ
	7y3PHxf9SoBgXdSZIwv19dA1WCMRxSAwmZp0XMt4AoiiRNcQ0GblksQnUMFTJtCJ6i2W/uHXAD5
	hnbye7wCN8MtHXy6UL9mgCy2KUl0ljXraFm7xutvQcXYvSbVapJsVxuwQojzTpIqZc9ahJLGf+3
	fz/eyp7e7lYzF7Accnxky2Fpo1ibt1vV3W6rgHWfKagZ3PXeSbyZfG+tEgQMxrx5MUexdeU9xpB
	K5OuEZlpBsWLM3VxhU9L1SaunmnukhQ7eCgLCRSKEZxW1cdriO
X-Received: by 2002:a05:6512:1192:b0:5c5:8b09:7db2 with SMTP id
 2adb3069b0e04-5c5a3d02025mr253333e87.11.1797922629007; Mon, 21 Dec 2026
 22:57:09 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222063429.74690-3-divyanshuchandra9027@gmail.com> <CAHdrLsG3UmohsQFiamye4HRuOSJBtfu=d1Zw6v0TApQgv3KZ9w@mail.gmail.com>
In-Reply-To: <CAHdrLsG3UmohsQFiamye4HRuOSJBtfu=d1Zw6v0TApQgv3KZ9w@mail.gmail.com>
From: Divyanshu <divyanshuchandra9027@gmail.com>
Date: Tue, 22 Dec 2026 12:26:57 +0530
X-Gm-Features: Aa3M54rlmcBNG-b_PSbJKZ2e2NKuAYuj_zgj53wKlniFmIl1ee4MKQT7Gc2MdPM
Message-ID: <CAHdrLsFLHZ2khvuEHRMv2Z9D2wxC45qQtKSFHNkyqJ0ikj5ZYQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] t/lib-submodule-update.sh: use test_path_is_missing
 instead of ! test -e
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Junio,

A quick note on this patch: I accidentally left a blank line between
the "Suggested-by:" and "Signed-off-by:" trailers. Could you drop it
while applying? I'm happy to send a v3 if you prefer.

Thanks,
Divyanshu


On Tue, Dec 22, 2026 at 12:20=E2=80=AFPM Divyanshu
<divyanshuchandra9027@gmail.com> wrote:
>
> Hi Junio,
>
> A quick note on this patch: I accidentally left a blank line between
> the "Suggested-by:" and "Signed-off-by:" trailers. Could you drop it
> while applying? I'm happy to send a v3 if you prefer.
>
> Thanks,
> Divyanshu
>
> On Tue, Dec 22, 2026 12:06 PM, Divyanshu Chandra <divyanshuchandra9027@gm=
ail.com> wrote:
>>
>> The two standalone "! test -e sub1" assertions fail silently when the
>> removed submodule path still exists. Replace them with
>> "test_path_is_missing sub1" so that failures report the unexpected path
>> via "ls -ld".
>>
>> Suggested-by: Junio C Hamano <gitster@pobox.com>
>>
>> Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
>> ---
>>  t/lib-submodule-update.sh | 4 ++--
>>  1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/t/lib-submodule-update.sh b/t/lib-submodule-update.sh
>> index 81ed8790c1..4046fc605b 100644
>> --- a/t/lib-submodule-update.sh
>> +++ b/t/lib-submodule-update.sh
>> @@ -741,7 +741,7 @@ test_submodule_recursing_with_args_common () {
>>                         git branch -t remove_sub1 origin/remove_sub1 &&
>>                         $command remove_sub1 &&
>>                         test_superproject_content origin/remove_sub1 &&
>> -                       ! test -e sub1 &&
>> +                       test_path_is_missing sub1 &&
>>                         test_must_fail git config -f .git/modules/sub1/c=
onfig core.worktree
>>                 )
>>         '
>> @@ -756,7 +756,7 @@ test_submodule_recursing_with_args_common () {
>>                         rm -rf .git/modules &&
>>                         $command remove_sub1 &&
>>                         test_superproject_content origin/remove_sub1 &&
>> -                       ! test -e sub1 &&
>> +                       test_path_is_missing sub1 &&
>>                         test_git_directory_exists sub1
>>                 )
>>         '
>> --
>> 2.53.0
>>
