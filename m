Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253367;
	b=krJ3IZdKzH6bTBcEfBANAz70vF7kJ8duaZLrp90JkgjkMomZFsTQSqFMtvEAdX7hJCgU
	 8K7Dgntu74MpEDDiizMM0Tsfaq43831Lppm7Omt9stPt8s8+Tzgh1lqP6ESJeIH1MBuVI
	 7PkCpkupmpoSQpqIVI5X5psG96Ppxz5tLvE9SESgvxtWk7u/075EF5/hjc/9J+hC2WJ/q
	 +g268yncwNi20vsDlZzjk6u87WCAcca3RxyhWMUsC5fDGsKKpgiwd+Xo3OO6wjdjnedoR
	 39H2qwjlQdoYujoJjbmUrHrOfkM+Xxesj7vw+I/pgCUQ3UsosrA7Wf+KCJtMM5Md4kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253367;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=XR88S4s1YK/XQmBsHflh/JTErq028kAgUVLrYs1U0yw=;
	b=i97Vq2OlcQ19GOHLGuxehnVBh7ERQ+pcygvAmLqvVWxeA2SqvvAE6UgjzfWuhrltCO8F
	 PsFvTaeLjrFFErNxnB5qHURa9pwP2k2aZUQHaybvZRcVlZvylgYuck4+uEvVW7xfiQY7p
	 +smwrwC8orvKFIN/m60O+AZFTpm0p7GblEaIizJ46d0Kyl7205VFyS9SFBQhJWi3ukhcC
	 9xji7La65Rs5YsB6VkWTWAqJFILc7ptZJMM7vCu/LqHpF4m0jXstRSJeedKt7cQaGjw6Y
	 RgwenHaXK9QDADUuedzo15209TdpY7PRMUlD9xSnQl/8xF7yHsQzZhckrGZi2nrAE1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adamatec.com;
	spf=pass smtp.mailfrom=adamatec.com;
	dkim=pass header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=gDf+nB83;
	arc=none smtp.remote-ip=212.227.126.187
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF41606A338
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF41606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adamatec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adamatec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=gDf+nB83
DKIM2-Signature:  i=1; m=1; t=1797253360;
 mf=PG5pY29sYXNAYWRhbWF0ZWMuY29tPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=adamatec.com;
 s=s1-ionos:rsa-sha256:w3y60j/lBS4P/1BXL5QMI5r3VY35
   oTQTdeCChJFomzSZBpT1wBqT35MT3cSywg5qvoV+tycXhg5MxwtHqw4DwlRifSTY7FG8zOGTJfY
   3MrW/h8uOJwz+z343IopU5QKjY252ZmGl75E9BqIW9PPSBr4RDIaZdcRYaB2eeZBqHIkKfkK+cA
   vjlBaSsJiNDcMkHAebRNdybGQ552THr25xY2HUgcBGOfR0BhSEi5DujyTeXfmCCSS4JimfBqrGf
   Zuv9ZkfxVYyc9WS/zybAypk9jgLCXzZuylD0vDFYlv5hMtKmsED/PwQfyxHgg0VayyLmCejp8DL
   OONM8WIU+XiIvg==;
Message-Instance:  m=1;
 h=sha256:
   ArlNfCn3a0ZvTmKDV7v+0m75xvtuKWkVJaR+cR/zD5w=:
   XR88S4s1YK/XQmBsHflh/JTErq028kAgUVLrYs1U0yw=,
  sha512:
   w1DJ3xh7c1ynv09EhuiLZifaTa9EVRyVbcWfVXeFRacCRBksCfdOFFCcTfRSiH4MKVws26zbD32epap0w+mrXw==:
   aOLepXwro3V9AyMqdesAKg3Z/hiJ3faNDQyjDAfnIc8yxNaBKTb5xcP6TsKuGCDVk/61NzmB2b1pBgNr99Gq2g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=adamatec.com;
	s=s1-ionos; t=1797253338; x=1797858138; i=nicolas@adamatec.com;
	bh=XR88S4s1YK/XQmBsHflh/JTErq028kAgUVLrYs1U0yw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=gDf+nB83vFBizvM6kVwW3yt5IPCirlYwrna7x05sgIeFLKXAeHIYDMf0BGNdzR0C
	 9abGHtGuwj976SB3o6ROFlO6PG6TmfK29OHrjAnzX/w3a2DpreJGYyWA9Zll8Xifq
	 tLUbX8qB94MpVk1kRY6SuAxfE84XdgVu8RT+Gl45/XJ0aQSw3hyxuhkbpR6T3wOLV
	 wnZpVLULKl7z2y8O/bcIWaLgSlrSzluaneZ27BNK1fw52etG6+v0iFO/i9Sc1j6Tc
	 c9oEhCjVDFWB5s+iBYcgErXdU4FdypiPR2l/yg5BPFG1qjP7Rsp56vShduuudiBdX
	 +AVKOl+0cA04btWrGQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1Mw9Dg-1ySaJp3TYi-00s7L2; Mon, 14
 Dec 2026 14:02:17 +0100
Message-ID: <295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com>
Date: Mon, 14 Dec 2026 14:02:17 +0100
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
Subject: Re: [PATCH v2 0/5] fsmonitor: fix rename handling in the Linux
 listener
To: Abhishek Agarwal <agab0323@gmail.com>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>,
 Paul Tarjan <github@paulisageek.com>, Erik Cervin-Edin <erik@cervined.in>,
 John Mellor <johnme@google.com>, Dirk Gouders <dirk@gouders.net>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261210145455.1460923-1-agab0323@gmail.com>
Content-Language: en-US
From: Nicolas Riebesel <nicolas@adamatec.com>
In-Reply-To: <20261210145455.1460923-1-agab0323@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:P1FoPOO4cY4oHZx09T4UeOf1nT+Pl3PNw1nilY0xhx9zjj+V+DQ
 UaAI2XRcR9Kay+7qmZipdu+v+ZEYRB0+TKGzYpwzlzwESeqqjd33XJ7wdtju4T+OxnC62VD
 eCiO1wW/fPR/789Bk9Xle1N8yM/31g+0h/eepy/saQUMp5sjO8SLY2scLHVBniD0vP6LlCZ
 qwZi7kDnbk4NfK7i3A3bw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+6qy+HGf4fs=;aqFEUYSVZDuJATZpBBL3esuMOHF
 YY8oO6BMK2BiBuDHq5FMTwMknYJz9PfGyOU5buQHfqG4+NayJL/yQjw4cDQIrIezpXYOjcuUc
 aB4rvMbSYyNRasPxc7Y5InUY7ttY/M3qdMoOKrf14qTfnH9hkmbUuIFiiAgJsYXTvcsFsKeiO
 FOSivT2Z2hPbIWewBQFvtMg5EXcczR0XaRcsybHusWS4BRm+51t1L4y/1G7lBeLzAVszQkho3
 lhf8FbLs+QNzzRmnsWrgzs6qWSTDXmNgXTTVlmxLno3qpvwMy85XHDfUW7Xu32uAwx1dANXyl
 vrmABtz6gE2eYe2EKvEGENROOEF0IJ7lEpxmvUFEf5AFPtuli9eoF3zUS8I85hd0mv2HL1CtJ
 tkcUCnXc+/yRQxXv4RdDLeKLan5rOjUrlI+asF5Ii89GJA19lLChumkJictf8YpgHz2OjJizx
 3HseJhpLszhiu7hJV+uxlaX+vSxSV/4PiBYjykiPBFfB+MdOhrP9zmGGHYjnt3crlitehhZIG
 XVmZVk8576Y6fvbkskOjHkb3qfMkO02/Lp5KcrUnDvMdzjVmGHr8knWDrDX6NqaPcj4JJdPyL
 +vVNGStMrsh+4/656m01JRraCEJZuD2PC9Y2PB5IbzFn+ZzWV+zSW3q4o/AJ6ym3+z1WY16lG
 QKFVq5vBzqaFfGbn6zqawwU2E88IB/jnAKCjzEJhatqxfnCmx45U3SNCUTByx8pt81xKgza84
 +8cGPK4TpV0LzXUYcUeJgobaPYREv7Ge+U62eXppFC5AkM0lORWa7LaeDhejFY8aNAt0oaqQA
 0o3PtOXmHKww82Mn95U7sIXYHpylgYcX81Wm0c+Aw9t75bY6KatBo9r1bW8mE3P8bFuTqTNE2
 rtgSOTLDOgajIeiRXms+0BGalLjdIHb4FNFROqsUa1PfCZqcEqLYbES6Az4+Dm8f9X2WlcMzS
 NGpzRCyebYaezuFbqugIIpxCXiJ2GZbSwA2TVCE/aBXHoV92jSmln+PE8IPblaYN5M+U1L9HI
 ysotO/MWPABnawGkEJouW2v2s/noWBakpR2KY0pS/U/boN+KyKhqa+rABgs9l+H9cQ1Uaoq+a
 okqpb/tRd5exD+A5BhGh+ZfkVI5P8y3tq5kAkIreN+FqKNKHJ5Vym5+WxnaYMs3O94yzL/7jQ
 IMok2Zl+sgJBQX3xUuj8Vf48wLyKSwzVkd1EZU6435l6AnYRoU5vQSc4otRUHJoRU5xL0frlo
 i8MJrPOw9vf1oEdPCST7+TZZwYw2mZGk+xD827SypTOTHPqSkT9yD7t7C1aId7O9LtAblm7uG
 NLKo8lfEGSaO/Gx8m54U/Qui/IVjYOKlOcsxp+GsgGxhxmTJ2gIhfGIIBU62zcW5glyB4Gg3q
 XO7o6fDSZF/FAaI9JNO0C3nGQlB0R9JSD8z37XLKU+9rBKXzUJ5p054Je6dqwU/lp2/2TcOG7
 swOBhlmV548CtiE3qhALu13pMZNHmlyHMN8HM9iUtw4cc5N23k3B5zkzpUNYDPE38O5PHYrQg
 TvtAIez837q1Hei3+sGmnTUk/RvWg5L+ZBMu4r8g9qXRGQndG2FgeXNBDHzVEe2y0HoQGaatv
 LKYzDg9uGPPklD0p22ULI2WQAMN4zYDx+vTHo0ZRlqQ+WpITJvTVXANrRPVznLSXyvptAig2p
 LhlJcfYJHfKy/hv4WLIhYaFeIzHuBSPrDilqcBIVH/xrWB8o6UMMnK3LSYBg0G5atTQKu0uZw
 2BNfQ8x8VjEUTBPQZyb02SAUc56fzTaRMmvVpsGAZOQgZTpofZuSFA7ysFGs9pS2Do6EwKQyx
 Z5FB+d0B6YAw1byJAe1XhY3adCgcggQbK82a/pv9pvVlGVNmtAQUCPs7jxFV38rgu2z2YCH44
 8X2BceThYfv5D+yT33ak5Tf3i0PG2CyjZ0HeeNAw4mBVOf8PYxzxi9LBuP85AKtGIXfycne9y
 tCIoT3p/FUyCOmxiNjfUBqApeqwpXsOdXIHmVmoPo+2gDIPBIrJyxlyEQkRkwv9wgO8QQfMNe
 2MmVoKq7HUfMIr+v/byfrlzp3NTNXBTR5lBly+vLfEe3nydXrdjybTsB8bd9vQkgo1hzfnqbR
 134DPinVyrgAynJ4wFMjeF2wxvaQqSjzI9wm1OOOK9F7Rkf5KcTcg0fJm6imbBeBMiov4ZRaD
 nVARVGd1p4gHOp+jpaSkwRzYfiR0IKv4+gARon2MY+W4oDTCrpab1zlPXI3s/NartKIGcHmIC
 HcGDGPbaB6bXmt/Sirt8P5Z8c9QpTdGfAx1WOaPx9Sn65tAtM8hmzjCOze4ZJdPGzKz9acIsp
 QPWkhA9ZSzjHipClzTQFEWI2JwBT/RlQfdvzqhhlLKSnStZQJuogtmRUfwZEiWJuBs+fdFl3Y
 jTLTS29Mel0uecspuimSlSbvUyKPgukzDxi+yC+W3DQTADVyhSAj04QWI4o3lC2aHiGhDm8gG
 0IS1+W5wacQfPnuYl4vuVeO3jozbO7Wk5VewXtdqRtuyV8l2jg8C3nYoHJW7iu463RfCazbpe
 UJf0ByoHehC3v6ThSuM2gT87SLLcVzKnRkl1S3hTNjcc6dfEtHRQ0Cq9+kFOb7CFQJbwfCwS9
 8+RBHkEA97qoMQNke8wYkCX64KbbcxpQjOEwp0jBS8KvMwZZkS8v/DlTDxgIJK7+T61z4KuIV
 l6t+iQPcDRpj/oTLsvjuquA1wypBdnqRtz5My5x9IivInjytaTGrK1PBJ8UcUaNGz1Snx8VBB
 cxSY6Y2Jl5EM28TO/XxFxCzLkROilV5q7FyXSQ8c8bGnNusSp5XNVwVWMwur0Cm295YmLrz5v
 /vZcYUFyNcwg2ouajuygFHjGlhuNJdT26+jTrUlqd7FRnSNUEhFHwrNuaaOTtv3lpZbkSSdJ7
 UGFHwLIXvA272tWRg5A==

On 10/12/2026 15:54, Abhishek Agarwal wrote:
 >=C2=A0 4/5 When a renamed directory cannot be watched, for example becau=
se
 >=C2=A0 =C2=A0 =C2=A0 the inotify watch limit is reached, the listener on=
ly traced it
 >=C2=A0 =C2=A0 =C2=A0 and went on, and changes in that directory were mis=
sed. It now
 >=C2=A0 =C2=A0 =C2=A0 shuts down, as it already does for a new directory,=
 so that
 >=C2=A0 =C2=A0 =C2=A0 clients fall back to a full scan. There is no test.=
 I checked it
 >=C2=A0 =C2=A0 =C2=A0 by faking ENOSPC in add_watch() for the new path.

Thanks, this and the other changes address all my comments on v1.

For 4/5, a test seems possible after all: since Linux 5.11 the inotify
limits are per user namespace, and an unprivileged user can lower them
in a namespace of its own. Starting only the daemon under "unshare -Ur",
setting /proc/sys/user/max_inotify_watches to the number of watches it
has, and then moving a directory in from outside makes add_watch() fail
with ENOSPC without affecting anything else. I have a rough prototype
of such a t7527 test: it passes with the series and fails without 4/5,
where the edit in the moved directory is missed. It needs unshare and
unprivileged user namespaces, so it would be skipped on many systems,
including GitHub's Ubuntu runners. If you think it is worth having, I
can clean it up and send it as a patch on top of the series.

 >=C2=A0 5/5 A pending rename now remembers the watch descriptor instead o=
f the
 >=C2=A0 =C2=A0 =C2=A0 path, so that rename_dir() finds the same watch as
 >=C2=A0 =C2=A0 =C2=A0 add_dir_rename(), even if other events come between=
 the two halves
 >=C2=A0 =C2=A0 =C2=A0 of a rename. This is only hardening and has no test=
, so I am fine
 >=C2=A0 =C2=A0 =C2=A0 with dropping it if it does not seem worth it.

I would keep it: it is small, and simpler to follow than the lookup by
path.

I tested v2 on top of 566b6997dd (Git 2.98-rc0) on NixOS, x86_64,
Linux 6.18.63: t7527 passes (74/74), and without the fixes exactly the
four new tests fail. My reproduction of the original problem (edits
below a renamed directory, also nested and after a second rename) now
matches a full scan.

For the whole series:

Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
