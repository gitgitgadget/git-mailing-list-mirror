Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819814;
	b=Ng0ypS7ytAWdFdJn6AUscyeoT0+VRfFQnFf5XFt3LWfH2IM9zZESDq2zvvtkISBn0nrK
	 2PcvMuqH9Nz8n+hbVLRu1SVNEA46ffqX/rkMAFqFElRgyF+q7jF3T/F8RaWF20N5UkF+6
	 z0EXYaq+bEAFJ2dzezR/I3tD2SxXTrT//6LoMNlOFEs0OO7UGlIWU9UodXSYYpw/wAby/
	 vomcxEy/8rTDc7IpkRY007TVKazoXynMtYlu3621FFPcre9q/ge4kN/1jILTKAq82/UlK
	 Z1RqtLb0JBruQ8KHmP6OFT0oU+KCoS0f53dH3A3Alfu5X2DRksd60OB+SEeds9DcS7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819814;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Subject:MIME-Version:
	 Content-Type:Message-ID:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=TqKxKRyghBRpr10tPrYPmx5/erT2dhYh/SYetToK4F0=;
	b=QyLGS76atAsGeeGyD2EbXcfFmKi+yV9t4ba+CSye1TZsZdsJadK3wlK+OmGppVO/Mr95
	 uXAdXAXKY1ZGs6rN6jl8Xjqmeo8mcRERDNSSQLwWUP2iQMeoTWd30rmAoElIFsJz0N6wN
	 WfLSAEr/Nm1cd6oy/DG48/lUIprxSo8UQioJsKAV0x04dFRdqF8XABL0Te0i/LCPdRHHL
	 eZtCwLibJIRupuvRc4Em1aNBBB2eIUpRwi+jn6Uw/cejOKo2IvkuOPrRqKyIfo3fZgLcb
	 dLpZd9xDby19hYsgs/8bJ5/BroBvsUcWPvlOl1Mj0//mE9wgSRBdc886jJq4hSDFAqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Q2Z1pJlg;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EE7606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Q2Z1pJlg
DKIM2-Signature:  i=1; m=1; t=1796819811;
 mf=PGpvaGFubmVzLnNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:MNpI2wGMEyFDNp1tlwBKCgd2qznP
   LlpcR2U4DUE7hwrV5/tFIOZYdQl8Np8o0XUD7sQ2S789SEVfLHLD/9GcpH2mnnDI22Jb9/5ww81
   L2zzovDGXtpjLPp58xc8DYHrNR0yJw7i8tjfvlrCAAWxbasCliooH7kbaA+Oa4t2Kto411SaCca
   TVmFaak9nO8xC2OpO+eIMsfYHCFSY0Ib8AdXCtNweWyl/t8gbUwnmtsL9yWniJKVmaNiS7Q0zW7
   PJmL6d7HQuz2dnXjPmzcF3nP4MoW4oP/rdD4DXYLII6P6OI7LNFXHsa2NfJrn/agOwRpZjnyYAg
   /jBZHMZVc3Fing==;
Message-Instance:  m=1;
 h=sha256:
   VKKf6L1jlMMVvfCjY/m5V4tMlqS4bBJsYAaLC5dLnts=:
   sBKw0/SHFgn8sEhvIC1QbKbLMVsR/WC21GqOJcRbU9o=,
  sha512:
   xX0QPmfsMGToA/Kg6cmP51Qjkd2z8HvtrnUnfy2oLECsP2FnTWOMj5v5TfEs7c5V2DYX/VmMneVQpAK3D0WyLQ==:
   HoWIO+gdxjVWzSdru3ImTcN+N6Rz4JA/RJNwkXvVymo7HLvF2UH5h77LTPKoPR4bMl3KGnlYWVGa1rd+9hHJuw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796819811; x=1797424611;
	i=johannes.schindelin@gmx.de;
	bh=TqKxKRyghBRpr10tPrYPmx5/erT2dhYh/SYetToK4F0=;
	h=X-UI-Sender-Class:Date:From:To:Subject:MIME-Version:Content-Type:
	 Message-ID:cc:content-transfer-encoding:content-type:date:from:
	 message-id:mime-version:reply-to:subject:to;
	b=Q2Z1pJlgm/FQBgNEQCkbEQ9qSQTisrMMPVf455jKIG667Zd0yZT9ZpJvn8pOynW2
	 tJcjHNCnNvPQ0k1TlijDh9FAgRpsOVpygXPz18+4L7HZtC1FmRlfOlMp+v5OaLzzQ
	 9O6KCMIAN9Wtmvq/rsN8/kK6gTrCYdPubjzUFnBZap3Ine3yGjhswYAJooXrGZM80
	 6Kksy3wKPl7CZofO7Gu6Ikp5FuS7ZE+l7NeEcYhxe/ZcE9U/Ki47l8i3W8UBHxjd4
	 DEBOB6uXL5eG7YNTSa0Egrb1hKrG3G4nHYE/1vBfpMUOoLPbDfnbxy3yeDT5VViWz
	 miEFVwP77+igaRYRZA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MqaxU-1yF3hr0MxE-00i8c3; Wed, 09
 Dec 2026 13:36:51 +0100
Date: Wed, 9 Dec 2026 13:36:49 +0100 (CET)
From: Johannes Schindelin <johannes.schindelin@gmx.de>
To: git@vger.kernel.org, git-packagers@googlegroups.com
Subject: [ANNOUNCE] Git for Windows 2.98.0-rc1
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Message-ID: <1McH5Q-1y9VGx0dSe-00h6Ox@mail.gmx.net>
X-Provags-ID: V03:K1:eeXzMnAbAHug048crCUM47mlA9kZo/6Gt0nXuIGUeBn0Z4A12Xi
 nU4B4+iQW1WBKDi59DNG5dNSYaiEChyf5qe+KPlFS/yYa76wkwcMVQuCoLc0CwbC81e9XVo
 pqvz7AU0MW+LdFTiCaCJZMumbViGC/JtlyPlDtWXujqfW7MspLyr4B58qmbZMGcwWc/2AWN
 yzE4kKzTU0XAPq2nQEIDA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:D7T2uteAtAU=;58j3HN22InScNUKWjnK6v4t0Pxi
 jCqPz9k/BVzxC3+tVqO4wH85G3KOc8PW4FboRjptPJAfIsNuGnWWF/6kac+YhopCIONRxkBn5
 H7ZwpfK35f9LlSTEEhonUopx6qCIzzUtJgL3Eu2SkyMwlm+YrDJpD3OE+ok1lopNdArgAhbHo
 X+3/rEdNsBVa5fTEVbUx4dC5jrUC1/OeSTJ3gAjT8P8C5Jy0ClR/TFDsssFI+VcIyRBJCxJ9C
 064y6ic5XInvvzwaxKV/1HWbG9ZugHJKP1sKChF3rtj0DWZpuwC3Pc+KbM+QOuN0uJ8qFccfG
 tT4W9v16+8jVoBuF+dpiSCMqjeu5iVxlAFKtOMfs/hi4v4fclu5Y2gAAlnMOx+C+5APOUv/fx
 vF3coM9N9EMMf8W1VUm2Qc45xIPVfsrbl+DW/mM8EVRCnQ6r3nPhotoDPbutt3OSGWtLbd3h7
 6b2l3u3ijYf2B2AYoX1aoLrqZ2Bi1AiERf0q1T9tOeQ8Gv5uTg++zNWnuWDPrEyMCXM+f5rQL
 7tDoNdTfqY08R8/HmiGQ7g338T6U/MxyOu3EXr5MB339KuNU2s7wveY8ikUXIsINOeuMAvS4R
 dbw/EvxQ8iJ5ElDc222z+QoS8rIzvVqnSAZGWAK2dwZwMtKYEnDLrRwATDAlBwuLVZrA8TBS7
 03SUWmZHviuhejYlCcCJERlvXEb5D3FBSV4OKpUSzddho9V8RHRBDFV79F8IRRZFoRqY5eSEG
 dWQQUsMp4JXRGLaWwLlZExImZlZP/4o4D2A4jORyUp4urh7lCGqRhokCKA7zJJOq3njTkxfu5
 zXib1iXn67LAYrTxcjV0qLrdKuAEZu7d7fCwnYET3Pr37Dv+9SPXpqNz0EYk90T6SLTLWOxSD
 vDPsSV1uI428w3aq9Nl8RAqwzGYXZIzjXciPsphbzFrhnQygHNLRiO9QDuy0dWSpEZS1TWidA
 8xa+Er/6fKZrYDvwiDpPyx3HZGcd3EWQf0oEZR76bZ/G74ZSmkmUc/9K1rKRxBat9YZEJ4CYz
 yp6qMReHowEh+iIQi7QRxJ0eptg2oUw6Tx4f1bt2dvNxn89iN0JGyjYlsOETRhEMoDvVbxLFZ
 q4Usuct3KlBq+7Cflz05V94aAF4I6UBQM3o3BXR8QcSj5rGl+Ls2B0ysFNzPyYZScjx/g927M
 xnGAfs0hZYwN1UIv6xitnva0CuSu16mUi5Ljc6tU211L8pquizxPHGruU1saqotPvaGJL3NXA
 IfhlLoqcNlxrJG4jj3PxqowU70WatYeSoieKk61ugnSVxwJVguOWxM24D6aPvyB3IQ7i9jUV2
 dIGerVen1LhkBsB/XwuqlkmJgvEzhmD12Wtb/Jj8orotykBxGcUiOs3yqrdFZ8Zx3qklrhu+8
 LGXsT93VgH/V/2Qy3lBV/mOZ8kJuRe2gAdWjlVG+GtAcFhqPwn3cCXGNTx7h8drH70ol5qXMr
 3EFfzydL9eUZ0YsAm+xsqklOorIMv44w4KNvvGZxgQUL7hakXFO658A0Dnr4ybmRmdOPmjk3L
 dHdiSRHjaqfwVNCZYjZ6Q3mtAbR9xR3FkYeDojP82kv7jecOm6kKsUNUO+tYIDhfyMBeo9W2Z
 PXzG+pkDGsV1rwRQ5dlVxpklWa3BGk5Ml9HPV8AO9oN6FQrbHoJrp6ZWF/16vqL1VAaO8OUyq
 1ktvkBPheT4ZlsfkBAr58FA+teBATLjS7Fp9k6su7b4qbiuKz3coZM8elK5AZBfoW23pnCGx8
 0EMk+obPgV1InQplVdkp709oh3c5EXzpdoz/Ldm2eeK/O8JXCXGb0CzmYD+yOGYrES1eOVjog
 k4gKQ789Jm20ydZrR+AQV2ujJDbUxp5ANsCWPgp+eA+S0w39MznnRHxpVTcUrvJ0o5rurWMHu
 EqCAPo5Z9tgn7u69qRAYD+lZHDAoUnTFzX+uTNcY+ZUW/s9H43MKNsO4W+TD48wAl8MvXEs1U
 1ztdLBTTo6lxruH9gDI5y32Bmb4bSkqcnsID5x68XR3kiZNpsZGjJ7dgcyyMbWdZVOUs/34bq
 6/MbUO40EDL1eXA63j88vshz/ijnpieYmCAaOSrw1qPLqYI6btg9e4A0Lc7AI2dABgwD8m1UI
 5vrbBV3KFxNZSW0txSdmjxvhWr0Aur7x4OlIE8LVrTrxCciYNK112yWm8c9RCVirCehpX1gKT
 WxRGWKPp2o32ayPOMf5y+77wfbiTMhPZul9yGpuERbKvtoPKpzAQFflqHAk8Q1Lm5xdsSAB23
 orl5G/D8p2X0ReI7Jn1L5cN+bUg4koTRd3mKfNluKsm4yZknBdoAba2m9NPtiIbgy38lt196N
 PFwahZ7yx5KQhyJNod6I/zEMFoZXG48Hsf/kv6pHYILLCSaoPG2Yv3okJSkzrhYeZdSypnMum
 PX8bD7saa86I4W22ofatfIPXsBMJIHGIu9bCIed63OAOfQz2vgyiW0vCw9/RydOL5E/5uuSLR
 wPguRZWiZvbkB5Ccc8GRk1ezNG0M9p0PGo84f8Iu/6ao+fBjSxsOsGTlpSgbxxtrxLmkbnMmD
 B0Vg4R1rpLAtnU+X2wlUhQX5GGMoAcXBxMJ45SVBqOlIdDBARQ4Dam48RRvAYMnrBdux0226f
 LdEpYbJsnRHAQWi11Ba3j+EdeaAX0Kxzam/9vJ0VV+p0k/dTPLEjNEkCvByD2U8mDi1XApdAH
 xbN3p8bzaFFS38Wevg7touNUc9tg/4QDXSJUmf2EBS8FEeVnO9oSSduLw5V1tzrAz2uw3Mzdi
 nCt0FxzDIPUOZpiu8mVchIDyKhiC2NVUgapt8KDRmQ6WNAMnZy8HHdjKaIX3krYmhUYFTDcv9
 ZyULcWYXZXs8ALcoA7xWSM0f4U9ko0jYlSYQfpTyg250lRq6BrZpqdyu9dv7XxCJkWMYECxGY
 kuwiR5WWqduk4MvAP6SFSQ1AUmnv88FHrdjck3AhFF8LtdHfk43E0mBzJs7w3uR5IGxbGRJT4
 4dm3R/8gBPPn1nDA3KrQSTQm/OHJXkpw9WkSdfwr0u+hFs/KL29QM4cUdH8BwvH13PWLf2O5z
 xJxSJwMCG9lXwLXDPM0tSeXXhtwjfGgy/bdBHaJCHa/gHUnDHzKg+LN2fOgMzvdfjFnwki4Cn
 k4LgqZ+eu+Nl9cN8jOFiwMXRp3fXdMa9M5aeIvv7/GzqLsHUBb2lLYgTUzqeFPjD8aY770KrM
 L5BURNtZgAM2EUb0iKpEV2YW7+nHYdx+7efwA05KOQbQsKfeWWsn68qU/mfdFGM22nt0YEGwk
 PyE9ymP42cNk8l6xsH339IhThR4m8ilJwUgA86ExmG0qzoN2fbDZa23qwbExAa3kueoX92wz8
 BCKJsY1ox9pULwVpoHKrV5BkP1ndewzx1ia7Un2sB0uR9rkCJ5c9mjja2sD5f5naZTwyUrgsI
 tUJExcrDaIoRhc1YczZRNNaQ4eWJiNDULttsjZcZAsS/2EeejQ+1iVFHLyVb47aGTiRaLlhVC
 S4gBKlahyYyXoXwm6kE92aH2JGIwwHI0FMyWd6LpIlsAmjs34Kk0yWvyr4k/UKNmZLCBW+8UZ
 2cT6TE33u4pvmntPMPSxAK1fYqo/As0260vnGzGDv2QN/ZIEh0MzV1FEZk6I24eK3W4tLRchQ
 BQ/fzMHaIRi1KnStY8gikAiyX9JZo54nCs/Ioiosso6liDdHJmUH5gFgiiOpxx/D8tCgVAVXU
 8OPouS4r57ekn2dumubUiFGdDNQMYYzmTL2vygs1f63aQ0o+fPbVhbluUYJ4cbLPcJYuaRyOw
 uxBvU14eQDVlwEDyWhITmbo9x3ODYqHbaeOue5DxujhcAMEQK8j4juJyyt3yF5c6XOdO9oQCy
 x5La+ETRkFpAxf50nZehsNcDISjJuHQm5AxBVLnUuG4/r2AUKjElKq+aDtluXDSEYK0IP0p7c
 j6acZNC6YjoO0DS4d5/psN3BfQ0y5ZAHqzjCuCDdFCr59GEfZQWAmDs3kUrPF7hYX63DyGhZx
 qv/VQjY2gz+zCsJ6dR5LDQLx++vmag8qSP5z3ldmyEeEw60LkInxj87tgP0Lxb5Xb7/6PvFQ7
 kfMjCXShPjKUnTitduvXCO4PMXI34qbeciL4wW5OJhHAY0P94Gg1kR4rZ0PiEdlEHi3ryynn6
 u5mHhyRCLn4qOxbjN2U6v/pT7k5iI/m8/8s3MblkMeMkdZrnGl+oT+6xonLUl5q20YUr4HN+9
 qkrR2QUbt6vOvnV86Uw73GZaDu2/RqAyNvR1SZt6TLH1Xl1oDEyv0urWIK9jEK3CN19iCBAQx
 +Uz2s+e1y4EaHPi7U+PKFvge9elkmUbia/B7mvwkeeMf04qlQZi1NQFGRKI//OAGceTb3ZJfS
 QuYa8puqv9zS7Ve3AIhBBfPg/RD278wmKj+ZRsZIU1v3jcE8B60eONl9yoAlwH3/dyt5DqRxS
 Iv69IeDwMa/COrmLmuPonIwA+9JVKnVwWLKW3emWIQrw/9DNTAG+cnc2ndHxKC7Nn/p6yOPFa
 cxdQDJYeo6qjmPf5c07o8wXNKov4rgcy3BMDSG2O5p5Za5UbJ7nHBcaVSI/u+soQgb2MoG29l
 l6pcLX80xE2RMG3ygDTmUZh1oSABwfmeGsoNJtGWMg3iODaok8JakQuBS2j7LOAR0oVKuIBq4
 6JbHvUbE5Jl73Jr6hhHJL8lE2r9V5WHaR80UXLIp26mk/MeqzLQs3mKTz0r4dTkhkgc3dyXEZ
 QyFIruNQ+6yahz7SQg+3f7tc+x1eLoFZhEsy5eWc1wj93dZZzEC/uxRH4MBBCOwkVF4PlEMCC
 atSxYyREpPII6lMKkJGUWE8kffUih7PCggpVS0OeLwcBcX3/4kyxokQ+pn8Jf3mQLJumY8SJl
 7bnUNl1HUUW2h0unHD5WfKz9gULUpukiwtkGx1HxoIETvYm+rdC3oEupUv+yYbo6TMKwOabVv
 /kUHuB609xTOWhivPI1/d0q/DpiRVibuGZHek15O20fV0W+Wak4AjQDceN7N4/aXLjlTAO3vo
 GIGp9xAmTDvME/RfkUmP/u4JAvtgFk3QvNIVeIrE+fBNNvDltEqYuBgYWrXYkT06tK93q+/3g
 +y7BznnvPvdttZd6W1VTBb2qzLibpovACgBtND33nPI3qTOpO7h0hjaU4ZgXtRB7dPYIq2NcN
 DuvYidVlbk5sM9LlndY3LjrlHj72XsKFL2hd6+Pi3cVY987DwgScG/KBEodimZNTzE7GSLzgD
 +1sbxzenAVfIeaEkZgGSGOxJJsc9eJyElywlFxg1KC98wGD/GDCJYflUKnpKcKUgL/LMTDJpO
 EOkpmgzVNHUCf90fHdLGn/AKNmDAEjTB/qIpxEQqVYg7cMsDo4bTTj5PFBwVc8lv+UpjACiTS
 XQZWF55yMVzzg36rnYoN3XOgTsO+2wI+mWG0Z3BJbWkj56Utb6LC6JfgsxAOeKPOO92bHxOzP
 VTsQnKSSJw+Yn+M6vrbwxeVelwaGNT/K8bl7l3/OyL9i10ilCx+w5fNl2U+oOTvenh40Dc0JE
 YnXdR9v1ly43lWWpjmfTKKBy46MCrBaJ97Tpla2AMbdESlqT+jBPTloyXOQW/gLbgYSZpK35l
 nms01+kDUiifajfY5ed6ks5fzMJocyUo8t7Buq8i0GZbHq1sR6wUsCAhEt/3PtAQqA5wiSD/B
 vr6weKAiDDb/ajsm3rr21i12BHxuvm0HeaN7RJknIvG5lQxCjNv+NA4kmOikEFF++zElo0AXO
 5cULB784S+HSNznFLUJ4gFeivAVMBP+R//RRnjSZ8Uoh6WB4pPUdghIrBrgDK1tyoDG0GSrrw
 nIMNR8Vv4FQYDN3+518/ntpM5iukuqEO4bIH2P2B+QPIiMMaCWOWYuzSEuGjiAUfl57zoK64c
 vvIV7TAMZbJUxGm6aKe3pvSTxSboIAgxzBUv6bQqGPXY9xnE5AonfCHpUhFB8gUuy6FxJ3Iru
 oj46do7JDc6c7Dj7fWttyp4nGLQJsbM3/jh5ePmXum0bWzCs1b9PDAfwrSDh3XK4suqHvA/9i
 U5PfbQsa09QeOGNYwXXAoEn1ji286j2nIYHPdSSF+z6ee0j/vhiRumya0kca1t2TR+wIdHuAR
 qcFpuequWpT6fKoJIlNjbkSaJxnK+YiHxoGJsFgpxtULb2gzKMDcZFhKhJfAgvK+Iw4cvkD/w
 CHWn5KyKSgWjdA30ky91fP3bYLTChnFBxTCFxuxPkXkjEzyYLqHjaSOS5ysr1b6CkJwTHB7uA
 x1VYR0UyMJKlnaIH9v6c9U3LBTmgfPih1UtVbX76yVocj7w0NWQeROub/53kWTS8QeZ5q5bDI
 QHj00ZNI+T0AOtSOPTBTnHbje/peEbbUzL/6jXGtTpAY/DmpWjRzZ8rDlqUuB0fcsMkGn5to+
 jlu9HK770c6WHn0gqjW5NhUo0k6u6dmiddW2E73NesUYePpemzrKMKN50eUBANP5mTB4cqg6F
 Y2R4EaMYbFO1K1gEIQ8IcLG+xm4ruDPHoqQydo0Q36S+Psvgm/SkOjVodcutKDSgvP57y7ar8
 7Sc2nnBrGHv2yRuhc9TP2XBeXbeLSSLiBbFGkkF8hbFFHbG49N5GKBjjgGFOrT0Kr2lPUNZPF
 Pv/PsQ/eBN0OqzRhP41IbZ/lVpiInRHGJhlzrbZpMlqAEvsGScoFRdjIyPA+ftioLFG9sVrl9
 ijPqeB5amUUkbTew4RbxGaU3oxg5tlBRsoNqTiET5UloPpohsLGsf59WXRrZ2yLRyPY2QrW+4
 Ji1SMmIHII0GmlSmMx9xD7zWDYxLCyg2Pis1UmIRol5/Bu16T8AfJFgiNKXulXZgV6U/TGsj1
 s5Z2Gx08Wov+kueKx+2BHCJbcPBOha3m4kO1GuiUdin2obbH+a2nAnyvB4uAb6dNj360RSasz
 79zcYySqHUh0SH5PAmVn9x+V7aPHfGiLPxCQZO7utXd80MslnB/cqGZhTtiupCOACzgUXkb3u
 p5xutcXRTh2i19CHp3ofwcgVjH7xLTKRcRjYf80miv0GH2YHJ3obaWSHJueuOZjXcAYqXR4Vn
 0G7ri3nya8TqG7kf69qMDyvnm3RM816G3tOBIFt39FAX8M1oZw0ATWkOQOwWv8+0zlMJOTABC
 inZs0+B/TkqK8azSYuwH5Hck3SEM+OQwxhB7QS34bDyvzmkRXD0+Ss66GoRgpmknRNdW1A7Wo
 8T/gWgaKw8KVdP8n4WINn/0y6ZWHeQDeMiYPypgVcLvqggNiF+TxDcNvcZtmsxKor0fku5Ug0
 Z5sLJbv6KhVHwYrU4E4HQEvt7un53wtmSEzlvb0HYbXcFf6JGV+X6CqEwipDsGePBjmXOhd33
 KZMCKNYTMpacxQQ+LVJmN8QO

Dear Git users,

I hereby announce that Git for Windows 2.98.0-rc1 is available from:

    https://github.com/git-for-windows/git/releases/tag/v2.98.0-rc1.windows.1

Changes since Git for Windows v2.56.1(2) (November 30th 2026)

New Features

  * Comes with Git v2.98.0-rc1.
  * Git for Windows' launchers, including cmd\git.exe and bin ash.exe,
    now start faster.
  * Git Bash and the other MSYS2 programs that come with Git for
    Windows can now run inside Windows AppContainer sandboxes, such as
    the process containers of Microsoft's MXC (previously, they would
    not even start).
  * Git Bash and the other MSYS2 programs now work under system-wide
    Mandatory ASLR without any exclusions. The installer's
    corresponding workaround option was removed, and exclusions added
    by previous installs are now removed upon upgrade.

Bug Fixes

  * When Git for Windows marks loose objects as needed ("freshen") to
    prevent garbage collection from deleting them, they are now no
    longer marked as writable by mistake.
  * Any find / <options> call in Git Bash (which enters /proc/) no
    longer leaks thousands of handles per second.
  * Reading symbolic links with targets of 260 to 4095 UTF-8 bytes
    could fail with Result too large, which has been fixed.
  * An MSYS2 runtime regression that could cause SSH to exit
    unexpectedly with poll: No error has been fixed.
  * git archive now preserves 4GB entries instead of truncating them.

Git-2.98.0-rc1-64-bit.exe | 3b25fdebf577c617bb33faa77902e49a9fa9d6323bac786dfc243d48cde6ae61
Git-2.98.0-rc1-arm64.exe | e6042f0ab5cda29eced9802ed38e1d2d878e09e5cfa5c5c59e2ac2d572c0a9bd
PortableGit-2.98.0-rc1-64-bit.7z.exe | a9e693ec8461528e56e20e0b54512510e3f1d6ec8a8ad776feeb3e8380742001
PortableGit-2.98.0-rc1-arm64.7z.exe | efbf45dba9489e241184469cf57d7819387a1af0ffa06cbf3c9ed12e8b5681ed
MinGit-2.98.0-rc1-64-bit.zip | 9f265809d03dd94b8ba26e28e9d0d2cef0593deae038ae02cbe8e8ffba20195c
MinGit-2.98.0-rc1-arm64.zip | 90dcef9588467890a8c92124a395167712524b7bed146299c12d7e6786dfb17b
MinGit-2.98.0-rc1-32-bit.zip | a8cbf15196a8746b8008dac6574fccc010e6b54cf27f8c91f525c7cb857e41cf
MinGit-2.98.0-rc1-busybox-64-bit.zip | a9838c1106b7b97be5d61ada4a44e2f4ec54b126de8bfbcde4b94e42471f91a4
MinGit-2.98.0-rc1-busybox-arm64.zip | 53efe9812fcbba3aab4ba84fd8131aa783937ab45793b065b9f963da5e91fa4c
MinGit-2.98.0-rc1-busybox-32-bit.zip | 0013bdbdeb1df924d6c367f5decb1933622e11b66ca145d0e0d4957a7b76ea7b
Git-2.98.0-rc1-64-bit.tar.bz2 | f63ff66094c5307cbb46ba4d21723de7b985eae1396b3bbcf4f663e8e8d57c41
Git-2.98.0-rc1-arm64.tar.bz2 | 7b197450caeb25ff7d1e95cc25a32821f53f837f54659908bf819127e785289b

Ciao,
Johannes
