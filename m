Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322238;
	b=N8qR1mM+AUk8sHDuTcTdeszvgT2wEPIVHQtQtPp1z+9aSP71NYN2Pzb8ToWO/2n9JV1b
	 Lflg7fazacNHvSBv2xvPTuukS29mCN5UIrU1pi+Lmd3bg+gsKueSOL2f82w5Sto1gV9Sc
	 XW/GWsu872jYwTnqbLZlLZkf0OBcqkAl6nGARMVxpwG4YfvR7BUlpOrTMRHsu9bUvUwf/
	 Phnt7RKCvimB5+I2O7HDCiKktnL9ADncxHZ7ehL63+UQ6Kb5d88aXcxBsuCZTH6SjR+dF
	 E1P831V53AdZYkaw7d+DTOIxbdmCf0T4M9ktG6wHL2i79AISZNQsiLZLif2hzcFhWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ChSn7L4W1E7bvnIR9KrbPRcFidYnrx+e93MEGhSge8=;
	b=1KMzQWOzc7rkKmVv7WD+Slqv8h0VicyROwdVCQ83UWyExOxbV9CSiRhFJQzeMefYdbZz
	 WORTgmVYVLO7OMvbkonF2/LRrqQYZp66cIeDUxF+3OLhpeAO3fQutY65yMLc4o6apg2nR
	 8msVomuBnfm6Q26HruEZDAFwLsV3lvJ13qoKN+n6vMwz32PLdRU26qJMOwkmTojqVfnLX
	 RsjH3ilV5YQN5mP2Ks7woTGqUgZ1K0Bm3N7hRpr0gEgHok+HEo9SVvnGJ3qkV4zJgUJ8c
	 63CkgfLYBn4mZwBv6LhEkUkr80+vUfKkfWzqPYN1HKkgV6NMvXiviyPLpVE3wDhrG4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/dXk/t3";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B34606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/dXk/t3
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so184302a12.3
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322237; x=1797927037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ChSn7L4W1E7bvnIR9KrbPRcFidYnrx+e93MEGhSge8=;
        b=q/dXk/t3Bth2hR9XmPJk3LaIky6g+qOuXsYIsaKu8mDatGKDyUw1hbLoHPu1Dc9rCo
         qmL5RXswu7HZGeJYfOfjsffhtZpsRLRUPX5Rw5lB9GPu+CV7ex74M86jrfComPd87sOA
         sJeVWmxjSzijJ4ytWf3k1uwW36ud+2zI+vBUza5Br/gMwLAVaRBRs1bnLpqM6uMA1lBq
         pZQRCk66QQx2BLGtmn8vhQdHjNEHw4gxby/lsDzi5YmWpXkIZT/O5EJn0hHM0PwlyQ9F
         Xtj6q1Zq0NVKxDoYJGC36VMfe5nlXWgkw168Zpc+KTUF5fD8m2My8yhGQnuqTqgwhn9n
         V7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322237; x=1797927037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ChSn7L4W1E7bvnIR9KrbPRcFidYnrx+e93MEGhSge8=;
        b=YPaDJyXz3h8K502F+1o1OCeVhqhI9sEVImDqWANf4OmIJAQjF+UQGYOMGDZoPQ68Ps
         To7oShFs7FCmQrnu1Mav2Wdl0WDCtbmzJBj2ciaG/KFuxIQRtDGozpimHFudhjMKyoSg
         WAP4D+rA6yR8z8pBG2Dpv16qCpVwKMQA0ryQ++6hxEo9+/zK6DIImaNEN90+Dc1+Wv6z
         XV6ByUUOr8daPhVcKc5VypQXw4i8MrWKiAzdQZChyxCYxeCyJVg5q+JSkuzea4vUdWXt
         d824IPQuXEiNvO7rfCrKpINfB2XCftdmfr/7OGs1TvXd+W0f4eNHwEzD3OEhXRTQv2Ne
         1MnQ==
X-Gm-Message-State: AB4q+uFUgIPdPXHhh5RYBom0wLoOJ11QcT9Nesg0IsXIXVG4E4eavWAS
	6cPw+KLhS75wOZhqp/z2fw+YVlP/3OS7aTb3t7+10EIZryw1tvc+gHrymIbvhoCx
X-Gm-Gg: AZFdTZd7RKSpZ0L4WXBdpzeAmV0F39I6Q5gWD4tnxCiYjeNNEOvq9V8XVMJ8BEFGruB
	4cRcD8MUkz8io3HBwxXMdjJmF9FlIEVq6sXYmpfN31y2N2/4nEmFRrBrz44MG5vpnN572MM9G3u
	HqP0ybP68NkRWvmh+l8+a0PEDkTC13BM1e8xLUvgVMvx2RdF3IbSvKQRbA8eRPJBFbkcE8JUOEL
	RWPZYgwNmT1YTumz7e0CDkOJV/YH7kOd0ct6hbgDESDjueqi7Bvci/V0iuia/RYKyRSmOS/sRle
	+FvxMoAxWpu/T81LJ5UM2R66ffyP+KbosSRq7t03TpMao+g10y+O6XnqIwlrS0hFz1f5s7GFn9T
	CkGj8HERD0KnKu3v3ooRaC5YHvxUCKUdbaKF5k68Q2s6/KNLM4w/w3AD3TnjYNT54bNWZMaqEBL
	r2CmcvNMw320GYYUPlYezDSq2E6/7buKJNVePpjfTk1IqgCXJH5RXGhrHp5MlwzkrQjmiEK2bJq
	FOh+AMfCn/WF4ONcgb70dwfP5NGt4O1zcglu1PQB007USrHXFQEgHxnuhfIOApcACmvksNlQMIj
	355gQOqlv7X1fNptDk5YQ+LVQ3Kn13TFzVnxNP5lSG37/fEVeAnMKutvvMH0tGF5B5ERxeLt
X-Received: by 2002:a17:903:178e:b0:2f0:7810:cbed with SMTP id d9443c01a7336-2f50459e121mr10700665ad.22.1797322236835;
        Tue, 15 Dec 2026 00:10:36 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm11850075ad.47.2026.12.15.00.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:10:36 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v4 4/4] submodule--helper: use OPT__JOBS() for "update --jobs"
Date: Tue, 15 Dec 2026 13:40:01 +0530
Message-ID: <20261215081001.838503-5-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215081001.838503-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261215081001.838503-1-agab0323@gmail.com>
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

"git submodule update" parses --jobs with OPT_INTEGER() and has its
own check for a negative value after parse_options() has returned.

Parse --jobs with OPT__JOBS(), like "git clone" and "git fetch" now
do, and drop that check. It is not needed for submodule.fetchJobs
either, as parse_submodule_fetchjobs() dies on a negative value. A
negative --jobs is now a usage error with exit code 129 instead of
128, and unit suffixes are rejected.

--no-jobs now means one job here as well. There is nothing to
document, as git-submodule.sh does not accept --no-jobs.

Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 builtin/submodule--helper.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..6b139332e8 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -3050,8 +3050,7 @@ static int module_update(int argc, const char **argv, const char *prefix,
 		OPT_INTEGER(0, "depth", &opt.depth,
 			   N_("create a shallow clone truncated to the "
 			      "specified number of revisions")),
-		OPT_INTEGER('j', "jobs", &opt.max_jobs,
-			    N_("parallel jobs")),
+		OPT__JOBS('j', &opt.max_jobs, N_("parallel jobs")),
 		OPT_BOOL(0, "recommend-shallow", &opt.recommend_shallow,
 			    N_("whether the initial clone should follow the shallow recommendation")),
 		OPT__QUIET(&opt.quiet, N_("don't print cloning progress")),
@@ -3080,8 +3079,6 @@ static int module_update(int argc, const char **argv, const char *prefix,
 	argc = parse_options(argc, argv, prefix, module_update_options,
 			     git_submodule_helper_usage, 0);
 
-	if (opt.max_jobs < 0)
-		die(_("'%s' cannot be negative"), "--jobs");
 	if (!opt.max_jobs)
 		opt.max_jobs = online_cpus();
 
-- 
2.56.0

