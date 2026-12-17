Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527256;
	b=G+b3TobGT22J8x5lmKy4CrGXPRVuTaH7u1thZgT5o6AWbKRJPAphERO1owSV1QwK/Y09
	 +hcKiBnOPud6lJxpKeZiIZnmF9QSv+nuRZlVb1k8KVCDL96WvEHXu+Uhg0ABLhpf7tIR0
	 dcajqRObYRk7dBkFkQq9kph53c+KKHSY4oKefTRe0RXSlxD0Opth5tR+C7OOgGYRpIzl9
	 2Y1j6fYRlyfr/Yg/xCD/m82R8/bOp51i2kG2YdVXWlEEgBPQczBZYTB15Qqd+65TQUybS
	 mTfc7jFJ0S06frI553Mzry6qzE8+KBGhEfTuKTuz34dxCsd0rT0w5Y+3lqQA5poWVpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=RyjCRE5GgviUMJldyyKW43/xX5Yq4anP/BQTDvqz+Ck=;
	b=j/1DGMNrw2jFj0uloBqoZsGdiEu6sBmNVf22eczFvBkzunlnikylx19Pdep75mP3JsBv
	 URKAJ2S9tnGy/mZYFyZqZms+YjU8KTxeUH+ttjr9z3oBHk7MgvB4T/8S4cDs3oikVJrXD
	 4p6EvL0Z1OHR1Oi3wDMu7QobwQv6YxTrJxzTj8hCtTi7wsH4F6lIJVL7PtgVwZjivex94
	 bWudHFWeeuO+2orFOML5kc7lZ8qJc11mD/LfSbJ4KYLEMOJR7Z91lTLNkS+NaCJaNvLST
	 lA6K5M5cMzNvaHLos+fVJlCSZ0+f4TBsXQeIYie89DxJJCJRUwg18fScad8DdC3wtfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llRVNRZv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9473606A339
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 17:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9473606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llRVNRZv
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ad5f20016so692406eaf.1
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 09:07:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527255; cv=none;
        d=google.com; s=arc-20260327;
        b=EY4tmB7jF1+iUwlk0a335+Nl7s3qlPs+ZL4ZLiq9MBkZeQapoIiYQm0ByOgYQAnxTi
         Srr/5c0PFTtFOi/I0DNDrCfvAeg9bnOcluRivBy6TRKfvBbcllmtUkhIL18tGytxRXQA
         3QkSr5OqHHEbT6Nfp2Y/cjWlFvxfIDYDDmde/JcZHpCe7TnYuAM27R6ldGPFCM05dM8C
         QaCuKdDyF9mhqMi3s2CeiXJz686bk2noE3tnaBUij4tRx9Pa1EqgaDr2O2UgXeZOW27B
         Et+/99VFrHSXJcQsGIiHjOROzCqWdsu7wx6rH7wChcQPSOiwNpyrLy7/mTMtaVfU5hB7
         72TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RyjCRE5GgviUMJldyyKW43/xX5Yq4anP/BQTDvqz+Ck=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=mjWpU/ioZQdX/nMgz4ovp/GgoPARf6fbGv+ZOkF9rjDpz4xwRIYsnb0bPW4bM1mN6e
         C/iKeMFTyaUYkMcnOkH4ORoj4U0x+TvHENzFSm+PIv4Kz9VmILL3OMDB78QuM98aVLlS
         1WBEfn4XuBbjnb7TQpUermK9jt5RiHwJwd7rK+ivCU4baxIe4nsoirEN8qlBM1zTi6zF
         Zv7oW9+kE2fIneTaeIxX1w+s7U6EDX5LTOlgSvTGdkeZk0uADoOUeVyTA6XG8Y5QZfze
         1Zzy3E3Veetlf4joB7iwwKsuRN299Z17v8oKow37WbumnojbiFFFNXl9JrCAhcS4cEd4
         Dn2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527255; x=1798132055; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RyjCRE5GgviUMJldyyKW43/xX5Yq4anP/BQTDvqz+Ck=;
        b=llRVNRZvLa3qHhrZHBMcZe0Sy9QWNRtJLFtDsFI+2KtzihYCKYP8eykxHuMY43MOQk
         tt/zipZbu6LrwPROQKVNlKiAMzG9Xix3gdKi9RxBLMHXGiGfE8OqP3JEoHVwx73ou5SL
         tiSL1HQyjZXG/ShCCpmpq6ZRY57mK/jC/lzv7bWAIF05FJu++ABhiF/1Fk5/N56ayKvG
         lqTS/TL8LcgY1EYxo3O+08Vg2l1puZ5BhLf+UwiEizm3qfJQLHO66H3/Ck5aqndWm1Nz
         46hdUDqjrERcrvgsAsR16t5PcWeA5Z3jECN076eZ0O7R8bIYXmUhrHgB0R4vrKBWHy7R
         WErw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527255; x=1798132055;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RyjCRE5GgviUMJldyyKW43/xX5Yq4anP/BQTDvqz+Ck=;
        b=bJ3Fy37vN8yD6j5WNwJZwDemv/X19p7lhLdRJUUi81SSHnGcQu9edlhd0UVI994EgU
         fqBgjKHVdySai//FvyzgzQDc/tVLIAFXxfIEev/1s/oR20ZRcXI3KHiqGeeassliPVDm
         JvAmUfMmkYbni1uOb8bsgUQqfrkdg9jhtpokMpNpWiLW1ThROPphtWyptOzyT43pfwAg
         ZK1gl2+3zVMGKpg6xuuYjA3pXg5dQwJxEiGDoFc0DgWScLfvGEsI0YuxbifDJad6NSNM
         qQp47MPjf0vD9tOdDQRWWUqOlof81Qht39QU/6A6lL+fa/gUUBFgZKl/h0CbHdNZ7UYy
         dV4A==
X-Gm-Message-State: AB4q+uGPs5Q9jkef8FiNJa8+X/4u0xj43ZQVSEnatYXgE5PQMIaNYwds
	NbZCEbqr242w3aqhK1RnGF+D7g4GVodszqv2XRwx8a/bZiveAIJlV678VMDaI6+ASyXCRYQHZjs
	CmlQu9/5Xho2lBGg6YVOb9Ksmcb5nTNRzpMR6
X-Gm-Gg: AZFdTZcrAFTBKOw2xeHm0NFwnE7jy55aBpiRYIUmrfytuM4rwvpNPYJSgxQXMt5/yza
	6JXZ5x477HsHcuK3k4HAaJsn9UuccZTRNUZPWmYDiwhQmXF47VPU4zNQ2jIM2p1mundiR8kBS8g
	nN4UvWdQ7BCGG+6CN56b6FLSgHqe7Ol7HzfQ7ESsJ4bHEtw/qF9enseAHtpnHlRSw6nHtN+Ybfs
	zFiJ4kKogGMKAjd2WHtBi9Zrhs2qS21KzmARwpzrsxio3zFYa5KQGWO5CPSP7pYDImsOnBlxdsc
	g1bcroatfVsYmpDpRlgwFcBs+GmNvfTuarKjrVDlMIdPi0si1NVQsEFtckUGPsEL7txkvqWPX7B
	qHXcVF/LNkEcl/3S+0xMMUS0NVg/0niBMwX5IH3rGuNm+20PXN40TDvRbLLCLXAVgYq11UPg+Ea
	hz0zGlQSHrXW6JDM6MyR4EyFN1MYQ1D2RNOhi8HRkkmJD83VMEIxpaYffJeKCFDJzMc6QkwQ==
X-Received: by 2002:a05:6820:1986:b0:71a:cf71:ead2 with SMTP id
 006d021491bc7-725d8136f04mr1540134eaf.42.1797527254680; Thu, 17 Dec 2026
 09:07:34 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ritesh Pandit <riteshpandit1708@gmail.com>
Date: Thu, 17 Dec 2026 22:37:23 +0530
X-Gm-Features: Aa3M54qCp4oF1V_uQO_TI2riAckJXxXqxcpNA7RSnJAqVd3yLurhbzPYHMnUMMo
Message-ID: <CAEMJv2oFo8-pAL+OTCtHjX3Dot_v0U9zedOxGJbW354TJonyZA@mail.gmail.com>
Subject: [Newcomer] Microproject: avoid suppressing git's exit code in t6137
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm Ritesh, and I'm new to contributing to Git. I'd like to take the
"avoid suppressing git's exit code in test scripts" microproject for
t/t6137-pathspec-wildcards-literal.sh.

The script has six places where the output of "git ls-files" or "git
ls-tree" is piped into "sort", so a failure in git would go unnoticed.
I plan to write git's output to a file first and sort that
file instead, as in c6f44e1da5 (t9813: avoid using pipes).

I searched the archive and did not find anyone working on this file.
Please let me know if someone already is.

Thanks,
Ritesh Pandit
