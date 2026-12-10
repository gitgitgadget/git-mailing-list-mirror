Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914527;
	b=StFkMOx24/4w4Arcffgs5bOiIWPwY9/HvtADmPrhGYPR0OqB+WdVvJop/XXnwpUXsPD2
	 1w27HPWRDoZJuIB6ckSsjqK9a64kd/1nTvdQDSCl/qXmmJmiH6iIZhpQ/z5Yl4EOQNlfu
	 gsPhhqM8g37kqx5fWS9ybufHnEUm/3J3jYrEbOr3u1y3v9S+9Fu6KqtYizwm//8IZZI56
	 qG98XW4fgSs1IGj6zDPyfwWZlyaIkN0xq/QtgmvDKjp0zCF/MfFv0naIE7xJbWqn+CvKe
	 9Pe7g9O/9L+ZAda+prD25D/1frVtJTWcomQaXF/L5RB5u22z6D/y+uAwItvBBhbRhAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vZBA7teCCGSZYAT83p6IbXi9YWDWntutw7WOQ8zGqnQ=;
	b=0Y9uhOGYwYLlGuSPRaueWyF/E/ZPIuZao3G2Pl27MDdDtMY2l1jpomBV5vXpCrLZGKjt
	 JjwSgeb9r14i66RF7tWMNokoh23m0zbjzBloQa3oJ0JGIzDI+SdOVYpZmCoa40PGBXYnS
	 1VyglX29nhHaGFrbMPwnOA4+obvpdUNrPt6VNAGJFMN0890UAFuceH6YaRIVjjfpy39I/
	 E3EkQZMC8mlEQfNrcagTyFIfJbRZVucntYROuLxZh+IiLWoLPwYe2EZlh6RctKT/rlfwE
	 zUKPplppj27v39oyHjQiBHLTd2GRLSGZVxAhqTG5EpYjWEOxYRoPKuJ3Xh/nLs6Qx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFMMuSJr;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA08606A329
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA08606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFMMuSJr
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1826268c88.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914526; x=1797519326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZBA7teCCGSZYAT83p6IbXi9YWDWntutw7WOQ8zGqnQ=;
        b=iFMMuSJrpPOv9SIBq1qV0w6jjv7Mi8E1wRymxhMfUwyF/zuOLOGbgxNoLMW97CfqJ9
         dmNG19fzE78qD9pXnetEqwscFNSwTuyUlpFc6ETT5ipg0hvGGRAGEc2nlH6fOz956yOB
         r4fkyiOLgCQ8b9FP5f0JzESrdx82/5nyZ88RDZovez/Q3t2erxPy0tAxFV3k9CzvvoRk
         ZLigOTCmWfxp1c+L6jYJI3geLfp+XGRottk42oTZvZlUYqzdmNh8FYgISox1mCeTTt5N
         DdTlDfdTQJlRtNJhZZ3TM6iQ00RnejC3K4q4wb+vNmtqWiihz4ZBfuyRzf95egJNOmH5
         a7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914526; x=1797519326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vZBA7teCCGSZYAT83p6IbXi9YWDWntutw7WOQ8zGqnQ=;
        b=09tBHSgFzd5q2OkIk+KZigun5Io2tvjPuxBPXH/s2jxW6g0mbi4EcF0sLYsRRsEunc
         vbnBdXrxZxRZ+D31tGhRPkMN15bkzW7Me2eu1DQctZOqlW0C42a5fNPmxTK/DXxYsQfb
         xrWxWr6rkDazhQdFBscbbKijETdvv4kiF89Lrx4/X8IheYNQXAqPIme2ry/Zvz5c8yxz
         CKtzlmHN93rhVU4N32X1fecFCSe23q7JNoHPJNza8lqS78qUj7KPTXzzsP0+SWRsCcyX
         sM05jn83lrh+/d7rdruyJVO881ICQSvi4q24JnbgBlm34XHWplUv2wMuvjHl2d9oWukb
         wxjQ==
X-Gm-Message-State: APuU4Z/OK9lZAy2nOhxfBC2zm2UIEZ8fLctxyffXx5ghJ1jPcoWBF2BE
	ysXIjU0c8yeGzSlL6mcCfpDSLO+ghfq7Tdp4z2TcsgZZ9eT8D/1FZ1YbazX4DOB1
X-Gm-Gg: AZFdTZd8ujTgSAky5tCplyYT1lXoFsYMCgTSKybJG/YQtmscVi0CNpon7YOZBWLVVW2
	YR1UWn7Z8uTuhmnJMw6JJ9DJJzWmKvCu4g3UptdNMlxCOEw1Ch2KjNxSzXbfcWdstrd0V4aQFSH
	Q2gVIiFeEh5U8UMNu6ISNcey7+b9kw1GHPXu1lX3SLK1STvZC6kyv5dN7Qdn+AhnfRb88/Bpn+9
	1qelwf0D9yrg6sCyqxRTBo7jdgTw5+WbY+XZtd7jaGEQjOsOQ81a5XAdHm44ZVvujzTPIPlO/gs
	M7W3HCdb3ga/1QktwvvOQXIiV6Icp+xHltMzcJy9F3w4uO4ECGQqZ1xtJXvSJtr/60QjDxRopYb
	z7vq4z5H+neMco7i1NmPQ/XjkwMA8vC03vOTHmLl0SDi64gUYeB9JBzmztekB6vhNi/E5AM87qc
	zGreK8OMZ+0u2KHDSI6WE/q0P3HR75tfWbuHMK7z4SIenzMn8tp0i2XkCoa21Cbf3CnNUkFj3ef
	A43pHQib76T8lM5S8yUm3yQiK24i5Eljtu73xZXv1OJksL6PVzBUQRWAvT8y0L0RBvtQ8buMZ/a
	AaDN3fh+GN7k9vJk0ZRlGfz6J0yTW64E9xKe8kC9aXYn7bGblQ==
X-Received: by 2002:a05:701a:c9dd:20b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b5fe87b43bmr4890104c88.10.1796914526409;
        Thu, 10 Dec 2026 06:55:26 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm21835829eec.15.2026.12.10.06.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:26 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v2 3/5] fsmonitor: watch directories moved into the worktree on Linux
Date: Thu, 10 Dec 2026 20:24:52 +0530
Message-ID: <20261210145455.1460923-4-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210145455.1460923-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261210145455.1460923-1-agab0323@gmail.com>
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

A directory moved into the worktree from outside arrives as an
IN_MOVED_TO event without a matching IN_MOVED_FROM. rename_dir() then
only logs "no matching cookie", and while register_inotify() adds
watches for the subdirectories, nothing adds one for the directory
itself. Changes to files directly in it are never reported, so "git
status" does not show them, and according to the report [1], "git
checkout" and "git rm" do not notice them either and can discard them.

Add the watch in that case, too.

[1] https://lore.kernel.org/git/CAG_kaUYEjQhiPMatcPXr00q3oO77BM2Mu7KUZyP0aSGGwKTsJA@mail.gmail.com/

Reported-by: John Mellor <johnme@google.com>
Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 compat/fsmonitor/fsm-listen-linux.c |  3 +++
 t/t7527-builtin-fsmonitor.sh        | 13 +++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index 7b01a95cb7..8a76696954 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -329,6 +329,9 @@ static void rename_dir(uint32_t cookie, const char *path,
 		/* Directory was moved from outside the watch tree */
 		trace_printf_key(&trace_fsmonitor,
 				 "no matching cookie for rename to '%s'", path);
+		if (add_watch(path, data))
+			trace_printf_key(&trace_fsmonitor,
+					 "failed to add watch for '%s'", path);
 	}
 }
 
diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
index f55d2b7efb..f1c37fd18c 100755
--- a/t/t7527-builtin-fsmonitor.sh
+++ b/t/t7527-builtin-fsmonitor.sh
@@ -1506,4 +1506,17 @@ test_expect_success 'edits below a renamed directory are reported' '
 	check_fsmonitor_status below
 '
 
+test_expect_success 'edits in a directory moved in from outside are seen' '
+	test_when_finished "stop_daemon_delete_repo into && rm -rf outside" &&
+	start_watching into &&
+	mkdir -p outside/pkg/sub &&
+	echo a >outside/pkg/top &&
+	echo a >outside/pkg/sub/file &&
+	mv outside/pkg into/pkg &&
+	git -C into add pkg &&
+	git -C into commit -q -m add &&
+	echo b >>into/pkg/top &&
+	check_fsmonitor_status into
+'
+
 test_done
-- 
2.56.0

