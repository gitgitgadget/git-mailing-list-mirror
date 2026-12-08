Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729759;
	b=c6oc9C1hnTJ0MwlCvJK72jN8cmVUwnbGrFB1iaGR776yq2qLGVScbrBvfkbccpi3mwyP
	 IZ572oBSo607Hqyir4e1HhLxOko50sfvCy5+j+sM5ZIiWzDSauIpPHJ0J8LH4namQPSRf
	 ff5fU58UreLnC3Clzbmseqd55xCMu56sKNwShzDlZbZYuSQti5xhtuoCOVy+ZW8Xih7GG
	 wrj1GyY1H5hxoqb5IKzQXc3U5f687NcTY7JcN5cqIV0OtcZhqPtr/vd2Sv50AqFJGD0jY
	 leAfdWsDmfQ3PTGUz2jANtv6BfvDCT1AaL2nwkn6vOtWEkobu8S/QQ5aL8bHd9/4F8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lSo7DEUYpOyxW9+/iJfLjjtgsK6QlpEQvtrGsStVyXo=;
	b=sMJLUG0OLwTzu5Ezy4ge8XYzuS5c+M7iqM4QbRrlsXygCQkyVHEPE3eX8jSkRqYo1JOD
	 J+svkTnGG16sD6dD8kL5QV5mL+ig7uuX05dbXgL0Lx7gml2aGh3SMgriW81Hh4wxO2Ioj
	 +VaUREMCcxln6QVtYJk/XKUM4ld2hbplNBYXDP4sOYW1HkHxP+K1GRSHt8RK59p1wciF4
	 7iqI4TYj85VhANU/kIfuXq9bFkELeAmrMLOts5WPxjflecGmq8TZRPNLRS4CUwpu72PP3
	 52c4i8Sn17iBcw1ofUSjBeiWPftl4xtrbac6MKDKFLT1+xGMr6YtVyFbZhZEM/njq2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSjXPxEo;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55DA606A682
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55DA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSjXPxEo
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so2471190f8f.3
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729757; x=1797334557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSo7DEUYpOyxW9+/iJfLjjtgsK6QlpEQvtrGsStVyXo=;
        b=DSjXPxEohmjIxCWAVd1PqCg33gJjfy/D6wFCn4+oasLnbb0ALXm5oj9Xd09V/fHswu
         FtEOPYcARJw7UfWrAG+MKtf2WgnzpmG/gDoFl+N94BpqzTlepvzIihLyLIlPUNpXPmM8
         Glr1Rl7YxGEckEZhmb1O+DMFi2T+NPCqC3yW92WQVLxwKrENXZrztn7ZJtuCqGUhCePF
         of8RjegpG5tAZvulHdfPlArL8koZxs0dwF0S5miwyY/rh6E4SfsdRGCztzxMbymcBsNl
         vspCV+aWqT3levuTVF0RJGr3jdElhMx7SWVaRRTpmG13WdGPVZu/TUdPmRR3G5c4hGDC
         +aNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729757; x=1797334557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lSo7DEUYpOyxW9+/iJfLjjtgsK6QlpEQvtrGsStVyXo=;
        b=xde45U+82tKw+/qowZmIEHOEjCcEdPmVXrTcI/jhHQ6IZ6mqX0Gu7abpEc/rDCg9oC
         bO7LqxWQ3INvpF4PrJKqZ9rSGf3O6/GfbMCQHes2dDBKviTZ9gV1V/csjdwjMsHQfbtV
         lKpaEihj+zxw32BmocI6tuDsmjpCMCp+IrtQ1NXK/ny5OOBOUz2mz8zjrlEqy+WthJhZ
         PYArGXfSs8KpsR8zIBluMhOfb+3+XyYddix0ZSTtfb/hv7LMbkKL4czHC6diel4/Ufth
         Fxt1HiKRRnE8mxF/wehx/pxkbz5Gb2wvrqvWUcYFwHqAG0qYS1lsXnE9MklOUcXpOXQz
         1btw==
X-Gm-Message-State: AB4q+uHGmbuPzEHrZLTXhBJfSYukTi2aHCdDYkRNHSeJVVKcvuT4moUO
	Av1KBdlYeAR3M4qgXOOHXLE2TgQ5F+Gwzt2z91kmSvQUp+Omf+2kg60QoB2dMQ==
X-Gm-Gg: AZFdTZc2I/d9ZaPoQsz6HRMHSdfzBAMFmVgQG5ygX+P92k6urwA3nqjZkU/qhklT9TR
	giwNwGD54SM6Y6JaDGkPdId2ue+QJoo1NeswlYlrx1GjZxKoV2yueUWAfx8s/SolucZyAF0ToS9
	k6q4zODrQzg9SWtoOvehzTl9hNBgCzNlLVi69PbNQAaykRI8FJkg9lAuYgB1+JS1wTTEZYYH5PO
	P1XOea+EOLxF93rHRnaWtNrtJWNjQTVJHh3ZQJSLSyzXn2B/mzEhU4VlC5sIQTy6BbVxL3HwNot
	xz8XQTRnAhQMRjIR0j5j4Xe6FDSWsPrWSKIsMUVBX0pgpVSAj/E08KWMfeRqDLC6q6FhOpN9CN1
	2YmF7QEaYTsvQY0V9a+gVZGoFIsSkN80YnY5KDkWGmrMGCdIhCVj+BwKZ/3dS/YKTweUHmX7BW+
	0d7yq+C86KSK2zBWBQHQhmpHsJuXdbBkrhhOECoPwYz48BMtEIOsHMc0cQdjdQjtc6oVcd0OCv4
	cXiABw18QobTEtnGyEinkrb/r+h1BtW8iV+iHBXJ25Vq9zpIP89X8QUD62NlwjyKKQLgvMAOemY
	IeW6HmwWTad+1QR+JMK59lC9Fr93HoB8dTyxKe9q9Y62enDeUIISloDYVpIq9RlP4IG+NyU=
X-Received: by 2002:adf:d030:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4d1ed1bab64mr21387618f8f.56.1796729756765;
        Tue, 08 Dec 2026 03:35:56 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31721268f8f.51.2026.12.08.03.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:35:56 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v4 5/5] notes: avoid truncating the size of concatenated notes
Date: Tue,  8 Dec 2026 12:35:25 +0100
Message-ID: <8f64f5e521976fbd5bbe6f4879ca1bfb473c2558.1796728916.git.gitter.spiros@gmail.com>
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

combine_notes_concatenate() gets the sizes of both notes as size_t, but
adds them up in an "unsigned long". On 64-bit Windows, two notes
totalling 4GiB or more give a small buf_len, and copying both notes
into the buffer then writes far past its end.

Besides "union" notes merges and notes.rewriteMode=concatenate (the
default), the function also runs when a notes tree has more than one
note for the same object, e.g. at different fanout levels. The notes
may come from a fetched notes ref, so merely displaying them is
enough.

Compute the size with st_add3(). odb_write_object() still takes an
"unsigned long", so pass the size through cast_size_t_to_ulong().
That way we die on such platforms instead of writing a truncated blob.

No test, as this needs a 32-bit "long" and notes over 4GiB.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 notes.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/notes.c b/notes.c
index ec9c2cb150..05da28b8d4 100644
--- a/notes.c
+++ b/notes.c
@@ -811,8 +811,7 @@ int combine_notes_concatenate(struct object_id *cur_oid,
 			      const struct object_id *new_oid)
 {
 	char *cur_msg = NULL, *new_msg = NULL, *buf;
-	unsigned long buf_len;
-	size_t cur_len, new_len;
+	size_t cur_len, new_len, buf_len;
 	enum object_type cur_type, new_type;
 	int ret;
 
@@ -839,7 +838,7 @@ int combine_notes_concatenate(struct object_id *cur_oid,
 		cur_len--;
 
 	/* concatenate cur_msg and new_msg into buf */
-	buf_len = cur_len + 2 + new_len;
+	buf_len = st_add3(cur_len, 2, new_len);
 	buf = (char *) xmalloc(buf_len);
 	memcpy(buf, cur_msg, cur_len);
 	buf[cur_len] = '\n';
@@ -850,7 +849,7 @@ int combine_notes_concatenate(struct object_id *cur_oid,
 
 	/* create a new blob object from buf */
 	ret = odb_write_object(the_repository->objects, buf,
-			       buf_len, OBJ_BLOB, cur_oid);
+			       cast_size_t_to_ulong(buf_len), OBJ_BLOB, cur_oid);
 	free(buf);
 	return ret;
 }
-- 
2.53.0

