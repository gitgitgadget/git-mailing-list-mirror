Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713654;
	b=d8cBdeZubBHLaELXDHtt2VQxr3GH4Wr3kvUZoVXr7+AVFADNtYLrK2cLpitLGyHrK3/2
	 3AeiGcGSSJCeEuJx0+g+oXB3dhYymqh1+ZfrpQSxzgXivSXSO09eOuneh/VpWrpMabcEY
	 9LqmebyaE6yeO+DBnSsV80Rgq3BG10cTZue4FfC4iJ+DVSzJTlkh3YSxrtymRbb6wYrG8
	 IAM2pVvBwqMrzBt/4P5jJb7fCL0wNx0upQZVssFL9nqhcyG4qs5JrWAOqEOfwiyWsGu+C
	 LsU0Gxde/EJ+Or5tn3+J8BYVyGBuq/PgkTtpqs83XxMxBpLftap7xdZfsoZscoX7Wtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HwTmdADJ/hoqoWzm5OHdFOh1+UHAW/4oBVocYjisfqw=;
	b=Empq2kYfW8TcOXe7hbZ2mme02i/IxOKrPHp7vPQzhfo6mGxDLKlRqfQSWhnuJSy3pFGo
	 HJvKconp9W4LDlT6vrG5tMEkG6vRTzdwcx04tWphvFECaYYUAD9jMvbAJuOE+MwDErElo
	 7onnKKlDf77eA/Mxt6L7obhkGEJI4chORbzZDKQJmz4Ly3XCa4LQ54IYjUcYahB5ugGzA
	 RxnULFcRZ4DUFlyWjSbDgOqbL/ec9od3VbYHPTI0EV00Hha8nNwESY9d+UWBJdTU0Jelf
	 QqSy2UmcEejL7wCh1aH8lVwqC98ItBGZQJGnteGSsq7mdNun21f+STjc+T2ZTkV1unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzIdTofX;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD75606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 07:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzIdTofX
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86408192288so534049a34.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 23:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713653; x=1797318453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HwTmdADJ/hoqoWzm5OHdFOh1+UHAW/4oBVocYjisfqw=;
        b=WzIdTofXf9E1Lucj53JDAVll2FKpknSjDLXjjr6nuseHVd8+nw5NyC/K+YZzGi2ViX
         1QiueS/EeflCBetyVYn7ZZpc6W5D3Fgy3iZwcfULFtkcsd0Mp0XHl/c0PUofYzjL9Y3M
         ajnJ1Z3z0G9htj3uiiaZnPhcN5Lj2/62xYEkOyVE1fIYCejTp0uHrpEJ/7tH+6dC4ILH
         gzx3BcE9g5ohVSmpAj41mQNEg5jhawFYDgro3rx++7GULf+4Czya2aZmXU+eZl5TPO91
         8aivoaq9SEMNBTUtBQi8BezpBAV/1Ye+HYM5t+pTnaIUlVA7bqGP/vi8PUikYYD9XTDP
         XwfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713653; x=1797318453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwTmdADJ/hoqoWzm5OHdFOh1+UHAW/4oBVocYjisfqw=;
        b=vwsp2unKOlw4h1BUXQBrLvYIx/28XCs9OBcBik6aVaBLmd1G5o800wSGgLh07Ecf/4
         FIb30VuK8VB2l++5grMCrnHJgx0xfvenWfUE9dD4d/Z4iyB5zaPSy8kzwwPYPO0D0h6l
         O+4O9B9lNSIlYR2GpRZkKuDDMNNxG+shS4j9jI7dpyyTwaSRF0aGiSdZtrI8FCgvlKvD
         Ad1BSBXpaqy1wWr62G2cYc81KZYn98oRL3+mN0VinXot+5z3t3W5Zgy743fO5Yk3fmKK
         ekXOiaa+jW6q+KqJbQw0kBgDL+bG3Uy+M0Gz9JfxfzjyRcjsp/4I5DS6TX0aTEV1XpvV
         yWoA==
X-Gm-Message-State: APuU4Z8Qi+VHvLhmK6Kw/EgvUELQImCLz19wZUz4ns8ognN6C3iqhvTm
	/OCeprkwCLclA93udLnlF2sltkvTjsgIzlWLivh+NzbePqkd3I9o1Uk9JxySAw==
X-Gm-Gg: AZFdTZc6V+4BUjecFWmjo2tJgUQe4SPXUt2N4v20e+iNIT9h+vAhFDQuqwd2yVb0Chl
	DjNfJDPa/rqJ8rogrqhHwooqflLoPctKDybglDSla8MJrJCr+pkVCRq40RjA9uBOskd2br8ZUSk
	klhRhADDVWvvELBD4EyA+IDH7m9+jDV8ERi3vfTJ0yjru+G2dFe1d0bfntqcxEIb9KKZuCTPpd5
	yHhHRzt5bidlGlxi0aZymBC6zJM7L7elSVByaqOYmPMIJxjdAgdcwf+qw61freN0yUAVRjdlg0f
	BundMpCWbHqDQvQpSI0e0kxy0avKBR2dpwIpY7yG49uUPA4JqbZ6BcYn96cANCqXqtmtJ8oHz7G
	8BCla+dMZC/TShkQAjSHk9yeNoa3/4mtRFnARSX5yIpJsRvVBLUKEO29OjREzzRiq5b9kWs99nx
	uB7dt2Z41dQSeaOL119yx93dE3Y2bkU5KifMiRSo/nNlf7csB8obzNAoABLfEhH9BEqnS/83Exw
	l2a/qvBdYYzxJMc+lX+e1PF4BsvPEfoW5N89NqiZulkFrS5ADTMdnctiu3O14Vbq2qUFwLUWeQ1
	g2wdR8AqLBLSjpJ2AoUo8FEjnEklr98+piA8KRfqDb1l/gOYxp+J
X-Received: by 2002:a05:6830:310c:b0:845:614b:eab9 with SMTP id 46e09a7af769-8642a29e26bmr1712117a34.6.1796713652808;
        Mon, 07 Dec 2026 23:07:32 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f83316c2sm13245796a34.20.2026.12.07.23.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:07:32 -0800 (PST)
Date: Tue, 8 Dec 2026 01:07:31 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 1/9] t: deduplicate `graph_read_expect()`
 implementations
Message-ID: <axescYJQiAq88Ei6@denethor>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
 <20261204-pks-odb-pluggable-commit-graphs-v3-1-85dafc8ce396@pks.im>
 <axcwpaE_keLRy39v@denethor>
 <axerazhCq0tOl-p7@pks.im>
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
In-Reply-To: <axerazhCq0tOl-p7@pks.im>

On 26/12/08 08:02AM, Patrick Steinhardt wrote:
> > Do we document anywhere the expected calling convention? If not, it
> > might be nice to add a comment of something for future readers/users.
> 
> No, we don't yet. How about this?
> 
> # graph_read_expect <commits> [<options>...]
> #
> # Ensure that the commit graph exists in the given repository and that it
> # contains the specified number of commits. Supported options:
> #
> #   -C <path>: Read the commit graph from the given repository.
> #
> #   -c <chunks>: Require the space-separated list of chunks to exist.
> #
> #   -v <version>: Require the specified generation version.
> #
> #   -o <options>: Require the space-separated list of options to exist.
> #
> #   -l <layers>: Require the chained commit graph to have the number of
> #                specified layers.

Ya, the above seems good :)

-Justin
