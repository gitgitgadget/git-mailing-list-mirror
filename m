Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409095;
	b=uQCPY7TFC2HqzSYAy/OKlzvKx1gKp0XGRG0OEEN6064Ho4t0FU8IQUPohKsEwuQeHTft
	 dSylb50hI4tzb/HsjM5cyum4/QK9HN15weTERdKwiHmDIYXF8aRiTc0i3hYML7kjDxmiC
	 qMLyM6IqtQhjRGlrIO8cvjc2SqqKztEvVLffR4ePgaa/yE2O88jku19kwaRTUlKju+xEO
	 //3ycqktQ73HFZEVtaUag0Wxmb0En01pc/tqTuSZghRDmUVhubz5/7WXaD4FSipYXSOWv
	 jm5A/gSmbK/XLFKRQOabeVncz+zBmf++f9WAJ09+UFSGhOjZdHM+Js6niQjqd8h9yRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wwjDt7J8zQW+1K0G/qviBsWnmgzxYz/qKH5HvqdviIQ=;
	b=FKwtiBll+jRL4WiFXlp+jP/pr6zvOXQhFYE5z1C4MqtGGOaFAF8h14dkSmUaRmxAIbw8
	 wwiIgRllCRbCvuhrKMokeCHipM8+arjVkLLrMIZsM5zFDtFctokgFjsVQ+TZ8LCf06dGf
	 Ep5Ie05ldvr50+z1C+7f4yeQdf7QTyeB26BMGFHo1WwFP10VWRdBEEesWdGhIKQamlOMQ
	 bCGgMuwo8OmpVaVuFEn0SFZ6f1swyZI+yUPxdSkMKVGfoJBKB1lSbAmGBRVT7SSJVbTje
	 CktyHpO3F6JUqDIB8IPphjqFsnK2o5uT7pHMAaEIpvd4AqYIb2hdLN53kzDhPjoP7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRPUpIKJ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9406606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 18:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9406606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRPUpIKJ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so2898212c88.1
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 10:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409094; x=1797013894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwjDt7J8zQW+1K0G/qviBsWnmgzxYz/qKH5HvqdviIQ=;
        b=sRPUpIKJ8pDPdmEx6+RYivBqHJaJnqR2n8HuShZTSyLXGR5iWbeSwAVX1SN5o386y/
         cy0JZlQLBpVIyVFu1qFR07eDzpylo0KgYcyTzv99+3owBr19SvyzRCVb0+p8k0l/8bKI
         SpoZHMYPZFlpBaA7bFlcNEPmWGIUEUZihSx0u21Ec2kjDH39tkkMU3iLPHHQ6PO4wx7O
         NuloqPa0imS9X7QuLoYvDzaT5hi0+Ps+LjKX6AltGt0eI7Y3sgygNV5DQbh27hzzr3xl
         6rkGXZEBOivHnNaXjNgekCK8AE+svJof/0JosgaEItslOZ960DfVIX/nXYaHBnHlJt2q
         Faeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409094; x=1797013894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwjDt7J8zQW+1K0G/qviBsWnmgzxYz/qKH5HvqdviIQ=;
        b=0NqBDrXPHzeBg//SLbFvcNK3HdEF9A0Tw2ZivytzXhnTiCbBBgBLAsI/bhtEcxZT9i
         8PRSsbyPoAHY0coRtEZ7wHOl8BWFna13wzZr4dZtVNM4ppNSnrRB0A1Ka8R0l49LzsAs
         AzzS+fINko0yJiEYL8IWwTEwzqhI70K0Te065BhzzbI0XnIeR/9pj9p/I/nP7udyKp+N
         5uBmCzgnUBNx+2nburMeB3L5MW9DjWaWjUgQlofuetE1vAak/IcWSCjPh6B27n3+ABOi
         +rwDb8P3GEmIVE5m1YMJC0FSX/VwHE06NMxKFqSnRdqqUMC/BJHk0M3j8UZubxiBxsNY
         FhsQ==
X-Gm-Message-State: APuU4Z972M6zFliAwFmO3yC3vEMQqOZHx/lMy44X6WYYng8EO4wvuIa4
	sgtu/ASPoFxzrxcOiuX6LpDBPMM8vpDb1UsQXwyVabSDwjOyWe1A4sGf5eTYUw==
X-Gm-Gg: AZFdTZdsjJHYiJgYT0HnPSu/eb0PG85rF6tga4Q57IAF9oS7aNsUfKmkJ6/9uJ5pVI+
	4Bb2KvJKp3VyjxjkfND9J58Jeu5ZYg4JdGGfgfywHiPC0crGja+f9BdeZ9TVAvl/BWvy+XFY1kl
	1mnELCj+CPT+xbocjw+gvm3RlOHYJUmsYHE8FNNv32djQIT+A2CBEQYqtZ8UIqyxkxkgnz09CUn
	zwEo6b+JBof8NQzx4GkB/eSl4XMQdCQFNvBNjH6MzQYtmn/L3Pc13rW2z4+nyTjb5ll3MNdHI8B
	iNqJv6MjQ0TXdDVaTPfrAqFkd3W9lpKYJFQAWjVNqme/U/q9LBMezQXqUucO8eTVVcAfDZlYNrd
	KUDYiY9yT3i1oLt3AJHS3dG3/Nga7/PjgapIPEvOmujOTbKxyziXifyYAigns/NMzXCKyHM7HGe
	slkVjwek9V1dX1YRjgcCek51FPqOdC9wSeDPLVVbQF7Kf61UKtfNQKAqDF6F8QgmqU3NLrE720m
	93kKW/4cHR8PKvGEr21xuGQWkCm1SbywnRaDc7ErWWkiXuISX00gbkxbYy4prK+piUFVeaUpA9Y
	N6df0kiuw9PoaURVW8Ja7pHusOWt8gBYwBC2KhhrqElngnoH2qwcF6jmCbFPxbrOBAl5XOXjbm4
	FBq1jTkmjC+MiEOhbNBq0PLU=
X-Received: by 2002:a05:7022:b1d1:20b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1b5d705c400mr2602805c88.4.1796409093859;
        Fri, 04 Dec 2026 10:31:33 -0800 (PST)
Received: from localhost.localdomain ([2601:645:c100:ab8f:a453:914a:6bd1:2a12])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm8213903c88.10.2026.12.04.10.31.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:31:33 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Karthik Nayak <karthik.188@gmail.com>
Subject: [PATCH] refs/files: sync symbolic refs to disk
Date: Fri,  4 Dec 2026 10:31:32 -0800
Message-Id: <20261204183132.82882-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

With core.fsync=reference, write_ref_to_lockfile() syncs a loose ref to
disk before it is renamed into place. Symbolic refs like HEAD are
written by create_symref_lock() instead, which never syncs them.
gitglossary(7) describes a symbolic ref as a kind of ref, so a user who
sets core.fsync=reference would expect them to be synced as well.

On XFS, a crash shortly after "git checkout" or "git clone" with
core.fsync=all can leave ".git/HEAD" empty. Git then no longer
recognizes the repository and every command fails with "fatal: not a
git repository", which is misleading since only HEAD is broken.

Fix this by flushing and syncing the lock file in create_symref_lock(),
the same way the packed-refs file is synced.

Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
I ran into this while testing crashes with core.fsync=all. Here's a
small repro (needs root and xfsprogs):

    truncate -s 300M /tmp/disk.img && mkfs.xfs -q /tmp/disk.img
    mount -o loop /tmp/disk.img /mnt && cd /mnt
    git init -q repo && cd repo
    git config core.fsync all
    git commit -q --allow-empty -m one && git branch other && sync
    git checkout -q other
    git commit -q --allow-empty -m two
    xfs_io -x -c shutdown /mnt
    cd / && umount /mnt && mount -o loop /tmp/disk.img /mnt
    git -C /mnt/repo status   # "fatal: not a git repository"

.git/HEAD is 0 bytes after the remount. With the patch it still says
"ref: refs/heads/other". On ext4 HEAD survived, I think because
auto_da_alloc flushes the data when a file is renamed over another one.

 refs/files-backend.c        |  4 +++-
 t/t0600-reffiles-backend.sh | 29 +++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/refs/files-backend.c b/refs/files-backend.c
index 1bdb16c0e7..394c85d9ad 100644
--- a/refs/files-backend.c
+++ b/refs/files-backend.c
@@ -2204,7 +2204,9 @@ static int create_symref_lock(struct ref_lock *lock, const char *target,
 		return -1;
 	}
 
-	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
+	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0 ||
+	    fflush(get_lock_file_fp(&lock->lk)) ||
+	    fsync_component(FSYNC_COMPONENT_REFERENCE, get_lock_file_fd(&lock->lk)) < 0) {
 		strbuf_addf(err, "unable to write to %s: %s",
 			     get_lock_file_path(&lock->lk), strerror(errno));
 		return -1;
diff --git a/t/t0600-reffiles-backend.sh b/t/t0600-reffiles-backend.sh
index 26385aab7d..1aceb19bfb 100755
--- a/t/t0600-reffiles-backend.sh
+++ b/t/t0600-reffiles-backend.sh
@@ -580,4 +580,33 @@ test_expect_success 'deleting root and packed refs in one transaction requires p
 	)
 '
 
+check_fsync_events () {
+	local trace="$1" &&
+	shift &&
+
+	cat >expect &&
+	sed -n \
+		-e '/^{"event":"counter",.*"category":"fsync",/ {
+			s/.*"category":"fsync",//;
+			s/}$//;
+			p;
+		}' \
+		<"$trace" >actual &&
+	test_cmp expect actual
+}
+
+test_expect_success 'symref updates are synced' '
+	test_when_finished "rm -rf repo trace2.txt" &&
+	git init repo &&
+	test_commit -C repo initial &&
+
+	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
+	GIT_TEST_FSYNC=true \
+		git -C repo -c core.fsync=reference \
+		-c core.fsyncMethod=fsync symbolic-ref HEAD refs/heads/other &&
+	check_fsync_events trace2.txt <<-EOF
+	"name":"hardware-flush","count":1
+	EOF
+'
+
 test_done
-- 
2.39.5 (Apple Git-154)

