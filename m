Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054128;
	b=U6HBxN13TDVz2vSutyY7IJq4LNxgcms7pNvs3btcWHWbrrwM67PgbpDIrKqEjzzd7mVq
	 KEkEllEw7yPsVpRDKeb8DusKEP89Y5Yq2brRDvL9ZKvQVtm41f8QbCjf+E6cTW0P0XgkF
	 pDdgmnREsD4Y7LjzpWg7e3QYMow0aUHF7f5chAsLnoS7P0vNpy3NeW3lYajKxYxJkmeMr
	 OvEAHbWPvy15xW/1rk0b2J70SVCAI9XEX4KwurGI9hWixqKnXqhTeLZvoPMZJ2pkmjYx1
	 byOHwZY/YNGPLs/0UvFGPVNcMtKPLVOjwHeLQ8NHYBqGzb0jDT1Tw7kFJKUmTa+OTRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054128;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=gLunWD4CTq+dBCD+0mfrtdD95/BwEnfiStpkRJ5tZ30=;
	b=C8IE2FlpDauHdhS9bM6DtPCWjVSEEFs09hbbK5IE9lBxFb40/SGf/GWf1KIlm3xQ6gtT
	 SEimcCay0isiLEBOJK4q4lh4RX/FZIThYp8rfDvCmwQB1rXYBPOPZZa34mln7fpVBboRL
	 5b0i5UihyP2xGsBoyrQmeCMLDMKLNmpX6om/nVpzSW3ub9HOIga450PzxVfcN4F/UlO7Z
	 MwKfAMkWPoxu+xzV8OyVk7lVow0MlY0vAmbHGTKnKthhaDPWXUPqISa5GQZsEwzidSkUo
	 QLkYehovW39ZncbXMZRPoX31wMqMjTgs/Yf7AQVCkYQG7Ow7ELGm7lya1LLi1TlKSkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=NlISv9Ky;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CC3606A692
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CC3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=NlISv9Ky
DKIM2-Signature:  i=1; m=1; t=1796054119;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:r73AWVfNZBunNW6Bk69Fbw7wePaz
   qNXoZFvyJ94sYzmvw9E5aXoTeWuyGwmkA1II3asxsYOnVAnOb4xLiurK20NUU4i9TFbwC+YbURl
   XjvRpB4iVh86INpFSajL+NAcTxWOPGDIqBqW5lAaqhtERv4npIWA2/5IBWX8YmsTyq3Zwa8ICDJ
   cbKeuMeAOxxhvzDj2+uLvhpgi58sGylL51YLNGq5y1GYodceJwT9KQN00+CvmqULBvgAHjcxVdj
   gdZLE7bM5RpOhg9hS5mJcT17rEnjvckMI4v+DCHe88DGiyDdw09lkkmg+9pyALcx9MR2oLT61/1
   piAkchbnWW9IfA==;
Message-Instance:  m=1;
 h=sha256:
   x1XAlRJ6U3F3dAvlvqNGDR1Gs8PcIo7ferDSuiri9ho=:
   zABTA0quWjQzV3O8tQPaff4EnvyS0Tl9Aqy7URDXB5Y=,
  sha512:
   FfWi9naTlpWiCiiYktKD4HiK6MgNb0mr4VdtxEpHKgLnZ91HMPyWlBS59M1C/s2c45wezpq9btt6gQAFF7qadA==:
   4TicF8mZGWLbodrUFlNdRMhTLbPSZn6zAgBERTB1I1QUgtKN/zFpopX5omf3tZtZAvR2Pe+0/nidcAffEy/RXw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796054119; x=1796658919; i=l.s.r@web.de;
	bh=gLunWD4CTq+dBCD+0mfrtdD95/BwEnfiStpkRJ5tZ30=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=NlISv9KyRPAvO4wcupDJoX6onpJsQIODJsDkU7NDKQNsoMMAzqRu8tDjV7nCw5Ig
	 WZ8WNRWer/8j7E+C39JtOS6ZACTxB5n5D7N9h7KTzXlLo5wvphCdOAJ/bTAI401Q+
	 nfsTrQAoN/DdLZQv9DK1bSXOObpOqza+ZtluJrwHUOGQw15QbiqLOGJWXCWgwp9YK
	 M3LkMHvsUzHZGuTgwo36OeDbv3w1goePu74T9SVH01+SG+9uIRg2ozqOUVk/gevfz
	 GHfhChtdKO8xGfimE4F7p3lsM8B8DxVs5C5r73GtM2biNfCIV2JW/k9cFISNUqlix
	 yRwAl2QMSufLbMuRgw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MSIJA-1xwLrb2eim-00YJFa; Mon, 30
 Nov 2026 16:55:19 +0100
Message-ID: <a0ef12f1-bd57-4caa-89d0-749753041917@web.de>
Date: Mon, 30 Nov 2026 16:55:19 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] archive: pass export-subst attribute value as parameter
To: Junio C Hamano <gitster@pobox.com>
Cc: Git List <git@vger.kernel.org>
References: <6c09fc91-b461-451d-90d6-512a4f785d8a@web.de>
 <xmqqv75gtwdq.fsf@gitster.g>
Content-Language: en-US
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
In-Reply-To: <xmqqv75gtwdq.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:fyuDKd64fagk5xcmXZsSFmMfSDR01j4TfPF/NDIuxUHCZ2uTKki
 H9WugQbqxuPfriW6al6RsVQr3Np0rffOXYFvFHOhSfY6WNOqAaLU3hD9zt7khe1GMhOKQhK
 vkg2dNhpJYGD67YCNXBnmQLJh+k5EgeEQWNRwiMwiOg1FbIDQmWeAX7Pp68kVVLP1J/C1Ca
 /8Cple1FkZL2OrBX0OkdQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:/L4wWIYEv8Y=;qIH4d89rFR0iXicu1P2/KcI+dtC
 IfEKiK2GNnWndds+SuXDXDO4gxWYE6FPYec9KKRQ8mUOe9PwfQYRMXH4B94DdBQ3PtoRwW6Gd
 Hv5U5mQgQGq+gjP9pDBrx5Jbal5CajX2zrwp+ie3EamoYP9OmI4Ub/pg4Fyfjkf1Bz49++eEU
 JNMQFyJ5meo0AX1U3ZlepyW1613CDl7bfQ8q8InQ3qaXQEQcWr4v3ddNrgrLgkDd2NvfqccG9
 fG7hSKK7RocgSBcf703Yw3U0EQqvExrRZ8jGrTXyEFvRWfM9w8QXzNiPtt2T949E4pFBQlGei
 l6F0BaP3W+CZcBX3r7/9fapezCFyF957YmrqV3YFlKlK0hILl5pht1bdIBABJNPMB8J9KDktD
 0STVQB0bGWse5l0sBTDBn8q0pdyv6l979CNyoTDkDXXYrskD31Uc783lzqQ1hWiGCybp6H8aa
 hO5r+RXRiGmLEPnzQ2W4iOdXBQCfD66C6xX5SvV2Oo8r9dLNSzoSj35LaDAyXqkKqqG6tqQaW
 jWxIx1ejJNFUv/hXqwuZolpMU22PFratvVGGkVHzCpujzEr5IekZaiez+C3T0RqRn7nvFgSjU
 FFZ1ex86xFNjIVO6bDXpsAbjQoX0fZ9thMgcnZiYP5sv0ynmpbY16sRTe8P2YLPTWwzGP3UIr
 t//7XQ7Dx1r0PHEogdaxymeYTldm46nY2HmdS8snYTEYRI1pmTkpALUmOH3WT6uPRP1HBxEeG
 QiIDLC8mELppMhgbDnXd+5djjKDcfmml72Ct9Oe/k98fW2sijKgpfljaz6bXewZ/mDZz2VnF1
 T1StRQ4uMW8uzVjjRAYLc05B9QhuHGgFL2uqwTOtNHLSNDD/nDJnCo8q0r2fiAnfVyCrE6+da
 73Ck6dUbeP3W3rUgTo86SwA7VEgOL0wmE+kmwGzegoByyjzwEeU9DhVmx/F3cUaWW75lvVQQM
 8lqukEFW+o+i4ewXrN2+GdGiiQzdD1mXF1Hy+JdP6HW2JpIBKUfcxEKJOmRZpymByRVjVrbkl
 EdSynP8GeY6DkLn6ioho5kOAIRmzvBpZ2iFfh3+YQia101U6mHfeI6Cnwo022rqbVt/IYEHZZ
 AWFeDGRyBYRpXSfd8dDyuUOJ9/2ELsvv9+yXe6KZ+XtizuRZLjiDeUlE5oMw4TaiRN/bzoouX
 WmIA0IYfPUwkvGlZ/V4caNzrgbjmPQy+teNbR/rpQc5F0ScsjzyjbfxB8AEenMCudJH5Dug9m
 sBa0RgWUCG9vKMJTQVddxUkAf8M5ns08FYYZUhy5gbfgiCdAsLkjH6ndWij0+icE2s4vtwduZ
 Rsh892htIuGTL+P0zfVAVz31NN3uKhif7gN/8y7GoXfglh7uid9Ogw8C91MBDARii3hLG8aLx
 iq2kdz6/88uz6SnYFYRPSl8RqEg+VjP/lrtnf5H9umaLGXs1LpfvBZDX+O1k/sh87lQ9GxRHy
 qEdG3h9R8JiWD1TULqIzxxn0Eaf1QDKBsDqjTQ9NTW5E3A1gdweJRTFn7KAyaI1X0in6VspBg
 a8Put1Q1KlK1QZXj4thmkh+dfmwPset/OXl7gU8yRzu+6O+yMN+TwzACARUj4JNumsHZdxNtN
 EepeIuqxq5pW0PdXkVoPC24jwZ2khW6GNlXYl7w++USBCKIoeZ8+DQsHVMP4pBovUOWPyt3YC
 kxuZz1WY7JqDvQIQQ8zUZYn1aTOr2JEiSy/u7UnVGRQNjm7zvE0cNIjD9Aqlo2o0z+3SoM5Nz
 /Rr8guvaQVcQGVoRCpD9erPcmOFbVZfs2RQ555zJmbSaE7DTbJDS2hHrkRA1FD4aACqPDAYjh
 LrNNvhXLrXos7hqWFWW8JjLymWA0MbQ9h17+OqwzMs94AXunE6UJuWIMDXePhuI4RBqMjTMEq
 GHZwI8cp7M5UnyGNcFPhRmfRVGrqg3XoxEUZylT1Iblo8N7zlKSuElCpjRslqjcthn2dDf0sA
 6rTfzgCHhwA18HzsWRvfa6dGooBrDjGxWkby62NkWUMxOQQLHdoBQNfljpORz82Oxmn2Qw+D+
 dGElI2kpGmEGoMeN/q2U+HdG05glx3475nePzLUouHrkEgo82IgDh3YrufBcPriVRsGE46ZuV
 LCpx6M54LrzNWuYllWOOnwbb79TuGYVkmQEg2GB87NVKAWsv5VVLn3985o8VDVhyq123hFXTX
 iSwFuELO+6HaiKAsrI8xBRejYb3KpomIis/pDbxrSh8TjD7OxYrJ0wRnv2fYqmAUwLRir5aPi
 EY3uqWOhnam3Qb6reB2PE+88HChjuh8lEV8m3M7UnDbw2nY4PZC9PFAM7o32BYuzJt/yQ5JiP
 UpKcGGzrxeEyKSa7rjXjJFUmKLUdiSHF2aPFXmCCUppZeVbCQKzUJOl+OCZSzrZVtnCEZfi/F
 0G4WI1FnJUbYG9+vWQqausK+lYBmMsINQi9+diFPR2NaC1mPymrMK3Mf0g0zbreuwDEk4llQE
 uPwHSJF2ogYrkNB7EztK6ZMcKbaJpnV+qJaYpOSpUsxAQYvJn2FonvgF4D3Eja7hE/G5fMZf2
 1gNtOmmwWPRWIpXr85dUH92XgrU7qBfpeXfVLvCgXxG3/dG2mnIYh72dhtaA3ZYb6D7JGmgUs
 s4oTbaxH0Y59De2weblwAkul5RgMYMHwwFpUPqFLAWBAOKZqL7zLBGvMM3AF+KKyUd6IUwAI2
 8L7QsdXk937F/8cbGg/guQkIsCbsAfiWq2wayVLIiG8MY/PEmIZKqukBCCtTMsYeTdHsZ61TL
 BeQm1w9DEw19+QR8QXk6Fg0KuMVU9VXCIQ4xHsIH16SC1qYZ7t7SkTNKtJLOLNxOibjA1aQH+
 IvLsTlcD/MQEfhUmDkzgY3pwMZpOyabsaRzKPlaujXITIdRGORIAyCmtcN8i3mNhyU/oXrIaP
 B7Si6gCWxz06Q9t33+AGKpfMcmZ/m79ff+oNKEdr5k6LMBZENdGnQeLBjiL7ecvSYCYuTYjIk
 oIggVR6/uGXpsdLk3ZPXgWAXJhf2r6ntLfys3JhneO86IQoncQtelABFvGcmUyjsb6SI+zHZW
 ti09mzXXnSE9f5OK28+yCPqiwVKBQOVnO6wt6d8ACnulE+orBsirvA0D0j3rQvBRjcQ5zuMKz
 +aSsfxyNTH/TdKoqM/9e9SpMoGXzr7JtzgRcOJN66cXZi3oDSDJleGCtlpisQDoWCbWN9iZRD
 JCx1IbqpB3ALMbyj3t63lpMkdkZImWJi5NUABS8w5jMLd6bSUqTTUpeA6yMWpsu/pPuFKipQQ
 YbH9g4vRueS7yVGTShPtc3CFhg9ckXjsWAI3ZcXtEDCTF5sUugQK3i3dELShOzql96nz44zHR
 L2Fst8mnim/+cHZupvUXx5GYIQGGAygzAxFmnXiZ7j/O1rViekGdUUX8/mOm33NM45dhzY1sR
 2blgwCOMa1yTfrD3Uh2pv8rkCiYVT/92dNHKtfiGB84ge1KRfb0o31jP/RtNlun1pJ5UAu7uI
 dkNYWIzJ0Qs6HQ783wFOr/vVA5IdYT2pqfJa/IvsarJclxDFfgBqzFiAjdhYfn55Z9yHCtUDu
 B4CzBOKYBg/0mCgNcAZBy8LM2YdtzhiRdeAXmn0Mb/BnkI5EVqEoH8mUv+CeR+64HdRtnKvch
 vjRswqGwhwoGf1AMHhxjp56gMtJTxmQrz0ktZvVkbzBw/bDbLjfBaGgMHZwwOh7pnxdT09yDP
 mxjUky5GztZ6nVV7i6XS8v3w3jIpGHvfx2ePkrpUfxv1JyCWDyGOy2Wed5NnLfLMoUKGpR0G0
 wPapdasGnJ/JydM1wQ+UvundChuL8xHprlpXm+l2fxmLQrMJYdBiW0OHhbNBNn2Q0JUag7UtA
 X0EP+JKN87pzS0aUBmVv3ednunT5kpm+hnbSVNNFS/HMAjpir23URlqOS/BFu1ZUeDilvNBjJ
 frmzDc9B/IoNoyrdRE18AyRg3GFm3+ae+qTvH+6OB9w0FE3L9S+tsSOa1hR4IBZ2XUfQTPk92
 c0yuF9rr2PP0gpmn9TYDNLj1PmpVltVnxhuLAZUkFkr2rRBzUkx27XziSNsOGksT2UOvv1L1F
 VmIjGSIciov9OGgt2VhQhcl8+Hwxx3FY+I08XdWU3egXtOup0641hp+uRbGJWZjyhN/VDAlK8
 7S4b2YK3OVXO2c/ylMJahr8gjY0+7RpuhyqhnBiWDmSnV6kx47xfFv25ozEsm2tPtzKtFJqDH
 IkavjhJWK7gaR48bL9CStuhKkXYQqTOPAV/Vvey2jAsye0NvISwpI8bGycjiY4ThIaOKdY0kX
 wJLzbp6AZeBDh48Qiy3DXpeGTlxvBX2qTtYqcTQebpGDLoHg0QScnKoFffAu5tVdkQ4pSMbYW
 5OoK49xVZ+muQD3JVDLDYXObPVr6KaIrx3lSw/TIF48qVQHwloky7MhOuZ+mGevEYzwKvh4XP
 R8m0RyeOVhJD3lvsma9WCZn86GwzKdFxKFEPQ3Vc1CnT/kTJqih4RCc/ByeMjCvHdOIvig08O
 tOhmulI9OvcFrrZsKkpGJkP6NE2vHoSTxsH7U/Nr64E9RI8RthKR4UZO1gErO55ydh2REVbkM
 QTsH5hG77/BYfxG2H8s64fENKLAIqfVXEND+//CYfg7WHy5pBc5UhY2gOAdk8DVAWeLxdtQ3R
 tL8KSco87qrBdonzqUihKB6ibmX/ANmaBv77NA2c/YTRxfe+56/MST4tMP+3Ix8Coi9+bBpe3
 XIgAKw7A8eCrf/wntuZ0vr4EEa13WMNzIH5ZXHT1bOEM/Dj2iqFRW7BIybPW983wxxCxiNiP/
 6nG5S9lxjReMefc9QSjAg/XNljXl7R+QasWJQ5TStFd2gLd1VfirtbhhBXfnAe3ctt/yAltRo
 IPK9sInH7/3/wPxDv3rSLyI34TUHK87ERTCTAMY3dmPLjy7yYPJQwopgTzdqkNH2p0bKw0UV6
 iAfjLwQ2AK9N2OcNnD0xi6H6dg8iwyZHa6KH7SYcvJFPm8gPlKtR1lG9R8CC9THufDiBEHwfF
 YsNJocLiwSwtUq+mhba7edYrH6HiUMAcLNgLSSlEziIphuzJnNZ7xpNRjFrHOse6vK0SQQ1iz
 BAVUdVxjKt+wfFWJFcupmDae3qRTrYuTfkXMd7TgEbNoymmxzwg1HbzGzUscDqWclH/Cpkwtg
 Iaic1Nzk9kGPG0uR/PQkTLO60xW27KwJ+oclWV1EoxLwMF4zOj87Z8VABAM51KPCKlH+ZYdxC
 BpvdypZI5NuRvlfyINgku7thXvfzTuLe8WREUgwQj6WY9SDlW/54ZtyuJJuw758tiAaXzG/9Y
 PAwXPK0tGmijDJNcw/DsFMTCAhJ+2fa4fHR3fskbjX1R9hF9kF0qyuFupxwycx5LAo71mz2YK
 wJzdAMtNXNmN1+9eypRZoWFyoEB9oLWVnMZY2cSvGJo9gsXo0cCWp51EB/Rcsf6xEUoxVcdyA
 Yekro+WcrNWtC9FI8a60PQTnvzPVu0H+7wq0wsWkVkzQGkt4H3FzAJTy0nv2udhM7laWHf6oL
 Wuota8+fxFIyhkGqdHl2a0Gmu3mRPtezajV/7LIKrw69qGeH/VuwtFbKLUQm4gXlpeTuu9qF+
 uj2Le+2cE38tss4LiKreftYaCpMWRIgwdLu6NaPclL5YJ8p0CXuS3yyO+oAP0MAL/2UsYCA+i
 3g6mE9cCieMjsOIQ/4poM6vL1zeEODgGOWHCOU8W98MM5z5BFKNBHTTjW4cNEGP/xUxhu0bp8
 T22PtmycrgOk/dofhMIeM7H/Ni4fvWuksWeDh+gjzLjsF9rmzQiQBHKzwRMjJYtcH0XiGfTq+
 7s8RE+49c6Hqq+x+YNRogdzxN1Gy4PXqN/CDyGTdCLKOMA6a5iaByn2gF6QSEQxx1rVBz93Ut
 8fe13aVAU78stfLNzQhbdzLv9iwY0RMU/NkupCoe8GlAI7OZ1ZgAnISZxPiJRV1TWtp3ZCZcI
 VyeNEAMdMeWWE6Qg5gqbfPGwaBYQjZwFx7oBqhtL+JF7kUy5DPyzhQgOrMnOO0LjekP/tFFZ2
 6qf3Y6VIkd30hFWq0hiLhUx6DNwJ64Wfd2/krprG8SEUKvivE+LTuELv2a937ttaCkx6lmhK/
 Pawi4L6cgZpf2dC9znCepg7xDEcltSrMEW4LCKhhA6Cs4un7CyugFq4FrvsGAEF/ruR1B46ku
 0wzCpxRlc/qliky6ua9fvigPPPIq15JlFaBUAq1Klai4hbxCs0qotq+1Beu86Vxzq3usNecle
 XqXK2fHL3k4KfenVEitkhBq0+kSPJzcpmK/oIuOYxIfrluRpTBvL3JKNiqaQvdPzcGNd12h0D
 RrquS5m+m5HclBZAEK3sP0PcjviX/MKqsidrc1Q/9/WqWumGCUlF4LOxvJ7QXlhE8fyJK6xkx
 /3P+x/jek5QJJ6nPmg2bVtU9PL9gFZjj61CSZQfsgSnOvKwiSJJxc4qfziXhnxLfvZazuGkA/
 uWnbprQmcsix5qYMaYDkUjy5FrwURB4tVsYJ0rQ3qUs2zfEDk1fApdkuqvpapFqEyyeHaLsdw
 zQEATDKGqSCEvTXluhMHRoGdY19qYncfU21fREs9SSOqAyGxseBrqPEzLZuaZNqUeYgkNr/j0
 HiQya9iaiARKB7j7eeMgDrfKDQAe8LXd6KT7rxwxpHwhe7iTaPv+y0+P26Z5TtOhJgqb3zoWm
 f3J75LoRFZW6K605XPKW8rT3ytGxcvly2A1BxjpYaDHDBf1wv6Fu9uwiJfypOzwTSPqYrtHwj
 iJvEKmkXpF5wfeSyR99XZU/6pcbmtrqW++UJfkN0FxGr9ssqoTM0Xu4gNHRztqsvyxHK6LoDL
 NiusZPNF/65Eylrmi6wU50jZqpNfbYVolnXPHIVbrPvKl/2klahzc4UBFitXz/lk877oM8QKt
 bU+3O7bQ4c5U6+ZhRllSMLPp7GRJoJijLzms3Lyntwe+QCQR5G6BOD5giKO0rPHQDlyNvkQX1
 Jybec5FPqprdWYiTgGn45qKzOLhYO6DoTNV5dtqxfLi68jhj9RU7VYeJxExozF7uddtSf/zx0
 NX7nfydqofGAAo+HX8pQtMCGsT8ML3dK7ZDR+NYUlHOBNogEvPOkgTuMgszdXPQqSPTw2Ccs/
 2s/gsvPYBX4V80f+WIkA6zWxwd3Zn4=

On 11/28/26 11:38 PM, Junio C Hamano wrote:
> Ren=C3=A9 Scharfe <l.s.r@web.de> writes:
>=20
>> The member "convert" of struct archiver_args is used to pass the value
>> of blob attribute export-subst to object_file_to_archive().  That's an
>> unusual place and a misleading name.  Add and use an appropriately name=
d
>> parameter to that function instead.
>>
>> Signed-off-by: Ren=C3=A9 Scharfe <l.s.r@web.de>
>> ---
>>  archive.c | 12 +++++++-----
>>  archive.h |  1 -
>>  2 files changed, 7 insertions(+), 6 deletions(-)
>=20
> The name is misleading indeed.  Why it is "an unusual place" needs a bit
> of explanation to convince others, I am afraid, so let me try to spell
> out the reason why, as I understand it, and see if that matches yours
> (and if so, "an unusual place" above may want to be strengthened by the
> reason why).
>=20
> There are two ways this function and write_entry() (and possibly others)
> receive settings from their caller, write_archive_entry().
>=20
> The archiver_args structure is meant to hold the settings common across
> different entries to be written.  In addition, per-call parameters give
> information specific to each entry being written by a particular call,
> like the path of the entry and its file mode.
>=20
> The 'export_subst' setting is per path and specified via attributes, so
> it definitely is not common across entries.  It does not belong there,
> and making it a parameter passed to object_file_to_archive() moves it to
> the right place.  And with a more correct name, which is very nice ;-)

Right, that's what I mean: The value of the blob-specific attribute
export-subst is passed in a struct for archiver options.  They have
different scopes and topics.  There's only a single instance of struct
archiver_args, so .convert has to be updated for each blob, of which
there are usually many.

> Now, are there members other than '.convert' in the archiver_args that
> should be moved out of there for the same reason?  The '.convert' member
> needs to be reset in write_archive_entry() for each and every path
> because of this misplacement.  If there is no longer any member that is
> not common across entries, perhaps many of the consumers of
> 'struct archiver_args *' can take a const pointer, most notably the
> write_archive_entry() function?  It needs to propagate the constness
> down to write_entry(), and is better left outside this patch, perhaps.
Good idea.  21d3cf2276 (archive-zip: fix prefix stripping for extra and
virtual files, 2026-11-24) in next moves the members .base and .baselen
into that category, though.  We'd have to address that first, e.g. by
adding a path_without_prefix parameter or a struct archive_entry that
includes something like it.

Ren=C3=A9

