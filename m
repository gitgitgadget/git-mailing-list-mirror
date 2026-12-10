Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924638;
	b=B6G/stSdNL/bpcsL2oK5zbejX6MBuJT36CpbCHKr93t0DQ5AEeG7iI+/0944/4na4OSU
	 5BU+pEIsKueo4s0u8C4XnfNg41C39mUdbiesHHo2cRXeMpgfEp//Hzh0oIg36b1QuIEG5
	 CXsPrztcUxpiSDX10oGw+S9pc9/8dgWsBNbrIT80NSqamlKESEIq+ftYpyLWtE/ZCmeHv
	 wcEC9PCu1B+21gvQoLXIL2FIu6yzxjU4PZybSNeaBI8sGJhaFmw18PswvmOjNN7k8OFA0
	 jCBH3WsQtmXsM8L1EDVs5AlaLEyjg4jl9h8C1PASU/lJBN6jHhVoYRIROJFR0mtcskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScXgivigSP/1iJ5Axo13tPb2WLzd9cBaRb+HzGV+NIE=;
	b=3pyKoz1sCUsi4TRxZN0ROIzMNeYf20V1Ydo9exJqXWw1gY7bp6+xalhvmrbhJk+2CNFv
	 /h24xG4BeYNFYuNeBjiBrsuN4UU3rBACmfSOHb+aGZGbCSant5bmtCbrJAn9Gln50Eo34
	 55Q3UPeLZnk4eeExAVxOW++0aMDw7rHSXXBctMv13PNtqlnvFMX8VmIOMhDgF8MZsggg+
	 664zpq4e9WaVtXXWxtv5WB0sGahRyEBanJRbPP0Ym0BcD8B1bCL0fHN1oz4PmZkQxKd/s
	 fakleaOIPcineafmRs8ZzfK+omb2sYXOu8kjkdrfqt4VBXBxp73uS/+x7GFAH5TYECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdrSd1rb;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8495D606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 17:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8495D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdrSd1rb
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so323591c88.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924637; x=1797529437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScXgivigSP/1iJ5Axo13tPb2WLzd9cBaRb+HzGV+NIE=;
        b=fdrSd1rbsYbi/izeZTUZOb+j553iUc3LYeWs0/me2+Wg3UlBwZBBnfdiwAoyScE2cs
         mMDyiYcf8h+TR5ZH9vG1FJJAHj5/2+0lO6DkM6IYVpFHqMOLysZuZeQCVKSC8tWelHJ2
         t79Li/lvmGu+yFcVrjpbRz8jP1l6f8Jb7kiwqFf4BEs03+XkgG3wkR0HzWMwzRdcNf5a
         0Pe8u7fKOW22Of1uA90YNsiD2g8QmJhtp7mDhg8PrPQa5VA/LPvAp8bd2r6geL3HAtkz
         PLu35R/iX2t/9hjOG89fiun2nEP2oZ+JyvSbKP52Jq4OKyGIgDS0pqCus5y/kNfNLDNx
         3iWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924637; x=1797529437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ScXgivigSP/1iJ5Axo13tPb2WLzd9cBaRb+HzGV+NIE=;
        b=KTjua0N1DeKquhC1yIrIJt11VUxuXY/VsOU/UyEWxs7kFGuA/HURqdsnSWeMx9EbdQ
         MLK3FHL3J2FrUxCZ0eSh9l80h+prNhwjNcqKc+TTOdXzfd/1QoWEzVrqigAkN/FqDd/v
         BGscVT8SCzNNYmNu0mit6Imm/lk+DakzSFaFyhweyXnIveHjBVlHNbZV44KFl/wdrRvc
         zZonoEdB/IlKNZcw7Aj88K98Yclzwt1N94HPGdOItlwrNjEx0q3AaEwqgV5VImVF0Z5i
         FLx+UHP1dE+H1zYxtsRcB3vTRg5E7gepNwVPIOcdPJyerQXvm2E9wJ84n3oooXjMYjSg
         +yEw==
X-Gm-Message-State: APuU4Z9LZcojId4jHz6bkJI0u8QoDojIjYEzngc1BXByO8UwypDK/sjX
	g8Qw2VYxy5bLXTHnNCuq0JB8FgxJm+95Kq7+jqkVHV4HgxfFVN9fE2rh6O7jdVc4
X-Gm-Gg: AZFdTZfUC0diGFfMfFqdMlemY0yI1rjLTPMemd5hpjm8aCiCI7hkUwzMqNijnAzDFTa
	HUURkV28BSOuwruBq7CzfMV+y+javQJxm52dmvkwAf+CjlUXuM4afBZaVd+U07odSDhXbWQR2SD
	vz8u6gqcq6/ILWbNGrGjd4al/KVuSkBjfNEi87RqHeowL+r0YKz0VGnNrnhVlUiYMwtS+Yb6W5D
	hayPy1prUkns0E59cDn0dQInNcWTraX3sIdeZQPgosnw9+b0r5W+oBY4dJO6JM9pXwPL06FjUwn
	B749NJATA+hPR6JX6/qly/6a8qTG64RI66Io04Q+R/8o6XfI/uk8dUpdqoa/gvUxbLKR8JzYhVH
	15vCe5bljozfnHBdBP0io4BQKCBQLVfoCYhlkYifptwry0alF6cKe3VUHs4T1cPyIIVzvogOeWg
	Xcxwq3exQ/d4l5iiBuyDNKYzVjLU3t4vdq5FPD2f+t1+wre2m1loEZyhLfbkarswe6TKUZUWAa8
	6MWI3cWPApW7YWTZ2YTE2C3wcmpjXIU2pJFaon7EOkPPFwNRvJNALVKwsIC0TEo9Wd4R6RX2N2f
	8zezOq0G2QakF5iuiYwkhY40ORWu
X-Received: by 2002:a05:701b:2807:b0:1b5:e6d0:5d5b with SMTP id a92af1059eb24-1b614f25598mr216580c88.35.1796924637458;
        Thu, 10 Dec 2026 09:43:57 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61565227asm79377c88.2.2026.12.10.09.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:43:57 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 4/4] submodule--helper: use OPT_JOBS() for "update --jobs"
Date: Thu, 10 Dec 2026 23:13:38 +0530
Message-ID: <20261210174338.8399-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axrDkLxsPjJsI-GH@pks.im>
References: <20261202171328.805150-1-agab0323@gmail.com> <20261210143938.1453845-1-agab0323@gmail.com> <20261210143938.1453845-5-agab0323@gmail.com> <axrDkLxsPjJsI-GH@pks.im>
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

Patrick Steinhardt <ps@pks.im> writes:

>> -	if (opt.max_jobs < 0)
>> -		die(_("'%s' cannot be negative"), "--jobs");
>>  	if (!opt.max_jobs)
>>  		opt.max_jobs = online_cpus();
>
> So with the generic helper, "--no-jobs" would now set `opt.max_jobs` to
> 0 and thus cause us to use as many jobs as we have CPU cores. That
> doesn't feel right.
>
> I just checked, and git-fetch(1) and git-clone(1) also behave this way
> now.

Right. It was the same before this series, though: OPT_INTEGER() also
set opt.max_jobs to 0 for "--no-jobs" here. I agree that it does not
feel right. I wrote a bit more about it in my reply to 1/4, and asked
Junio there whether "--no-jobs" should mean one job instead.

Thanks,
Abhishek
