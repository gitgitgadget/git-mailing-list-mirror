Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723932;
	b=Qae1ziEubsvHbM39WvB/t+xOzEXSDZMlBrvkjhrEvgX0vVIQEdMkH29+F+/0Qt/IqaXG
	 0bY7uhgjv33fhxOYaUzE7j065QyafAGh1X13IA+rMs4sxWGgh3MpHIw6NvRvdLNFrewmg
	 tC8osf9aBDQzJmfW9h2gFitgid/ajoAMt1gAEEWIZPLKx3kR/jE3ZWQKCGnpnfLgOnPeC
	 tYaiWESHJuBEn2wu1hBwEUVZVe7m3ZA2FcxQve/4KRH7+tUQZsYIjLqw/qLHrJxKeCvMF
	 y3IbTrKNhsrEHh+dBo09SpymMs7NGXPamhabhB9er1QrwfD0Nj+86P5QhW+KQZwpJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ha+tTCDDL0EaLw1A4QXHvD71I1LpsdECBBu4ARkspuI=;
	b=l/wPe/MEZ4E7aDxvAWNiHFH+f4aE6vZXITMrKDbI8v6s0hk4q3d4N2ZyS3eLnMNk+qLQ
	 i+fAEobKv1Vsxud2EW6ASSTVWcmfOHMQdfsrg789jMdM5G58uAEo0B6MnPLnzeVNs5CRF
	 0VclXEDqHqzDWtyW42D5+nhs8AprDh3xcXeVQd33UWM3tC+sx8UIu8pthiZ5n6nLSR6H+
	 NrynkgKxphJdZvwr0ChgFrrp2QlzgbuPP2rGMK2udcrw59X9dhWOU19htIRXotrajNRmb
	 eeZA8dNqnaOQSTUQYLoYq1z/B7hqg11AsLLlD9DtM3GazbiKhFENzngbyXurSE3UiGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elpgP0Ey;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40210606A336
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40210606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elpgP0Ey
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso36479665e9.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 01:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723931; x=1797328731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ha+tTCDDL0EaLw1A4QXHvD71I1LpsdECBBu4ARkspuI=;
        b=elpgP0EyOGTtggEF28afcZXDCTqgOibtb41Mv6XGZ3wkKETPg7h+pOweAF9n6ZJSx7
         nvNEHjO8pmoK7+1UQEtQcRSoLVAmKFZZP0yNeH7k0KT8CpP7vVA3LoU5XT90yTBsup9L
         G9i/7gTZsfJtSpfr8l7Otd2q/YNeR2di+50KJ8CLYIN+JG79JEqMdqIXlHWZRIP437Mx
         YDh2VKLEC8dIeUJwwnk8OeMefOYs1YOGe/P3AsIoz4THU7zWqUqkna6wUtqJaT0cUCX9
         QNA5TjDJCYxdy3b4pqDI/a8toB14L46qSvOlbTrgd7eDSRsLajx6nElfNwzPXdcI3982
         BuxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723931; x=1797328731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ha+tTCDDL0EaLw1A4QXHvD71I1LpsdECBBu4ARkspuI=;
        b=xZkynIYpz8oreXZL4+VQ9yo3HGw7VbrUG9lwaebBpWH+/xrWax6cvYNCfPqBJ4POJa
         n2Ua1J2Mf8fegVWRtunjoT+xX2W8kfMBNHn9zqVK9naxMrVK3htWW2s5zuBMIfWBJqNm
         S+tZR4W7YKDR2sNUWiDcgTJ3FiSv+XqgNJCD1VAOz+wZOqz4DOhEIE7R0JeZyYyelWdk
         daQr581BYOPDB/gaZi8isXFhnR7jxDnp7MaR3vjxh5N3ICau/9QH49DUFWJkCeZbTrt8
         jWLcCJU8aSY/ItcW4XvV8TVs/ajlutpX6qI4V1XtTk1mh/MyPES76ysSNMMHJS8mzxH1
         LK0g==
X-Gm-Message-State: APuU4Z9voIbzc2po+pysMrzoFvJo/YY8u6kDwFXOo6HlF/QbRLiPz/te
	slJs3/gu9ZVio6qqKLQUi59FkZQf8YIN9ZMiUAOfJ9yi70iBVQWXc9lGt5vMQw==
X-Gm-Gg: AZFdTZdm64KJEXJP+RRT8hm1g3TXncJK2hSu7jDIZZK3Y2RQ77hhCaFYT5vYM/+gUBb
	4zW+xVzizLSeh69yQEN3cRJLoDAYM9eu0+YvVpM7xz49yHMhoVxoph7y0poTHaWHm8i5Ou6lP8l
	Uogn3jHdMtmNPuu5Q+KGwD8sHqryMIyFHhqAbDboWoOc8PQGA8Xf4ofw5V0aE/BoxtOF0TwEeSD
	VIKm2Gl1POG1eA9QQHyxVVp17uXKfAJuW4lbWGwXh23pYN7FF2rLEOKCE4NikZGykY+4oUaOC/z
	pFCqN7C+u9TvuOLfzOqCLkVgvLrJseUZeHJvptLqFuSd7WmdKA3ER9xRPw+dhnNIDRUcwdoKpB6
	qEIDcnc7aElBeRXUuhvWFDQ0wUffvb2RVEoUgKduPBfx50xS7vCF+gBZH0E650cTh6wJ4YTobqx
	r0kTVdIVqQM7Sa64KIWh2/ErdvQK/W+aJhm26TeVT/XwH7qQhiRQ8pcnpUWOurvjyRPYJWOU/zL
	t50J/dCJXCDrQtfb1VlBt36F5s7lByPyc8a3udXM1ltl9zSoNxCy16cAKzxsam4tRFfcfj/Srx8
	RbYlY+msLt33bVluUMUIOT3oagu74NmQdKhzZxICHvJwpsXNxQ==
X-Received: by 2002:a05:600d:6504:10b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bbeb8f5c3amr184681135e9.31.1796723930530;
        Tue, 08 Dec 2026 01:58:50 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm30927630f8f.35.2026.12.08.01.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:58:49 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Christian Couder <christian.couder@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Toon Claes <toon@iotcl.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Shuqi Liang <cheskaqiqi@gmail.com>,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH v4 3/4] convert: use size_t for buffer sizes
Date: Tue,  8 Dec 2026 10:58:27 +0100
Message-ID: <efadb06246faf148f8332966f9c80b22aecb1d2e.1796723455.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796723455.git.gitter.spiros@gmail.com>
References: <cover.1793439137.git.gitter.spiros@gmail.com> <cover.1796723455.git.gitter.spiros@gmail.com>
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

The conversion code receives its buffers with a size_t length, but the
helpers that scan them, gather_stats(), gather_convert_stats(),
gather_convert_stats_ascii() and count_ident(), take an "unsigned
long". On platforms where that is 32 bits while size_t is 64, like
Windows, they only see the first "size mod 2^32" bytes of a file over
4GiB. Whether the file is binary, has CRLF line endings or contains
"$Id$" is then decided on that prefix alone, so we may convert the
line endings of a file that turns out to be binary further down, or
leave keywords after the first 4GiB unexpanded.

read_blob_data_from_index(), which feeds has_crlf_in_index(),
get_cached_convert_stats_ascii() and the reading of .gitattributes
from the index, gets the size of the blob as a size_t but hands it out
through cast_size_t_to_ulong(). On those platforms, "git add" of a
"text" file whose staged version is over 4GiB dies when core.autocrlf
is in effect.

Use size_t for all of them.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 attr.c          |  2 +-
 convert.c       | 14 +++++++-------
 read-cache-ll.h |  2 +-
 read-cache.c    |  4 ++--
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/attr.c b/attr.c
index 0e63f1b6de..1acb4ef430 100644
--- a/attr.c
+++ b/attr.c
@@ -793,7 +793,7 @@ static struct attr_stack *read_attr_from_index(struct index_state *istate,
 {
 	struct attr_stack *stack = NULL;
 	char *buf;
-	unsigned long size;
+	size_t size;
 	int sparse_dir_pos = -1;
 
 	if (!istate)
diff --git a/convert.c b/convert.c
index 036506842c..ca5594cab0 100644
--- a/convert.c
+++ b/convert.c
@@ -42,9 +42,9 @@ struct text_stat {
 	unsigned printable, nonprintable;
 };
 
-static void gather_stats(const char *buf, unsigned long size, struct text_stat *stats)
+static void gather_stats(const char *buf, size_t size, struct text_stat *stats)
 {
-	unsigned long i;
+	size_t i;
 
 	memset(stats, 0, sizeof(*stats));
 
@@ -102,7 +102,7 @@ static int convert_is_binary(const struct text_stat *stats)
 	return 0;
 }
 
-static unsigned int gather_convert_stats(const char *data, unsigned long size)
+static unsigned int gather_convert_stats(const char *data, size_t size)
 {
 	struct text_stat stats;
 	int ret = 0;
@@ -119,7 +119,7 @@ static unsigned int gather_convert_stats(const char *data, unsigned long size)
 	return ret;
 }
 
-static const char *gather_convert_stats_ascii(const char *data, unsigned long size)
+static const char *gather_convert_stats_ascii(const char *data, size_t size)
 {
 	unsigned int convert_stats = gather_convert_stats(data, size);
 
@@ -141,7 +141,7 @@ const char *get_cached_convert_stats_ascii(struct index_state *istate,
 					   const char *path)
 {
 	const char *ret;
-	unsigned long sz;
+	size_t sz;
 	void *data = read_blob_data_from_index(istate, path, &sz);
 	ret = gather_convert_stats_ascii(data, sz);
 	free(data);
@@ -223,7 +223,7 @@ static void check_global_conv_flags_eol(const char *path,
 
 static int has_crlf_in_index(struct index_state *istate, const char *path)
 {
-	unsigned long sz;
+	size_t sz;
 	void *data;
 	const char *crp;
 	int has_crlf = 0;
@@ -1077,7 +1077,7 @@ static int read_convert_config(const char *var, const char *value,
 	return 0;
 }
 
-static int count_ident(const char *cp, unsigned long size)
+static int count_ident(const char *cp, size_t size)
 {
 	/*
 	 * "$Id: 0000000000000000000000000000000000000000 $" <=> "$Id$"
diff --git a/read-cache-ll.h b/read-cache-ll.h
index 182fe0a08c..49c816f7d0 100644
--- a/read-cache-ll.h
+++ b/read-cache-ll.h
@@ -417,7 +417,7 @@ int chmod_index_entry(struct index_state *, struct cache_entry *ce, char flip);
 int ce_same_name(const struct cache_entry *a, const struct cache_entry *b);
 void set_object_name_for_intent_to_add_entry(struct cache_entry *ce);
 int index_name_is_other(struct index_state *, const char *, int);
-void *read_blob_data_from_index(struct index_state *, const char *, unsigned long *);
+void *read_blob_data_from_index(struct index_state *, const char *, size_t *);
 
 /* do stat comparison even if CE_VALID is true */
 #define CE_MATCH_IGNORE_VALID		01
diff --git a/read-cache.c b/read-cache.c
index 59c94d6e27..17692c3931 100644
--- a/read-cache.c
+++ b/read-cache.c
@@ -3554,7 +3554,7 @@ int index_name_is_other(struct index_state *istate, const char *name,
 }
 
 void *read_blob_data_from_index(struct index_state *istate,
-				const char *path, unsigned long *size)
+				const char *path, size_t *size)
 {
 	int pos, len;
 	size_t sz;
@@ -3585,7 +3585,7 @@ void *read_blob_data_from_index(struct index_state *istate,
 		return NULL;
 	}
 	if (size)
-		*size = cast_size_t_to_ulong(sz);
+		*size = sz;
 	return data;
 }
 
-- 
2.53.0

