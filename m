Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329035;
	b=2rvZbuv2dWE+SmHDEHCR7cQhZQw+XZklUouUkWRyu9km69ATWpan2Sh9WTFakSz3ppPZ
	 yzMIdD4eA0QVE10ynaE0iqsSs7FoufJAtOTFVBTJuAGPIZUsMzSBpPPJwPRbfj87IEAMe
	 1yQ39eixlZXXs6VLJuFBa7Kg+jOezDg8QHCP/SnUrF5fJZ6on0sDM7mDUnNB/0NYcYM1q
	 MWDoiE+4GMMbJ0k+qMihIKmcExjLT/4wUtSU5nwe4RM3AzzphZp6Jn7RwussqxfxRCGLj
	 5QH5BbCsMLq5Hzbfq+C59rHRiG+GYq/mb88x2LMz3wjJolUfg29o7iOzZRAydJBxZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qU1JYKedqqiDpWn98TefyYin1MSFd82+21FW9zXseWI=;
	b=N7LMlxuHIEivpLxyRlJTj2G7JHa08sg10CbCOYoynAH77JsH+CMwDVXCJ/Ks8SggxP8F
	 zzC4FypV5EGYTjKi+/CGSHkd0IJQW2D9T8x1ZDO7k+YkvZRoB+7L6AbwswQOBxHg6Y5l2
	 xeq2x9T1437Lbp6+uR+OeFkpon3iMVJ2TJLk6V2v5fP6Ll63CGKw//YhWJO0GbkKb+DFb
	 HMSyj3Sg7wxf4q1If5klzd/hl9uUgqWJlnCh7LRy76cE6eDV6XV1PoUmMurCHCfTOl23W
	 ontZoD8riQzV/tCi/wGD5s9KZ+X92Z7vXzvGXzBND3ZJfzJsywCTnr2A3sm5I32ctVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VVAt3HNS;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2964B606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2964B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VVAt3HNS
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c52640e8b95so103520266b.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329033; x=1797933833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qU1JYKedqqiDpWn98TefyYin1MSFd82+21FW9zXseWI=;
        b=VVAt3HNSa2Uw+itT9GzvyslqjIxShkmweFi1Kcgh+BJUOxWhiP+sM+oNRwiM1VqmiG
         zIKD9gxf/wthqmb7Vb8lhm1fabBVkDtib4l27y29HxeCKAp4/k4DX43SV8iSBEEKgK9a
         A4CudDl8U3JjHngKa8BT/4Ba7Wl7fS2vDRMTf60Dui5VpZ9Oy/zbXcD8EJ6hnji+m0GZ
         qyVdv5wT7A+dsBLyesmol2LA4R3nBM2S0HNnouO1Sl90nb32PIVEm7nZWwCfNNrgoH/v
         uWs5h9M68q1xxXZCSSnxFn62C+VvaqNyGvqY35E2tb49OeVgWmD7FhUYoaFYKyzdiNJT
         G+dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329033; x=1797933833;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qU1JYKedqqiDpWn98TefyYin1MSFd82+21FW9zXseWI=;
        b=YnaAyXCdL26RoDzJYio6BGHcwbx53tJlrFgPqH3EzJ/U3YqIkqXGtAHyRhKLTnudv0
         KC5K47fhmIbAQuQ61pZNQqQ3DFC7Six2nwoR8JqV9yKjByZL6nAUljIC38DdqPsPiXop
         IZf+zKfimrXqJJ7rRs9TFbbR+vKsa7MH6DBu/kbayMBN0z+YmjkJ0GT28uT/KzwZ7iQL
         QZ2D/tOCVg454QDafRqps9ifesXoDPrMigwAKAoMVjZ3p9UBAIyf9DyjN80Is/3+VIqn
         TV0ov/HwWG6z8bhGoqIuH8JjdENfe2kW/achN/U1RuFBdmuLqMOF/M4zANYG66apbZCn
         thjA==
X-Forwarded-Encrypted: i=1; AL+hErFJyfp5HpfWH+BvLjJzdJBvjwVFPzxW+IF+/16Jjncd51q8lr/DMth3VYAQx5GqLnY9yl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEm0xOrNuxe2HF8kHUrLbhmm5czIC0xQ0XULHBh1YGhO6r6y9Cz
	189b2ftBTzLWRroTgGiLGROui6sFYwXr6ADKHewX+QNVBU6PnTKPMow5JX4kvg==
X-Gm-Gg: AZFdTZdUSo225gTyHkL7O2Dq3fAJR//bsLdTBVSlWbXPDKNuiK1CSw7Ayjefes8G+dZ
	CyR3gAh1O+4lXiymiSUHRGKlSUocZnxZcgaaEl+48TXtE6p2Ka/o/p2jxyQY50bWAwNE4m1VUwd
	3PC5/IB6ds1+BtYEOTNJRN/NzViHCKRX9lqZQVyAoxxkWbCFnbYt4Fmy6h2O4uD4Q3G9ShoVPPp
	07ftLyL7/kqFddv5NJqgLgKzHEyPHvtpI64tKoxqZjOUPyYj4p27r3DJz/1vUs3JW4iLVcaCQ3s
	BgZpCJEP9PX8XFKLDup6lIvKicX4KjufAWlWMBTCDTwMfFoGEc1I0dZWmLtThSFHs2f8PWCU17W
	Qcir74+ghM9J8vl6KWcoAdH8Cdgy983hgg9U+UsDUE+EJGRuKb+f8aYg1tnIkFKeUrrxaj0A62Z
	HmGHSJ3SzcaG6pesqlNI9dh09EJ0QDEezQGVp+G+/CNLU58DExrP40DEDf9WTd3xA1IGdq4vyq4
	CgkiW+EArw6Wy0Ya+2CO36m/ffJz8S0iVAWVUjL+byCaEqNKt0fvnwuxCx61JxgMyedD+uEK9HT
	fyGWRcYBQFWf2RMjCPgA/7cpvhombbVaPaFQY/2npbQ9alSOrLllby8n6i5cjkcPxJEER6l7s5m
	SHJnSqpyhmhnE84TPVuI2Xto=
X-Received: by 2002:a17:907:73c1:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c55f36462bfmr584497866b.2.1797329033422;
        Tue, 15 Dec 2026 02:03:53 -0800 (PST)
Received: from Haralds-Air.localdomain (h-85-24-230-197.A753.priv.bahnhof.se. [85.24.230.197])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8296sm39743266b.20.2026.12.15.02.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:03:52 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 1/3] remote: reject invalid branch names in add -t
Date: Tue, 15 Dec 2026 11:03:51 +0100
Message-ID: <20261215100351.3360-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.373.g010a217769
In-Reply-To: <xmqqcxrss32d.fsf@gitster.g>
References: <pull.2429.git.git.1795632934.gitgitgadget@gmail.com> <b829c46707c53095345ae0480e7e82bd83afef02.1795632934.git.gitgitgadget@gmail.com> <xmqqcxrss32d.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our commit log messages normally describe the pre-patch behavior in the
> present tense ("produces", "fails", "points").  Also, syntactic
> validation only catches invalid refname syntax (like @{u}, which causes
> refspec_append() inside remote_get() to die on subsequent commands),
> whereas a "typo" that is still a valid refname will still be accepted.

Good points, I can fix both.


Harald
