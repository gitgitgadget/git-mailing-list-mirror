Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663890;
	b=odz/VLfcVe25RqH1rY48EPoYG1Tk9W8SsyqEVZ+CTcm1B5ONI9rqcrs2czdoNUYjf0Tp
	 6+d/s13sCx3qAZvCDakleBA6+RqF72l8uJIJX5xFA9lVXWR46Rt/aRMm1N4C+aDVw04VV
	 26IP+3reXZzEDekh0nzhxytfm0xu3clnVadOXhIAm8WEfGlvA9byThZL0pnZ8sKhERroC
	 J25WrOXOQxBzAgC1+Nm9km6ibZa52VDvQIfxDX99D20L9C9zHTZiOH3x2tcD9IGs14quF
	 Xjj5hPH9LUAYxQV4yC3K27Q8riaPhwGu22xRdra9Ql6LnVxh7XCuZURRHQueea4SXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BQAWMe0ceQCn2vugzVTRRnA3f0pjCWzKm7euXY3XXLM=;
	b=Y08jqIY9WsFeJqdZ30kL4hT076moQ0c9KSDQjtnJY1+ImwTazLuJH6+oy57y8u48oLRB
	 BPyebBaDHsY/8vrTHw8Iiu+yH5CYVVbAaVvo3NclWq4XexHiIqEF2nPZ52T30DLIODRno
	 qe4V4uv5visSuw9MS/EHh/p9tyPEg2uRRV6zNpw4stw/ZyuCj/t+SF7Emg46yzMxegk7t
	 UyHn7Z2bBrfoMTQvz5OtA81/uq9nD8CXSG82m8hpwTKzcBrBc4NnO8R1HsbrTuipLOPUT
	 dDNui+1amWdVR8l33Iz+7zrilAGUyjU+NLobsSCa3IQG9qkTYYA1fQ/tEc8q1YyPX6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oukUtNAK;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C739606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 17:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C739606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oukUtNAK
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so4011536eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 09:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663889; x=1797268689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQAWMe0ceQCn2vugzVTRRnA3f0pjCWzKm7euXY3XXLM=;
        b=oukUtNAKfVydnwzscLNtSKOFJswH+CCd7A55cdr58wztivPRNUb3vRTnXyuJ4/eF6s
         isqfqmscDlvIIMjBQH5v45dSRN+cjIOMax29xWZYxxizXcNDz7uya7/MgmXRE8NCU2K7
         9O+rJbMRV5XpGRIhZyos5Orh0EITZ0+fiSV3JIslddAByjlbVqYNTwFr0tVMkLv3uskB
         xNx2Hgy3Hy4RpjluVctiUf0pholWAA5c0tnIyAkms9AVzt4bdW9ixaBiYinxx0XA5eEs
         IQXJyjDsk0Jp6XLTbsgSIOpKU4WP7VtVsiCHVYPWoevSIG+gYXFnktfAF8vQD7/DG5dv
         UDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663889; x=1797268689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQAWMe0ceQCn2vugzVTRRnA3f0pjCWzKm7euXY3XXLM=;
        b=VRT0zqoPM956O0qjws8pJAxkSItwsm4/5orytlho+J+9IC/cGhfW6ta5tkQ8/4Sxzm
         vQQfSYfrMpTTs0VzT4MNKSd/sTRG8WJrU45ocl1FhQm5iFqUoDDZKOvBA2IRVi0Vc+lF
         r1FSdgFeEesK24/BjW0CGx9MTrb3UBczX7fDSRgb17mj0yRUzEjJr3zF6ByfxF1gUDv2
         7UTLrhNZUXyI2lF5bKCHU5xS0b2+MNHcSTfvj3/Ippje9aZ56StDH1l8LGb5vSi/kABb
         K4ELGYDP96S3DHax/0kSUPozCU4CybhdeFIHSusVOQ8bjppfDI4ttynPkX7bonEOetGc
         ZdJQ==
X-Forwarded-Encrypted: i=1; AL+hErGaZlw7YRc2DqAj6P2dBNfrScHkffqOkCO2oH9BPOfgy7H0WwPeuQCqSXtD8lEBzxWRNXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSsXyAyLHmfJ/QMjRCaYJd6Dkax58msM+Wy9zedadUq5RREzSh
	0D8BtfaXJhhTwfWpv9/sqJ22InpU2vVJ9j9DZ/gTrOaxI8vjK7Z3ZVqtQzkberB30s0=
X-Gm-Gg: AZFdTZf6i7HFTi/fR46/GoI3sEqnLAn6KOzCsWxFQGDVZbJvLuTQMpsueybpGvJSNIM
	bK2hi4OwFLQjOrIoeEV9kgwwxz53TB7QC4SWiGM9k4tugNqxbMS5oMLi6LMiCN13RDV1Ohggeje
	6V7uuZAYmuYIBmQhziXM0tBITnBC2K5tOzvssBUmZnfNaNN/1v/zV68sxiVtvby4pamcWWmGBBe
	iD99tKgvlMnJvkh9Zvqbdh63VOlr0KTcGQ4chpywhhAevnQECehhB1hhrblb/idoe4B7xTXVfEx
	5zeQmryzTwp41R4rTaX0YQoM887hFscwTKEVAkVOM0Iqc+Uc93gpzGhskvNyyAl0Gsr4vqARGXk
	7zAXlI8DWPxw+Ks3CabzrHRxUPL7V0sIrxMgqqB1qbHrcPbcXSmvCNQJLVXBr9CaRR5Tnj/neFv
	lGxkwar4uBvFX60Q2JRs5P1mhjDuljujsHdwiudcgCBxn0cKh/qU5CEvRab2cWK9gaZdX5arfEg
	HJ/EVPWgoUtW5VWBSycaIxcqDFPtFDsny8ZJTiF1uhRItwLI/ETteb+i9+NL4PErtq9ALEFyBHS
	g3q34cg/MiMlz5jcRF8FGMrOykWkNO2+6iBdR8arkR/mnU/6MVA4MDEJ02PfJLOLZKgw8aDYpGA
	daWdThbpTptPhc9zQgjFOmg==
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr15102298eec.23.1796663888995;
        Mon, 07 Dec 2026 09:18:08 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm42434455eec.15.2026.12.07.09.18.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 09:18:08 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Junio C Hamano <gitster@pobox.com>,
	git@vger.kernel.org,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: Re: [PATCH] mktree, bisect, remote: load the default config
Date: Mon,  7 Dec 2026 09:18:04 -0800
Message-Id: <20261207171804.16302-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <axZeantrke0miwF5@pks.im>
References: <axZeantrke0miwF5@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 08:21:14AM +0100, Patrick Steinhardt wrote:
> On Mon, Dec 07, 2026 at 08:04:41AM +0900, Junio C Hamano wrote:
> > Hmph, I wonder where one-day difference came from.
> >
> >     $ git log -1 --pretty=reference 29c83fc23f
> >     29c83fc23f (interpret-trailers: load default config, 2019-06-18)
> >
> > Is it timezone dependent or something?
>
> My best guess: it's from an LLM that just generated some garbage.

I think I mentioned this in the other thread but the real answer is more
prosaic unfortunately, I just used the committer date!
