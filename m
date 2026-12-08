Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738840;
	b=HRN5FN1XC2+sSSG0mpFLj3x8ecnnEfCdSe16Gh6smb//hTMBbBmPONgYpyNgE+UV7Qyg
	 DZwlWMhAm0pYRg+hHkxshnURvP+GyCY45WgmN8/6BJAjgatuCDd7WrdkOvzBB0jrdINVe
	 DgaNaa3mgSEGhPqB39iILi8R6fZMoCSU4tYtsRtRAL0nA5GjbY7nqXBMjkOSF2dbF+bvJ
	 exkaQXVQx5zBvL58Yv3mM3/TDDA1L/KhraMevZa7to4+t8XWA5AVjYxjWBPcPEj048wkS
	 bdjg8Bpf2ByTsYXHpVTt/teW1PeohlncaNJXr90OHfRmy/PuloPZzCdEWu5nhrJ9KdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=FJXGi0v2/gZRybdcsLq59JmiJLnAizH0LL77Bt3LEDY=;
	b=4aW6r5U9UbtOxOeZoPQM0DD7RH3HohZlm8MAGJvQhh9YTQ+i7ikKZ6M7N9lq80P1DOjJ
	 QJnM6OalCvfUdAURSIlQYVFrL4E2+s/iFeGSvHLmesWlIuaIEe982Jmy/XAwUMEoir/iI
	 qpCKJ2UxQ5QjAjnfqox2jO1Ch91WIBC3lq3XmyVkhCTQelB3SH8yQXNKHfqpgxFOPInux
	 Ppq8hz50+lT8thPE+IZfUwGxyyRBF9mUPF3DdI4Dh27qDz++i+ml2VFL4S9fW7C4fYue4
	 +vPaTksv/+RVbNzBmNyMlOn6SVsgYS1l+rpjAEXjDsmW78Am0XAXfjFPHvscLTMIQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJaUZWYB;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F53606A6BB
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 14:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F53606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJaUZWYB
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6d68de53053so620019eaf.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 06:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738834; x=1797343634; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FJXGi0v2/gZRybdcsLq59JmiJLnAizH0LL77Bt3LEDY=;
        b=JJaUZWYB44zDSYd21ef3ZfrIkBpXOx2WgjlxMq3oHdTFhTlbTsczXynFBqVq3NGfTG
         SC5nn0bkbOjkdmTaAyajcDdHdOTaE7FFNhtHS8Mv7wIu8K7p6G7K4eajeP5o0LVgKjYU
         JwASSCzlJNrwp+IO5VUhIWFWQvPpDu4I5VEyDuGQqAdy/uCA5XB6sk+OhaxjVXxHgeg0
         v2mKVDpFGmLluABa+W/NBpE8pzKaM3fpNL2Llxktr3Tyb5tSpfq5Z0hxgX52RBEqbBaX
         l7ZPrTkhoRh7eK+eqZnKtVllk5xPDabJO8DfkgEY5cE54rSOapLCBaiRCE0KvO41YIvp
         X4Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738834; x=1797343634;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJXGi0v2/gZRybdcsLq59JmiJLnAizH0LL77Bt3LEDY=;
        b=bxoGWi7VsMAqUGk8IXPaIOTWoAxUA2Puu4LwUUFtcrOJJFl+1nzPQ4Fu7ByqOpypJL
         vtCnW2CrPc1FPd7ajoLuAzfFVcnC+ogxgIqjD5VTkZgHubkEotgDBUVbLdmvueVjPiHW
         8NBl0yqZXZ3PGHV+Oy4PiAwwJbaodyQtvGKSt1/xT5DJ0BpQwjCFqm2feLBKwIjDEzxk
         qnp9p/7hyFK8Q3KmOPe8IfSzA3Nl9fWZvJVXrrKgJzCrD0QVBt4dTjnmas/lmxYJsp87
         k67KJPhV829gdjR24wextX4quuFCpCATmnxcXJEpDANRsglcHzpSUmGWvldEKf89Jcpc
         yVHw==
X-Gm-Message-State: APuU4Z8QNuxaiNXcGvrC6354FT2AFmqkcChHzud+7JfA3eY80mJ7l0D5
	Up6uOnpm61jhFkNPvk69wUsY+p9NAx6owZawv/uQfLbVfn0OadtkhfzrPRFnww==
X-Gm-Gg: AZFdTZeRuLAjTXx/Nd2bFH6jjisxNe+QBhaiMOnYZTXILq0AXgZrhFQ8b7zosaT4fcf
	NDxkEdgFKOtSfWhJPqmG55uIx/I5M8tFK2IVECOaWJTPqzYOAiI6SyTsQ36bvMSzkQE12Jjx/L3
	Q+NxxuwUHMApxSB7BKlCgYf2PrrGZwQnpTkYHMpVIII9D4BIgtjgcwG3ok91q0HFZkiyW8nwAVg
	SLnNSi2jpsy+H7hFzjD+lM+g4bEZxGvekMRoe6+O68iw7MucYB9T0M6zJSCgP3UxYmMPuFLj1Sm
	AnXNuqch3Fx14UCgFIUFrrlZ7Vqzzyvz3lQn3tdC0KEm/ut/sl7KVtq9tf/OmWRzvTGUjuZ+ziP
	rWcSiIO0oywvH/aYopb1o96PffG5byafB6yGYSGTjeU7VlVzWzvZ6LLtZm89veF76uPoy93R1KZ
	doI9yIKR9F6Pc64Gs0xigDSnovV4rHSml5D2sQkP/tSpImLMNcw/UcQUiwp9jK0AMFJUZOXlVjP
	T0qpC1uRpDQvNeGic4D53fuqWTC1MCtn6ha6ej7i2R5KSxTxNyQLgUV/EgurJSYHbcl5Nu9akWk
	v7P0HSTxGXJhgY8kh7y4LEW7Ae2LDoHy99I=
X-Received: by 2002:a05:6820:a28d:10b0:71b:85a5:c1cf with SMTP id 006d021491bc7-71bf20746bamr7120110eaf.26.1796738833466;
        Tue, 08 Dec 2026 06:07:13 -0800 (PST)
Received: from [127.0.0.1] ([172.169.238.192])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef128e7fsm12064325eaf.9.2026.12.08.06.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:07:12 -0800 (PST)
Message-Id: <pull.2331.v2.git.1796738832277.gitgitgadget@gmail.com>
In-Reply-To: <pull.2331.git.1795664279088.gitgitgadget@gmail.com>
References: <pull.2331.git.1795664279088.gitgitgadget@gmail.com>
From: "Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 14:07:12 +0000
Subject: [PATCH v2] refs/debug: release the wrapped ref store
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>,
    =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

debug_release() only calls the wrapped backend's release callback.
This leaks the wrapped store, its gitdir and the copied backend
descriptor.

Call ref_store_release() to also free the gitdir, then free the
wrapped store. Embed the copied backend descriptor in the debug
store so it is freed with the wrapper.

Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
---
    refs/debug: release the wrapped ref store

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2331%2Ftetsuo%2Fsubmit%2Frefs-debug-lifetime-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2331/tetsuo/submit/refs-debug-lifetime-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2331

Range-diff vs v1:

 1:  de64ef157c ! 1:  c067eca803 refs/debug: release the wrapped ref store
     @@ Metadata
       ## Commit message ##
          refs/debug: release the wrapped ref store
      
     -    The debug ref store owns both the wrapped store and a copy of its
     -    backend descriptor. However, debug_release() only invokes the
     -    wrapped backend's release callback. This leaves the wrapped store,
     -    its gitdir and the copied descriptor allocated when the debug store
     -    is freed.
     +    debug_release() only calls the wrapped backend's release callback.
     +    This leaks the wrapped store, its gitdir and the copied backend
     +    descriptor.
      
     -    Release the wrapped store through ref_store_release() to free its
     -    gitdir as well as its backend-specific resources, then free the
     -    store itself. Embed the copied backend descriptor in the debug
     -    store so that it shares the wrapper's lifetime.
     -
     -    Add a test helper that reads HEAD through a repository's main ref
     -    store and then clears the repository. Exercise it with tracing on
     -    and off. With GIT_TRACE_REFS=1, the test fails under LeakSanitizer
     -    without this fix for both the files and reftable backends.
     +    Call ref_store_release() to also free the gitdir, then free the
     +    wrapped store. Embed the copied backend descriptor in the debug
     +    store so it is freed with the wrapper.
      
          Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
      


 refs/debug.c               | 13 ++++++-------
 t/helper/test-repository.c | 19 ++++++++++++++++++-
 t/t1405-main-ref-store.sh  |  7 +++++++
 3 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/refs/debug.c b/refs/debug.c
index 639db0f26e..78d1eb5a98 100644
--- a/refs/debug.c
+++ b/refs/debug.c
@@ -8,6 +8,7 @@ static struct trace_key trace_refs = TRACE_KEY_INIT(REFS);
 struct debug_ref_store {
 	struct ref_store base;
 	struct ref_store *refs;
+	struct ref_storage_be backend;
 };
 
 extern struct ref_storage_be refs_be_debug;
@@ -15,27 +16,25 @@ extern struct ref_storage_be refs_be_debug;
 struct ref_store *maybe_debug_wrap_ref_store(const char *gitdir, struct ref_store *store)
 {
 	struct debug_ref_store *res;
-	struct ref_storage_be *be_copy;
 
 	if (!trace_want(&trace_refs)) {
 		return store;
 	}
 	res = xmalloc(sizeof(struct debug_ref_store));
-	be_copy = xmalloc(sizeof(*be_copy));
-	*be_copy = refs_be_debug;
-	/* we never deallocate backends, so safe to copy the pointer. */
-	be_copy->name = store->be->name;
+	res->backend = refs_be_debug;
+	res->backend.name = store->be->name;
 	trace_printf_key(&trace_refs, "ref_store for %s\n", gitdir);
 	res->refs = store;
 	base_ref_store_init((struct ref_store *)res, store->repo, gitdir,
-			    be_copy);
+			    &res->backend);
 	return (struct ref_store *)res;
 }
 
 static void debug_release(struct ref_store *refs)
 {
 	struct debug_ref_store *drefs = (struct debug_ref_store *)refs;
-	drefs->refs->be->release(drefs->refs);
+	ref_store_release(drefs->refs);
+	free(drefs->refs);
 	trace_printf_key(&trace_refs, "release\n");
 }
 
diff --git a/t/helper/test-repository.c b/t/helper/test-repository.c
index 9ba94cdffa..6184db863f 100644
--- a/t/helper/test-repository.c
+++ b/t/helper/test-repository.c
@@ -6,6 +6,7 @@
 #include "environment.h"
 #include "hex.h"
 #include "object.h"
+#include "refs.h"
 #include "repository.h"
 #include "setup.h"
 #include "tree.h"
@@ -65,11 +66,27 @@ static void test_get_commit_tree_in_graph(const char *gitdir,
 	repo_clear(&r);
 }
 
+static void test_ref_store(const char *gitdir)
+{
+	struct repository r;
+	struct object_id oid;
+
+	if (repo_init(&r, gitdir, NULL))
+		die("cannot open repository %s", gitdir);
+	if (refs_read_ref(get_main_ref_store(&r), "HEAD", &oid))
+		die("cannot read HEAD");
+	repo_clear(&r);
+}
+
 int cmd__repository(int argc, const char **argv)
 {
 	if (argc < 2)
 		die("must have at least 2 arguments");
-	if (!strcmp(argv[1], "parse_commit_in_graph")) {
+	if (!strcmp(argv[1], "ref-store")) {
+		if (argc != 3)
+			die("usage: test-tool repository ref-store <gitdir>");
+		test_ref_store(argv[2]);
+	} else if (!strcmp(argv[1], "parse_commit_in_graph")) {
 		struct object_id oid;
 		if (argc < 5)
 			die("not enough arguments");
diff --git a/t/t1405-main-ref-store.sh b/t/t1405-main-ref-store.sh
index 6d8f401a2a..fca3b7415b 100755
--- a/t/t1405-main-ref-store.sh
+++ b/t/t1405-main-ref-store.sh
@@ -14,6 +14,13 @@ test_expect_success 'setup' '
 	test_commit one
 '
 
+for trace in 0 1
+do
+	test_expect_success "release main ref store with GIT_TRACE_REFS=$trace" '
+		GIT_TRACE_REFS=$trace test-tool repository ref-store .git
+	'
+done
+
 test_expect_success 'create_symref(FOO, refs/heads/main)' '
 	$RUN create-symref FOO refs/heads/main nothing &&
 	echo refs/heads/main >expected &&

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
