Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322231;
	b=bHrYux0oEisiXl1MsCEruV27xHw8I+SC0u3ILEjt1Y+x7Mfo39SG0qDREyCKxxMy+npw
	 3zlnwdEAE2adfHiXxQAb78LwVTY5ZyB04F1js4IpPB6MhqFlarCGI5BZDIKIikABXL1Cy
	 P+NWZHb0yoXg58mnGsm82jb5hktfGS875BZ+B7Lr2WclZ2bKGDRKfynpA4WOdJgudgh1r
	 r+f6Cdv1Qm7Mrs9Q/qRIRGJkgmpNd2q7OLIRijGRQvgZAYDZAHKbW+bbZcSAFrWOKhZaa
	 7MxHM6vSIOPhNak8KSr6aNZL1Docvi93Jmck4rVFSKvqdZ0+QoS2UwmqZmmlXYMv3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0mBnhZ7IDp212G+KNMBK+MTMsmpVQMLpJx4Ycirjm0M=;
	b=cMjVzBF6Mkp+waq5i2M4QZuv0pgM58VKfBef+lXsm6vClyYFfc7BPo0PjAxv8ut5er7A
	 +6/sJo0r5rGg2iJ0cgnkslmObiPoQmosvpPXwSPAcP2SujMGgLIbdYcfnYiGJHIGI2NaV
	 O6bRj/6NIs1jQ8qmXR35aDIe+o+m75QAzDb53yfX9rCLD7XJxaD+95kFo5lYmokbDXhFg
	 VkiEUQUw7+QfKTjulDj58oE6/yyKGf/0DqfcmWnlygaNbyaGNQY3fO4+7f0v0xIesBts/
	 1cJ7g1uW4sec0hqQDhqQevujZtHdHTx7SypjjqST0Wy67z+k0BpWsq8eMSqUivYkT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mc2zsqWd;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CF8606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mc2zsqWd
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso192733a12.3
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322230; x=1797927030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mBnhZ7IDp212G+KNMBK+MTMsmpVQMLpJx4Ycirjm0M=;
        b=Mc2zsqWdExxV0eXL+B3geBPPvoXjBsXwV3w7ZrbiRCFdxAUsDIb4yWT/kv78pk0NfL
         e0tubjCLSOVxV4PvR23DSSu1eWg52f53hxMpKXy8gcJk07rNLyybfimpQvisBFRULceK
         XCj8xMEF73/cfdHZT8TtSwWJXzSk5ssiN0W+HyVRqKILcUTxtz94+eaTpZi+15S30o4Y
         wfLax27V+OYT6Tcc+pnXAn5eXYv65bEBSvwQ4VGU/mAPdCenjmWsMDM8fZpw2na85pO9
         wGbNZDxJMXVO6XSRsqqQdlYACRVeoBolTqKi7CE+yYCfNN7fYW/zkmyhMZshMEuewHZd
         YHoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322230; x=1797927030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0mBnhZ7IDp212G+KNMBK+MTMsmpVQMLpJx4Ycirjm0M=;
        b=hP8bNKf6c+EhMldrklCbjNrTeFeviTVxsDu33DJz1zrWPkd39GzVV9UNJUCErjCEy/
         WgbQo71rhZ5qBDVVIz4MudFeugXFdF9oTgULC4PiieIKQ4KP67gfZHz7/M6rszifuzCy
         0Q9nh9vL0WYlvx9A22avBCl0XAIOqquB/0ur196UgI+UJUU8CRaBtVdY1jEEkSh1hPH3
         M8vPNok8a6v+L91aqbXVSrbrP2lVVKqton2yldXGVdCwSdqrR1qUcIqX4C7N10H0Or1Q
         izfTqCyolE42XFSbi+3j38qTqx9TaBPOV5pgSvdJVCQb0lSd3JINi5M3cv246OCQBeYF
         iArQ==
X-Gm-Message-State: APuU4Z/muKLVCNi+yhwq92F+y44V/Cm21Tuv51+pHHXxg4hi2rr3AUQP
	e7v4xcC6n9Xx7R4z+FyZYFI1ULhLkSa8N1JEb2KZuoBcY/7ITZrUa8Sax1jmBRZw
X-Gm-Gg: AZFdTZcTrvuF9OdR0LvHdeZ+cUKFuZMb3EHvTBp0gMNY2r+UjRiP57d7X2Gzb8ZyQAG
	f4hBTC4QqXyQGD1dR93KcYbDPQswV1IBttMvcQbkz0jJnhiUNAqZ+4zaRAVhDw1F9LRL/I0GPHX
	MzHVnBad93nlN9r/Ri/MM6rogtrKIJsaOQoizSH8a9+ya5epn7aN8b1cuH02SwTRAZ2P02aASIo
	35usGj+jFuk40X9UaKVkxWWrHtPm0Sj3wsbE/6BXeJQbK2WwDOh+6nG/sKplqlIwLjMNVYUCHeS
	C81pFTUSfyQqOPUOV96xnzb84MAVdMac5SL17pwpqphFE33FlrRZDGg5RMzanfZFephYXT3/CNm
	S530s6RUoAvpaWzaVNd7jlaGFAyEa2FKeCK/x4Ap5k9eweiVr/x3IU1yWyidZ7J2J/Ihy4OPwTk
	XVHD54ZcwuE1uE2PmX/lZ9bxrf/D6pPqKjSLfkdLXgVwLCOHfrX7CEYzRnwxHkXp6X4nHzZ4Wr7
	5FWVBtteQZMRM84OzJ4jYLRVdxaSTEm6uuprP939/TPtKJ18RRNpSDO5eflaEldSnM/2zO9zdhP
	LWe4zTzvBWhfHF/cCgw5gLI8FHnbqbsCQfSUq8FwjIgzY9gfkw==
X-Received: by 2002:a17:902:ea10:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f4a92d7da0mr68818845ad.40.1797322230235;
        Tue, 15 Dec 2026 00:10:30 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm11850075ad.47.2026.12.15.00.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:10:29 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v4 2/4] clone: reject a negative --jobs before cloning
Date: Tue, 15 Dec 2026 13:39:59 +0530
Message-ID: <20261215081001.838503-3-agab0323@gmail.com>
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

"git clone --recurse-submodules" uses -1 as the unset sentinel for
--jobs, so --jobs=-1 is silently ignored and other negative values
fail in "git submodule update" only after cloning the superproject.

Parse --jobs with OPT__JOBS() to reject negative values (and unit
suffixes) up front and make --no-jobs mean one job instead of passing
--jobs=0 (one job per CPU).  Document --no-jobs in git-clone(1).

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 Documentation/git-clone.adoc |  5 ++++-
 builtin/clone.c              |  4 ++--
 t/t7406-submodule-update.sh  | 17 +++++++++++++++++
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/Documentation/git-clone.adoc b/Documentation/git-clone.adoc
index eba60b8333..7a5727e0b1 100644
--- a/Documentation/git-clone.adoc
+++ b/Documentation/git-clone.adoc
@@ -15,7 +15,8 @@ git clone [--template=<template-directory>]
 	  [--dissociate] [--separate-git-dir <git-dir>]
 	  [--depth <depth>] [--[no-]single-branch] [--[no-]tags]
 	  [--recurse-submodules[=<pathspec>]] [--[no-]shallow-submodules]
-	  [--[no-]remote-submodules] [--jobs <n>] [--sparse] [--[no-]reject-shallow]
+	  [--[no-]remote-submodules] [--no-jobs | --jobs <n>]
+	  [--sparse] [--[no-]reject-shallow]
 	  [--filter=<filter-spec> [--also-filter-submodules]] [--] <repository>
 	  [<directory>]
 
@@ -373,9 +374,11 @@ repository uses a non-default object storage.
 
 `-j<n>`::
 `--jobs=<n>`::
+`--no-jobs`::
 	The number of submodules fetched at the same time.
 	Defaults to the `submodule.fetchJobs` option.
 	A value of 0 will use some reasonable default.
+	`--no-jobs` is the same as `--jobs=1`.
 
 _<repository>_::
 	The (possibly remote) _<repository>_ to clone from.  See the
diff --git a/builtin/clone.c b/builtin/clone.c
index 4b9929b980..b4d45e1110 100644
--- a/builtin/clone.c
+++ b/builtin/clone.c
@@ -999,8 +999,8 @@ int cmd_clone(int argc,
 			.defval = (intptr_t)".",
 		},
 		OPT_ALIAS(0, "recursive", "recurse-submodules"),
-		OPT_INTEGER('j', "jobs", &max_jobs,
-			    N_("number of submodules cloned in parallel")),
+		OPT__JOBS('j', &max_jobs,
+			  N_("number of submodules cloned in parallel")),
 		OPT_STRING(0, "template", &option_template, N_("template-directory"),
 			   N_("directory from which templates will be used")),
 		OPT_STRING_LIST(0, "reference", &option_required_reference, N_("repo"),
diff --git a/t/t7406-submodule-update.sh b/t/t7406-submodule-update.sh
index 2b5551044a..be221d0985 100755
--- a/t/t7406-submodule-update.sh
+++ b/t/t7406-submodule-update.sh
@@ -1116,6 +1116,23 @@ test_expect_success 'git clone --recurse-submodules --jobs 0 uses the number of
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
+test_expect_success 'git clone --recurse-submodules --no-jobs uses one job' '
+	test_when_finished "rm -rf super7 trace-jobs.out" &&
+	GIT_TRACE="$(pwd)/trace-jobs.out" \
+		git -c submodule.fetchJobs=4 clone --recurse-submodules --no-jobs . super7 &&
+	test_grep "up to 1 tasks" trace-jobs.out
+'
+
 test_expect_success 'submodule update --quiet passes quietness to merge/rebase' '
 	(cd super &&
 	 test_commit -C rebasing message &&
-- 
2.56.0

