Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914519;
	b=ckRCp54+eFeZQTStq/w6OSrNAasQLIgh8+6a/VGwkjqjNG/C0ANhhZe/ka/uifKvqQhr
	 w8kfu3Db71O9e6H1COXaVOQcexhSIGcUkZL//tFPz8EVK2hf19Fx8CU0CaF5J0m3hftX4
	 4Y1YK2pucnMUFj2kHpZn3zWhJt7fCWOj5ZS4JAhnHRIOCuC0Cln+HpGXghh6yB5SLs9EQ
	 MvOtKL0tyqAW4h6pkJvgcMguZXqiBD8zoHvywh2Xm/0FZEoTp1yHLQK5sfRuqPNYllyI6
	 gTTynjqyh1nZ/NRekuXkxt3Puw0JVRXVeY7yoRY3BjeDHKcceosuoS6v9zW7kY13sYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kNreHy8CY51FVdhd8DFKDnbV4JKISxxySNF/jk+ARpQ=;
	b=gvHoyZQLnwq+S+UaDeyLJwPVenyOLoelHxdfQ6AuVDoSdLpAYavEqgAlLs0/1DeBh4jL
	 THLBUBzhA7Q8I5V5IUhwFFw/8tW2UpkuLeXsUZHW4UVlcFbv6HhqtMIGMSgC+nUSpbVAs
	 HUYok52vuF6dHZIjw4/Q1QHA8ZjgfzJxFtkZx4NF35BVhV/MLEsGoD8F3Zo/Xr6eJA8w4
	 AXiz8opF5jOPLIWUhbhgAsb+E48EAiC0uzUOKEbUHH2YnHGP5Cr/Q5hjAvhd760R+i7BD
	 +WHfgL6W1Nqk1E7YndMOAu24JILykTCyziEDK+o9tWsWJxdHhZSwKGTWnv2CszIF0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHl41KHz;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D22606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHl41KHz
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389abda70cbso2979406eec.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914518; x=1797519318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNreHy8CY51FVdhd8DFKDnbV4JKISxxySNF/jk+ARpQ=;
        b=gHl41KHzPfD3C4S4y5w4k4n1waA1Z9TKIX2FhqtQ1Nqk9NDrsmsgJi2iQKt8Doprxf
         vqe1zYSwFSck2O9Pwjb0SrBVKKacYgwN1dT6xTRF2u6WUUER2S4vKoRYsps0BbIh5/HL
         iaTwolP5Q5/ZMLMopLDSxc1tqtroZjHZ8OQuLekhdI1dDGYYtQVaxocqIx3Igp9NMa61
         HvyBlLTICh1OmIjG7CCT/VwM8RpSLUjxvDMTrtol9zJ5VmeZU3jbta9IN7hGkXivGQMk
         qRtkYCyPFbwIJKg2exxPWcArS5zoqs7e9fKV2JvtZ3AElOc8Z9b4un//ytpX/3V2z4QS
         vtrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914518; x=1797519318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNreHy8CY51FVdhd8DFKDnbV4JKISxxySNF/jk+ARpQ=;
        b=UwCcoI0ImE4bsXtaTuGllpWLIV7YzNNFEU+iE3qCKgL5B6tJLhgr5yvnywIsKqjGdz
         k3XbhjkKx9ENgVXsAaFyAldIuvL80xuUe/5P/n5OAO1s2NLNctjyP7Gv5v0ZOWiZKFWg
         axA45RNWZqR0z7bCuVDKI0t4FnpYx37sN8kZUu1kku39xjJ/0Mg8q5gXrHXC3piiEEVy
         +m6R8W6NXh4P43vssaI+exZsbyFl31cYgSr5oMDOgKCZxr/pXIhKonW6XL2PYDizIU/T
         3vXwGmTT0dqCZ25fca2HR31hJeFtxKbsxNodXI5uEzzYKEI/HWkAp64tGXEkDm72MvYw
         YmUg==
X-Gm-Message-State: AB4q+uHg0eP0IKP+qHjWF4qG9u1uw44jYZymb8Uh9vo3rZAA3M661/HJ
	7dvR8AaF83Zf4FTBsk4xfLmjfq4QgRbag38Pg0WBd3QVic2WD8FoIrcRV7U06D+q
X-Gm-Gg: AZFdTZdvKXancltaSbh3W5VlIB269U/ruHNf03AiQiosWiZg/fvATNxVHpIr/uO1PSa
	rkcmjhMmmArdlvnZ6MRkaTTaZhRq6Ipl6P6pBB3L1iVXGDK1HcmsnZCDG/qqKZlm2RSS+NJdgJO
	nHrln7xSF7oDwY86BbAzXJcKXhXVIKFvXkDOBSIv1TC0NkSvHXVao44W35bHOwO74a0wJG24Vtp
	GdmE91sTtRtkg3n36fmzSWTvBPAskkzV1oU9GN2+C9gq0wNe8ochjlAog3WN95eU11nb7Mj9FCz
	c8t2srupvawQqW6MTJKCil9ZIHg5TY/zRk8w+x2rIOa7l5oA+E954llWOhqbKTBqRiBXqOi53Vg
	Qw9AqttgcKjE6eO/Dv1PyzNgfeYGpD+H9AvmVhis9qm23kPSUknndlMbtwnt9NjATsAaoxovCpX
	twT2Ul68U81vSDUzTYCmSbyit8xbrvo0zT/026MaaBzO1sAP+BGQYrjk//MnTSFhRsDK0rTWVt0
	1Lvj+meUkhpMhWD6ZwMoPCRK2OWChtWvxgC8LG5qtMZgNWLV03zJjMQM8UNiOED90RDH/Ahf+nb
	NUP/bWBVVYVEt0SxkHtA7QY2P8OX
X-Received: by 2002:a05:7301:4184:b0:389:d450:8e4d with SMTP id 5a478bee46e88-389d4508f3fmr2311895eec.7.1796914518282;
        Thu, 10 Dec 2026 06:55:18 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm21835829eec.15.2026.12.10.06.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:17 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Nicolas Riebesel <nicolas@adamatec.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: [PATCH v2 1/5] fsmonitor: remove the right reverse entry of a watch on Linux
Date: Thu, 10 Dec 2026 20:24:50 +0530
Message-ID: <20261210145455.1460923-2-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210145455.1460923-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
 <20261210145455.1460923-1-agab0323@gmail.com>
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
2.56.0

