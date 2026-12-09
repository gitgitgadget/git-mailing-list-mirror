Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815574;
	b=0w++FjJhsc0p4QGEblDs+9voHahfoHwpM9XFSgyxfeIxD0DIh+o75zXgH2NW+x/zUfFH
	 E+Ih57BPCRfgZazZXLjA/DRiVS9Y8WnWYCl6YaaUg+RdzUDTaP688Cf2THT9/z7qDed88
	 p8lQCHYsAT47ArKIBvQfkCfvvJfgpR9WtJXTt8znm4DtV57J39lmOf33nVKZNqXFWk9Kk
	 biN2XDe1MOBG1o2HMrZE0AwP+joXEtBwEdCzTsjw9caad/xUslZNEw82GQHieC9oteAqC
	 40DiqUh3CMWIeSdM/j2zikWMwk/6M9xN9sGsJAuoEScDuTUozW+/bbMBltUeBF4GqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6NWEFHDI12dJCp/ym0tRQpVnkOwv+5wZ2LNSAAPAlMs=;
	b=BBlvikCKBFczwPxKlsCBU6P/wcXDKGtyG078aI17pBHaItIRKX4xXnB2+D49aQLgwWgK
	 OYepvA9tXf0KtDmB6O9cDGQOTm5n0xKu+WzcIs/t55lvu6e97DyL6gBx+3nmIivjE4Fm4
	 ea4gPuC47Qrqx/u+Lg20tgni8eSLavWsnXONGbVYI78e+4Kt66zlCPfBYShJE7kM1w/T0
	 hkE60oTgP20PNYrPZ3LkUxpIGd8PnU/f/9zJzM7KBmLz/jb/EXzBhKSnvHMOw8rRxfBtQ
	 KIT6nvY+ynhwJn68gFBenDdNKTCtkK0DoKctd3XvKr3W4mjLvFv/hA0EiygYKhg861g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwYdqy9A;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37264606A69F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 11:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37264606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwYdqy9A
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so411126f8f.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 03:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815573; x=1797420373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NWEFHDI12dJCp/ym0tRQpVnkOwv+5wZ2LNSAAPAlMs=;
        b=mwYdqy9AmL6tE0X44p/vlj8rQH6vFl8xQooozi1olV05eUBpaFW8xC/QoSen9IoOqm
         c3eg7DtzRtYskUkAhU/CANBzb9ofdJeqy6dogbMOrOYILMQjnC2lVbod78kMkMTRGi3U
         7gwzUh6crF6WSTg6fE/aVGxFTLZM778lAkpKgXKxGVSe8XVeg9+L1/BzujBg/vE6AgQE
         Qd2S9Q7762lXCU9eshPUp/Tevu430u+BG4jg0YLlmfwPmGi+NZksMY15+A9fs3Dx/zIu
         zNzglb7/CzYv/b7l1F2IoCaGjGjWYP+kqy+o42nf0nqXLoUsk6v6+ij22TH2Ed0SJBkM
         kb1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815573; x=1797420373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NWEFHDI12dJCp/ym0tRQpVnkOwv+5wZ2LNSAAPAlMs=;
        b=WFTal/LQV7o6ArFs/5t+ZdVBP4ELcOwiOyxtWnMs6pMJbtPxhueq0Cyfn9QDWoyZbs
         aB0TkSmixoU8mrjeZSR3Q/NctSMTZQclcFeHSZlOKv2/3A7OJdGdoQiaRBuzN2AaiagR
         hWfpRejhD4pHxA1OnmRXmhIyI9xjq9Va8caVkELca2Hd8YZEHxvl8hyA3r6aqz7VOcc1
         2j4o8M3y5cYH/IeslVR8yfS1dU2DCF54wj3ieh5bJRl2XDMK0hkew9jYGCtm/ur/fqoi
         uvvxvqBPHXDOBaEMYv+CNm+hLLv9R8bW6Yfx2XnV6veC6ovDQsxUX7LrUbHy6r6dTMd/
         mNDg==
X-Gm-Message-State: APuU4Z/obbO66Eb/Dkx13ZbACAgxpiVHOFNHImrGaXzJsY4Bp+vfwD5R
	Ry2vAcRGzibP1P5w1X0RBvL+bgpJB0WOyYX0aHcNVkEowVobcZYQN00/lPWdfQ==
X-Gm-Gg: AZFdTZdmW2px1TxMO9xL8R7rPftmelCc2wchTnHoWKPTrQ6lAVLDM3ZQ7xvahDLp2co
	jJ+jPAWBRL6Hj0rwZVhI1ffRICYPF7+jFojR2aT9zZF5jIVudjYumyC284wxLoAYy+Pdc5zSTVu
	K8FGXRWvKVRxnaeX3YxVmuxDI0QbidT2KovV/sXAeulfwosDAWXNxeuMq77+xbzxiyhhprtsGkH
	FgDtTGL7wWRG7ZT8w/KS+G2GRHtFstVe+dOAhcqNeZhZmUrrOS2el8fQ7ltshGLwOIxDf+TiMYs
	vSLoowDiZQTaSGl5sTeqsxCjcbrAQwSqrXaJu6U7tLeHFFBQKtp4VdsgN6pSDR3n/Db7hdfIVK3
	aI8+hsAstLovcRjq8dIMkThLud2Gcy4z2O8Bkh4qRLO7qjM4/Zk1Aprgx3yTr/TFlmaMWzKsmdk
	l5bMaA71BQQFl1zXJ5abqFD73hZca41HTD+fks/vlDnFp5E6mrpzXhtL3ABBYvjZ/Lmg/xMO0qB
	cHcfNmyuxcothUdEBzKzkuNkWvLmcEkYFoCwX3iLX6ROu5OvY8PpKsS45uzwnNzL079wFTXg4px
	t90sFixZSb9V3DGAeIDGDUmwqh4mS3xmV6fF10QVWS9G/eHEyA==
X-Received: by 2002:a05:600c:c096:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc0ed36f93mr36312175e9.29.1796815572516;
        Wed, 09 Dec 2026 03:26:12 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm5976559f8f.58.2026.12.09.03.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:26:12 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Alex Riesen <raa.lkml@gmail.com>,
	Brad Smith <brad@comstyle.com>,
	=?UTF-8?q?Nguy=E1=BB=85n=20Th=C3=A1i=20Ng=E1=BB=8Dc=20Duy?= <pclouds@gmail.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Chigot?= <clement.chigot@atos.net>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH 5/5] meson: enable BSD directory and fileno() workarounds
Date: Wed,  9 Dec 2026 12:25:54 +0100
Message-ID: <09552b0da852aa2b0b1bf81086ab5236a5d6aed9.1796815302.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796815302.git.gitter.spiros@gmail.com>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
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

On FreeBSD and OpenBSD, a new directory already inherits the group of
its parent, and an unprivileged user cannot set the setgid bit on it.
Git knows this as DIR_HAS_BSD_GROUP_SEMANTICS, but meson never defines
it. adjust_shared_perm() then still tries to set the bit in a shared
repository, and "git init --shared" fails. This is what 81a24b52c1 (Do
not use GUID on dir in git init --shared=all on FreeBSD, 2008-03-05)
fixed, when t1301 failed there.

On FreeBSD, OpenBSD and AIX, fileno() is a macro that looks inside the
FILE structure, so it breaks when given a "void *". With
FILENO_IS_A_MACRO, 18a4f6be6b (git-compat-util: work around fileno(fp)
that is a macro, 2019-02-12) routes the call through a real function
in compat/fileno.c, which meson does not even build. This is not known
to break anything today. Without it, though, such a call would break
only on these systems, and only when building with meson.

Define DIR_HAS_BSD_GROUP_SEMANTICS on FreeBSD and OpenBSD, and
FILENO_IS_A_MACRO on all three, building compat/fileno.c with it.

This is not tested on a BSD or on AIX. On Linux, a test build with
both enabled compiles compat/fileno.c, puts git_fileno() in the git
binary, and passes t0000, t0001, t1301 and t3900. That only shows that
the two defines break nothing. It does not reproduce the failure on
FreeBSD, as setgid works on Linux.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 meson.build | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/meson.build b/meson.build
index 678efac5c2..66f4fce97d 100644
--- a/meson.build
+++ b/meson.build
@@ -1303,6 +1303,18 @@ if host_machine.system() == 'darwin'
   libgit_c_args += '-DOPEN_RETURNS_EINTR'
 endif
 
+# New directories inherit the group of their parent directory, and the
+# setgid bit cannot be set on them by unprivileged users.
+if host_machine.system() in ['freebsd', 'openbsd']
+  libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
+endif
+
+# fileno() is a macro that accesses the FILE structure directly.
+if host_machine.system() in ['aix', 'freebsd', 'openbsd']
+  compat_sources += 'compat/fileno.c'
+  libgit_c_args += '-DFILENO_IS_A_MACRO'
+endif
+
 # Configure general compatibility wrappers.
 if host_machine.system() == 'cygwin'
   compat_sources += [
-- 
2.53.0

