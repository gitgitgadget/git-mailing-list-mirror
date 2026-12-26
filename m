Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262718;
	b=IEEloKypkx2JiBePqpIIkLqEvPVlnvPeSXG1PtIfyT8PO+C3xpk0mWp0N21JfXWUZDyl
	 DD0LRAMVqv9C4gyEM92JsXT6Kv/ABLQPJV2qCvOVfGHd0fPjhQ4ajeWjpNhHYTQ1bHpkY
	 +vJbK3jL768eSMukpL9Ecu2d1tMnm4zI0+8sX8JRMRKD4BBisEcoadGkxJVZFq+B17KcL
	 ljQ7Qturpy25KYT5/V4UdB5Miocb+CnO+q4zMvgm1HramYeToBpLk9tlBeiuutRS4ibQd
	 +opXuwgmKqRZwU2/+56ADiBi4weyza731+CHjZkVPnru++advotXn8xZkibofao1tVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=0AyLxg6F0w2Ii2ad4si/0HNX/Xtjl0fftRqFiHyK+gI=;
	b=ekABHOYDJ/YivpsTvwQc/rJKIrrUlCgZ1Q+7dlwmaPnOSZgsZNZsX6szDV4I0IAa1zpC
	 Gw18FQCXW/sU9BppjzUwC3JDt6Ym+yWdI4cgEgXdQI/hU5qKlQzC2HRdRWBpsHc591b7e
	 VX6kdd7TCQOg7vS6ojZbRe1/Gzyj6bXkT4eOXjSzz4sttf5we9qqXSr02WGIpmfg9VEMg
	 3wfv/LZpJJr5od10NxnFaEJZoCEAiVSuPpUtrM2bB6lVj84FYINDQpD13QIes0Ab0VeLh
	 iggVRQmG925dMDkCu/ISnQKwtJ+ptCMibqJm3ttvzuc4f7cjkWFYxYVgjfkJ6op72JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PS3PXKjP;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A89B606A326
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 05:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A89B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PS3PXKjP
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so5167113eec.1
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 21:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262717; x=1798867517; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0AyLxg6F0w2Ii2ad4si/0HNX/Xtjl0fftRqFiHyK+gI=;
        b=PS3PXKjPV7fjVlAGKGlEhYmYzPfQ9FFh4GDrZ7EZuNnDbWqUUOAKtHCYIL1eUQ5CrQ
         i2sQlXAp2hetTww9UbBnUvvqBfK+1AVKwBjcjwcXZqGhh8SdZJvicnCf1wRwANZp6SbZ
         gpVw2mnE/mOlMa3NhI6ZdWjnVmiNs0hMxY4CsAwZfljfZLLAfZ/OZpUrGAoVe4jSiCcn
         7nySfA261SV4yFupGYxacA8qTblRP715a+Cj0IU2VmcJYtMKVsDsbmqUG7G8a/RFEUjc
         2cHXBf8dF8WcsRzTNc6BKZvA8pJC+Q1b6GlzRErzM2zxig29bvdru1bCGJ3AwT74jTEy
         FzkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262717; x=1798867517;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0AyLxg6F0w2Ii2ad4si/0HNX/Xtjl0fftRqFiHyK+gI=;
        b=Tcd9ojo79n9Bg0TGKy+JjMPs3qQz0Qj145xdHs1MQRTPNheMRDhEq4nKR23IV43LGg
         ZxKG+c2eUynZ2HSsc5qxB1z9LEYaz9w6Q9jVZIlllwLGHVcuCWt7TYdF3UozGw7zmok5
         OpWAQ4GVb1b8CQBdwkIv7zvsBarPLp+dXKeQtn8JMGdg9but5Th3x6GITopwkxmdyc/o
         yO+NIrOfI4cDHbC5KcqF+QBUdzn+Ka20VcTg/liZPUZDcpHJWzw1A3Twur+gFOLHHcvC
         PboHkHSuIFwuATA4GDke0v+PbLRJjTKpf4Cv70tjd/7dywbADao56mSYiFGGC7Ea79uQ
         dsow==
X-Gm-Message-State: AB4q+uEbeNXJ8PYdGBdad3hJp0B0srSStqqNdEVlHF0q0qtsQEOhK/Ug
	ZGtzR6zOsjxG4fGvEsxFkwY9ltTH1FRR6cStWcJTiwkZ+HRSMWrP+iqr1CIyPbFn
X-Gm-Gg: AZFdTZepAAA5WRTzFTAm9LLM8SO3LqHk2Tk6qbBTo3rKUb5uzpyeRtwD4th73JvriAt
	mNLGXCql6QOBpdq91B7xGJYCaY+QZVwAxGZI8M+tgZOnbSSsELrOX6+Y8xnnpDUmypwbRHSaWte
	LcmhlxZ6BeQOscTJEfG4+/caztVsdf5YDjPnxPmoPveM6vIzJvTaUsjg7DvfXMLoZjthOkcVsYi
	95x54tdIe+b68RwyqN7ufSBy2Uhvno2UXdRoO7K6yQ5hA/wrvXZu9Uu19tzDFoMwT57FHDoaqcg
	S21hnXFRBBRQaau394i6oCgTjwOqQtjk/AUd0foKFeO/60UAjNBTuPps+VKSg038z8da/MRMPQH
	M9E9fwI4OcACX3QUw6bdVv1yWwkAGzaX4XGN73FeCd5prdVRW25RvMeoVFEHZLy8RmkLw/Tvuob
	xf4UtCfqXkNSzojRW/YYIW6KOxWnKCPj95PQuTn+/WlDrwpY0YE9pMDnybxvdtMdVta0TSDHMtM
	m6Rb8073lG0ELxgT7fgtXLCzph4uI0kDtL2IV8PPiC9PiVgOBfvCRFkFrse6QyPV1uIfF89hV9j
	DdydSsfeviMoLzHbf3NTGmXgFE/eSbm2fgSts+uzr3yil6Hv+UiX8N0R3WRQpoJ7Thmx3W0K
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr17860610eec.2.1798262717317;
        Fri, 25 Dec 2026 21:25:17 -0800 (PST)
Received: from [127.0.0.1] ([52.148.3.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm30334609eec.28.2026.12.25.21.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:25:16 -0800 (PST)
Message-Id: <e0f7542d3437d9a09bbfbc8ddc4a733ab731bc71.1798262712.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.v2.git.1798262712.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
	<pull.2396.v2.git.1798262712.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 05:25:12 +0000
Subject: [PATCH v2 3/3] fsmonitor--daemon: use Q_() for the stop timeout
 message
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Sumit Kumar <sumitkanpur2005@gmail.com>,
    Sumit Kumar <sumitkanpur2005@gmail.com>

From: Sumit Kumar <sumitkanpur2005@gmail.com>

The message "daemon did not stop within %d seconds" is marked for
translation with a plain _(), which gives translators a single
form for every count.

Use Q_() so translators can provide the forms their language
needs.

Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
---
 builtin/fsmonitor--daemon.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/builtin/fsmonitor--daemon.c b/builtin/fsmonitor--daemon.c
index 4161dd8282..9dc453142c 100644
--- a/builtin/fsmonitor--daemon.c
+++ b/builtin/fsmonitor--daemon.c
@@ -102,7 +102,9 @@ static int do_as_client__send_stop(void)
 		if (elapsed_ms >= max_wait_ms) {
 			trace2_region_leave("fsm_client",
 					    "polling-for-daemon-exit", NULL);
-			return error(_("daemon did not stop within %d seconds"),
+			return error(Q_("daemon did not stop within %d second",
+					"daemon did not stop within %d seconds",
+					max_wait_ms / 1000),
 				     max_wait_ms / 1000);
 		}
 		sleep_millisec(50);
-- 
gitgitgadget
