Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908402;
	b=SHmzd4FZhtNluoXmZiAaLJSlSQSvmqiz0FNPyPMoCV0bPf0zEwcCPwr5v1FHb848TLSJ
	 gV6Fio0mcdb1fNvgDdERN9rkz0q2x3sbe7/LbVo1pgc7Zw4rNnWuipCPDTB1ohBBtRjOc
	 UOmF6hdGJfzGCjCSA28KBdZIo7REdYxfZ89cTmgjfQWr55NpB5RtUvAx3j9fan4unnTqf
	 G3anxzd7dWCUbNUVVvvzssfVd7akDP4zGHaRlZIzQ4msUYwDDDGdEY0qJcccLV+HtTe46
	 /fOIpu54xlpVr6fqQE3bLJ/g9FXZeDAbkWujO542hamvPWmqc7Pz4GN+K10euinYTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h0Glr6cGE+Fi79uMAdqIr9Nz6yTH6snBbBsLWgTM1+o=;
	b=j98AAuXRhqmFmPLtt3Jmygyv+ZCVHRTTd4p+0/RfnzDMIn56COhHxnKfcBylyxVeLt9z
	 ruNXDmXPDRwWp6uIyEz6yL8LMwoI1ON6ZEFm1oGMmaYezAbAVcmVKYAXGYUUiuGDwNE6E
	 uGibG6ap7K3tCr8wGcJSz7F9apLubptio4lo1EhwNS5/Osn7zJ/n+JyJTN6ojlXZqSaA7
	 MDRPeyDUuC+OKFgNIQpvcTXVKCE1qTmzJyC4Wda3hV6ByZAb6+20iWhdDS2wvPJEc6Jpo
	 FQgt9lEHyEHtOzMwPzqRNo/eagCN7q4FaAAEfz9O/lPvK5vq7sRgD3i5VocmpPfmGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWpmCqhJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED4F606A6A5
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED4F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWpmCqhJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so3352566eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908401; x=1797513201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0Glr6cGE+Fi79uMAdqIr9Nz6yTH6snBbBsLWgTM1+o=;
        b=bWpmCqhJQG7PsiSjpUT1iFWePJ76XEpoSd/Vvp0vU0txEbGOW7/6FbFW2DX410KkTT
         KrkqnS4BejA4fiCabbHPwVJqcP09lykgppzX5z65vNivAvzjVyhcLH7IMWq8LnWihPbG
         fJdN9cfLRiQa8NPtyO54FtpjCsysKD0QOrQ546QwpibX8flKMqF3ANWvccHni20m3S/F
         VsaVEo7yk2Ud1iSe3ZRZE1jIF1owMbTdllShKVUtW6Zx/XcH24NSyL9Old9rCOK0u65v
         vkS3fk+ZrJQJe9IG2gvRlXYfWB9pHAZG/bSZJnO8S1F7vZXqpaRsj8nx0/OvkvYEG0jM
         XcfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908401; x=1797513201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0Glr6cGE+Fi79uMAdqIr9Nz6yTH6snBbBsLWgTM1+o=;
        b=EGXw1cOUZne9znCXBPhFXvi/jqWXGtdnlPE3+1NDz1RZZ85r3UOpIhTpchVHQw+DTV
         qK+uEW6kKnbwSiDNpDN86oFQSIWzkuc4pRNrlZTHEKwpFmBctYXY65SuGvYEa8T13pGa
         kP92ieQO6OLK5JmFqhhgKJHyBSgG8oJ3p+w+eihAz/oLKObwt1ongxn5wqCUYTlwNfXz
         YQuZxbfBb6K/2ZRWCfucZS2E6/bY+q8dabjFGN0qN4Spfv/csQjvvGrrVZP6+If+pY11
         268+pSFd0HDUNKBA2j7yvYN0XXf7ZyJRtIq1/bf5cX2uNKDsKEHJHC6YUR4+Zp22/XtY
         m4mQ==
X-Forwarded-Encrypted: i=1; AL+hErHcVQrU0eSpN+yfr8SEdNub5DgAMD0HarGwbK/qyBDZTwEIWDi5hGxz6pHbPlhFR5SrObY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AHdkGZhFwS0804ofnMLZdXonaUiH4CV21rJ5SGsWw2fc0+siE
	3UKv+iGGytd0c1AG4Ah3QqzcVLEvNskPXj8u960oAb5hYwYjTeT+Gk2f
X-Gm-Gg: AZFdTZc5yw/lJ/fiG2PSydG9neLQ5CFJQqJEVAOzVaARluqWq5k4WllvWsdBznyAsf7
	UrMNSnutLwL2xwm7iPMDSu4pr4okdyrY8cuEitLbeGYsdST+Fam+XSuJqax3vYBaJQuhhyjDd42
	aYH7a/L8pPOHsf2ueMQBHbom7+l8SSolS+kIwlVlp4K0gzF0w5jNKfHAiXXiWkIrXqFGhy8Picj
	HFTvLPu/5a4NBhDk0khLnI/5k05UpzpSfve7GHC43BdJh2VyZmnhKahDEYADO8eq/cHhNtLR5nc
	byJzuZCqFbY7Av+uMlWd6hUlCtwW5LnptOpIpjSbQX3/eZe6PUciOkazHg4Ncs4t2ETW2ErrAUU
	Zx/oWYOMLMJklopaTlINtYGZGy4txQ8w1o0IyILadidKSDzQAkQbXrPixEz76+ZQK6MG1U7eRI6
	RQHUqcabXzd7R56W5KNkw8/Ya6vIQxRfbSaTsS4OONBuGci9EgYfkmw+7vkFVmLHzKtUlp6EAJy
	2qvtWL1T1t0hHYHM2Xq++Ja3ISwY624tSezZW07Y3I3eRPW035kjeuy/0dTNII/pOWRql07YqF9
	VsX7qHURtK7wRqVOhjOjEKlJ5gY5Yl0FpMQIhguWdGR/MbpOpD79s/ElDNcu3+o82XEdTlMxHd1
	PHfJ1n0k3XUwUJ9ls1vOpneFMxcggCM7nO4WBSss0DVH8zzXKAsX05kp3dYI6ViRc657VrFznCK
	ARuS2jEcAGonO1
X-Received: by 2002:a05:7300:8817:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389bc39c578mr5662572eec.35.1796908400991;
        Thu, 10 Dec 2026 05:13:20 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:20 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 2/8] ci: isolate l10n concurrency by pull request
Date: Thu, 10 Dec 2026 21:13:04 +0800
Message-ID: <13c3cce4f6d47660c0b0e6ded22989eed8a86297.1796908142.git.worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
In-Reply-To: <cover.1796908142.git.worldhello.net@gmail.com>
References: <cover.1796908142.git.worldhello.net@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

For pull_request_target, github.ref identifies the target branch.
Pull requests targeting the same branch therefore share a concurrency
group and can cancel each other's checks before they post a report.
A push to that branch can also cancel a pull request run.

Key the group by event and use the pull request number when available.
New runs can still cancel older runs for the same pull request, and
push runs continue to cancel older push runs on the same ref.

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index afba1b66b3..0a346abc32 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -2,10 +2,9 @@ name: git-l10n
 
 on: [push, pull_request_target]
 
-# Avoid unnecessary builds. Unlike the main CI jobs, these are not
-# ci-configurable (but could be).
+# Cancel superseded runs for the same PR or push ref.
 concurrency:
-  group: ${{ github.workflow }}-${{ github.ref }}
+  group: ${{ github.workflow }}-${{ github.event_name }}-${{ github.event.pull_request.number || github.ref }}
   cancel-in-progress: true
 
 jobs:
-- 
2.98.0.rc1.341.g74b56ebf34

