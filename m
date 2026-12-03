Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298375;
	b=lDNMb0oUKpLe56VT1eYgtEbylFHIz2TgLmBIWOWj/Vfv+Upm0hq+za23iCW7z+Up9944
	 2qurb7GdPC4levl9T6ZIYHQdMjN7E4oFfE97IRAt+e6g5lrOnfzq2+uCRKM39VipTjUx6
	 t5flhZkWqCGRc16uIhROcjmye8l++plDcRBYDyqiIB/5lRKEdqQbI3HbiJdsX2pzgzDb7
	 PzsjSqzTqaK3R/8Wf2qnZnhtI3ETet6F6Q/vniRf7WVBwlPWtmwkDahymnZRDrOr+kNUU
	 5gVE5kkCvXUM5vz7bmtdhWKdKDTY1cbvFsCHU5aPZ7wGNExK10gIoiclnxTZqaPZsOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x2thtscIoj+gopoFaeOZdUrSBTxpbGh4owLiS0cAiuo=;
	b=Iz6AJYpa/dQ3cNQD7yQ4GB0cEmP1E7y/sSAMXMJw00yoZHOihjYCuddLC0PkTJ5qW+1v
	 2MPvjIRoy/Cl1cEeHmxTnzBxQOScePnBKB0MfcuKGixLFShk/KVB2ecxA1C930cH/e786
	 Es6BWaGInaYr/4bjWP5jsr8AeLisVRTy0TBcEZmuv9W6Dhe8WLSsvZbcJm1xYBobFxD+p
	 JeFVh+iVYlJLAfEZCgynePzNzKQqIpP/xjXhM6KUu+HgeJVKWEgR9YKJwWvnmN4WtcaWH
	 Hqk2C1T/dQsil5YB+UbYHBJj2T6u0Lb5PfCZW965+M1MDPqKmpuEfGi30n9nSqavTiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkvkeGLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3925E606A32C
	for <git@vger.kernel.org>; Thu,  3 Dec 2026 11:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3925E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkvkeGLm
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1259272a12.1
        for <git@vger.kernel.org>; Thu, 03 Dec 2026 03:46:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796298373; cv=none;
        d=google.com; s=arc-20260327;
        b=YhsSSLnXGouMqbMvd8jgpgouXaUE/tgq0nikJsqdEJSqbnPedhOgihydgXkaYSPxTP
         fuN1cu7oBtOoDzcV7TamNdMh3APUgqcmHcnomWTuGx4n+Y5IzyUlK1sMdXila/ui2CCe
         IzRYjqKSVnFWceBYSsLku9e67aEfQ4nr7eS4eXBbTEIF0UQmzQxDdaKL8p1kWSeBmNPm
         dAp9sAdka2uheB+bI5dIS9gmveDlFe1un0lK3SAfPgot8jAQJCCumLPKOXpnxRMTx2KL
         S3suTfhUobu5TUcmlvuqtKEok+hNBIFad4p/GkhhBMYdRAeG9NVUtepcak4YDhoBZMGF
         0qWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x2thtscIoj+gopoFaeOZdUrSBTxpbGh4owLiS0cAiuo=;
        fh=ymGGjb6sydzvljI/lyljuiFQ8xYFMl+0KYL1hDoZyms=;
        b=cFxdPafMlVzZEKWh652EcdFTJkqbq8Z+vvToijMReLhQU3iOBHwcxmalTRaduYTvWO
         wOCV1aGL46pqM4BZNOo8rA+Hzig+oP7+FrxaPwWNIiONqx72/CPfTwwgv/y1bpR13Xve
         qYCef1O4ArXjAnINWNF04fgwIabQrjbDNg4WIruPe2cT/VLdFBAMEPc6Bi2o3XsZEqkQ
         n6h6usVYm/SGTuCY/bQOfxjDK7yXyUtVKKN7Jjwp1GXkvuOCQzGdm7sCcfmh9UdWocki
         yyPF542+bctgw7yqQ53sC/F1Gzayn2/xgtafk+6P1geZrpfvjJf/HEZ1bubNhkSpYlaU
         jURA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298373; x=1796903173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2thtscIoj+gopoFaeOZdUrSBTxpbGh4owLiS0cAiuo=;
        b=hkvkeGLm3c3zY28Y/l0otfs1OqYwd8fNhuUCaYkizEeXpWzR/wTGy0qXH0hRFQlDTf
         ZE75Dlv289cAhx32qloNYGAh1APSMy6kybmxXY7CqxJ/OLwPbDpacEMaefF827pL1ijZ
         6p2XdpeKsofWjeoVYaMhp85DrkCDZebq9mBQIJ7kdgz88l58KYqeJ6eY9PQCxcMDeRNz
         A0dKlUw3nYtabpZP/wKYE4KL6j+7bG6Jws5hTAS9gsx/h990I9qbWYa0yMWOPGc8Twdl
         CX803H7BPivmw3akPkl4og+N1sG1fEq9K4gAKV2eRDyftPDnQjZ7yeZ9RFx6vx+lFKml
         ae2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298373; x=1796903173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x2thtscIoj+gopoFaeOZdUrSBTxpbGh4owLiS0cAiuo=;
        b=1007yJ2FinnYAuUXc998JKhGCS1HRKc8by+jfYZ6JaVNwNQly8b5HGNSvvDFFqTThB
         s4kzjZAmfkN7ySTMy/s5p4Lt8xy1LwDEIquMeKXg1CJdzrFG5paQeKqV/Wye9nPzu3v+
         PShI7HEbUbMTV8PaUdBcx5xkjcjp2wyWgQwost4IZsEiBBgIzxc4qRERq4/8+hs3/3EK
         w6q32kmSUOyo1sKtTDbhmy47jDHSd4ouJzzkw9kPIVdgbBkBWSQJAfzg1tWTG0U4Xlml
         wnSIb3CkfuTuCJu1R7TITuxL3Dne29VZkk5wYrJtbTzg+uew+X8Vf8HO9Hqg6UEh6tOL
         ljAg==
X-Forwarded-Encrypted: i=1; AL+hErEyMSfpDGtz7FFLAS0nzjpDT2jA4LKs0a/jVdlGhI3M/LHIt22DiGFK37CYGE6breeHGZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yJZ1dT1QIy6aMoXvgv5fBi+7GIghrpA4bqZzoVxgWHlx2wNM3
	cjn6cZQsctLZu4X0UrYLOHNiV3odI+LODaT7BCguMqHgeJfCwZcm2pD1jZE7456WbgfqP1IfLKc
	FlexcJWoU10vCsQtXz/6qPSfeilEn94k=
X-Gm-Gg: AZFdTZfNaBj+EEXa9Z6jOYDebgbx2VG2UQxLi62Xcx6N+4F7jouv4t5kKgijA5fOzEn
	DBuKoofD23RrCb2xGNddJfkrxy0ewXN63St/1HphtOruL6q9bcXkM2lWlw5wL0dnUi95z284N/t
	UjjJCTwwrw37hv3XntH93B9kWl0xEvECK6iPS2UhopRCki0DsX11OtAhPvxM6fbFiSqvaaxMvdc
	Zt0JoPnTMjL8051udggWrrzlC4zKc/+ntecComWZ3C2QHQrFSc0d9GEhkQZ+yfg6zxLv2PmC8XW
	+m2KxkAdxcXudGICSTbbcOayC7ckHzFhbPhzxKV9FjHbC6TdLe3QMhBd9QBf6DTZYU6i2lcQcb2
	MntNWSJKj0xXYyX1giUDB6vI3nRQAI3AQemRm
X-Received: by 2002:a05:6402:5509:b0:6bb:82a:eb9 with SMTP id
 4fb4d7f45d1cf-6bc997e89efmr1101073a12.5.1796298373332; Thu, 03 Dec 2026
 03:46:13 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2464.git.git.1793104847288.gitgitgadget@gmail.com>
 <pull.2464.v2.git.git.1793262816420.gitgitgadget@gmail.com> <0db82cc0-9048-4970-b780-73156710ee5a@gmail.com>
In-Reply-To: <0db82cc0-9048-4970-b780-73156710ee5a@gmail.com>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Thu, 3 Dec 2026 12:45:35 +0100
X-Gm-Features: Aa3M54o7XJIcatb9sUWJnL6qGAOBXjxPVyU2CmjwG2StBWl7InUAvQZPDPYEZTI
Message-ID: <CAHwyqnWCAJ7aASp_E1rn_7JaCiWWXiVL2McAVf79RoS=KtULfg@mail.gmail.com>
Subject: Re: [PATCH v2] Makefile: let ccache cache objects built with the
 precompiled header
To: phillip.wood@dunelm.org.uk
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Ben Knoble <ben.knoble@gmail.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

> > With Clang, switching to a branch that changes one of the headers the
> > precompiled header includes and back again still misses the cache,
> > because Clang records the modification times of those headers in the
> > precompiled header.
>
> That's a pain, the ccache manual mentions using -fno-pch-timestamp -
> should we be adding that as well?

Interesting point, let me take a look at this.

> Thanks for working on this

Thank you for the review!


Harald
