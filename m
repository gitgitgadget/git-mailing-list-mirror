Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913599;
	b=dvQNhTs7dbuA8i175Ns3xjobdqWTWm21pxNKnFkDTGSMBxyD8aPf8JGYAKH+HtOOpDF7
	 SA3kApNSACpoLuUnOuen157u5CBfyUyI6A4Hdeh+LemkM+/rybVa6DAakTxFVHZoEqUsG
	 zpq3bYYdyBiI5WWZev5+DMpcCBGFlmWrOQS3zHhOwcKTziR5Ju4puznUPSkw9j+eTjHWE
	 NwCiPxejCqlIPmibzYwWW1uRJdJWWK8hLk+AFMq5uDyU7cMqIUXwuaVjss1CPa8bmLlEI
	 10gEjCzUTzyz4auqiKi1IiNezxSWvlEsYvOAibnl0tIZyI+LnR+SBrUdHkvjmIjfQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3andtB9/ti/R94KleV/x9wj5p/J0HJyWH+PdzSRAjAQ=;
	b=oG5AsGcS99iKmEGByuhUVe6qHVWbeYIpU5dDZILOJPzm23eOty4mqvU0T9MigZataBkl
	 HUd0wX51ZrErGO7z1HfsQxblOIm7Ed57YLTemMlb7d8pIX6qB3lPw3NOfxhcjiaFkRYAL
	 6i24/jTuQ6cic2FTjEdig26KV1/pJgz4np2zj+MxglLszCXlFSP36U7ugoivr3vlilLca
	 KsuJtk3QBzslKowEQFPsjaOvR6gjnUni9lrKSNnoUiIef19WqO0DaV/QwvocSswL8Mvb0
	 A/+s/UH6O4rjFIFPbAEACnsQ3P105JgM2WfIcyhG0bxCqloSDV8vunT8Xv+zR3/TYiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVyNqSpE;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F417606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F417606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVyNqSpE
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1486064c88.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913597; x=1797518397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3andtB9/ti/R94KleV/x9wj5p/J0HJyWH+PdzSRAjAQ=;
        b=mVyNqSpEv1Ul840on6LXNuWjzm9Ed7aS/K/mXy4MQdhaVu9SHrm+nZmzF8/cT63prK
         ++A2V2ov93YtaziFqKFI4Jy4qO9+ayWhka83/lb7S33ukPavPYqILtZdO2j26sx91Mjh
         KKKldnAmrwnWc5YstuNq8ZzX9MlcxF+fbGs9bY+axrrJzOswFYNd4vS5At2nCf2W160e
         4ovgyryiuEEUBxTO8kHfNdfp/bQ1a5gvrZI424/RYOjkW927ex+X8xzGIrXaa5ZJ+8Op
         i3YLggZMXvhXLjekEQqHm1FVBUrG+hvWYLW5L98QF6Da0yh45lQTEI1hTq+ffpY5G7tg
         9psg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913597; x=1797518397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3andtB9/ti/R94KleV/x9wj5p/J0HJyWH+PdzSRAjAQ=;
        b=Y9AXgqdhn0alhFjksRrOc6HjolB0ckJ1jMXLm5u40fOdP74ErYyFFRNFzIbMGFHAbM
         KspZW1J2WPqkkAtwM7OPnyXLVxAxAq6sQ1eUTx6tiUishP6GvH+nE/zHmyWD0NU4F/tA
         hmWVJkmxeHmuY7gvfzLApiU3ZDadpQQof7t3C9zK/X9zS7XL4vu5wiDg/Yisevq4pvB+
         TBVZUsYnV0mY1pWu/v+EJhEd5cyTbMuUiQcL7ptD3Ips/tnwpJRrE41O9TrWB9z821bK
         GC2e9DstFBA8mJti2V8SIgLZjP71nzFiEQ271ruKnweIFaTw/SiQNYBgfbw8nY5Thi+j
         xFYw==
X-Gm-Message-State: APuU4Z/L5XVgwvAwYREDPInuaZldKg9gCcXAJvb77i2GLzGY94ghUi6E
	Loz3ScizalKww5E1a6deXEYTo5Ix0z4i1occ5V7Y1X1aL91JOlwUjA20U9qnGp9O
X-Gm-Gg: AZFdTZfliss56BOudAdsnMQVEiaw/aBMR2hSuZDeoAxzOtA5tby3sJvYJmidMNVfkNL
	0Wp0g+sJBMy8G9K0USUlanMSru5GYyG+5IwRoBwxv2kq5tQ3Mk0RGvFFbU7ThOf+PdLYvFDK4DY
	mENoNjal7leKKOdPmyvTIHFPIRHfDK8USwRej2d/q7uIT6R/sWnK/fJHY+s7n1AwO73PwGtC2Zc
	APm9Y99f+e+Jlft3IvKJNGZCWedvmlOIMNAR1QSR4+sRQn5PTsMFd9OXGCAoVvDSJky8H/QqASw
	CZ6MwzEC2ZKK/Ptfxxq63zWD8XZq5Ju+LWHxgP2cYpiZxZ+36cu+OpYL+HIgZLd6WBMDnFgzj9p
	muGRsKW85844+1CuUnj1wdoHrAaCEjlsfC0mqN79tQr+4T76T6nUup9NXYLfptzNlC4Qt+7oR7Y
	ncV2belqTbw/ff5e/Qd8Bo0NMCgQ+ivmItV3uj7f9zins6s+dn9zS/wBTak+byXZaiyKz2HK29/
	31z2svg04t0APmWG2QUtfbJcR13GoggOeaEmkz0hjacnqlIZlaWCb3Y3Rv5N6F9N6W4i+Z6BiQb
	IVf7MPja+jo31qOFbeiAj7v0PT9wjg==
X-Received: by 2002:a05:701b:451c:20b0:1b5:e986:b540 with SMTP id a92af1059eb24-1b5fe809d7amr5337159c88.13.1796913597272;
        Thu, 10 Dec 2026 06:39:57 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm18613705c88.11.2026.12.10.06.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:56 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v2 2/4] clone: reject a negative --jobs before cloning
Date: Thu, 10 Dec 2026 20:09:36 +0530
Message-ID: <20261210143938.1453845-3-agab0323@gmail.com>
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

"git clone --recurse-submodules --jobs=<n>" passes "--jobs=<n>" on to
"git submodule update", but only when <n> is not -1, because max_jobs
starts at -1 to mean that the option was not given. So "--jobs=-1" is
dropped without a word and the submodules are fetched with the default
number of jobs, while "--jobs=-2" is passed on and rejected by
"submodule update". That happens only after the superproject has been
cloned, so the user waits for the whole clone and is left with one
whose submodules are not checked out.

Parse the option with OPT_JOBS(), which rejects a negative value, like
"git submodule update --jobs" and "submodule.fetchJobs" already do.
The error now comes before anything is cloned, and -1 can again only
mean that the option was not given. "--no-jobs" still means the same
as "--jobs=0". A value that is not a number is still rejected, now
with the "invalid value for" message that other options already use.

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 builtin/clone.c             |  4 ++--
 t/t7406-submodule-update.sh | 10 ++++++++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/builtin/clone.c b/builtin/clone.c
index 4b9929b980..5e846ac7e9 100644
--- a/builtin/clone.c
+++ b/builtin/clone.c
@@ -999,8 +999,8 @@ int cmd_clone(int argc,
 			.defval = (intptr_t)".",
 		},
 		OPT_ALIAS(0, "recursive", "recurse-submodules"),
-		OPT_INTEGER('j', "jobs", &max_jobs,
-			    N_("number of submodules cloned in parallel")),
+		OPT_JOBS('j', "jobs", &max_jobs,
+			 N_("number of submodules cloned in parallel")),
 		OPT_STRING(0, "template", &option_template, N_("template-directory"),
 			   N_("directory from which templates will be used")),
 		OPT_STRING_LIST(0, "reference", &option_required_reference, N_("repo"),
diff --git a/t/t7406-submodule-update.sh b/t/t7406-submodule-update.sh
index 2b5551044a..7a440709aa 100755
--- a/t/t7406-submodule-update.sh
+++ b/t/t7406-submodule-update.sh
@@ -1116,6 +1116,16 @@ test_expect_success 'git clone --recurse-submodules --jobs 0 uses the number of
 	test_grep "up to $(test-tool online-cpus) tasks" trace-jobs.out
 '
 
+test_expect_success 'git clone --recurse-submodules rejects a negative --jobs' '
+	test_when_finished "rm -rf super6" &&
+	for jobs in -1 -2
+	do
+		test_must_fail git clone --recurse-submodules --jobs $jobs . super6 2>err &&
+		test_grep "${SQ}--jobs${SQ} cannot be negative" err &&
+		test_path_is_missing super6 || return 1
+	done
+'
+
 test_expect_success 'submodule update --quiet passes quietness to merge/rebase' '
 	(cd super &&
 	 test_commit -C rebasing message &&
-- 
2.56.0

