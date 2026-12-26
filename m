Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292855;
	b=1fhGQvvpTPG4Xu8l+e1TXTLayZ71HWDFanVGFk+Th+9+kdQs9swaw5k6Yle4zu71+QnH
	 sGK35rXsnb0YAiKspD20tJQiy+9HGjQHqatP3InRKqYQgcggTpohkvlpdZuEntHk2BRji
	 jLwlaV+GjsUbWjWrfTcn7Bi8gHMPMIrxTf3z82r8iAfWiTk9+nATZuF/DsQQbICD1PK+t
	 hCGkYxBZZOqQzbi+ZXoYASpO2HeS3IqdvpN7T8bUZVF2Qw2cHtE6dEJHsx+x8jhBEyJcs
	 HbpXdGe39FO7n8bk1zMQxNufW4XWaYo6jTSp50AXiECFJe6KgVIBIxrd1A3HZnP9kuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292855;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=oQVrm4JM1X0wDCMXvmOHv4D9tQl39pOLC72bTquZ9bE=;
	b=wKJAh2r4TXOqXY0GS3Nyy2oJx8ieHp4396fxmPjDFxD2U2f17IPWzudnpZhdkllZA/MP
	 5oRg90vn5D8h30tARdQmX3oWdkMct8+biSXal0qCXIUHOLxgYt2IBWBio+B5+VgBCsxvC
	 zPs6Gw8Aj1KVtOPOlnquMoYd9hX7tIKjbWqzOteLKGrYp++5cpNLlnGaB0ivp8EL8GsXH
	 HK48cr4hDx9ib9WH1I8pdH62tViycROUD9qJOm4Z5TcCsl792up8TyLoQbBY0iZTAzvbA
	 GXEP3t0E2oPOE9KwxZeFyX9Qqh60nJZ6vh5F6kaeB1vsbm7KTAHQi3O5LCbyaZB4SqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=Jv4PJWBW;
	arc=none smtp.remote-ip=57.103.89.84
Received: from outbound.ci.icloud.com (ci-2004i-snip4-1.eps.apple.com [57.103.89.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4493606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 13:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4493606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=Jv4PJWBW
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-2 (Postfix) with ESMTPS id 51AB418000C6;
	Sat, 26 Dec 2026 13:47:33 +0000 (UTC)
X-ICL-RepId: 01a2b29b-5220-7432-a3ab-9aa6c5fa32c7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798292853; x=1829828853; bh=oQVrm4JM1X0wDCMXvmOHv4D9tQl39pOLC72bTquZ9bE=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=Jv4PJWBWvJ4dWUShrTbUj5rzH7HJBrspz+80+DYaBA/GfsR/iDxFZRUP/y8MtYi6EFNI9SR1v2ZkQ+V7sPYrSEHQl5E2VMqviw10iQG7qtF8yje0sphiMnUn02CmAJGjICEunBjy0zRQYNYLMh4Xy402uardW+BXaetkT15/4ZJMkWq/PL3T6WmkJLCOj37w7qSUT0JrvxztP+ElKhPynnTew7ERv6sIe3HfD6DvmTd1o0JisfGYA+/0eMMNjj/n/sW7D0AKWNg/6To3ClsDRLm5wotc0G9cDUOStgOHHakK11wjuafEWz9xgFLXo4kkQs7dXCPGbSBGFbVHLKbtAQ==
Received: from smtpclient.apple (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-2 (Postfix) with ESMTPSA id BB95918000B8;
	Sat, 26 Dec 2026 13:47:32 +0000 (UTC)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: Rocky Leonard <rockyleonard02@icloud.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Sat, 26 Dec 2026 08:47:21 -0500
Subject: Re: [PATCH v3 1/2] ls-files: use the advice API for --error-unmatch
Message-Id: <4DD27932-31B4-4692-9B3E-8DD252F6CA4A@icloud.com>
Cc: git@vger.kernel.org, gitster@pobox.com
To: christian.sagstetter@gmail.com
X-Mailer: iPhone Mail (23G71)
X-Proofpoint-GUID: gHyWbR-lApn6lIXdTjqtqQoaYK3QBFxm
X-Authority-Info-Out: v=2.4 cv=M9fYuCws c=1 sm=1 tr=0 ts=6b2fc575
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=Pd-CszRC0rEA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=D0kUTowvKtqSzddxsic5:22 a=YPKi6sGXXs_AdLeIGfsA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: gHyWbR-lApn6lIXdTjqtqQoaYK3QBFxm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX0/oXAiBaIfgv
 crEYrb1EpPCpp613CLmV4ryi6Z5V3Tv/yAB5pWFXFCSfC1wdQwK25DW4wHV/JyYxDDNFZJyJlCC
 hT5AOSUTJ7sfC6bTRDlqy1vYExfEzJk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX+tTFhYNT68pk
 FS0szdz+rFlNzU4+mUe8yLGeAkDlZsWJAR1DmBKt/gHss0wdBJMoZlU3gVqfYhFwyW2D3pCWjn3
 zsVD5yOiVViZ/xGj6B99SdTlwTxEUj0HHe6J66273+hN2bpsLDjua5e5GOGtU+YZU70kpAp88a/
 1lhIZE+awwFdg0dK3C7dpPwITD/hW7Z5MvWa+yuRlYv4Fl+hCzA2X3iTbIaEvKqAtcPB7wJoSSt
 vyx0LoTIR46pNRVNpWAyQkyRPs3A7eEDzvHzxF3A8vB8g2fUiCfiKQIcM63SmlFbyY3MJCu9xk0
 ik+YZS2juIpKsAvMNYWKkQPyLyQXC5CCWJcD8d9gHboUAG5aiu69ZxSixXcxVQ=
X-JNJ: AAAAAAABbwcL3AkhGiat6c+HnpZgqRZxe4EQgvo/Q8b/8Uzzx2z2i2zUqK+JxRLscUajuK
 vjPQsKy9GnlHmpxAISSCDwNiwb/QJtPiHSloSpabi9iv9F4r0gknC0ejUFNJuqvbVeBVx4
 301+nt2Us2ytHZExlM6pcQOzEBKaByOPOt3Ld71WOoJwoPO3acB3fWXuSdhoXZfOXnZg1+
 i865w1QGtGlfnjRSmR/ZSnwOA3Sf0C20tfgQt+CtEHR0wd709VNEXzwQaaI7yEVyVlU6+w
 8jgMusSV3U1vIwHpKR3TWtsGf2TIVSj3Wf+yCJHMYMbDwsyRB/dLRtnLXxJqlAKLKa4nCP
 48t6xB/DpdzMLc/+yTLfh3nWF0vyaQreeYQ8TGowQFH+VQnuzREUO1F/VOi3yoZUgZG90R
 v5Cn1RZhC1im2EZmPLGqmMhTWNa5RDxx4FDlQnPnwVnIU/A36zQIPXaaZCtJXISd2tmQyr
 5UanUOSfTsf8r7brjqQMZrq3MkhLjmkjmUOB48ytqFuF1lGx2RjGmNhwZ9Yx8azo3oUVGM
 sdFCyegr7foP+cbj1HmjKNVE0ax0xExuVvej9J1CPCTobi/x7362O7mFpJu0aXlVpQquHJ
 bxsE+uRwvrxQC0jFFd4UYuJWRBXoYOtRJ4W1yIp+ruNSCG6O0+y4O97TnMTGMyNBGwVZvz
 YZ123orhPRvxtWF/n4vNN806izsepjPOBjRdWQ/LMGnaKRNODgrbSVsxxpvUAMFcn2p2QG
 edOu1tFLfGW8nV/7gHcpixK/JG7tpEZNbXa2Ujs8SYTdy35IiFkxcbz/cGiP0Bk2lf+73c
 57/r6CL7vvoYrjGItB3NU0QwuOyMhyrK/42QxdWIcAl71asSgznIKBtk5VlS15zcN9HtzK
 lpRbKiPq/qWuTlj2PmqmIUkAWpFbKZgynqwxjPdRNKRLu8+HEAMJ8OmE2xqYmuPfQ7hL+W
 WhLwi/9iC5rFI+Ftf3gUA9ZPsq/KwAyqWaX3jw12rztZzacgWG4fT4kqk4aptXSbGDgjNX
 oRVXkDSuGmwL5RIOXvBKS3mOEa5yl8ozZEXPNsSKjsyUr8MetVbrBjF7vX/Vw67TJZziL3
 Dhum5KkGlj14e4+HQqhq8PtWmUiYOgAQVAGJfpEYkbX+Gu0eDwTDSWWN+doiWM02NE2laA
 HEziW23ttqc3i6aftuil4C5w82Ej7iZN7d1llVcg==


Sent from my iPhone
