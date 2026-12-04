Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378634;
	b=sxa7iMrKu8lO+aYg8KQPdUfmRJz1rsB5XxUmXYldFX5aUIbnoLjP6zDW1nX6wvJFqbex
	 1j3AbUbXqreOFlM2P6uFx47zFz0SDhNU4Jj5xJ2JXrOAXDErsF5ESn6Vyvx7g2GF92CCa
	 u+QYahJqkhmmjs8i+sht/gykWFlePkg2WFrMSwQ5jbWjh4ggnLA6BvDM0fo70YU4x4Elq
	 +IzKyrp8qb5df/rV9zS5LlqFGljaAE8+uLROgcNknG2p+AI+7j7yu5XUzLAGO55LGVuzW
	 Ai0dI9/7NluN9rw6RiDfgY+frBK4BpWCvWloMiA/phaQmH4g8dp4Wmb7baOOS7MqX8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=s6hWF01smTHYeUJQ0EfYJB+xjigLu/pslB1AEg/3dNQ=;
	b=UQdtbS+AdiSUIw0nsUxiI0eNXWeW32c853eZ41AchaABaGtupxYt7MpxeecZkY/jcAdV
	 paaklz+d/m2UAAW/MLO/ksYszJ3oAnlwgPQOz2064gFjQsRcr8thnYEArioWTFKQXoxK2
	 VEZHeD/ofuwD3JUS3ewLBDMfYRs+6p6we8AavmSH19aB7Jgtk5D+AXrX8+kgniRhPPJuZ
	 4Vjt9BilN83DjJUD5fSYOyPghqx4yw+PSmrTzn6Pyiic0i0ZhcZ988fU4uFY1jrhE3RYP
	 DenqWeUkCyiJz9h8RClIRk1dcmazKzg22aKAjLcaPID15DZgmTZgn+zJQjUlSENm2yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpagRIAK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E7F606A32C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E7F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpagRIAK
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51bf011392so107513866b.3
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 02:03:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796378633; cv=none;
        d=google.com; s=arc-20260327;
        b=mikB78gv0rNda1/b//6kWGROdZ6cFJ82FEItySWE5bDOEXTMMEfxlenoj4igfaNobP
         Qapuu/jyf01Qzx7PNgsEcoXjCfjsnBPKF6C3NlPdpZRV182S3VGnOkDoMZg8kXCombO0
         OCGXE44Je9/qgxwaiFZanJAeLZAbsGrpeXxqvGCrcEeOxPAuk3nxVMorIdfkGHLdMCve
         3PDSgQOK2PqSpuZMNAbjACK3HMobYI/UsdHWTuTRdOfgmIYTXguTRJqAXmrJoJnC6rhJ
         ZK9TJugVymLVZ8KFFKxonjHVwp6YHQOhFweEqXXC8i5i6J0gWpF0Wz0bXbC8xV/h/pra
         fFiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s6hWF01smTHYeUJQ0EfYJB+xjigLu/pslB1AEg/3dNQ=;
        fh=oCOJ3B/UKxJx3gMCN2dGk86p7vlnRP2AuKND1XWA3vc=;
        b=TOAVq2wf57kHyAqKWs2IymHEwEQve6KEygY4AHTJaugS6OLANWaZ0bgV/TXc5c1gp4
         a0YiZfbHkfZY1XUyLbwVLzwiQ/P2zvny4gXOCQ+bBh15AQBrI4KIFIBGCXi+Gek3XXg4
         IccJcRFIaPd0DClUy9Q246PXSTKl/jsM21GEPP+Vt7DwtE/KqPSX5/Y3XWdH5c/BEdny
         dguEFu+4t6lH8segFBtpE7pAcEl2VMGG3bFUwUkkg9aal5gunH3t2YWjLzA67GiCVu3Q
         vJkGiI2YhPxstPUj6ZQArnVbmCmLjV4078FuzT4m5HZIM9SKvgllGKYYIcEzH5IOV6Q7
         LpdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378633; x=1796983433; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s6hWF01smTHYeUJQ0EfYJB+xjigLu/pslB1AEg/3dNQ=;
        b=fpagRIAK3ku1X5Dz4NdvlDtedkOdfhVWfJh/jSi+ZXuHdz1T7hRbsUIB+L2YnWEjmN
         WdzBsHbUfBf0Ks3AyFvqO0WUqOQX9pQTpWz5toGhKtwMeM4KdPUtHITEp/Z1Qes4KaOa
         znh1fOlPmW3EOxt7LI5J/zo9zQb7UKFNBdnOpC7hmE4m3ioaOnW1F5TsJ9waP/6DZok5
         MU27SHgB+Qth/ga0zQbTSWebrGq5EW401J6s4/eJoSPWc2CmQF7A1TFsEFnVMmy5PRZI
         jZlyG/PXR2s4SBJVAZDPAHfMvKW2ztBvzmaLpaYdwqJfOyjAKi460fxQE6dOFJmfklye
         CmdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378633; x=1796983433;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s6hWF01smTHYeUJQ0EfYJB+xjigLu/pslB1AEg/3dNQ=;
        b=Ntiu2oK5YiRsmeULXG32gVbYVAQvR1pVycUHHgwFbATzipD6vyVXsdBFn8jDhhHwyH
         5CpTGPQRB9sVAtp0rkXSi/UxPEChCTfDfm9sYdWSF9FhEOmfLuzyJmNaVpETYle84HWR
         LPEJJpUvBiXk9UkY4xBKKCpqoj96+dPg51EF5VYHqFICuoDizpvLaqlXAhR+cHErvN6W
         q8OYxnPLJIr8eL9UCj8a3UDjua2eNf+rLXpgYe1bJZgW5gY7Rhj4zaXe4CzT1Y5yBoAn
         En3T8i/LDgu/4662f9OXRq3rEjUyRPbyEkpRxIQTwudAK/ZBfkjNkeb76MmICkDQpJcr
         3b8Q==
X-Gm-Message-State: APuU4Z/yZXSkH5mGzujoylQZmuCtw86xWkuh9HRDFsaPs1bKTidM2cPd
	jwtUDn1vdFsTYtwC9QOcoagDTIljbWRlTlkvHbwIwON0C/cf+Ivujrnh64BBxIiKrmXCXk+cmEW
	hpm/slPmLh5u8HxdzALgniV1+vc8sPHk=
X-Gm-Gg: AZFdTZdmX6lMuZ1UlbYXCK+un7Qmh1SnPEFqvWoJ66SbaQOIRWsJLJBiok61KL+V4gw
	BQ9KALPp1ZgSkOXZ94c9EuZX6Ukm8I/sxODQu8dDMgBhObuWgGhyX7C4dsbkRk+QYzPwn9LW56t
	J7B7FGGPzVqIHheJSE/KF0pFn65PM922wAWkqivOZsBwrVp+mvp91mq2qdfgs1qdDYypUBrR138
	blVItMOoFvYFoRdMWv1+YCiU4S6IpTRmdLIr6d5KhhNTPVHfPt8Avd6UAtj5TdX8JaslzsIzWHs
	EwgJk7tgpdhfB9+C8Hu+C+Fl2gHUrydF3+shoUZO0lETGq1OvP8xDI5MZIFvnmaQtFuI2Pgj1uG
	jmaZbnQXKrTm5sFPH2MqPCeF8LvTnsrZaDRaG
X-Received: by 2002:a17:907:daa:b0:c40:91fb:b76 with SMTP id
 a640c23a62f3a-c5262477982mr91305366b.33.1796378632778; Fri, 04 Dec 2026
 02:03:52 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALnO6CCOyVX_Setv4fy3sUnccQn889dHhUa=NyoOLyXbe768XA@mail.gmail.com>
In-Reply-To: <CALnO6CCOyVX_Setv4fy3sUnccQn889dHhUa=NyoOLyXbe768XA@mail.gmail.com>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Fri, 4 Dec 2026 11:03:14 +0100
X-Gm-Features: Aa3M54rIp4H7hv1yz2LZQyH6gXtWNsSUcpIuUHdRj99bsX7iukRZthR2LYXXmR4
Message-ID: <CAHwyqnXqrOE34qreFw7st4VJ5Q4m=8j0t-985gWOUURnknrY5w@mail.gmail.com>
Subject: Re: git-history-squash feedback
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: Git <git@vger.kernel.org>, Phillip Wood <phillip.wood123@gmail.com>, 
	Patrick Steinhardt <ps@pks.im>, Matt Hunter <m@lfurio.us>, 
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>, Tuomas Ahola <taahol@utu.fi>, 
	Junio C Hamano <gitster@pobox.com>
Content-Type: text/plain; charset="UTF-8"

Thanks Ben!

I sent out a version with a fix for that.


Harald
