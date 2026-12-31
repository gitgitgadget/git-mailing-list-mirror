Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728567;
	b=SFF4lH4wg66RI/3+pYTt6LxJ0hs6vmjxa4+vgOOj6q6QzLNTwoFYKDA95hKreAVuV/bw
	 AUwA8wFLgi5Nf+KNLsUP68gmJsmetYaU49iceSbO3G774ENKauW1wZ0moXYYstrgvXyoe
	 72RjNLzPQIw7S+DqNw0SK7QaJcCXUA17cUumyMvNq7TGAE73wFd5BQv70//RMOMnDiKWK
	 K0GTbUvV109D8SuC/aRKQ51b13m15yHJ8RxnbG6ZCkJKxiz19lfT1DO6+5Tg3aoIQd06p
	 GccBdhjPdEIZpOWUw6vOAyKXvKD0PTScY6msfo90Vr/rn98vrRvR8eHDEPffWh+oGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XlRwnZKWg/roo75/+6nPZ4SrKtq5zRst7OeGjzjwQNo=;
	b=aPLFTeNO/w3LSbfVK7LIL1dVtBtgbzva21E0cGQ1Yim88eqHXL7zzIohPHyOSb/IrDhn
	 4rdKSF6k572vmRgNmT3RCdssJUn5d3o0T4+wV4ruHz0SLX4v/ujcnCC+0mmQaxu0OEo8G
	 cwjPcodHZ87raQIky/ZFEl/i4wfKbtDkzc7FQsAMOLp+PqLVhcwt4eOs55QzU8ZLyDC/S
	 Ga9hlDlECHrj09iwH7HEeIgsG0ziLZKbwfjU3ezt2b9aZluB3NRVjQmOCZ/vwYcqfA1Df
	 iADQuV8Y9+93pHzOzcbNB/kw3Z3L0rQzptpLPTzITITtO1KGmFVYRZiHIeZPj0zylXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSg6kcKb;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1E1606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 14:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSg6kcKb
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so5334951f8f.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 06:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728565; x=1799333365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlRwnZKWg/roo75/+6nPZ4SrKtq5zRst7OeGjzjwQNo=;
        b=gSg6kcKb5mR7Me0S5REI2yX6P28FHJv502Bg1sAVfR/VKKWTot2C/MtK9qfUTidO1r
         RegKOfCqRmOHg4fwbQ0b1zo8KGQkVzZujajWWxrtci8aXfcLZfoRy5fB5LCz8tEkJ1L5
         ZppuMS6arwbjWKC+TV2bAlRa990lMmtOzYJKQ9EiHtN2p8YJVQo0CFQcsaMWQWBe0Cib
         801tCYr1kWBdZ3g8gN5Ea7bwEcPM+eQEm1Izcu/FheoFuQ+1JhhRlV+X8CExWSla2R+u
         CnAlF30DmvsTvg66I8wCb+u2kNv7KN/qoCyPD+6BmnpU4Tx/9uHkp8gen97ncMediwZY
         /doQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728565; x=1799333365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XlRwnZKWg/roo75/+6nPZ4SrKtq5zRst7OeGjzjwQNo=;
        b=eDBK+Fd8QEDGjffxKgqbXjUGSrRk2H4S1xqTfKWBl3yT8HKQnIfs1jW+g4Xt6WLg/4
         MFUMtk4G5jL9ZkS8fK92e3Lar+5O/T/p3x/vgM9lQE2fzjNYD2AW5Gdn2ZrPz9hFZGGz
         E2iPgDnfo9HLy22IGb4HBmbXcPwcWKOWeNS0Z69YXcNLCygV5y1NwPXLyokLYgzUNz7J
         EJybUommb/UqZlNJ/Xev5ZpxwrL3ZQ9ZjX5n/pk9pCTXUJgGb1wFwOczYOWB3TNedgvP
         acolCHNWjZi6PFVSnlSB+cxH4+gKtB/1UI7Gv1WIDIH7mZDRtXEQKdJ1gbExbXvrYYEa
         /RJQ==
X-Gm-Message-State: AB4q+uFxY5psqtlWNZsR1qAdqvm3TXVJEyj6W0IDVQrbSilStn939X9d
	jccQntb/RoXhnb7zZQe66VUq9m/t6Y9bRjhPpOpvpaWPwMDGNDrQSkAHC8IAuEkc
X-Gm-Gg: AZFdTZfllv2umKv8W8m3kr/KJpG95Fh/igFxJdT8oBeFu9FMMBfl2tuQ6NYLJXMIupx
	rzQx55YsD2jEjyko0wQ3DSSdZok9ARk3zFcBtkH/EN+Tj9aVxe0LaTwPlMbDPeKB+w+eUjclULR
	5RrBsnRASPXPFmfiaG3rAWJelUo9NsFSQgdDaSYNq2Gk+rrp/luc7DHw7+QwJSsOeX86saFpw6Z
	LkrigDhkfoIWlxUMsvDBVK0XdiKeRvYafhv0OSHHSbEnnQd4xWXpAtJv5htP9A3AILdpJA8TC2L
	8F7PMi1PpmDBYvnBX1YboXzWv3/dmRf/suktFxqxZYiYOIsIqfHbzxg5KYqZnjwCljxoGPpEt9O
	1AJlaJtiPnzgTRGvX7VWmdwWqHJ3viPzJB8cxEVR4HwEBpSHFIr8g77bXvI69/+cyW4dWvQeDVp
	koYfabKvNLubxyinOsfSvJHPYpZP3XeadkcbzIKthnR++kIYfwh7jZOMF7bW+PpV2LUp+QFUBfD
	GT8bEuyohhlyqUF6ZZ6HaI38w83AJsuBy9um10WR00GDDpYAwX2dTuXIt8sUeT7pZ+uKsF1iMkv
	zIuIpsDuoODPxAUEH8HRL5J2LiB7XVcDgn0YCmiNsLSWi3UJtDOBXAcm7E9Vt7vPE6PXwp8Qjng
	wLiOgsjZxvd+apx4mPjqbtdWc4Mz6IUU6ENRE5wF+hj2CDw/ZGVvp+kQ=
X-Received: by 2002:a05:6000:420c:b0:4ef:f467:901d with SMTP id ffacd0b85a97d-4f00e1d5d63mr44694491f8f.53.1798728564910;
        Thu, 31 Dec 2026 06:49:24 -0800 (PST)
Received: from HP ([102.0.122.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm78714738f8f.44.2026.12.31.06.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:49:24 -0800 (PST)
From: Tanga Joris <tangajoris@gmail.com>
To: quark.zju@gmail.com
Cc: git@vger.kernel.org,
	gitster@pobox.com,
	peff@peff.net,
	ps@pks.im,
	quark@meta.com
Subject: Re: [PATCH v2 2/4] repository: add core.indexLockTimeout
Date: Thu, 31 Dec 2026 17:49:05 +0300
Message-ID: <20261231144905.1254072-1-tangajoris@gmail.com>
X-Mailer: git-send-email 2.56.0.388.g09a996e1ff
In-Reply-To: <20261017073231.3357477-3-quark.zju@gmail.com>
References: <20261017073231.3357477-3-quark.zju@gmail.com>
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

Hi Jun,

> +	if (repo->index->initialized) {
> +		/*
> +		 * Index was read before lock. Depending on the callsite
> +		 * logic, the write might be racy:
[...]
> +		timeout_ms = 0;

I think no test covers this check. I changed the condition to 0, so
that every command waits, and all the tests still passed.

"git stash push" reads the index before it takes the lock, so maybe a
test like this could cover it:

	test_expect_success 'index locked, stash does not wait' '
		prepare_index_lock &&
		echo change >foo &&
		test_must_fail_with_index_lock git -c core.indexLockTimeout=5000 stash push
	'

> +test_expect_success 'index locked, checkout waits with indexLockTimeout>0' '
> +	prepare_index_lock &&
> +	git -c core.indexLockTimeout=5000 checkout HEAD
> +'

This one seems to rely on the commit from the test before it. When I
moved the lock in commit back after the read, both tests failed,
instead of only the commit one.

> +	all; -1 means to try indefinitely. Default is 1000 (i.e., retry
> +	for 1 second). Not supported by all commands.

Maybe this could say which commands don't wait, like "git stash"?
Someone who sets it and sees stash fail right away might wonder why.

Apart from these, it looks good to me.

Thanks,
Tanga
