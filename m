Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093163;
	b=VoPkjYFNqHbuH6LZ0CJM0/P2K9sjO/EbCMpW/po9ryOXnnNHhiBRujFdOrsL17yq5NzK
	 aPnyjhHVh0ypw/o4/ZUw3y+4F+Wai7cQNpzzyouppRjrZfveCRyrh8At4eSOmnR7psE14
	 GGiVIF4qlRh8Kawx1ZCmalM2L+XbOeE1HHcX46I5EtR00l/SLCDdm3I0KQd4TsCukp7xT
	 t+FX6Cksofk4j9HPgqSs+EnCKlZtDUGIDJrtYe6FcggcBVtwkeqEQYUMbl5Ns27t5njQO
	 DY4feSuWGdwzA/eCATOLSGOfNAHgs1JCxljpykHV0eD8zXpyJ1f4ftpWDja3IPBa/Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093163;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=mrZiJJ3J92mTgN8ygSg6H8VMAi7DZKmcysMprgx45mU=;
	b=3eo6m3xtMK29WPEGmwja1kkiQnig8NK0rhSaT2+qozi5g3zowFVuhzN8oBQHaDjGV4mt
	 Nfv1jADFkVch4eYp1sLiQgJ7a8nBRxRnHeuCdkOfl5CJf8pe2tdDEfhjFmMSy4XHxTJ/3
	 xPeNIxgPPNfFxGssjVn3Yy2U8sujGlAwnS8aNlKQcv7eMReNDEi64a72ZG1woI1S6z+TI
	 JpqTXVXi9f1PKvDHvl25J3pYNUF+qvc1NKh/3dIwtRzanRNWSElJ4S9WFbv9CmoAjAKP3
	 FPlL3QqTsOurAJNvmpmRZ1Y4U3Xp+han8CcvKWiZvXzNayKlLZ6MrK42wqGxzIo+beA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=B00S6taZ;
	arc=none smtp.remote-ip=91.218.175.122
Received: from out-122.mta0.migadu.com (out-122.mta0.migadu.com [91.218.175.122])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409DB606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 06:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=B00S6taZ
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1qZ4sqRW3mJxj59rcFhs5UUGuWZBDCIaYEgGADAmFwo=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798093159; v=1; x=1798697959;
 b=B00S6taZ4Fx+yQJ1BvUAYV2Am8cv5XeHIGlQD6SYtLSHPXXg2jMRh7blJM0KbNtNB/w/ALex
 sgwkEgj9yLfONk1PnAgwZrSQZ1RxzxvCFBFi5rDsKYPt+wTimgXpH1Lu1Ff9qaSzCL3RcUIddgf
 8jVB1/BHTqDx2leuUIZ9rfDw=
X-Envelope-To: git@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 86a7f90a9087838a;
	Thu, 24 Dec 2026 06:19:19 +0000
X-Mizu-Trace-ID: 86a7f90a9087838a
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: dua junaid <duajuned2000@gmail.com>, git@vger.kernel.org,
 git-security@googlegroups.com
Subject: Re: Vulnerability Report : CLICKJACKING
In-Reply-To: <CAN-2=S-CjVRCDeWhvSpXOVuSHfTLaiHin5G_u3Gg20X8DXo6_w@mail.gmail.com>
References: <CAN-2=S_KmfvgJ+RN6rGpxvoAGtJ43F+F0yKwuCXbrphCgr1fnQ@mail.gmail.com>
 <CAN-2=S8VZjwWZ8cR_TawZUB_9mwOm+wZOQKOmZiPQ-hJ+w9Q4A@mail.gmail.com>
 <CAN-2=S-CjVRCDeWhvSpXOVuSHfTLaiHin5G_u3Gg20X8DXo6_w@mail.gmail.com>
Date: Thu, 24 Dec 2026 07:19:15 +0100
Message-ID: <871p7742vw.fsf@dev.null.iotcl.com.invalid>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

dua junaid <duajuned2000@gmail.com> writes:

> Hi Team,
>
> I hope you're doing well.

Hi, well, I'm okay.

> As we are approaching the end of 2026, I wanted to follow up regarding my
> previously submitted vulnerability report and the pending bounty decision.

I'm sorry we didn't respond sooner, but we have been swamped in reports.
So while we appreciate people reporting issues, we just have been
understaffed to process them.

> I have invested my time and expertise in identifying and responsibly
> disclosing this security issue to help strengthen your platform's security.
> I believe that such contributions deserve proper acknowledgment and fair
> compensation.

I understand the efforts you've made and I agree reporters are entitled
to acknowledgment. But I'm afraid we cannot offer any compensation. We
currently don't have any sponsors funding this.

That said, you're report is about the Git website. While you didn't do
anything wrong, it might be easier for us if you would report this issue
through GitHub advisories:
https://github.com/git/git-scm.com/security/advisories/new This allows
us to keep focus on this mailing list about Git itself, it puts the
report closer to where the project lives, and there are people on that
project that don't have access to this mailing list.

> With the year coming to an end, I would appreciate it if your team could
> finalize the assessment and consider issuing the bounty reward, along with
> any additional year-end recognition or holiday bonus you may offer to
> security researchers.
>
> It would be great to resolve this matter before the holidays and close 2026
> on a positive note.
>
> Could you please share a clear update on the bounty decision and the
> expected reward amount?

As said, we don't have any bug bounty program in place at the moment.

> Thank you, and wishing your team a wonderful holiday season and a
> successful 2027.

Happy holidays and thanks for helping making the web more secure.

-- 
Laters,
Toon
