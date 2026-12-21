Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797897192;
	b=jIstzo6h8GNfMt+Pvhsqo3NrHnOGaicFKRYb69D2oem5bzmkVKR3K5MZayE83lhI6uNu
	 dXU8GNu5efgUtDh6HN1eGkLchSYxMphOrvnmL9YAANAdJtOTMQOR+u30En2jSanq2oCea
	 7csPYH6E9oTtD5nrDYJDN6U5Jmd2DY6HNBEMVVv4BUa7merkslDaygwoVubLvtQ/AKvo/
	 OYjG9EYEXkf5P1BuJJZhfxZKV+LFU08RPVUDpgO53l4RHHRXkLgFOAexKjL70c4S4Zi45
	 y+HTBtrmPSsDj9SknEEkiJ33IWXQ6QvuekvlLQ9+H8iWsjuLTi5thpmZg/9VkvsnDrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ssBkH2HHHVylEsdojx3ukhalC+HurDI6CWCEbEtP6YE=;
	b=og3Q8QNA6OnVEMqe0g4651geR1CmM1pr/d2yGXZ9ZroEjvPsQQ/kSXKeVbor6mB4BuKY
	 6okPpVJTVOoejKYIWsA7B9ginioX8uWasq7IrW34fCIa3RZOJd9UcPS/vYZay49DuQHWw
	 VeaiTNoWK1VaLoPL+pVh7KUL8oVfa9v3eeNRl214uN9mjKvf6o4FKVikNFlHP4EMCAuLW
	 /uCHJi55RP8hZuEJMzM2ucg6e7KbBjkCQcPY0XEn3eJ+JsjuW4vwFEkGWb4oAdqR6GbgD
	 t2umIwItXJlskSBMIie9/o4g87E7lRZrP0wniDHzy1Sv0nyAIh3pPRDZgNQrLCirPMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xddcWBiB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1101606A336
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1101606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xddcWBiB
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598d65ffddso48946666b.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897190; cv=none;
        d=google.com; s=arc-20260327;
        b=Zbm+q5UsLazx6yNeGno5XkZqLFvkqmtdgENEtx/O184JRTp28eSRwQ6ivmTVjmxpdo
         3gEkaBvDRijQYVk9frrpmG0hLtDRnFqnUqoBizR8pKF8YFNghRshzChiCXq21WAYrPaX
         pqj6mhDMP/xcaMpPNBEJc+ec853lkwJV/3ndN6AYxP7lIRNEY+N6ZyBFazk3iq0N612e
         +EjgEZFI8o/pECM9QguujXuKgj3Ax+7KiifCDEcijQObVZEM009Xbt3LNKCkr5xceMv/
         gvkJVn/EWjIFJLqaZiISfezTZ+rBxcjoEJ7UdZNSkkm0v6tyxvstllUEzTQ7zelwpAdx
         87hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ssBkH2HHHVylEsdojx3ukhalC+HurDI6CWCEbEtP6YE=;
        fh=zVP49ittIop8jXCMKGBbjGZ86euiIJVGvyknLU7ssRI=;
        b=VUqom9mNbVX74TfbzatYZWkpG2Un9KLswUgjDpU4j3X6oPBIGTnEyfm9dGnDpNhL0M
         QemA+fXhwZjFri8psOcSc5qTccWXudHvUgucWnhqoqnz3YELJ5QrzJYqFEMNDVyc9tsR
         8hu1xDNS9/FmP65x7qEIgeVlwbbltDJsqxDeSf16SyJW7e0xiJXHW5UjuJnZiOjTtVpH
         vmIxHkvDAFbw24ZeBTy/N+SE/y3rVW8F63+xuL2Je6kiqTn+Z9OlyKXqHWeaixvCk4gP
         UxZLa7p3n/REZgRSDUn/lVxY57Bq4C2PUWNprKLjRT9XKX4hqiEzggpfd9V49qdvUJpJ
         hM2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897190; x=1798501990; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ssBkH2HHHVylEsdojx3ukhalC+HurDI6CWCEbEtP6YE=;
        b=xddcWBiBisHe7KDPVyK+/I1SDuIHAfE/zb1gUBtLzMBrp74MrfbB/AaEl5/1Bm+kaS
         62K8bj0gF70RaSIO95JSl2IoYm1AFq/ocSNISMApPpmmNUQVk+UJDEblB4pK44PMw7Rc
         kTrlf6z9yb2hT1cWzQS0BZoU8PocUL7C7TQC7HZBVlUy2U/G03YkJ4LieKIrLf9NSNRa
         rdMlncz/fsMftAie+thb7HrK9mGM1VWoBIUf6JLCPihXggR5GkloLZLX+NeZ3V2jxrgT
         gNbC232lYJZ8wdoJlSrYZ5SXxbtFAotA1VHXXZtXWhPoIAwUrrq4olJdF3p5UeHeqekn
         dp6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897190; x=1798501990;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ssBkH2HHHVylEsdojx3ukhalC+HurDI6CWCEbEtP6YE=;
        b=vhwTFbtqIQtxG8Hkh5DkBaHoVRdCtrw0ymXcFikwjAmOUH0945FewhwHyFCK8IjMs6
         DsT3ZUnN6b6KQ1Yw5sRPqJyBrULKZUExHC/tX6gbvikZ8WcjETnEyCuKCt1hV6N9+ZX9
         wutPIgA5PQPXx9AECZaow65UsXiqdH4effoGGDAu9+CRsAp+yYkjR8SpzonEk8cuCTho
         FI2wkI2uW4oBbyqF/QNrXfEgHYgLzplTIcNU3SKfVwqfWvXPrbZZqc63meDWBKo+VRpQ
         sTEQe56GYlSue28l/Cwl1EQzsoJ52KSsOIGPQmGKlf+/G1UjDRhneWlXiG5vjnj59nJV
         AR1A==
X-Forwarded-Encrypted: i=1; AL+hErEIj2Vl9ijPzRV3b1HZs01V1bP9B2MTYnrccwT8Xbah7MR+6hV/JIzJ1oEQw6ZtCYkbO54=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtM33dUAk+dKvWB7OdR1iBYAXA2sVHCtzmk+Q5KZNnDtI8T1/3
	giCcHN/93ATcL0pI+omQRtHKcMOX7VialmsT+9VvYYcS3/sFnQ1nok3CyNJkXgyKMtDWuoKe2Q/
	RKp0gg9syp3CpJEMAJVzp5HPj178oX71rMw==
X-Gm-Gg: AZFdTZcqRm9LjsOeziMGlkH362vnU8WP64eMe+4ovRRfW68zm+xpLmSPrVln5At8dwP
	Vk0WBdHgELYjU9VqlQYkmx9Jkw/a/+mrwkCM5i/EP6swYtNU8CafKoQdgE2gEGUun3w4FK/EWhC
	I/+ZpMNNv7qvQshswA4MgtheoeZWszlu2qVZgExogIXo/+gSjSC6h+LdkQTy6CAajVCIpY4GAE6
	XmDr3DqxfHqaTavyMtA1GBmHzJEgseIeM0vQJ2Bqxrr2K2MnS6dQv8m6EJKdm1z2UKSLtbcP/nk
	Aj036YevAq/s/M7nfzJ2ILIETwQvwujwYQbHQU4x3kovTIoOfQKwuHS6kq9qgTUs7qDNvJSxDfI
	qALuP54xVNSLTRY32QVAz5wJr2ORxf3RpZOg4UK98FFUF6a2EpFrdScxPIw==
X-Received: by 2002:a17:907:1805:b0:c55:8652:d131 with SMTP id
 a640c23a62f3a-c59ea7bfd06mr6623266b.10.1797897190068; Mon, 21 Dec 2026
 15:53:10 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im> <ayVr0njYSN8fzM9-@mit.edu>
In-Reply-To: <ayVr0njYSN8fzM9-@mit.edu>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Tue, 22 Dec 2026 00:52:33 +0100
X-Gm-Features: Aa3M54oOPsKo5_cxhIJ8Md1zaf3Njvywl7bekMZB061f6KSF0JhHsjc_aThxw1Q
Message-ID: <CAHwyqnV35_or2KFgd7HyFa11uoErYadfRR1ny2sMxQUPZbwSEA@mail.gmail.com>
Subject: Re: [PATCH] Introduce guardrails for agents
To: Theodore Tso <tytso@mit.edu>
Cc: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I think this is a very reasonable approach, and less blindly
AI-critical then the proposed AGENTS file here.


Harald
