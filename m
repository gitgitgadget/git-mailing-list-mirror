Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900836;
	b=P/fiZLPqkplnLsMx64lJrREaaWAu1UpezMRSnY/5rbnEJoADHY5VotJalACtmeqzG4O0
	 +BKV9vzRUQMSj8TT+7zefdKFbXEqMxWjsQ+pJjcCqswuFy4L0dk5bUvnG9A5TkKqfvVkp
	 YMaFxjSPQqfJ6DrR/XDOY4EzuaZSK2Vkuq4q2mbfuIb+3Uc7Jtg469yOyECHy7DR8g4Pn
	 TWnbgFIyZgGqKNgha6S0oZvqnDJgq88/oVvRF/vmDMjYP4ctx4eukfyMHKiBF2qz3X+BK
	 12d4Ey2ZuFLxrmj+d1guLzWgeAHhvEg748/kuwh2DnMCm5teV/fk9A42LeOD56/1DCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7HaRq6VFXuCeZqXP+RXrDPIm9BRC3oYsLsOHUpNmIw8=;
	b=rBp5PQwNmPjbU63h0KxYTCSQr+JbcLfAOi97znVvAskgu5ZhgLYH9O2TY9jN0aKNUq+a
	 HFSLK+rwKB/24oMf85BbDHKl7B508NgnRU5BCb8KA/X/FJbFhGhgKyU4ZMSO2z1Sq3P07
	 JzgIE1uhDkHOHi2fm+wPJHlzSFLkeVNTucmELEXYrdDI1BNo/RnHJpGMo9P4pf5++JmJw
	 5pUnFTlBKbXO7a6E5TWDjCHVebapklHc8JNKsKg+7b3yyPWPrftK8f4g6OnrWy7H9N64k
	 qFDSyehnsmBySZa7a3sBVQg1+SBEOaExwkV0xHROMlDll8y96MZp6KwEsnFqCq7YR6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdEboTG8;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A333606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A333606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdEboTG8
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1144578f8f.2
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 03:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900835; x=1797505635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7HaRq6VFXuCeZqXP+RXrDPIm9BRC3oYsLsOHUpNmIw8=;
        b=UdEboTG87fJTir1BORzfoGSo66l3mzMWW6J/3D5eCEEHiOqf1XOt37vgLe5Oq99tVb
         VHKKHVnmAO/yNTA3GWIkINVRrOhLxTcHLoTDZ4KAqd+AOC4+aAFdj4Wek05YEOHaT/a8
         CQQfBoFeh5Gj8iefKLal5MT4EDiPZSF3aoGJpp+lkEUpD6SvozSdOx33WMa2yAgA303l
         5rhDjgvFyNAiPWFsihwy7AC3ugDgqlyNlXxrhRsC557Ih6gjUN/kaf8tslMdpQmf2khe
         1ND0clS5znHJSpb5mm7dvx4oU659LoggMuTEwRYKDhr0JWS/QeQtKOKl07cF2WAdaXZT
         Gf+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900835; x=1797505635;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:reply-to:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7HaRq6VFXuCeZqXP+RXrDPIm9BRC3oYsLsOHUpNmIw8=;
        b=dieVZe5UK+EOKNatj9DyJLmT/ha1LQfjRoa8cfYSSDOSAa6PY/lPNqAu/hFubforXA
         d0LsLzewKXlYAFDsSAcHUrQ0PC9O0uatZRUCp5mOetTGTcCNe4WaYPyPKk5HC3rrhxvM
         fnTwxNs383HQxG0oYbGhdDgD6rM4kZpJmmyRNL8m2+1L8D+PbwSEplZxhJ3RH8fWBA7o
         9HOw5cg4dhaiUVg8FoGIeJPTeSfVkh/7FSpvFZhZrRdgdsDRw8T1Z2d7QGem2vGJ+aMG
         H4pU7U/v37TxiZwLq/PsK2sU7kPg2bkqEhFoLir81djjsF3T/5EVlW7jX4RF4DnEhy6n
         GOPA==
X-Forwarded-Encrypted: i=1; AL+hErGZvS6s9jRUFEOBIBIfRMk5RINoi+h7F7XnDKcjytBkYLmnf99ZMFXvO6kvuCDVN8P2HFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB56v+FJLxgoAPKTohdRpjRL/WB/V5D0lJn7sGvr1q24WVSvEz
	2/XCgo9SBV+AhrUxVp6f82vo+mm5YGN2ckpziil0T8+DykEGEeRLvRCvIhi8VA==
X-Gm-Gg: AZFdTZc8dcYNXpDIhspCvfW91CtfNiVaMuQx+nkGhiu4WIJIhOCNcDa06ctOrwEk948
	lzlgDVidmlw8a+sNKVwjIyT9Z+n7M9fm9ysOdly7P6vo2luYO164duQUVbQbBuAoERS5ybkDrNW
	7g8rOMEcMi0wPO+zhTErDMSsfTXMJ/zsd303IrupmwlXikEaJWraXkjkJ24WmJq0qTxv4xD2EAa
	xx0pvRhbVHI4UZQCt/DbTJIriP/8O4EBRCAZNPbErcrO5oxgSVja3VHOznCw3tFOcxm+Ea0cHRy
	ZmD/GtEhbh2LmvV9SBdBijs5jg2GGLtOvA3Y/1t2AQIypkCy6xfvJLDNA88d0JoO38m1qKcKJDT
	Af9i3btQiW1SqDha4XzrjBT6XtBCId4jqG3x8s2cqlNw9MQSumcpi/qBRkbxKZThjMR66h+6ZdT
	MwkrQ9CV6pBkumfnKwRp+nq0B7lLqm+Nb5fNeHlQ0L34PuqUnqanG6ZMRABbLn3GVtx0eYHxU3G
	CFOCDIwr76D4q08SJn+TEVUEoKFZ4tfnRe/jtUvniVMtfQ3YvYWYfrXW456u/xfzA5spYRt4h0G
	9tRotcakYkOBweYRgfo/QnnRtmvBa2nJ2sewGoGZVVJHJOvfyVwh6Xrq9vFq61FxnhvIodYYx4z
	Fe5rymNkS+AN8b6sKTwt97AieaJjW
X-Received: by 2002:adf:e710:0:b0:4df:3da8:ab4f with SMTP id ffacd0b85a97d-4e04b2b6dfcmr7618782f8f.50.1796900834584;
        Thu, 10 Dec 2026 03:07:14 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f? ([2a0a:ef40:724:6601:f3ff:aebc:61f8:d91f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6bedsm13237747f8f.1.2026.12.10.03.07.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:07:13 -0800 (PST)
Message-ID: <7a1214f5-2dae-47c2-ae12-9ff807beef30@gmail.com>
Date: Thu, 10 Dec 2026 11:07:12 +0000
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Phillip Wood <phillip.wood123@gmail.com>
Reply-To: phillip.wood@dunelm.org.uk
Subject: Re: [PATCH 0/2] ci: make Ubuntu container dependency setup reliable
To: Harald Nordgren <haraldnordgren@gmail.com>
Cc: Alessio Attilio <attilio.alessio@protonmail.com>, git@vger.kernel.org
References: <7b6fda0e-f666-49d0-b1ab-55089c7b4a48@gmail.com>
 <20261209173026.240-1-haraldnordgren@gmail.com>
Content-Language: en-US
In-Reply-To: <20261209173026.240-1-haraldnordgren@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Harald

On 09/12/2026 17:30, Harald Nordgren wrote:
> On 09/12/2026 14:39, Phillip Wood wrote:
>> I'm confused by this. The jobs that use the Ubuntu rolling images seem
>> to be installing packages just fine (see [1] for example). What problem
>> is this patch series trying to solve?
> 
> Today linux-meson, linux-breaking-changes and linux-feature-testbed failed for me while installing dependencies, with a 404 for libcups2t64 from security.ubuntu.com:
> 
> https://github.com/git/git/actions/runs/48330935581

Thanks for the link. I wonder what happened in the couple of hours 
between the job I linked to and this patch being sent. It is strange 
that we successfully download and install packages from 
http://archive.ubuntu.com but not http://security.ubuntu.com. Looking at 
the CI runs overnight [1] this problem seems to have resolved itself.

Alessio - for future reference, when you're fixing a problem with the CI 
it is very helpful to link to a failing run, so that reviewers can 
clearly see the issue being fixed.

Thanks

Phillip

[1] 
https://github.com/git/git/actions/runs/48461872876/job/148864020581#step:6:287

> So it would be good to get a fix for this merged soon.

