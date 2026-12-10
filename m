Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914535;
	b=wxwN8tcejJD0qsOm3AgFkWk+AIAOiJ/p2bGvWr1Gm9AjR6zsA44UUcHxRRFGsjv4Wz+v
	 giJCgvs0XX6hvcOmDAYx2uMVw5wVkz8MUdfAPg7Cj5xF0Wj17tTix77rCMEPfv7BCMTqO
	 cpH3T+9a935ktNtXJcGnIqV9dyabMNAYcOnBxOreigfz7ebEHAaqMvNdUyOc0+e7gqI0g
	 p9/VnVeXjraDMNleL6i0ymh2cyxKdYSxZqodK8izWlq0Q+JcMqKCIx/+sf55JRN7m8sSB
	 JBSmqjKqBUGqrE34B1kXo8kQdErmi+69ulSJDfl1BkrURbUeyf2F/xZSkQTDAVnwJeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qdv/zpBTAf+YXfJRBrld3DloMBKzg4tZ2BB9feiyiQg=;
	b=jUdWbQfRkKpP4TU1cScpEh7AVQPEZR1i6hEudgmuSs9upW0QOzpcC/DHB3Nsn75D9At9
	 P+0OnYt5OIbt8Xr+lO8E8aNUaF60Pv7QMWUuDCOTNlSAW/b7fVRQ9EeUEWjvwq0vQKnmm
	 WqYOoH7VmeIHj++9wugm24wRadGD9G0QBcO+D3GBGr5hFgYyOD/QPpRwNDuaihRfAgyDf
	 k0pmlmplu0JJKtQPxupaxKUK+m6YHIx3D0Ag5PYnt2+UQt81eV3bALZhJCNpo1QzYwoB5
	 ZpGfiyEdWOh+Qx8FC/0JBD2Cb6kBkCP+ii0N80cFAFHulXeSI+5RaIwLiZIMXzq7G+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK1cZaEf;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C75E606A32E
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C75E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK1cZaEf
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so3373912eec.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914535; x=1797519335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qdv/zpBTAf+YXfJRBrld3DloMBKzg4tZ2BB9feiyiQg=;
        b=fK1cZaEfzk2N/OeSlXzuoYdF0jg+ivOBn0WbdXhnKKXYImRUzVupNKPK0d/zQWJVGU
         vgeTm1drcWhgGVB4sL3uwMerI/sLhpW9f4ECLfG0SCLFnRMQXyioSsQ7FGQ6+90ao/k1
         cuEcWnQJEb6CuGFocPNLQkp6/bgpfrsmQVJCfyqLB+ZKeTWO6gHh++zolox+hxOXm6Dc
         h8EG1ZGydO1K1Zmg+4B2RLyNQoEP9tT+9Xa1XRtUD/E/WjTSWX0xCXmDMaL9sSlBLM9b
         JnoC4Ina8qz+RKID660hP8EwmtijNhZCapkFLDqHWjpd5d3VIoXde4z2ijuyrFtYeTeO
         iJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914535; x=1797519335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qdv/zpBTAf+YXfJRBrld3DloMBKzg4tZ2BB9feiyiQg=;
        b=cw7/TyxFIe83J5FV/+zzwoNdiPzhSBLrfFzLrvdNQTBcA4dTrG6pQg0xHa2OuXPYg7
         sxsSt0jJULN0VFCF0HHzfZ7X0x/lCa7bSGJmxrZPnyl50qGWcRsLyv4+zmK358A9Ao7M
         fT0iXUPAoliqfAgKcFGKrgwjWGvMhngYWAWKPNMn8+P37XdE9/teQ+sM/OPkUbpOAK77
         o8HCzx8v7tkBTTx7fmCHrheq8FIKgFrWbaeDDk9mLW6xl3ycV1JZxDpI8eZfSc66QhER
         O0x5ZEyyYLUPrfDXYKPk/EW0ud28FhI1pXsX9h34XafACXQmGDCAYJactIHjJj/UYtn7
         hgaQ==
X-Gm-Message-State: AB4q+uEGqEC48uYvHz+BQUjiBGeR3fdNhg0i9MPrNUzZG3Kbva/rQTS4
	h1EXQYEZerZpDXjBRJsn3wdDoGC1PF5wNQLhSd3Xd/HKkPIJNqE6bMmSs8KqrPgQ
X-Gm-Gg: AZFdTZdamzNIhRPNouxuP4KLKxjqJed8wLz8TMQX+j+eEybh9BMRpmvLnh6LCdHNioL
	OE66tiH5RCCEdUBrqbOm4nJ7qUcPyWfNN7jpioahG1dyhUZbW6ZrI3h4meh0J5fcP95roXMrzGH
	wEX+PRVeuSN+2NMyf5yGoXi10pCjrPmJuG6E0eyNlb3biyxMRuQSKlRpGJzLA83BNI5JW7plw6Q
	R8J8R2ruzKksZeZUnfqlfFamFfmQJK0tL+c6YVzkuURiYTtZ/ngd/0Y33l1F7Uzs/hbAgJXNhy1
	zTaqzcNuXOMe4vzNFYp02cmn4Z5HLNOj/AtCzJNg4h1pZX8dBuRCh1IazGChLyFybZzZqKaS1Nx
	bKmBUonNuEytjzrBk1dnQSgdcVcWDnZNpS1LYOLF0Rs7ns7Wm0IOIvUfkIWfgAlud5kgqRiabnA
	LIqqTvcPDlSxpFRMPNEWNwBYaGqK5yXLvhl/uyMGLQv1w93hzyF0AXxS588U3Kv+Z9sp3hjvQZu
	8+YhG/+sF7LRLIIEx7rpX4EEgNYHCAw57gBklXY5WyG/6SwMhy3/uZ24pDC3lDzK5G+357oWy1n
	bDPBb5PmwLVbm2SvHruzANhdxOzKOUs7bqHQwlm3Y/+wr+JtxQ==
X-Received: by 2002:a05:7300:c019:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-389bc62ebb2mr6424412eec.31.1796914534373;
        Thu, 10 Dec 2026 06:55:34 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm21835829eec.15.2026.12.10.06.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:34 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v2 5/5] fsmonitor: remember the watch of a pending rename on Linux
Date: Thu, 10 Dec 2026 20:24:54 +0530
Message-ID: <20261210145455.1460923-6-agab0323@gmail.com>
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

When a directory is renamed, the Linux listener gets an IN_MOVED_FROM
event and then an IN_MOVED_TO event with the same cookie.
add_dir_rename() finds the watch of the directory by its path, and
rename_dir() looks the watch up by the same path again when the
IN_MOVED_TO event arrives.

Usually the two events are consecutive, so both lookups find the same
watch. But inotify(7) does not promise that: when several processes
cause events, other events can come in between. If those change the
path of the watch (update_watch_path() does that), or add or remove
another watch under the same path (see the first commit of this
series), the second lookup can find no watch, or a different one.

Remember the watch descriptor in the pending rename instead of the
path, and look the watch up by it.

There is no test, as a test cannot make the kernel put other events
between the two halves of a rename.

Suggested-by: Nicolas Riebesel <nicolas@adamatec.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 compat/fsmonitor/fsm-listen-linux.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index e22d8e82a5..d2a7bc048f 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -37,7 +37,7 @@ struct rename_entry {
 	struct hashmap_entry ent;
 	time_t whence;
 	uint32_t cookie;
-	const char *dir;
+	int wd;
 };
 
 struct fsm_listen_data {
@@ -284,7 +284,7 @@ static void add_dir_rename(uint32_t cookie, const char *path,
 
 	/* add the pending rename to match against later */
 	CALLOC_ARRAY(re, 1);
-	re->dir = w->dir;
+	re->wd = w->wd;
 	re->cookie = w->cookie;
 	re->whence = time(NULL);
 	hashmap_entry_init(&re->ent, memhash(&re->cookie, sizeof(uint32_t)));
@@ -311,9 +311,9 @@ static int rename_dir(uint32_t cookie, const char *path,
 	hashmap_entry_init(&rek.ent, memhash(&rek.cookie, sizeof(uint32_t)));
 	re = hashmap_get_entry(&data->renames, &rek, ent, NULL);
 	if (re) {
-		k.dir = re->dir;
-		hashmap_entry_init(&k.ent, strhash(k.dir));
-		w = hashmap_get_entry(&data->revwatches, &k, ent, NULL);
+		k.wd = re->wd;
+		hashmap_entry_init(&k.ent, memhash(&k.wd, sizeof(int)));
+		w = hashmap_get_entry(&data->watches, &k, ent, NULL);
 		if (w) {
 			w->cookie = 0; /* rename handled */
 			remove_watch(w, data);
-- 
2.56.0

