Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.215.112.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579708;
	b=ez3Cmhr2aS4U6ryiFoDegrhDy1wN+zPcXLhFVcGTwjkibgOB+QbSSddDPwmo0d+Cy0A6
	 zMj2CYXaHAj6omi4BS31N9uC1XRFYc//tQmAs2+krrBCQoNrgLNVMeznrxW81M9bXqNAw
	 nhBgSfYAPr+5S1wIwbiSk34K/onzvlN1lkJSxW7Gml5JTAX9RVnu/DvW9rAwBXzqDFWkI
	 0fb4Q5qtd8qiAOdTSvuAHP9Qh5DXqnOZIB2IU9EMlBmYMF6D1ws9u2Agony3hYzobZSVZ
	 GCWDye2rj6IOMoKIljY6NfbARcuuCpLAZbfzbyQMTkQ7/FR43tam5U2tv4gVVaQTjlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579708;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=EJ8pPOXI0OjpHRgnfZmMJ7dF8eNfT0YPXj2mJyWdVlE=;
	b=iRAd4P+w1cDsze/4UvDiyl7qjF57aw4iUNiaCt/ZWuZb/EthxypSBuDV3AkSEdAmW/XU
	 k7aKPOa0LFiN0kG42gvwYwkGXCg+k4osKEoc5cKnxqcCHROIqk7fIZMdgJl/4TcuyKcU3
	 eyZJ6rtf48TGt8Majcwf5e4/1ZyIquoFHdGtYXAozHRL4RqlmywhAJAXNYvzD346gkEs1
	 yYjg7b6GyOusZCu7ITxTE8CwBJ0ronP/Y9o/DUaipLvtVSS3izm4xyr7aA71nWpTFv6b3
	 LJM4qGG62m0TS0gD4eC8gmR+CvV/PxAy/NOgHdma6GWTf2nT51CcgPWJHKaOQLAxE7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=londonextraagencynewzealand.com;
	spf=pass smtp.mailfrom=londonextraagencynewzealand.com;
	dkim=pass header.d=londonextraagencynewzealand.com header.i=@londonextraagencynewzealand.com header.a=rsa-sha256 header.s=65bxfwes header.b=MVYDthp9;
	arc=none smtp.remote-ip=104.215.112.157
Received: from smtp.londonextraagencyperformers.com (smtp.londonextraagencyperformers.com [104.215.112.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D034606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 17:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D034606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=londonextraagencynewzealand.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=londonextraagencynewzealand.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=londonextraagencynewzealand.com header.i=@londonextraagencynewzealand.com header.a=rsa-sha256 header.s=65bxfwes header.b=MVYDthp9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=londonextraagencynewzealand.com; s=65bxfwes; t=1796579699;
	bh=EJ8pPOXI0OjpHRgnfZmMJ7dF8eNfT0YPXj2mJyWdVlE=;
	h=From:To:Subject:Date:From;
	b=MVYDthp91prBTR7tUWi2Pxr/CZ8+cM53k936hfUe5buPZTt55WAolP8MLWrhc7U6J
	 ewQLScSH7iaJYwnTxFMI7jhXcdJJPC5laDnvhuX0MZo9Cttt+cJ58GAcDWZnspTRpC
	 mqrFdVv4ymRqoRRZG1xHwtuSAjJNIW6R/sTkndAE=
Received: from Macbook.local (ec2-54-210-238-7.compute-1.amazonaws.com [54.210.238.7])
	by smtp.londonextraagencyperformers.com (Postfix) with ESMTPSA id C2DDCD1092
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 17:54:59 +0000 (UTC)
From: London Extra Agency Performers
 <performers@londonextraagencynewzealand.com>
To: git@vger.kernel.org
Subject: LEA Castings and Performers
Message-ID:
 <7c14c770-f611-ffd6-f8e2-5d7fdbe46fe5@londonextraagencynewzealand.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:54:59 +0000
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Greetings,

After 10 incredible years in the entertainment industry, =
LondonExtraAgency (LEA) is making its comeback in Canada, USA (excluding =
California), NZ, Australia and the UK... bigger and better than ever!

Originally established in 2006, LondonExtraAgency provided thousands of =
days of extras work over a decade, as well as providing an actor for a =
recall for a Harry Potter role and securing a booking with Disney.

LEA is returning with a platform created to bring together background =
extras, supporting artists and casting professionals worldwide!

Performers who complete registration on launch day receive 2 months of =
membership at no charge. Casting professionals can always access the =
platform at no charge. No commission or agency fees are taken from jobs.

Pre-registration is accessible on the LondonExtraAgency-Worldwide website. =
You can also contact us for more information .

Everything you want from an=
 agency. Without the agency.

Best wishes from
The LondonExtraAgency team

Note: Registration is not yet available in Ireland or California for =
performers or casting professionals. Full membership and casting features =
will become available when the platform launches, with applicable =
requirements remaining in effect.
