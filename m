Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797279533;
	b=NUNdpVReNyKIVmpfK6NXOqwQ+FUuprsCyONC5V/E2Z/W6jtOh1xifGgf9tlxiQu6pdO3
	 xLHppSuyjVzcGKrrXpl5hx/38+tJAkYMyBqe1MZmXiBUMmGonAVNqIHUkoYLKK/xaUNVP
	 C3uvReMRh2UgAs4adRR6b89rBuXaNv5x01upWZSmKgTBPM6FIq1oCiIEApy2eVJzAjAzP
	 rUlSXg4IMctkNs/D6C8yD6jqouXyoYGQtyjPlq0MR4UdNKRhEM0igUdGd6sdN3tS+FUg6
	 02zuw7ATEAKWDIQsjI14mOmFRIl0nVH/LMtrRp0VoIJC2yZt4qCnuIUpjruTZQhk81A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7jcR+fw5HxYuC5T8NILS88APv6JkOB+dY3neQtUZ50o=;
	b=owbz89JQQShsfYpD7Uwq1xyC1XhGoQFelI0octSda+O8bP/0RfMS4qPZnv9eHKu+lRSX
	 wSI/DySrWk2f20tl9Z0Xot6Zux4lSDRBoo1klx4nGNYXVCp0Sd7uVlOwORygoZjaxp02H
	 7jX8fKeYcEI2uVRwdLbMx58dLPPokrYCCnIm2UrZNbRKiv847MsY4yTJFlP67fMcpA5U1
	 ZV+LvYeayggEfugv2RogRetin7Ah8UC6FtfKuNwRKpM/M+aOqH/9g/5OYRpmrcba+FlxT
	 W0VbaWDbctXC7ieLRHUne+Bbw2pZWBXbKsgyJK+FUSchSh6SJfjZkdwWGXNAHGZSN4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGfXaFvY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40577606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 20:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40577606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGfXaFvY
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b76a7ecf59so26572857b3.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 12:18:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797279532; cv=none;
        d=google.com; s=arc-20260327;
        b=s4XAGSEG45sSXrduvrRmU8mR8wQrfsI4WWUCObH24UjiFdHeXdEQ4oeS8eb1GytGfg
         zqEsD6HpPAH9OITKj8IpK8hNUfA9GpNUwpDuAlmn2uHYiRdXN/T18hDynWrOW4Jby5sP
         /GFw1hWVAFmRs8Erd/YLsj8y8tpNiX85x+bq02WWtBMwg6Pd57HoOgHlNz0a5kDc0KjO
         a4RDgpYfGNbLIz5yFHgfqON5G6HK9+OclrnNQY7/a4y4jDFzKXvlCIpnG3PRTE9WHBDn
         eggZg0q5PCcqjhCtgeaXdyhB97Paw9SVs1dC9z0HVDH2RSjsjL239cADWCWs14MaoMWl
         RO8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7jcR+fw5HxYuC5T8NILS88APv6JkOB+dY3neQtUZ50o=;
        fh=wQgUnpXGUIJk3O3LwnS1894ThlxCNh3Gq2z4w+1V8nM=;
        b=ny37bm37nlI1Jfvnd4SF8k1CD+/zspZ2BwpsC5Z3JzZVpNdWGNg0qOrLIsI8mQjbYr
         virGvqrqC/MwX/TLFDGj3/CPuibWfT9JnKH5uVrkR4siCYvIzfI1YedVBA5KgIhbv0Y7
         tFBm35a04PdYvyDdFdZqPJYBeuBlMbSLnPp2URoXCxBYJQM8gdOlQwu/2Vr0A8omzUKf
         67kMWbB7PNW2JuEeZoytsRcWzZBK5slyFMD0BwT5x3HvZ2CNn+M7jIBCVV6cEfoa3jz6
         aF7F1FSGc5p4CrrrffSVWXDPuu66RP+vCZueBCc72o/guXusmHyQFprb3UDAmDKSNtnf
         26aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797279532; x=1797884332; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jcR+fw5HxYuC5T8NILS88APv6JkOB+dY3neQtUZ50o=;
        b=LGfXaFvYf2/re2+UQwVkfgx18Q6YxAIOen2/vK6laqWs9PA51kkn+RfZK/RyCAXQNj
         iYPUgpSECOY13R1IZ6O9pmIF+Xd8NmmaRIRXhTozZKumNOvPyWOMkYkcHCOjMrtAGBMm
         YR5xCYx6hb2jXd4888Q8ZJiN7/cBUYtwRAQL6z/PgWQF3Y6f2z3r1NbdNYWiCSatVJKh
         wfJTz73tcviKslumBkFMAbYVgXe8wIHdRCrPc4HS4GO8M2wnZP+6autspit4EruqPz82
         Ra3JHaZPS0aqtLspQxBUXEwGgz13/JIg4FpGwFWCz8nfaOsu5CZ3uYXTbkAe4bClTBW6
         PlIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279532; x=1797884332;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7jcR+fw5HxYuC5T8NILS88APv6JkOB+dY3neQtUZ50o=;
        b=DhuE8P4cqh40bvzgcZHGE4GRe7asOU+srrvz3HltjLiHLiubg4+EmQgKGUdZj73jSc
         FO/e2yrd5NL27YmuB0h7pIAZ+gBSsox80oppzaf+QeYOofPFA9ymih2eSOfcpxuECxAP
         lb/Mhfb4P8u9unxbRQnZHaokz+vNcYnHA/FxS0Xg1j6/TE9/0eyxAPJaBquKCBQA/o/L
         lh1WVKsN4DBiztMW1fcF5r+Mj0Gx+1fRAoLxVwu903vEgaocvm3tDRUIdG0RxNXZ+XiK
         FxPSY1xcITVK8R3gkxzJx+4XHb5w1s9jxHIzFult6uTjrGK9p2qr7HZ/pB7oM68Snf7D
         e+PQ==
X-Gm-Message-State: AB4q+uFmuJXBTF853AMdM8rS7T4Ml+dzNcyVF/PiRbYFsLibrT/2axzH
	xcXO7g6ZMLuYAXG6NTLRRSCzyOThCqUX1KIt8WZAwEIWd/r77RhmPEoF8KOmst8ON4MuN9RuCaK
	QCpqbCBJ+levHhas0+eYs++VUF1qVSXk=
X-Gm-Gg: AZFdTZe1znXKf0E7fv3ZWs1T8rYVsRCmNO3F+S79p0oMlUoU3WLCBuKxk2hT8mvvL9S
	XaYfy6VEVR3XIJkxwhZtE9P+6OH66xAl49EqRkWmukuExXw4jRt7GOwlIBTPOxKMq+WBgm1q7ub
	g66tIqElQ5/x5aptuLLwMazJqdz/cVTqnuv42uf25prx65Q6/aLkD6MzeTKsOJdggm8xz4StHZ4
	3bXlMbFDkJQyVdgv0VZXNrekKUMcX/roG0ZuVcZbjj+l6Kkefgght5wwhmjLxJydAjr9GTtJqdG
	xn27dzuRkP5WJdt89tdDAA6TZNS24RtCXCe7z88DIkL47Bf5eL1vMRc+haM8sKK7AKftEqXKrU7
	C623oCGvsOGZ/NnIYBj0Y+FIiAt1NmPj718xPnQ2oK98pg5KF4Ifcm0le2/vYDD8vTnz8WYRbDw
	s3hh+Ep7f1iyyjdIWM4v9l2Do=
X-Received: by 2002:a05:690c:112:b0:8b3:6d4e:3f60 with SMTP id
 00721157ae682-8b7776b963cmr28994497b3.61.1797279532157; Mon, 14 Dec 2026
 12:18:52 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
 <66fb80ca-c203-460b-b6b6-4b9b44e61a28@gmail.com>
In-Reply-To: <66fb80ca-c203-460b-b6b6-4b9b44e61a28@gmail.com>
From: Vansham Bhatia <vanshambhatia66@gmail.com>
Date: Tue, 15 Dec 2026 01:48:40 +0530
X-Gm-Features: Aa3M54rSHsc6_GjaoZKwEdsxPrm6FXl404u-eQCec4W9P8h5pdBiuisPcDz5sVo
Message-ID: <CAGA+K6PJFaw8Ga=SNs0z6ATqXcHhV9LNiyov+m4hYkF2x-rK8w@mail.gmail.com>
Subject: Re: [GSoC] Introduction and microproject: avoid suppressing git's
 exit code in t6407
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 14:36, Kaartic Sivaraam
<kaartic.sivaraam@gmail.com> wrote:
> My current suggestion would be for you to feel free to continue your
> contributions to Git but be wary of what projects you apply to. It would
> be better to avoid applying to large projects (350 hours time commitment
> ones).

Hi Kaartic,

Thanks for the heads up and for the links. That makes sense. I'll
avoid the large projects. If small or medium ones are fine for people
with a full-time job, I'll apply for one where I'm sure I can give the
time I commit to.

I'll follow the discussion in the issue. In the meantime I'll keep
contributing.

Thanks,
Vansham
