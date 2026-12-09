Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840633;
	b=GQkTKasBJW9+T1f2Z2QR30uqFCs5MLQfJ96ToBb62BgMzQ4SYx3cFbex6oxOPTDljZ3e
	 ZLYDERe4XxZnrFtISgZfH1JxiAgBn7LwG/ASJ98OFBeo7HT6caAB1ckQFZDOIViIa6dRY
	 ZuJPBTpIm+Q3myE0TRRiPFyDI7Fht1YPQ3StOcppmzDjibrF2vHPJI5Jn6c8g0JvPqlBR
	 PRXm6w67tkyDihDS4iNUtEW2OF14EEY4kH/jHFpB3a2M6I2KLxlHKZ3up5eGY/dXWn2Pp
	 cNpo5H9OFTaytfl60DtmjuNX9ascw7pko0Cl1BPfQddGxrkoobYrWWOpiFX7hlX8TQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U8tTRMaskN2SZZTG+yRaIHktbRYQRJTCCn70PAHBllM=;
	b=zoLO3IJSOw7V/KysnbUpcDo2Dr8O7hXdMeui6BrF51BfCGamdpdhrgWhBW2TUhLYfaZj
	 QUdO6ljqDEDbyiPB0D1FY+D3AeddZiXm6k84f/TIBD/YWmOmhExj6/JLguKyNY/kU6Gg5
	 ieIdbN5gNTU0176ApW8QwqkIEw+k+ucZFYmHdmQ+n3IkqMWoQIlTu3LUdR4dtYnHWB5bm
	 IViTNh56XNozsO+gCt9u+t3u13/dNQdELzlIMgznr2HtYw9G1xvOAxCsZcDHfjkNT8zej
	 zPasStcZ66EKiVfmv2fCBTsyNuEO83Iw61l0aV9p68npEtTyCWBrK/E6vgMaZnIxDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLMx2xwQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEC0606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLMx2xwQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so2129225eec.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840632; x=1797445432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8tTRMaskN2SZZTG+yRaIHktbRYQRJTCCn70PAHBllM=;
        b=oLMx2xwQsVNc4K+SYrbe32sgpjmqZQyTtUaQsGQE1BBdTmlbIND+qqVJVMUGU7wYt5
         q2YPxAB0PzjbUM0vpcj0L5I2HYewvHTIxZkunv0Qwmm3oyi9CwGG63rWn7PpVaRBNIi6
         PHnbice4wOXkM//cZZXdPo66hZqYKBvUvv5Ui7Ujpb3S9xdY7gVJrxl1CeWTXUvE4drc
         R62y8eNxReIxWVd6LOagmJ1dLuns5VMvPD3CCPIDslu+B2Vot4QN8wuowgQnvbv+HUeR
         itfABPzUjUaBP42KJUVCrlN6GUxL/G11RIAna+795jsv0CI0+uKaRO11mgJb7vAT/3Ma
         z+Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840632; x=1797445432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8tTRMaskN2SZZTG+yRaIHktbRYQRJTCCn70PAHBllM=;
        b=nihKQNnX00kNWmI3iNp8CTqEdXDl7DVy5ly0mAtPcY9OJHTyoLPsVdO4D+Nhq7GWq8
         98lqPVgSTuKa66EJo3G+ksqEbbH8BQdcWQZPZOQZzvjnwgNEFJwOvu3msgmJTXM1a1ib
         V3qFNDwHTURZA+GBYVHACDCD+xIGHpyBXJkZ+xBwonBVLNVNGZqtYU/BWY+/YRo7zjJk
         0hKdXemW1iqTJeQ8OKeaZ0p52nEivrxG3OezBJrAQ6ygtg2hWWgV+sS2L/rBZHL6aub1
         iQs/wCreuEL7gtVS1IXBaCRgVz3q3z58zTheIBQjyO/tPJaKEiIVzRYucxLsxwwLPwnX
         mTvw==
X-Gm-Message-State: AB4q+uGThquwP9UyH5f4pYe0KLpXsYvHF+0iiRtNoMVZJOiYoyCQEnGD
	4xTtvp2UMha+ITJs3o/2WkwagnfUwxdT20QHM5qHvYKxS4G4VxJNAryps/FSoP5Zg5Q=
X-Gm-Gg: AZFdTZfMJquarSHI8YQLXMvjiBYb6Pwoj1jTcwZ3HtpS7BIMfunDqW4C2MK3Jyk2DU1
	iP76n6nKQkOPci17tiEIzHr861nI88gqSYls+7LjDjBDRemT5yIfLS/QNOM2iOfUg3ajpwGuzzn
	iu2PD9dsqYZ7LObrdFXLljLxjGYY0tJ1kuhPWp+LPfqgPAtXJkN3YQ5weQ8CSwwIxfMYDQCiAEL
	jx884FP15fV9kHdH3SDd3m+WZts3WY2uGwN9R+Ffx1WC9JCUH2ElEOVJ1AB8OhCY1Cvsid3oRCD
	blWhUYm5pQnqJa9W1ue/ylltE25m6FUFPekwzp5GkXE7wisTnGSgdHFIQ6/xStmXZ1Ydz/50J64
	3pQ7li22eOwykNuSxS4w/QqwZYThpSNBGyPShodrx6z9b0L9kC9FuwvAmW/fmimHrsSywUIshNI
	SG1hsm6ugrU0apaBKcxiuwDh9EBafdqUBnuPjUDxoEx9HKhthjAKYqrH0zJe0jG5z/DH5pC4jMW
	Vq141kH9qs2c3VVKvJNM6dkO8kB/NwIEIJJfSaW3cUsYakaQPSYmJpH/Ju9XYZ7T5Rk5Pjdt/6x
	BlCpEXVjx+iab8M/uoFCg3qWjFozSOARKGkO73bUmjwM+CEPWNniWrZcZs+eAuT/Kjj8kHENXRj
	Z/ePJY0RbOgIqkg==
X-Received: by 2002:a05:7301:da83:b0:387:44ca:2d6 with SMTP id 5a478bee46e88-389bc32ff2fmr2678365eec.8.1796840631754;
        Wed, 09 Dec 2026 10:23:51 -0800 (PST)
Received: from localhost.localdomain ([73.162.184.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm13074241eec.29.2026.12.09.10.23.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 10:23:51 -0800 (PST)
From: nams1570 <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH 0/5] revision, reachable: stop ignoring errors from reading refs
Date: Wed,  9 Dec 2026 10:23:36 -0800
Message-Id: <20261209182341.50308-1-amanganapathy@gmail.com>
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

From: Aman Ganapathy <amanganapathy@gmail.com>

This is the follow up Patrick suggested in the reftable footer thread
[1]. When the reftable stack can't be loaded, the ref iterators do
return an error, but handle_refs() and add_reflogs_to_pending() throw it
away. So with a corrupt table "git rev-list --all" prints nothing and
exits 0, and "git prune" thinks nothing is reachable and deletes every
commit.

Patch 1 fixes a small existing problem these patches rely on where
handle_revision_pseudo_opt() can already return an error, but its
callers never check for one. Patches 2-4 pass the errors up from
handle_refs(), add_reflogs_to_pending() and handle_one_reflog(). Patch 5
makes prune die instead of deleting objects.

I went back and forth on what to put in the error messages. I went with
just saying that we couldn't read the references or reflogs, plus the
name of the reflog when a single one fails. This seems in line with
other errors I've seen in git, but I worry they may not be actionable
enough, so I'm definitely open to suggestions here.

I'm pretty sure git fsck and git for-each-ref have the same problem.
fsck ignores the error from listing the refs when it snapshots them, so
it can check nothing and still report success, and for-each-ref drops
the error in filter_and_format_refs(). In the other thread the
suggestion was not to fix every callsite in one go, so I've left them
out of this series, but I can deal with those next if need be. There may
be other commands with the same issue too; I haven't gone through every
file yet, so I can't say for sure.

[1] https://lore.kernel.org/git/axZZP8SYw2bzX0tw@pks.im/

Aman Ganapathy (5):
  revision: stop on errors from handle_revision_pseudo_opt()
  revision: report errors from reading refs for --all and friends
  revision: report errors from add_reflogs_to_pending()
  revision: report errors from reading a single reflog
  reachable: die when the refs or reflogs can't be read

 reachable.c                        |   9 +--
 revision.c                         | 102 +++++++++++++++++++----------
 revision.h                         |   2 +-
 t/t0610-reftable-basics.sh         |  51 +++++++++++++++
 t/t1410-reflog.sh                  |  11 ++++
 t/t6021-rev-list-exclude-hidden.sh |   4 +-
 6 files changed, 137 insertions(+), 42 deletions(-)

-- 
2.39.5 (Apple Git-154)

