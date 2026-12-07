Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666609;
	b=oqCv6YzjdMvmxMqnwaxBjSG+KY1n2Ec199bVIFKjYFl603f3geXaz0L8Uwi6NsHCLyHR
	 sLtu7thFQLn+HJEmGKdb6gM3LZZUezrEkABlhOc7efTEfa0MF5qLXf4/eSLG3SFMREiXH
	 Bt6SYTxErWUcDY2W8gfQzauuiQX4Xi4dOuNp+Bfo9Qsat6IQUXSDJHj7Hvg4jtS3MsuCC
	 +PwdEMln69S9r3QcthIh5Km/z+1Pban/GfXd874AvBnz5fhEQ83VAfD1hjaynAVKCHRfH
	 o2cYYUHmty0unns4wA0dVZFAUa3+fwRSOXpjvbOoEmo2pZW7R+B4kYFG+i+mb9S65pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22tzmq4TA7FU4B3DrTUMvxjZB8/KHmrWGS5fzLpAO9c=;
	b=eODSUJ5U+FtW1c2FbdZbSmcWp8lJFb6glKnvZ9pKM5wS7o2qftoHM+usQ+Y+eYZQeI04
	 7Ay1BBhQhRfeStX+kQNHLyALU4mJze8upImMzQI4MWQCYdA3BkuZvY18FHAq+8z1CgF83
	 CI0FkMEknluANeqIxkCbYIVsue/1YHCBRbWVw/nfUoCjW4C3vf4pARZmvTnpgnQ98Yeti
	 IOU5j/uGV6akFmUFR7+ihVy3VP2o6QL1/sSgcRB9zJf1I/5GXEGxe9nOTExCx4JakZiYb
	 LMazhtQSRpPGLT8m1yjkviYDbE9f8VdNNKDYj0jQEgipiWaD5Vp259AuqQgQGXEiBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qywfgBnT;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95F7606A6A2
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95F7606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qywfgBnT
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8021207eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 10:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666608; x=1797271408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22tzmq4TA7FU4B3DrTUMvxjZB8/KHmrWGS5fzLpAO9c=;
        b=qywfgBnTl/+PzobtDp9zjbphDfxGD3/QAEvyjVrf24GHA3TgbbGjd9o3jXz+yUj1iX
         /S5fF0CqhGBdnYeAJ0cDdL7dNnPESkM7FSVCW/Foslpc9+e/wmM+VrBkAJDi+lYSr8JE
         sWd6ar68s/Bxm3mdLDgL41rd4qMI5Sf0MntSqrR/NMPekJgiuLlt/7BFKP2cOvtjr52L
         fVV4SKcsGKEXCa37xYbUN4n4FZ8N/8baPBc0CgTtATZf8H641PyItFcW21Fjyjg3l7pE
         sjLxy+98kV13ICUbsSu48bqBekaQmlOkgT9pAZHA0lkCuJdRExAneVNfWdSfjxLrifwQ
         v9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666608; x=1797271408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=22tzmq4TA7FU4B3DrTUMvxjZB8/KHmrWGS5fzLpAO9c=;
        b=Prn7LTkpSpx0JUma9f/EHPyQfMO8it4jANqRIw4MP9pUwoEAAZX+kl8QEQdzBogSXi
         JqLgTxvdwuZePeORpNPE3/opkrV2F1+jGgozNO9C5z1qUcDrG843NWZ3jYhNhkOKMoKX
         0g8I0kl4JQ1pxdWg8lgp2S0987jaf+xHYAyTLB5dK2nEKgWFAxRDdo6R7gP2Mti/Wj0V
         M7EYKMy3pNHT82XQ1Sv+6L9ZRN38FCpHfzmDDVb0EnMC9PQTIIxdSvyXeiTXMX6xvkXS
         2g87EGa2lgkBUw7eDAsqUGwsq7rcMnSNTBY2WaPc+FkPuVJZTpUfepmQmoGcDu3thVd1
         7Qxw==
X-Gm-Message-State: AB4q+uEZ9hzu3GeSFvDpj724/To+JZ9UbfWclk11pwvuiZxQ6tO5OMwh
	GeTXz8h2ohxC90GOv/u+lYHU5WEYfUQGyxXTS9qRzoAPeTRsiIsyxhTo92YxesK+nVY=
X-Gm-Gg: AZFdTZeuNRKT3+CEMFISUtvJO7/ggT/YFUETISljRj3mLwr88J4O5c27w4QqbosKArg
	ee4sl5GC31lCIrUTHG//OMLlCNcUkerHgmYGfica6xiapH49J67jyZ5ifKPoBo22pQprpz9s1gI
	Lh/d7tIWj5moxO10FbH3ZDAgG0p+J+awXLpX3u2VrLsVX/z90xRONeMSIXV5uV5bpPHOtwK597B
	7zr+e8l42TGaDj2tEL+DW0ZrafsO25uLhgKr7CjxqC8D6XVCh089gVbgUpqKDh8dCVF++TKBhHF
	UuxcqZ269/Y/1LXn5KcbH62u4v8FewWSZKPhSJ/SP16trrUhP0ZthliHmUD0wG/nwuFFzHXZxI5
	3+q5WHmGABCSRw1nKWCHBEmIBbZb6KtW703kNSZAQ54xHbKJJ+SeuUtfHnyqREAHhfBPgtuiOt0
	/BWYwpkKFRu0Njsx1clF6w1IhAwKjfoHL6CrJDr8oUyQ25sc5zyBhYJwkOwVp3MtdoMoQR/ID5i
	DAMkdVLZnJa+/zglcunJjixlX81BuaOjDNOSIsoi5c5oGSXGj1WZTJWnkooBf/fnvjTrzMbw4N3
	Dy7MaiWas23CJprnftGdtG3RzdtiLcetUmqPtitsU00PC8WZZ8xe6mdp7XsbKgXtlTS9mqOa4se
	3n4SPUNHdX+/zVEjR6NvTKw==
X-Received: by 2002:a05:7300:d704:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-38752105afbmr17310634eec.17.1796666607728;
        Mon, 07 Dec 2026 10:03:27 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm46067817eec.22.2026.12.07.10.03.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 10:03:27 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v3 2/3] refs/files: use the fd we already have in write_ref_to_lockfile()
Date: Mon,  7 Dec 2026 10:03:18 -0800
Message-Id: <20261207180319.75257-3-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207180319.75257-1-amanganapathy@gmail.com>
References: <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207180319.75257-1-amanganapathy@gmail.com>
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

write_ref_to_lockfile() stores the lock file's descriptor in "fd" and
writes the ref through it, but then asks the lock for the descriptor
again when syncing it. Use "fd" there as well.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 refs/files-backend.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/refs/files-backend.c b/refs/files-backend.c
index 1bdb16c0e7..ae12d61471 100644
--- a/refs/files-backend.c
+++ b/refs/files-backend.c
@@ -2087,7 +2087,7 @@ static enum ref_transaction_error write_ref_to_lockfile(struct files_ref_store *
 	fd = get_lock_file_fd(&lock->lk);
 	if (write_in_full(fd, oid_to_hex(oid), refs->base.repo->hash_algo->hexsz) < 0 ||
 	    write_in_full(fd, &term, 1) < 0 ||
-	    fsync_component(FSYNC_COMPONENT_REFERENCE, get_lock_file_fd(&lock->lk)) < 0 ||
+	    fsync_component(FSYNC_COMPONENT_REFERENCE, fd) < 0 ||
 	    close_ref_gently(lock) < 0) {
 		strbuf_addf(err,
 			    "couldn't write '%s'", get_lock_file_path(&lock->lk));
-- 
2.39.5 (Apple Git-154)

