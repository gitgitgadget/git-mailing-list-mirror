Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849802;
	b=pr2NFvK8SBFqZgJ9HyiBnSAoJbAnItn0zXykxrvzKPMx6/vud166J5v6VdzzH58ugBo9
	 HNEr7R8BQ7HyG+hP+IP6HJ4rfqL6fp2hFUYLmJ7QmdRAO9l/wVQnXmE+oI4yDyoUBh7le
	 rsn8zoi1yoMP1oXanbCPIh0ZsmNrGXzSQQHnZmoUSuStl8U53wJEhHynLTJcQZ/QOERoW
	 BlA9KK5/mi1TGLtX4JwStHgrIOZU/JTg1298rd83DoTFcrB25dGgEwpI+zOoaR6v9YliS
	 PVhzZm3JVAlB/T/otxUnUEj778914St/YdmejrSzUOiOCsVJtLQq6XZoDQyK1WT4CyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bESoOI34oda3ev/MC0wnYVkVgaqdtdmsju/1StHsYhc=;
	b=S8204XCH0kQDf7XQViH69bAoiWcXUmhMsHDIemnxroOxis28Z9jCRlxNMv+4lbVVY/lp
	 ryHZh4vPbaBXRlmge+bJB1gxFQKak7rPYGGuHXGBNR15UbduxQ+1P+wQltzhsY5sbQq/Q
	 GDmh+VWlHU4jGV2im2xGz1D6GydXFVYnw7VGIESZiNwEjZJqRwvova6eBh9YK8+h9ab60
	 ljvMkj1zNTcTSxygTO4Hlx8eHE1JTJykeALjwjc9NhxF1iaVOGzam2EBMXBp4JrgNuOxx
	 d283bUJMVadSV4mzk+Ufd7+KtuegIjSFgEJC3uLZpoGGMkba5ny58MrNeFr5RoHnH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/vUoiTj";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18670606A327
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18670606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/vUoiTj
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6d290b10a35so632458eaf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849801; x=1797454601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bESoOI34oda3ev/MC0wnYVkVgaqdtdmsju/1StHsYhc=;
        b=D/vUoiTj8tS5hBW/lAybyJwjyxb0wQJsrh1jgiuPpLPGMCuEHgXHbblcDncOZ593ST
         aWpSc5NZD9dIzUyyQnnUcEu3kZ7Rmxgc4pO+6Rv9+yYP/W+KQR8PAzrJB0twLx2H4VFp
         +qh3Gy0ahSM+bObRjjI7UoHQ7gjiLM5zz5EzMcODmWnI9nOu+AK7v6PRY7PBiOmO9mrN
         CpNq/e1+gDQCwiJq7k9SdOXW/IUzFWIc0so5MfYEnSd02Yv4GYcwKwB0et7tspNCDueO
         p6QUrTN8WBtkfuH487NggkTooAWqeXo3BFYpBLXKj6rMT/hTQXBzWUGt8yg6WR+Mwl/C
         W90g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849801; x=1797454601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bESoOI34oda3ev/MC0wnYVkVgaqdtdmsju/1StHsYhc=;
        b=Rm5G5f5iPSpM++6G2N4Rkf6A5ybRO/DEXAZhO23Y4NPAWDm7KZ8C6iAtrAChMEA9Qk
         BdHOkmlGhvJuvGO6H1nxmBU8QktDfDtqMft84iqUINNSDB1Fjusv7KByHyVJ/+zVUjox
         mritjR9IKKV85+ddrlu2vy2ilrc2zxHdgzJ9hKg6uqyPTdOjAPs+cCjvnU827HBWZoT2
         URHVqdUKjhO/yaRlDn0zZw/VmZrAcdNiinWAnTg3lrsJ+hM2E4kUw+y2rJrWgQDxHxri
         OPKzSILX3X7IzAJVYzf4SEP3BkVshQ2bDN6Yd/pRvzaxAt1SZnll4CUWv6l3owfbuUSY
         3C6g==
X-Gm-Message-State: APuU4Z8TEWbLQs/MrcNgS2f05jQnEp+cqZR6rF/3Cp4R1lu+avgkb+us
	PnkYypiro+ebU3eOeBya0yQOd4SkGeu009ahYrVnRVRla8XkizRIvUG5ugirWg==
X-Gm-Gg: AZFdTZffAOCnrje5bu9Mzy3rjATOoNJtb76T39qKUNyvHSgMl6J7huf50UpAU8nS4Gv
	WoR8fCnxa/vzBJTi/7vRAirYOHgNEObaUZFrss8IKWlSZwDFyL7ynKBIfRP4uvCcrj8SCyVtkJb
	5V3Bmn1+5I0x06DxXkfzMDIv4tvrjABeBFMvyr3YOW1BZc8GQ19hGu9TpIgl2NdWBUlVjz++6rx
	9cdyorbim4PFiV2sg9iFoYjzlVK3zNkwvuSTmw8eaHwG9Kl8fRTngA2nOKygyjwHjOADfLB7190
	Yapt80JG4czeXb2QKHmG+WPxmroM/NPiMGdEVOEIbPsPvGSwJs1m6onS/skfsDY4Js04DpX4lTn
	+860Z505m6KZx9EE11gay7ugyNbdAyYNbijDdhoSa644kiVxNhyvz022OXcbWxcKHAgcO1cvz1d
	nGDh9qyTvA3efqt9RpDDGnfGxthY5y3NoBrM6oJ/BfkesUpsfgA1AXelmUGue4sNswCyfSOp7DC
	5rGXi3AQMuyAwQwPYWzEhfnazvncRNJjqWBGkRP5sMYjyJX1THWws5Nzy+zMI5GjvdUOKSqae7h
	8W5x5dwKGqJzWu+lI0rz/mvq0zc/NPCgLCc+IuTGtUVi+vH3NG4muj8S6vwBetI1lE5geoMoVjl
	CdCNUN2zPw69AIFZ+9mfoI1VWY4mw8rOQ1w==
X-Received: by 2002:a05:6820:f025:b0:71b:78f0:73b6 with SMTP id 006d021491bc7-71c29a0df71mr3148432eaf.48.1796849800934;
        Wed, 09 Dec 2026 12:56:40 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:40 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 1/7] object-file: clean up after a failed transaction commit
Date: Wed,  9 Dec 2026 14:51:46 -0600
Message-ID: <09af56257d8aa966cc81315414d86d72b52ec103.1796848278.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796848278.git.jltobler@gmail.com>
References: <cover.1796848278.git.jltobler@gmail.com>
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

When a "files" ODB transaction commits, ".keep" lockfiles are first
written for the packfiles it has received, and the staged objects are
then migrated from the temporary object directory into the main ODB via
`tmp_objdir_migrate()`. If either step fails, the commit reports an
error but leaves things behind. Lockfiles which have already been
written are only removed once the caller finalizes the transaction or
the process exits. And if writing the lockfiles fails, the temporary
object directory even remains installed as the primary object directory
until the exit handler of the `tmp_objdir` API removes it.

In a subsequent commit, finalizing a transaction is only expected to
happen after a successful commit. Have a failed commit clean up after
itself instead by removing the lockfiles and destroying the temporary
object directory.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 object-file.c | 42 ++++++++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/object-file.c b/object-file.c
index 4c3e9d960e3f..0d691a94d15b 100644
--- a/object-file.c
+++ b/object-file.c
@@ -1308,6 +1308,16 @@ static int write_pack_lockfiles(struct odb_transaction_files *transaction)
 	return ret;
 }
 
+static int delete_pack_lockfiles(struct odb_transaction_files *transaction)
+{
+	int ret = 0;
+
+	for (size_t i = 0; i < transaction->pack_lockfiles_nr; i++)
+		ret |= delete_tempfile(&transaction->pack_lockfiles[i]);
+
+	return ret;
+}
+
 /*
  * Issue a full hardware flush against a temporary file to ensure that all
  * objects are durable before any renames occur. The code in
@@ -1335,6 +1345,7 @@ static int odb_transaction_files_commit(struct odb_transaction *base)
 	struct odb_transaction_files *transaction =
 		container_of(base, struct odb_transaction_files, base);
 	int have_packfile = !!transaction->packfile.f;
+	int ret;
 
 	flush_packfile_transaction(transaction);
 
@@ -1342,23 +1353,36 @@ static int odb_transaction_files_commit(struct odb_transaction *base)
 		if (batch_fsync_enabled(FSYNC_COMPONENT_LOOSE_OBJECT))
 			flush_batched_fsync(transaction->base.source->odb->repo);
 
-		if (write_pack_lockfiles(transaction))
-			return error(_("unable to lock packfiles"));
+		if (write_pack_lockfiles(transaction)) {
+			ret = error(_("unable to lock packfiles"));
+			goto out;
+		}
 
 		/*
 		 * Make the object files visible in the primary ODB after their data is
 		 * fully durable.
 		 */
-		if (tmp_objdir_migrate(transaction->objdir))
-			return error(_("unable to migrate temporary objects"));
-
+		ret = tmp_objdir_migrate(transaction->objdir);
 		transaction->objdir = NULL;
+		if (ret) {
+			ret = error(_("unable to migrate temporary objects"));
+			goto out;
+		}
 	}
 
 	if (have_packfile)
 		odb_reprepare(transaction->base.source->odb);
 
-	return 0;
+	ret = 0;
+
+out:
+	if (ret < 0) {
+		delete_pack_lockfiles(transaction);
+		tmp_objdir_destroy(transaction->objdir);
+		transaction->objdir = NULL;
+	}
+
+	return ret;
 }
 
 static const char *parse_pack_header(struct pack_header *hdr, int pack_fd)
@@ -1509,11 +1533,9 @@ static int odb_transaction_files_finalize(struct odb_transaction *base)
 {
 	struct odb_transaction_files *transaction =
 		container_of(base, struct odb_transaction_files, base);
-	int ret = 0;
-
-	for (size_t i = 0; i < transaction->pack_lockfiles_nr; i++)
-		ret |= delete_tempfile(&transaction->pack_lockfiles[i]);
+	int ret;
 
+	ret = delete_pack_lockfiles(transaction);
 	free(transaction->pack_lockfiles);
 	strvec_clear(&transaction->pack_names);
 
-- 
2.56.0

