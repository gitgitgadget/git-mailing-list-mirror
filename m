Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549277;
	b=y23ShPzpmTWrUTcE6AEj+MC80PKYMLhz89yS+QnuIRHlWWkYVxYJSbbdMzx/pY0JtJir
	 BWzDet46CFg7YHSdnKEyNX1HY4VtUyUTZTn0JpwmewB0nGcST1YJejFV82nDNvyh9GTmv
	 r8FZl7BUN0Jt4wjrEMM1j5TKz5guYQEOfjidcT/K4zRE52qwS95lwBl+R4i1uI0H1lzSM
	 iInvniiUEU/R6BBiR+mWo5olPWb/9C2/VhspLp3GnhzlYSLbNN8vKvpGEALMjgP+kJCob
	 QFCKht0Fdw9+Sd01YKOa53GpPhldcbNEw5RpB9a1x0ps6kQqyQeoxiXW3NCPXZmzfFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2oo1ceKhE41KXEEba2eK5b2NLEEfT+NFHi/h4BBdeLs=;
	b=FTo3SF83x3rWp4sS9R35+HdX/ypQGGemUAsd3ceAWNramHvySvp1s+Z/QPemPiGntT3s
	 MQdF/KUrfSGHO+omFOaV6XplHJAjVIUSVjIQD2rSxVUDNyOMNqlEn+JNutFA63UOqeraT
	 gDlnSZ4LtsUjOCYM30d1WscWUeEWQPhmBo85Ca+uzLjztDXpJeWl8Z3qSBH3IxRzc8Grx
	 jdgqJGkuRUkVrgQXopTl8H2D3TNubMYBrg1AqhIVnTNab0qgovoMxBrS6SU928ExziDAH
	 mute7JzWD+1vqTkdEEwrP9+K+F3F/ZbPymVxfui5ZkK3VJzkiWx9UX4/G7NdqA3T/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cB8DxTsL;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826D9606A683
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826D9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cB8DxTsL
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so48747945e9.1
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549276; x=1799154076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oo1ceKhE41KXEEba2eK5b2NLEEfT+NFHi/h4BBdeLs=;
        b=cB8DxTsLmE5euUJfvNQ7HDm2FvymHmbfVdvgTqHmypKDTkJhYbfuP2h5/LfoF+i3IA
         eDanCfZG3VblpJhjEUQaVZMYvQFAwd5asTyScdr3YMedXhe99bW0qR1ddI/3olAACkZc
         QZS2tSZW5c+McwTS6Q6O4k3V9tqvygTWzccoLwkiqOrsb3Uq+vZbv35Jmx727n+imEVk
         05oVlUOByfBykyBjN58DbeSiNjqxgFziiyUgg6dFo/fUnDzx47GeT8VaCNM8eVCPRsm9
         eGpY3xEqhKGhGbmRcJE2n4+ZYr6Tz96HwzKCUP5Wr529rPCQV4KoxUmLaLIi0DsNTONT
         NxzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549276; x=1799154076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oo1ceKhE41KXEEba2eK5b2NLEEfT+NFHi/h4BBdeLs=;
        b=RKJcnRU2HKkNLrD04Owhx+vBQXTUYxoiPg5A4l0i7z1RKijXOWAuLGxfYbIQQC25cJ
         B6jXbCllzmu2qoMhC5Us6bIj4Pz1UpeHGSJLSiSFGxylXlOz2A487iGewUZXINKjghrc
         hJkfqdsMnCFFasrXzrVokFQMvLqpsFzWZAfHaCzRm/KtAK5PvXdvprNJRaCWczRVV+2G
         Kerl4imxvSqt0tuErAvyC/dIEE6XoMgM/uZLG35y5CBc0qdMpANKl1XUYgM5E1w6NQ1E
         mG0gVG+p13RXGsCKzYXoDF080UROfQG+hPSpgbOzFQ1Rmd8Yyx/V2Gp+5Y1K0PunqZRw
         L0pw==
X-Gm-Message-State: AB4q+uHKD0C6tGckiKVbKfa3bw2qpIRa0KSLASvD1tVmQJFz8lBBcb3f
	IiCstnpHF1O1qcbKpqn/IVkiDabbslmQKoEMIEKFwVR9pSYDIWrxmmPX3mrrwg==
X-Gm-Gg: AZFdTZfVSdSVN+ChknOhlP3FKB9ygWriiGHspLN50yRdm/qJUuB8oCc4ElZq3gHna0x
	EWPq8xkhT8En/czCXfud4/5XoaGRX/GdlxAID1KDAVa7M8JujriXGO1neqrfRsllt4HGRykb/lm
	PhAkRgw1bxso+EqZPA6r+S4LfcwE8VMLScgyOXqET0OGQIqKH+aV5tLX5IoZ7JkS9ppfzrJ7mgy
	6QsuluqNIiEwsMae31n8eygMzDkT44aUNGdDXBM4tSYzA7NN1Nbt+6yq4T/DAdK2JnB1PQjH+2a
	/8w2IOWTuLYhFoS9TiI7MAm31LJiPH/F6odTBWhcqSPGu1nYSCv/fapCsiZDi3kzbB6ASfju6s/
	h172Vi8jnuQDT8BhhP90Dk4q1bgbbboop8AOMwdSWQ7x+wKg6WyjRnyMkU/H2+nV1z9uGV3jc/U
	hm0rQIB7r4VXQwFJKu6VnOuy6TPT1hLOVDwxhYuiGR0KWGk8Q3uXbxgfF0nKlpDqoRP7eCbYE6l
	XSz4ZVWR042vJ7QZy7o3qSMCtF8RDDsI0w3Hj1l9uxeINiiQFrGASbiCzihk+N4aHOyWzqpcRCG
	mzPflAAvjYwRP6yqRaeEkornFD4k+GZ3GsHKAq2JBers9a3NGB2VI+HJQyXVHVsDYP7N5BKP
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr405243215e9.19.1798549275596;
        Tue, 29 Dec 2026 05:01:15 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm43894876f8f.32.2026.12.29.05.01.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:01:15 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH] archive-zip: fix CRC of in-memory files of 4GiB or more
Date: Tue, 29 Dec 2026 14:01:12 +0100
Message-ID: <ef122fac2d0280aedc08be9483f6a3ef2cc3f37b.1798549052.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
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

zlib's crc32() takes the length as a uInt, which is 32 bits even where
size_t is 64. For a file that write_zip_entry() holds in memory, a
size of 4GiB or more makes the CRC cover only the first
"size mod 2^32" bytes. "git archive --format=zip" still exits with 0,
but unzip then reports a bad CRC.

This affects files added with --add-file and, from reading the code,
files with the export-subst attribute. Streamed files are fine, as
their CRC is computed piece by piece.

Feed crc32() at most 1GiB at a time, the same limit git-zlib.c uses
for inflate and deflate. crc32_z() takes a size_t, but it only exists
since zlib 1.2.9, and Git still builds with older versions.

Add an EXPENSIVE test to t5004 with a 4GiB + 1 file. It uses -0, so
that no second buffer of that size is needed. Like the test next to
it, it requires LONG_IS_64BIT, as where "long" is 32 bits the size is
truncated earlier, which is a separate fix. Without this change the
test fails with a bad CRC.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
This is the patch I mentioned in

  https://lore.kernel.org/git/619bbc7382671d5a2fb9a3e3c716f10d2b25c8fe.1798533559.git.gitter.spiros@gmail.com/

The two are independent and can be applied in either order.

 archive-zip.c                   | 22 +++++++++++++++++++++-
 t/t5004-archive-corner-cases.sh | 11 +++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/archive-zip.c b/archive-zip.c
index db4a96553b..a9ee0c27b9 100644
--- a/archive-zip.c
+++ b/archive-zip.c
@@ -282,6 +282,26 @@ static int entry_is_binary(struct index_state *istate, const char *path,
 
 #define STREAM_BUFFER_SIZE (1024 * 16)
 
+/*
+ * crc32() takes the length as a uInt, which is 32 bits wide even where
+ * size_t is 64, so feed it large buffers piece by piece.
+ */
+static unsigned long crc32_buffer(unsigned long crc, const void *buffer,
+				  size_t size)
+{
+	const unsigned char *p = buffer;
+	const size_t max_chunk = 1024 * 1024 * 1024;
+
+	while (size) {
+		size_t chunk = size < max_chunk ? size : max_chunk;
+
+		crc = crc32(crc, p, chunk);
+		p += chunk;
+		size -= chunk;
+	}
+	return crc;
+}
+
 static int write_zip_entry(struct archiver_args *args,
 			   const struct object_id *oid,
 			   const char *path, size_t pathlen,
@@ -347,7 +367,7 @@ static int write_zip_entry(struct archiver_args *args,
 			flags |= ZIP_STREAM;
 			out = NULL;
 		} else {
-			crc = crc32(crc, buffer, size);
+			crc = crc32_buffer(crc, buffer, size);
 			is_binary = entry_is_binary(args->repo->index,
 						    path_without_prefix,
 						    buffer, size);
diff --git a/t/t5004-archive-corner-cases.sh b/t/t5004-archive-corner-cases.sh
index e2ce3ac18c..0c26f756fa 100755
--- a/t/t5004-archive-corner-cases.sh
+++ b/t/t5004-archive-corner-cases.sh
@@ -214,6 +214,17 @@ test_expect_success EXPENSIVE,LONG_IS_64BIT,UNZIP,UNZIP_ZIP64_SUPPORT,ZIPINFO \
 	)
 '
 
+test_expect_success EXPENSIVE,LONG_IS_64BIT,UNZIP,UNZIP_ZIP64_SUPPORT \
+	'zip archive with --add-file bigger than 4GB' '
+	test_when_finished "rm -f big-added big-added.zip" &&
+	test-tool truncate big-added 4294967297 &&
+
+	# Files given with --add-file are read into memory. Do not
+	# compress, to avoid needing a second buffer of the same size.
+	git archive -0 -o big-added.zip --add-file=big-added $EMPTY_TREE &&
+	"$GIT_UNZIP" -t big-added.zip
+'
+
 build_tree() {
 	perl -e '
 		my $hash = $ARGV[0];

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.53.0

