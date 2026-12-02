Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200639;
	b=4r+mWHNGbV9+nUpFRf9LUTErMuGC0Z7AG+zrm/VjMt5QLHTtl2qWCO3o+ywI+2+dr6hU
	 0GOneVh1cqGG+zvVo4f8sQjwFb8S2di7MHokdiWnvVdo7AJh5iYrDcLp3ob7eCwlxlKxM
	 u5puaQ+Pbe4bXs8j4oJ/ztFJD3KlWwDmnES1vgWn7ybkOCEUEWrClCgY+3WXqJqhRzDtt
	 YHE5fhaKFaDYRuk8j9QfKK7HCJ4Htcy6un03q291hCxUvL4Z+8Brg5T2ZCHX5jsA3BOjr
	 nZaE1+y4O6LWZc0Vu3sq2G/uzMQunKwMvHQt1SUk8r1TrE1quHFjB7bUhXF6tEXJ5hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=M/mXm3iwUR0m3BX0xAcfMvTnIdp1+ncpsapQ5Tja60g=;
	b=ciUeugv1JA71Bdvx5DWFR4/L8XLSAt4Mlo0BH88hPwSfbCtMbKFydKNU8zPHMMhVaxA6
	 f8vRuvXFHsWl/hB3nzAFU7orcANONf9lZqsrzWW2+XCjGbHc3RGit+6siIePcVUD+X7TW
	 zutFGmM5aQWSk7+wDQSUXy5vDpm9HLRetYHt/0jnDW6dZ5W7RtRADiieeJTzYiKMFiqdx
	 y9yD0s4H9ZnImmLqQtjkTn05uJTLLRFtwq0x2Rr4lKMYrxoTu9tZ/NFxLJWhiMhaUyikT
	 ybf1oW7ih6c9g3YEsaGpnEmR/P5OGSrZqBIPJG8gTNZOrTNUsLkb56GHICKB8wRvtug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GO0dTVF5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AF9606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0AF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GO0dTVF5
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da69e7c31so14470286d50.3
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 00:37:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796200638; cv=none;
        d=google.com; s=arc-20260327;
        b=f2bP64dIe/jnlZdKS24Gq69iGJb+CEsYw1WA/BFhUdZYwidOL5vCHdQbL230jXLxiC
         8aihVSbN/h1DeJu8FtEjL3eIirar/70vn5WN/5Ju0OUPKxpzJ27z/NN7ul+rMKI78MtT
         Ez3e/Hi/SCnnyoQIeyR6HhP8hqCGTrGriN9OdiQaYyucCqL/zxC/53BNwNSGQvGKvdzF
         RcJCoLXTzR6DoR7gOGXtKk4bbv7X8X/CaWgSK2DD4uhVdbJvnWU+TcmUMqeMx4SteujN
         KqCotNnSucNLqRPo1Agha4FQLQcUr66nMfaSIp/C9Z8XV+D3cfinbFDtxVGXYQgr9Nfu
         hsfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M/mXm3iwUR0m3BX0xAcfMvTnIdp1+ncpsapQ5Tja60g=;
        fh=l/6rQCtIiv+KjYINHg/BwYOMAwGGyfSkW2QQrf4t2j8=;
        b=VkgkSSHoGekduGEepGLY22eJXimn3BIR1YCMxgRcMqk76UvqmMID1SSSIBdF7ynoVn
         eby5jC1xN/+Vspvaq/UXnDe6+fFcnVpLF33XpJhTawgUu4YxuH/aDBxsxak6D9K5xygY
         oYrBCIuwRLwmcPnZBVSeUoOI6M75YMHiPaDmQpB++AXoWYFTJkvK+1dqOV3PLOP1bg6d
         g8kFZhWX5dPtJ/Mx86BwqQOzfGvLlXDfuYLxI+1YgcnYHXk5BTfaIIXSTW5eOoyN8gWv
         OILAfpwuF1CUYwDFXt2HfO3InG0nwsc4+fbqN3/CxXqTrMpWa3rkJaRBatGNbZXLaUcV
         fjPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200638; x=1796805438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/mXm3iwUR0m3BX0xAcfMvTnIdp1+ncpsapQ5Tja60g=;
        b=GO0dTVF5yFea1h4W7Dk7doQ4DnpZ8uv2AmU50Y8Xz+W10vix+FDXcagistyxBYPoMe
         zM8/eRo6aSkusvgGEWIIbqFhg39OLrQ3s9lJCVfgffe1ZQeRllU6T+f3vY2t1weqKjhZ
         scgvPtTMtjfSo8DTUaQvn2oCewrNPGHK8M4D+d85tPkjKHmC/QfAKSX+0SSbDjUUobyU
         HjtsBgeK2/BTHeT9uBv4/7BjX7TTkKgPmqxOFRI6zPsRdgs20l1vj+wBQXEAMBomcpTZ
         FqTE5Yf1qS8VJqKSiWbnrg7atUTYdr6sIZ4VCB8G2hF5/yXLGL23IbbBr60sLmyTqoES
         4Zag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200638; x=1796805438;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/mXm3iwUR0m3BX0xAcfMvTnIdp1+ncpsapQ5Tja60g=;
        b=Ktg4ctEfVk53hhuuJS2iwFwFL+W+YiuAWZtttIAeTYRY4npsffP8ZBsxNYt5yNqMR3
         dJaHoxCkVC9BAGzTiAxGRjDDCfULvjjDPEDQ5TmOlE2kfNx9Dlb8CjLM7yuzc5M2wYbo
         Iee1L3Bn/XXqua5olk/cKSV5wNyeZh+Hp4mP78PG1IeF5clyCA0LWvjT3zLyRLEjosVC
         ISquaYMIxApzc5989hH19lVn55ZhZ4MasgeBbOlEaRfLbdmHQQhFp4gBp18ecWPYtpH7
         v6qRN7LWC62EhUWap7X3sVUMwemwjp5SVO5nSYJV01hBic9SC4an0J9wou8r8sse11vj
         MNTQ==
X-Forwarded-Encrypted: i=1; AL+hErFMS2LOLB+7+QVjpeJLHrPGPcR5Jr0Q2xKMnyGyUxQkQ9YPfhILRfk2PSv1msB/aEPoUME=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C3wqZHo0+1kumiq/wnfdWtHfSb4w2Tw3MPhgOhgs8gxsEPTot
	7VxQ9gbI685NS6RlfPRuoMc9YCAwlSN6eO7RdcC8ZgTvzuBfTIYts31PKNLDD4crpL0tXWFgN4J
	/vvVc6b026wR709lY8MsFvCIvGKa75Rc=
X-Gm-Gg: AZFdTZcHqAnWHHYWJX5y4TWDY/kwA+xuzHFdv2dPunKTm3Gh9l71nYAtQLY2+HB6Jkw
	7om2QKXJtmaKuDBktY4N+b2XFCt4GukJAxy4hT0qh1SodThND5ERNFic4DTJURCLrKWHhJkxJIU
	6hi9IH2n+zFwYATaTU9bDijQhDlyWJ1cBF+zxej7DBgqaJR2dB7+rZLdqX3w2e9dVxZg+tfkpo8
	e2lphTNbY/+gdKeEpuuYTmlTGbqUOW68OIRvWUuJWwQyip8r902z1T0T0Yygr/PQiN+pIw/7ve5
	xh2gbwgHC6XzGMW6M52ZGeXqaYjLfh1MnoHx/ktF/u/ItacDW4gV4D1JVEco2enCv4qe82MferH
	AqbqDoValrvEVdkIV4VRYirto+6MBOASq3fR5cycoRlG5FOc5kFbFST265BAtEbjyCAXysUb6rA
	2E+LlbfaHOHJIw+j8I59XNToKE24bYFwL5EapYvNXd9PIxmnLhM1JNh2a8+q59ur4NIr28n/aPo
	kbWEJ6Yk9CCCbMADc/GOlGC0PQmzzpdD+8D/p+BNs65I8lEYAhIEr1axFYVww==
X-Received: by 2002:a05:690e:4790:20b0:67d:b34d:1315 with SMTP id
 956f58d0204a3-67df44569c8mr14412001d50.51.1796200637811; Wed, 02 Dec 2026
 00:37:17 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <404de366-7e2f-4fe1-837c-03ad9302bba5@gmail.com> <CAKrRMNociizKf-fwmBhAjQi5fRdeWGq+40b7UnhNqkcYEKanpw@mail.gmail.com>
In-Reply-To: <CAKrRMNociizKf-fwmBhAjQi5fRdeWGq+40b7UnhNqkcYEKanpw@mail.gmail.com>
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Date: Wed, 2 Dec 2026 09:37:05 +0100
X-Gm-Features: Aa3M54oV7yFtSS4Y6TCyTJ-9CWliy0k0ol4j8cQ5TdONmKMpI3ouBgM-I6SBEZQ
Message-ID: <CAFpMFfAgHT-dkd+THrx+HMyAjJnsVqGUbyyM0o0jF0gbfsXFww@mail.gmail.com>
Subject: Re: Outreachy project results announced
To: Tanga Joris <tangajoris@gmail.com>
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>, Git Community <git@vger.kernel.org>, 
	Cynthia Uche <herroyalpriestess@gmail.com>, Christian Couder <christian.couder@gmail.com>, 
	Siddharth Asthana <siddharthasthana31@gmail.com>, Usman Akinyemi <usmanakinyemi202@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:00=E2=80=AFPM Tanga Joris <tangajoris@gmail.com> w=
rote:
>
> Very big congratulations to Cynthia and Okhuomon:)!!!!

Thank you so much, Tanga! =F0=9F=98=8A

> You did a really great job, and also you were a great and exciting motiva=
tion
> to work alongside.

You did really well too! Wishing you all the best in your journey ahead.
