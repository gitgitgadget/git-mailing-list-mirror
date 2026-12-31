Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703669;
	b=YtjmMi7j7ILPNUCrnQpjVyiVJTFmMd6fTY5Vbgx2gsmBjuF7Fivd3ZNbAmopC5kTCFSy
	 aTxvAmYdXA385tObWg6urQ2xmHiiN3tlCyPeQN/g17euoHYTLpa7q6dQiKsRHU6Dv32Vg
	 y+2RcRnNkd6+7cPDYyTeeRFJuKtcnqCeZx0oZha0SREsAOVS63yQT/T+JGHVibrxmGJtR
	 WxSSM6IGHQ6QxejNwFVO/Nag7ytGnv0Dlm8qrunNHeAHmE6qsOJmYLOf4gTUyOHtK1vSF
	 99B5KdkSQ86gNiy/Qief/Flxr+9gNKA+GzJHUwwH8DvMf6UNoBFlZ3myAfmPN+eHNeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703669;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IiMhMr21LjlQ18TGTYred0sFXsBOvptHhvCv86aJEsw=;
	b=Ti1k3TWm0Y3xCyfY5EUvRRggOfJNNBa4WdLnlvNpQqYmHhDZEYpqTAihev+WlC6N1uz9
	 BkDfq5R5efjfHEy5tm8mmkLG29PS43KRGrwlfmXf/N8GTkiD+KZrVX3UG39Lg/z0YOZl+
	 +bPnJSHuiWA68V80dOd74Y7Ll8+ko5R3YPNoRqOc5ag0oBEj6jU4nzOuonnHWadHphcpR
	 PJ3k8xW8SO/a+3mcajjrFsTC3auhwBayCIa9IUvKoUYw9KciGzsDncXaoBNfTNLf64bCn
	 tpRhlhLiLMosvXLuF7RF4s2QMr0z1omd+sbTemwIXShVkKqIF+n3G7dyuww+hAmBrhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aigeus.net;
	spf=pass smtp.mailfrom=aigeus.net;
	dkim=pass header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=JyBpnusY;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0182606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 07:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0182606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aigeus.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aigeus.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aigeus.net header.i=@aigeus.net header.a=rsa-sha256 header.s=protonmail2 header.b=JyBpnusY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aigeus.net;
	s=protonmail2; t=1798703666; x=1798962866;
	bh=IiMhMr21LjlQ18TGTYred0sFXsBOvptHhvCv86aJEsw=;
	h=From:To:Subject:Date:Message-ID:From:To:Cc:Date:Subject:Reply-To:
	 Feedback-ID:Message-ID:BIMI-Selector;
	b=JyBpnusYSWkIky1NEFAbZNaYXK+D+bhGwbQERwGB/hU2msx7YUTI0LtB4qIR7LE6j
	 cRDiWEh0LX2Lo5TxjDaaep2O7LdcOYllzVQ6Nsvtgs9K4+5r0EfYuUv66Rhxxe8QL8
	 k3GNJZq8LYvF2d8m5bMHDHYtTBnqYHGRHOz/fOxruozWav0z2xLxKruFKTunmoprAY
	 6x2AceBT1dCokmoPk8nIOVCFLKfKBULIwpOJAYl0/k55FKGWwibv6DlV2Qdn3sfIQm
	 8wPutfOiVs5EfHBp2eC95ymlgVqJvJilsvb/PbJ0TjPsOxggKXMdIV9h5kZ4kZc7xG
	 eW8Q/quHtvKBg==
X-Pm-Submission-Id: 4k0K345bnMz2ScNb
From: "Aigeus" <info@aigeus.net>
To: git@vger.kernel.org
Subject: [PATCH] date: fall back to epoch for pre-epoch local dates
Date: Thu, 31 Dec 2026 10:54:09 +0300
Message-ID: <20261231105409.6156072f2548@aigeus.net>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A commit object may record a positive timestamp with a negative timezone
offset whose local time lies before the Unix epoch, e.g. "300 -0700".
gm_time_t() dies on such a value, so

    git log
    git branch --sort=-committerdate
    git for-each-ref --sort=-committerdate

abort with "fatal: Timestamp before Unix epoch: 300 -0700".  The ref
sorting formats the commit date even when the output does not ask for a
date, so a repository containing one such commit cannot list its refs.
A Gitea pull mirror ran into this (go-gitea/gitea#40892) and worked
around it by sorting on :unix.

show_date() already falls back to the epoch when time_to_tm() returns
NULL.  Move the pre-epoch check from gm_time_t() into time_to_tm() and
return NULL there, so the same fallback applies to a negative offset
that pushes the local date before the epoch.  Other date formats and
the date_overflows() aborts are unchanged.

Add check_show tests for "300 -0700" in t/t0006-date.sh.

Signed-off-by: Aigeus <info@aigeus.net>
---
 date.c          | 19 ++++++++++++++++---
 t/t0006-date.sh |  2 ++
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/date.c b/date.c
index 7d7675059b..2d04428209 100644
--- a/date.c
+++ b/date.c
@@ -67,8 +67,7 @@ static time_t gm_time_t(timestamp_t time, int tz)
 		if (unsigned_add_overflows(time, minutes * 60))
 			die("Timestamp+tz too large: %"PRItime" +%04d",
 			    time, tz);
-	} else if (time < -minutes * 60)
-		die("Timestamp before Unix epoch: %"PRItime" %04d", time, tz);
+	}
 	time += minutes * 60;
 	if (date_overflows(time))
 		die("Timestamp too large for this system: %"PRItime, time);
@@ -82,7 +81,21 @@ static time_t gm_time_t(timestamp_t time, int tz)
  */
 static struct tm *time_to_tm(timestamp_t time, int tz, struct tm *tm)
 {
-	time_t t = gm_time_t(time, tz);
+	int minutes = tz_to_minutes(tz);
+	time_t t;
+
+	/*
+	 * A positive timestamp can fall before the Unix epoch once its
+	 * timezone offset is applied (e.g. "300 -0700").  gmtime_r()
+	 * cannot represent that on every platform, and dying here would
+	 * abort the whole command for a valid commit date.  Signal
+	 * failure so that the caller falls back to the epoch, just like
+	 * it does when gmtime_r() itself fails.
+	 */
+	if (minutes < 0 && time < (timestamp_t)(-minutes) * 60)
+		return NULL;
+
+	t = gm_time_t(time, tz);
 	return gmtime_r(&t, tm);
 }
 
diff --git a/t/t0006-date.sh b/t/t0006-date.sh
index 2a33aaa327..6ef1799519 100755
--- a/t/t0006-date.sh
+++ b/t/t0006-date.sh
@@ -54,6 +54,8 @@ check_show iso8601-strict "$(echo "$TIME" | sed 's/+0200$/+0000/')" '2016-06-15T
 check_show rfc2822 "$TIME" 'Wed, 15 Jun 2016 16:13:20 +0200'
 check_show short "$TIME" '2016-06-15'
 check_show default "$TIME" 'Wed Jun 15 16:13:20 2016 +0200'
+check_show default "300 -0700" 'Thu Jan 1 00:00:00 1970 +0000'
+check_show iso8601 "300 -0700" '1970-01-01 00:00:00 +0000'
 check_show raw "$TIME" '1466000000 +0200'
 check_show unix "$TIME" '1466000000'
 check_show iso-local "$TIME" '2016-06-15 14:13:20 +0000'
-- 
2.98.0
