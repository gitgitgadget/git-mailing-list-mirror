Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849806;
	b=NIEX23TEPnTEhIN4UKX/4eAL6TqTvRttGH9HjncjexfaRaxqLZCcBDBmJX8T8UeCAIY1
	 Ed857hRUDrHbrEn86/32vDT8CUYgHqjIRs5/7NAY1G5V0dWnCSVmYjgr535Mf9cv3C097
	 7eKZRuSkBaNk59rnHYoMptyM7PW96HHJWuH5ezcT7VVX1M5Z3TC08OKf2VJEL6IVC89QJ
	 5ExWAXsZjQWwQOrN7WNY0kp1nBbxelVjnKiL75ZUNbZrKNOC8jgaBKrjou4M+aF8T0dFY
	 fpDYFuxgaQzt5vcnTiEm5VXl/ES/wL7G8nqT4iwzdl/37dLo/lWgZViX7Dl/AjlTCCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5VZdRRwhlj/O/vBzUXCw08D3pV33PB1vt9+HOM1BVJ0=;
	b=mVGh8hZuXdKVz0l1ACTOB7NI3RfuU+T/7PAornnblpLK0Q5lypprJWmLHtlAhrxh0G9Z
	 WALkY7WXClOhJ+rK1bipz6ECn0KTZ5lmXF4n52IIweYqzOQbPTXmnjN9mApVmRB1W5J7F
	 fvg+Qv8MgoXaE2lT/5m9Cc2Iioo9EGv1BDK3dq4IKDbwjI/EJGunqh1MxrEpUYK7bsJBW
	 gSMPzc3h14wLBvfRzGoLhWgeTuqz6RqLewZedlaT7bRqK17pQGXmGk9hcx3wKES97aOMa
	 /J6a+NBnhWetLyqY3OiNx40kDNN79+hujdSxBEivPDXWr0HK3rug7lSV4vQaEHyGJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXh3s4o3;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA43606A32F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXh3s4o3
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-702fd86d674so1544541eaf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849805; x=1797454605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VZdRRwhlj/O/vBzUXCw08D3pV33PB1vt9+HOM1BVJ0=;
        b=UXh3s4o30ZmsVkXc8QpjVVP6ZQbnmu+2MB8CUcmEYg4Czqjexz61vUM+nJNg8NwfLq
         8+8qJ82kwgnEXiWzdz2fhTBpkKiZvlIHxtdM8Vxe5o8gOfZAdUyUDPDeCvJvpLZSuOSZ
         JJVAQ31bDxvILTBBYe/ZdxcZdVPFE5plwGnMpUZODnmav84Rc/p3CJblzocEKhQCojgO
         gg8cbs9rZY2hxfWtBUk443WTIkzvuvxM1BzTyKH0ZQRdpZAoYVHjwxRSEY6nR/FrC0nX
         ssyxqdJYiiIgt2Kw7ur+jTVW8c0AdRDGvAZvJ8GfZ6i1fLGU/PDGhryhZbBhTvQGWYqx
         HHLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849805; x=1797454605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VZdRRwhlj/O/vBzUXCw08D3pV33PB1vt9+HOM1BVJ0=;
        b=E8p3VEYZgBuwcjw4o5hzGX52Z556nz7nTUpfLdXWNJHeGwdr9jouZeLnlSPHxtdIP6
         NHgjDdDAxI+2/N7teTP7JERzGqqQzC+2wUS8zV2zkMg/BHpaXV7GMSU/GWwGF9HdERsP
         6n2pt3/VFXN5SVnwftWlt1az1sDeIEHvPL9L1aFyau9WgDWiRSfukynHN2zPX5lLK9M9
         rvmfH45XqF6jokQA89rUlN4IRyxJ0Bd33TrHRw+si1kCwmkTil7+CdtURG38AgBtZGcY
         4wxLwH7EN1olwudMB02UmWZhcCt32KQ1OlbwRY241T0XjbB8jrlFhWjxeCKmiQK2IXDz
         4Fcg==
X-Gm-Message-State: APuU4Z93Ti2fi4qF/JJ5rqLG5UXo1qZZs7OqsCIOeP+vJjdDZ8qt6hw6
	R5AHJUbERR9hH4mjPD49+knKsjJphRdCzRfcj33bXT5yA7BHyIEiQCrDCznXgA==
X-Gm-Gg: AZFdTZcv42GlMt+whUK8BynZHC0OwbroaFCXea4ZqDUYIKxPtgIa5ZEBTcZME+IQMLL
	q1bre3x6WG5DB6HSWGyNQVbKeq9panvYxYTEHWiFGwbzm05vu6HUIaBbV5Wf0w8UAoUMeQW3ydv
	Bbx2Y2ywMFdx/xDuA+JgOFZ4+hAmMo5tzwp6/b7j35O8lt494u6X758LHVgelCAxi18A5rP/s5y
	YK/bDG/7wL9WriCWQbFYSRiABqexzBkQqoNfxHrlsatvavHqllPjRmNBwYMqyuLmoAF4ZE/Nj3k
	zNVkdZpVVEi/HWAjxyTvkFU5cRpuaHSJTA7FVAT75I3s0Qcxnkc+UV3w7hI51H8i8495naGL/Gi
	PMdjbufElA6S8PRWhK5rhcHEhebrTfLQvXLn0XYxwI5vS2b+TC5Y7I0O0Pywi4j+o1vmEmLAbNy
	ZxXYcSZsVgP7ds2e+qVG7qHa/SKzFd66jIIZOaIlzjcVyqibOsvSGKT8D0w1YEMn32dxjvJrEXm
	aLNm4uStgqsxSS7m4p5RyDUt7RnCYX3OilSVT4Xxni50wWrONGHJBT39ypo0rgzvtsghtC8ClTT
	fx5za2U7VpKkovZj8aPkdGtpB8TgB11ELiB981iwFkZ29jhK7g1lZ+ffy4q1fDcVl73nb9X06Fp
	UROqQ5kuX9XoI
X-Received: by 2002:a05:6820:1c93:b0:71b:3b7:f5c7 with SMTP id 006d021491bc7-71c29cab68amr3310195eaf.87.1796849805049;
        Wed, 09 Dec 2026 12:56:45 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:44 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 7/7] log-tree: use ODB transactions to compute remerge diffs
Date: Wed,  9 Dec 2026 14:51:52 -0600
Message-ID: <eeda809502d915166d59eb0f3ecab36f37c664ab.1796848278.git.jltobler@gmail.com>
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

When computing a remerge diff, the objects written while re-merging the
parents of a merge commit are staged in a temporary object directory so
that they never end up in the main object database. The directory is
created via the `tmp_objdir` interface though, which ties remerge diffs
to the "files" backend.

Now that ODB transactions can be aborted, use them instead. A
transaction is started for each merge and aborted once its diff has
been shown, which discards the objects the same way as before.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 log-tree.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/log-tree.c b/log-tree.c
index a9026a417688..d2a7660bc21c 100644
--- a/log-tree.c
+++ b/log-tree.c
@@ -11,8 +11,8 @@
 #include "hex.h"
 #include "object-name.h"
 #include "object-file.h"
+#include "odb/transaction.h"
 #include "repository.h"
-#include "tmp-objdir.h"
 #include "commit.h"
 #include "tag.h"
 #include "graph.h"
@@ -1037,11 +1037,10 @@ static int do_remerge_diff(struct rev_info *opt,
 	struct commit *parent2 = parents->next->item;
 	struct strbuf parent1_desc = STRBUF_INIT;
 	struct strbuf parent2_desc = STRBUF_INIT;
-	struct tmp_objdir *objdir;
+	struct odb_transaction *transaction;
 
-	objdir = tmp_objdir_create(the_repository, "remerge-diff", 1);
-	if (!objdir)
-		return error(_("unable to create temporary object directory"));
+	if (odb_transaction_begin(the_repository->objects, &transaction, 0))
+		return error(_("unable to start object transaction"));
 
 	/* Setup merge options */
 	init_ui_merge_options(&o, the_repository);
@@ -1078,7 +1077,8 @@ static int do_remerge_diff(struct rev_info *opt,
 	strbuf_release(&parent2_desc);
 	merge_finalize(&o, &res);
 
-	tmp_objdir_destroy(objdir);
+	odb_transaction_abort(transaction);
+	odb_transaction_free(transaction);
 
 	return !opt->loginfo;
 }
-- 
2.56.0

