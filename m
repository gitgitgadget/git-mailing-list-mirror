Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973951;
	b=32LwuF8WgHFjNN8fVLA7Scr3CcxNkb6oL4P+I2pmBRv9LuceqkZCATRAniTjmQTf7ebc
	 bDS4PBY7RWT8AlxhVex48/498ittRDAkQ4gOi8mtaH6THqEfXnnOMNSbOl3IpBluXrWoE
	 s8doVk11gqXUyosyDAyGrHYMMys82rDKfUWW7F++kuOuLeLO7DJz0B7e6uBE2uJJR0jrd
	 +j/sx2Ag2U71hq7opMCE/AF/+aqCTueiDyvLXSw3IXe2BKiRvR04oQu7VAsUIh5aOJLxm
	 OHLxMg6L1cLZasfW8oT6GpH4hrw1aIVs3a7yw1LldJl7rVwNFcFxhhmctdFrLHyzTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YjAYoxIxjxFeR12bdnled1mCyL2a+I4V7/1VpRcpfCE=;
	b=oHfaWEv9jJUh6M01TYjSI6OJm0cSRU56LMRzQoRFotTY5uubLZfFwRCVc/Bym+S1ESTI
	 0lWRu+my1Fxt/4nvmpN1tGltyCvJUX6NGjcDT8J6G4fOAEnWlJQ4GovaydcNOovxqOv7r
	 bLBO2igTIIerZFQC4tYwXvx7kPk761C1wsiBcuuWtWlkpVtPPjb0PAW0NFlImArNeK5jD
	 IqWNplu1WuTPbTNWfWt3R8DMnSDqZVXgYnpcBa03zLjB/0lhBs1PqI1xbSsjG0OYwEOHm
	 73syCOtXogR0CDpr+bYuQjqPoj+NY6AT9EMadCfGpiti7EK/sgGvIq5hZfROt0B1uVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUthhTXv;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23728606A337
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23728606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUthhTXv
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f712c0186cso8103225ad.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 13:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973950; x=1798578750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjAYoxIxjxFeR12bdnled1mCyL2a+I4V7/1VpRcpfCE=;
        b=kUthhTXvtdAaXQFi7JCerP9ryCkKbEr1nJwXZWl5u/x6oAUGN4HbDdo6brU2bPWjMX
         ax6A7k3saVt8LLEmE99G44lfpJws+Z6N98kebIDq5JPAt5QyAopKlY66hLGqW4i7pZCA
         lVtWNVlU+G4U7rujktKh41UHbQoFEElSdv1yx7CmnS1hGOz4jkWmORMUe9n8Rwst5y1b
         5AgOG4J+Va4mLjCB0NEcH6+NTlPcu7e4pFNLZXBK43e4AifKWlmR9PQM4NGZxk0kjV7R
         +NJBo7kU1luo01eoT5FHrvqtaWpTdDjQgL81tFTeNHSqv00PbwT56skwVmrf2o2ZlVFJ
         VaOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973950; x=1798578750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjAYoxIxjxFeR12bdnled1mCyL2a+I4V7/1VpRcpfCE=;
        b=O8+eU+cynnfJbkvnDWG+jtPr/nZS99WQJXynUSAGbSNfxp7ft052ZqJZvqCVWt81kx
         C2Ztk6QvRYGYoM6C85TeXIzF20ru+w6nCOU7VSyODCPE05ck/XR/fIV7eqIdzrL4BeYh
         gIRDC66NREm+UnuhuDlcS72aPt9+xfOUVSqAbVXZPTrVpTSpKcjARQOiC3nU0VA3UUYw
         demFd9Au99ZVv0KEbxtVDBJCtqL8IL5tqUw6tfPuRdOWrptl3dSxAS0bxlt9A2MbQDSJ
         yh0WQZaEY9vfBTyABGFL7Zd4YuHloPbADs5LUyIe+32IV4dP5IgKnMVFwsLkaVY6TTFB
         yr5Q==
X-Gm-Message-State: AB4q+uEhv2ZxVT0InHPBfzII3ciaKIki8BYqvPm8MRFdgakSoqRlancp
	5MJgFmpjJjXbAFCq9K9TkFHZUjoo9YNv16hfAMIK8WSBY5dvSo6DwkPQV8OyCuoN
X-Gm-Gg: AZFdTZeeQEnhJRe1c6mFDk8+nlzyg6OIbGxjsz5SMAklf3ntv/f/fw0rs4uOcoZM+3i
	eVuS2T15qnqlfBu2E/NtZj3guJsbIFZCt/ZDBxj5yipJog+OfiUCDnOx+CvNAEhj9uwz8NHOB3s
	yKa+mZIFbdZ4C7uTKUP2/zN1irdjYuXNYxFuNIgs3EXLmKoM0881sAUKfWf7EySVFxDmmIEGb2H
	C1m7eukHDxRIkuGDVZ8/OZH2g71x80uPv+nwZQN5A36GYULplmCLsPsAZjMkvnR1e/LUPEJbZrJ
	/QtrZ2wdVBCfBLkREzsLoo27pGejreHRN9niAHzKqqXFHGyXxhKd8fV6f/TSxbCV0FwLJatD9Yd
	cHUV98E7qMkl1WDRVcOVTii55CD+fC81iJXUyvzNDCeEzwMk2Xv1Nif66q+2PyyFsc5R3OtDM2i
	0BqYakQkWEMVNwJvXhUWrqAmoRJ+G0Oghsj2vh8ZLkTUdcKMf+MqMTAaDQve3YFPjg0PPogkZLe
	SUZVzg6ATjmnuKV581RAe8NUyi3upQ549dG51IGX4op0T+4nWgrzoUP4I3wr9TAb1BUgKvLhrF/
	zw9SjKz2UhasgwJkvwxboJWtkUF6jQ2Zk36zxyaUjNaHLSE2rCtTuv5nzTqui4zKKybXLiM=
X-Received: by 2002:a17:903:2302:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f77233b21dmr33799655ad.62.1797973950311;
        Tue, 22 Dec 2026 13:12:30 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm4808395ad.32.2026.12.22.13.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:12:29 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v3 1/5] fsmonitor: remove the right reverse entry of a watch on Linux
Date: Wed, 23 Dec 2026 02:40:36 +0530
Message-ID: <20261222211040.159899-2-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222211040.159899-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261222211040.159899-1-agab0323@gmail.com>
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

The Linux listener keeps two maps of its inotify watches: "watches",
from watch descriptor to directory path, and "revwatches", from path
back to watch. remove_watch() looks up the reverse entry by path
alone. Two watches can be known under the same path for a while,
though, and then remove_watch() can take away the entry of the other
watch. From then on the maps disagree, and the next rename of that
path finds a watch that is already gone, so the daemon aborts with

  BUG: compat/fsmonitor/fsm-listen-linux.c:144: double remove of watch for '<path>'

Renaming a directory onto an empty directory B and then renaming B
again is enough: for a moment both the new B and the replaced empty B
are known as B, and when the latter goes away, the entry of the former
is removed. Stale paths of watches below a renamed directory lead to
the same state (the next commit fixes those). That is what happens in
the "move_directory_up" cases of t7527, which run right after
"move_directory_contents_deeper". The daemon dies there, too, but the
tests only notice when the crash leaves a core file in the worktree.

Let revwatches_entry_cmp() also compare the watch descriptor when the
caller passes one as keydata, and pass it from remove_watch().

The new tests start the daemon with GIT_TEST_FSMONITOR_TOKEN, so they
can tell whether the daemon that answers at the end is the one that
was started: a daemon that died is started again by the next query,
and the new one uses a different token.

Tested-by: Dirk Gouders <dirk@gouders.net>
Tested-by: Nicolas Riebesel <nicolas@adamatec.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 compat/fsmonitor/fsm-listen-linux.c | 14 ++++--
 t/t7527-builtin-fsmonitor.sh        | 68 +++++++++++++++++++++++++++++
 2 files changed, 79 insertions(+), 3 deletions(-)

diff --git a/compat/fsmonitor/fsm-listen-linux.c b/compat/fsmonitor/fsm-listen-linux.c
index e3dca14b62..8b5fe492d1 100644
--- a/compat/fsmonitor/fsm-listen-linux.c
+++ b/compat/fsmonitor/fsm-listen-linux.c
@@ -60,16 +60,24 @@ static int watch_entry_cmp(const void *cmp_data UNUSED,
 	return e1->wd != e2->wd;
 }
 
+/*
+ * Entries are looked up by path. When "keydata" points to a watch
+ * descriptor, the entry must also belong to that watch: two watches can
+ * be known under the same path for a while, e.g. when a directory is
+ * renamed onto an empty directory that is still being watched.
+ */
 static int revwatches_entry_cmp(const void *cmp_data UNUSED,
 				const struct hashmap_entry *eptr,
 				const struct hashmap_entry *entry_or_key,
-				const void *keydata UNUSED)
+				const void *keydata)
 {
 	const struct watch_entry *e1, *e2;
 
 	e1 = container_of(eptr, const struct watch_entry, ent);
 	e2 = container_of(entry_or_key, const struct watch_entry, ent);
-	return strcmp(e1->dir, e2->dir);
+	if (strcmp(e1->dir, e2->dir))
+		return 1;
+	return keydata && e1->wd != *(const int *)keydata;
 }
 
 static int rename_entry_cmp(const void *cmp_data UNUSED,
@@ -148,7 +156,7 @@ static void remove_watch(struct watch_entry *w, struct fsm_listen_data *data)
 
 	k2.dir = w->dir;
 	hashmap_entry_init(&k2.ent, strhash(k2.dir));
-	w2 = hashmap_remove_entry(&data->revwatches, &k2, ent, NULL);
+	w2 = hashmap_remove_entry(&data->revwatches, &k2, ent, &w->wd);
 	if (!w2)
 		BUG("double remove of reverse watch for '%s'", w->dir);
 
diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
index f2770e9056..e0c4fa0aac 100755
--- a/t/t7527-builtin-fsmonitor.sh
+++ b/t/t7527-builtin-fsmonitor.sh
@@ -1429,4 +1429,72 @@ test_expect_success UNTRACKED_CACHE 'untracked cache is checked after a trivial
 	test_cmp expect actual
 '
 
+# The daemon started by start_watching (with "--tk true") must still be
+# the one answering: a daemon that died is started again by the next
+# query, and the new one uses a token id that is not "test_00000001".
+same_daemon () {
+	test-tool -C "$1" fsmonitor-client query \
+		--token "builtin:test_00000001:0" >"$1.token" &&
+	nul_to_q <"$1.token" >"$1.token.q" &&
+	test_grep "^builtin:test_00000001:" "$1.token.q"
+}
+
+# Agree with a full scan, and still be the same daemon.
+check_fsmonitor_status () {
+	git -C "$1" status --porcelain >"$1.actual" &&
+	git -C "$1" -c core.fsmonitor=false status --porcelain >"$1.expect" &&
+	test_cmp "$1.expect" "$1.actual" &&
+	same_daemon "$1"
+}
+
+# Commit a file in each given directory of a new repository $1, then
+# start a daemon for it and turn on core.fsmonitor.
+start_watching () {
+	git init "$1" &&
+	(
+		cd "$1" &&
+		shift &&
+		for d in "$@"
+		do
+			mkdir -p "$d" &&
+			echo a >"$d/file" || exit 1
+		done &&
+		git add . &&
+		git commit -q --allow-empty -m initial
+	) &&
+	start_daemon -C "$1" --tk true &&
+	git -C "$1" config core.fsmonitor true &&
+	git -C "$1" update-index --fsmonitor &&
+	git -C "$1" status
+}
+
+# Rename a directory onto an existing empty one; "mv" cannot do this portably.
+rename_onto () {
+	"$PERL_PATH" -e 'rename($ARGV[0], $ARGV[1]) or die "rename: $!\n"' \
+		"$1" "$2"
+}
+
+test_expect_success !MINGW,PERL_TEST_HELPERS 'rename onto an empty directory' '
+	test_when_finished "stop_daemon_delete_repo onto" &&
+	start_watching onto A A/sub &&
+	mkdir onto/B &&
+	rename_onto onto/A onto/B &&
+	git -C onto status &&
+	mv onto/B onto/C &&
+	check_fsmonitor_status onto
+'
+
+test_expect_success 'rename a directory again after its old path came back' '
+	test_when_finished "stop_daemon_delete_repo back" &&
+	start_watching back T1 T1/T2 T1/T2/T3 T1/T2/T3/T4 &&
+	mkdir back/T1/new &&
+	mv back/T1/T2 back/T1/new/ &&
+	git -C back status &&
+	git -C back reset -q --hard &&
+	git -C back clean -q -fd &&
+	git -C back status &&
+	mv back/T1/T2/T3 back/T1/ &&
+	check_fsmonitor_status back
+'
+
 test_done
-- 
2.56.1

