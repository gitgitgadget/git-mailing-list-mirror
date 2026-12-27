Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373692;
	b=QeSkjpcTqc86xDeVTHj9LyYjxt2f3a3DK7oNB0p8LBcAPtqgkX8KSR6V/Y4p/1H61I7C
	 20/lN1EWuzQrXr+NMi7H5KIqzOF9anvlJOTeyhmGNHZsS9wVGit3QKhbbhlEj+158EJgX
	 owtzl9qUKVjn940B3bs+mbsUEza0puxrTka4T3LRJYfJRzU7HWiN5PJqUDrWXVWXG1SqO
	 TqIcm8PddRQlXjXECcL2m7MyYG3BKaPq4tsHEogUq5Ld8MbpkQtc3KDQbkHaW163Q/DEb
	 J+eIKpp5L+8ugowYK+rKT7w57afRYB6VXaTbgQCVIFVRHByE9dwLhfSFWIVxAiTWXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e9plma5/Tzd8AYdD6ThHCxG5rJZbyAcVypK917MAb80=;
	b=gFntcZpfhWYThmJ4Y62NMm7WQhuPVBR3bK1k38djmQrq1f1CUANt/ra7XfYDkWaJJmMZ
	 r4t2Rgfh86PdkBSXPvFakAU7t5H39nTuMB/umHlRjRf6cmss008SOhlA7URbrakyvDsMe
	 r7uvldbNHf1bke0+CeU2lwCSe0icA1XgtsnSn21goBcuvrtAUN8nTkpaGzydE8yJwgcJ+
	 PWcC2OK6Tp4lDjUK0sxUv8L2JMRHmKB0d8GHKxGZ5BhQ9akmGAaOMEWdKUgmvHtsR9bDp
	 83nNdUSjOwZa0mjCFwubJulounPoIMiF+orLpLSnVr+LbkFAWHx4Ot8ptqOeqUPxlMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAeEdN1v;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92089606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92089606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAeEdN1v
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso2078402f8f.2
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373690; x=1798978490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9plma5/Tzd8AYdD6ThHCxG5rJZbyAcVypK917MAb80=;
        b=kAeEdN1vWQWGftARp2GR4KEmtwxfeTH/QilUWIOISVN0SDgrhNvne3dsV9Y2so4u5V
         7klER6LFyUnHrVhhd1AKHTKG8JJhO4AW7Z7XYR8mVyyYHLKPU5IEbgMngLC3r3ToU/Dc
         QHIdbVDImlzYt8e3kyprfOU69SU37KQKqoTgcCaX+dCCmxvvQxS7RtSPDRaRr85PWLy2
         xNlv299LlrvnvdtACogEUedo1PfEWKKIMZi8fhcxqBlsWjZu3gqL5i7Po9+3AwJz87ea
         PESXmkcxLGfldSXx1s+J/2jf/nCPXXQ9lCQLSHc8bcJcVmcseTHj043uKLComOKINuig
         HM0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373690; x=1798978490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9plma5/Tzd8AYdD6ThHCxG5rJZbyAcVypK917MAb80=;
        b=ZoyDAPvi6f3ivBbMAQFNidU4d4u7JsOWsV5V5i/lUclbKh/C+pqhwIPV8i4gHuxMXz
         nnW8TnStEYU1X5EA+SH7BDT80Bfd8vA55k9LrQ98O+9Mg/xJJhC32StkaaYdoYQjpA+o
         eIZwApdNoShdQH/6HoyCpkixcnNho+6FxQSrL/dEONeg4Hc/J/mqBMN0ltclLavfkxC7
         cTTwfJ2PdxGE66vCT7kIa8Y4eG80VBxfMReM2fb/hQOyamgL+4j07Lh7h8N/1a9Ij/Lb
         QYrwgaaWRFgnaETlxUiOHibAqM4byLGbMzryQNBtjUdaSu3kttALc8NTWydqtqRjpXlu
         dVwA==
X-Gm-Message-State: AB4q+uF/FxuySfm7KlEr8U1uC4SCNQr7Wp9kweKHuuUD9qCrggqE5nV8
	IOU1RnD9djV73De1S9UHEt27GHLPpfNnm28yRrSUyAB7IcGvApl8YZgioCaRtQ==
X-Gm-Gg: AZFdTZc1PIX13cDeseuZ79BS0GCjMRYW+pEyevwLQoEw9Y9mdx9oBBUiGBd6k+Pkydu
	tQ4kiOlQs5f7cff94lp9vdwZOeAl0DOVBs+RwRpi7tU2cSjYTKRB+7xZFCrV0V9vBx1tRUFcabN
	ltv8snjvIWnifiBDv7LLCOBDdEkG9Aii/KWK6PXQn+G6RlJtf0zhsSawY2AMqwEz6sAf2245I8h
	1aF7K5D8E3Amt6BxI03RJs9Arz4oSFthWHf5zENS03BWbGMHYzLo7eIl7HDnOZk7MlufcQeJ6eA
	igvHe7YSF0YePLFGj6bq988d2LGeXRdBDk1EgWL7GfNwLP5voKsVrwC4I27Wex4uUaYidG1fIlT
	KQ/WtqVLTVmOrUaMsjHIn+BobD85HMazIn8dP4DUOIqJWHOocwqC2kRPn7KDu3cShsyXAM9c4a0
	djP20kdjbFm4l0xcLjo7gkji+dEr75juspdg9EcVUqMo2xr3FKRXIZ6GCf0ARVBEcA5UmM2GcGh
	sear7WqRDGx/VvDGNCBy7j3gBsUikRvlhrnIkUAKW66SS9zzynxtq5sJMQe8ZOu81HMLB0oYp0t
	29mZxyIfz2YujaFSi3Gl8RDziVQd9GAJm6LUeRiCR06kwnM92yk9BxdlFChrrVf+BFLyEcs=
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4effe8b891emr26992454f8f.52.1798373689668;
        Sun, 27 Dec 2026 04:14:49 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm35066770f8f.13.2026.12.27.04.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:14:49 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v3 0/5] meson: fix a few platform-specific build issues
Date: Sun, 27 Dec 2026 13:14:39 +0100
Message-ID: <cover.1798373497.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796971361.git.gitter.spiros@gmail.com>
References: <cover.1796971361.git.gitter.spiros@gmail.com>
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

Thanks to Patrick for reviewing v2.

Changes since v2:

 - Split the old 4/4 into 4/5 (DIR_HAS_BSD_GROUP_SEMANTICS) and 5/5
   (fileno), as Patrick asked.
 - 5/5 now explains why the check is safe on AIX, where it is not
   tested.
 - Shorter commit messages, and the note for AIX users is gone.
 - 1/5 to 3/5 are unchanged, rebased on master (b8df996a24).

Elia Pinto (5):
  meson: require threads and Unix sockets for simple-ipc
  meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
  meson: retry open(2) on EINTR on macOS
  meson: define DIR_HAS_BSD_GROUP_SEMANTICS on FreeBSD and OpenBSD
  meson: detect whether fileno() is a macro

 meson.build | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

Range-diff against v2:
1:  fd18f10b1f = 1:  1c610016ee meson: require threads and Unix sockets for simple-ipc
2:  7d4370c861 = 2:  2dc07d4f02 meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
3:  956c565589 = 3:  a9e5cd6481 meson: retry open(2) on EINTR on macOS
-:  ---------- > 4:  415716014c meson: define DIR_HAS_BSD_GROUP_SEMANTICS on FreeBSD and OpenBSD
4:  2d1027e96f ! 5:  a11761a97c meson: enable BSD directory and fileno() workarounds
    @@ Metadata
     Author: Elia Pinto <gitter.spiros@gmail.com>
     
      ## Commit message ##
    -    meson: enable BSD directory and fileno() workarounds
    +    meson: detect whether fileno() is a macro
     
    -    On FreeBSD and OpenBSD, a new directory already inherits the group of
    -    its parent, and an unprivileged user cannot set the setgid bit on it.
    -    Git knows this as DIR_HAS_BSD_GROUP_SEMANTICS, but meson never defines
    -    it. adjust_shared_perm() then still tries to set the bit in a shared
    -    repository, and "git init --shared" fails. This is what 81a24b52c1 (Do
    -    not use GUID on dir in git init --shared=all on FreeBSD, 2008-03-05)
    -    fixed, when t1301 failed there.
    -
    -    On some platforms fileno() is a macro that looks inside the FILE
    -    structure, so it breaks when given a "void *". 18a4f6be6b
    +    On some platforms fileno() is a macro that reads the FILE structure
    +    directly, so it breaks when given a "void *". 18a4f6be6b
         (git-compat-util: work around fileno(fp) that is a macro, 2019-02-12)
    -    handles this with FILENO_IS_A_MACRO, which routes the call through a
    -    real function in compat/fileno.c. meson never defines it and does not
    -    build that file.
    +    added FILENO_IS_A_MACRO, which routes the call through a real function
    +    in compat/fileno.c. config.mak.uname sets it on FreeBSD, OpenBSD and
    +    AIX, but Meson never does.
     
    -    Instead of listing systems, check whether <stdio.h> defines fileno as
    -    a macro, and only then define FILENO_IS_A_MACRO and build
    -    compat/fileno.c. Such a list would already be out of date, as FreeBSD
    +    Instead of hardcoding these systems, check whether <stdio.h> defines
    +    fileno as a macro. A list would already be out of date, as FreeBSD
         dropped the macro in 14.3 and OpenBSD in 7.8.
     
    -    On Linux the check finds no macro and nothing changes. With a fake
    -    fileno macro forced in through -include, meson enables the workaround
    -    and git_fileno() ends up in the binary. Both builds pass t0000, t0001,
    -    t1301, t3900, t0052 and t7527. This is not tested on a BSD or on AIX.
    +    This is not tested on AIX, but it is safe either way. The workaround
    +    only matters when a "void *" is passed to fileno(), and no caller does
    +    that today. The last one, in http.c, was fixed by 80ebd91b83 (http:
    +    fix build error on FreeBSD, 2024-10-16), and the tree still builds
    +    with a fake macro that reads inside FILE and FILENO_IS_A_MACRO unset.
    +    So if the check misses the macro on AIX, the build stays as it is
    +    today, and a new caller passing a "void *" would fail to compile rather
    +    than misbehave. If the check finds it, git_fileno() just calls fileno().
     
         Helped-by: Patrick Steinhardt <ps@pks.im>
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
      ## meson.build ##
    -@@ meson.build: if host_machine.system() == 'darwin'
    -   libgit_c_args += '-DOPEN_RETURNS_EINTR'
    +@@ meson.build: if host_machine.system() in ['freebsd', 'openbsd']
    +   libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
      endif
      
    -+# New directories inherit the group of their parent directory, and the
    -+# setgid bit cannot be set on them by unprivileged users.
    -+if host_machine.system() in ['freebsd', 'openbsd']
    -+  libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
    -+endif
    -+
     +# On some platforms fileno() is a macro that accesses the FILE structure
     +# directly.
     +if compiler.get_define('fileno', prefix: '#include <stdio.h>') != ''

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.53.0

