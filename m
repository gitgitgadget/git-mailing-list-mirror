Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871097;
	b=HY5ATzUlbn1OHbDUnvBHEVRmcD19QLBgxboysN6ip6UeINm3kYrzM6u7FpzsM2tfDI1V
	 TbhRgXWtk49TK+tGHx+1wGLbYbET9rrtJHL7qdaDLL8Gcw92VJ73ZRSeWfDzCW1Gk8Jqp
	 C2TJ8KGNqi5/lUnALKhyYQTWp43ZtT1HGRcpjk9/pHzU5W8yC1wGgPorAeUrmKPIeJIY4
	 PNkcsycM4vpjlGQnZPxzwdqtIVBF1RXTk4otWU+gC9F4D4ZoI6Svg46ru3w+A0Op5nrj2
	 degJ6n4yaJy20PY3Rk5JwLUngNoF185sqf96PP2kgnRmHRQi/bvYPMZ1Jl/axD+fF/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871097;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=FLHXcUPGyFb1onHzctqcLJbM4nK6Cd5qUOfhYPn/j7M=;
	b=zZZwyHIPqus9dkWsLlNeSR6Dg7cslwVJqR0B0aVP0149gx67x6ybv8Wx+D1ovlYAwqOG
	 AcUMtUotAJVsIjFrvRR+Jyobzz2AZvFeGr2E6zDkVBj3SCqYlmr/PSdNRn6CFnh6axwcD
	 3rY+H6G0Em+QS7cz6sjN5s2Wa+3kUgIUe4vwVBNc+9vJFs1KT+7XzHy1uO//QCp3+Q5NZ
	 XyZDgrO6EHajxjhY+GewWl/kM1+kb+k/sPi9eS69vVptIz+TpmfKZYOT2AXvJQ9X/uJGj
	 wldiTUkIMkQLrHnDfOKPaHmvuM0cZr9Ldv2lzjWnJfwfUjpmNhBSB95mWZ4hL7HQWqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=g6hTslVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C45606CEA6
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 16:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C45606CEA6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=g6hTslVh
ARC-Seal: i=1; a=rsa-sha256; t=1797871089; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Y8xYOeLQfLCn6r3rAPKqLnuPr5h6MDrpdHWFZJpi5PTk3sfvfX+1NbGkgfp9f+POmHU/8CVyWwAVtFIsJgpxhw8n54GasMxONsn6SFI1KI6zTvXcmaGGTJCtRoDkHkfY9P8QYgCSVVcoA4c6URdFuSjEXr7F2nCLG+IsvPbVinQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797871089; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=FLHXcUPGyFb1onHzctqcLJbM4nK6Cd5qUOfhYPn/j7M=; 
	b=F9YXOrlAteZwS4MFIAGlrwNEyaXFEX8AYvz5DfI0Cir0iB2TWvFdauj6EbFVYBjjCTbE7zconDZMvjCGaN1n2s/CjdgREJ+jdKBWx0W+uxe9pYlaBocPNgx+GQ9v2PP8KkRGKW4Leh68nt1iaarDQKegf4r4qXkbo7hzQl60XC0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=vmiklos@collabora.com;
	dmarc=pass header.from=<vmiklos@collabora.com>
DKIM-Signature: a=rsa-sha256; b=g6hTslVhpTtprJf7SFfsA2QwSU/3Hdc23v+UrzMh/ei9Tx6OnOKmYqEvmf/zfvMsiHm4P6b0sb+f+OKeB6aa4wJaYbsjPPVgAZXMbR95iEwgXOZU5pmI60mtsXc6n+qhasidLhPnWYcZjSpYqctTkDM4Wnx9lowuSyQe25NTojs=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=FLHXcUPGyFb1onHzctqcLJbM4nK6Cd5qUOfhYPn/j7M=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179787108756128.687499423628537;
	Mon, 21 Dec 2026 08:38:07 -0800 (PST)
Date: Mon, 21 Dec 2026 17:38:01 +0100
From: Miklos Vajna <vmiklos@collabora.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: szeder.dev@gmail.com, ps@pks.im, git@vger.kernel.org
Subject: Re: [PATCH v2] log: fix -m --follow=merges losing the history of
 later parents
Message-ID: <aylV6Yvin4gLAaf_@collabora.com>
References: <ayWfKQ3s99bHtJGo@collabora.com>
 <xmqqjyl6p8ft.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <xmqqjyl6p8ft.fsf@gitster.g>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.857.76
X-ZohoMailClient: External

Hi Junio,

On Sat, Dec 19, 2026 at 06:47:50AM +0900, Junio C Hamano <gitster@pobox.com> wrote:
> > Indeed. I've moved this check to set_pathspec_to_single_path() so all
> > callers benefit.
> 
> Nice.  This explanation and the actual change since the previous lound
> is probably a strong sign that I am talking to a human? ;-)

Yes, probably it was too long ago, commit 1c7b76be7d (Build in merge,
2008-07-07) was also my fault.

> So unless others object, I'll mark the topic as ready for 'next'.

Thanks,

Miklos
