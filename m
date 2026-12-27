Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798357072;
	b=YtERGkY+2F+bT3rfWlkj5dss0vS1bAJP4RBxsyi2LfTVYWJP+7BKzFHRDzUFwjP6fhOB
	 Je4lWV7Ud34wC7t8NgIbPo4Por1kJrq8rloBnHc+ITd6292ykorDyz7Cqp+rkOLdQqUHK
	 AerfXhz0SDSnIGOOw4fblASy6uErs0L4m8BUv4dcOFlVN1pDhDWdjZL3gI8qFVUfcXqlJ
	 t7YsvalNNJzHgcfUvq2mafpa7i2MvOcyFncUOtlCQSLaQ079ZnmNDut1Gc7DLNZO/xJIT
	 2pcCR/IQEZ/gIt+kulupwC0C+d8B5bm/dE/M862+pnnXwdDAKx5MPV6UeMvud+kimWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=7BwGPSUUacUYxl/7eIkleO6mMXoNvpDvqNakW26s/KM=;
	b=b/xEk0xtY5nvrNGiJWAdfg4Fsui7OXwz5lYxxHjxpgam0OpnDJjm5OYMLZ/cknKtxS+i
	 0vPwkNIxtioPWGqy8/r/PW8hYu4xoeXzApsw+xKHAz26jkLtXpMpN3DJLHSGq09efjhOO
	 VQfYA/On9eUu781mFzJGfEe6XyQmrZKypj+R14gvKUej6DWc2pHsOS+GPDmMNKqcE0mug
	 /ua6qKfD1Gs5wWwnQU8D0SjE7QVbnuFM+5seciHhEws9LKE3vyRBKYoFfXm9C2lk2rYft
	 bnbX/jydMp+pc+abAnsbSsAC5q0A0BMdrKHPR/lYNk7UsPQZouD78GD5RRyeIZvZHzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tC00tUn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76922606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 07:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76922606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tC00tUn1
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c5ed6aeaso2658336e87.2
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 23:37:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798357070; cv=none;
        d=google.com; s=arc-20260327;
        b=eNp2nCdJqTjioPW3y6V62xoFtYkXa4VsxAiPVxGriPss7D6LHlWidd4iH6U51OmVRJ
         AOdAq6xR/OZ9NIfoZDw8Dt46vTJ/5PprekyxSQkp1iaWHG1nWOUSFvuH0naWoFF41iOA
         NFiMyzsvj6+4XCLMK5noFTCBL5AB7gQrTOXI7uRbK/S7DIlZOb5lUoAVOHrnFiSAPLln
         s79LR3GNPOnQ6lJdNjegeslpZ0LsW99gk3IEtg3mjCbeyVx4CB8aygA5VQOrZbm71upk
         p2NiTqcMc/SlKMsra8Sf2cX5mIynJ/67DWdjAywuMN8SHg/+ffsSQaPi0xSOsfIenzNb
         P7EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7BwGPSUUacUYxl/7eIkleO6mMXoNvpDvqNakW26s/KM=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=DseA5dqBU8uFT93rg1pgYppemOPDFXWJ3I2zLjeBc+DvoyAw2N/r2D0JAzhcL33rDW
         0v/w3CrYjlGtIXGEI4YVDip+TGrO+Ppn5G7BSye1ufe25RpV2iMmgZGlnJuucah2WW0B
         tS6+bYOu1BaaJv0OJU2R9ws7UIOe1OMeCV94OH3V6VGsrhbsrSsB9byw0Z0YdYd/rSn+
         wSCmm5l/m5nBVtIb5R1w4GBC4xUTlI0eaRHsSQdcJuVL/hNJF4OepqyoTzRhoSoNgXBQ
         zigfWUspyIs5I1ru5aQGsi3fmul28VO9YcmmSfqu52Yt6VnXmVmBAvC9sqNu/St+mHUD
         tSFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357070; x=1798961870; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7BwGPSUUacUYxl/7eIkleO6mMXoNvpDvqNakW26s/KM=;
        b=tC00tUn1/Tj1S6CJiKMyRmP86juo0Sn/xs15O4Z+sSF17j/JaRrMTcnlER0R4uIzMq
         MJostZhB7BbA8P6Q4gvhZH9XYfKyezT06KikCWSggK/10u+xAxOpYOD8BiX8mQ3HLLWz
         3PtsC9dlpJmN6RVSo7dNQ0CqWsNanHXpoiaVWE22Raf59cGpPrGoV7l6LM6UxogxxPXs
         8P7N6GJHR6TJRGgFDaiMdddNonncjhtna6CcwzXujyihKl6Pg33HQVEnWc6upd0zlaUm
         rpoH878nnlwdno0ev+3bMfEZntT0xHfroMPy651NvCnVUdFCrN6XYv8EPg+3smvnh/DV
         CYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357070; x=1798961870;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BwGPSUUacUYxl/7eIkleO6mMXoNvpDvqNakW26s/KM=;
        b=ABlJrMpdkEAlL915ci+9GeVkbONk6zo/4mBrqffwAKpcwsy7q/FmH7la6C3vIObZAC
         uuwzvryQkmAKbPlzI+NOIoAXUgPq37SyJcglJi+jeVE4TpPW+4wQdWy1Fra+kAwJC0GS
         FyzhSWWzMVmjXR6EB+LL9Pkk02ll5AxXGqGQo4hHrRM2++7uv6F+YIxBibAHr2oUfy+a
         XUJE1PMUEp5H6dLEmm33ae3SXtgvpLN808+kTNZkB5Xa0DI3r7Bbm+biKG+SAcEXJzZJ
         sX1QpJee0mk/Rdts4XIK2PoYbjxKVRcZLMuVbSpd5+o+hoz5p7Wge+hRptGv2f+Hxaoz
         smUw==
X-Gm-Message-State: AB4q+uHnd7Fm4GM8jvHtRgkxzQY0Cz7Z34MQCX5r88Juop4mq7DNDeB/
	CTOHffREfnZDo/aOk+jeRKi1nnZr36yU827CPBEMkM9tUwKyA3SM+jfBd8LDbVHTW+kkkry1Jqh
	eZUFBpU61buyPwISf1p5LrGqURDEx8W9N00jE
X-Gm-Gg: AZFdTZcdzzdZWg8guSaV1yGLkGf+LMZBJIaH72WZvnkEqo2F6FrjUuZrW5COzDXcfe/
	4x7mWOwS8BWlQNfqspZKHQ9czSD7ZKklncVXOv5r1gJt9pPhNI9K/bgDZKQfiyk2weqEWEE6gyp
	IRBPThr60245pLvxWQiBSNcwUM7Klf99AX890udfO/dAyc87YfzDtGuMleWB+GZuk18aZzTHfw6
	AgLjfJmnYEDMEzqQDFl2//JhLCKKT/VQcpRwN3Q99uGAOHn75HtamZXi/l+bXh1ggTcg1RMdqno
	PyuuQczgm7yrQLSG3eAQ+BYGF0fRFAzk28KqAU/OaLrAEg/LA17J/dMpMGPsPzwUhmAg4VVU0GE
	UAhrqWlqjfgpScnISc89bg72DYCv7rHKymJ2k/WL7ul4vuJbLXV4O80inR38A5L8Wq9WtkZVHKT
	NIiYIySoMraHigpQ==
X-Received: by 2002:a05:6512:118d:b0:5c5:ce0b:13aa with SMTP id
 2adb3069b0e04-5c5ce0b1453mr2506793e87.2.1798357070376; Sat, 26 Dec 2026
 23:37:50 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Marnix Van Soom <mvsoom@gmail.com>
Date: Sun, 27 Dec 2026 08:37:14 +0100
X-Gm-Features: Aa3M54qfpw7ScLvfNTLEaTLEK1JGQJvBqo3HJshIuxOVLZ6Xes0PFC8NSjgvuz4
Message-ID: <CAJ3cHLwmS3+hQGtQzn8sKF2=uYHCj7VfNxd06TTHb5reH+_d2Q@mail.gmail.com>
Subject: [BUG] push into a partial clone with receive.fsckObjects fails when a
 neighbouring blob is missing
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

A push into a partial clone is refused when receive.fsckObjects is set
and a tree in the push refers to a blob that the clone does not have, even
though the promisor remote has that blob and can be reached.

To reproduce:

git init -q --bare server
git -C server config uploadpack.allowFilter true
git -C server config uploadpack.allowAnySHA1InWant true
git init -q -b main work
head -c 2000000 /dev/urandom >work/big
git -C work add big
git -C work commit -qm one
git -C work push -q "file://$PWD/server" main

git clone -q --bare --filter=blob:limit=1m "file://$PWD/server" partial
git -C partial config receive.fsckObjects true

echo two >work/small
git -C work add small
git -C work commit -qm two
git -C work push "file://$PWD/partial" main

I expected the push to go through: the only new file is "small", and
"big" is a promisor object. Instead I get:

remote: error: ref updates forbidden inside quarantine environment
remote: fatal: could not fetch 2f6f27b9... from promisor remote
error: remote unpack failed: unpack-objects abnormal exit
! [remote rejected] main -> main (unpacker error)

It looks like unpack-objects --strict asks for the type of "big", which
starts a lazy fetch, and that fetch runs inside the quarantine of the
push, where it may not update refs. The same blob is fetched fine with
"git -C partial cat-file -s <oid>".

With receive.unpackLimit=1 it fails too, but with another message:

remote: fatal: did not receive expected object 97e53ab3...
error: remote unpack failed: index-pack abnormal exit

Without receive.fsckObjects the push works.

Seen with v2.98.0 and with next at c2804fe747, on Linux x86_64. I did
not find an earlier report, but I may have missed one.

An AI assistant found this while testing a server that keeps a partial
clone, and it helped me write this mail. The script above was run as it
stands. I don't know Git's internals well, so please take the paragraph
on the cause as a guess. I am happy to test a patch.

Thanks,
Marnix

--
marnixvanso.om
