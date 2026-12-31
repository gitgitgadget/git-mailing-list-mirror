Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708109;
	b=d1Qa0EzREKSik+Jpu4C7LW7S9jfhaKFcdUCZrW2947cStIoLSgccbty1DoNmk7s2u1c7
	 X6ZDftiHJC07vuXkno4ZX1qNQP9VCY2UElcw8uGwvSx2hUszuQavMdaeeFUtDtOT9j4xb
	 UnVBU7DfLsX/WjwIt2+eUXNoXsYP37thV8dokwpC7oglBg+P7nKEEAzq31fWQRTBWWW75
	 GaNINuL58/evwBxQJ1lUJGk651EZglROxax8pE+lJ7ouWIgZOPm3SejdgOUQ0Pc56XZAy
	 SfteD8s2/K1fnaeMC9QM7vaI35rEamrz6U0mVX+j3E8gPUNAh7BY8g3uZWeykc9CUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yIzjnEB/VswpQ0uAvT8bd4ErRhMFMkDs9hSBIV+ROsA=;
	b=SQwVIQBx1Xl7YrwAJKylGD4yT44ZEi8REl2NEJ8VKDTV9y0Dp22JrPcuF6szC3HSFVMi
	 SFC9yBrJvGWjthcUxEzB1joF6UMIElU0VDqu3iBL237gTzIP/Q+W21waouxYNUlhJds/f
	 urZaeU33q07JZ9x5yMzwo52W7XEeX/xoQ0rPJnvQ2+bGzzXIf4leOQGrUh53xSxghHa1i
	 o77p8VJB0Y1jU0jd3UCgRe3pXjcbK0/NPavIK1XsKRY5XXrTjE7NCLE+LfrZHIZhehclF
	 6Jsl0KCnWriUJ89/Fr82+SxZCuMDlDMOMx5SoDI8AYlkiPZpWQ1DIg4MA/AIwvRHJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GqQ/o6rj";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088E9606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 09:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqQ/o6rj
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866709790c8so4498592a34.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 01:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798708108; x=1799312908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIzjnEB/VswpQ0uAvT8bd4ErRhMFMkDs9hSBIV+ROsA=;
        b=GqQ/o6rjYSUfKxmL5Vhtf/N4rX0BAplM5gWBQrZQPRitw/ImBVEfQNrKhG9ez+ji7y
         N8LxjTnkHw9TuTDYoIykvWb+iAi0lq87ANtS/q4W+pp6iFTx9wbEEhVCAZqK8wJVowg8
         3kWYlmn8YbQoygiwNaedgJ4Zq/0/LOdKL4mCqEXKTEVp/gVo0YklaqrEhgbEg9TMyqN7
         K6N7NHYuaNV+nRuKcVJMpHxoOMPVJzrjOcyxxWZ50n6AuDgXQ++2n8PmDZE51xEpuPf+
         tZSV1sZqZqE9lqGz3QsSXH3FKjoTkMyrU0NdHT7w6gRUUL6b0qOlItqD+qfYSvqAHIGn
         W5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708108; x=1799312908;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yIzjnEB/VswpQ0uAvT8bd4ErRhMFMkDs9hSBIV+ROsA=;
        b=iIYwlTOy2WJ2gxstzVVvAfObYRt/+d6ovHmyZyWYi6bxnWpyJyh8D8s0xcu67eqQkc
         B45BN6eq9WDJGkdLHo+1ryWbP2J97YuJ4y7EBzTwIeO9gkEHhm0A0ZmlsN6m00/dbeRH
         Ofi2x7uTAl7OZvD/744mLuTZbRcWDLugngdC80uq4UULfBbTb94ppDzT2U1noM3QAx/S
         t5g1Bx3HqrUIgT5YVNMu+kzDmcxolev7LJ5UspYc3wakj7oW8kF0h1pwJFQs7XFMWqqq
         fCZdbWvBzZ7poIo2bnzm43l/Xyl5i7NFNnmR5eW9BSCipKkT/SkGb0vXbSeQgbCrClWF
         Ixug==
X-Gm-Message-State: AB4q+uGW3dqUfxp62HlWVkAVxhQWxXgBZXj6AxBX8KT2WsbSUbeT+O59
	NvBSY9ceJCwWjqs/WSybD/C7hy9fmXSJO4+kQ86JjImFnC9mqykAHkYj7aPp+WNgIGQ=
X-Gm-Gg: AZFdTZdgB4jf9oflnS5xo3gfE6NLgf6Kk4bxiPYt++qPEwE3qdqaMdjLOI20aqAtHHS
	wUDF4akXeapH2HK7N/92KC2xYEpNTV3Lsfetrl8Rtcexs817C73gQJvsolnzkG5yIaXRKW2/0y/
	Jf8gp1m9iW+Xro6u18Z00Hk4fVUBHrWdgIxu2n0QIW/XabySDAwAM61SQ9namxiM/n9ovDBe/4j
	AwD0cJod+cP+AvPPa1QaNb5ETnzuTMsbNrP6n1b/0h13P2fQ1qvOM2eXTb34+DgDmgBYw+JWz/q
	HuMUG0U2GkZE/VfXN3JFoKii51C8GF7zUAqpgc4UrXrdax3vpfoaEtm5zASh3ePpHbytSJpyO6q
	4rZ+TOXOti3EqHkFRve1h3sUe8Mo/Dtsn15Mqzb/pJEUF+2WtfbJuS0+ILGm5mPDtSuk+UjICxU
	tvkE2ct9XYjq6rZ4CPW/FWElrt13VORWJ8ELUvTw1tee7LkhVLhKWrN2rpr50HH6DpEg+Ql5NN/
	GHRVg4brFivY0Vb748g9L7eZ7d4fOQcmSNjGNtwSRkBZY05H6BWW9ZlUgwDxejaaZhl4tMWdsXJ
	RmO8RGt0lmoyNbR/70xkoCkXgeEaiJ9whVehxdajuX08IUxnvs4fHT7yElNQtVj+q9uF+qr+kzB
	KmaLWdmdiIlanstYI6NDKQf+jlcJnLrGvg7Kdc9/rCRUtnEynDQRkjg9/sE7rEobgYzxmHQ3u5h
	r2kyEzVdI4n5x+57dHvrNCWKceW+mYh9CgFu1G4y+i9+s=
X-Received: by 2002:a05:6830:440a:b0:866:9034:3ac1 with SMTP id 46e09a7af769-86690343c41mr23954008a34.24.1798708107950;
        Thu, 31 Dec 2026 01:08:27 -0800 (PST)
Received: from argenisleon-ASUS-Vivobook-S-14-M5406WA-M5406WA (106.189-202-145.bestelclientes.com.mx. [189.202.145.106])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm34389569a34.19.2026.12.31.01.08.27
        for <git@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:08:27 -0800 (PST)
From: Argenis Leon <argenisleon@gmail.com>
To: git@vger.kernel.org
Subject: [BUG] pack-refs --all can lose a ref deleted and recreated while it prunes
Date: Thu, 31 Dec 2026 03:08:15 -0600
Message-ID: <20261231090816.275959-1-argenisleon@gmail.com>
X-Mailer: git-send-email 2.98.0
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

What did you do before the bug happened?

Ran "git pack-refs --all" while another process deleted a branch and
created it again with the same object ID. The script below does this with
plain git; it needs no tracing or added delays.

What did you expect to happen?

The branch exists: "update-ref" created it and exited with 0.

What happened instead?

The branch is gone once pack-refs ends. No command reports an error.

What seems to happen (deduced from behaviour and a system call trace; I
have not read the source):

 1. pack-refs renames the new packed-refs into place and removes
    packed-refs.lock.
 2. Another process deletes refs/heads/a, which also removes its line from
    packed-refs, and creates it again with the same ID, as a loose ref.
 3. pack-refs locks refs/heads/a, reads the loose file, sees the ID that it
    packed, and deletes the file. The value is no longer in packed-refs.

Results with git 2.98.0, files backend, Linux 7.0, ext4:

  100, 1000 or 5000 other loose refs    lost in 20 of 20 runs each
  5000, with --no-prune                 never lost in 10 runs
  5000, recreated with another ID       never lost in 10 runs

This report and its script were prepared with the help of an AI assistant.

    #!/bin/sh
    # "git pack-refs --all" can lose a ref that was deleted and created
    # again (same object id) while it prunes. No tracing, no added delay.
    # usage: prune-race.sh [NUMBER-OF-LOOSE-REFS]
    n=${1:-5000}
    dir=$(mktemp -d "${TMPDIR:-/tmp}/prune-race.XXXXXX") || exit 1
    cd "$dir" || exit 1
    GIT_CEILING_DIRECTORIES=$dir; export GIT_CEILING_DIRECTORIES
    unset GIT_DIR GIT_WORK_TREE
    git init -q --ref-format=files r && cd r || exit 1
    A=$(git -c user.name=a -c user.email=a@example.com \
    	commit-tree -m A "$(git write-tree)") || exit 1

    # Many loose refs, so that pruning them takes a moment. They are pruned
    # in reverse order of name here, so "a" is the last one.
    i=0
    while [ $i -lt "$n" ]; do
    	echo "create refs/heads/r$i $A"
    	i=$((i+1))
    done | git update-ref --stdin || exit 1
    git update-ref refs/heads/a "$A" || exit 1

    git pack-refs --all &
    # wait until the new packed-refs is in place and its lock is gone
    until test -f .git/packed-refs; do :; done
    while test -f .git/packed-refs.lock; do :; done

    git update-ref -d refs/heads/a "$A" &&
    git update-ref refs/heads/a "$A" "" || {
    	wait
    	echo "no result: a could not be deleted and created"
    	exit 2
    }
    before=$(git rev-parse -q --verify refs/heads/a)
    wait
    after=$(git rev-parse -q --verify refs/heads/a)

    test "$before" = "$A" || {
    	echo "no result: a was gone at once"
    	exit 2
    }
    if test "$after" = "$A"
    then echo "ok: refs/heads/a is there"
    else
    	echo "LOST: refs/heads/a was created, and pack-refs removed it"
    	exit 1
    fi
