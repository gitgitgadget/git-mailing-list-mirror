Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465940;
	b=kg91JjeOlFA+n/Ka6WvmUnqNZlr2lTC6vDsQqcp2qOWDt21aPDT0Bh1BySOicrEzGVPa
	 /Mw4zKD66/k2tgCLau/mm+diy0WMOQO9og/ZNTXCRyI0kLjBO3jkmcPGPJndltyovnzpQ
	 pim4O3gweLg3bcAQIOtgNYncX1MJohELb/jidDvF7fMTMydBxE4Aph+bw0nPbBHuk1V57
	 WN4tCXeOmnE9rqcUsXHh46dI4L09lG10KRXwpXqN2pbmE3qyCoUXCe4DxPKEe8XPJOHLg
	 jZju4GMCYm1JZBoVKr0fsAgRXOebVK1vbxvz5McojaO7e99TID45CVYRAj7KlfNStWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=U30tvXX7mqrZbW58FR1NSDHv+vIwjIhuZXSnUMQtzuA=;
	b=fzsuUzcZwrG5ALx5EQjtyWPC/gCCZ5Zmo0irHxOjgRBEbJez/sulH9y1vr1W3kWUxupg
	 uNts91vgtuzIi2wq40t78BptaoxjWAYuqgWlqx6m3kSwZOVUeeMHNLhyDvY7DNJgOx34l
	 eMM1uNsoSv2l5oWIAJCQIUbPxGdXr7jH1MmEURfWRSG9yM8N/5m4YxS+Zu+POSXWEIFGo
	 8DzPQBlr9CMMceMLOdrwvLO0p0PPhP0n/WhQ+L39GnYOwIWxraIs7vNFGRJ7CPaUuE5Bp
	 FvOnDTDwFQ9+eLtwVhpietyetcwhX/GC2fIGdFjHaNWyAxENoVE9zcuc5/hHx9BLCvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V5/BfvhV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DADA606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 10:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DADA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5/BfvhV
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f06ff94acfso12401755ad.0
        for <git@vger.kernel.org>; Sat, 05 Dec 2026 02:18:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796465939; cv=none;
        d=google.com; s=arc-20260327;
        b=X/4RGCSti/Oxi6E7400x/EPKGHWP0J7+VgvZOVJT+QG/Jyf6yqXzG8HhcCuOBTuoB5
         BRZ/kO4RhyP0zw20U0I2im1V8mwz/wjrPe2ttMhMt42lUoJ/WgeLCC0KO9cn6VLq+KzN
         hSzEdojBNg4LG+DAdaoWJtaE76uNptA7uQVL20pL2+NYII6ezfkHGLCbvO0XO/XFUhJY
         jsQ80A2+gNkJBVVgMnIWqgwAXOfZukKo67ptzSH2gl4c8YcLIhqE/L3nun22JDIOWHMT
         Pw55b86+6/lIGfKba5nEKKoxlqZ3TYHm54OKn/Oo7xaIRejY7Oqew4+cIBzWV+n2dn6E
         rkxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=U30tvXX7mqrZbW58FR1NSDHv+vIwjIhuZXSnUMQtzuA=;
        fh=JKSMBJ4XQ/yb6a5KPOl6AH8IVF8QTYoJ6lZ8ieWcXjI=;
        b=PbuKVEU6NGL/ikqZZN94TD93vLLcFR5uxaCXzn1wttLZ8DsGLUBfIv68yskMxx+TYt
         VuIgTPhrNDjbekETIOapk3vShcvLDJ0oNsr1wA9UcoWnX3JsORAt332kYdqTEm43HpPd
         R1NSjw9USDDa1ZfL28RdB95sm71HdlLNNQHrCQB9H/BJxGrrP29e08anuWayBVrsJv/0
         EO3/tkRT7ZOENpWcbAReH8gExXyzbgmnvCBsWRN33IF86n8lORS7TxSzurVVtIGomD9D
         qqUqaA69FkJRiMTtk/n0QSGWHVdOny3wK2epVoPQ2x6kXebzEGhxMCCfoCPmHY02GUJL
         KqAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796465939; x=1797070739; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U30tvXX7mqrZbW58FR1NSDHv+vIwjIhuZXSnUMQtzuA=;
        b=V5/BfvhVwtGUers1FTMRLpd1i04PjWi2OZShFBR333BfHtnnO8SkzOeejxvSkZqhOG
         zfiNsn7WSS3Jkm7xYA00mZx9k02XdpBUSTBKJrBpdLT8n9KthcudlqA5YpM1vU0kHUHq
         vw9Y1AXAZFtwTRNfgCX/upJHRLHfiWIoPVU1/iOL/esNOcOd934VDqZppTQ6Lda4GB4U
         QGfSoMNePlHNx253KzDTXcOfLB2s9BmmLzfu7/1Ygv1MoDwdFwlIBiARDZXNQsK+FMGC
         3bT1OpewpQRaSU716XQV7pAMaGElctphuz79+EOt02b3v6ua5r2IFLTSgHIh3u5VMYah
         HXDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796465939; x=1797070739;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U30tvXX7mqrZbW58FR1NSDHv+vIwjIhuZXSnUMQtzuA=;
        b=m1Eh5JJBsxj1NaNZ4+65EK8626q5wMXLI6zweffXQxRNZo8pdVbR1NQtHfzSoTJcvG
         f/qNaXslLfxWNcd5YVok77FPHrCjdVLmXuD0ZNiytO/hNYDyHysM+c+ejvt7QxgwtfZd
         jsLpp7GBR8w4p7iQpRobUHmo/WfwhwPOBgZHFwWVtFu/oUm+lTbixzrSogDv2EwC9B8P
         CKOgCRvYInaOiXSQCQG4hLM5tDFvTO2/J1qWSqEfJkGINqqRIBF5nRDRbYji4bdfjybL
         Y/+o2NX7MuSjDxhHgXZjG3VgMkjRotje6Z6CK/xCZoE8FO7c0Ota0zaH5+a8wfruhdJv
         Hrlg==
X-Gm-Message-State: AB4q+uFDGGW4s4IKLnsP3ofWTPl17NWQs7V2Wd3lCxAPMmmROEeRbujE
	U45gaWzLeG9AdcpdPaIueiy0vex2oWyAsaywWGaz0d44yeIC2Qdqd+tiZ6/Vl+Tq3cTae0oaRTa
	uXv/L1jwC9INuhF9BSfn+Gqqqs1tXYVY=
X-Gm-Gg: AZFdTZcNQwIKknukpfYkOZiUA23gVk4IxAZcO6UqN1S88MVnxG9VP7J5H1WQyw06Nd8
	2Bjry2yl731sJ4oC1NhHmcEJyj3G0AzvQLnHrZWgyVFeRbwPjYdicOcNdtJFfimXWpg7uE63s7U
	dVrBsGPc9XgQimnRKLP5ORgeKiTO91Km6Ar2eKK+Y/TQz1nymm7epykLORhy16ATHsnImvG6e3x
	oAQy1Yn2Zy/KchRt9uuIxy6BeU0YQ1wNZaAFuNEphw61q7WcvqVaGw8oz4eiUwg5uaLtwvcNOd4
	BLmKtO4QOnexbJ2ANlZ2J7IEcZQ2b2h3sbAbZKP8wrh3MsMBFi872hgtTJ+TdOq/h0VzL5xXlw2
	S2Udf3Czci9gKT0xESmgbctKwGS0bYV0xfDg4qOwfd+pdf1dF/C9zYsCk/dimabNP2krSZTcz1Q
	jLd9tNqOdetbsqaOM=
X-Received: by 2002:a17:902:c949:b0:2ef:e563:d2a2 with SMTP id
 d9443c01a7336-2f1ba233412mr43506005ad.57.1796465939419; Sat, 05 Dec 2026
 02:18:59 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Torstein Eide <torsteine@gmail.com>
Date: Sat, 5 Dec 2026 11:18:47 +0100
X-Gm-Features: Aa3M54qQkrJhJb2sgdMT0B-G2TwfSUaYl9qXYXC9Nw-gynh8jKwPN-YnaehXuo4
Message-ID: <CAL5DHTEfYZK4QcTN3iUdnXb9mwKbW0fqm0sgP3Q4LuVnBcXA4Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] worktree: add --reflink for copy-on-write worktree creation
To: sandals@crustytoothpaste.net
Cc: git@vger.kernel.org, gitgitgadget@gmail.com, nevion@gmail.com
Content-Type: text/plain; charset="UTF-8"

I'd like to express my support for this feature.

This would be a valuable addition to Git. Thanks for working on it!

-- 
Torstein Eide
Torsteine@gmail.com
