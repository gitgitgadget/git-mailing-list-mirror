Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406863;
	b=R9knU4pGNGYwQ6FLPdLXWE8W1woZGSbpvxsO9DMJl+qpubxOPw1f6VqNhYjyxjjc/orf
	 2x62XUffpbypqw0s+KnzWprzo00qN8H7QZYg2YEyCJoMzh7NBdpP1qxZdWxzLoTyoIosC
	 bRFu9wFrYGS0y7q3IcRMMq8xkx51n19Y/6YoAYu2rj1rBDYiORdjhzzg1pC89Nm2MZuC4
	 hyaYyoWEKb2drGRO0rJb24tA/5r3rY0/AIpImx3x+VNyBnwVnhbNlgJIBISdRsr1Y10mJ
	 K+vwGvziNDVgmVxm2elI2PKkGNc3FR6KeY5b3yL01uM0j5E5n56KkK9B7zbO5COSnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YPE6AGnAbNAYoaVblwXMgQs/vu+gtltXItbNyg7iMmM=;
	b=C6/CUMbrFlkgdKrbhSpRSWoSlN6xPNtkCTTPsqpCn38oZihyV8Yb9MYt7I2MP8OkwNkH
	 3MyvLNLOHlvxjCnReQUduPQ3Z19iZZfpwhjVoH4bd1ht7f+zqghNCzLWMqHHj0invI016
	 vg7/JWgOFXdGaTWmD1Q9xqR4guMlbbEq0iXBMeLcAU18cChTqLuaSnx9ba77PiQFCcEcy
	 hUrgSFSAqtMwQYVQWexUysINqq+lkUjcKf96KzN50IVXRLTIFbsizwpbhhfIPCJ350Aa9
	 EPvGwPP/vecHNSAuqPeTyiuBeFNG/wDKnecSGvR7ijj1YBrb+1mGSeJW2ZHquwp4R8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qgfS+g/S";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B182606A33A
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 07:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B182606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgfS+g/S
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so779252b3a.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 23:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406862; x=1798011662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPE6AGnAbNAYoaVblwXMgQs/vu+gtltXItbNyg7iMmM=;
        b=qgfS+g/SMha1HmhGuK9+52BRmygwdkf+x8QETdyMu8DingkLgwF9saYGyBpHYn/EeB
         50VBtkeYG33bv0CIu9hxHIIKxhrSoYRTqYxs7KL7NGc2H6e+lWKKbNDKVpX1zc08SNRq
         tG6rKJTOUShYhTVvcGr8qO5tn+FK8OXsLAd7ub5P/XcvJ34C9z20dr+JbNT+ZSR6CURS
         HjIHsw60LaERNBTUzDBF85RptOFdoPPUf+m4w7oqxZ/5EeJfmqFdFWZd5yfcRNcWPb4u
         OaW0t7y5dZ/miLot9U0XOaDq9cmew/Rn4XT8hzDKFgUXU83qzOQqSLc++9vBuNOnfo7F
         66Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406862; x=1798011662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPE6AGnAbNAYoaVblwXMgQs/vu+gtltXItbNyg7iMmM=;
        b=dJDojhsFDSJ5JJgiepcaKD7rB0MHZR5P2E0whi7jcWcvRw7UBmrdV5xQy9/1fV2Xgz
         GDQTWPe7hN59lflermk9+wxNpcnVpjfty5ffHMlukWZtbtXKaLX+argW3/EfEdBJkMFt
         aSOznUilU4hupxMT8f2VyHKz2NktQy4kyGXyDzuBlHZEQG1CIOypBmvfvi6lor5DXggh
         ZntfDs+EKrpNyX3vht80fjj+Yf9XqxRgbmsLQ3h/9lCDKeRv/iKrL8DKXRqfM+YYs66j
         IQ+2nvrJnCY0sAx4H/nlhPnoFfCjp1G9cVYrZZxJICYMZOFjTQEw4K4iToARVR9PnEpZ
         4RZg==
X-Gm-Message-State: AB4q+uHOXgdgQb6TvuZi3zDlWNQu9wXNvU0n1x0qPVj1w7afyY+/5ouI
	5vL456jizIX+jopIoRmE6vslYnVAEWposgMpj0xjDKibatkP6fMEsqKU0PWm3/vq
X-Gm-Gg: AZFdTZdugpIug0v0l6peX98qHidweMuC3bd7MvCQeTe1Xrvic/otOF2L5A8CLom/Eu2
	RvtrcW2R8uVh+94UPl959PEZt/fhfsopykhGlcE4HX6gqtMjm1li9wvW3SWfApoTZX/lqtq/C4s
	bYUcbDiBnfl4IPyW4QjoQ2PCwIUREBDLUcnNOCdDJmmJ2GN4cMJhO1yOfGz7JEbGwf9QblB7v4c
	59TadOi/AbvQYAiZ/JmBLDwHYVYc8gRVjjglpQ5Dd8u8fxi7CuenWl3XgZaB/EkF7cqhmCnlgQh
	PlVKZXTOkMDgraf2neWUDN2rANxVA60aCugTp7WK7sI86dkz3AQM+KvggkMFZppINIEsaXRI7Ks
	jLvynZEpgyeWA6rdyUMQJrgJDdjYih8kUFt9mXhVOHZwsFQygf6qlNiYBKiFZ6VkH2sullLEc/g
	RuFoek12x3bvDEcwWGHUN8DEYBV/oCM0B8qi+2OuZ8MQGrAOjKtm6W4W1ob4GkegMIEc4HYXllw
	GKr3P0oRpnJR8+M2bVF0MpI7ZrZwHCAacWpvFfLUmYqvkGP3tM8/4GfwAj59jgTcBYyxKg489IB
	6FdsO9s/zqD3ZFn6hc+6P5G8YcCOCwecr39Hcobz4Wcn8wTJAqqoGYEEbvApFVGN/3GDOI7TsW+
	Kh0nVpCc6YoOZeTytNGRKieyYjH0Yn/wqzx2uQ6Nby3kS/0bE/wkU+V6auor58NIIimt9o9Mbmr
	vPhxwR/UNghxDkHagcmZrIcO2D20IKsth4v0PGcWyN/ot7dw==
X-Received: by 2002:a05:6a00:9296:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f0892b9510mr1365997b3a.7.1797406862355;
        Tue, 15 Dec 2026 23:41:02 -0800 (PST)
Received: from localhost.localdomain ([122.172.84.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703f22sm4183367b3a.18.2026.12.15.23.40.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 23:41:02 -0800 (PST)
From: Manthan Gupta <manthangupta109@gmail.com>
To: git@vger.kernel.org
Cc: Stefan Haller <lists@haller-berlin.de>,
	Patrick Steinhardt <ps@pks.im>,
	Jeff King <peff@peff.net>,
	Elijah Newren <newren@gmail.com>,
	Justin Tobler <jltobler@gmail.com>
Subject: [RESEND] [BUG] push rejected with "unable to migrate objects to permanent storage" when prune-packed races quarantine migration
Date: Wed, 16 Dec 2026 13:10:56 +0530
Message-ID: <20261216074056.95818-1-manthangupta109@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Hi all,

(Resending as plain text. My first copy was rejected by the list and
the script in it got mangled, sorry for the noise.)

I ran into the push side of the race Stefan reported in August [1].
Several clients push small commits to one bare repository, every push
goes to its own new branch, and once in a while a push gets rejected:

    error: unable to write file ./objects/81/53a6ae...: No such file or directory
    error: unable to migrate temporary objects
     ! [remote rejected] ... (unable to migrate objects to permanent storage)

Nothing is corrupted and fsck stays clean. The client just has to push
again.

Here's what happens. A push below receive.unpackLimit lands as loose
objects in the quarantine directory. When receive-pack moves them over,
migrate_one() in tmp-objdir.c does mkdir("objects/xx") (EEXIST is fine)
and then calls finalize_object_file_flags() for each object in it. If
prune-packed, run by the auto-maintenance that receive-pack kicked off
after an earlier push, finds "objects/xx" empty in between, it removes
it. link() and the rename() fallback then both fail with ENOENT.
create_tmpfile() at least retries once. This path doesn't retry at all.

To make sure that's really the interleaving, I paused receive-pack
right before its first link() out of the quarantine (an LD_PRELOAD
shim), ran "git prune-packed" in the receiving repository, and let it
continue:

    receive-pack:  mkdir("objects/e2") = 0
    prune-packed:  rmdir("objects/e2") = 0
    receive-pack:  link(<quarantine>/e2/2d7e..., objects/e2/2d7e...) = -1 ENOENT
    receive-pack:  rename(same) = -1 ENOENT
     ! [remote rejected] HEAD -> main (unable to migrate objects to permanent storage)

It fails every time, on master (effcdde351) and on v2.55.0, on macOS
and on Linux.

The script below shows it without the shim. It sets
maintenance.geometric-repack.auto=100, which was the default in v2.54
and v2.55 before 4e00f13e7e. With 40 writers making 6,000 pushes,
master rejected 7 and 4 pushes in two runs on my machine. With stock
master settings it's much rarer: 1 rejected push in 20,000 in longer
runs, against 18 in 20,000 with stock v2.55.0. So 4e00f13e7e made it
rare again, but it can still happen.

-- 8< --
#!/bin/sh
# usage: sh f2-repro.sh [writers] [pushes-per-writer]
N=${1:-40} I=${2:-150}
rm -rf f2-repro && mkdir f2-repro && cd f2-repro || exit 1
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
git init -q --bare server.git
# the default before 4e00f13e7e (v2.54, v2.55); remove to test stock master
git -C server.git config maintenance.geometric-repack.auto 100
w=0
while [ $w -lt $N ]; do
	w=$((w + 1))
	(
		git init -q --bare c$w
		i=0
		while [ $i -lt $I ]; do
			i=$((i + 1))
			b=$(echo "$w $i" | git -C c$w hash-object -w --stdin)
			t=$(printf '100644 blob %s\tf\n' $b | git -C c$w mktree)
			c=$(echo "$w $i" | git -C c$w -c user.name=r -c user.email=r@example.com commit-tree $t)
			git -C c$w push -q ../server.git $c:refs/heads/w$w-$i 2>c$w.err ||
				{ echo fail >>fails; cat c$w.err >>errors.log; }
		done
	) &
done
wait
echo "failed pushes: $(cat fails 2>/dev/null | wc -l) of $((N * I))"
echo "of which 'unable to migrate': $(cat errors.log 2>/dev/null | grep -c 'unable to migrate objects')"
-- 8< --

A workaround is receive.unpackLimit=1. Every push is then
kept as a pack, so there are no loose objects to migrate.

I have a patch for this. It teaches finalize_object_file_flags() to
handle ENOENT the same way d7fcbe2c56 handles a vanished destination
file: if the source is still there, recreate the leading directory
(with adjust_shared_perm()) and retry, within the existing retry limit.
With it I saw no failures in 165,000 pushes on each of macOS and Linux,
and the test suite passes. Happy to send it if that sounds like the
right direction.

Elijah's idea of keeping the shard directories in prune-packed/prune
would also close the create_tmpfile() window. I don't think it's enough
on its own though, since an older Git or some other tool can still
prune the same repository. The writer needs the retry either way.

Thanks,
Manthan

[1] https://lore.kernel.org/git/4f6a96ac-d993-4872-b3c4-30d899f61ca9@haller-berlin.de/
