Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533647;
	b=lA9pDmUwBYGJwUOAhu2d12LeJXKAKna7jy2O0CS5tF+qKDcV7OZy2WutFUiMCbFIg4AW
	 q2NavHfVvSG2cmvHIwqr1SQAlfw77exrlVbbT21Dv65Y6uKrhGBJ3gQkknlWqfNlEhS+C
	 8aA92woPb2IZe8Yd9r9O4iGyVynxRxM/0sbR2oh350lwpEdDHT0ZNcVWMLPUDNDjA/zmo
	 t1Up+oODEzUSUJKc6X3XYOR/xwJ6WL6rhV2Te7yapz+p8cDjs/DQHy6EAQ8SFst08/Dyl
	 xdkvb7CBC+pQMttP4c7gLL1J0GsmDZbyTCbgUDkk3+CaaUATsw0PktYnO9K5JN/edGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bvvBsnRO2Ax2YfovjsOYk+tlQSyF6AmWSAAt6KmS7mg=;
	b=HS1pPMeplbe7v/3twBJvGJDgGl7QBcXhSPi0cy5y8bfKI/oHpyV2CZj6PDBYKw6vIhND
	 +RzLYxhIWALmyCW1B8w05s7C0FKI6YYTYbg1tuKbnwzQe7yN8OM0t7X4d55u3GOlmYcay
	 q2l7ee19aFquI6+7VkbWv31SipmSbZXfmlT+qUcxla0mjjI4YrxMFCx2S54bNj1dz8LeE
	 wNdqjtP/Li4FR5MsTJ5n0/g54GF1NNYX/i4HgWk1pHkUEMz/8Z+ecpjauqGyNj9hqWF48
	 i1MztMWEfE7gPBEgRkR/i1rRpjMCoNi7k/XD1SxM1iq3rqwIwxaVu9NMYx9WAxg+RNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGG8aoez;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C20606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 08:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGG8aoez
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so42175275e9.2
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 00:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533646; x=1799138446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvvBsnRO2Ax2YfovjsOYk+tlQSyF6AmWSAAt6KmS7mg=;
        b=RGG8aoez9195VGYaRDneblelP+JCs2OzhkO8+XwHwIIjbc6tbJ1hnReSvWmqpP53zc
         woG9gRz7jpBghk5M9AEAHsvsTZmnIMqr4Wth1uaoxciNnZTsz4VPUTICM+N6ipxsUCaZ
         W5vrbco9zSyLKSRN4RoDf/tB8soUo6z5QZNbK4IYjCMjHlVFfiIDJ3guCGvRFzQBzDfd
         2RXzK5U533RUEADhyGQkdBBKR4wb1NqFyhmBSJ9g2I2pnLba7KzDyB8cMCRnvOQnYp+w
         uGH4GAQjE+dPMK5joSEagtZOdyowkoiCBjVCjhYCrdkHayeNnbfX75QAypg4vOQalrLI
         IQ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533646; x=1799138446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvvBsnRO2Ax2YfovjsOYk+tlQSyF6AmWSAAt6KmS7mg=;
        b=MIMGzKoUMOAW8OrQacc5ybSQWorVGDNu8QwymtPyJBOyqB+LNYX40FE2Om8vb88+Kl
         7UlQbfpuepIivmZLII2C1C1b0BiNrvXF91svY4k36BmFuDNKLJzlBfSMpHn/RmPT5dE1
         ThEDRNdMNCKxcnD6aIg1nCVhQypjH2lcPX8dcpo81nwtFi9P4yrxbCA8jlwmBNQPWOSd
         3ps+Da41UerGaeEogdixUlOi+Sh1+o2Yql+XkrPO6unb68iP2VATtIIubHaBvZxWw2Qd
         HCiCcHyQNBtrxjyYzoiS47gTC1Ey+zvZPnbme0WznoB+cXFE0YlKVs+qwy1KBCoVRZP+
         naTg==
X-Gm-Message-State: AB4q+uE+f+N2rcI1vdFF3NxDz//MOjVhpXCYDuImMpOoJ+/qFFpt58I/
	b/GcjbtM2qpMIMHFbLbA0HF3kdTiVgsIZnGcgBthtMZyc0A4uFiTi0rwmPBGuA==
X-Gm-Gg: AZFdTZdRVwZU+fzdU52aenKXtunODtaKayPttaVfqzmXYaQdDWfDB7Hvj457ON3UjcV
	0HIRwwmETUHtJquPvnF8intCCOJNUKVU7R9W1svNKFm/P7hyryz4rwyidMs6QGBSCzF8XpnSICG
	chfMsegEEYa+UdsSwZ+nttSl4BipLdosuDR1XCZ1Bbsbph6pOAS7Jd8vSjbLYAhJLjxVSXVnGsq
	PqeD94/Pb8sBFrzPPbGruE6cye8DzhCtKm1Kj2ZcBpUz2tv6XX6sFWxTVbkRqx1JEsfH81yntbs
	rgL94d6PNsYjA3fW8RaEkpkaFXONyHc/Dju/ywdPs6o0yyudC/Gr6fvVkJFdOxFotBAfJkC161S
	kRCRbNgp+DWSPgkrx6VGHqt8pCVWczegIE2PvAn5MmfhdtBRzaE7sn3IVsNAjNz2OwvPbKZjQTN
	q+sVz1CXXh0IXIauzainqTfdYGPq9JjJpLYVoNO7LnDrZmWK8+cBDBA34nvasjJjQDvn9ccljUA
	k3BUG7XIyfI46jqIu0rejGHc/7aYbjTDfHNvGjj3KHUst3/pmGlLnJZ0fcvZ97PC0iBQ7w3q5TO
	SMmIWK+fnQqR4h85lF8bhCHhCrz7I4oEoc/r4nBhpURscxdL9xxh5aUlETJf6JfxXzEhBA==
X-Received: by 2002:a05:600c:37c9:b0:4bd:c36a:5583 with SMTP id 5b1f17b1804b1-4bdcf8c0f59mr342890455e9.15.1798533645401;
        Tue, 29 Dec 2026 00:40:45 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm785149385e9.7.2026.12.29.00.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:40:44 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	"Matthew E. Luallen" <m@sph3r3.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2] archive: use size_t for the size of archive entries
Date: Tue, 29 Dec 2026 09:40:35 +0100
Message-ID: <619bbc7382671d5a2fb9a3e3c716f10d2b25c8fe.1798533559.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1793524457.git.gitter.spiros@gmail.com>
References: <cover.1793524457.git.gitter.spiros@gmail.com>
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

The callback that writes archive entries, and the tar and zip writers
behind it, take the size of an entry as an "unsigned long". Where
"long" is 32 bits while size_t is 64, archiving a file of 4GiB or more
goes wrong, and "git archive" still exits with 0.

A file above core.bigFileThreshold is streamed. In tar its header then
records the truncated size while all of the data follows, and in zip
the size fields are wrong. Either way the archive is corrupt.

With --add-file the file is read into memory, and only a prefix of it
is archived. The archive looks fine to tar and unzip, but the file in
it is truncated, so nobody notices.

Use size_t for the entry size, so that the existing zip64 code sees
the real size.

Shrinking these types to 16 bits and archiving a 70000-byte file shows
the problem in all four cases (streamed or --add-file, tar or zip),
and that this change fixes them. A real test would need a file of
4GiB or more on a platform where "long" is 32 bits while size_t is 64,
so none is added.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
This was 1/2 of "archive, apply: do not truncate files of 4GiB or
more". I dropped 2/2, as the same change to apply is already in next
as 56b7e5d753 (apply: use size_t for the size of files to create,
2026-12-15) by Christian Couder.

The code is the same as in v1, rebased on master. The message is
rewritten and now also covers --add-file.

Files of 4GiB or more that are read into memory still get a wrong CRC
in zip on every platform, as zlib's crc32() takes the length as a uInt.
That is for a separate patch.

 archive-tar.c | 10 +++++-----
 archive-zip.c | 16 ++++++++--------
 archive.h     |  2 +-
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/archive-tar.c b/archive-tar.c
index 2da6e55484..dadf011d46 100644
--- a/archive-tar.c
+++ b/archive-tar.c
@@ -66,7 +66,7 @@ static void write_if_needed(void)
  * queues up writes, so that all our write(2) calls write exactly one
  * full block; pads writes to RECORDSIZE
  */
-static void do_write_blocked(const void *data, unsigned long size)
+static void do_write_blocked(const void *data, size_t size)
 {
 	const char *buf = data;
 
@@ -102,7 +102,7 @@ static void finish_record(void)
 	write_if_needed();
 }
 
-static void write_blocked(const void *data, unsigned long size)
+static void write_blocked(const void *data, size_t size)
 {
 	do_write_blocked(data, size);
 	finish_record();
@@ -220,7 +220,7 @@ static size_t get_path_prefix(const char *path, size_t pathlen, size_t maxlen)
 
 static void prepare_header(struct archiver_args *args,
 			   struct ustar_header *header,
-			   unsigned int mode, unsigned long size)
+			   unsigned int mode, size_t size)
 {
 	xsnprintf(header->mode, sizeof(header->mode), "%07o", mode & 07777);
 	xsnprintf(header->size, sizeof(header->size), "%011"PRIoMAX , S_ISREG(mode) ? (uintmax_t)size : (uintmax_t)0);
@@ -258,11 +258,11 @@ static int write_tar_entry(struct archiver_args *args,
 			   const struct object_id *oid,
 			   const char *path, size_t pathlen,
 			   unsigned int mode,
-			   void *buffer, unsigned long size)
+			   void *buffer, size_t size)
 {
 	struct ustar_header header;
 	struct strbuf ext_header = STRBUF_INIT;
-	unsigned long size_in_header;
+	size_t size_in_header;
 	int err = 0;
 
 	memset(&header, 0, sizeof(header));
diff --git a/archive-zip.c b/archive-zip.c
index db4a96553b..2595013108 100644
--- a/archive-zip.c
+++ b/archive-zip.c
@@ -191,9 +191,9 @@ static uint32_t clamp32(uintmax_t n)
 	return (n < max) ? n : max;
 }
 
-static void *zlib_deflate_raw(void *data, unsigned long size,
+static void *zlib_deflate_raw(void *data, size_t size,
 			      int compression_level,
-			      unsigned long *compressed_size)
+			      size_t *compressed_size)
 {
 	git_zstream stream;
 	size_t maxsize;
@@ -224,8 +224,8 @@ static void *zlib_deflate_raw(void *data, unsigned long size,
 	return buffer;
 }
 
-static void write_zip_data_desc(unsigned long size,
-				unsigned long compressed_size,
+static void write_zip_data_desc(size_t size,
+				size_t compressed_size,
 				unsigned long crc)
 {
 	if (size >= 0xffffffff || compressed_size >= 0xffffffff) {
@@ -248,8 +248,8 @@ static void write_zip_data_desc(unsigned long size,
 }
 
 static void set_zip_header_data_desc(struct zip_local_header *header,
-				     unsigned long size,
-				     unsigned long compressed_size,
+				     size_t size,
+				     size_t compressed_size,
 				     unsigned long crc)
 {
 	copy_le32(header->crc32, crc);
@@ -286,7 +286,7 @@ static int write_zip_entry(struct archiver_args *args,
 			   const struct object_id *oid,
 			   const char *path, size_t pathlen,
 			   unsigned int mode,
-			   void *buffer, unsigned long size)
+			   void *buffer, size_t size)
 {
 	struct zip_local_header header;
 	uintmax_t offset = zip_offset;
@@ -294,7 +294,7 @@ static int write_zip_entry(struct archiver_args *args,
 	size_t header_extra_size = zip_extra_mtime.len;
 	int need_zip64_extra = 0;
 	unsigned long attr2;
-	unsigned long compressed_size;
+	size_t compressed_size;
 	unsigned long crc;
 	enum zip_method method;
 	unsigned char *out;
diff --git a/archive.h b/archive.h
index e5ed3283c5..a92e05032f 100644
--- a/archive.h
+++ b/archive.h
@@ -55,7 +55,7 @@ typedef int (*write_archive_entry_fn_t)(struct archiver_args *args,
 					const struct object_id *oid,
 					const char *path, size_t pathlen,
 					unsigned int mode,
-					void *buffer, unsigned long size);
+					void *buffer, size_t size);
 
 int write_archive_entries(struct archiver_args *args, write_archive_entry_fn_t write_entry);
 

Range-diff against v1:
1:  bfd638278f ! 1:  619bbc7382 archive: use size_t for the size of archive entries
    @@ Metadata
      ## Commit message ##
         archive: use size_t for the size of archive entries
     
    -    The archive entry callback and format implementations use "unsigned
    -    long" for the entry size, while blobs above core.bigFileThreshold
    -    arrive as size_t.
    +    The callback that writes archive entries, and the tar and zip writers
    +    behind it, take the size of an entry as an "unsigned long". Where
    +    "long" is 32 bits while size_t is 64, archiving a file of 4GiB or more
    +    goes wrong, and "git archive" still exits with 0.
     
    -    On platforms where "long" is 32 bits but size_t is 64 bits, such as
    -    64-bit Windows, streaming a file of 4GiB or more causes silent
    -    corruption: for tar, the truncated size goes into the ustar header while
    -    stream_blocked() writes the entire blob, corrupting the archive; for
    -    zip, write_zip_entry() overflows compressed_size, producing incorrect
    -    headers and a corrupted archive.
    +    A file above core.bigFileThreshold is streamed. In tar its header then
    +    records the truncated size while all of the data follows, and in zip
    +    the size fields are wrong. Either way the archive is corrupt.
     
    -    This was verified using a 16-bit simulation, where tar extracted
    -    truncated data and Python's zipfile rejected the output due to bad
    -    magic numbers or CRC-32 errors.
    +    With --add-file the file is read into memory, and only a prefix of it
    +    is archived. The archive looks fine to tar and unzip, but the file in
    +    it is truncated, so nobody notices.
     
    -    Use size_t in the callback, tar writer, and zip writer functions,
    -    allowing the existing zip64 helpers to handle large files correctly.
    +    Use size_t for the entry size, so that the existing zip64 code sees
    +    the real size.
     
    -    Triggering this requires processing a file of 4GiB or more on a platform
    -    where "long" is 32 bits but size_t is 64 bits, so no test is added.
    +    Shrinking these types to 16 bits and archiving a 70000-byte file shows
    +    the problem in all four cases (streamed or --add-file, tar or zip),
    +    and that this change fixes them. A real test would need a file of
    +    4GiB or more on a platform where "long" is 32 bits while size_t is 64,
    +    so none is added.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.53.0

