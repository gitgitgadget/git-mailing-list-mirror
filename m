Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475339;
	b=EACB/5ftH6WB2R+KsrCi9G4kBMgqfoft5IRQkIIkjuzAXM7p1mbI7IBK2nZtWIv9UPDm
	 egjJwoK+Xm3bEh9sy6w7wtW1VsMH+eSf6LQYXm2gXq36oxpzLOslUfjPKjF9znDD3Epi1
	 kx58XAdWnY1IqS1WZraZBEqNj3ZeFOBve4/XmP76PnLxWKsA6RId7ZxN0xaZI04fEtoue
	 VLA0CxOl3eRtH3Nj0yFh1OeH0XCvh0pjEmQbmWXp61PeCCVQ0hm0bnC+yEltRkkrAFrGF
	 E11Ag/y2dLoC1pSmcTzqDlTkTwJdM2/6C/T52aWN/ZYzJxfFmSjOUN3tQFasehp/K8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9EkL8ZJqHSxHZXPbdwc1uglJo+7tffAleD1GcgXtT4Q=;
	b=qOG5RHP/QhqPghMgAWNs/8ZE7LvxxChigJmKNiN9kdP6ru61VEzPUMCRp/zVJwAYXrl2
	 Pc+O+UEtvGF8FdsRL43jxHYHlEQDkIliz1Qo9ilECFXGagdCjXSHeONfLIqPSXjVcc7nA
	 z/CB/1yzJzxt3FvzPWN0xlUbGs8CGhZ8LSadRoWDl48HwdrzucXT74+cqDMZxUP3PRC3n
	 PvvR6BsII4RdgJZX3OIaDoPOoBD8ugCSAnpZJ9yBoAy4d6ZULGVoitDUZM69ihwS/sd4w
	 bXMAa8E/q/ymxjU7TMs+24gqDl89NVNgnAYXH9jtKa4gPRjClXZB+NTo6U5jiBXkVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cervined.in;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEPGej4Q;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C0B606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 12:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cervined.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEPGej4Q
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c378567fefso1223768e87.2
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 04:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796475338; x=1797080138; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9EkL8ZJqHSxHZXPbdwc1uglJo+7tffAleD1GcgXtT4Q=;
        b=sEPGej4QMeD+x/JJnfGwLiOeGstYEL9YT59y0xAJAxLfCeDgQFMc1MAMKN4Ko6Cxak
         9hKPenycGVQWA66MPEqYyBYQrZWAaCgHfzGSoQ3gyjJpFigzNolxF1D2pnuYq80cxi1f
         V1YK3YbsbqgXgc+r+wjt99SFG3OwENywO+0jKtjuZLrQslrUxHy9tVuGulDpsJ5gEAHa
         YZ+xtDqA1y/zYCnQAa65Nnd6J5uwd51pvKN0pVBW8PHSiK84TKUsmw9fzxcwQmkLz5Hr
         aQHlq72URJ7c4jDQ4fYPY3D0kXWfvB91hxtHVwcbD6Sl2yR73v2VX9j7FIrISm14L4jn
         oDww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475338; x=1797080138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9EkL8ZJqHSxHZXPbdwc1uglJo+7tffAleD1GcgXtT4Q=;
        b=fNL37UzwehhA2u8szgcLR+rdMFIX2paKN4bM3dssElEdUCZOXR5UrGlxXvpUqAfSk3
         FUIO/eIYXZm9UNyr18eQ8pEIwfy+9hnkbqZsCjmujZl2pLVkdEiS0m+ZrNK4gE2fERHt
         cbED2Jgre7Comq11gjaHLui2KDsS4Q4lqrhvFwWx0yzxf1Qh80/fppSQ6g58v3/VM3Fp
         87AuIXy/S+KWiKWxRGydqPcHwnTAY2235eUQQpftK6AgSvA29X4Tmkl0kSBZMlev+RpA
         7hvgAg/b8iGZxzlsTutrV7a2zE3rxYZ6POJlXFXCv6xV+Hrg8U4RJPKsM8O9sxGvIzu+
         ZrQQ==
X-Gm-Message-State: AB4q+uFOnREvWV29AfDVDGlSmxPCR1EzFc4EMRKUZib6RNnZgbY3nRhr
	aJA0RYz0VV1T01i1I7DpnEafi3gt0TQr6pnLEvkwkB3QZ9qETLljBIUV
X-Gm-Gg: AZFdTZc/GoQl2VIZuSqduuUhLjKlP1lskpuXrdJXp7b8ijojYRQYo6Mkd3RgQjlMv/B
	v0A8Ip/6ky/JJa76iUstZsUCkh1/lNyE/Q90kTu6kEFm81AhFSEKzg7S/Ui1xYG1T4Vu+t3kX1X
	PSnYtH47qCTupt5ELjiCHNiuo26iu0MXGsEVFKcxnPUDjrQdkRg3htIy15ASKQDsr19UurQiHDu
	EzwLer+WEwVcbgF7tI6uq4rnsLR4/TZo/kAY81RJ9AfdYY9+SwR9sq7tIFuT9Ikg6jweaOz8R3g
	ZxJGZITFqphgPSNTOXvtPU7ix1NKo1UnFdYypfmkn/HGhU8E8OLSuaqRzTzeFM6B5eKbTVeB8dq
	0qJYzUzttkzD40zfKZ3LOv68MB+jh4yJn/coSc4EeK3M7kV7Hf87VGc439BaeX3z3BWm/+701za
	U966F/5af12nKQcW+as2Niz8BIBlcFsr9Em+VyarlJz2K8uuvRF6DxFfn1TGB0T69UZSwZ7eHUE
	YQ7hYFZ55jGNoc4ttkNnHi6wILBoM/4JuQ5HJ2B+9eRTPrySztLUN0obesKrC8UaYbYIUHEfu4S
	c4gjCZuMIcC7fW1arY0s0w8kvRPxkK6ergVypnKttsHWk6muxOISilgP58z8+Ad8HDb3ph2wcQS
	IxNQkb5Ux3jIoUx6ZxG3ktvEiqJZiEBgUCvwJw17iK4T3
X-Received: by 2002:ac2:5692:0:b0:5c1:ac75:7a16 with SMTP id 2adb3069b0e04-5c385f3d947mr1175775e87.9.1796475337333;
        Sat, 05 Dec 2026 04:55:37 -0800 (PST)
Received: from localhost ([2001:2043:be0a:d700:bd32:e7e3:cfbd:5b51])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa54e9sm1466981e87.71.2026.12.05.04.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:55:36 -0800 (PST)
Sender: Erik <erik88@gmail.com>
Date: Sat, 5 Dec 2026 13:55:36 +0100
From: Erik Cervin-Edin <erik@cervined.in>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, phillip.wood123@gmail.com
Subject: Re: [PATCH v5 2/3] commit: allow -m/-F for all --fixup variants
Message-ID: <axQJTC4OZrsSORSO@vader>
References: <cover.1795562078.git.erik@cervined.in>
 <cover.1795867565.git.erik@cervined.in>
 <051b659965fb31ee7c074d0cd31719fdf2027701.1795867565.git.erik@cervined.in>
 <xmqqik1gs8vu.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <xmqqik1gs8vu.fsf@gitster.g>

On 28/11/26 17:51, Junio C Hamano wrote:
> > @@ -526,8 +555,7 @@ test_expect_success 'invalid message options when using --fixup' '
> >  	git add foo &&
> >  	test_must_fail git commit --fixup HEAD~1 --squash HEAD~2 &&
> >  	test_must_fail git commit --fixup HEAD~1 -C HEAD~2 &&
> > -	test_must_fail git commit --fixup HEAD~1 -c HEAD~2 &&
> > -	test_must_fail git commit --fixup HEAD~1 -F log
> > +	test_must_fail git commit --fixup HEAD~1 -c HEAD~2
> >  '
> 
> We lost "-F log" check, so the 'echo' before the precontext of this hunk
> that sets up the contents of the log file can and should be removed,
> too.

Thanks for catching that, I'll drop the echo on the next reroll.
