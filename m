Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908404;
	b=klevVpOHvXQOoEhdqlgi7JW8HS1N2bZm6Cv1WK7DMwrO6UmSsTA1x6oSJC9PfhNeLH4l
	 R2v/VI2JoanBlik8KUTXYE9P7uzHC/QyJBjGGLUyRZuO4rBZaoHFDMjNKDsQz3dN4mxrq
	 YvlYM5GCPDwGtKQMpiCbdUZlqOkNVDEjohnhx8O5sWZAfOn3XfsvOKEtVEK52UiS31hHy
	 Qa4ocDOx18dO+sehY5xLHar4thDxyXcojC1//Va42ouyRhkBTXNabjec5hVOGBnMG4XVs
	 jKDMs4mfX+WmNd0IKRkC447I06B3rKqMkwmmvQNCzXua3Ki1a5TsuWIFyardm8+gKUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ai+4h524i9WeW+EVJ6ilv+OK5ihufs/R4kAUoGOCwHQ=;
	b=NMjxuhyjwaDpdx6tmb10lZuXiCBycPZnJLF3Yg1f7NOdWPwprRza6JKR9E9zqNF90njP
	 F3Fq+eukue8Xzw/C+8vVcE2CN9wy13fGxJocEVPKp3TXkK5faManO6Ucwo+6D8LJvwc0s
	 hLvfltXwsZdJS0nh3Plb6aK+R9Pp0SL/BgC6GTd76oTPy8ZXtht15Cfk3SNI/RlbGMiIe
	 xL0OelXQ8n/j3Dv+5hcWPI/4vN3mh9+TybS56jfxEsqlB7Si4o0zdn7NcGL1YuHjAnqns
	 PkWGUIkmIIy5kLwunkPUHoSer49luNiSG1aCd+GabkejW7kOimiMg5TNv4+ye4DTy4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZexZC74B;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DEC606A6BD
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DEC606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZexZC74B
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so3529726eec.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908403; x=1797513203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ai+4h524i9WeW+EVJ6ilv+OK5ihufs/R4kAUoGOCwHQ=;
        b=ZexZC74BxgRnp4b/b2fypFIqts9KlPGlOI5TMxld/KsqTzeu5nhCw+MdipvIipTSOn
         9ZyfB9I+FvvzzuZSN6NyWOk3Rq9LT4BLak0q4NATb0I19nFv261DLHjnf9HJBvGyF4rB
         rf9Wv8zolRtXPIABe5TG1bSJz6DS/L3pRk9qzzk2EnncW3scOZhIxQoIpdYshyyF3P+/
         iHJcoMVS7AElp3C66zqkg8d6zgnMynSSrI/vQZIrvlB/oh1ai1QPsxSncqyweVSSfF6Q
         6KdVd4/WgH14jtADjwXhBdUTnhkhVqL6MJxPJXiba5K8Pjd3Qsf/tHOJDxfoFYrFsxDK
         NHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908403; x=1797513203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ai+4h524i9WeW+EVJ6ilv+OK5ihufs/R4kAUoGOCwHQ=;
        b=zRD+XvK/wHR4wOw8weli43C+rO2tviuUR/+kP9mnQPuurtFWLUXmrqzPTww18siI8n
         PH6Ev9V5rjbDOVBPdR8phUYVpxXJn5vZof0kq1IcaQCNXr0CBLAL5bDm4ewip9WJaKJy
         tZqRHEVQxZxvx6NKgXZ91v0jzwmzxgcitry/gq5Ha4EXZ9/wwLMGDEg/QMPPRwmSsXVS
         WgG9dScp3ieJtQSepKLnJmBUvQ2I6ecXjWapBujYHN8YGMloMUQWbr/LCPYtxxABrZG8
         J5ZtsAhLor8FBQHyo/E2rAeszTF8mNUN8RDPATHOY0TLuTaL6ysOMJRV9mqEurp9sfjP
         iADw==
X-Forwarded-Encrypted: i=1; AL+hErG/1yHfxtBXXMD6B5TyEKn6IT6ykQdG8Khi/R5LUEbAc/tzHK9mvEdgdIwutoDq5fsq/Ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z9k2FBvufCX51Khb/EfoWdZSQ9Peg1KM0FV9r2TD+uWgzIuoGzx
	CGKPMtdZhGttFVIUFEIs16bqPgu7iRJgvzQJ3Db9byh28OQK7fIVBfW6ioyokQDB
X-Gm-Gg: AZFdTZezWaj8cI3e7SkXploUjYZxgR5f75l71tNtqgN40GOkK7S10QUag8DFP4X+WTD
	+ntn6U8nlQNKkj9oYQ8C9X1A6VpoamYpaqUkpu7Yha4tmsRKzrFu5R8LmioFMIAK7xMZFdAAyOK
	xUc0xzQuNkHSNwdshNcsJP5iHFiIR5KjU2SDSNoKhB+ZX0NtSOoVsSOKvJ5pyNLy6gn5cQ4EIUI
	KIbJRXDK+v9norI29hEl+nNtaCWCFf0Nggezn0zCQwq7p2hrtXcDnxPK4XGJ1cSeElMhLkRYimX
	h7IlsJoWMM2R7DgiKZVlfvZJlgK/YFhO5aBHWxmmG+odZ2GQqu95iGUWAy+A6AIWiq9o65Yur7C
	k5N0Gg4yNOfaKPNX5vvygC++DdsB8+C6/bP06Zy/iR/AwjhwrzTI+t9mc/B76vcesrNkqJB2unG
	i4Cd3P7hpFiW9MSlUFi2z8foXYWNYFGz0J69Kk0BQZkx3Gzgyki9RkW9k6OIYtfceXBsW7Vbb9z
	C+8bDjbwayqRhbc2Q9kYCwPgI59pT3pLEA2dChFWDTvkKqI79bvf541Zr8gyt8jwuuba/rliqUZ
	Z7olU3UaKmLpMhuUDpEs12dXEM3F8H1ZCNe7I0oIPYNo78RtjA7MD54mxp1I3NUjR+CUUkMZ44M
	pFdIRMIDDH4t/LHbfI9mkG0IBsk8agr3VOeSu2/WbQ9Fsx+3aSb+B99lAN5XdtnpzCOVywT267m
	BcwDCURm31GKVG
X-Received: by 2002:a05:7301:5091:b0:384:df31:69fd with SMTP id 5a478bee46e88-389bc3587f2mr5185847eec.14.1796908403429;
        Thu, 10 Dec 2026 05:13:23 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:23 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 6/8] ci: skip l10n checks for deleted refs
Date: Thu, 10 Dec 2026 21:13:08 +0800
Message-ID: <6b9246c3558576546f950f67be28bfab2a1884e8.1796908142.git.worldhello.net@gmail.com>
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

A ref deletion sends a push event with a zero head and a ref that
can no longer be fetched. Skip those events before setting up the
repository, while still checking new refs with a zero base.

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index e4e3d6477b..61561cd278 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -26,9 +26,10 @@ jobs:
   git-po-helper:
     name: Check localization commits
     if: >-
-      endsWith(github.repository, '/git-po') ||
-      contains(github.head_ref, 'l10n') ||
-      contains(github.ref, 'l10n')
+      !(github.event_name == 'push' && github.event.deleted) &&
+      (endsWith(github.repository, '/git-po') ||
+       contains(github.head_ref, 'l10n') ||
+       contains(github.ref, 'l10n'))
     runs-on: ubuntu-latest
     outputs:
       report-artifact-id: ${{ steps.upload-report.outputs.artifact-id }}
-- 
2.98.0.rc1.341.g74b56ebf34

