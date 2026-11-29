Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989966;
	b=5ZVTXp8SwfTx0XuSlpTYoNKvUTev57hfIUI+yj/xn6B6a0xzq1jzgnMNRqS+wCOlXgfD
	 +lYQoYKIfkZdrE4cZNyLJpNFZJO+5GEdcsq5kmMDbPmaGRvfr66QvZDwh48zfznWQEXKd
	 Y5SwLsVOsp9EwpxiCbhqrS1Vd5VmHFoZYndN4b54MQRUuEAmfsG/EH+tzSU0gIxdnPCQp
	 gDCME1vdAVaBcFcPFSfQOQGyIKD2Pnz8y2DJGyP9swMefbPWltzfi4rEQBPWHds+CuX1N
	 qR5YY5FoiYbW+o05/hcC30fX69b7JR2ceGUNaJcEDkYwqUanXu0mnthwLaQ6eYs44CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989966;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=yeRFKlOgZ2ekPWBKNxk9O5nCEt8SJvZJF8mONTOfzDA=;
	b=yLunz9raC/0Ux3Vk/CSpMN9cjMwcRHCuJ2YNn2Uk5ALiks8cXL5SYiO/EAWXq/JEOYTo
	 1JjA2crgK8chxpvJ9Ec9gf0jvMqNyceo+y/fi8qbJSuCHUNne3qSCsuPrUs4wW2jDhMKK
	 p8GEka3twzZ93LxWEBcrHlSMd25OCvazSKLdAm14OX9rMaI9wu8tj7n/4RG8A9zM+cOyQ
	 +WNE1lENFfhi0kzZIywa1IpKXRMOndQPp1WbBvVqrUy6xGBea+vvLnCZQrKJc+IZe5udX
	 YuxuwAI4BKnqX5EF+iuevVIqdHxY85Z4UmfnVtR0h57mEwvyQ2207Ybrvmuj+9MVuvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=tboegi@web.de header.a=rsa-sha256 header.s=s29768273 header.b=cbbYGGFH;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868B6606A33C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 22:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868B6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=tboegi@web.de header.a=rsa-sha256 header.s=s29768273 header.b=cbbYGGFH
DKIM2-Signature:  i=1; m=1; t=1795989951;
 mf=PHRib2VnaUB3ZWIuZGU+;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:LWGnjm9OgIkHWm3EMfTgG10QlWT3
   BuyTW/LFRop4V1802TP4gKihSvJ8Mg+hr9ALLD6oVMjN9RFgsm3PwMoEkPkXZ4ExA02bgRj1zjh
   C/ScPPpCjW6PxJBgOw5LxWJ85BR2E1/koLUdfh26Qjsif+iyRf858dil21g0Ya6t45KQ6nZcPaZ
   Mtr+LqFdI0NlM2RJuisQkZE7t9ITklVQhYjDgv86QhhgOWABP0BGeZYRtdf/dpiT1sCS4+9CNbe
   AvKgf6rfbts+CClY7EGL72i06tH5JJvWlLWHAAkTetFTxIUItnNRhPKI5OlwY7GdZFz6edyruM+
   9RkuIryidwtSOA==;
Message-Instance:  m=1;
 h=sha256:
   u1Eg6FrrR0RRXdzMQaWkG5s33KNPHi3n1bITYuGJmtY=:
   6GBjOChPbqzP/GpJvwziyKarVdayF8zm6Rj5Ehd/0+g=,
  sha512:
   DHeaShlll0mFqPjz41jgfumWbJg0cKJoyOAeMD2VYqUXWxhNuc0ibrCN+vk+r0TjivpZBUWYQcytcCio7AQG0w==:
   UpcQJRMRpBVE2o5AezMXg44mHiGqWln2ybsEeYuoR6nPewEIGCrIs40fZOzYebQ/o6lIFVvEGupfreIuJynApQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1795989951; x=1796594751; i=tboegi@web.de;
	bh=yeRFKlOgZ2ekPWBKNxk9O5nCEt8SJvZJF8mONTOfzDA=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=cbbYGGFH3WP7PhMNo31hVFDo05Zu5+TAU7Dpw58wa8nRmuuUDVbAA/bjt8DGNwAg
	 2Jc2uvvYfdsVMyxSquqi6QhbAHzV6QtLjwEKKXDG73J+EVrT72+yPY1RLrwZo+RN5
	 AZ0ltYtu+em8HO4ZVNs33j8nwSbg2STNU9iYpMa08n0tIfV/mUdC7kK20rk9ZMej/
	 lc6Ukd3oCU8OqnpVrxZLUesln2pmKipYp0O6crFaJGHhwnZ2IuRYbr7Kj9uh+jZU9
	 kSDyzFLV7zGA3+a1z4G6P9/ZZpR9YcUaVN5hpoxJUsQUtEQ33QifDfsfGA7i39//U
	 FZn1uSXVlZqFH8H2iA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MD5o3-1xgpR82hlZ-00CE1z; Sun, 29
 Nov 2026 23:05:51 +0100
Date: Sun, 29 Nov 2026 23:05:50 +0100
From: Torsten =?iso-8859-1?Q?B=F6gershausen?= <tboegi@web.de>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, curtis.allen.smith@gmail.com
Subject: Re: [PATCH v7 1/1] read-cache: do not trust a size change when
 conversion is active
Message-ID: <20261129220550.GA7899@tb-raspi4>
References: <xmqqwm1no29m.fsf@gitster.g>
 <20261129152805.758456-1-tboegi@web.de>
 <xmqqo6b7e6hf.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <xmqqo6b7e6hf.fsf@gitster.g>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Provags-ID: V03:K1:bJXXEBv7RdpYqMbpYIHrNYmTmG3HSNyQbd20l0RX1PWJWbqkoeq
 44lw3vxA7tlj9TELKQi+C/xMFcB5j2971EjphYft+7Cbs/1lm3ffZk0ypsbE07V8/6tIwRD
 wrX1jJoA6tB0Zs7DjjfyTcdQU2jkjIUwpkxcDKIqLMdzSP6/ZqeC+YEFimZYCZZtIlVNjzm
 1MTdpew7FyU3oV2mbjf6Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:/aqh1GTYOxc=;tB0w/qB7//UHLHRZt7sUL803XbM
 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

On Sun, Nov 29, 2026 at 12:18:52PM -0800, Junio C Hamano wrote:
> tboegi@web.de writes:
[]

After re-re-reading everything:
I think that it is best to ignore the v7 completely.

And please drop 2/2 from v6 as well, this one:
commit bfe0ed02a57e9691927377509df6371cfe7f0713
  Author: Torsten B=F6gershausen <tboegi@web.de>
  Date:   Fri Nov 27 20:42:45 2026 +0100

The only thing we need is this one.
Please correct me, if I am wrong:
  commit ad71f84572aa21e58abcc089c9794ad2034abe80
  Author: Curtis Allen Smith <curtis.allen.smith@gmail.com>
  Date:   Fri Nov 27 20:42:41 2026 +0100

And sorry for the noise.
