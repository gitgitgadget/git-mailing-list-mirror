Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146860;
	b=qiVw5F00/AmOKmFrdogmmk9MOwkXkawdtcK/Y78CDwwl7JaG4Gyrrp9vlpWDqN3l1K7e
	 fBh4sC+xdafDyXGIa6uoUeVZz85gYZcSP0vAn7uVWd9YtYUWR3XBhVHonzoC+YgtGr07n
	 lCOD0fDLn93InGLVFBRJDvZ45P/EMCcDEHymL7hz9dtnX4EpoxcTKFKP4Zo7HjUeWe7zn
	 ZQZCuWESZRfUnHB3Wnj5Svg01Kya2QXiSwMm0bdEKIfnxBgp/AlhAS2CoNDGn3B7nsVlR
	 sJ7WTaMBor7CGGkcSc/x141PyDnfjo5L6FDcwNvpNS2US70iKzDioiNjK/X+IaGB9bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146860;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=5tWJUJG6SnYBuBZeZZq8cJ7glHx18gRawtEfzjWMsRI=;
	b=bTfh2S3UJGeOJw/v873/znAWyi2b667jCl0knnV+TcCCiyx90etgUvqkJ0vEe0DaPiPn
	 WwQq9JzRwO40B0VnwNPmbYPUQZg+iCuCuGFBVGB6LpSLEWXXW86LfvAjrZfzwlK1GOGPX
	 Kz0YN8kFvCpBgVNZIY/AEDljQ2JgZu2axlM6jt2lrcPsxRvG7j3DEkhDdgSlEyntwCe9j
	 6tyPidTJFWBarwv27l6fLyvuKui5PFNNMzMID5uz+lwu8X7LxqekuGOvjZ5eKd6lfJ/OP
	 DcUKmoHELEWfw4B5eWj1qS7sBvYRCC8uphf5eCeGJrR2V4Njqwv85a9Duwi6fQOmB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=UYRIg7LZ;
	arc=none smtp.remote-ip=57.103.78.27
Received: from outbound.st.icloud.com (st-2002e-snip4-4.eps.apple.com [57.103.78.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029B9606A6A9
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 21:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029B9606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=UYRIg7LZ
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-0 (Postfix) with ESMTPS id 04B5E18004D3;
	Thu, 24 Dec 2026 21:14:17 +0000 (UTC)
X-ICL-RepId: 01a2a9e7-9c02-7c21-99d4-067749826e20
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798146859; x=1829682859; bh=5tWJUJG6SnYBuBZeZZq8cJ7glHx18gRawtEfzjWMsRI=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=UYRIg7LZI8g/LwDllQBKTjcc5CLjAjIhPJI0RMloe/oH90/KJXa00taXel8zkLHqDwTSi5SPtQLsukwpbKH7deLHgWmOP1k4KSow96CIAgq578sjTa+1mFx08bPH/6VH++yJjSOq+7CrQqKFbJ1RP+Zzx3QHc2PjhztnrAKGBN1dmqUJPpnsXW4XytD3MDLUIP1E2U6kKdX0XQHqdeoH7Nkuiu3C05IeO00/MW8O5YjGSdvp4OREI1Sy4e+9s3NWNL7TrcgBfqISCinC6rMBhXXNzB+s1pcPrIPaw8AgQKJYnRt2oaIMbWj1+W9lm+evKa7mG449LSvD2teRdk+tmw==
Received: from smtpclient.apple (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-0 (Postfix) with ESMTPSA id 328DB1800137;
	Thu, 24 Dec 2026 21:14:17 +0000 (UTC)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64
From: Khalil Al b <kh_b11@icloud.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Fri, 25 Dec 2026 00:14:04 +0300
Subject: Re: [PATCH v2] doc: document gc.auto fallback for maintenance.auto
Message-Id: <FAC092C6-ACD8-46B8-9F61-D4F13A2B2622@icloud.com>
Cc: git@vger.kernel.org, gitster@pobox.com, ps@pks.im
To: contrib-git@wolfgangfaust.com
X-Mailer: iPhone Mail (24A446)
X-Proofpoint-GUID: jLv4P8FPAE_ey9e90Ra9i0Zfi2BA5VhS
X-Proofpoint-ORIG-GUID: jLv4P8FPAE_ey9e90Ra9i0Zfi2BA5VhS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA4NCBTYWx0ZWRfX6huKPnjolqAl
 YtiLul1s9woG120N7ocg6H8BfP4NH72XrPT6OyJyJBqSbOHHAwL74uRyC2t/7IY3myPXJ+XKE+h
 FTAZDgtHB5r+TnLTVpFJgtcHPl85KF0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA4NCBTYWx0ZWRfX+1hKoKJzCtDI
 9ZOXc9wCf6yvWwX2pHTDEhk8S9whtk4YL1hA79zYNxl3N1A7sAJSGqPEZyN+nevbK2HuUF3iy/W
 DZ/9J4mcCVuMvythEhLNIMM2J1yrFh9kpJOpqfFowNtZDmesyg7QP4X5ST0n5r8Nt+GLySBoGza
 EzvmCeefXlpe5dTwh+Dk+3/DceNE9nySWAGnVQXLM1BBlFQ86pBg5qbhM/NxZqrDefctmolrM2V
 OzCiDg7V2ujvwCeATEui7nub9I6lxO3/RnhVAAxCIbBWt+w5LvopWWYmqvST2w7EWtettbgUN9C
 arqyYP8Ec90mK/hGs+JPx8d4+JFZs9+U2qqeQx6mf2idySUBZuya1WHj9P2RKU=
X-Authority-Info-Out: v=2.4 cv=W5CtxhWk c=1 sm=1 tr=0 ts=6b2d8b2a
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=Axe_tEkZjvMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=c8vfPlyRl1mTKFn8zNL0:22 a=swJqQDZ2nBgzo9bayqaB:22 a=HyzYxv5D6p1NO4_E8OwA:9
 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAABPTGKX7Nt3FY9g7g7ZGlibwYJyTXJcSmuhrchx4eycNmb9of8lFt2smSwqAmfUJ
 PLKZ9shwp3U0kmSYVh3EezWZmGKsgP1oHgJomzqwS6nqiHkQutFGckgz0tVBom/3eYHSB1
 jLH7yI1ujMuLQ819VLJy6x6FTWstb1cu+KUlnEIvhgrAE/15XTRNkqz9B1W7V9zZkgJdTA
 dAEaxV0ZnqYBYUSarExj6zWZqkVo5wKfF2RprWyKzAOK4rVy9t9Z8IlVkvvurdBdLPpI6U
 nf4kQ11HJw9ga5oybLpClBvUjsOd538PNBJYASbjmNpsWYyl5BLDkTNA5VBpTT+9XIST61
 1Zwg0XuueNW9wvKYJ0hmJn9ovGqcu2kRGLjSlhuGw5xCAaqaIIYsHqEuc9iDZGVAIdVSz+
 dyrgy+S38G+raG984S1ODlgVrmtFC2y6aoB0xoWevqerfPElr4jrnVvIcA0l3HhVyKLUKq
 n9L3l+7UKsSidW0CvhIh34xtHZrJbBmE7IwzQh8XQ9pUVY75kOqdsSUA3Bcisw/eSmWA+h
 wtxnHakChmOre48m9Wtv/5qwfgYA1qsoFwBWCj1enHS0wtg7jlvB1F5zLq5gO8y3aZeTiu
 BnO7d+8mJm4v5Ni6Fv0EkMdiBpkzW4febmLb42uVmY08zGLIFjs/AX+2tZhIRGUXi4ZXUl
 NT335NVFog28Fomz8bTA7FiL6FwTp+GC/LeAcY8WtZ7TBD0+UWtxzUDG4yjjI2LgbFXek1
 +P88EstR1UKXfm1iVA9v7ipv3reHsbC+cgXSAiZ6qralT+7mfV1DaSPiw8o9MOza1o0R4w
 1xggARBKutQFaHrtwK9egAh312OUFi4uV3LY2dWcpAS+nr7+/G8NZdkGcDYYy327CjBjq8
 UVsmBs9U+6sUuOH6n7YWtnm3p1NRkBnlwquWAlFw/aNCKA3Udme3slMlCamrbat6ghlCLp
 5gdG+Kx+QRB8/9tJA6Y531d3X7wOmS2f6/FkQK2IvXsTLYBzq1uUzN1d0c0ZFgqDzJr9V3
 t+Sqi3fCv0Ch1PO8X36cEQUi24Eqi4+98UQf1pfrCilUyDg4Fki83qrJoLmXKfBY0ThdG+
 GgMT91dpHcvEC1RigcvuFpuFud8wOqIKY/3PxLJdgy22/SDxO+g1+7gth+DgopXy//eFjv
 bb+TM8Lk3MTLRm2iq387+eZY+Nh8+CWD5xP227z8Y/8WOy2eQ/lrnwFGDBNb378QofEIIh
 6ttCjaMj

DQrigKvYo9mP2LHYs9mE2Kog2YXZhiDYp9mE2YAgaVBob25l4oCs
