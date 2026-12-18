Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606364;
	b=qX33Kn5QJwcp8734E/AP9twJtEcdhIGGUx/ZvCEotun1jokZu+Eg+Xy/mfY/GeJ1St2F
	 hY94Q3lJN3lfXwVox43PdCnh2gnFBRjVNSyNIXi6Aq788aGDYHOMLbh4UttSskFEZ1G+q
	 Tqvuzu8AAJyeaIroCh9y8v/hwVHUCPbbb6Kth393rfVth9fp5rDDU0L3iJJzw2LA28Ugg
	 JOs3kRQ1s9u020CzlgBF6kxyHHt5tUkMlwieUCzRs2udT1ZSLaJjOxwOkMDMYDMdbc/Cl
	 xY2PnMV036vOnwG610KlhlKdpqX1neRsaqYW1apemr/MtzSmQBHtyeCxLb1CutwGA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0PdhRrBQnWw3HHVhgWJDVy3Z4aOhEmE2boBAcfsqr1s=;
	b=uEoLZ0caNvKCc54TgihEIdeDzZb5AHOyXGTey9KghE6wGDDrBi+3PJfZmZ9FgTl4BOzs
	 BPwhT7drGfDcycIic5ZOn8lHdLuiJjlAq3ofy68oRaaTGsGdiqUM+55Zlm3qS3D3Fyob/
	 RGvWedqZ+5E9eCppghqAxxveM972fCsRjy0F8Kjm5bX3ZYBz6A7LfR5tnMzJ0hPUGBstf
	 5dleIf7tX9GOF59kqSY/6IDPYu8Q8xuxPzlmrs+zrUPAhF2XcziborGiGuJ0qFTAfm3g3
	 FYQytzB+3g17HL8y7OVHXTYJaxcM/CHrBCB4jZDqta73bDJLaN6sBX53JdUj+i63iaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jByKpj0j;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19A1606A32F
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 15:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19A1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jByKpj0j
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so3465560eec.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 07:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606363; x=1798211163; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0PdhRrBQnWw3HHVhgWJDVy3Z4aOhEmE2boBAcfsqr1s=;
        b=jByKpj0jroj7pQ17jXzedOVGILTErtp8lbe6u+BNdQFe6UY57BfHQSNVfJACR4hzHh
         mUs3EDImqASPoENNpbDPqqFGsmwgy0QM15QgS+J8+KxmggRnJI2izG8PZI96XkT8Mafn
         YxMjW+lvPRPQzSaDYKxo6xm+iNaBYbmL1JhKo0Xd91dEKwnzzN7Bo6xfTb3fkFAA7Qhc
         J5d16pmMruxnpf3V54AxEyRlqlrOqTNXlMwvtwrbVoakIVIc3yrTdU0PlhzmDoFC+U2R
         Q7c5eOib05dt2PuyVWzNfNQR4b4UWzc22K6gZTgM91s29Sj7EocG3XeR3fBtrzwAOFBK
         1EIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606363; x=1798211163;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0PdhRrBQnWw3HHVhgWJDVy3Z4aOhEmE2boBAcfsqr1s=;
        b=ZG1UppG9pUwzhA7OMGIGzuv5zNwwyy3gXPFa0T2nOvGFZAQUFiARLl/cLCqjZKrJV8
         +OXESMWDvO5DCL9sa1s5zCXjHC+xZ+Rc3sXo8OcUWND8oGTUc+g8r6Zem5/Qt4pnWJbo
         inI3oHtPDfQpl1uIhUxfQEszi9AKkBQ79WSONF2aCViI9tzsWZi25PKKVCEYI2zLCL5b
         q1jegCsPvgi+7uIRnIGhhX3lDqy9WpOrCuO+RKao6nz3f6WvES7AKjBDwh3ISJ6Z6Yzk
         HTWpaXYDIixeffVqPCozSWeNdwo/QIl622DGuS8JAzkBTOpohln3PfTipe4mbmBwX2NE
         UZng==
X-Gm-Message-State: AB4q+uFLSyULsDP0PjBhvnEybVg4btkKSz5mLFmZA3fgx/HIiwZD+qkJ
	2h5Krw0zVI8lfrUPOs4Kt2u8x44Bc8kAgyo2gB537l1UbpYnd8DNll3u
X-Gm-Gg: AZFdTZdH7eTQZyWPBwQbU4QmAnDb/1KvGBgFwR4hvIe5ns/J6iTkzO8JNnMi97GImsu
	notv3rV6l9dk6CtUrVkibh3a4esGb4PAua9FK0LEon8W5FmeOpU8YoSbAC/kpB4bqlSiw6cXwIe
	DBDdmvE2Qkv9BhRoY5yrhf3Q3KopRFSs6lUkD61oLoWYs+1If+AVf7LTBXA8LCAmlY28rEmNy/F
	L/MjY4IFzln+zcZIQfarK22NTqhNmrpE3r3+kE2ZLgkghbWmP6KZpOpVNHHijbi+AT/i9nr+nuk
	W3KFPEjxPdWAT2KJySlgBPY+RkPHpdksC1MQqlJEt5FrrJi4pRDl+a+yh2cvGU42jyGqkNo6ub5
	q0QATAdzJVfimXslQVf8Jxuz4E7TEnwSgstenU2PhEnoPrIFJdh83RM0SKNxUW9nxvX9zeZpMSp
	qIE8lVMl7QMgKFWxfFnPxfdT6jsBWLFYNXAV57nWm6O0YkPuDlpTYLav9zaHA6JLfyznWvAbNWU
	KjQMYNNeFwPA8X66tSVRG0ZYteHDRP5uedgNtYj5MTuO3VyW36tQ0oF5TbSOS7OP3ikp/NJj5DI
	uuHQnHaRXqdpvVBrtOPnl0lBkt4a0JR2iysMIV79KcjHBhA0YuzxpLEuTIyo
X-Received: by 2002:a05:7300:508:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38a71e7d2c7mr8061039eec.0.1797606362762;
        Fri, 18 Dec 2026 07:06:02 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.242])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm30803768eec.26.2026.12.18.07.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:06:02 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: [PATCH 0/2] A couple of follow ups related to EXPENSIVE test
 serialization
Date: Fri, 18 Dec 2026 20:35:48 +0530
Message-Id: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMxLJWsC/yXMTQ6CMBAG0KuQWTuJUw3+XMWwgPKpI6Y0nUJIC
 He36vJt3kqGpDC6VislzGo6hgLZVeSfbXiAtS8mt3e1ODnyYIwlIpjO4PfoBzbkKXKGZRZ/6KU
 9n7pLLVSKmHDX5dffmr9t6l7w+XvStn0AuksLz4AAAAA=
X-Change-ID: 20261214-ks-expensive-lock-setup-test-1c3d1a87b961
To: Git mailing list <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.16.0

This is a small 2 patch series that aims to address the last set of 
suggestions by Junio on the EXPENSIVE test serializaiton patch[1].

This is sent as a series on top of the master @ 2b8f67cf02 (Git
2.98-rc2, 2026-12-13)

[1]: https://lore.kernel.org/git/xmqqo6ayare9.fsf@gitster.g/

CI is green:

GitLab: https://gitlab.com/gitlab-org/git/-/pipelines/3218243760
GitHub: https://github.com/sivaraam/git/actions/runs/50301811093/job/155157672322
---
Kaartic Sivaraam (2):
      t0000: move EXPENSIVE lock setup into its own test
      test-lib: use test_declared_prereq to spot EXPENSIVE tests

 t/t0000-basic.sh | 15 +++++++++------
 t/test-lib.sh    |  7 +++----
 2 files changed, 12 insertions(+), 10 deletions(-)


---
base-commit: 2b8f67cf026274450a444a363100d33b45040298
change-id: 20261214-ks-expensive-lock-setup-test-1c3d1a87b961

