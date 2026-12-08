Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729752;
	b=tL0e/ixg6n0ukS/RM42GUhBNe7lPF+i9U09IXel0s/Fv3lzY2WEU/Tu1yGQUzrOl96fO
	 IAjddNIzSdl3T1Sf39w9fifLNt3LIjPg95YMpoiaheQAnZmxLnwP8DjUGq9E/RCRYhjt9
	 cqKcD/ttcxA4WXgwUxJYPRJDBx1qS2yIQRyZU6xb8zk/HAuQv/oQZsO9qe3PBU2l7kj1O
	 rdny0z/4xVi6Q23/yOD8WkhybOXCPNZxmIRdX8yDlB95EHlMS1T+fYayKI6OAnT6YIIH7
	 ua783qj4t5A4lHftRhNQSxLhPKpr+kK8jsRydi4RQr8ajuk0ILQBKUbBdBk4BIBL+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HvGNmWQItD9PdmCkxWiBsGOLqgvX6mL2/zsll2fq0rQ=;
	b=j7gDzlBGo0kCq7V1i6W1na56qMEBoGDkObtx6TyiiwzfuBS0Kw6QEKrpQ6veqrBDlTFf
	 YLTJDUx0S5iX8gXD6Ti3dlV270LRqsHm2iQk4SFYof+ncu2KCwabfD1uVUASwOhUv0JPu
	 ffEOhqWniLbDFOBV2bGWkBIFN7pmdOvsEEh/5W7ie/BjUC19MiHqhT52EWtcOqfG58rq7
	 ywzRWqkHbpF/c3+9TIyLJmMpv6iG0ja24vZlv7rS/HJW688ceC0qr3/frVEAfpnacaU8y
	 DUqWbA3BsMqSR+XM81mvq399PLL15ZBJPEq83egmxBAVr759loGGK8RXVImtEsLRQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFQt2GKr;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF4D606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF4D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFQt2GKr
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so2656765f8f.3
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729750; x=1797334550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvGNmWQItD9PdmCkxWiBsGOLqgvX6mL2/zsll2fq0rQ=;
        b=gFQt2GKrEOEiVxrkLyqpcgZVAdfV7+0DgtiCSQkcABmjv/mYIYBgRfqFSm9o96htTp
         i4CMMfWYcC0CTC88Kh892N1rsbE56TSO2xoxnuxAYOXDwokM7S97Drcr0SImsfOQd/zL
         I0NR/IKFTnXbG0T7A8nZB+U1WpxPO6rW4oXLrjJmCHoPX0Vprd6bfxFAWFQv1gBCEM5s
         1uVMEWcCYHF5T2cv0IWmwa0W6him8fDQnk/j7lYtXdk9R0eGg9PridQ9W297o721W8bq
         WuU8yIEkPf68y5dzSWIq3FsySupkmDzwiTb27SNXNMIRFF/rmBtqkPw7kqKu1bPbWQeG
         fo1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729750; x=1797334550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvGNmWQItD9PdmCkxWiBsGOLqgvX6mL2/zsll2fq0rQ=;
        b=gOA51J00DZ+Bv3QH6sBtH1qYRW35Xk61Cl/hKJamafvBL5UOnruLaIeM4ny5sseM17
         l5K/iHyO08csdnbA06KF4ZNcNqLaHh0TzSGq/h/zSBrwDUa99niwsJKNTl5+6bs6uW6r
         5DRCJrAHokfIHrE2A1PbTGAS4SQtNe5dYQ9EgoSkIZurX8JZBsBPSPbinlTKzwqF5coH
         3dRL9JTUeaA80MFbJcuUZNiH5I6X4sRBS+xnEjgthEGLgUGRySIWsoc+89oWAtIbAHqJ
         SDh3i4eggo00eOm4wBp3uzyMDpTs1LZlFHbb+suVw32d5SxBojBMCfxke3Z2LjPXQaPI
         nagA==
X-Gm-Message-State: AB4q+uH1R+d8A6Vyo7SVX2TQkQoRgJgr9oItt4TMS1469AQgh2mHPhgD
	+/Ya7C0HdTK9E4v3YA35ddej5c39d1ThRiIlbQx4Nx82Mm4GPKFEYIoUCfgQsg==
X-Gm-Gg: AZFdTZct1LSdFWGxzv0Qf/mdre/gV5P+XUpuU4vH/7qxeJB8rzn3VllNfE4BVaDv/Q0
	6ndXIOeeTORZC6o9ObxGbA3UMXr+KRjJ4+ua84OuM+dA7DbeLzEcS3oSjikzlJ/3tbmHxFo7Mfj
	mb/ltmK9k+2MTfVk+SC0xOUlCVjAduPYRsN7seqX2ba2cPeF6Yd+MAa1RfO9MdCO3oDoFoj2BOP
	korB5cg5qepoyk+AEVmRh5j3dQNkUkaC66KuElEutEk8Vga/cQf4kZuDCTJ5HxkoSVPbj3WIMmN
	iRSzgazp6BAQgjvVNV9Rl+eJvR/kNFR3HCqAhQkq2B+0GACdN5ea9oZl2QtVkBMwjMH9+ctp3iU
	SvcVIcHZ145JE3n6OkMY0BnYPi8LTyQEiRf05jDG5+IQrViXFYFXRO/0SNr1LBYcB6vzSdWOrGh
	PHvtb/LhTCN5whQR1y4yHyOJwf0fcLrvv4SF8v4mbLBksInBSvG6XusvLhzuURIjl/3PWW0XTZw
	TGMt1veKL5lpReytBgrlAR0xmX1i2xYnmY5wJFuNSgKp7U1oQNXgY3TyPwiihEvyf06eG69kQoH
	mNlV2oyRVBvOChDEau9mA7yscA5Jg1iDg0y+9xtkWFB6Dv//8A==
X-Received: by 2002:a05:6000:2401:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4d1e86123c5mr27553964f8f.28.1796729749965;
        Tue, 08 Dec 2026 03:35:49 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31721268f8f.51.2026.12.08.03.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:35:49 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jonathan Tan <jonathantanmy@fastmail.com>
Subject: [PATCH v4 2/5] object-file: use size_t for loose object sizes
Date: Tue,  8 Dec 2026 12:35:22 +0100
Message-ID: <c255540929c1674613c39b056ac60d48efce7f05.1796728916.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796728916.git.gitter.spiros@gmail.com>
References: <cover.1795069177.git.gitter.spiros@gmail.com> <cover.1796728916.git.gitter.spiros@gmail.com>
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

Since c6a4629e32 (odb: use size_t for object_info.sizep and the size
APIs, 2026-06-15), parse_loose_header() returns the object size as a
size_t, but unpack_loose_rest() takes an "unsigned long". On 64-bit
Windows, where "long" is 32 bits and size_t is 64, a header claiming
4GiB + 5 bytes makes us allocate only 6 bytes. The check from the
previous commit passes, since the stream does hold 5 bytes, and the
caller then treats the object as 4GiB + 5 bytes long.

Use size_t along the whole reading path. The size is parsed with
st_mult() and st_add() and allocated with xmallocz() before any
arithmetic on it, so no other overflow checks are needed.

There is no test. On Linux and macOS it would pass even without this
patch, and with the patch the reader allocates the full 4GiB + 5 bytes
from the header before it notices the short stream, so a test would
need more than 4GiB of memory.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 object-file.c      | 14 +++++++-------
 object-file.h      |  6 +++---
 odb/source-loose.c |  8 ++++----
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/object-file.c b/object-file.c
index b3b95ee5d4..c312d1db9e 100644
--- a/object-file.c
+++ b/object-file.c
@@ -155,7 +155,7 @@ int stream_object_signature(struct repository *r,
  * Map and close the given loose object fd. The path argument is used for
  * error reporting.
  */
-static void *map_fd(int fd, const char *path, unsigned long *size)
+static void *map_fd(int fd, const char *path, size_t *size)
 {
 	void *map = NULL;
 	struct stat st;
@@ -176,9 +176,9 @@ static void *map_fd(int fd, const char *path, unsigned long *size)
 
 enum unpack_loose_header_result unpack_loose_header(git_zstream *stream,
 						    unsigned char *map,
-						    unsigned long mapsize,
+						    size_t mapsize,
 						    void *buffer,
-						    unsigned long bufsiz)
+						    size_t bufsiz)
 {
 	int status;
 
@@ -209,7 +209,7 @@ enum unpack_loose_header_result unpack_loose_header(git_zstream *stream,
 }
 
 void *unpack_loose_rest(git_zstream *stream,
-			void *buffer, unsigned long size,
+			void *buffer, size_t size,
 			const struct object_id *oid)
 {
 	size_t hdrlen = strlen(buffer) + 1, bytes, n;
@@ -1118,7 +1118,7 @@ int for_each_loose_file_in_source(struct odb_source *source,
 
 static int check_stream_oid(git_zstream *stream,
 			    const char *hdr,
-			    unsigned long size,
+			    size_t size,
 			    const char *path,
 			    const struct object_id *expected_oid,
 			    const struct git_hash_algo *algop)
@@ -1126,7 +1126,7 @@ static int check_stream_oid(git_zstream *stream,
 	struct git_hash_ctx c;
 	struct object_id real_oid;
 	unsigned char buf[4096];
-	unsigned long total_read;
+	size_t total_read;
 	int status = Z_OK;
 
 	git_hash_init(&c, algop);
@@ -1186,7 +1186,7 @@ int read_loose_object(struct repository *repo,
 	int ret = -1;
 	int fd;
 	void *map = NULL;
-	unsigned long mapsize;
+	size_t mapsize;
 	git_zstream stream;
 	char hdr[MAX_HEADER_LEN];
 	size_t *size = oi->sizep;
diff --git a/object-file.h b/object-file.h
index 9ad79bbde0..5e885f4337 100644
--- a/object-file.h
+++ b/object-file.h
@@ -157,11 +157,11 @@ enum unpack_loose_header_result {
  */
 enum unpack_loose_header_result unpack_loose_header(git_zstream *stream,
 						    unsigned char *map,
-						    unsigned long mapsize,
+						    size_t mapsize,
 						    void *buffer,
-						    unsigned long bufsiz);
+						    size_t bufsiz);
 void *unpack_loose_rest(git_zstream *stream,
-			void *buffer, unsigned long size,
+			void *buffer, size_t size,
 			const struct object_id *oid);
 
 int parse_loose_header(const char *hdr, struct object_info *oi);
diff --git a/odb/source-loose.c b/odb/source-loose.c
index e6d908229b..c157ad80d4 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -96,7 +96,7 @@ static int read_object_info_from_path(struct odb_source_loose *loose,
 {
 	int ret;
 	int fd;
-	unsigned long mapsize;
+	size_t mapsize;
 	void *map = NULL;
 	git_zstream stream, *stream_to_end = NULL;
 	char hdr[MAX_HEADER_LEN];
@@ -273,7 +273,7 @@ static int open_loose_object(struct odb_source_loose *loose,
 
 static void *odb_source_loose_map_object(struct odb_source_loose *loose,
 					 const struct object_id *oid,
-					 unsigned long *size)
+					 size_t *size)
 {
 	const char *p;
 	int fd = open_loose_object(loose, oid, &p);
@@ -308,7 +308,7 @@ struct odb_loose_read_stream {
 		ODB_LOOSE_READ_STREAM_ERROR,
 	} z_state;
 	void *mapped;
-	unsigned long mapsize;
+	size_t mapsize;
 	char hdr[32];
 	int hdr_avail;
 	int hdr_used;
@@ -379,7 +379,7 @@ static int odb_source_loose_read_object_stream(struct odb_stream **out,
 	struct odb_source_loose *loose = odb_source_loose_downcast(source);
 	struct object_info oi = OBJECT_INFO_INIT;
 	struct odb_loose_read_stream *st;
-	unsigned long mapsize;
+	size_t mapsize;
 	void *mapped;
 
 	mapped = odb_source_loose_map_object(loose, oid, &mapsize);
-- 
2.53.0

