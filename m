Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796779062;
	b=U1BPLvyS/tMBJ5K3ZUi699ZoSBgG30PHMOICUW5HsoWqYQ+XA9pucIJoy5Cf0YcUipJN
	 za+4Q2Xmh9wimMQfTPcnSotTaDGncs9w2vn0vIzz1sdcD4xfZMYnCodj4LgJbpCtOYGtl
	 Gm/ZauJHgp520jJ5rlpXOQv/L5I3hQ8jH77T5Yvuir+WjGBNtyjU/vntQiH0Z49QQk0KR
	 TsIJtPkkNh9J57cFncWKtVinzlI0X7Hs3IFKA7rpO8c6JWLDX5EkkoMMeHr+pVkYm6UeZ
	 itgX9RgZxpI+sXfmP6hJYPPCAb6frWA0urs2vtPnjjFnTv6Fs8nS36AwzsGdEQn6F8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=m7ADLZvcAMkE4XFvx720uBE7VvmHNDX7uDktI3qYNx4=;
	b=CI+oJa9UHt4n+2rZBqWlCoHSh8VuRqt5mwYjf4ZICSKbMC+F5g7claRsD6DdHexIw2zh
	 Hz39UXEqJagszZlq1EljncA8nG6nu3d8txxEE0Ve4HNIJppIQJkCIyIzmCeTPGZCo85mW
	 vvg8rWuuouCDJEA1TE+OdhNpR1Uxc03pzVDKj1cjNkeIn9d9Szjl69s6gYUFYvmhG3z3d
	 N0Lovjbvt/XEqn4a7j3l1d5Ml4aKsCo9BmydOy0l92a1/AvPdNOHzxw9RnysCoeDwiOtQ
	 yFgr0hvmU8ETHRsrRGME3IfMyUeIWQ29B3YBhgg3Bh6E7jPTKyumNGeYuLHEuwovNdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m9XEsGdK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C13606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 01:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m9XEsGdK
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so2783a12.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 17:17:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796779061; cv=none;
        d=google.com; s=arc-20260327;
        b=ZGCpRJL3pSgtJqMoOVuWeSiGI4t8/lAij75DuuiJqfAfLrvyAGOfB1EJRfyQeTSMjc
         LgJKe/c+J9WeHUGCVH0obTF+RZxWtNDDqaUhdbZmIzuloqm/yn20gRQQrdDAehRLOX6c
         Ro0JGYK4EYlkJfgZjDmbkhBU7+D9rQ8NGmc+0NvSalhJO+gvM4oivyk1HZaj3QBPHuSI
         OoaS8g7MnmT3029/qNGhOwNUj9s2RsDPB6per1IK66TO/WHJs0t0JQM6PA9UwOLUSlmO
         7tN5FVexDAEOX6n6sGeViDPHqcoquhFeDurXQ8N36tLx8NsuYBYLtr0LTB0Xb7NktMai
         7fRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=m7ADLZvcAMkE4XFvx720uBE7VvmHNDX7uDktI3qYNx4=;
        fh=zDvdUF0eUAc1Ie4/dJi+qMas0LEQN6UdHu2wdU1RcZ0=;
        b=APF/2GzC7Ft0Oc3dDE71OlZLnzdXHqM5mqyHZAiFgh0gb06o+jlpgxoNkSfArIs2SC
         p77eDZ3Zrl8IwRi78Dk7XDJHRAsz2jXUvGdsaxoQZFV4b6lI5anVJRGA54+2KSJdQNQm
         c0C+eYybnAWFE3WcLEGrN3jjEDeNPiY0ciSxLLcaQg0cve7LLSZqaTZLc6445hrifNeo
         +9j1J1V3XhAQz0ZM3jMUbiH3PmqewJ3AKaBt4biP3D597VXYWTSCchL47nGaVShttEQG
         f+YNxSIg8mOXoyfNyYqZpWORAw4xzGHUlwBF6zxxFgKUtCXIIABHAhGP2d+shi6dE6MW
         zD+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796779061; x=1797383861; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7ADLZvcAMkE4XFvx720uBE7VvmHNDX7uDktI3qYNx4=;
        b=m9XEsGdKuI/NqDQ2niSC5a38zvZSWesP7qmtgjaB/ILeX/n7GNtKcsuO4lTX74gR+Y
         RxNu7Jw/dtlXPEfHMPuj8yBHA6iSoSsQu0kj06hFkD5aivVCmPq1Pp8hTYt6LRvHMwpb
         6W0egbI6g277PRBHodKTOk0FTVa4CMCmnoOzfsrq26KwKN/MYsHNyDK2eYr7WFf3ecv4
         EXEc/47cRht9hpHuXCfPq+3LUa93T1oKbb2jeU1feVgz7VCLYBUpa+C3c1aoYKpFnNXE
         CfItb8/cZVvcS1gbtQzlNQdltt0KZyAJxw7MAYglOc4bidOMI/NdNAVGs5rFRYkuEFWU
         M1eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796779061; x=1797383861;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m7ADLZvcAMkE4XFvx720uBE7VvmHNDX7uDktI3qYNx4=;
        b=Y/Z9WG2KUidGI+fGPe1i888DeoFjfaWoyk+lzZi2LZykovdQf6YCUzyIT1evdlmAju
         dooKfJl0s6ypIDUPPRz2RTTIb41uQ7f89SGkd3SpgvvXM07Dr+Fm50qtQqjoP74+nEyu
         gPLtCg3wRQT1cQrFAtglI2dwgczCpQ/7mrhyINo3DKyoo6vDM1ROoKebAwf0dk+PzRLo
         7HjW/QScYDZrEyVneER3S3CSduedSmv37dZ+o9jL/eTl8H0Yz9agVvuvXqnhAL5s8iQo
         TLu4X8PUOfDafaMXBc4gO/tjFQzgU+P36YwqwR8UthqtnWouSZ99wXkg2PM1ebiujI3k
         KpEA==
X-Gm-Message-State: AB4q+uHnN+qRv31AceyKiI6fZqp2qYzalQ2v6MxWsAJqUnW3c/R56e9b
	xTq9cX1Ld3UZ/LTbK8vY/8JNvhpiBo96sbjrI9wHSnpaJEBEC2kRyVQVaLbbV0AKe689W4NwHLG
	EPDUf84Qlf7P1G6dEYDsMNLLQ7zGuPQFXdebTBGMfnl915tkUgdvYSQ==
X-Gm-Gg: AZFdTZduOWMg1zAGrfYY0uCoJ+L4WodlXQRTima32MlFcn3ZS/OJZY3LGJ/Y6t6hVIN
	l/lB/r4TbKytzNwPSiAsOfyhsoE4afxB3M2Fy2v8a8GcEOUgXc2TLk3Er0t+/Kwvj0zQCpJc0rd
	Wpx8bf5EzsvGdSmc4lEHQ+oPFwTrr8ZB347q4Wm8LmPo26vdpu5qWu+LFnZovQaIVYyf+p/SdJb
	fZA066+xYo+/sDdUqnt5MLoisRVQXQp/67y/2zUV6AISyxiKqN0Zi9+KEL1uaQlGukNY+rccx3v
	F+/mFE5uyp42o8BctNq0YrEr7wZEsN1Zi8zFUEFx3rVYlqGlUEcIqebLFhtWkJfejtyhgyxaFy6
	3dCOnd0r5B8To4hWrNwNmnuV3SRFlbkYWva8dfU0P13FNxyw6jwCjXRC6905PkGT4yBbkAo2Xyw
	Zf965UxXRBCDP/3N0ZPTHZ7EY/c35oMPXtO+JOXquX8aHxcQcZVt9J
X-Received: by 2002:a05:6402:a58b:10b0:6b5:70a4:c77c with SMTP id
 4fb4d7f45d1cf-6beed11e9cdmr9878a12.11.1796779060181; Tue, 08 Dec 2026
 17:17:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 17:17:39 -0800
In-Reply-To: <xmqqcxrbwa8b.fsf@gitster.g>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
 <817654ef5948f8f42fe2e4e7259c59a6887ee29f.1796672422.git.gitgitgadget@gmail.com>
 <xmqqjylkxie5.fsf@gitster.g> <CAF+mdidOd6isZVkfqhUzJVTduBEJsnszFNq7W8cTB9DDeFK7=Q@mail.gmail.com>
 <xmqqcxrbwa8b.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ravi Mistry <rmistry@google.com>
Date: Tue, 8 Dec 2026 17:17:39 -0800
X-Gm-Features: Aa3M54rCrv54kyjaZfNrspkqxPJqNA5rXuU4ZuTsUtwiDDb3yColhIKxPGZ6VsU
Message-ID: <CAF+mdieA-M08KifKtT5ggYA4DAAh1krTcBhUc39Keeky-aHjXQ@mail.gmail.com>
Subject: Re: [PATCH 1/7] repack: do not filter non-promisor pack with --drop-filtered
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Siddharth Shrimali <r.siddharth.shrimali@gmail.com>, 
	Christian Couder <christian.couder@gmail.com>, Patrick Steinhardt <ps@pks.im>, 
	Taylor Blau <ttaylorr@openai.com>
Content-Type: text/plain; charset="UTF-8"

Junio C Hamano <gitster@pobox.com> writes:

> Yeah, that would be helpful.  And the "--exclude-promisor-objects"
> option is also involved, right?

Yes, that is passed to the main pack-objects invocation as well, so I
will mention both options in v2.

> Perhaps catch the combination of --filter-to and --filter=<spec> upfront
> where other die_for_incompatible_optN() calls catch other combinations?

Sounds good!  I will move the check for --filter-to without --filter
upfront next to the other option checks in v2.

Thanks!
