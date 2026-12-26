Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262715;
	b=fEnILq2heVR2a4VRTHvclC2bJvV7yzl6TWtZoKDdkwdHQ8cdSYWgbzNJJbvn7tLDyDuW
	 wX8u6sSrDj4R4gsSgAwC4lwL8+f5MrhOeOq41GbckjjR7UyYqrzqzpNU1Bu52d03zk8qr
	 2RYWPLO9G2mWbt1pz0TJAoh6mUSIoWeXjpqNsiSRdtT6QhjWgbEshedZ+LBlFltGhxyax
	 FDV6Q8Ylo7v41pgZoXxXpCAp3CBOWum4DDoWCTAC9s7AkSKjG2IiRWyPzyqiWEILw+076
	 UJn1jXnGFA15qBnNjTP/rNS+fUpnbH+ml/6xGHxW8b9r1b6zugsCAnA6md4ltfQPCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=BM/8l+dVRddSlbz88MYw7uT0KU9K5uTmeVjS/JVvpSc=;
	b=C6lDfVNdKi1K0klSZZb0vtMHhL/yJvsybeRUjrpgt5ZccAWoCIEeOSCB+CnmYvjMAav9
	 XBmMTBbuQQRb8YWpdWLd2lP4efyhqkh0nL9Dtv+UtpaocWD0NWSbmC0+UxsT3ZRgg8GAW
	 DwRlaDyoHesbPMuXkeOUZzkLYvDQ9EJFaREOyZgW9koiO2+SBTGtSFqhosOfiAWYCmDmj
	 mvlbP4Z/87oUAN3tyS+OnVrlGiLT4jcFVw2MNuN/0hjlDbKuAKb0zRoggfpIajp/H7y8W
	 7AM4rRpJlYl0AoQTWbVEl5IxleEpt+PXIPs4NJvZYx0IDyaDVw7e5HrOtyPxif5EDjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RF01/9hp";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C06606A320
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 05:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C06606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RF01/9hp
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso7079688eec.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262714; x=1798867514; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BM/8l+dVRddSlbz88MYw7uT0KU9K5uTmeVjS/JVvpSc=;
        b=RF01/9hp/ShwPD68yID/ubRgIi4OAxiidlRsAChdXabU7jt6WiaBbc4qLZY/UEU92m
         4DxNFq6/w2Aeig86wPjT/Q3oCH1czWfTkbqJnAlaOnLhRYVgznvOuwgCntFfDI9QCklG
         2ppcSo9vo0JSeN5q8y6RdaWzO4bxxa89l6Zm+LLAFENSL/SWjAxrnwaYTFSRGcLZ6YU1
         yEPKnX0ZVRgs0BDHLN4VZBgs6KoH37sjfYDuHqIuzsj2uTLs4MlC13TjivQebmC3UbSz
         TGjFebLIbyo4jqOsisQ+BG/Q6V2OUecuN4+3MpRysBZMXdIyh5BfSVZ3GrwRWONNmkJd
         Ocuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262714; x=1798867514;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BM/8l+dVRddSlbz88MYw7uT0KU9K5uTmeVjS/JVvpSc=;
        b=NA/USMivWZle2DvaSOrI+G0VUSKCdREhIcpAGyIBrhRnaS4kQGtN23J20u2CaqoQMj
         YE6AIR7f3v/NrRkuoPzd8qDatf1fYb4FF3QmcYm2xXXlupDnqzIJlI1JJpwd6I9g5vWw
         bOp3mesFDWvJr6LW/KzfZvC9IrGgR3Jf28KPEcdr/4/5/isVGu7Lz7QX+sMqmY0333H2
         p3JGVSWhQsyCz3ATpQbmqhWcdtI8LnUKeAVUxnrD0eMXP0BoEQP8fevNSN+3w41VfJGx
         S6wTgUH1KAFUNL6Uj6FdcdCeSfoPIZNv180zTsHkGkfBbgYkc6ZWgsYbY7CqfxC9YxIJ
         UAug==
X-Gm-Message-State: AB4q+uHn+JNr//6G4dE2/lR6IczUyN9nWoC3W+PN+pHISyb8SD9Rg+XW
	XVKvSvv5cZ7O/V6JHkubjrOFR8nNoHWmLwplY0hLtEcpqnrsrufhTvUdAfKceQ==
X-Gm-Gg: AZFdTZe2zQNNhky8POeXh9BBnvJlMm9g+AMSk6uj59ZeiYS6qBb4f9XWTBK/Zx4L7rV
	HZPVx/T2RnFLQ2nbTKAXQ1zORUuL9rOm7rpUd3Wj+Z9QQLzgT0Th301HmwwhEsYipf2s5TMrku8
	AMRHy94QAodBRubkmTZosTaeo1lQCA3iiXDci8Ot1ty08JsIHDZWc5mxsiXPcqWyRDP1JZAgPdK
	5R4Matxx5yzPJtLWTTOpyKgOW2Hqb3aw8J+5bFG7CPW3I2V9DIJz4ruYpl3SFTL27lyXlgrUXeo
	ZKYa9KYqhfnfYX2YIduwRvvDHGTIi6662S36iT/6pEhzh4QGB3fCJ3MrxvlaDe8Dcgx06vNUTWR
	TM4y7x4lIcvGJImAlJPagFdPOTXNuand9+q1N6x6amAk5mrPnkEzurhNm0Q6FB6f5BLYYl4Jbnq
	2OEcG6b/CC1KnCppWKBvg5eaRzqFXUUWl4WmLu31aXZKsIfLyduUTJRnxxY5IRjFntDmgJkoF2l
	MZBjg6nX+Sn84ZnVqUPNUSgzIdsZgt9/fC02RFAnK5Brl7dUwRgoq/+Mzx20jvR97u7hKAWtlnz
	wUzTXymlBPqYddJR2m4HK9LdHFQtAWLUz3UaXUNMNCPXhEQzj0s=
X-Received: by 2002:a05:7300:7b8d:b0:38a:36f2:2331 with SMTP id 5a478bee46e88-38b18344ffcmr18193143eec.6.1798262713988;
        Fri, 25 Dec 2026 21:25:13 -0800 (PST)
Received: from [127.0.0.1] ([52.148.3.230])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm53433310c88.4.2026.12.25.21.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:25:13 -0800 (PST)
Message-Id: <pull.2396.v2.git.1798262712.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 05:25:09 +0000
Subject: [PATCH v2 0/3] Use Q_() for three messages that show a count
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Sumit Kumar <sumitkanpur2005@gmail.com>

Three messages that show a count are marked for translation with a plain
_(), so translators can give only one form for every count. Languages with
more than two plural forms (Polish, for example) cannot get the agreement
right.

Switch them to Q_():

 * sequencer: "This is a combination of %d commits."
 * cat-file: "remote-object-info supports at most %d objects"
 * fsmonitor--daemon: "daemon did not stop within %d seconds"

English output does not change. Tests that look at these messages (t3404,
t3418, t1006, t7527) pass.

Changes since v1:

 * Dropped the add-patch patch, since it overlaps with an earlier submission
   by Abhishek Agarwal.

Sumit Kumar (3):
  sequencer: use Q_() for the squash combination header
  cat-file: use Q_() for the remote-object-info limit message
  fsmonitor--daemon: use Q_() for the stop timeout message

 builtin/cat-file.c          | 5 +++--
 builtin/fsmonitor--daemon.c | 4 +++-
 sequencer.c                 | 5 +++--
 3 files changed, 9 insertions(+), 5 deletions(-)


base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2396%2FSumit-Testings%2Fadd-patch-split-plural-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2396/Sumit-Testings/add-patch-split-plural-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2396

Range-diff vs v1:

 1:  6b2ff2f29f < -:  ---------- add-patch: use Q_() for the split hunk count
 2:  d31c3a0503 = 1:  d205ef6113 sequencer: use Q_() for the squash combination header
 3:  7b7d374c29 = 2:  6642734f20 cat-file: use Q_() for the remote-object-info limit message
 4:  1abb05bfda = 3:  e0f7542d34 fsmonitor--daemon: use Q_() for the stop timeout message

-- 
gitgitgadget
