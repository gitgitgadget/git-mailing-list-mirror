Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196536;
	b=Ta8kL/cfps3VN3kvWZ8Kr/VeEZWgQzXDo6wwbGVQPO8bFWe+p4WqF5Ro6+VPVcz+YHnI
	 LveQUiBY5EwgRxu75LcPGu916orAJHgIlkWSywQCxViCIOzFO7MvJbg2ahQD+sxTBssXY
	 JV2knjjCEkgWZY9LtesySbyfA9xmB0vNOjJ9FRoVbwWQ87oK94Y8wUIXZLNbUaDqDGiqr
	 MO2K6QfKSWogawd7Fykpw2N/o/jvXLo+jMtTc9K1skFCEnRsj1xPwBZnv0Z6GBulEKgZn
	 1AVA+HEKHsqpFTHh8jPyO66cg7UFYXEPVJd+ZZnoWxEgKVc9HLzdoitRksY3tGWj/wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OQc+DKYEv6AKIkJJN4ltiCWfVSW9zyln9XKjSwFUCKE=;
	b=ypncz4Ds1mxhp1VzH8FvBCTvP50nAGXVX+4LQ/rNUTM/c9W9yRcXbD3St30k2a2lITtk
	 3NVrk6TazrhhM5I1zUPdocq5v24jnXrFF74F4N0t4tFFg3qQOVU13U7BloohlxB+0Ad2K
	 QY3BMNf47RjZOkvjFu0RZrpr02mj7Q2ZIeGYF7yFxK5AS0hy1iXhZhYTNqNj6TMBxhZIt
	 JNH73hm9uxYvVL3rXapF/wrTM1PToM3x8/f9A4dmQ2ohGb6x/WAKgWSMympQzHgdPUcS7
	 JLsxJrq5xO2riE9fnkpdtH+V+/gmCrpYJk63T86daj3N0lwg97gl8iBFTpAemdPtYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaspermayone.com;
	spf=pass smtp.mailfrom=singlefeather.com;
	dkim=pass header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b="EBF/2HNs";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EA1606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 07:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaspermayone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=singlefeather.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaspermayone.com header.i=@jaspermayone.com header.a=rsa-sha256 header.s=google header.b=EBF/2HNs
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9495e8ae239so1378548085a.2
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 23:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jaspermayone.com; s=google; t=1796196535; x=1796801335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQc+DKYEv6AKIkJJN4ltiCWfVSW9zyln9XKjSwFUCKE=;
        b=EBF/2HNssd5+3JPfKBKCjXIfHI6tSQE9Wj1JtmSY9oYDrVi1QjV/AgL2lkcJqNkoER
         K+M6UZhfUWlCgzR0vqs5Yfs5rKSOayWy3vLz3tvoPs1lxr4B4iXM/qL094Cb8Dpxrswp
         ioA1kbSthXUPfMvzp3lfr0NOBatfwBjPmm5zbpVSNg3DPpDlui+cXlV+UnvxPqM4JA1K
         D+DzlfpsFSBjNHMjB/XPFGgG4QgybBTX8tvvX/BPJpHpnY5WH1PcmCdK4A3AicNHAPP0
         7+a6PUMUpzszt9iHK5uSDbZ/vYPj4IvohlQ0xnPvTCe//RDlNsJjdn3jPZ2qES+C4Vo4
         pSdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196535; x=1796801335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQc+DKYEv6AKIkJJN4ltiCWfVSW9zyln9XKjSwFUCKE=;
        b=BbCnOZJaZt0euO8sKrSvTsROPrlJ1E+coghLpBGr+YkgbG7DJglU+JRgZirz8+BEM9
         xkOMyqJgRd0EkAoG8WoaBYocnnow/AgNM3tdKmB89kEe0+jDKWEEgYq3KnaG1FdCXE8S
         zbaRd7xJStj8FxD2I0TjEn7tP4LHpM4x+CnbTWx3NEgGPwrkB6d/Sw2kp3MLRg791ELl
         a6eTA27c0htOgj3sKq421J/kZ/ZzjAbNy+fpKpHoZSjhvQ/7jdFStK3T2Q6Y/argPb/6
         Ab0at3OM8LKHIdbUw8HF4cEV0AKe/zClPnrKdpylvamDIIolCsSTlWX5sOWi0EOlOooJ
         Vtag==
X-Gm-Message-State: APuU4Z+uxwyBtsRabEIWLQ+dXAE76mIcNi3D50SWgc1ddkb1YaIHhwiA
	qlBxdgctxb4CilRZatS9xB79NaBDGUGqoRdE1mruw4Dx3jJmGFfHDdxZLuU3ZFKz+HwPnqkSj+B
	0l/pJ+NYOV8wgsdM306q+cC2nfXdOAIXNWYf0fciHQ6/xJzsnR8twCjm9Pv++wo3ZIRqGYHf8Lw
	9w4i3I7kICAxXAZiowhcBY5rBLYeLhXr9bWb5FbntQzkuBntRl96ENVOmc3N8cSct2UjZ5A1WXk
	rewuG4cIn7Knw71Jy9tutkqoRHhihltzRQUN8X6m8TJPg==
X-Gm-Gg: AZFdTZeES1HEFHwLf4DHA4+mXRlxF6rgcYaxDDzq6kM+3FeyswnKov/2M0kwY4vCztH
	bnLO3H2pDv7jaULJeiFQih7COMhEFP/NEZPFoUIMsvjPlAQRG2DOCYWSgK4AnxFs1oQeisgEq2e
	s5IuahSCoyNEXTrZYcWACXTQybJX+Lo+2PKoTOlblIdIDnpHlNO/VxF1LSfr2ugHc+f4GfJ+7pW
	jbxWVCaTsfIu32mJOnaD+ZF9DUy+GJaK0mEpbyTaU8n3JVXThSqYqMrYVLg/YkBCeig1Pv0/P1S
	igShuinsOSRA567BuM2/YE+GAt0wVmjISPYNj9+xC7Bp1fTWwFtCR0mqsm5mfOWgvINM62dpAwI
	V5q0y5R5KgGu3B9Zf3Is7ASXTx9glcYkerH0jUiaU6l8cYffL0defY7ppJS2ekOU8jtEX+4WHkj
	QhsY6T8n1kfiyeGdf50kHR503hB3dpDLLENaCttKfdBjVuunkm9VSMJfd4Ogzyp3l4T3Tuhc6bz
	VS1yHtazLoaQwIU2jCVTupeaCehIVAiGdCz4/kIHMekflo/RA0lD6xx28S+TtGfmCGctTHlNSrL
	D9Mgx1VJPTI4kSuLu27b73ie0wsVZh77q4m66xJerBh7jwzG7spPeXcpV0DpLYh/jiwjkBJu7Cu
	oKhucMXFnCO0KSuECjsAsBQOmQJxJD3n0+HLSR7zk6SvHMRkvVWiGHODNjoE+qPX0xSbKPVstd5
	0ogwx8MERbqP1lCTBJKVcBItEZ6w2KMn47l3lCp01rHGj8umo0g3j1AiEoYsXva5spzUK6AVus+
	1Yy3z5xzm9MGF5lTBvKXKRREz7lHVdCR8ihVM9txGpsgBkP
X-Received: by 2002:a05:620a:3185:b0:93e:94a4:a97d with SMTP id af79cd13be357-949ba683204mr7247245585a.0.1796196534904;
        Tue, 01 Dec 2026 23:28:54 -0800 (PST)
Received: from remus.wildebeest-stargazer.ts.net ([69.43.65.112])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3021240685a.11.2026.12.01.23.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:28:54 -0800 (PST)
From: Jasper Mayone <me@jaspermayone.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	phillip.wood123@gmail.com,
	sunshine@sunshineco.com,
	kristofferhaugsbakk@fastmail.com,
	ben.knoble@gmail.com,
	haraldnordgren@gmail.com,
	Jasper Mayone <me@jaspermayone.com>
Subject: [PATCH v6 0/3] worktree: treat a branch being rebased or bisected as checked out
Date: Wed,  2 Dec 2026 02:28:47 -0500
Message-ID: <20261202072850.1555-1-me@jaspermayone.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261111152811.99986-1-me@jaspermayone.com>
References: <20261111152811.99986-1-me@jaspermayone.com>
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

While a worktree is rebasing or bisecting a branch, its HEAD is
detached. "git worktree add" and "git branch -d" already treat the
branch as checked out there, but "git worktree remove" deletes such a
worktree when its files are clean, and %(worktreepath) and "git
branch" do not show which worktree has the branch.

Patch 1 makes "git worktree remove" refuse a worktree in the middle of
an operation unless --force is given. Patch 2 documents how to read
%(worktreepath) safely. Patch 3 makes %(worktreepath) name the
worktree that is rebasing or bisecting a branch.

Changes since v5 [1]:

 * Patches 4 and 5 (%(currentworktree) and the "git branch" marker
   change) are dropped, as discussed with Junio [2]. Phillip agreed
   with keeping only these three [3].

 * Patches 1 to 3 are unchanged.

[1] https://lore.kernel.org/git/20261111152811.99986-1-me@jaspermayone.com/
[2] https://lore.kernel.org/git/20261116161553.56756-1-me@jaspermayone.com/
[3] https://lore.kernel.org/git/5f7111ef-f6de-41ab-9a94-50eca30176f9@gmail.com/

Jasper Mayone (3):
  worktree remove: refuse a worktree in the middle of an operation
  doc: for-each-ref: say how to read %(worktreepath) safely
  ref-filter: name the worktree of a branch being rebased or bisected

 Documentation/git-branch.adoc       |  6 +-
 Documentation/git-for-each-ref.adoc | 12 +++-
 Documentation/git-worktree.adoc     | 17 ++++--
 branch.c                            | 10 +++
 branch.h                            |  9 +++
 builtin/worktree.c                  | 37 +++++++++++-
 ref-filter.c                        | 74 +----------------------
 t/t2403-worktree-move.sh            | 94 +++++++++++++++++++++++++++++
 t/t3203-branch-output.sh            | 29 +++++++++
 t/t6302-for-each-ref-filter.sh      | 76 +++++++++++++++++++++++
 10 files changed, 283 insertions(+), 81 deletions(-)

Range-diff against v5:
1:  69668bf9b1 = 1:  69668bf9b1 worktree remove: refuse a worktree in the middle of an operation
2:  35035d30e2 = 2:  35035d30e2 doc: for-each-ref: say how to read %(worktreepath) safely
3:  4484dfff22 = 3:  4484dfff22 ref-filter: name the worktree of a branch being rebased or bisected

base-commit: b9e5cff1803ab24582201ef059516eb16014b9d9
-- 
2.56.0

