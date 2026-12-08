Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729748;
	b=lJ1o4ezs//hQTB8WltZTk5WnVvw1TQkdVVZKt5MXzhaZ0yz+XDFRD3zeYF5F45SQ3U/T
	 ZWSm+xcl2hkgABWvGBYqHHoSidnUCqp2qC1Pz1lm23MrEXEb+f33fccTlpuQTpMxX2fmg
	 XTJ+YSqvxup6erRWh0Ds4sO4fuzmteemKfgDkavSMpQ4eUYqIU3IFBIt0SJVSPqRgp465
	 f2t7uXGmuDJx0DDbvgir3WwYtqzDY5mi1MSkW1l+GchmL4YvFJgWEZ7Jj7v0JSm6nvEi3
	 JHWpTpXxZ6Uuikq1Ls1gSha6yfMDPbqNXpGIAtxIQrWNUn1hroWcRlbSFfAKUdP00ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJ/vx1LEbPf6amOM15nFFK48uTktNp6xpzEGP3iHhAo=;
	b=xdpuE9UxGEDxOlGaXqSATwjUbgLCyinZzIC3Uz8zcjkihdD++uajZTkeDAAsirNAASV+
	 8CLDwCYDXtDv05HTmHCn0hediPgHiSPzB+FA0lf8e+yjwctCG6SXuAYFI9CrlIi0h5bAz
	 AClqhy3Qdh05tLRmeesBiIxsDETl66iF5z7IVN2674syKajqawTcak7eu6e/SB1kAQeXd
	 ElPz0TPhlCfOCR6CVR3xWSZTDaQRHxhea81NlfryRqWRmVf6M5b1MCvgcUbrM/ZYXavcc
	 KGmIUg5T+/IXZOYnXgHUkm/YWHbse355C4XoO2hEeXrPqLEJ0a2+kCPSROhQZgSI6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX+eVNDS;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C34606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX+eVNDS
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2947000f8f.3
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729746; x=1797334546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJ/vx1LEbPf6amOM15nFFK48uTktNp6xpzEGP3iHhAo=;
        b=tX+eVNDSDKSoWsVa4yJMtwWpy6WrbN9bJqYb9YU2cz+AP7XK7SYIH76TOnDDmXf3rE
         hLv4nsuvxSHQVe708IrYu0juosG5QWtfpn7TW9E+gfhxG+TD13JpE8hcOv20MvSUnf70
         c+epHnsrxN9Z8IW5lmm7jmqntLKO/sOhZh4OKX5apaBuBDsGtQ+ZCASJVYqKNLNO/2gW
         NUZeKSVD8F4JuZvjkxeT4eqM34ri/nO6bLS1jhIW5tkwR+ZLPdntuBTVwN33eYmFlrSB
         NNhk9icSmGUKBRu7ajUv4uo9Irr2qUyQqCHmNVTzZcnSFUIM94K5Zluh1ZTgJvaOFQp9
         4uIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729746; x=1797334546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJ/vx1LEbPf6amOM15nFFK48uTktNp6xpzEGP3iHhAo=;
        b=0C0lYEL0AmGutGmQ/AwX541CjyAFEXdIxuMbCAWLA4XFjMMn6dG0D071vbQMbQFaRp
         WRpLoDKHP8H2dJcZ9ufr2CCyE1+ETnV/cTFrAurxdXWeRA+2nmiCZBTOUQNFA93CTuZZ
         EZxgIsqsNvHKsKWR03mfGd8yqbie2urGMdDcqb8SDcqmoOx0z9pzuI883HpGpTMNMUAc
         YQOn8ZKH8kc5LUJuCWjAxKM7Q4zN7l3X2i9lCxpxagXioLUL3hwiA30nchb/YTmHc2cf
         Y6ORgafB3WRem0jtsMmqcSY1gp/Abi4w1uzkinzl/zGibtHSf58Ypqc+Vs3DNW4Zzpos
         9LoQ==
X-Gm-Message-State: AB4q+uHeN04X22+oQzY7DMfcjk3OmyIO4OKbwVZenkI3CUMryPsGvM7P
	mG2ITLjb5cPtJt0oMkEdgzPj6qEclhE5Yfm2K78Bw3LxTBtSMUP9NUnzi2brsg==
X-Gm-Gg: AZFdTZeEo2hYGZ28a3LQWhbz3GhNVVhsATkOtLF9IJu1wKsmRkJSly+LMCsrphfoX3f
	9KlqnzhswfohDGJtjOLNw2qlnSR23TCyItkv2j+uWHt9aP7CQo1vW4aYJ68BV+x92vCeK1GR7O2
	OpmdJusmvD4ga5Pb4LfyhTlgzPIN4sTbCv1tUjmUh8DaOFs1roKsRwumYi23GWDnRS6iLO5eHcA
	wDmpvHJs3NRibhUryZ3da0ltRjaVfDgUD2h4a6Ul3nbuwb9A7qoVAyaueW6J2rN3Jm6+8XRR6Ui
	L98zm3AUkHyMRh1HJYB+BiucbYe+/l8MinFW933Rbq/mhhYVsQHQg5ieg3W5VvH94K6mCwuSZZr
	xe2b3E8FXEE/M7NZdBndR+XdZqOfsRyipfXbrG+jUrmHp5CV85uSf3hiz/RVKkE25zi88UoqNh+
	zUnjLcfRhZ+Ytd3Li7LA/ev7fmCZXuOO38lW8SXiu55BkJimd2F2LWRiNtvU3EEH2716R5jo5rr
	LKzH0y4lnAnvgvLhr5iRdYA03rqERu5/GQNhNug3Cqr9lvvrZZznQoqurW1F6NThzIrr+apTGhc
	ySKQtn5f+sqADbB9xhYctT8XqrNFGne1S83PhE8tZDiG8ui6Lw==
X-Received: by 2002:a05:6000:491e:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4d1eb0300fcmr28469732f8f.31.1796729745802;
        Tue, 08 Dec 2026 03:35:45 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31721268f8f.51.2026.12.08.03.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:35:45 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jeff King <peff@peff.net>
Subject: [PATCH v4 1/5] object-file: check size of inflated loose object against its header
Date: Tue,  8 Dec 2026 12:35:21 +0100
Message-ID: <a41dc19a239406c7fb8652ce3d5ba3eeb428d5ad.1796728916.git.gitter.spiros@gmail.com>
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

unpack_loose_rest() allocates a buffer of the size given in the object
header, but never checks that the stream actually produced that many
bytes.

If the stream is shorter, the rest of the buffer is handed out as
object content. For a commit whose header says 200 bytes but which
holds 44, "git cat-file commit" prints 156 bytes of uninitialized heap
memory.

If the stream is longer and the whole object already fit into the
MAX_HEADER_LEN bytes inflated by unpack_loose_header(), we copy only
"size" bytes and silently drop the rest.

Compare total_out with the expected size, as unpack_compressed_entry()
and index-pack already do, and report how many bytes we got.

Teach loose_obj() in t/lib-loose.sh to write a bogus size, so that
tests can create such objects.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 object-file.c                | 17 ++++++++++++++---
 t/lib-loose.sh               |  5 ++++-
 t/t1060-object-corruption.sh | 28 ++++++++++++++++++++++++++++
 3 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/object-file.c b/object-file.c
index 4c3e9d960e..b3b95ee5d4 100644
--- a/object-file.c
+++ b/object-file.c
@@ -212,14 +212,14 @@ void *unpack_loose_rest(git_zstream *stream,
 			void *buffer, unsigned long size,
 			const struct object_id *oid)
 {
-	size_t bytes = strlen(buffer) + 1, n;
+	size_t hdrlen = strlen(buffer) + 1, bytes, n;
 	unsigned char *buf = xmallocz(size);
 	int status = Z_OK;
 
-	n = stream->total_out - bytes;
+	n = stream->total_out - hdrlen;
 	if (n > size)
 		n = size;
-	memcpy(buf, (char *) buffer + bytes, n);
+	memcpy(buf, (char *) buffer + hdrlen, n);
 	bytes = n;
 	if (bytes <= size) {
 		/*
@@ -247,6 +247,17 @@ void *unpack_loose_rest(git_zstream *stream,
 	if (status != Z_STREAM_END) {
 		error(_("corrupt loose object '%s'"), oid_to_hex(oid));
 		FREE_AND_NULL(buf);
+	} else if (stream->total_out != hdrlen + size) {
+		/*
+		 * A short stream would leave the tail of buf[] unwritten;
+		 * a long one can end inside the header buffer, so that
+		 * only "size" bytes were copied and the rest dropped.
+		 */
+		error(_("loose object '%s' has %"PRIuMAX" bytes, "
+			"but its header says %"PRIuMAX),
+		      oid_to_hex(oid), (uintmax_t)(stream->total_out - hdrlen),
+		      (uintmax_t)size);
+		FREE_AND_NULL(buf);
 	} else if (stream->avail_in) {
 		error(_("garbage at end of loose object '%s'"),
 		      oid_to_hex(oid));
diff --git a/t/lib-loose.sh b/t/lib-loose.sh
index 3613631eaf..807fca6f05 100644
--- a/t/lib-loose.sh
+++ b/t/lib-loose.sh
@@ -5,9 +5,12 @@
 #
 #   oid=$(echo foo | loose_obj .git/objects blob)
 #
+# If $3 is given, it is written as the size in the object header instead
+# of the real size of the contents.
+#
 loose_obj () {
 	cat >tmp_loose.content &&
-	size=$(wc -c <tmp_loose.content) &&
+	size=${3:-$(wc -c <tmp_loose.content)} &&
 	{
 		# Do not quote $size here; we want the shell
 		# to strip whitespace that "wc" adds on some platforms.
diff --git a/t/t1060-object-corruption.sh b/t/t1060-object-corruption.sh
index d2ef468b45..e8624e70ca 100755
--- a/t/t1060-object-corruption.sh
+++ b/t/t1060-object-corruption.sh
@@ -3,6 +3,7 @@
 test_description='see how we handle various forms of corruption'
 
 . ./test-lib.sh
+. "$TEST_DIRECTORY"/lib-loose.sh
 
 # convert "1234abcd" to ".git/objects/12/34abcd"
 obj_to_file() {
@@ -163,4 +164,31 @@ test_expect_success 'corrupted loose commit can be read from alternate' '
 	test_grep "inflate: data stream error" err
 '
 
+test_expect_success 'setup loose objects with bogus header size' '
+	git init bogus-size &&
+	(
+		cd bogus-size &&
+		printf "short" |
+		loose_obj .git/objects commit 200 >../oid-too-big &&
+		printf "much longer" |
+		loose_obj .git/objects commit 3 >../oid-too-small
+	)
+'
+
+test_expect_success 'reading loose object shorter than its header fails' '
+	test_must_fail git -C bogus-size cat-file commit $(cat oid-too-big) 2>err &&
+	test_grep "has 5 bytes, but its header says 200" err
+'
+
+test_expect_success 'reading loose object longer than its header fails' '
+	test_must_fail git -C bogus-size cat-file commit $(cat oid-too-small) 2>err &&
+	test_grep "has 11 bytes, but its header says 3" err
+'
+
+test_expect_success 'fsck reports loose objects with bogus header size' '
+	test_must_fail git -C bogus-size fsck 2>err &&
+	test_grep "loose object .$(cat oid-too-big). has 5 bytes" err &&
+	test_grep "loose object .$(cat oid-too-small). has 11 bytes" err
+'
+
 test_done
-- 
2.53.0

