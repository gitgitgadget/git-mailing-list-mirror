Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797897305;
	b=e6usvBpOQGV8N6FZ9dgJKyerVmohM0UP1xh7d+1xZJBbSP6Jda2LKpECeooMKfRSN7EW
	 P6Gr7CJUmG9lpgJ5lrck8vpH6QWgcL0FMBvkqH6UJbb1JUcI2p/YMy+dnEAIzlJCN2B0Q
	 Vz4+GDsY8bgT+rQqgKl1nZt/YIPu26hxoJo/651uG/h6mnTwXbOClDgxIHwnYi1JKSWaJ
	 bqW4q4kMGW8LKPCj3AYcQXbnW+JBZW0NMzq9llIdZI3jLnLkIPQusuvIG+/4yTQ/tG8/s
	 rqvF8xvEdSI+msunbGIKOdtHbee6WK6Ld3wxyLDlNsUHuzfhQj8gOpcPPCJqpTnzBug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tYA7pjSPAnVx8yu/BgAvfuyhB0fie3LMXY1Yh4lBHeo=;
	b=bOpXt/FA+JMNANxOEP1MI72+EPHPgozEBzKvTkjam4cqrEg5LlTBOGvjlCVseJbXRNkU
	 9NAHQVdWlWbvMJKZoTxWasQP8d2wNGFdO3Dw5HyCEfwKH0BWmMo488y5YPoRESKMVlqH6
	 aGHTF1iW0tsFWW90ynfSYIyXBKyUejBlmp0hN9O3u88RgrfGquwjVTHodkbvWDmtrTSpi
	 3hX8x77r1YoqpTDPQzvrqIETeecvVbjhyH/GBO6yCm4FTaKOjl9sI8OfNr5w4K3mFqval
	 lJmFJvvaPTmpY04niCHuMUan9dT/t8uy1GcS7aRtwXWZQ6eOo+kM28cfF552mReATIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL84Q9Ji;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5647606A336
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5647606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eL84Q9Ji
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c530a7692bcso36188166b.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:55:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897303; cv=none;
        d=google.com; s=arc-20260327;
        b=XSdJPZABgwDjwZfeSo+WAGqZi5vmg6p4+QYuT5G8g+R9liwB8cGZhmuKxV41S+Fmrk
         EZqYu1X4EtuHvdFBWraZ0Hh1v2fO+gLSZ67NH5BRVEYGeEy6uzkWB5d0ksM+YlJlyRUk
         C4T3CKbhww0y8+lshyJUBaWyCRed7Vdn/YoDVoeX1qPCX2K5UF+MCDmnKWu0mStS3Q6j
         z+ei8nItysO8qroxkZpUGdpTdA1t6lrgeC7Niq24WmU460JNvSZ5O1r+gOPO2sDpCDyH
         96XTHO3sdIBsksLxGy62yHLk7Rm/HbdHVXDWJzynHzXnq0g/DRg0FangQ+wYlcOrVVXJ
         MXsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tYA7pjSPAnVx8yu/BgAvfuyhB0fie3LMXY1Yh4lBHeo=;
        fh=8iaq/ZmZk7yrPPqoYUbceAIqYxziXfUrjdbi5ISlwws=;
        b=PNqFzHRydklL4arVhG2jruPB+c1F/6xYBQE/Y9kfFThDsFbPVGt9KQ3GIlzNWZgHg/
         IIXGgvE6rMhyX8oFbZaNj26LIoD8klZfGQE0FFQgMqcVB7Qdjtl4HehIoYoYJlnzofwJ
         z2iMRllcigMCuiXWssltMyQBwFcHKEbRTF7G6nHLpJOd7MXshaCmLhU1iFPUv27jkV4K
         LeHZa19p3ryzhx6MLJ7ukVKuq0sCRtDxjgB92VwcQCvFHeJ6m93XmaAi/vRXW9sb346x
         nyI09/e9M3TP1oGJCZA8V+hXCJ4PgFny+SE3fIEIMrf20j/spj+frqL/XuMdgDxyi+eI
         xXSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897303; x=1798502103; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYA7pjSPAnVx8yu/BgAvfuyhB0fie3LMXY1Yh4lBHeo=;
        b=eL84Q9Ji53E5wK51c/jBm3puYMdD0JqwexQVPAHgI8YRxTkby19j9CRktih0vJsFsV
         84t+4GqlhGJcXLzeeF+N683G9wj2f2y1xW8bc8FizU1iCEcx4QkCuwnG6QUIBBcV6HdY
         02CO202gQl50SY3Mk6DDrSmJA8uF3dxbcnyDWqr2qJgiIInOu23YbHrwDuuNFiBTRNPq
         SijD3AYrKVDJ446d/q1e4N4MVu16LgAjSZQt3yi64NWV3Hsf2eiaovLhzqJyTYbo9Zln
         xlLB2DFil4YNRi2nVT9kEBnd1KZIKWHWeF+mDEpgPZP58EER+b+3VyXzZWNNdW3iouje
         0epQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897303; x=1798502103;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tYA7pjSPAnVx8yu/BgAvfuyhB0fie3LMXY1Yh4lBHeo=;
        b=Y09qM2Sp3onOp38/my1St5xHACtcdMkhsbhnPc6WcEnQG6O53b+nTeQhCb3EAqIjUk
         0leshpXUtTzhQoEOHzDXxs2WMYsLt7mwhvnh3qe9tWVyJVu9Kh/5VNSJG3gIPGM9c5QV
         hRU1+ln13RLr6amgfePxz2NEczQMVs7stO0of2Q5V8snw+jhEnKWPwZePcfvI5VigTnu
         zv5Z3D4PuGpEG95B5tpnOEk8GmMLyoEh5DDtqYpF0ngoNxNqs9sj5a9MrasMtOFFnefR
         JFxaB6rD2sYBd2t68F8waFg2CbChuIOM2Kvk6Ho2vMsD7uC7NNigc/59XKXfK/bjZ0Nk
         yVzw==
X-Gm-Message-State: AB4q+uGu8ljrEEoTYsNuYa7lYz6DXuVuZExRgC/efYU8sYWqr1SVROj5
	ohaddxQq7S8HmZU8bFexsZxicY/rUgkKU7OwCJFFoTXtvusxY9/io8PSJbXy3BhyCQ0KUodfzu1
	cYe7Tdek1M5sR9C6+eCkGUvN7DmlcWpagFf7yv2c=
X-Gm-Gg: AZFdTZco/+z0tca7psYHXXCKe4uhH8qDOLQSc4Upws2UcAJOW+/Xn67fp7+qHfA/FQ2
	FT6gAmLBkK532O6Oc2IOnbSY8xIjvZNZTHjEahzdmjg3EgLBp445VKiS2OwxWUrZI7jhtarpD/u
	SlRq5OmBO54KnUTQKuaebDZO/aF/fnk9sXlci/ARumTARDUSmbegiceq2PBOk2lbKp0eix7cau5
	2QB3+97fELUBgXuHT96C3PgJr/qLRep6c/gcVYK1JVcIY6hLeyQC24b9k/+Yzjlk5YtAjMTvJRd
	y/Rb5XXd9DFKDIC33DPYuX3GbLkyKpq7xZ3ozmbBpN7EQQBeRuHThJWe69N0pS4joPjsv/Ra7on
	RUCfr9y3H3J/ww7LBWag9aC7g0GrsBVeetG89I5AwZ3Py//EfZAl8OXJKif7mAOiQQapunxU5Y4
	nvTalR
X-Received: by 2002:a17:907:7b82:b0:c55:a0c8:f8fb with SMTP id
 a640c23a62f3a-c59ea5fdd48mr7196266b.7.1797897302960; Mon, 21 Dec 2026
 15:55:02 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-pks-agents-file-v2-0-b8ad8c767ff9@pks.im> <20261221-pks-agents-file-v2-1-b8ad8c767ff9@pks.im>
In-Reply-To: <20261221-pks-agents-file-v2-1-b8ad8c767ff9@pks.im>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Tue, 22 Dec 2026 00:54:24 +0100
X-Gm-Features: Aa3M54qFcCBCusisLEvcJ9kHbtkGdSpm3DcOONWhXnbn1oqe8vM5Htj5mX8KMbk
Message-ID: <CAHwyqnVaAn=rATVE=UB5Y=z+Bv1frWtBmT2mynUoXErUjs-Qxg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] SubmittingPatches: simplify guidance on
 recommended use of AI
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>, 
	Theodore Tso <tytso@mit.edu>
Content-Type: text/plain; charset="UTF-8"

> copy-paste

I think the days when people would copy-paste from chatgpt.com into
the editor are long gone. The work is now done inside VScode or Claude
Code so no copy-pasting needed :)


Harald
