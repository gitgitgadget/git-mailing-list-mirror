Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454310;
	b=44GroVlFHo9lYqme0OzIhN0lPL4zma+RdTCx5PK/ZTH/BHdPJ9uIRblqzjo3Wn0O5SSa
	 qDaIl7irTmhRuImZYGBnaUiPD+t+44fBPVu7vkWupWj86WPlL576sF+oHEKzDz0E4v5dz
	 c5TCFtcq01NESKgG4h2nLIl+6Pb5FV9oQCKAeBpJrqS/hiKQ/Bhf2dWvDYMnV0KAorM7+
	 FxhSLM+BKaGj2UUs8FnH0gTCzvx7kaWyNI0Lc8Tw32yq9foeLekP1f+gBa7l8++J922Zd
	 zCYgKaOX+3cV1rScVvdc3TF05wbpICyHq6xbqyt/Bmnn5Kiolibzs/V0Z0rJh/m7c4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v3Mh9XeCu+jV6TgZwYaxrz6qfTO8ypM1U8el4I5+N8M=;
	b=TvDqLInzj2YbRjdW2F1tDxe5NM4IVuonkLkKIMcfuxsyJCi4EbA/D+4nom6S2mSz6Nog
	 BGjXPIPAZe9o7utRiSwn7MO29LvH7rQL0Pq0UTWxjl/njYzf1jtjaI26NXWFHrLw9Gj3A
	 5bVqtJJ4MH9F7fUZPAT3UIb4psoii8SdHSoi6Mf0n5t49x2/oRZ9ARblwCaH7r3eOSYpn
	 8TQPh7vyQT8F02VQwj+iA1lk4YaIuslLdpeCKQ229enbiXX+SGt0f6FW02eWLajITYtjR
	 7fJBMxJ0Y2fLRqif06QsaMP2dDylwX5ExbrEjl7zU9R1CFLVOeRw/c7016KnTi0KU7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3Dj6zZT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EB4606A682
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 10:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EB4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3Dj6zZT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so27013105e9.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 02:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454308; x=1799059108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3Mh9XeCu+jV6TgZwYaxrz6qfTO8ypM1U8el4I5+N8M=;
        b=y3Dj6zZTfcS2aZjdVJRkhGtwIwTDm+S0CYpijlTeZcOEfs5ttB/x65SBQ48paKV9Sf
         DsqJ4ytqMfWYme4evn75WxnZzFMDxHMrFO/nr1yh6LdJhDPQWfcLOXiyc4hqHZWLUTFb
         jrp936gfFqy4yn/rUaYvebiayVJ5fS618EiJVH/iIXqQTXzXGrr1O2daVUN17n7Xw2ca
         y3kqM2oHm0RuuOD7tbJ8MDHh4MyTMq4ABNSiEwgZmO8tL+bnM3qkwjXCaOxaFPltd3AA
         NMbAdfHoIC1gXggC1xfxIDKMYfyD0pxH5rdcyu/eAZhRxjBvd8x2NktCSjEkl/U5ZKfi
         MFnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454308; x=1799059108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3Mh9XeCu+jV6TgZwYaxrz6qfTO8ypM1U8el4I5+N8M=;
        b=naDsY1FUrVEoXWC3AVSbmHrpAHUtDtNpVbPSbjcc4rWo1EFhYWiteO9L7eQJyPorbQ
         RuZzXVFbNRTjXE0LtH2U9Ta/Zcsr6y7KLfXN0TMDCKThGv4w853czdBHaxBlgsdJAn7H
         ru77D+4kUHDfj6CGXqGpCCHtAKVrfzrQAvXiTEHyW+1Zbn0sBivv9LhSEoytpxmmWi7e
         E/0t2DNol8AwtEf9lJBnrNzHHyTAuBuDcXsRwxYNbX4CIh13AcUYMIFiRA7i29zkI8wt
         ifrQi7dm5P+tdGr0huqOC59WodKuR01DGGnVGKtZgpAIexlHnhx6sUWmOpQmj7eApbz5
         owdw==
X-Gm-Message-State: AB4q+uECLOWlsKrldYKT+OeTz3lfS/q2m8MBW8vdp79co1BQ75+PoLuK
	oFiukl7e7AK4FYQI145i9lg3yM7wUlyNtukHY6R2hr/Z+Ta4TIrwnYQeZyvn5fsl
X-Gm-Gg: AZFdTZfNtqRyPdTWjsGN8GXwzbZ2/2RqXZnRlbRo66pqBizTQC8SEoa8sT0fuJGEoka
	YPGPjI95kxw4Y6TZRwyJQdgyFdI7it6ALJewKG0O1ehCdNSajYS6DnDE1oWwjg3JTCx/Xr/pRy/
	fdDjq/k9o+2IxvFeWHZld0vroRfVrmgzcJGgbU6sxxtvo7BoIZSBHQoaqGjUaoiFdqbsxLBToqs
	bcGsebnCdsHWz1vWwausCxg1rVlbnYxvIrB0mphiB6niuKRoPfRBNi24qy6j4XHPMQEmb01DfwA
	UmjgoqQflssY/teFn0z/VkPgQIyK7Z2+KXx+5tn53v1oa/dLBbocGValp6ozoAcCeYiU8l9wEle
	NNIYujES7gJeCf/t+Rs6AdeqnZj32NIMzCwTwzqGfHH6tZsJKs7Bby35X9tHrb9yA5K8T7DuYcX
	aK14nCrp48QzScnJUs5wrS0xWviWaJadwcSuiflDPm04HPVjrVMRF2CQ3z2g4M+QOs33MCsgCy7
	08sPbw6sFkVOWidnnYl2GazXaH0D63p64VX8VaX3V0158m3jMamfW1oCtYFYydcsv1HGXvZb8v/
	vzi97BR2kjeokzpaGSAwXF5ff2SbQ2IlCaTF62zsTw+Ae/5QQ5B8GddgmvdT8xL9IGk/TDWvEVP
	wekI2FxINRwP5fqz9pLVq2l7rTQ2PHcKI4ee00GiygsAi3bxRmTyom7kx9Cbo87LesqNPtEWyUz
	PyhcN/7lWU9NXfZZdBKi4XVlh0iPK+UqiKi7QRYI0bkFOs4BQc
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr298889565e9.26.1798454308535;
        Mon, 28 Dec 2026 02:38:28 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm549174075e9.2.2026.12.28.02.38.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 02:38:28 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: usmanakinyemi202@gmail.com,
	kaartic.sivaraam@gmail.com,
	Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Subject: [PATCH 2/2] blame: stop using the_repository
Date: Mon, 28 Dec 2026 11:37:51 +0100
Message-ID: <20261228103751.38465-3-okhuomonajayi54@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261228103751.38465-1-okhuomonajayi54@gmail.com>
References: <20261228103751.38465-1-okhuomonajayi54@gmail.com>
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

the_repository is a global that points to the main repository.
blame.c uses it in several places to read objects, parse commits
and look up HEAD.

However, these functions already receive a repository through
their arguments. Using the_repository instead means they may
operate on a different repository from the one passed by the
caller.

Use the repository passed through the arguments instead. Since
git blame always uses the main repository, its behavior remains
unchanged.

Also remove USE_THE_REPOSITORY_VARIABLE, as blame.c no longer
needs it.

Mentored-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Mentored-by: Usman Akinyemi <usmanakinyemi202@gmail.com>
Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 blame.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/blame.c b/blame.c
index 40521d7b8e..9f23546b82 100644
--- a/blame.c
+++ b/blame.c
@@ -1,4 +1,3 @@
-#define USE_THE_REPOSITORY_VARIABLE
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "git-compat-util.h"
@@ -255,7 +254,7 @@ static struct commit *fake_working_tree_commit(struct repository *r,
 		switch (st.st_mode & S_IFMT) {
 		case S_IFREG:
 			if (opt->flags.allow_textconv &&
-			    textconv_object(r, read_from, mode, null_oid(the_hash_algo), 0, &buf_ptr, &buf_len))
+			    textconv_object(r, read_from, mode, null_oid(r->hash_algo), 0, &buf_ptr, &buf_len))
 				strbuf_attach(&buf, buf_ptr, buf_len, buf_len + 1);
 			else if (strbuf_read_file(&buf, read_from, st.st_size) != st.st_size)
 				die_errno("cannot open or read '%s'", read_from);
@@ -277,7 +276,7 @@ static struct commit *fake_working_tree_commit(struct repository *r,
 	convert_to_git(r->index, path, buf.buf, buf.len, &buf, 0);
 	origin->file.ptr = buf.buf;
 	origin->file.size = buf.len;
-	odb_pretend_object(the_repository->objects, buf.buf, buf.len,
+	odb_pretend_object(r->objects, buf.buf, buf.len,
 			   OBJ_BLOB, &origin->blob_oid);
 
 	/*
@@ -1043,7 +1042,7 @@ static void fill_origin_blob(struct diff_options *opt,
 			;
 		else {
 			size_t file_size_st = 0;
-			file->ptr = odb_read_object(the_repository->objects,
+			file->ptr = odb_read_object(opt->repo->objects,
 						    &o->blob_oid, &type,
 						    &file_size_st);
 			file_size = cast_size_t_to_ulong(file_size_st);
@@ -1253,7 +1252,7 @@ static int fill_blob_sha1_and_mode(struct repository *r,
 		goto error_out;
 	return 0;
  error_out:
-	oidclr(&origin->blob_oid, the_repository->hash_algo);
+	oidclr(&origin->blob_oid, r->hash_algo);
 	origin->mode = S_IFINVALID;
 	return -1;
 }
@@ -2447,7 +2446,7 @@ static void pass_blame(struct blame_scoreboard *sb, struct blame_origin *origin,
 
 			if (sg_origin[i])
 				continue;
-			if (repo_parse_commit(the_repository, p))
+			if (repo_parse_commit(sb->repo, p))
 				continue;
 			porigin = find(sb->repo, p, origin, sb->bloom_data);
 			if (!porigin)
@@ -2610,7 +2609,7 @@ void assign_blame(struct blame_scoreboard *sb, int opt)
 		 * so hold onto it in the meantime.
 		 */
 		blame_origin_incref(suspect);
-		repo_parse_commit(the_repository, commit);
+		repo_parse_commit(sb->repo, commit);
 		if (sb->reverse ||
 		    (!(commit->object.flags & UNINTERESTING) &&
 		     !(revs->max_age != -1 && commit->date < revs->max_age)))
@@ -2707,7 +2706,7 @@ static struct commit *dwim_reverse_initial(struct rev_info *revs,
 		return NULL;
 
 	/* Do we have HEAD? */
-	if (!refs_resolve_ref_unsafe(get_main_ref_store(the_repository), "HEAD", RESOLVE_REF_READING, &head_oid, NULL))
+	if (!refs_resolve_ref_unsafe(get_main_ref_store(revs->repo), "HEAD", RESOLVE_REF_READING, &head_oid, NULL))
 		return NULL;
 	head_commit = lookup_commit_reference_gently(revs->repo,
 						     &head_oid, 1);
@@ -2810,13 +2809,13 @@ void setup_scoreboard(struct blame_scoreboard *sb,
 		if (sb->final) {
 			parent_oid = &sb->final->object.oid;
 		} else {
-			if (!refs_resolve_ref_unsafe(get_main_ref_store(the_repository), "HEAD", RESOLVE_REF_READING, &head_oid, NULL))
+			if (!refs_resolve_ref_unsafe(get_main_ref_store(sb->repo), "HEAD", RESOLVE_REF_READING, &head_oid, NULL))
 				die("no such ref: HEAD");
 			parent_oid = &head_oid;
 		}
 
 		if (!sb->contents_from)
-			setup_work_tree(the_repository);
+			setup_work_tree(sb->repo);
 
 		sb->final = fake_working_tree_commit(sb->repo,
 						     &sb->revs->diffopt,
@@ -2874,7 +2873,7 @@ void setup_scoreboard(struct blame_scoreboard *sb,
 			;
 		else {
 			size_t final_buf_size_st = 0;
-			sb->final_buf = odb_read_object(the_repository->objects,
+			sb->final_buf = odb_read_object(sb->repo->objects,
 							&o->blob_oid, &type,
 							&final_buf_size_st);
 			sb->final_buf_size =
-- 
2.56.0

