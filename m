Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971426;
	b=umejfY2I0AQA9TMHiN1g5r5x5dldCUkWrfRIG8VTzBq3cWLBOBLXbPAYD3KVUeibDSiB
	 97K12G8Yrgfi8Rp6vNP+Jbn2FECeRbW1p6LyV2W803kItCT/dP4Xkc1WV01HvZ0rUnOwU
	 +YNl+CSp8TW++QIX2M3znpCSOSwukaw/cMkg7IwJdjf8zP8d6gvStP9no0zFTRgKd+ApO
	 bKjLQz8gjnCfSS0fV2VyWjL53EEfOnHXQhbELUcvPCADU6+NVnGFTNmY+oU1y/LOkPSS4
	 b+/ZvTNwC2QHBfear3bYHtR9sB9FPXLwZrzD7d4bJPJqHGmYfG+65S7twrLgpprXquA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFQTk6/xiC1KYw8J0Fc24RNfaE2kJhPWx9u8SyR+k0E=;
	b=hV+P6WPtWGXD/ce5etdlCJ+YfVovu/4B0gL66X58JiFaM2FaN0fHHKOONo/eDoc5PBsU
	 Dd+8jooS5UpOoWGKP516OsILTGb9B06sudD3zs3h/xegVhaAE+Dnbhtnac3eI0FgkqlRJ
	 UuL7pwq5o4UF1DSDZTCmJpmW7Ni/6GFewSxbsd3wB3uQJosPkPotIhWsdnjdm9Uhe+AVh
	 tXIAE28DHy75qwyUUY3pm4NlIvYtLpOvXmWe9JUgC0PQxxnngGy/YPSCyPIiIW5HstwHw
	 tuLZpmOm/C801BiXjpCUsGHL+ekNtHXL3dXx+iwcXVCLjy5XaoGkCklq153Z+O+OfOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEoRT93H;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C682B606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C682B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEoRT93H
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so2030495e9.3
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971424; x=1797576224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFQTk6/xiC1KYw8J0Fc24RNfaE2kJhPWx9u8SyR+k0E=;
        b=OEoRT93HlQbYo8T+ABMu0wvFq/BMxGoTYIb/05pfcO8qpIMVeCD4DegZ9n3I+dnYYp
         lT46zLkG44hqPCUeKBRbojmT1fcDmMKTZ6Fu57j0wyqIWEdMuESgPK1ZFKZoxVBOkFGH
         mHdRgYgYh0ZoWmuCz4pqznbIi/BOMiIXTUtpyDXF+nL+Y+d8KOzlpihugNqpk50AlWDk
         0rHVfU0WsK9GQBXtGrZQTqjfTfgstYM7OoDq+/VAfttSkQJaLLWvW5dUUDzZ303LW8h5
         OLC3MdMnkZrmzyEapnV3kkFxCmfFj0w20CkL6IM1KMOyOXgncctbSIY6VPSQQNS3VYd5
         fCKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971424; x=1797576224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFQTk6/xiC1KYw8J0Fc24RNfaE2kJhPWx9u8SyR+k0E=;
        b=quivRTzWMoaoEW6cdj/r5zKUUohW8xztbRyj9JcxnMOf+WO3RIyh0hr7vL3rwZVZTm
         HyDb+f6jc1A8peVjaPAA81lEwgxta5Nw2bDqSrWigmDIFLK3MWSpAOXSQ9nxmqTCKo4A
         JuFlXlcfOjgOhAbdww4J5DpuyNDjZRv+Vjm4gDVSP4coY4Z2mcJhjLDcnR7XAVc5LZ7a
         QKyHYMANX+WQr+h5HgYiyOrDzWbUX9aBG48P3JE6vGFEImW1DQeQyR2ogD3fb2Ny6rwM
         d80p9oT/upQ7DW61xdveNnuCUQSMCYssi2rMfnuVW+xMI4eTTDMToVpcvcAICanydKn5
         HV4A==
X-Gm-Message-State: APuU4Z9+awzCnCeqbIwVOnn/CC+h6/yqXMqs392ZfS0huz5mRTRtZwqs
	H5EEUtnwglPoywdfUBX8b7gTcTyCxLFtN13U68kCJl6C9rvDeGJZI/0hdhWXVA==
X-Gm-Gg: AZFdTZer1YEjIlIMEmgcdwCgfDsTXqxhgBi800y7YtiCtTsnV6YRs6oTAtaZKFth5zY
	8A3Vt33wERgK0K0tCktamzFacAnorRdtSac80wk/sWjkGgV9F37Y1QisnG8lI3Jc9ju2xFDXnyj
	KmWKcc4q4UuQUt6RCMwgQYftFDXy1gVkM4tYIMXUIYC4oahSwT+oqz6CfE/LiJwgJfhcSYar4qO
	6w4XaE4jKoVcsuRQsC6eBksNbTbEIPATbmMS3DWGxbY40GrG45PRlhrmBXhValZFbuDDooaLyzX
	m6I6HlR0oNXXt7XI0D6XIcHnKPbigomea2xLqzBREDKyWcaJ5nTsD7MLjDmRIXma3JULO6d+39r
	jZz9KgRZQJw8nRCeurxv81HgbfF/aKKDeU5ZaxpZlMShf3nSSu85YshN2Dth7NeN1/a+gNoDED9
	gx5rUxYOG4yjswFzqNoMpyJlEMMcpC0I7BBJOaH+/cQCCmZ48vnCEy+ZoafieHuX6Fugvp6qjwE
	zAuitJRYRMxFGrSZPdNzaZ+bq6DQUc9xpzExhb6etW73+jzoaaiyu9TnBNFjmaPuxFYS7UntwCY
	fy5K3USVHKC4AgmvBlQcX2bWqMlyjgCGqpGSFLwf3TqphVa0Tg==
X-Received: by 2002:a05:600c:1d20:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc27a57759mr29698485e9.35.1796971423938;
        Thu, 10 Dec 2026 22:43:43 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm22574595e9.9.2026.12.10.22.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:43:43 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v2 0/4] meson: fix a few platform-specific build issues
Date: Fri, 11 Dec 2026 07:43:34 +0100
Message-ID: <cover.1796971361.git.gitter.spiros@gmail.com>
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

Thanks to Patrick for reviewing v1.

Changes since v1:

 - Drop the old 4/5, which added -Dthreads. Patrick asked for a
   concrete use case, and I don't have one. config.mak.uname only
   turns threads off on AIX 4 and older, NonStop and QNX. As far as I
   know, nobody builds Git with meson there, and CI does not test
   NO_PTHREADS. It can come back if someone needs it.

 - 4/4 (was 5/5) now detects the fileno() macro with
   compiler.get_define(), as Patrick suggested, instead of listing
   systems. The list was already wrong, as FreeBSD 14.3 and OpenBSD
   7.8 no longer have the macro.

 - 1/4 to 3/4 are unchanged, just rebased on current master.

Elia Pinto (4):
  meson: require threads and Unix sockets for simple-ipc
  meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
  meson: retry open(2) on EINTR on macOS
  meson: enable BSD directory and fileno() workarounds

 meson.build | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

Range-diff against v1:
1:  fc7f943eb5 = 1:  fd18f10b1f meson: require threads and Unix sockets for simple-ipc
2:  7f6e8ef858 = 2:  7d4370c861 meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
3:  0f5e77d8d4 = 3:  956c565589 meson: retry open(2) on EINTR on macOS
4:  aefb315ae0 < -:  ---------- meson: add an option to build without threads
5:  09552b0da8 ! 4:  2d1027e96f meson: enable BSD directory and fileno() workarounds
    @@ Commit message
         not use GUID on dir in git init --shared=all on FreeBSD, 2008-03-05)
         fixed, when t1301 failed there.
     
    -    On FreeBSD, OpenBSD and AIX, fileno() is a macro that looks inside the
    -    FILE structure, so it breaks when given a "void *". With
    -    FILENO_IS_A_MACRO, 18a4f6be6b (git-compat-util: work around fileno(fp)
    -    that is a macro, 2019-02-12) routes the call through a real function
    -    in compat/fileno.c, which meson does not even build. This is not known
    -    to break anything today. Without it, though, such a call would break
    -    only on these systems, and only when building with meson.
    +    On some platforms fileno() is a macro that looks inside the FILE
    +    structure, so it breaks when given a "void *". 18a4f6be6b
    +    (git-compat-util: work around fileno(fp) that is a macro, 2019-02-12)
    +    handles this with FILENO_IS_A_MACRO, which routes the call through a
    +    real function in compat/fileno.c. meson never defines it and does not
    +    build that file.
     
    -    Define DIR_HAS_BSD_GROUP_SEMANTICS on FreeBSD and OpenBSD, and
    -    FILENO_IS_A_MACRO on all three, building compat/fileno.c with it.
    +    Instead of listing systems, check whether <stdio.h> defines fileno as
    +    a macro, and only then define FILENO_IS_A_MACRO and build
    +    compat/fileno.c. Such a list would already be out of date, as FreeBSD
    +    dropped the macro in 14.3 and OpenBSD in 7.8.
     
    -    This is not tested on a BSD or on AIX. On Linux, a test build with
    -    both enabled compiles compat/fileno.c, puts git_fileno() in the git
    -    binary, and passes t0000, t0001, t1301 and t3900. That only shows that
    -    the two defines break nothing. It does not reproduce the failure on
    -    FreeBSD, as setgid works on Linux.
    +    On Linux the check finds no macro and nothing changes. With a fake
    +    fileno macro forced in through -include, meson enables the workaround
    +    and git_fileno() ends up in the binary. Both builds pass t0000, t0001,
    +    t1301, t3900, t0052 and t7527. This is not tested on a BSD or on AIX.
     
    +    Helped-by: Patrick Steinhardt <ps@pks.im>
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
      ## meson.build ##
    @@ meson.build: if host_machine.system() == 'darwin'
     +  libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
     +endif
     +
    -+# fileno() is a macro that accesses the FILE structure directly.
    -+if host_machine.system() in ['aix', 'freebsd', 'openbsd']
    ++# On some platforms fileno() is a macro that accesses the FILE structure
    ++# directly.
    ++if compiler.get_define('fileno', prefix: '#include <stdio.h>') != ''
     +  compat_sources += 'compat/fileno.c'
     +  libgit_c_args += '-DFILENO_IS_A_MACRO'
     +endif

base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
2.53.0

