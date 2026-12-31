Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708122;
	b=ZQ0sgCxPyfYaUvOWr15ooE/RzAqIvNodNuZhQQWtKJ1vGGPimayNvY2wWC3MIlXx9JAR
	 1golAGw2xmvvRK/lYYIa30DZRs8SYyiNKqecNaRxqJ5MF03x7OIRB/aXhj+BUgimiwr8L
	 o/+693sQexHoiNTMTB3GsTX7oNLCEXHCDet7KLE7uLRUdlL55sv7YMfZN0vqn0HNLRhyH
	 NHDlGEAjoOroybRnQY8t/eYVEGYhLcO43pMzIjYQGAy5ys0URmikPKBXrgJN5XhYltDKk
	 kQEvhQIZVUH0E+ZKaNgsDTQP8QdP4bm77tpKCP1349FMM9GPUB/76jiCEFUe14QKNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I+ZI2BjrPz/LxiTP+4Mp79DiiOM1w2bUF2bwlEacF9s=;
	b=qCvr3EVWXErHUX5X05tTPq86fQDQOCSVmE7PC0pCZ+iCqm/+3IjoFKAKmzH7/jtHdRbx
	 z6i5yCkQwsFkLYYAesJfXtaJhRZ2P/furAiPKVKJtMJxvZV5tBa4mfSea9YeGhYs35Dxq
	 BM4dFpS5KDzt6D3qPQ+VPs55nW0cGnKFRYcf8AG6BpW0VSzQ2nQipVJfGx9oDlxfUR69/
	 Xqyye4o3yaqSAmp0PbdPkTgmNgp1/qsvCbEGTJ4hnJG0XMZOUv2ESNoOTfsRLhRqNzFFU
	 Csd/DpQyPXXw+4XK2NSv/kUWUwq/aRd286pj/i15/FoA8cHac8WDE8XOXA+IcC3/CZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vcs84FQE;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11690606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 09:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11690606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vcs84FQE
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6e560e00a86so4778540eaf.1
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 01:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798708121; x=1799312921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I+ZI2BjrPz/LxiTP+4Mp79DiiOM1w2bUF2bwlEacF9s=;
        b=Vcs84FQEhE7vKXQMKW8MjJUfT9ik1spZsSK5+or9zkmEXdd5IVvrz9OJFgEjfFdVb+
         o01eMmwYvTeTIMlWy10ck50GK0U0vXG73rfS+M9bL5HlYVsJs+7Zoz3D98Ed8Gy9juS7
         k2rGDUtBk7K/lJ9TAQyRRLgCxDG4wLcOMWG7+FAKzp0gWjcSHJ26eDXOswzW5EyBi02L
         Br3akVx5ZHCnkit7ZIwwg4g/b1n+h+2PKuSqT38ET0edj85SMh/5krdZ8hkhsnGsSXfH
         lkfU2WjKZC2ktvODPR9PwC9vncsFt+hOj2TTYauMuTwZCUkNsc8oGy1eGIJzY+6M47Z8
         KgEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708121; x=1799312921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I+ZI2BjrPz/LxiTP+4Mp79DiiOM1w2bUF2bwlEacF9s=;
        b=Ru+T3s+fsENF0zUeJx+bE79sNBQXoLF8oRbt0pb4+SHZ492lCHo2tCu0gAz/T1TEE8
         HNT54wBa1MAZHIoA5rafdG83DPJ5Th/75T/ugWVgTuB5Yv2Umaklrt9VcY0+EglaZqd5
         7tfN/7nMdEFFezhWzlhKJg0NGQ+tq0/twN5lW739LqcGsUvlR0UTFLT+SjPQzsytURxR
         kzcaH91imKxSq/plOdcKw8cJcd1GRHBT0QwT5gTfVFsVQ1bc58y0dX8FSZiJYl0O9A8g
         gJDVSfexerIkCBsVp38A4IfNSjzA5ACb9Jev+OhKCZ0NSrXS+j6VJFV5HY1nOnoopdD2
         sLbw==
X-Gm-Message-State: AB4q+uHh+B4wpG7jhSdpABDzxx0ZUTOaVnv3HMPHgXGAIxIgzAcbjM1X
	nmoEWYX+eV+bKrjEgfyEtW37WVaLK/VsiG9XmsQFi6sBGrkYxW9Rzopb0FyXA5wFclM=
X-Gm-Gg: AZFdTZdw3AnS5Ap3oOGRVFVhHZ+9NQytKIT/vPGbud15fxVUy/JkCnLpUlT9MSAUUyS
	NOV7+qv4S1pa9LuJDTMz2kHrfPeSrapmLU/k+AdknLsXgFPnVqVK0GzTR6UWKTkNeEdicLCWVE1
	q4vz/YAisCPU3yU5BrdgpC1dbqFTNq1HXVW5/2N52qnHFT4+SPRt3rCUCAgpMDQzTRei4QdI42H
	KujrRhdsJ7HWoPztYTlKuII1GNPJJGtm+5x6pFJrx6mrkOykPN1/jBb2lKeTj+JZuV/mrNXiPbz
	u8+8XBw4MNNxHqb86NQcNE/c65LPWfxinMJHdxlG1IroRLztLyzaap0vPhSKcLtQZGrgEfX5JsX
	8HJPkhWvH7WZphTWOLoy28KvI+4Rp5sAuyw9aNrbZ/02dZ+gqB7V4p8aXmydFNyL4WRUhfSW/Gc
	5At6yCtN0RafFTMNwQKerK+xD5KoH3MLUNUKiP329xcqL3y37EpYJK/dFMzPPQpXX0sMhIGP0Ho
	sTJJq7/udKgP/rmqJ1IDDl5dTrlFO2lBSqsu8VmZd290bpk90rARk+Qp59M8K7wyKVSVkoPcwc9
	67S3rxE7SQy0DD1dkgQyvdKSgFiGtlOPY6PKkEG8eG6f4fPzaC98jrlnb4v8K1QHZnVHLLaG6vI
	BNVgIQJOSLAHZ2Cl1Awvi5JmZ5BVI7edjjjOxXQl8P/+IuQQBzwo1UjbmW0Q9Izwu5zf0ITSGEF
	4mKJZM70onxgEtziWKFiS7xQ==
X-Received: by 2002:a05:6820:55ca:10b0:6b1:a812:987b with SMTP id 006d021491bc7-73ac49a2ec3mr15103895eaf.14.1798708120914;
        Thu, 31 Dec 2026 01:08:40 -0800 (PST)
Received: from argenisleon-ASUS-Vivobook-S-14-M5406WA-M5406WA (106.189-202-145.bestelclientes.com.mx. [189.202.145.106])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm34389569a34.19.2026.12.31.01.08.39
        for <git@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:08:40 -0800 (PST)
From: Argenis Leon <argenisleon@gmail.com>
To: git@vger.kernel.org
Subject: [BUG] update-ref --stdin can accept an outdated old-oid (stale packed-refs)
Date: Thu, 31 Dec 2026 03:08:16 -0600
Message-ID: <20261231090816.275959-2-argenisleon@gmail.com>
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

This looks like the packed-refs race that was considered possible but
unlikely in January 2024:

  https://lore.kernel.org/git/Za5ELqZps0DLbb5q@tanuki/
  https://lore.kernel.org/git/20240123003244.GB827890@coredump.intra.peff.net/

and a relative of the one reported for "update-ref -d" in 2019:

  https://lore.kernel.org/git/20190730063634.GA4901@sigill.intra.peff.net/

In 2024 nobody recalled a report of it for packed-refs. Here is one, with a
script. When a ref only changes its value, packed-refs keeps its size, and
here the inode number usually came back after two rewrites.

What did you do before the bug happened?

Queued "update <ref> C A" in a "git update-ref --stdin" transaction. Before
"prepare", another process moved the ref from A to B, and packed-refs was
rewritten twice within the same second. The script is below.

What did you expect to happen?

"prepare" fails, because the ref is at B and not at A.

What happened instead?

The transaction succeeds and the ref goes from B to C. The update to B is
overwritten without an error.

What seems to happen (deduced from behaviour and those mails; I have not
read the source): the process reads packed-refs before it holds the lock
of the ref, and later uses stat data to decide whether the file has
changed. The second rewrite can get the first inode number back. If size
and mtime in whole seconds are also the same, the old contents are taken
as current.

Results with git 2.98.0, files backend, Linux 7.0, ext4:

  default                            update lost in 18 of 20 runs; in the
                                     other 2 the inode did not come back
  -c core.useNanosec=false           lost in 10 of 10 runs
  -c core.useNanosec=true            refused in 10 of 10 runs, as expected
  packed-refs of another size        refused in 5 of 5 runs, as expected

So core.useNanosec=true avoids it here, although its documentation speaks
of the index and the working tree. The filesystem has to reuse inode
numbers.

This report and its script were prepared with the help of an AI assistant.

    #!/bin/sh
    # "git update-ref --stdin" can accept an outdated <old-oid>, when
    # packed-refs is replaced twice within a second and gets its first inode
    # number back.
    # Needs a filesystem that uses inode numbers again (ext4, not tmpfs).
    # usage: stale-packed.sh [GIT-OPTIONS for the reader]
    # e.g.   stale-packed.sh -c core.useNanosec=true
    dir=$(mktemp -d "${TMPDIR:-/tmp}/stale-packed.XXXXXX") || exit 1
    cd "$dir" || exit 1
    GIT_CEILING_DIRECTORIES=$dir; export GIT_CEILING_DIRECTORIES
    unset GIT_DIR GIT_WORK_TREE
    git init -q --ref-format=files r && cd r || exit 1
    commit () {
    	git -c user.name=a -c user.email=a@example.com \
    		commit-tree -m "$1" "$T"
    }
    T=$(git write-tree) && A=$(commit A) &&
    B=$(commit B) && C=$(commit C) || exit 1
    file () {
    	stat -c 'inode %i, size %s, mtime %Y' .git/packed-refs
    }

    git update-ref refs/heads/race "$A" || exit 1
    mkfifo ../in ../out || exit 1
    # begin early in a second
    s=$(date +%s)
    while test "$(date +%s)" = "$s"; do :; done
    git pack-refs --all
    first=$(file)

    git "$@" update-ref --stdin <../in >../out 2>../err &
    exec 3>../in 4<../out
    echo start >&3; read -r answer <&4
    # set it to C, if the value is still A
    echo "update refs/heads/race $C $A" >&3
    sleep 0.1

    # another process moves the ref from A to B, and it is packed again
    git update-ref refs/heads/race "$B" "$A" || exit 1
    k=0
    while test $k -lt 20; do
    	git pack-refs --all; k=$((k+1))
    	test "$(file)" = "$first" && break
    done
    now=$(file)
    test "$(git rev-parse refs/heads/race)" = "$B" || exit 1

    trap '' PIPE
    echo prepare >&3; read -r answer <&4
    echo commit >&3 2>/dev/null; read -r answer <&4
    exec 3>&-
    wait $!; code=$?
    value=$(git rev-parse refs/heads/race)
    echo "packed-refs at first: $first"
    echo "packed-refs at last:  $now ($k packings later)"
    if test "$value" = "$C"
    then
    	echo "LOST: ref was B, update-ref expected A, wrote C (exit $code)"
    	exit 1
    elif test "$now" != "$first"
    then
    	echo "no result: packed-refs has another inode or second"
    	exit 2
    else echo "ok: refused (exit $code): $(cat ../err)"
    fi
