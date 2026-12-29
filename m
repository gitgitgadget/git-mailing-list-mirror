Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568456;
	b=tW/VPQCVWyaigyVUElcPDIokR49R379Q62Rm1g6O5kp1M6I8dkXkpGsMoWLDh8brn7bL
	 7TL0AyeUt1zXhDDcEKEwX/oSkULicX2enIKYUCs8KXGoOL40WlhPHcKfViKr/ojTvQRlI
	 xKeODdmDMZHw3f2FrWsjm+vUAjUkL1YyCbZsaYUSL5COSD93XBRjlo9gF3ip6f9ZoZq0j
	 pZ51HWhK8qh/aD/j9yn4GFYLbLSq7vrPSV+DWpQuis9ZyUH6bCCgK5ZQgs+A1NxpO4zqm
	 s1HSemgCbX4p6DX4YgBeGJrD4MEa0YwiGnyhKZVvp1xW74FDUk6LfoJ7czuzD6FVjpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568456;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=YcKeuWsVVCTiSh01RWmJEw8HR9BiPcRNmvegDwgFM4s=;
	b=C38tD1KLHOO50a8285OrzLz8V7n4ASlSmpZgSbKQil4bnk1TTT1j8BQPv9Q3QpnR2Xvh
	 PQ6IBXSf2pyjxgCADroSdq43zdnY8syOba6QGriQVhAZK5DGf8YIkoc1DfinnpeeMZFHZ
	 7/Q3Ipd/U/yScmY4/IKRE5B84qZjTM2BtCkWnbr22qs3O6cPjoMt1Xss96N3jV/vPCDB9
	 JIwAGwAcl5T+6HxwckZidmY9l4zh8zxXVm3xugHm9dUhWs0dQH94c0RrGXweL6nZcxHcG
	 jHGcOV2ZmituojsbVqfzp9OVxWFMwegpX9RhKSQE39FEyDLF04WedhXuJdbZXKxA4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=lraiVr1S;
	arc=none smtp.remote-ip=57.103.86.143
Received: from outbound.qs.icloud.com (qs-2005b-snip4-2.eps.apple.com [57.103.86.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AE6606A696
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 18:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AE6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=lraiVr1S
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-10 (Postfix) with ESMTPS id 038E7300023D;
	Tue, 29 Dec 2026 18:20:53 +0000 (UTC)
X-ICL-RepId: 01a2c308-a72e-705f-99a8-c9b53a1e7454
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798568455; x=1830104455; bh=YcKeuWsVVCTiSh01RWmJEw8HR9BiPcRNmvegDwgFM4s=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=lraiVr1SdAiRpyHh9P9vdIkfNa0idDvyKKX/3XxxlSDaGlk9RFaFYhPXmDfUHlYAss/8yZ7O5jeYe8e5YGbIoMkX3s/OvCLDU/inEmAhNl0THhXOFJ7NIbE7BljpHnKvXwtHjb0YOBtzssAo9EpfcmOhdKkpakW80Lh8kKd2muH2EGE+zWAwcGWZ+iw21GEfIzoqsv1OVPJrUtjV3XcLxL6UUihfACWir3C+2WhedMilFtYoKxNI0ccB1c3rWLasvoV5W1TYLKKCuTIwidGpuhdc6NinVxXrYEjQBzo93W0GSNBcMHT5QHaXLmtQMXfvZcE2iBIYdXeJfGXk66sGpw==
Received: from smtpclient.apple (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-10 (Postfix) with ESMTPSA id D77F43000603;
	Tue, 29 Dec 2026 18:20:52 +0000 (UTC)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64
From: sienna <yeriming123@icloud.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Wed, 30 Dec 2026 03:20:40 +0900
Subject: Re: [PATCH] git-apply: Do not free the wrong buffer when we convert the data for writeout
Message-Id: <DEF98F46-8709-4DEA-A8FE-758FBFBF744E@icloud.com>
Cc: git@vger.kernel.org, litvinov2004@gmail.com,
 torvalds@linux-foundation.org
To: junkio@cox.net
X-Mailer: iPhone Mail (24D5036l)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MyBTYWx0ZWRfX79rbDcQUIIsd
 NBQEdaM7MwDulKSWiylJqxRrZqDCBvA0z4QruSfc7NQb9sHDlKM9JJuugJUdPtX5CBj7/AX6DyF
 FJCNuowzgdgBdNlgJbWFyU4HNgXuLyBozeLkX2/SU28659XwtyHjZyahtTJm63a++bvVdVVP1ZT
 8Bd9Rr1c0VD32XQolSBGQYPNCKmT28FYOnOdFKgzMyWyABLZIDJzNlGzjwD6bMAQgV/ONvWIMGi
 6E0PuLO+kItF9WgLAd32CVIwK57hHqG1qnsdl+cmK0eMx0mFsaTRT1GKZJbFTonGwkDldea895E
 vyvojov0tFcF5nQqrjISSyjqoh2hcxZX3AoqBhYqSUWQwo7DQ9WGgmmHc07s3k=
X-Proofpoint-ORIG-GUID: IbOZTq-CTgoloTBBndOtB-1M6Q9Y-2vr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MyBTYWx0ZWRfX4Q2VyAzGikCS
 Z3JDdyoBGTvqJ4Nfbd8RS8CDS9Y36r4tl95nmj7WjjXOSDhyhj0YysAMzlVAGINfLUXODRoVThH
 fyVzJWQtYuRPWZwV7lCLszQmrHxATyI=
X-Proofpoint-GUID: IbOZTq-CTgoloTBBndOtB-1M6Q9Y-2vr
X-Authority-Info-Out: v=2.4 cv=Vou2kO2n c=1 sm=1 tr=0 ts=6b33fa06
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=k56o1SrE8abXUQeK:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=sKr8Tk6OTj0A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22 a=Y6umjrVMwAiphxtmZrK-:22
 a=cQwB9ir6j4lfff_tktoA:9 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAABLB1y8811xUYw1IeZPiYhfONH1G8edTIdvXaxLFpA9clwPuQz7GdzIuOZMRq2rr
 FbFct1qXSZtcnU7+6UcqAWdPsnEOh355UjEGh8lq1WURssBcOSTdnbUusYENzcuu/VG0wz
 MBjqdNQXJFiKGfYC+LF2CWj0BgH6BQTEHaoWcXm8Eqwt/pVeRXyLt7jaSIjvOcK0FeItu9
 ZpZ1KcuVMijWCVBfy2Wjz5z5V0R1FrWYfF1pqrMpQ/gpg/hn8hWEthdqRJWngphOIlfyGJ
 dT5u9NIeHa+Xs5gQQ/vw8pMQQweQvhi4PxTBBKniYHqxnaYKh/xsnZKGwc0czZtEPVH52J
 tnFnpd9mJISS/RDz4mSYrgovFMS8yPL0RGlDjcj3cBnh8kJbHPj0cwbtDFfZhIBpZCkISc
 lYy5zSqGrEmmz7AwLlgLpDGYIkJp7zHHMiJKse2k/TCpFQjAv5BZQ8lXtR7uCcdteflknJ
 B4vir+YZs+AC/nR1uK9FPEidyBhjCG3WsFtQQhgysZ+w2D83pP8r35v92THDemRQzNnnG1
 e4+G4/a3GGksvV1SY2xcK3dKfDBow5aJSCDYIIWf1Xrp5RQNPwfh4w5Vq932wQDexR3Yqx
 wdC2TSHYP8ZKVu/RKFglLbDN0YefAFCDnPClScHbHMx4d+6o5seLvLUY7P265rsxPiWih6
 6uORQdDyHcFHaj/tDa22LoS6MDAoE892PIyZaOhyxAkUFAlT9ACo+LOROiHLH67cJGrh0i
 oHdLT6XrZOu/RtdmDIusfI+JG7MT0x87t0zg+scGXlUWQV0VMoFfEswk7G61g0FbmicrUr
 /rY/maMlCPnJrfht4Qbm/y/VUW2IoqcFr0wLd6uM2102LdnqjGNeMRriGVzeZEgmlPNvH0
 f6fmHZVHXNEFry2onKjNafuoULhmQVKp3e9Ez2CqkM+lLC+KryZedV+PC/lKWuGayUXJqw
 OqG2u+IaBGHQNlcYV8lAa14RJPVIR3CiwACFofWd36+iS84rcGLti4qgea6+ZRADvpocJC
 Fr+Lt40V+E6NgtRbUBvrt2oy5jt7zIcYa35Mxul27OOQvq9ggrox2dTqUWxzbCrWYqMbuF
 xi6rTgoQ1diwvoSw7tU8LbEQTwZyRVMgNRFvIBNrWeoG+Qr5ZMCPM/cKieydI8wy7gXFd9
 Eunf/rXGl4IAp37v3N4/jscDuExz85X412VJgu5OvMADW+NvoGmMhV/o9Kir7JFES611Gl
 l46sYbyLFzdvWlLLUJ56FaxmwvUNOR/rDR/W7Xu+KQQ5kHIVUiVtrmFJvwoT0Oe6gtPB/w
 Wlsjs=

DQrrgpjsnZggaVBob25l7JeQ7IScIOuztOuDhA==
