Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849805;
	b=Q0b/vFsM+o0hxI4WkF34pbi/p6rZBtAbhIV5+TNM+kFSFfxRVzkQsJnP7enFVdajqJ1h
	 ftYJfI4ceoEFuycMbpurmrlBMLXT4XTXWYQf/XXlf0ElFNApLjNNFykGohVMZCOkUaQ7+
	 TMKhuC+BNkeiV4ShlS3Rtvus9B+2JWY/mdIp8ldh8ZJn0YeQafXrrt5Hh0kz+QMbgy9xh
	 c1nJuUZypMOTE2J8rCQQsjq151LG7zkxJeRUUWv7xVhg9TonseDnLx8oGCrSxWV6Nbkv5
	 J21krq6cNTkfhw4xpnvHdsYAsKmTpHHGKUj4u4FKCQL3TOcar0+Q8k+0CsnmHFvt8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kCZ3y8zeCcvlONQZ4/W5pL3I6ovmFK4+xBkRwvdanXc=;
	b=HdsXZ4eYNsTjr4xhQf9ZytbqUElGAlT8mZerZSHtfFmQ0+pgeKqpw9U/BzyEnv/JCZlo
	 ZjjWStimipEaND1F5qWFKn6PNcKcm41cKCp1oUBPK1DxsiT8qFbE6DOvdbRP58ell2OIh
	 1OKayFt1zudrGg3fFX38qC0bHxqcernUrJs19/FWsRfAJVgyNKqfYLyRsQyEOH42j9BYG
	 rK/nVbQ7o8pmFn0imFbSFVzubLVMjIDFRHyG337letaCG1LgxVUnzj/SlkjQZhoG3mQ5T
	 X4XpGIIDyqD/zi/J4aM5bUkaCAa34Qob6004mbiAm91NbkVjZ6rQaf9aEK73heQu++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LbdwO1Am;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA61606A32A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA61606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LbdwO1Am
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70b875f6f13so1242295eaf.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849804; x=1797454604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kCZ3y8zeCcvlONQZ4/W5pL3I6ovmFK4+xBkRwvdanXc=;
        b=LbdwO1AmRLat4JK+tXM8FFEsWSOw1BQO5Elbxv9LuWejd4LBpuxaiiJnyggbCYQlvK
         GRg2Ids0TqNWaQuONUODZS9eb0qthgfPyufldCLIt8SoNfI+uZZFkswVY5SQIe6x6mF3
         YT+WtneI6NCo6N2LHP2d30X6exRwUn6rtU3l2lwlpsYSwskA0eNhIcZgrwL4vpXpKuAk
         ejsz1crchPyFsRiOMGYRpZe79Rt7FATg1Vjzxw8Eti5MPsVXqj47Tv2HS7KtbPlKCEEN
         L6BK85Si/WznjIIasBU0abfR8SF0y95MqCbUpS7umjdfRFXIqv9J0TBg1hKsJm1EbEC7
         OLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849804; x=1797454604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kCZ3y8zeCcvlONQZ4/W5pL3I6ovmFK4+xBkRwvdanXc=;
        b=yLE8qdk69w1sh6NRglUmMGJZEkfm2m/cq+brOWQsfshdQC4dloMzHvaFUetb6yo+En
         XVwJg3WaxM7BAojm4jqGgbIUuUQAaOLAD0DdFfdxLy03b2QqyxRtxiuI6s6YHgF2IXHW
         ZrKj/sIIoUMdilRXYUhMKjQyvJCAoB0nPtRtyAhkY+TAO9gcEKQmvqYac46yAaHXOP+c
         9Q2spHLOkRMyTZ5BKO8MumX4oYH6hQGPuRXN2MY1I9lWGzvkfeNOcAUr3S0+K9mmPWsi
         hvHrnDk0aT2ipxIQWm89ZbYPr75gUzXs1iFtn6y4zlxCz8V9h5yYO9WcrBEMOFH9DVzV
         wyNQ==
X-Gm-Message-State: APuU4Z+1okF9AAMcL4ESdRRatAynKc9vu61M0X12rqJ4KCxHBSaeJiEH
	N5DNXZ/rfVyoHECRvr/3K1r6tzVPsk4LETdk7YyJs1PoOiBJm1s//zAm13STCw==
X-Gm-Gg: AZFdTZdOl5sTI8XkvfTx7p/j3ZINS5MkZcimmULsSLsDBDKurnmuQnWD8OElvpZemFZ
	k2TzZs0aMsPo0uqgbhNPa8cgLmlSAcVEzzEPy2rgaKeqyIVYGeM8sxbn5IrfbwIbLwIa2pqrWq9
	YmsEguM7txYNgZ1yZHa3XPou9NBqvi9BhHYh+goDsYAfKnVLcXwETU6RDRs7UNuIKg0Qi2sR1Kl
	st9zCWeUkLXNkGoIVr0DIbzTW+18zRT1VHPj7f+of4JVVYijZpF6XdZErAh206/BRJQHWRhqMsl
	4PFgD6iZqPTKc/n4OKYllmh41bADfZS1+cK5ntJp5FvVXCB29hCWM9tk6nfbWPVgZxTlJhoa/V4
	Xid2404miMjs0XSiGbvEzXAdxFkSi6YubGhWc7lHLWKz9aUq/L4GoGHkK9pzx+b3Wbohrk+NixF
	lnVRCWdm5sXWGICjbduJGsbBpGLCF5a8tGRPDjb0w3whE/0JgGU7Q1PhedO08XE7uKWo/EzZiWJ
	fH0waFwWVpdDZ5vF4YL7FnMSFUQpfEujv9r2ibfGwPUsuAY0EBWExFHNXUZ5WEJHS1xcYQVTIKo
	sAVhWUomXnYAuB1IoX8fJYgDEXpDDlM5MfRihogheSxjvMTX5aOn2HaealUqXnhSIBpVSvBnAs7
	q4TNOwnYqd7SCFKOXzgBiS7sfZ4Flvb1qUbE=
X-Received: by 2002:a05:6820:1c9a:b0:708:f388:af75 with SMTP id 006d021491bc7-71c29a29282mr3595539eaf.46.1796849804351;
        Wed, 09 Dec 2026 12:56:44 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:43 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 6/7] tmp-objdir: drop unused `tmp_objdir_discard_objects()`
Date: Wed,  9 Dec 2026 14:51:51 -0600
Message-ID: <6ece24026ce41e3b624f9c60aabe3628030cd968.1796848278.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796848278.git.jltobler@gmail.com>
References: <cover.1796848278.git.jltobler@gmail.com>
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

With the preceding commit, `tmp_objdir_discard_objects()` no longer has
any callers. Drop it.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 tmp-objdir.c | 5 -----
 tmp-objdir.h | 6 ------
 2 files changed, 11 deletions(-)

diff --git a/tmp-objdir.c b/tmp-objdir.c
index c3549c2e8d7b..159628101ae1 100644
--- a/tmp-objdir.c
+++ b/tmp-objdir.c
@@ -102,11 +102,6 @@ static void remove_tmp_objdir(void)
 	tmp_objdir_destroy(the_tmp_objdir);
 }
 
-void tmp_objdir_discard_objects(struct tmp_objdir *t)
-{
-	remove_dir_recursively(&t->path, REMOVE_DIR_KEEP_TOPLEVEL);
-}
-
 /*
  * These env_* functions are for setting up the child environment; the
  * "replace" variant overrides the value of any existing variable with that
diff --git a/tmp-objdir.h b/tmp-objdir.h
index 4ef6750a01ba..fccf636f1f14 100644
--- a/tmp-objdir.h
+++ b/tmp-objdir.h
@@ -51,10 +51,4 @@ int tmp_objdir_migrate(struct tmp_objdir *);
  */
 int tmp_objdir_destroy(struct tmp_objdir *);
 
-/*
- * Remove all objects from the temporary object directory, while leaving it
- * around so more objects can be added.
- */
-void tmp_objdir_discard_objects(struct tmp_objdir *);
-
 #endif /* TMP_OBJDIR_H */
-- 
2.56.0

