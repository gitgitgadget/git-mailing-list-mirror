Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973959;
	b=OhTVJSCkwxptOFsuaJXQqi1e36p8UztpW+UysQRen7a0NDmC3ZG2gOAT+h0TLYSHRTZ2
	 y/g/BrW214zMd/bwLFRG3Jv6eHSdkKv758/kSml39PRGTWZWmol7yhrUx7jmx/2a+vKjI
	 YxylwvVLsHJCNHVX/NOkNeykDHdO06vEmsZ5lSKFcowbqqoAZLr0F87FQiXHkjdm4bMkf
	 u49a2gImd7SknCwOp36032Eyf4jMp6UUalZFY6ZLCuHK4W3WWbVOczZqHn/DDTUIRmoY4
	 npQ2p4I7pYyLIVGfYF1dyBCiIkevDopkUraSFWXnxrpDc8r64HqAP1PVZBIccTe6E1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v0dQL3+6aCb1dXXFPG5/QzwgciuB3rPQ66Sxt4BKOJw=;
	b=1Dm0qYY/cczuQrWSlOGSW6Gg+7mLpCKuJEaJVSWkDiAhejb3AlizZ21FitqfmcrhQl2C
	 7FQtM4GzTr3EogPyDj5ghrxn9R0xuypvIPIbs0uaCPtyXaj0lsS0NKOsoJZ3V44FOYCCv
	 v7eU3skyVEi6EGgYtMlKsLcRbaqqMpYbFVPquyXRZsGo//jXmNSvZIp4ygpbV960yotGd
	 sJV/LPjWI02MZmEi61E2lgbi8b0ExrMA8gi9l9FMADuEt+T0d1Uc2QEoBbOTJongg6gNH
	 G1MhaWeM+o6yWCwK9qL1jPhHxD5uMLWQzOz9tlf8avBSu8gbU7Wg7hMPG5zzIzmn6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo2L6rRm;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE796606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE796606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo2L6rRm
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f717c964faso10669345ad.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 13:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973958; x=1798578758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0dQL3+6aCb1dXXFPG5/QzwgciuB3rPQ66Sxt4BKOJw=;
        b=vo2L6rRmKJBGluWb8S0DnZ380CyU4TKJFDjqVF6d5T4eKwrH7moSDhkLlIdQnOXfUC
         x66WJoebHa/6EmfL1SupeF4fomEQOSugOxPQHBb6A6O2wMNBtb1C/wOCyUbsPujQhABp
         UB4uBlXTqJFPSUVpPq9k/aLnY2mQa+yw4i+KUVs9FFSxwYfamJDO91rOlpreo/TI29/4
         mJNjr8vjrtXxwE0XE9+MGPqRxKlMmAlf1cdth6UZKmlV2OQY+OB4Zhf8mZ3mNJszA5G9
         MtPCcg5QRGtqCDk+ooxq06wjFj4kfIP36aXSJsMaPRJKTTFKz2+OvBeVJ7BWGC7BGPqP
         pv6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973958; x=1798578758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0dQL3+6aCb1dXXFPG5/QzwgciuB3rPQ66Sxt4BKOJw=;
        b=QdBeX4+XU2TYhI3OCZCHiOv2kRUVZ6rqSpTjEqItpVPgQz0hn9OHU0YArcpR8ZcfQO
         2mVh/FeZio0TDmaopKLY6/mehwGt9a34AHizPiJiFPjCXMZDqwkgWlU2WWHHB2NNer84
         h2aYrpqlac5h4ljIbgf1h261DgjIj+5Uq92t+HCq/5PZ92Xq+Y5d1I9En7fiBCPCEtXw
         ybacvGC2yERKvpoDEyBdydpLlfHZxvlYJ5hhENkcfm8clmP/toLHJIzUpnSSLYAEtznT
         spiGOCcoe/R8B30EjYZExs7GKMqp+c3Bu4/Vl5Y5fden0KgqLVjVS+2YjEBykk/5F89b
         6mYQ==
X-Gm-Message-State: AB4q+uEyfQRLLHuUsPSAHdT5Lq0m3L+2OWBl271s9XaeJ3Cih1bWO0/l
	w1RaKgQyDA1VqDqpKAwAiBPY0ahR9SzD6AEL6ksJnpehd7MG1g3qBug8zPul6a6Z
X-Gm-Gg: AZFdTZdSnktSifIL+76U4T7Bq9xLQ/hOM1KRBGhV+q7I0INeOGxqDKOLt0gk7KjrVKv
	a/L/OUzHdJs0/uInisQSfxY9L2Jy1LpfZCkisNXy5pPfgg+CDTK3T07A2dJdppZSIlsHLCCHZZu
	AegrgtdoJdW6L8aOOO/qanKEpFexbAGLcz0oCZY1OWacz6mVUnoj2TV6rQOfZOwU4xpdjRzmPLR
	Dc/LLxkqdv4J9Az90/dWvNHDKTtEBpkTGNxAqrB4GUiYdeb4EKE2wsOzCRuMzhwtYaDSMkbiBHB
	zFZ5GK6giVKQtkI4Q8pUL6mhQtJ/DIA7j+WzQ5SqudY94SXM/VEPA1VfTyRqmpioZG7CciLhD6y
	u82oMPfPQY5XlQhvLbLoMWhGzYo+pDjtp/TczlrrMvcvw4c+KmlEfPDv8iq3VVcq2GZNjBwcT19
	3NPBQnHmqcmHwPk+QhsOrOgj/oE/w3n4A64Vi41xT41D6U8UfQMT0osOCORz0NZv+FUUpBWfVJi
	2f39vaSCPHu5jXLKU9Vg/6NWlfv+Ur8Jiqfu6+9qspKf+Lx/QopTlSGTJhkE5e1+SH/jyUD9e2n
	C86iyxBoQAkdJ8HftwkPypX9aNTnwUGRy4weUcDoX3crNCV1nkY=
X-Received: by 2002:a17:903:3708:b0:2e4:b112:14d with SMTP id d9443c01a7336-2f772383b46mr30485025ad.54.1797973957932;
        Tue, 22 Dec 2026 13:12:37 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm4808395ad.32.2026.12.22.13.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:12:37 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v3 3/5] fsmonitor: watch directories moved into the worktree on Linux
Date: Wed, 23 Dec 2026 02:40:38 +0530
Message-ID: <20261222211040.159899-4-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222211040.159899-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261222211040.159899-1-agab0323@gmail.com>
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
2.56.1

