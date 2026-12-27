Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375914;
	b=xSzb6c9Bqu1xDRlc2YN9l+vECBSYmAHhVY7r/nQrfBo75S4hx1NQwcBQ+bKo6XWJHigk
	 OJCL7VW9O49POLij7Okn7/Otqpb2Xa15dOOll0aJk9n90swSzXZWWUWO0ZWEubpub/0En
	 K6UyhKaJ/QPTH197jL3Gct6pPoDw4Nxd8jTLWwkyzsSmwivwccoq5LS3jJAggIVDvxyi5
	 qNhZaO9DuijbW6TopQgiZ0Dtl/JB5zkyWDKM+4QbHbc7QnxfnE42gMmi6BYkTkkTMpNu0
	 2lZ32p75tZ3SlkAVB12gnMOj4Q4d6zLXHpDzMAtymKOkeqwCuB2dXGO1urwaZgT84bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jmoIPmZ06GX5v8UAiLmlBaCj1UWtZuRQFsPxG9Fik5A=;
	b=JBZZjxvqOIXWKnOX3rjFdqlVtSO3kBRt2drYI/e1KwmIQv9i3ahhLpHjpWAagcwK8MdB
	 /T5776qtwuXOafIra6TKbBIIBzy0XIpuOG+yAl4k75ueqbqi6+yqHrZLc6VeejgDWMUBT
	 nd6lmVL/eMbMGVBMipTqetf1ElhxHh+coInAOKzce++3xvSPzRco1rLbQwW48QxddxLMV
	 krmvvueoqQ9+3kcv9LGQZ/0+wzX5lGkqZIQEq8Oy9DrjqBSguDpi2pI4zsywyqY6CA2tp
	 oQJZDBK/6z3qIjLRjdtKlvuRfROepb8OZM+5NItzFRvcBDjiOZRFTvvk9EKqmVK5rng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOCOw0xj;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6C6606A326
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6C6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOCOw0xj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so42441865e9.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798375913; x=1798980713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jmoIPmZ06GX5v8UAiLmlBaCj1UWtZuRQFsPxG9Fik5A=;
        b=WOCOw0xjqi9jVI9hx1ESVkKjz14ZYdITYui3LKa1EBBCb+Gy5DwpTmcbNUM37Su+Nu
         u4BQNG4vrrHrp4ECYv0YxRv7X7D/t8ycu56wq330OXfQQPsJHObXBPCEzJzaViiWCGy8
         iqpwo9mJKEgrdzVEhVr31aLZl+TaX9pPg6F0rqh6VikBzy5x95fbPs+hRoLSG88HmvU0
         AFGADU/oyOlQhJZVe6lTJycsZO5ZzBgBepJFfoNqbw11EMIEXFpi2NPNuOEzvA9JLmyv
         86uI/K9s+cWR0AeXoPY/GX1zsDdt1cOstLC9eMQwEFYgEZBLtPzG8CBlJwEtjA8SuPLj
         MTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798375913; x=1798980713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jmoIPmZ06GX5v8UAiLmlBaCj1UWtZuRQFsPxG9Fik5A=;
        b=GF2O/p5nKx8qUPnK2z36KdxgM6o/C4E4hGLxeC9IB22futpgWrDcggTOc3XiOUfO9T
         2jGEO53yAuhLkZSyUYGW0p34bHGPkEZGGinpofNM9GtiKQq4v73O1iRkPMov+cUlCYNM
         kM06W+m3/UGvhmr4K5TF2wP1GCElCHkHGh0TklbOwXwAK2tX/4OQgwnwxN2XlAXP1kIi
         FoKMyonTA9dP6MC4J+lXYQC/ZBxO6eHD04075wRkCKY0Ln7XVsANLU7y4nrler+mxB9h
         yMXJgKlFymBDsSYXVPYWAN2ZFfhzDMRd2ZgjIX18Xy1GQuW7p+S0O96Bk1/r9UvzPW1a
         K4ZA==
X-Gm-Message-State: AB4q+uGI56ki+6fu7VzgMXXDtn5p98TPW8QwKLZQLFXioNW581qSERrw
	Zo6ZDsAYgl31GCjAcs+L5KepAnHFbxEE1eODKpPltRriQfVpb/HtFqq3hUlRgw==
X-Gm-Gg: AZFdTZcUyGY1cukgbnJaH6AOVJCWPmBb0w4OiKkZexXa3FGqPkfuEnSoH679NUaK1hk
	99uuNtqVCFFF5TUyLlacq4mvJsdRNwy+AVPkwe8hQYapvvuzRCvVnNpVpB9tKt32mentLpM2iGv
	VvzRV3F6XMvzCgKdU8N9EJ++2HU9e9idNBqd2OKQ7XOgoVgUj1lwAYHUJ/rkgKZBB3Uf6D2quRr
	EoGjhbSTE3VnvEBwN6ttQqVXsuqyczr6BZDdnEV3X6pyOwASvhHp5p2pWNt/5SnH3zvTFxuj08d
	YE3YrtYUzXFl4gN/c6YYeSHhj8Dw82MjKb3329gaVp+y7BSSfxB+OQZ9X0Tf7fBDgoyQCIrTz61
	oQ0Y9ZYH9Z8dSiqMcZ/ZYB5jdwbnh617ZkZbixuc5jhiU+p+LhQdgpyHPUwk1g5gdaw7jvu6oRc
	VKHuswjB87rcaX5UF7OHUV8HAi6FwIR5ev/xA8JEn/Er6m4PRwsytLPDGRqUUfwP3zCyCrA9v7F
	+RlrnTYaSqbmu17d89aHVtssKz/csI4Ue8+nJpom3KC67SbhFBk7J/Hl4iYrhOU7cLX89kXrXr5
	fAU2EDfoagiAWYC2zYPvuFBlrrSvvCH15d8Gao3ZqVFknuz1c9xQUyAVb+hoRZg1IUVzeg9eoJv
	IXTqdOXF4OIjw7mB5
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr260945765e9.23.1798375912835;
        Sun, 27 Dec 2026 04:51:52 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm467123385e9.1.2026.12.27.04.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:51:52 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Jiang Xin <zhiyou.jx@alibaba-inc.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v2 1/4] object-file: use size_t in check_object_signature()
Date: Sun, 27 Dec 2026 13:51:41 +0100
Message-ID: <21ec1983fbf80483eb69a3e80df4087a218b75ca.1798375572.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798375572.git.gitter.spiros@gmail.com>
References: <cover.1793444420.git.gitter.spiros@gmail.com> <cover.1798375572.git.gitter.spiros@gmail.com>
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

check_object_signature() takes the object size as an "unsigned long",
although its callers have a size_t from odb_read_object(), and
hash_object_file() already takes a size_t. Where "long" is 32 bits but
size_t is 64, as on Windows, an object of 4GiB or more is hashed only
up to the truncated size, so a valid object looks corrupt to
parse_object() and to commands like fsck and index-pack.

Use size_t, as the callers already do.

No test, as it would need an object of more than 4GiB in memory, and
it would only fail where "long" is 32 bits.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 object-file.c | 2 +-
 object-file.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/object-file.c b/object-file.c
index 4c3e9d960e..b3e1e17369 100644
--- a/object-file.c
+++ b/object-file.c
@@ -111,7 +111,7 @@ int format_object_header(char *str, size_t size, enum object_type type,
 }
 
 int check_object_signature(struct repository *r, const struct object_id *oid,
-			   void *buf, unsigned long size,
+			   void *buf, size_t size,
 			   enum object_type type)
 {
 	const struct git_hash_algo *algo =
diff --git a/object-file.h b/object-file.h
index 9ad79bbde0..d83391bac5 100644
--- a/object-file.h
+++ b/object-file.h
@@ -92,7 +92,7 @@ int format_object_header(char *str, size_t size, enum object_type type,
  * what we expected, but it might also indicate another error.
  */
 int check_object_signature(struct repository *r, const struct object_id *oid,
-			   void *map, unsigned long size,
+			   void *map, size_t size,
 			   enum object_type type);
 
 /**
-- 
2.53.0

