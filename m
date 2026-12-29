Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531104;
	b=cd24i+m/IAEVrxEtb4rujz4itJUAMLiweF5HH7J+6VzGIgXB6UPDNSiVFUzfG9A4FL0o
	 PSybw7Tj/hvg5FW9ggl0N1fQNJtLIlFtRVJF1DgQbhb1xTEOm/pyDWXgrG5lpYrQAaMjo
	 eK/FecEtNGMRQka3twII8mjLtEcZ9YRItz+HyWBfUjhO53AyrKaOHBoSbGbHW+BulV18w
	 cCAepg0E57GxmVF0aADB5BjMngg4bCRKPuVbXksk8Fu0f2I+/VVWBa4vCSmO+Mj4qcYBV
	 K/fIp2fhrzBieZArhG0ke2hw+kIVTbzZAoykUCWqZdJOjXqQHarjhAL9rshfrctkMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAlG4hkOe/qQ+mHvZkGGuZNT8JVs5F0fnpX5YLm8G/o=;
	b=Nyp/ZnvwqEB+MZyA3QbKLl+BdHLcWMC6BMgNlyxbOoTTDh2eHoIkkRkOSS800NPGs+E4
	 HoypRhHPVQdqtMLJYOMsdcOsnOEAq3SfVdYBJez73MGydSRxSNJ36iyabvtPAgYON0moy
	 /rsH9PAlgnGM7UyEZNqLNiKFx8i8xWlBetQhjDmr3x8UJ3pDapFclIbuJje3/aMYg5HqG
	 dlylqJBDiGTt+TThY56CydgDW1z4oA42X23DEklugDKIUoqCsGu9i/cdPvXjwBl3bKTyW
	 ff9ozrYg/snAUr8SOo7AjGmOg3RqtF37hRwKDkAMZqtGQUs3IfXuX2CjDOqs0/bcKEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dm6Ar4Za;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD80606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dm6Ar4Za
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d6231bbce7so5970324c88.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531103; x=1799135903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAlG4hkOe/qQ+mHvZkGGuZNT8JVs5F0fnpX5YLm8G/o=;
        b=dm6Ar4Zaa4NX7gFDhyqX06dmGCAV7AwkKgkaYe2LTqAljadbXR2zpE/PIbWFNfP2ED
         8Bslpo8vl06pJp5Q4oLwtAbN5t6GlpdEutbYbRn+I8jjEl48j8jcLxhpsq/jP5oUJlMP
         0oVpkAUMRl/nMh2LUkbCKf3ME09XzfULVp/y1H0soVL1Ig7jugA4dc1jvBt2SyOqIY8J
         FCv1RMPHVlv6vPFsrCBJuy7azAGhYKNSy1CwIBu5ozFCU3+kF1JYTAJfsUig6LVpTcYu
         i1oa1IR5iqegt6sCxpmKgHHYtDGbr/Y5b3NHrcl34gaTq/VUmMEyRS6jQd5WLYkduJ0N
         svMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531103; x=1799135903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAlG4hkOe/qQ+mHvZkGGuZNT8JVs5F0fnpX5YLm8G/o=;
        b=TRfI0DtYm4KfdST1aV16ZXjhcuVcTras12mi0IaHNYkRQssEaEh3k+GNeHmE9Y6tHn
         it71sYVyljKA7Zz0r8jSU/2vSfSiLlWpbvGAOLeWuLeL/HQ0ZwT/diqyN7b4pCzXOgul
         hsPeeWFdJk4ZHgW+Vvw9fM+vdIDbT/kRIpQTlA22GdnPosC9yQniBkkHy8nKGtg/qWzh
         pr9tUpbcns87pdEJTAMaDafymtp2Xlsi0xUfr/vlCnmihBI06K50+p0nLJBO0D9ma5ge
         dParBaNNJVzxqPnlwZRkqbdV7lISSsIIKTZESX7D1A92P9cznHAp/8am39GX9blOuAT4
         RW3w==
X-Forwarded-Encrypted: i=1; AL+hErEQaUpGtV8Ugv1nCljS+Bb1LfLnwifFOuYI5oiVVU/sgY3EO+MHTYGMX1zb4ImUUZY4Lkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+hwuXLgg1uALkwqvi921NYQHHJynhIs1ZYbV8Ujm5kqQianHE
	uzEOGhjegsKiDq0xfPOlPxhDSVllTtUPFXJNr8MTxu+S5FtZTeWQDNui
X-Gm-Gg: AZFdTZdN5YOyprrV0QYMy7Gs+ym5TnCWXbSkcB1P9lHfNCtfI1JutCPiJPS3+1e5unE
	/YnwDc+2EVfqX7y4v4a3mSVPQ2bEjPYXNVFnrw9DCW833b4ZJkQdvvOcsAD9+6KirSrw9kzuJze
	6NhUiz99CIXQWUb5nxp1zJyHIBeei0LkRCafgbuhLlhh0HocO5ftzcBYGUm0AdBCwLkT2UkZnnl
	lZS/8MvFNIFktBvh5vEBomZ62mvPiPNOE4BsOXG8KBIPbfvQZNdGY7AkEfALgriBTPZ+LzGLdIq
	XjUJsdNiHbD+QxJXEm4PqfSPWzkbau54SPDSSn1/06hcOxJcCGr7raA4rHayDkiSYepiG6Eb3ih
	MBbiLu5FQMbGIMWOfdAZY5216b3U9DvSoVpLlTclSiQ/vn5RYubqRVUwt3N1Sev6qwmNFe43hbL
	kbxTfGAWrb5cWYDnS029jj49kv8YmYEXRyuP9/Mk1alZu4wwfPO0AnsswZ7qmYITtOgWPmy+Cr7
	7R22DuaCmia01WGf/53kweiwwl9C9a2D8vL2G6Y7kwxCi+3Tec0Db4/OPR755nIRIsz827gxhsV
	yXzoW4u68xvzKw5xXyscWdMKzwf6P9f67L2ciJ7o5BuRpyMs3hgkKahUMkc1rL2k1Xln/P3MjFn
	XHjAKi330OzcyR9DReQ==
X-Received: by 2002:a05:701b:4586:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c9b94df411mr21281904c88.31.1798531103028;
        Mon, 28 Dec 2026 23:58:23 -0800 (PST)
Received: from buddy ([2409:40d2:103b:d139:187a:97c0:8c7b:9e69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm78320462c88.2.2026.12.28.23.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:58:22 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: Nick Overdijk <nick@astrant.net>
Cc: hxaxd <hxaxdcs@gmail.com>,
	git@vger.kernel.org
Subject: Re: [BUG] fetch.pruneTags makes "git pull" from a local upstream merge every tag
Date: Tue, 29 Dec 2026 13:28:08 +0530
Message-ID: <20261229075808.108493-1-divyanshuchandra9027@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJhYd-dESacTL5bULjzmtcxDtLGTpwijAcHAqszoxZFD7OetJA@mail.gmail.com>
References: <CAJhYd-dESacTL5bULjzmtcxDtLGTpwijAcHAqszoxZFD7OetJA@mail.gmail.com>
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

I could also reproduce this with "git pull <url>" without a
configured upstream. With fetch.pruneTags=true it fast-forwards
to the tag instead of the remote HEAD.

This seems similar to what c5a84e92a2 (fetch --tags: fetch tags
*in addition to* other stuff) fixed for --tags.

I wonder if we could do something similar here by requesting
the tag prefix separately in do_fetch() and deferring the
addition of TAG_REFSPEC to remote->fetch until get_ref_map()
has determined the default fetch source.

I tried this locally and it fixes both cases while still
allowing stale tags to be pruned.
