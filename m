Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729755;
	b=JLm9DvxLjngqfG7BhxR5nLIAAAfeuL/vYWXbAZnSlwG8frQnY4jmeaAYS7irtwymCM9U
	 SmvK1wbkOYxTEVv/001bQC8lKkUpUzmpq2SQNFG8gbdvZYXUIoBtFctoXJ1IPx1AMR430
	 dbEkPPIykp02GTT7vzQN+A1SHe8V56O92DPfOxtqVi1Cifh2HgHqt5r4n6GXItBFId9Fs
	 p7y87NTz900LwB/Iav6V45Yww6Pc8MkFn/g7MNLi2+exDd879IrmnaTHP+BWgVB41Yyzh
	 DmVoSq4L3ygtgyYZWEpGdudgB2IjiGl/yer8FmfCvDobguLh8+oj1CVJW+TIiRhL/+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bk1dyC+XOxb22FzR3COrWBjcl5U/yM0hWvBuWqQXf8Q=;
	b=cdD7I1IDRtj0+AH4fRjpk+BferqZBc5b22UZIKjh04PH+wnqbYgEN9X3iDPBWrrsbJPr
	 WLhJpTtKZDtkl6GIM75L9htN3Ns4nAddq8zEQsU0QbkrsZBWFoK+J3rP6sq98ppmX0VHj
	 sNkgESxFu2rT4fGHGZRQ9mvT8za2tpQM+BoH9P09BZ6077Ewoz33kP8nQmd0u6WQxfCtd
	 1u12zinrzmTTT/BAvOmz1o5K6eryuYfVQLqVdDGEtjzzPKfKXjebEn/E2cfhgpymc53ci
	 7K/cIxLxA6EUSiog74vxa0QmNt2pXmufl9AlW6Cw6FgJCxYLJCgqHx4tGRyxLY8N7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b6KZ727/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381E9606A68F
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381E9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6KZ727/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so32221215e9.3
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729753; x=1797334553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bk1dyC+XOxb22FzR3COrWBjcl5U/yM0hWvBuWqQXf8Q=;
        b=b6KZ727/5bGLllxhyxQ5I2fu8BacJBkFPItMRcpgFrTH2bx0hY3la5g3WCjSh+ruNi
         kwte5tIpyNwMlzjTTcQ+CQ/pnUhnSN4ED0bWtalhDr8XdQM14v2RlYUWKQz1xjK3c3dp
         J7FUI5pq/SG82w++v3hK7Mj0AtxtJCY7vUZYBbfH+lqSJ82eF8bIMSpfcgT4Leul+PXW
         h/YbwlwrJlgOFQ5KZTi/WdlZuiTKet9soBm5Lm1dq/6PniKvd5V0z7rMEzP4e5yz4g7E
         ZeYWRhGt5v0kwiD7wT9VM554YTUiMksul0XQ7caTtKj5cQq4seNYZ32mPhVONPRTBrzp
         M+aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729753; x=1797334553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bk1dyC+XOxb22FzR3COrWBjcl5U/yM0hWvBuWqQXf8Q=;
        b=VtItW2JIgMZVk63VpRlKD310P1Wz6G9Gnzt3DCxp5iPkuzcQZM5w0zwKlN39GDr1aN
         eQiW1yaA2/vZ6RnjpzkHM1TVNWK7YxUjBuXAeNVoxiOBAWndpZVen/fhBlB7ectsudJw
         CKfuS6Ny4wFBQzGmfQXgI3DEywOvmoo52glA40PeXiobpzbJ3xcbMP0JW38PyyRvvN4W
         mIX8/1cHtZn9HPKWzec4URx73I8mTqRV/z1920jm/KT9K7jC08oxAIMmyVzEzUeMd4Xh
         xjfYMpu8dhagX8wiw2+08R4ERDcNs/RTPqf3AhZoMxlHFsYaauCO0i4hKwDE0cbLqc3+
         XOzw==
X-Gm-Message-State: APuU4Z9CZe2huESHHBRp+LqsSrwUTChTG10BTqyiZ/pS9kj6oxLE47cJ
	yqtN/7h7+TymwpGokqY/+/meJlFxQrNa2W25mPQXnJtkvsOdWmWHjiWUNtIV2Q==
X-Gm-Gg: AZFdTZeDyCTu7NZbUrOGweNukVML78jWLjbY3fNj4Suk45KOw8iGPHRk8sNZeWzy8j9
	B0Nh9pnM7mCEU4e6Y5mogVD2JRTjuBfDjqrCL8VMjY/n35o7bn3WHvvRE2/llLTQGKNjn5/YbSK
	mZGZhQdi2FBvCfYj1SThxMnYeXqBAymDYYszDCoXze3zxcLjee9qcTsess4kLWOdIDF+Ga2syj0
	/vRNvQOQKh6lcPw5rlNLrlgx6V+FL3t9tBVIbqPhct4Kw6LvyL9NeG+4PSFM2KZoC6mQ6Ilkj0G
	Ra4XaAOB3dg5ds4xEqHSdAR+geY19cPgwJXNKk79XLZnt4b38n60NXonuJIKJPtbLQtI1Kg3t4Z
	H00pOnqTTUH3SJnd3JtvRFQHcs40zYfFWxddcRI7AjCKq67yYxPUM7RcPlp9lxW1nvvtixJtnfV
	KKQvP2KsZtVf1X8CwOUiVN6R0KuYEg6uQJf5zGSv7p468Vb8P6sRHehJijUP86qxdhcjcbFs1YW
	C+W7O/GY4QoFd1tTaIMiAUPpMNy1IMbKfJIFrqjN0EkyDgPY96032F0LLCF++OQLfGD2zseeVxP
	L8PL2Bozo7XwFySJR50AlyE5lLCceI+fjFP71db4o0OklFjWEQ==
X-Received: by 2002:a05:600c:8b67:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbeb6fbf6fmr276521785e9.4.1796729753275;
        Tue, 08 Dec 2026 03:35:53 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31721268f8f.51.2026.12.08.03.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:35:52 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Han-Wen Nienhuys <hanwen@google.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v4 3/5] odb/source-loose: check object size when streaming loose objects
Date: Tue,  8 Dec 2026 12:35:23 +0100
Message-ID: <0170619868c8a7d086ff2ee8e19b85d3d11dfa96.1796728916.git.gitter.spiros@gmail.com>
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

read_istream_loose() streams a loose object until zlib reports the end,
without comparing the number of bytes with the size in the header. So
"git cat-file blob" on a corrupt object exits with 0, while writing a
different number of bytes than "git cat-file -s" reports.

Count the bytes and fail the read if they don't match at the end of
the stream. As with the other errors in this function, return -1 and
let the caller report it, e.g. "unable to stream <oid> to stdout" in
cat-file.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 odb/source-loose.c  | 11 +++++++++++
 t/t1006-cat-file.sh | 18 ++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/odb/source-loose.c b/odb/source-loose.c
index c157ad80d4..cfb2a35ad5 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -312,6 +312,7 @@ struct odb_loose_read_stream {
 	char hdr[32];
 	int hdr_avail;
 	int hdr_used;
+	size_t total_read;
 };
 
 static ssize_t read_istream_loose(struct odb_stream *_st, char *buf, size_t sz)
@@ -349,6 +350,15 @@ static ssize_t read_istream_loose(struct odb_stream *_st, char *buf, size_t sz)
 
 		if (status == Z_STREAM_END) {
 			git_inflate_end(&st->z);
+			/*
+			 * The object must be exactly as large as its
+			 * header claims; like the other errors below,
+			 * this is reported by our caller.
+			 */
+			if (st->total_read + total_read != st->base.size) {
+				st->z_state = ODB_LOOSE_READ_STREAM_ERROR;
+				return -1;
+			}
 			st->z_state = ODB_LOOSE_READ_STREAM_DONE;
 			break;
 		}
@@ -358,6 +368,7 @@ static ssize_t read_istream_loose(struct odb_stream *_st, char *buf, size_t sz)
 			return -1;
 		}
 	}
+	st->total_read += total_read;
 	return total_read;
 }
 
diff --git a/t/t1006-cat-file.sh b/t/t1006-cat-file.sh
index f2b24dd278..cfc0905292 100755
--- a/t/t1006-cat-file.sh
+++ b/t/t1006-cat-file.sh
@@ -1513,4 +1513,22 @@ test_expect_success PIPE 'concurrently written alternates are loaded' '
 	)
 '
 
+test_expect_success 'setup blobs with bogus size in header' '
+	git init bogus-size &&
+	echo_without_newline short |
+	loose_obj bogus-size/.git/objects blob 100 >oid-too-big &&
+	echo_without_newline "much longer" |
+	loose_obj bogus-size/.git/objects blob 3 >oid-too-small
+'
+
+test_expect_success 'streaming blob shorter than its header fails' '
+	test_must_fail git -C bogus-size cat-file blob $(cat oid-too-big) >out 2>err &&
+	test_grep "unable to stream" err
+'
+
+test_expect_success 'streaming blob longer than its header fails' '
+	test_must_fail git -C bogus-size cat-file blob $(cat oid-too-small) >out 2>err &&
+	test_grep "unable to stream" err
+'
+
 test_done
-- 
2.53.0

