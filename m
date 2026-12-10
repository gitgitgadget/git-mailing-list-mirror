Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913606;
	b=lA90vl4RpwNzrEZUwxiTxK4kwNq7xyNJqCw4+FF+Fa+nmEkIzFAI8+kZrCeYkOTL+Sqn
	 wVSUSadvD1voOKKQ3U+ap0eMZWdHGIHuDYE/K9rMoYpPLhya7Luhiazur2KFHb/zwX/xZ
	 pFJ90pA6/JX37I+e3DcnNRn/aQUC1h1BNLqNkwXF+4L/6zWmaxhLbCoN0G9tgawyLDeZs
	 4zT+kg1TxpT6TLvnYvjdBamGVDzjDPCij6v+1AczEhEadvvkSCND25H3xOEzccZpzVAV3
	 cpA34sS2JrwLXGuQ7bpJpTEBDVY9ofFIyOIA384DjabDdD7upng5eY2xqOOS/3zBWCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TS5arTbcSSsB4IRU6AAL79k4f3jY4bqYKLrSjLj+nE8=;
	b=q7uA08VHM9eOEz5jD6y1URhI0x9CQxm5ItpqcmPrC9VXWjwv5cgjhjHecDCWQj2S524Y
	 rCb9wkfE3K0ShAeawI3Yclw9hwNdT8WQtMmC4xMh918rHbDX17+mwSPMl49jdkodTmreR
	 eVdkHp6hA/golZjBMcOXTkhTEhg/CvNrl4PJyGWP3VnirZKAsh+KRdXL3A70RajKh0kdl
	 2oMH1+5oGGmwIT6aD97zNBq4w9Z4x2zND+4lH/cMGuFVtguJo4cUxIPZq0hT60a5hQZi5
	 rQo53zOJv9IgUV0pZS0fH5n4Ht4WXunDNmeqJ0JqHJhlNeA+ppYGXL4ApcpIKAnPWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJHVcWiN;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59DD606A32E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59DD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJHVcWiN
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1486254c88.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913605; x=1797518405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TS5arTbcSSsB4IRU6AAL79k4f3jY4bqYKLrSjLj+nE8=;
        b=FJHVcWiNBQ+IcMyn+aZLUDCe5smYjM1NzXDsG9/iHut0McbliAjP5ZmfVNOHeqY0X6
         5m3nvGZV/uIpNb8YREXEUnRzy6jJNUWMF6zKE5UgRI4IjsEDhphuEJwngDessKeUL7Ub
         E93OWGN5iLdlWVvMHaRiGu6Aw3+m0ykMq3XrMHV9LYPclgpmyPJHxRPUiPFWRe7rdhoc
         v0TGoQtP9njXqm+smKqBDFVEfDLcn0AqXxd25M4VgCEDqBjbxbyLY11bQBWQguzSsZJA
         m6uUr32kKW5Dx/1eWqG2pC80HZx2Jpm0Gi9E7avvVGRG1zUbobbY7E+729IoC0mtLW3E
         g5+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913605; x=1797518405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TS5arTbcSSsB4IRU6AAL79k4f3jY4bqYKLrSjLj+nE8=;
        b=mY/EvwsHdY2RMGEPhRgPNMVNvF3+fvI4pocq2y4+OG47Y3efDsXdfQ8Hjh0nq9VN3W
         7HeCW/ORsS2d0XiRBoT9j+ICrgJ/R3vJrrC7SxcSmsH1v+y5mh/FjNqkmR9SPQknGudT
         QNydKBOaPTBgCiQdTXFWiXo9utgOyre4ImW798EUmWBQxctOIZLXPgLXFwbOhxjrwb60
         9hHY584b7e0/aR6Im96Q6lXbyb8IXhjfeCeUUFY0P8ABpTTdwV+CTmHmGdEWfsIpLHa3
         SdDmIUtR9j/ErOVQotUbDcEK4K3fwHtXKTSqSRgiUtc8QSZLhlOESgMq0ZadbZoy9kgR
         aqJg==
X-Gm-Message-State: APuU4Z97iVOdJ4u4urkHhETOjBv+qz5uG1XQkQQdGL+uYbW3NDTvxBEZ
	VcRhOIuRKhzT/wyfM3MTRcZFe+NkhNGygkC28EYohkGSHzXqH6Vq2tGF4O2yBnRn
X-Gm-Gg: AZFdTZevSRfa472Ejg78/8ic76SxXa3fiJvmPBez0rlBnt7ZPns0ykkNSjtNjkJfeRz
	FiDFmthEe9IFC2IPWffzyJvPsu2/kUzqLF6k9xO4e+/NZMhKf2x4tcKrNVPgLA0ZfQV+U7GNfUV
	qOnUWqNnNPvZ6ntt2tSihVmN57gXmtOlEl8XH1++6VWW3scKMtK+hnkoc4Iq8ciXdMoUWjDfUfQ
	kgzB4YcWGoIyOacoEgGVuj8mYl5LKeyCLSkahsQADLqJsr5sDRtIyOydKSf4yz2CbjDj4WdSG7l
	quLUa6Xee/AQSiqFIwWPXZth+/Pd43o43VeGrwezsLTTYcztQd0MH402/XWJC97yLICniq7pPJO
	o3gBLJO+hsZ/jB/wGvs1SHVeNYJMbBmLr/I2pZQUa0qE+BCUNGfftukPlMm5FKRg3D0DE6ZnmCa
	cBY51Mt+GUmRDG76TiFnPVhO1vSv+0BzmvQiKT28LMIY3bFlRDLBDh9rae592WXpad5Q/jVCTUm
	CZVe21IyyDbyG2NVOLnLxfTtvbZyfL8wHucGkKYaxLdPx+BYjSHNar3j2B1xmTKohdOAKPnu9mR
	a4JfbV2eDbMOVgiNyjR1++gBRkXl
X-Received: by 2002:a05:7022:1701:b0:1b5:f446:363f with SMTP id a92af1059eb24-1b5fe847d9emr4310711c88.25.1796913604847;
        Thu, 10 Dec 2026 06:40:04 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm18613705c88.11.2026.12.10.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:40:04 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v2 4/4] submodule--helper: use OPT_JOBS() for "update --jobs"
Date: Thu, 10 Dec 2026 20:09:38 +0530
Message-ID: <20261210143938.1453845-5-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210143938.1453845-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261210143938.1453845-1-agab0323@gmail.com>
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

"git submodule update --jobs" is parsed with OPT_INTEGER(), and a
negative value is rejected after parse_options() has returned. Parse
it with OPT_JOBS() instead, like "git clone" and "git fetch" now do,
so that the check happens while the command line is parsed.

The message for a negative value stays the same, except that it now
starts with "error:" instead of "fatal:", and git exits with 129
instead of 128, as for other mistakes on the command line. A value
that is not a number is now rejected with the "invalid value for"
message, as in "git clone" and "git fetch".

The check after parsing can go: "submodule.fetchJobs", which is read
before the command line is parsed, cannot give a negative value
either, as parse_submodule_fetchjobs() dies on one.

Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 builtin/submodule--helper.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..2bbf2f7797 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -3050,8 +3050,8 @@ static int module_update(int argc, const char **argv, const char *prefix,
 		OPT_INTEGER(0, "depth", &opt.depth,
 			   N_("create a shallow clone truncated to the "
 			      "specified number of revisions")),
-		OPT_INTEGER('j', "jobs", &opt.max_jobs,
-			    N_("parallel jobs")),
+		OPT_JOBS('j', "jobs", &opt.max_jobs,
+			 N_("parallel jobs")),
 		OPT_BOOL(0, "recommend-shallow", &opt.recommend_shallow,
 			    N_("whether the initial clone should follow the shallow recommendation")),
 		OPT__QUIET(&opt.quiet, N_("don't print cloning progress")),
@@ -3080,8 +3080,6 @@ static int module_update(int argc, const char **argv, const char *prefix,
 	argc = parse_options(argc, argv, prefix, module_update_options,
 			     git_submodule_helper_usage, 0);
 
-	if (opt.max_jobs < 0)
-		die(_("'%s' cannot be negative"), "--jobs");
 	if (!opt.max_jobs)
 		opt.max_jobs = online_cpus();
 
-- 
2.56.0

