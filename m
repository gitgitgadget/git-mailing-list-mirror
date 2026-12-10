Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913602;
	b=feZ46g23g36pPRhVRWth108mtnGjBNDUPAOl4lm4owUVvMCNI3sBuopX461bSMhGvyWc
	 DYloSgtywCTlDCt+vDOIUqJ33VkqpLSBbB6ntOBZLWNuflEDvVZFika+9imnsBp21GGBq
	 XCUfyYia2syhRloFSnK0HP4EzO9XBzHfWdNhBFjNR+EANCSoWb2QEXl5y9ebI8m8jg0CK
	 X+A3ncLjpk2SjhZ1LYuk5JuVzAVG4K5D434blXQk9QWrUIlYTPIK3k8v+r6mHkuO0N9g8
	 DPSZJ7u+2mRuAV4qLtRmT0rewIixXmpbo3903izyxD9K5LOdFy5FDlKc54sprysvWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UieL8q2ZdPQAuZAxBglGtDALjoBkyWlVO+JjHrbAkoY=;
	b=j45xLTdwKc8+RCGcGDdNfW96NIFWUg8SF/R63svFwd1HHUE8Dfw3D5CswZV8E1NOYW+9
	 GDPPUSxE4n929/joQa8a5MlCjXN0mzdGOyk734r2Jpn5tthq7t7+RfjIF3rqrDhjAt5Ha
	 jNcvSE/IfB0C19fp4tF+u1iUMje277NMN09EXF5Njy6A4Ou0YhnEuf6+nXazYGT+oEFcg
	 h9z4QlDEq0xdiOPt6gT0xhfm7HBToTlLw5o5MEW4T6AmzFzpzk/zyUgGuY2FIImxP23A1
	 XixX59puKM+Ta1YZlT835bMduKRz6+J1cCefHgrNFOlsFf5Fugn/YUQ6XJCTjMuivxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz4EQI8t;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F81A606A325
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F81A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz4EQI8t
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4798023c88.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913601; x=1797518401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UieL8q2ZdPQAuZAxBglGtDALjoBkyWlVO+JjHrbAkoY=;
        b=Vz4EQI8t6BRIa76NhL96FWZYpjQ7OquNdfBAEv2Oi4evMqBus/dCDPoneEfews9nrq
         8KheAlU5Juu4U4h/PYkP0oEmZ4ZmW0sjhwzlkB609Io+7hmZ0M6CmjFvkEUFphO72SPg
         36KL8/7JHPbmmLZgrmgFiYLywLs4gwTeLc5tYO3WuXpbh6XRxOVh30l8ExMBQDRzodAa
         em/O2gIAnctwmQubmZ/ubxzGbPEQJ5WWumoVd6zbAThiNuc0EVzQ5WwqJndR2Lm70a18
         xgqxgNSBoa45qURj7LhSY+kWBl2iS2JnozKNFRIHbCZ1ZqKT+DSFsazvVjNqGpi8VJtO
         yWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913601; x=1797518401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UieL8q2ZdPQAuZAxBglGtDALjoBkyWlVO+JjHrbAkoY=;
        b=aCKIDTIJ2i8Kob7DZ2smShjIsUtHKyvjbFDGtO3uiVlOqdxsTZHrVwSJiS7yuKGxny
         mbgB7vjXwQuKPWONid5oIW2dMnRKIVSdqorhO1S7e/ilPtdqXna9aNTgqg8j5Eps4qhL
         aqgj52BR8gqWrsb0p4/qt/YJvic6hNsOQRWjrPvC8JAfc3N+VfziBHVmge32XLRwX8G+
         EXJCQquonRjERJRXjRYO5yoeFk2sPx5/DfdaSGpKSTRas85Z0cKFhWStHdq+OUXC3XrM
         JsH9yvrhsGRyU4skenh1oaQ8qUhHYNi8VfNA0duKh+/JkWTwebPrx1x162V1zUNjEDxc
         LSfg==
X-Gm-Message-State: APuU4Z/j26efZ24F2nrdGlbbGRVZXlJLWaV8lMsxLdvVHFaBFPi60m2b
	JzRi2JB+rHyNIIcBBno0yryU4cNrwcXIgImkk3NONJL6udTGOnxsdTu6qYTeQZlM
X-Gm-Gg: AZFdTZfaefTvjw/1q93rDkTz3CGiYyvKE7fKRTct8/4vAnvUZjFLQtKXixwQB4uRcdZ
	pYJGu6drkFHxBM3Y0Uj7QtvTIzz/MK/sXsFq3v+Tzb9GguTPbsZDlERUSrtA7ZrqsGg1SpgOHUb
	F1kEUv9qaASmjSfg3s4B9i5zz9SPDCtcPS0cmZ3VFmFMqaO2hGCqcKSN0ETpv5Y8613VMTN28yy
	55HVssa0Yu0p7IWXwQlMEE3YnKQckb86/8uLCSIGcll8Yh29gAhmg7oEYJxLhdDHm7ZH6Xm6coq
	k7iE2rn/L4uWk177lOa655fVCeI9q4W9ghoEHNZzZQzLZFjkrvKsKm6v6y865i/TMnEbTvdTELw
	Iy+fcj5L+8wAmf3127/QxI7kH+HHvEGz+keeiAI3MSMekvYzp6qndYVVl1545tL70m20kb4OwpK
	hMs8NIEOqxnj+hTqbua/DrNfIXyJwfHBlDCsrSMFKZU1IlwNqNn14M/Q8pe++TnAggcZhCVEdWq
	zPaz6pLS92ESc8aqQ3TrPMVSY2zk/S+6HAgTOxirgUifkZVXL+8gb4k8CFc0i1dZx/W6VrFNJhZ
	4JcuO3IyzTnwSTWkLKt434QtSRP6
X-Received: by 2002:a05:7022:b18b:20b0:13e:5a50:1e17 with SMTP id a92af1059eb24-1b5fe7018aemr5338917c88.3.1796913601231;
        Thu, 10 Dec 2026 06:40:01 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm18613705c88.11.2026.12.10.06.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:40:00 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v2 3/4] fetch: reject a negative --jobs
Date: Thu, 10 Dec 2026 20:09:37 +0530
Message-ID: <20261210143938.1453845-4-agab0323@gmail.com>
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

"git fetch" starts max_jobs at -1 to mean that "--jobs" was not given,
and both places that use it, fetching from several remotes and
fetching submodules, replace any negative value with "fetch.parallel"
or "submodule.fetchJobs", or with one job when neither is set. So
"--jobs=-1", "--jobs=-5" and the like are accepted without a word,
even though both of those configuration variables reject a negative
value. "git pull" passes "--jobs" on to "git fetch" and behaves the
same way.

Parse the option with OPT_JOBS(), as "git clone" now does, so that a
negative value is rejected while the command line is parsed.
"--no-jobs" still means the same as "--jobs=0".

Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 builtin/fetch.c           | 4 ++--
 t/t5514-fetch-multiple.sh | 8 ++++++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698..1ce6c60aa1 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -2620,8 +2620,8 @@ int cmd_fetch(int argc,
 			    N_("fetch all tags and associated objects"), TAGS_SET),
 		OPT_SET_INT('n', NULL, &tags,
 			    N_("do not fetch all tags (--no-tags)"), TAGS_UNSET),
-		OPT_INTEGER('j', "jobs", &max_jobs,
-			    N_("number of submodules fetched in parallel")),
+		OPT_JOBS('j', "jobs", &max_jobs,
+			 N_("number of submodules fetched in parallel")),
 		OPT_BOOL(0, "prefetch", &prefetch,
 			 N_("modify the refspec to place all refs within refs/prefetch/")),
 		OPT_BOOL('p', "prune", &prune,
diff --git a/t/t5514-fetch-multiple.sh b/t/t5514-fetch-multiple.sh
index 5d79472c39..85c2da185c 100755
--- a/t/t5514-fetch-multiple.sh
+++ b/t/t5514-fetch-multiple.sh
@@ -227,6 +227,14 @@ test_expect_success 'git fetch --multiple --jobs=0 picks a default' '
 	 git fetch --multiple --jobs=0)
 '
 
+test_expect_success 'git fetch rejects a negative --jobs' '
+	for jobs in -1 -2
+	do
+		test_must_fail git -C test fetch --multiple --jobs=$jobs 2>err &&
+		test_grep "${SQ}--jobs${SQ} cannot be negative" err || return 1
+	done
+'
+
 create_fetch_all_expect () {
 	cat >expect <<-\EOF
 	  one/HEAD -> one/main
-- 
2.56.0

