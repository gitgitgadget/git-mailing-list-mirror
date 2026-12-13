Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165936;
	b=Wsj8f4j5ZL0GGSOyyR/fUb7p8lQIZhCGLvih5RTN//aY2Wk657ltIUR+RbQ6Vil1ytuz
	 37pThBp6QpJutb+7FL0n2Oo9qWJBwbycWWACXF0voVM6rQwJw8YXXgtTqvA9V8luiSSMX
	 qjxNm88rtWKu257GAt2uj/p5T9dJPjNxisnWgzFubCnpBfjXR7JTrWEKUggZ+blDv+bW4
	 CT4BjVh5Wl92mwAI3+RRtTcFlwzOTTh/qBBFBdUVoPzSu7w1mAxm33azdqD3qHssnBYkA
	 T8kxY/G4VZNDiNSB8BfoXhJw1vN3wYE1e+A+hVSU741FwPWgNuKIAA0VBOEO0NrVwMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=imrealVakxa65z1rOyMw+H0LQZQsJ5L+mo/MxWFvspc=;
	b=IWlafDsC1ognr0TF9ydLLKNPPFyYHImYyoghvSagOJgo9wZ1YVgxwb5MCifwDi5U8RRq
	 dSzxFHv2n2uvpmjJuaCmYMUW/RBaFCk498+WgyM+X8CAECuG6B65YHuaIEZD0i1hA9f1F
	 UzfCfMd/+giTBksF6aFXMoFm4oQkM1xjUiLYotmG4+OWVgmpR/pjKF8b2E3ns4asoO7D8
	 UFNPfQq7xeq5x6iJAZfFuQj+NFytTjAhxBwu+VOVmBtwRTQSYRPpCyBy7c0dDNryctp1I
	 viX+eISRq4hTXCOVh42ZFo03cBOHa6r9QA0pQ71mNlqXERxQINwr7GDS+Gz1J5NwcGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMwNVwbV;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56967606A32C
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 12:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56967606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMwNVwbV
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86288992de5so1612021a34.1
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 04:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165933; x=1797770733; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=imrealVakxa65z1rOyMw+H0LQZQsJ5L+mo/MxWFvspc=;
        b=yMwNVwbV5IddVJVj20Iv2r65uuk5N6L3/1cggzPYkjwpQWvmBWFye2i7AW93GWN4N9
         vstof7pVcCEF1ulZDlxDNldqLI0zD4e3hX7KFuKIs76WPGaTFkXzCVhn3YGLmLOMmfUa
         0C6R7haqx2hx1A18u6E6HtrzagDYb5xJ2Hi5vp5gbU8BXiUWPEiIvbROsnhTA+jdlBTv
         0ZmhESQVI+Oj+SXvncImq4cJnO5ga18puOa4LLdOk+SmVZX5r6ExGjGmJrpjs8veHS6t
         bRlScJKc0hg2ZPYLoMFc/M6ZeosuoHOFF3cpg6JhitwAFS1RL6unYi3dz6v/59t0iaNy
         gkUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165933; x=1797770733;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imrealVakxa65z1rOyMw+H0LQZQsJ5L+mo/MxWFvspc=;
        b=YouEvRZUWEnVsDQvt30AyV9pdYizIS91m+QEr77GN6IgPZf+o/NCvWJD9AG0E0qBF+
         gY2t8LdNUxRJ9vwbHkwSg0njj7qzxEiG7X6W5tmlZInGzcSNAVaZEfcxHBXtaye+vJW4
         yOzLsq0UWKfMurA+ycxIVJ1yVB3yQM4UPQiYqRxOmkerZw6IEMv+KLj8ereGXooeWODh
         weV2iat3RQywzZFSV1xU5sKxoLLnPv7KpFabfiafiFIgvjhJzVhIZimMfeBofdYphdpT
         Le7vs1TvV/NGdKWD3u5FEWfJj3Rky+xMVaNlTA+Nb/FfJeBz5OwaT9z8mLsJNfJQmyZl
         tP2g==
X-Gm-Message-State: APuU4Z8tN/7GmnpA51xGClFJK4RXYjQNCt0pgxokIdF1dSAiUb48d/ke
	w+FPiYfZEotgleRyH1tr5Yy1vtrIBFBxDF7L869Qg7Lrd7vOqc3l0pHHRvJXRE+F
X-Gm-Gg: AZFdTZe/DLXB4smZUdiAjsVQG3gENL6HeDemje/yUEEpvN5G3JS7nyPePIXdTwdlgq0
	b1p0YUPbuQk7UxGEa8EF4S9Nxc1QfF850mdEFd/k+4hd0Y9VnrkO0R22Uo189yhsveqzJ9pB5jA
	NmYZHGT19jfJb6gLouFLlVhHrKpgrJ4bkbIGE3Ur2I7WfebrKps12XAO08fb4Em+ue+Iyw1hUs4
	s2ZD5PmMI7B/35FCs98+GerhqehYXg+3KHdpfnJpP6h5bXTMR3nKwv23fEbLLbyoAx+gr9Y3/SW
	01Hac06nXdl6gB43AIBa0F3vc3AKMBQHyw7+nxkPyUyl0SRexfT1UclW3gATYMXNzfNBO1QpKyT
	krz4itzeaik6fX/4Sh+HyYWzKV7BNd3+/jSVA/3DUgPYIivnQRQzg3FpMrxGq+IFXeQIA3tY42T
	XzkdKWoKK6fsnViVJYpjFkljuhHFGj56MtUt6AsxrjCZKo+uBc0vVHLAN93gbW6Lxso2f6stFuc
	UmC/CTB8oPq0TuZh/ykprmz1MnEqqK+vhTlI5IbM1MpEfsPotpxtkwLdfbNWDGcE4/K0kV8DtjO
	PvmYOX3r/O+I3DYVUW0ZvqtqSScPgl52
X-Received: by 2002:a05:6830:2406:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8646c567cd2mr3948032a34.13.1797165929812;
        Sun, 13 Dec 2026 04:45:29 -0800 (PST)
Received: from [127.0.0.1] ([40.124.79.129])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fda084csm3284365a34.19.2026.12.13.04.45.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:45:26 -0800 (PST)
Message-Id: <f603e1ac1470557cdb4cdc8281b119e1c79d3a21.1797165922.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
References: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
From: "WENJIEQIU via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 13 Dec 2026 12:45:20 +0000
Subject: [PATCH 1/3] xfile: add working-file exchange between authorized
 devices
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Jeq <wenjieq2013@gmail.com>,
    WENJIEQIU <wenjieq2013@gmail.com>

From: WENJIEQIU <wenjieq2013@gmail.com>

Add XFile commands, device identity, authenticated peer transfers and local
protection for registered working files. Include the Git command manuals,
a native test harness case and the Unicode data and regeneration inputs.

Consolidate the signed implementation from pull request #2519 for local
validation. Remove its development guides, standalone installers and
external test harness while retaining the Git integration tests.

Derived-from: 09f83f15579b45c9f53a638dd3c507dc1adf809d
Signed-off-by: WENJIEQIU <wenjieq2013@gmail.com>
---
 .gitignore                            |    2 +
 Documentation/git-xfile--service.adoc |  103 +
 Documentation/git-xfile.adoc          |  236 ++
 Documentation/meson.build             |    2 +
 Makefile                              |   35 +-
 builtin.h                             |    2 +
 builtin/clean.c                       |    5 +-
 builtin/clone.c                       |  113 +
 builtin/update-index.c                |    4 +
 builtin/xfile.c                       | 1395 ++++++++
 command-list.txt                      |    2 +
 contrib/xfile/unicode/LICENSE.txt     |   42 +
 contrib/xfile/unicode/README.md       |   15 +
 contrib/xfile/unicode/generate.py     |   83 +
 entry.c                               |    5 +
 git.c                                 |    2 +
 meson.build                           |   35 +-
 read-cache.c                          |    4 +
 t/meson.build                         |    1 +
 t/t7529-xfile.sh                      |  147 +
 unpack-trees.c                        |    9 +
 xfile/posix-dir.h                     |   19 +
 xfile/protect.c                       |  205 ++
 xfile/protect.h                       |    9 +
 xfile/xfaudit.c                       |  359 ++
 xfile/xfaudit.h                       |   16 +
 xfile/xfbulletin.c                    |  832 +++++
 xfile/xfbulletin.h                    |   37 +
 xfile/xfcrypto.c                      |  627 ++++
 xfile/xfcrypto.h                      |   39 +
 xfile/xfgrant.c                       |  318 ++
 xfile/xfgrant.h                       |   28 +
 xfile/xfhub.c                         |  596 ++++
 xfile/xfhub.h                         |   44 +
 xfile/xfinvite.c                      |  486 +++
 xfile/xfinvite.h                      |   23 +
 xfile/xfkeychain.c                    |  116 +
 xfile/xfkeychain.h                    |   19 +
 xfile/xflan.c                         |  526 +++
 xfile/xflan.h                         |   15 +
 xfile/xflink-config.c                 |  359 ++
 xfile/xflink-config.h                 |    7 +
 xfile/xflink-service.c                |  574 ++++
 xfile/xflink-service.h                |    9 +
 xfile/xflink-transport.c              |  237 ++
 xfile/xflink-transport.h              |   13 +
 xfile/xfnoise.c                       |  206 ++
 xfile/xfpair-store.h                  |   19 +
 xfile/xfpeer.c                        | 2075 ++++++++++++
 xfile/xfpeer.h                        |   28 +
 xfile/xfpeer_int.h                    |   51 +
 xfile/xfprofile.c                     | 1295 +++++++
 xfile/xfrange.c                       |  497 +++
 xfile/xfrange.h                       |   26 +
 xfile/xfrate.c                        |  148 +
 xfile/xfrate.h                        |   13 +
 xfile/xfrelay.c                       |  400 +++
 xfile/xfrelay.h                       |    8 +
 xfile/xfrgit.c                        |  771 +++++
 xfile/xfrgit.h                        |   27 +
 xfile/xfrnet.c                        |  304 ++
 xfile/xfrnet.h                        |   32 +
 xfile/xfrpublish.c                    |  598 ++++
 xfile/xfrpublish.h                    |    8 +
 xfile/xfunicode-data.inc              | 4496 +++++++++++++++++++++++++
 xfile/xfunicode.c                     |  349 ++
 xfile/xfunicode.h                     |   11 +
 xfile/xfvault.c                       | 2596 ++++++++++++++
 xfile/xfvault.h                       |  102 +
 69 files changed, 21812 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/git-xfile--service.adoc
 create mode 100644 Documentation/git-xfile.adoc
 create mode 100644 builtin/xfile.c
 create mode 100644 contrib/xfile/unicode/LICENSE.txt
 create mode 100644 contrib/xfile/unicode/README.md
 create mode 100644 contrib/xfile/unicode/generate.py
 create mode 100755 t/t7529-xfile.sh
 create mode 100644 xfile/posix-dir.h
 create mode 100644 xfile/protect.c
 create mode 100644 xfile/protect.h
 create mode 100644 xfile/xfaudit.c
 create mode 100644 xfile/xfaudit.h
 create mode 100644 xfile/xfbulletin.c
 create mode 100644 xfile/xfbulletin.h
 create mode 100644 xfile/xfcrypto.c
 create mode 100644 xfile/xfcrypto.h
 create mode 100644 xfile/xfgrant.c
 create mode 100644 xfile/xfgrant.h
 create mode 100644 xfile/xfhub.c
 create mode 100644 xfile/xfhub.h
 create mode 100644 xfile/xfinvite.c
 create mode 100644 xfile/xfinvite.h
 create mode 100644 xfile/xfkeychain.c
 create mode 100644 xfile/xfkeychain.h
 create mode 100644 xfile/xflan.c
 create mode 100644 xfile/xflan.h
 create mode 100644 xfile/xflink-config.c
 create mode 100644 xfile/xflink-config.h
 create mode 100644 xfile/xflink-service.c
 create mode 100644 xfile/xflink-service.h
 create mode 100644 xfile/xflink-transport.c
 create mode 100644 xfile/xflink-transport.h
 create mode 100644 xfile/xfnoise.c
 create mode 100644 xfile/xfpair-store.h
 create mode 100644 xfile/xfpeer.c
 create mode 100644 xfile/xfpeer.h
 create mode 100644 xfile/xfpeer_int.h
 create mode 100644 xfile/xfprofile.c
 create mode 100644 xfile/xfrange.c
 create mode 100644 xfile/xfrange.h
 create mode 100644 xfile/xfrate.c
 create mode 100644 xfile/xfrate.h
 create mode 100644 xfile/xfrelay.c
 create mode 100644 xfile/xfrelay.h
 create mode 100644 xfile/xfrgit.c
 create mode 100644 xfile/xfrgit.h
 create mode 100644 xfile/xfrnet.c
 create mode 100644 xfile/xfrnet.h
 create mode 100644 xfile/xfrpublish.c
 create mode 100644 xfile/xfrpublish.h
 create mode 100644 xfile/xfunicode-data.inc
 create mode 100644 xfile/xfunicode.c
 create mode 100644 xfile/xfunicode.h
 create mode 100644 xfile/xfvault.c
 create mode 100644 xfile/xfvault.h

diff --git a/.gitignore b/.gitignore
index 0209bd16f2..20772000d1 100644
--- a/.gitignore
+++ b/.gitignore
@@ -193,6 +193,8 @@
 /git-whatchanged
 /git-worktree
 /git-write-tree
+/git-xfile
+/git-xfile--service
 /scalar
 /git-core-*/?*
 /git.res
diff --git a/Documentation/git-xfile--service.adoc b/Documentation/git-xfile--service.adoc
new file mode 100644
index 0000000000..c721fa1c15
--- /dev/null
+++ b/Documentation/git-xfile--service.adoc
@@ -0,0 +1,103 @@
+git-xfile--service(1)
+=====================
+
+NAME
+----
+git-xfile--service - Manage local XFile identity, trust and serving
+
+SYNOPSIS
+--------
+[synopsis]
+git xfile--service identity init
+git xfile--service hub init --origin=<url> --endpoint=tcp:<host>:<port> --bundle=<file>
+git xfile--service hub enroll --bundle=<file>
+git xfile--service hub run --listen=tcp:<address>:<port>
+git xfile--service identity show
+git xfile--service keychain import
+git xfile--service audit [--json]
+git xfile--service config check --file <profile>
+git xfile--service config import --file <profile>
+git xfile--service run --role=peer
+git xfile--service run --role=relay --listen=<endpoint>
+git xfile--service gc
+git xfile--service protect release -- <path>
+
+DESCRIPTION
+-----------
+The first local XFile command prepares the current OS account's device
+identity, private state directory and unlock backend. For local use, run
+`git xfile list --json` in a working tree. Use `identity show` to get the
+device public key when needed. In a fresh account, `identity show` can
+also be the first command, including outside a repository.
+`identity init` is still available for explicit provisioning. Repeated
+initialization preserves the identity.
+
+For cross-device use, exchange and verify public keys via an independent
+trusted channel and import a local, owner-only profile. Run the foreground peer in the
+associated checkout to serve. Stop it with the terminal interrupt.
+A source path is shared only after a per-item grant.
+Use protect release after withdrawing an entry when you intend to allow
+ordinary tracking or deletion of the remaining working file.
+
+A profile contains workspace (32 hexadecimal characters), name (local
+alias), root (absolute canonical checkout), listen (endpoint), and peer
+lines containing alias, 64-digit public key and endpoint. Both sides must
+agree on workspace. Endpoints include tcp:HOST:PORT, tcp:[IPV6]:PORT,
+and unix:/absolute/path. A listener is enabled only by explicit command.
+
+SERVING AND RECOVERY
+--------------------
+The relay command takes a TCP listening endpoint. All three participants
+use a separate owner-only file containing 32 random bytes, named by
+XFILE_RELAY_KEY_FILE. Configure one relay process per lane and use a
+relay:HOST:PORT endpoint for the owner's listener and recipient's route.
+Relay admission authenticates the two ends to the relay. Each data session
+also follows the normal end-to-end Noise and item permission checks.
+
+Use the gc subcommand to recover pending worktree transactions and reclaim
+expired or unreferenced vault objects. The current receiver requires its
+vault and checkout to be on the same filesystem for atomic replacement.
+
+LOCAL AUDIT AND KEY BACKENDS
+----------------------------
+On Linux and macOS XFile normally keeps state in
+`$HOME/.local/state/git-xfile`. For first use, if that location is absent
+and its parent cannot safely host a new directory (for example, a
+root-owned `~/.local/state` with mode 0755), XFile can create
+`$HOME/.git-xfile-state` under the user's private control. Each location
+requires mode 0700. Subsequent operations reuse the selected state,
+including after the preferred parent becomes writable. If both state
+directories exist, set `XFILE_HOME` to the known original directory.
+If access to an existing identity is lost, restore its directory and
+unlock material before retrying.
+
+Linux creates `$HOME/.xfile-device-unlock` with 32 random bytes
+and mode 0600. A fresh macOS installation uses the user Keychain.
+An existing Keychain enrollment is reused. A dev.2 file-backed device
+using the default file path can keep that file on macOS as well.
+
+To keep a custom dev.2 installation, supply its original `XFILE_HOME`
+and, for file-backed use, its original `XFILE_UNLOCK_FILE`. Both paths
+must be absolute, private and outside the worktree. Keep the unlock
+file separate from the state directory and vault. `XFILE_UNLOCK_BACKEND`
+can explicitly select `file` or, on supported macOS builds, `keychain`.
+Use `keychain import` with the original file to enroll an existing
+file-backed identity in the Keychain. A locked or unavailable enrolled
+Keychain, an invalid file, or missing original unlock material for an
+existing identity requires recovery. Restore access to the original key
+and retry. Keep a protected backup of both the unlock material and the
+encrypted state.
+
+The audit subcommand reads up to 256 encrypted local lifecycle events.
+The JSON output contains the local path, version, sequence, operation and
+public recipient/delegate keys. Treat its output as private project data.
+Only enrollment and materialization changes on this installation are
+covered. An authorized observer cannot use it to erase copies on a peer.
+
+SEE ALSO
+--------
+linkgit:git-xfile[1]
+
+GIT
+---
+Part of the linkgit:git[1] suite
diff --git a/Documentation/git-xfile.adoc b/Documentation/git-xfile.adoc
new file mode 100644
index 0000000000..ed18c29cdf
--- /dev/null
+++ b/Documentation/git-xfile.adoc
@@ -0,0 +1,236 @@
+git-xfile(1)
+============
+
+NAME
+----
+git-xfile - Exchange ignored working files with individually authorized devices
+
+SYNOPSIS
+--------
+[synopsis]
+git xfile add [--dry-run] [--to=<device>...] [--serve-via=<device>...] [--local-only] [--ttl=<duration>] -- <path>
+git xfile id
+git xfile del -- <path>
+git xfile clean
+git xfile link [--dir=<path> | --all | --auto] [--name=<alias>] [--foreground] | --stop
+git xfile link --file=<path> --to=<device-id-or-paired-alias> [--name=<alias>] [--foreground]
+git xfile clone [--host=<name-or-address>] [--dir=<path> | --all] [--sealed-only]
+git xfile list [--available] [--json]
+git xfile invite (--dir=<path> | --all) [--name=<alias>] [--interface=<IPv4-or-none>] [--port=<port>] [--data-port=<port>] [--code]
+git xfile clone [--interactive] [--connect=tcp:<IPv4>:<port>] [--name=<alias>] [--interface=<IPv4-or-none>] [--code]
+git xfile clone [--host=<name-or-address>] [--dir=<name> | --file=<path>] [--sealed-only]
+
+DESCRIPTION
+-----------
+XFile moves registered working files between devices. The Git origin carries
+encrypted announcements and grants. Data travels between authenticated peers.
+The local ignore rules protect registered paths in this XFile-enabled Git.
+
+FIRST USE
+---------
+Install the XFile-enabled Git on each device and use working trees with the same
+origin URL. Both devices need their usual Git credentials with permission to
+write the project's XFile refs. On the source, choose an untracked directory:
+
+------------
+git xfile add xfdoc
+git xfile link
+------------
+
+On the receiving device, run this in its checkout, then choose a source and item:
+
+------------
+git xfile clone
+git xfile list --json
+------------
+
+Registration creates a local snapshot. The first plain Git-origin link publishes
+all eligible ordinary directories without prompting. Keep the publisher online.
+The receiving entry becomes `ready` after the verified files are materialized.
+
+On first use, even for a local listing, XFile prepares a private device
+identity for the current OS account. A new account sees `[]` for the first
+listing. On Linux and macOS the usual state directory is
+`$HOME/.local/state/git-xfile`. For example, if `~/.local/state` is
+root-owned with mode 0755 and there is no XFile state there, a new
+device uses `$HOME/.git-xfile-state` automatically. Both locations use
+mode 0700. The chosen directory continues to hold this device's
+identity on subsequent runs. On Linux XFile creates a separate
+32-byte unlock file at
+`$HOME/.xfile-device-unlock` (mode 0600). On a fresh macOS account it
+uses the user's Keychain. An existing dev.2 installation using the
+standard file or Keychain can keep its identity. Continue to supply
+the original overrides for a custom installation.
+
+Installation and packaging do not enroll the installer or bake secrets
+into an image. No shell setup is required. To read the public key, run
+`git xfile id`. A fresh device can use the Git-origin workflow above.
+For an explicit local pairing, open an invitation in the publishing
+checkout. The interactive exchange creates both private profiles and grants
+the selected peer access to the listed directories. Manually imported
+profiles also work.
+
+COMMANDS
+--------
+add::
+	Register a regular file or directory. A newly registered ordinary directory
+	is eligible for a subsequent bare Git-origin link. Standalone files and
+	explicitly local-only or individually granted items stay outside that automatic
+	scope. Repeating add refreshes a snapshot and preserves its scope.
+	One or more
+	`--to` options replace the entire recipient list. Use `--local-only`
+	to remove all grants. A duration is a positive integer followed by
+	`h` or `d`. A tracked file conflicts. Back up and review any separate
+	migration of a file that already occurs in project history.
+del::
+	Withdraw a local publication or forget a local subscription.
+	The working file and its local protection remain.
+clean::
+	Withdraw all local publications and subscriptions in this working tree.
+list::
+	List local entries. Use `--available` to query paired peers and
+	`--json` for machine-readable output.
+id::
+	Print this account's full public device ID. Only give it to a publisher
+	after verifying that it belongs to the intended recipient.
+link::
+	Publish an encrypted offer on this checkout's origin. A plain link starts a
+	background publisher; use `--foreground` to see its progress and `--stop`
+	to take it offline. Automatic scope includes new ordinary directory
+	registrations. An explicit saved directory selection is restored exactly.
+	Use `--auto` to switch back to eligible directories. Stop an active service
+	before changing scope or picking up new snapshots.
++
+A dev.6 registration does not contain a reliable automatic sharing preference.
+Select an existing directory explicitly with `--dir=<path>`. An explicit
+`--all` grants access to all current unexpired local directory snapshots,
+including individually scoped or local-only directories. Use these overrides
+only for a deliberate grant. A changed device admission policy needs explicit
+scope confirmation where a prior policy is recorded.
++
+To publish a single file for one recipient through the Git origin, get the
+receiver's `git xfile id` over a trusted channel, register the file, and link it.
+Use its full ID or a verified alias in the publisher's paired checkout profile.
+The recipient must also satisfy the protected `xfile.allowedDevice` policy.
+This offer lasts for the running session. Only one publication can be active
+per device and project. Both endpoints need dev.7 for single-file Git offers.
++
+------------
+git xfile add --local-only -- model.step
+git xfile link --file=model.step --to=<receiver-id>
+------------
++
+In a fresh receiving checkout, use `git xfile clone --file=model.step` or
+select it with `git xfile clone`. A checkout already paired for legacy file
+fetches keeps that route for an explicit `--file`; use the interactive picker
+for an origin offer in such a checkout.
++
+Both endpoints need permission to update the repository's `refs/xfile/v6/`
+namespace with noninteractive Git credentials, and must use identical origin
+URLs. Each requester proves possession of its device key. By default, choosing
+the scope admits writers to the request namespace. Set one or more protected
+`xfile.allowedDevice` values (64-digit hexadecimal public keys) before linking
+to restrict that policy. A regular Git clone does not request a grant on origin.
++
+The ref names disclose device public keys and relationships. Host labels, TCP
+candidates, directory names and per-device grants are encrypted. File bytes
+travel on authenticated peer streams. Direct TCP can run in either direction.
+UDP STUN observes an egress address; a TCP connection must succeed independently.
+Protected `xfile.stun` accepts `off` or an observer host and port. Two networks
+that block both TCP directions require a relay. An existing enrolled deployment
+can select protected `xfile.linkBackend=coordinator` on both devices.
+invite::
+	Open a five-minute invitation for one peer. Use `--dir` for an
+	exact published directory or `--all` for all current, unexpired,
+	locally published directories (up to 128). The publisher prints the
+	grant scope. Both devices must have the same exact Git origin URL.
+	Select the invitation on the receiver, compare all six fingerprint
+	groups on both devices, and type `yes` on each if they match. Use
+	a trusted independent channel to compare when in different places.
+	The default alias combines the host name and a short key identifier.
++
+Use `--code` on both devices for a single-use 128-bit invitation
+delivered separately by the publisher. After successful pairing the
+invitation closes and the command serves the data until interrupted.
+A later `git xfile--service run --role=peer` serves existing grants.
+To invite another device, first stop the process using the data port.
++
+IPv4 multicast invitations use UDP 42320 with TTL 1 on one interface.
+Select an interface using `--interface` or `XFILE_INVITE_INTERFACE`.
+If no matching multicast reply arrives, the receiver probes one TCP
+invitation endpoint on 127.0.0.1 (default port 47361, overridden with
+`XFILE_INVITE_LOCAL_PORT`). This also discovers a container whose
+invitation port is published on the host. Use `--interface=none` or
+`XFILE_INVITE_INTERFACE=none` to skip multicast.
+The invitation and data listeners use TCP ports 47361 and 47362 by
+default. For routed or container connections, use a reachable numeric
+address and forward both ports. Keep the advertised data port number
+on the receiver-facing side. During an invitation, discovery reveals
+the device label and lets observers test guesses of the Git origin.
+clone::
+	On a Git-linked project, fetch the available advertisements, request device
+	access, then select a publisher and directory in the terminal. Use
+	`--host=<name> --all` for one publisher or `--all` for all authorized
+	publishers. The publisher must remain online during transfer.
++
+	Fetch from an authenticated peer in the current tree. A host or IP
+	selects an endpoint, while the paired public key establishes identity.
+	In a terminal, omitting path selectors opens a directory menu.
+	A new peer can be discovered or reached via `--connect`. Previously
+	paired peers can be selected while they are serving. Choose a
+	directory number or `all` for the chosen source, then confirm the byte
+	count. Each directory is verified and applied separately. A failure
+	stops the batch and reports progress. File selectors and noninteractive
+	explicit fetches retain their existing behavior.
+	Use `--sealed-only` to retain encrypted content without materializing it.
+
+SECURITY AND AVAILABILITY
+-------------------------
+Keep the wrapping key, local device state and working copy on devices you
+trust. Revocation controls new reads. A device that already obtained a
+plaintext copy or version key can retain it. If the only remaining source is
+offline, pending items cannot be fetched. Native device services require
+a supported POSIX build, such as Linux or macOS.
+
+AFTER GIT CLONE
+---------------
+A regular interactive clone performs a short invitation lookup after
+checkout. Without a matching invitation or target profile the checkout
+finishes without enrolling a device. Quiet, nonterminal, bare, and
+no-checkout clones skip the default interactive lookup.
+Set `xfile.autoClone=off` in protected configuration to disable it,
+or `GIT_TERMINAL_PROMPT=0` to suppress interactive terminal prompts.
+A transfer failure leaves the ordinary checkout available.
+
+For preapproved noninteractive selections, set `xfile.autoClone` to
+`approved` and `xfile.autoOrigin` to the exact trusted Git remote URL
+in protected Git configuration. Add xfile.autoPick
+values such as file=private/demo or dir=CAD. Optionally set xfile.autoHost.
+Automatic transfers require the corresponding locally paired worktree,
+device keys and explicit item grants. Initialization of the new repository
+cannot enable this option for the user. An incomplete XFile transfer
+reports a warning and leaves the ordinary Git checkout available.
+
+TRANSFER COMPATIBILITY
+----------------------
+Modern peers negotiate separately authenticated streams to the chosen
+device. A transfer uses up to four parallel 4 MiB ciphertext ranges. An
+identity's incoming and outgoing data transfers share eight OS-locked
+slots across processes. An enrolled receiver can validate missing or
+corrupt ranges on retry, and can reuse a valid local object after renewed
+authorization. Both sides can still negotiate the legacy sequential
+transfer when talking to version 1.4-dev. A build without POSIX threads
+operates with one lane per item. Unix, direct TCP and authenticated
+multiplex-capable relays use the same per-item authorization.
+
+Paths are valid UTF-8 with portable name, length and canonical caseless
+collision checks. The Unicode 15.1 data used by those checks is compiled
+into the executable.
+
+SEE ALSO
+--------
+linkgit:git-xfile--service[1], linkgit:gitignore[5]
+
+GIT
+---
+Part of the linkgit:git[1] suite
diff --git a/Documentation/meson.build b/Documentation/meson.build
index c7469df1f8..f1340444c6 100644
--- a/Documentation/meson.build
+++ b/Documentation/meson.build
@@ -164,6 +164,8 @@ manpages = {
   'git-version.adoc' : 1,
   'git-web--browse.adoc' : 1,
   'git-worktree.adoc' : 1,
+  'git-xfile.adoc' : 1,
+  'git-xfile--service.adoc' : 1,
   'git-write-tree.adoc' : 1,
   'git.adoc' : 1,
   'gitk.adoc' : 1,
diff --git a/Makefile b/Makefile
index db8f7f5c60..925f3e2471 100644
--- a/Makefile
+++ b/Makefile
@@ -909,6 +909,7 @@ BUILT_INS += git-stage$X
 BUILT_INS += git-status$X
 BUILT_INS += git-switch$X
 BUILT_INS += git-version$X
+BUILT_INS += git-xfile--service$X
 ifndef WITH_BREAKING_CHANGES
 BUILT_INS += git-whatchanged$X
 endif
@@ -1361,6 +1362,31 @@ LIB_OBJS += wildmatch.o
 LIB_OBJS += worktree.o
 LIB_OBJS += wrapper.o
 LIB_OBJS += write-or-die.o
+LIB_OBJS += xfile/protect.o
+LIB_OBJS += xfile/xfunicode.o
+ifeq ($(filter Windows MINGW,$(uname_S)),)
+LIB_OBJS += xfile/xfaudit.o
+LIB_OBJS += xfile/xfcrypto.o
+LIB_OBJS += xfile/xfkeychain.o
+LIB_OBJS += xfile/xfrange.o
+LIB_OBJS += xfile/xfrate.o
+LIB_OBJS += xfile/xfgrant.o
+LIB_OBJS += xfile/xfhub.o
+LIB_OBJS += xfile/xfinvite.o
+LIB_OBJS += xfile/xflink-config.o
+LIB_OBJS += xfile/xflink-transport.o
+LIB_OBJS += xfile/xflink-service.o
+LIB_OBJS += xfile/xfbulletin.o
+LIB_OBJS += xfile/xfrgit.o
+LIB_OBJS += xfile/xfrnet.o
+LIB_OBJS += xfile/xfrpublish.o
+LIB_OBJS += xfile/xflan.o
+LIB_OBJS += xfile/xfnoise.o
+LIB_OBJS += xfile/xfpeer.o
+LIB_OBJS += xfile/xfprofile.o
+LIB_OBJS += xfile/xfrelay.o
+LIB_OBJS += xfile/xfvault.o
+endif
 LIB_OBJS += ws.o
 LIB_OBJS += wt-status.o
 LIB_OBJS += xdiff-interface.o
@@ -1521,6 +1547,7 @@ BUILTIN_OBJS += builtin/verify-pack.o
 BUILTIN_OBJS += builtin/verify-tag.o
 BUILTIN_OBJS += builtin/worktree.o
 BUILTIN_OBJS += builtin/write-tree.o
+BUILTIN_OBJS += builtin/xfile.o
 
 # THIRD_PARTY_SOURCES is a list of patterns compatible with the
 # $(filter) and $(filter-out) family of functions. They specify source
@@ -1863,6 +1890,10 @@ else
 	EXTLIBS += -lz
 endif
 
+ifeq ($(uname_S),Darwin)
+	EXTLIBS += -framework Security -framework CoreFoundation
+endif
+
 ifndef NO_OPENSSL
 	OPENSSL_LIBSSL = -lssl
         ifdef OPENSSLDIR
@@ -2906,7 +2937,9 @@ PRECOMPILED_HEADER := tools/precompiled.h
 PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
 
 ifndef NO_PRECOMPILED_HEADER
-PRECOMPILED_HEADER_USERS := $(filter-out $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
+# The XFile storage engine handles raw POSIX names. Git's Darwin directory
+# wrappers cannot be mixed with native fdopendir() handles.
+PRECOMPILED_HEADER_USERS := $(filter-out xfile/xf%.o $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
 endif
 
 dep_files := $(foreach f,$(OBJECTS) $(PRECOMPILED_HEADER_GCH),$(dir $f).depend/$(notdir $f).d)
diff --git a/builtin.h b/builtin.h
index 4e47a4ebd3..bf4b94af86 100644
--- a/builtin.h
+++ b/builtin.h
@@ -279,6 +279,8 @@ int cmd_verify_tag(int argc, const char **argv, const char *prefix, struct repos
 int cmd_version(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_whatchanged(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_worktree(int argc, const char **argv, const char *prefix, struct repository *repo);
+int cmd_xfile(int argc, const char **argv, const char *prefix, struct repository *repo);
+int cmd_xfile_service(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_write_tree(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_verify_pack(int argc, const char **argv, const char *prefix, struct repository *repo);
 int cmd_show_ref(int argc, const char **argv, const char *prefix, struct repository *repo);
diff --git a/builtin/clean.c b/builtin/clean.c
index 1d5e7e5366..a75fc9ccd4 100644
--- a/builtin/clean.c
+++ b/builtin/clean.c
@@ -10,6 +10,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "builtin.h"
+#include "xfile/protect.h"
 #include "abspath.h"
 #include "config.h"
 #include "dir.h"
@@ -919,7 +920,7 @@ static void correct_untracked_entries(struct dir_struct *dir)
 int cmd_clean(int argc,
 	      const char **argv,
 	      const char *prefix,
-	      struct repository *repo UNUSED)
+	      struct repository *repo)
 {
 	int i, res;
 	int dry_run = 0, remove_directories = 0, quiet = 0, ignored = 0;
@@ -1041,6 +1042,8 @@ int cmd_clean(int argc,
 		if (S_ISDIR(st.st_mode) && !remove_directories)
 			continue;
 
+		if (!dry_run && xfile_protected(repo, ent->name))
+			die(_("refusing to clean XFile-protected path: %s"), ent->name);
 		rel = relative_path(ent->name, prefix, &buf);
 		string_list_append(&del_list, rel);
 	}
diff --git a/builtin/clone.c b/builtin/clone.c
index 4b9929b980..0f60379edb 100644
--- a/builtin/clone.c
+++ b/builtin/clone.c
@@ -20,8 +20,10 @@
 #include "environment.h"
 #include "gettext.h"
 #include "hex.h"
+#include "hash.h"
 #include "lockfile.h"
 #include "parse-options.h"
+#include "parse.h"
 #include "refs.h"
 #include "refspec.h"
 #include "object-file.h"
@@ -47,6 +49,9 @@
 #include "hook.h"
 #include "bundle.h"
 #include "bundle-uri.h"
+#ifdef __APPLE__
+#include <mach-o/dyld.h>
+#endif
 
 /*
  * Overall FIXMEs:
@@ -57,6 +62,109 @@
  *
  */
 
+/* Silent fetches require a locally approved origin and selection. In a real
+ * terminal an invitation may instead be chosen and accepted after checkout. */
+enum xfile_clone_mode { XFILE_ASK, XFILE_APPROVED, XFILE_OFF };
+struct xfile_clone_options {
+	enum xfile_clone_mode mode;
+	const char *origin, *host;
+	struct string_list selected;
+};
+
+static int xfile_clone_config(const char *key, const char *val,
+			     const struct config_context *ctx UNUSED, void *arg)
+{
+	struct xfile_clone_options *o = arg;
+	if (!strcmp(key, "xfile.autoclone"))
+		o->mode = val && !strcmp(val, "approved") ? XFILE_APPROVED :
+			  val && !strcmp(val, "ask") ? XFILE_ASK : XFILE_OFF;
+	else if (!strcmp(key, "xfile.autoorigin"))
+		o->origin = val;
+	else if (!strcmp(key, "xfile.autohost"))
+		o->host = val;
+	else if (!strcmp(key, "xfile.autopick") && val &&
+		 (starts_with(val, "file=") || starts_with(val, "dir=")))
+		string_list_append(&o->selected, val);
+	return 0;
+}
+
+/* Never search PATH for a helper while unlocking private data. */
+static char *xfile_self_executable(void)
+{
+#ifdef __linux__
+	return access("/proc/self/exe", X_OK) ? NULL : xstrdup("/proc/self/exe");
+#elif defined(__APPLE__)
+	uint32_t size = 0;
+	char *buf;
+	_NSGetExecutablePath(NULL, &size);
+	if (!size) return NULL;
+	buf = xmalloc(size);
+	if (_NSGetExecutablePath(buf, &size) || !is_absolute_path(buf)) {
+		free(buf);
+		return NULL;
+	}
+	return buf;
+#else
+	return NULL;
+#endif
+}
+
+static void xfile_after_clone(const char *origin, const char *tree, int quiet)
+{
+	struct xfile_clone_options o = { .selected = STRING_LIST_INIT_DUP };
+	struct string_list_item *item;
+	char *exe = NULL;
+	git_protected_config(xfile_clone_config, &o);
+	if (o.mode == XFILE_OFF)
+		goto done;
+	if (o.mode == XFILE_ASK &&
+	    (quiet || !isatty(0) || !isatty(2) || !git_env_bool("GIT_TERMINAL_PROMPT", 1)))
+		goto done;
+	if (o.mode == XFILE_APPROVED && (!o.origin || !origin || strcmp(o.origin, origin)))
+		goto done;
+	exe = xfile_self_executable();
+	if (!exe)
+		goto done;
+	if (o.mode == XFILE_ASK) {
+		struct child_process child = CHILD_PROCESS_INIT;
+		const struct git_hash_algo *algo = &hash_algos[GIT_HASH_SHA256];
+		struct git_hash_ctx hash;
+		unsigned char digest[GIT_SHA256_RAWSZ];
+
+		if (!origin)
+			goto done;
+		git_hash_init(&hash, algo);
+		git_hash_update(&hash, origin, strlen(origin));
+		git_hash_final(digest, &hash);
+		child.dir = tree;
+		sanitize_repo_env(&child.env);
+		strvec_pushf(&child.env, "GIT_XFILE_CLONE_ORIGIN_HASH=%s",
+			     hash_to_hex_algop(digest, algo));
+		strvec_pushl(&child.args, exe, "xfile", "clone", "--interactive", "--after-clone", NULL);
+		if (run_command(&child))
+			warning(_("XFile transfer pending; retry git xfile clone in the new checkout"));
+		goto done;
+	}
+	for_each_string_list_item(item, &o.selected) {
+		struct child_process child = CHILD_PROCESS_INIT;
+		strvec_push(&child.args, exe);
+		child.no_stdin = 1;
+		child.dir = tree;
+		sanitize_repo_env(&child.env);
+		strvec_pushl(&child.args, "xfile", "clone", NULL);
+		strvec_pushf(&child.args, "--%s", item->string);
+		if (o.host)
+			strvec_pushf(&child.args, "--host=%s", o.host);
+		if (run_command(&child)) {
+			warning(_("XFile selection pending; retry git xfile clone in the new checkout"));
+			break;
+		}
+	}
+done:
+	free(exe);
+	string_list_clear(&o.selected, 0);
+}
+
 struct clone_opts {
 	int wants_head;
 	int detach;
@@ -1728,6 +1836,11 @@ int cmd_clone(int argc,
 	free_refs(mapped_refs);
 	free_refs(remote_head_points_at);
 	free(unborn_head);
+	if (!err && !option_bare && !option_no_checkout && work_tree) {
+		/* An interrupt at a pairing prompt follows a completed checkout. */
+		junk_mode = JUNK_LEAVE_ALL;
+		xfile_after_clone(repo, work_tree, option_verbosity < 0);
+	}
 	free(dir);
 	free(path);
 	free(repo_to_free);
diff --git a/builtin/update-index.c b/builtin/update-index.c
index 018b78d6bb..cc8cba58f7 100644
--- a/builtin/update-index.c
+++ b/builtin/update-index.c
@@ -8,6 +8,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "builtin.h"
+#include "xfile/protect.h"
 #include "config.h"
 #include "environment.h"
 #include "gettext.h"
@@ -285,6 +286,9 @@ static int add_one_path(const struct cache_entry *old, const char *path, int len
 	int option;
 	struct cache_entry *ce;
 
+	if (xfile_protected(the_repository, path))
+		return error(_("refusing to stage XFile-protected path: %s"), path);
+
 	/* Was the old index entry already up-to-date? */
 	if (old && !ce_stage(old) && !ie_match_stat(the_repository->index, old, st, 0))
 		return 0;
diff --git a/builtin/xfile.c b/builtin/xfile.c
new file mode 100644
index 0000000000..fd7b992bdd
--- /dev/null
+++ b/builtin/xfile.c
@@ -0,0 +1,1395 @@
+#include "builtin.h"
+#include "config.h"
+#include "abspath.h"
+#include "dir.h"
+#include "json-writer.h"
+#include "lockfile.h"
+#include "path.h"
+#include "parse.h"
+#include "quote.h"
+#include "repository.h"
+#include "read-cache-ll.h"
+#include "setup.h"
+#include "strbuf.h"
+#include "xfile/protect.h"
+
+static const char xfile_quick_help[] =
+	"Share working files directly between devices in the same Git project.\n"
+	"\n"
+	"  On the publisher:\n"
+	"    git xfile add xfdoc          Register a directory on this device.\n"
+	"    git xfile link               Publish eligible directories to project writers.\n"
+	"  On the receiver:\n"
+	"    git xfile clone              Choose a publisher and what to download.\n"
+	"\n"
+	"  Send just one file to one device:\n"
+	"    git xfile id                              Receiver: show the public device ID.\n"
+	"    git xfile add --local-only -- model.step  Publisher: register the file privately.\n"
+	"    git xfile link --file=model.step --to=<device-id>\n"
+	"    git xfile clone                           Receiver: choose the offered file.\n"
+	"\n"
+	"Keep the publisher online. Use git xfile link --stop before changing a running share.\n"
+	"Use git xfile list to see local entries, or git xfile --help-all for all options.";
+
+static const char xfile_usage[] =
+	"usage: git xfile add [--dry-run] [--to=<device>...] [--serve-via=<device>...] [--local-only] [--ttl=<duration>] -- <path>\n"
+	"   or: git xfile id\n"
+	"   or: git xfile del -- <path>\n"
+	"   or: git xfile clean\n"
+	"   or: git xfile link [--dir=<path> | --all | --auto] [--name=<alias>] [--foreground] | --stop\n"
+	"   or: git xfile link --file=<path> --to=<device-id-or-paired-alias> [--name=<alias>] [--foreground]\n"
+	"   or: git xfile clone [--host=<name-or-address>] [--dir=<path> | --all] [--sealed-only]\n"
+	"   or: git xfile list [--available] [--json]\n"
+	"   or: git xfile invite (--dir=<path> | --all) [--name=<alias>] [--interface=<IPv4-or-none>] [--port=<port>] [--data-port=<port>] [--code]\n"
+	"   or: git xfile clone [--interactive] [--connect=tcp:<IPv4>:<port>] [--name=<alias>] [--interface=<IPv4-or-none>] [--code]\n"
+	"   or: git xfile clone [--host=<name-or-address>] [--dir=<name> | --file=<path>] [--sealed-only]";
+
+static const char xfile_link_help[] =
+	"link --auto uses automatically shareable directories after a saved selection.\n"
+	"link --all explicitly grants access to all current local directory snapshots, including private ones.";
+
+static const char service_usage[] =
+	"usage: git xfile--service identity init\n"
+	"   or: git xfile--service hub init --origin=<url> --endpoint=tcp:<host>:<port> --bundle=<file>\n"
+	"   or: git xfile--service hub enroll --bundle=<file>\n"
+	"   or: git xfile--service hub run --listen=tcp:<address>:<port>\n"
+	"   or: git xfile--service identity show\n"
+	"   or: git xfile--service keychain import\n"
+	"   or: git xfile--service audit [--json]\n"
+	"   or: git xfile--service config check --file <profile>\n"
+	"   or: git xfile--service config import --file <profile>\n"
+	"   or: git xfile--service run --role=peer\n"
+	"   or: git xfile--service run --role=relay --listen=<endpoint>\n"
+	"   or: git xfile--service gc\n"
+	"   or: git xfile--service protect release -- <path>";
+
+#ifndef _WIN32
+# include "xfile/xfpeer.h"
+# include "xfile/xfinvite.h"
+# include "xfile/xfpair-store.h"
+# include "xfile/xfrelay.h"
+# include "xfile/xflink-config.h"
+# include "xfile/xfbulletin.h"
+# include "xfile/xflink-service.h"
+# include "xfile/xfcrypto.h"
+# include <sys/file.h>
+
+static const char *const reasons[] = {
+	"ok", "operation failed", "invalid argument, use git xfile -h",
+	"working tree, tracked path, or local data conflicts with this operation",
+	"identity, unlock file, or paired workspace profile is unavailable",
+	"no accessible authorized source", "authentication, protocol, or integrity failure",
+	"storage or I/O failure", "select one source or item explicitly"
+};
+
+struct listing {
+	int json;
+	struct json_writer jw;
+};
+
+static int print_item(const struct xv_item *item, void *data)
+{
+	struct listing *list = data;
+	const char *state = item->expires && (uint64_t)time(NULL) >= item->expires ?
+				    "expired" :
+			    item->received ? (item->materialized ? "ready" : "sealed") :
+					     "published";
+	if (list->json) {
+		jw_array_inline_begin_object(&list->jw);
+		jw_object_string(&list->jw, "path", item->path);
+		jw_object_string(&list->jw, "kind", item->kind == 'd' ? "dir" : "file");
+		jw_object_string(&list->jw, "state", state);
+		jw_object_intmax(&list->jw, "bytes", item->bytes);
+		jw_object_intmax(&list->jw, "expires", item->expires);
+		jw_end(&list->jw);
+	} else
+		printf("%s\t%s\t%s\n", state, item->kind == 'd' ? "dir" : "file", item->path);
+	return 0;
+}
+
+static int same_or_below(const char *path, const char *root)
+{
+	size_t n = strlen(root);
+	return !strncmp(path, root, n) && (path[n] == '/' || !path[n] || (n == 1 && root[0] == '/'));
+}
+
+static int owned_dir(const char *path, int create)
+{
+	struct stat st;
+	if (lstat(path, &st) && errno == ENOENT && create) {
+		if (mkdir(path, 0700) && errno != EEXIST)
+			return 7;
+	}
+	if (lstat(path, &st))
+		return errno == ENOENT ? 5 : 7;
+	if (!S_ISDIR(st.st_mode) || st.st_uid != geteuid() || (st.st_mode & 077)) {
+		error("XFile vault directory must be private and owned by the current user: %s", path);
+		return 4;
+	}
+	return 0;
+}
+
+/* A worktree can be removed and another repository cloned at the same path.
+ * Keep its random local instance outside every Git object and ref. Use a
+ * separate domain-bound digest for the workspace profile and exact origin. */
+static int local_record(struct repository *r, const char *name, int create,
+			const unsigned char *expected, unsigned char value[32])
+{
+	char *file = repo_git_path(r, "%s", name);
+	struct lock_file lock = LOCK_INIT;
+	unsigned char in[33];
+	ssize_t n;
+	struct stat st;
+	int fd = -1, wr = -1, rc = 4;
+	if (create) {
+		wr = hold_lock_file_for_update_timeout(&lock, file, LOCK_NO_DEREF, 2000);
+		if (wr < 0) {
+			rc = 7;
+			goto out;
+		}
+	}
+	fd = open(file, O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC);
+	if (fd >= 0) {
+		if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_uid != geteuid() ||
+		    st.st_nlink != 1 || st.st_size != 32)
+			goto out;
+		n = read_in_full(fd, in, sizeof(in));
+		if (n != 32 || (expected && memcmp(in, expected, 32)))
+			goto out;
+		memcpy(value, in, 32);
+		rc = 0;
+	} else if (errno == ENOENT) {
+		if (!create) {
+			rc = 5;
+			goto out;
+		}
+		if (expected)
+			memcpy(value, expected, 32);
+		else if (xf_random(value, 32)) {
+			rc = 7;
+			goto out;
+		}
+		rc = 7;
+		if (fchmod(wr, 0600) || write_in_full(wr, value, 32) < 0 || fsync(wr) ||
+		    commit_lock_file(&lock))
+			goto out;
+		rc = 0;
+	}
+out:
+	if (fd >= 0)
+		close(fd);
+	rollback_lock_file(&lock);
+	free(file);
+	return rc;
+}
+
+/* For a local-only publication no profile is necessary. Once a grant or
+ * network operation binds this instance, refreshing it requires the same
+ * trusted workspace ID and remote. Reusing a former checkout gets a fresh
+ * instance even when it has the exact same pathname. */
+static int binding_digest(struct repository *r, const unsigned char workspace[16],
+			  unsigned char digest[32])
+{
+	struct xf_sha256_ctx hash;
+	char *origin = NULL;
+	if (repo_config_get_string(r, "remote.origin.url", &origin) < 0)
+		return 4;
+	xf_sha256_init(&hash);
+	xf_sha256_update(&hash, "git-xfile:workspace-origin", 26);
+	xf_sha256_update(&hash, workspace, 16);
+	if (origin)
+		xf_sha256_update(&hash, origin, strlen(origin));
+	xf_sha256_final(&hash, digest);
+	free(origin);
+	return 0;
+}
+
+static int binding(struct repository *r, const struct xv_ctx *ctx, int network)
+{
+	unsigned char workspace[16], digest[32], stored[32];
+	int rc;
+	if (!network) {
+		rc = local_record(r, "xfile-binding", 0, NULL, stored);
+		if (rc == 5)
+			return 0;
+		if (rc)
+			return rc;
+	}
+	if (xp_workspace(ctx->root, workspace) || binding_digest(r, workspace, digest))
+		return 4;
+	return local_record(r, "xfile-binding", network, digest, stored);
+}
+
+/* Check all effective locations before creating even the first credential.
+ * An external vault never makes it safe to put the identity in a checkout. */
+static int overlaps_dir(const char *a, const char *b)
+{
+	return same_or_below(a, b) || same_or_below(b, a);
+}
+
+static int device_paths(struct repository *r, struct strbuf *store)
+{
+	char home[XV_PATH], key[XV_PATH];
+	const char *custom = getenv("XFILE_VAULT_DIR");
+	struct strbuf state = STRBUF_INIT, vault = STRBUF_INIT, unlock = STRBUF_INIT;
+	struct strbuf boundary = STRBUF_INIT;
+	const char *paths[3];
+	size_t i;
+	int rc = 4;
+
+	if (xp_pin_state_path(home) || xp_file_path(key))
+		goto done;
+	strbuf_addstr(store, custom && *custom ? custom : home);
+	if (!is_absolute_path(store->buf) ||
+	    !strbuf_realpath_forgiving(&vault, store->buf, 0) ||
+	    !strbuf_realpath_forgiving(&state, home, 0))
+		goto done;
+	if (*key && (!strbuf_realpath_forgiving(&unlock, key, 0) ||
+		     overlaps_dir(unlock.buf, state.buf) ||
+		     overlaps_dir(unlock.buf, vault.buf)))
+		goto done;
+	if (r) {
+		paths[0] = repo_get_git_dir(r);
+		paths[1] = repo_get_common_dir(r);
+		paths[2] = repo_get_work_tree(r);
+		for (i = 0; i < ARRAY_SIZE(paths); i++) {
+			if (!paths[i])
+				continue;
+			if (!strbuf_realpath(&boundary, paths[i], 0) ||
+			    overlaps_dir(state.buf, boundary.buf) ||
+			    overlaps_dir(vault.buf, boundary.buf) ||
+			    (*key && overlaps_dir(unlock.buf, boundary.buf)))
+				goto done;
+		}
+	}
+	rc = 0;
+done:
+	strbuf_release(&boundary);
+	strbuf_release(&state);
+	strbuf_release(&vault);
+	strbuf_release(&unlock);
+	return rc;
+}
+
+static int prepare_device(struct repository *r, int legacy_local)
+{
+	unsigned char instance[32];
+	int rc = r ? local_record(r, "xfile-instance", 0, NULL, instance) : 5;
+
+	if (rc && rc != 5)
+		return rc;
+	/* A used checkout can outlive a separately mounted identity directory. */
+	if (!rc) {
+		rc = xp_bootstrap(0);
+		if (rc == 4 && legacy_local)
+			rc = xp_legacy_local();
+		return rc;
+	}
+	return xp_bootstrap(1);
+}
+
+/* Address a worktree by its local absolute path; bind the network identity
+ * separately using the locally imported project profile. */
+static int context(struct repository *r, struct xv_ctx *ctx, struct strbuf *store,
+		   struct strbuf *root, int create, int legacy_local)
+{
+	unsigned char digest[32], instance[32];
+	struct xf_sha256_ctx hash;
+	int rc;
+	size_t i;
+
+	if (!r || !r->gitdir || !repo_get_work_tree(r) ||
+	    !strbuf_realpath(root, repo_get_work_tree(r), 0))
+		return 2;
+	rc = device_paths(r, store);
+	if (rc) {
+		if (rc == 4)
+			error("XFile device or vault paths are invalid, overlap the checkout, or conflict with the unlock backend");
+		return rc;
+	}
+	rc = prepare_device(r, legacy_local);
+	if (rc) {
+		if (rc == 4)
+			error("cannot initialize or unlock this account's XFile device in this checkout; check its original state directory and unlock backend");
+		return rc;
+	}
+	if (create && safe_create_leading_directories_no_share(store->buf) < 0)
+		return 7;
+	rc = owned_dir(store->buf, create);
+	if (rc)
+		return rc;
+	strbuf_addstr(store, "/trees");
+	rc = owned_dir(store->buf, create);
+	if (rc)
+		return rc;
+	rc = local_record(r, "xfile-instance", create, NULL, instance);
+	if (rc)
+		return rc;
+	xf_sha256_init(&hash);
+	xf_sha256_update(&hash, instance, sizeof(instance));
+	xf_sha256_update(&hash, root->buf, root->len);
+	xf_sha256_final(&hash, digest);
+	strbuf_addch(store, '/');
+	for (i = 0; i < sizeof(digest); i++)
+		strbuf_addf(store, "%02x", digest[i]);
+	rc = owned_dir(store->buf, create);
+	if (rc)
+		return rc;
+	ctx->store = store->buf;
+	ctx->root = root->buf;
+	rc = xp_wrap(ctx->wrap);
+	if (rc == 4)
+		error("cannot load the unlock material for this checkout's XFile vault");
+	return rc;
+}
+
+static char *item_path(const char *prefix, const char *s, int stored)
+{
+	struct strbuf b = STRBUF_INIT;
+	while (starts_with(s, "./"))
+		s += 2;
+	if (!*s || is_absolute_path(s))
+		return NULL;
+	if (prefix)
+		strbuf_addstr(&b, prefix);
+	strbuf_addstr(&b, s);
+	while (b.len && b.buf[b.len - 1] == '/')
+		strbuf_setlen(&b, b.len - 1);
+	if (stored ? xv_stored_path_ok(b.buf) : xv_path_ok(b.buf))
+		return strbuf_detach(&b, NULL);
+	strbuf_release(&b);
+	return NULL;
+}
+
+static int install_guard(const char *path, char kind, void *arg)
+{
+	return xv_path_ok(path) ? xfile_install_rule(arg, path, kind) : 2;
+}
+
+struct apply_index {
+	struct repository *repo;
+	struct lock_file lock;
+};
+static void release_apply_index(void *data)
+{
+	struct apply_index *apply = data;
+	rollback_lock_file(&apply->lock);
+}
+static int lock_apply_index(const char *path, char kind, void *data)
+{
+	struct apply_index *apply = data;
+	int rc;
+	if (repo_hold_locked_index(apply->repo, &apply->lock, 0) < 0)
+		return 3;
+	if (apply->repo->index)
+		discard_index(apply->repo->index);
+	rc = install_guard(path, kind, apply->repo);
+	if (rc)
+		release_apply_index(apply);
+	return rc;
+}
+
+static int parse_expiry(const char *text, uint64_t *value)
+{
+	char *end;
+	uintmax_t n, mul, now = time(NULL);
+	if (!*text || *text < '1' || *text > '9')
+		return 2;
+	errno = 0;
+	n = strtoumax(text, &end, 10);
+	if (errno || end == text || !*end || end[1] || (*end != 'h' && *end != 'd'))
+		return 2;
+	mul = *end == 'd' ? 86400 : 3600;
+	if (n > (INT64_MAX - now) / mul)
+		return 2;
+	*value = now + n * mul;
+	return 0;
+}
+
+struct options {
+	const char *path, *host, *dir, *file, *to[XV_ACL], *via[XV_ACL];
+	size_t recipients, delegates;
+	uint64_t expires;
+	int dry, local, ttl, available, json, sealed;
+	const char *iface, *connect, *name;
+	int interactive, after_clone, all, code, foreground, stop;
+	int auto_scope;
+	unsigned port, data_port;
+};
+
+/* Keep the port syntax identical for bind and connect. */
+static int port_number(const char *value, unsigned *port)
+{
+	unsigned long parsed;
+	if (!*value || strlen(value) > 5 || strspn(value, "0123456789") != strlen(value))
+		return 0;
+	parsed = strtoul(value, NULL, 10);
+	if (!parsed || parsed > 65535)
+		return 0;
+	*port = (unsigned)parsed;
+	return 1;
+}
+
+static int parse_args(int argc, const char **argv, struct options *o)
+{
+	const char *op = argv[1];
+	int add = !strcmp(op, "add"), del = !strcmp(op, "del"), list = !strcmp(op, "list");
+	int clone = !strcmp(op, "clone"), invite = !strcmp(op, "invite"), i, end = 0;
+	int link = !strcmp(op, "link");
+	if (!add && !del && !list && !clone && !invite && !link && strcmp(op, "clean"))
+		return 2;
+	for (i = 2; i < argc; i++) {
+		const char *a = argv[i], *v;
+		if (!end && !strcmp(a, "--")) {
+			end = 1;
+			continue;
+		}
+		if (!end && *a == '-') {
+			if (add && !strcmp(a, "--dry-run"))
+				o->dry = 1;
+			else if (add && !strcmp(a, "--local-only"))
+				o->local = 1;
+			else if ((add || link) && skip_prefix(a, "--to=", &v) && *v && o->recipients < XV_ACL)
+				o->to[o->recipients++] = v;
+			else if (add && skip_prefix(a, "--serve-via=", &v) && *v && o->delegates < XV_ACL)
+				o->via[o->delegates++] = v;
+			else if (add && !o->ttl && skip_prefix(a, "--ttl=", &v) && !parse_expiry(v, &o->expires))
+				o->ttl = 1;
+			else if (list && !strcmp(a, "--available"))
+				o->available = 1;
+			else if (list && !strcmp(a, "--json"))
+				o->json = 1;
+			else if (clone && !strcmp(a, "--sealed-only"))
+				o->sealed = 1;
+			else if (clone && !o->host && skip_prefix(a, "--host=", &v) && *v)
+				o->host = v;
+			else if (clone && !strcmp(a, "--interactive"))
+				o->interactive = 1;
+			else if (clone && !strcmp(a, "--after-clone"))
+				o->after_clone = 1;
+			else if (clone && !o->connect && skip_prefix(a, "--connect=", &v) && *v)
+				o->connect = v;
+			else if ((invite || clone) && !strcmp(a, "--code"))
+				o->code = 1;
+			else if ((invite || clone || link) && !o->name && skip_prefix(a, "--name=", &v) && *v)
+				o->name = v;
+			else if ((invite || clone) && !o->iface && skip_prefix(a, "--interface=", &v) && *v)
+				o->iface = v;
+			else if (link && !strcmp(a, "--foreground"))
+				o->foreground = 1;
+			else if (link && !strcmp(a, "--auto"))
+				o->auto_scope = 1;
+			else if (link && !strcmp(a, "--stop"))
+				o->stop = 1;
+			else if ((invite || link || clone) && !strcmp(a, "--all"))
+				o->all = 1;
+			else if (invite && !o->port && skip_prefix(a, "--port=", &v)) {
+				if (!port_number(v, &o->port))
+					return 2;
+			} else if (invite && !o->data_port && skip_prefix(a, "--data-port=", &v)) {
+				if (!port_number(v, &o->data_port))
+					return 2;
+			} else if ((invite || clone || link) && !o->dir && skip_prefix(a, "--dir=", &v) && *v)
+				o->dir = v;
+			else if ((clone || link) && !o->file && skip_prefix(a, "--file=", &v) && *v)
+				o->file = v;
+			else
+				return 2;
+		} else if ((add || del) && !o->path)
+			o->path = a;
+		else
+			return 2;
+	}
+	if (link && o->auto_scope && (o->dir || o->file || o->all || o->stop || o->recipients))
+		return 2;
+	if ((link && o->stop && argc != 3) || ((link || clone) && o->all && (o->dir || o->file || o->connect || o->code || o->iface || o->interactive)))
+		return 2;
+	if (link && (o->recipients > 1 || !!o->file != !!o->recipients))
+		return 2;
+	if (invite && (!!o->all == !!o->dir))
+		return 2;
+	if (clone && ((o->after_clone && !o->interactive) ||
+	    ((o->interactive || o->connect || o->name || o->iface || o->code) && (o->dir || o->file)) ||
+	    (o->connect && o->host)))
+		return 2;
+	return ((add || del) && !o->path) || (o->local && o->recipients) ||
+			       (o->dir && o->file) ?
+		       2 :
+		       0;
+}
+
+#define DATA_PORT 47362
+#define DEFAULT_LISTEN "tcp:0.0.0.0:47362"
+
+struct pairing {
+	struct repository *repo;
+	const struct xv_ctx *ctx;
+	struct xp_profile base;
+	struct xv_item *offers;
+	size_t count, alloc;
+	const char *wanted;
+	char source[XP_ALIAS], advertised[XP_ALIAS];
+	unsigned char origin[32];
+};
+
+static int can_prompt(void)
+{
+	return isatty(STDIN_FILENO) && isatty(STDERR_FILENO) &&
+		git_env_bool("GIT_TERMINAL_PROMPT", 1);
+}
+
+static const char *invite_interface(const struct options *o)
+{
+	return o->iface ? o->iface : getenv("XFILE_INVITE_INTERFACE");
+}
+
+static int project_origin(struct repository *r, unsigned char digest[32])
+{
+	char *url = NULL;
+	if (!r || repo_config_get_string(r, "remote.origin.url", &url) || !url || !*url) {
+		free(url);
+		return 4;
+	}
+	xf_sha256(url, strlen(url), digest);
+	free(url);
+	return 0;
+}
+
+static int collect_directory(const struct xv_item *item, void *data)
+{
+	struct pairing *pair = data;
+	if (item->kind != 'd' || item->received ||
+	    (item->expires && item->expires <= (uint64_t)time(NULL)) ||
+	    (pair->wanted && strcmp(pair->wanted, item->path)))
+		return 0;
+	if (pair->count >= XV_PAIR_MAX) {
+		error("too many directories for one invitation; use --dir");
+		return 2;
+	}
+	ALLOC_GROW(pair->offers, pair->count + 1, pair->alloc);
+	pair->offers[pair->count++] = *item;
+	return 0;
+}
+
+/* Check the binding before a new profile can become visible. A damaged or
+ * removed profile cannot replace a workspace already bound to this checkout. */
+static int check_pair(const unsigned char workspace[16], const struct xp_node *remote,
+		       void *opaque)
+{
+	struct pairing *pair = opaque;
+	unsigned char stored[32], expected[32], origin[32];
+	int rc;
+	repo_config_clear(pair->repo);
+	if (project_origin(pair->repo, origin) || memcmp(origin, pair->origin, sizeof(origin)) ||
+	    (*pair->advertised && strcmp(pair->advertised, remote->alias)))
+		return 4;
+	rc = local_record(pair->repo, "xfile-binding", 0, NULL, stored);
+	if (rc != 5 && (rc || !pair->base.pair_existing ||
+			binding_digest(pair->repo, workspace, expected) ||
+			memcmp(stored, expected, sizeof(stored))))
+		return 4;
+	if ((pair->count || pair->base.pair_existing) && memcmp(workspace, pair->base.workspace, 16))
+		return 4;
+	if (!pair->count)
+		memcpy(pair->base.workspace, workspace, 16);
+	return xp_pair_check(&pair->base, remote->alias, remote->pub, remote->endpoint);
+}
+
+static int accept_pair(const unsigned char workspace[16], const struct xp_node *remote,
+		       void *opaque)
+{
+	struct pairing *pair = opaque;
+	int rc = check_pair(workspace, remote, opaque);
+	if (rc)
+		return rc;
+	rc = xp_pair_merge(&pair->base, remote->alias, remote->pub, remote->endpoint);
+	if (!rc)
+		rc = binding(pair->repo, pair->ctx, 1);
+	if (!rc && pair->count)
+		rc = xv_pair_grant(pair->ctx, pair->offers, pair->count, remote->pub);
+	if (!rc)
+		xsnprintf(pair->source, sizeof(pair->source), "%s", remote->alias);
+	return rc;
+}
+
+static int invite(struct repository *r, const struct xv_ctx *ctx, const struct options *o,
+		  const char *dir)
+{
+	struct pairing pair = { .repo = r, .ctx = ctx, .wanted = dir };
+	char listen[XP_ENDPOINT], host[XP_ENDPOINT], port[6];
+	int fd = -1, rc;
+	unsigned data_port;
+	size_t i;
+	rc = project_origin(r, pair.origin);
+	if (rc) {
+		error("set remote.origin.url to the same project URL on both devices");
+		return rc;
+	}
+	rc = xv_list(ctx, NULL, collect_directory, &pair);
+	if (rc)
+		goto out;
+	if (!pair.count) {
+		error("no matching, unexpired, locally published directory; use git xfile add first");
+		rc = 5;
+		goto out;
+	}
+	xsnprintf(listen, sizeof(listen), "tcp:0.0.0.0:%u", o->data_port ? o->data_port : DATA_PORT);
+	rc = xp_pair_prepare(ctx->root, o->name, listen, NULL, &pair.base);
+	if (rc)
+		goto out;
+	if (xp_endpoint(pair.base.listen, host, sizeof(host), port) != 0) {
+		error("interactive invitations require a TCP data listener");
+		rc = 2;
+		goto out;
+	}
+	data_port = (unsigned)strtoul(port, NULL, 10);
+	if ((o->data_port && o->data_port != data_port) ||
+	    (o->name && strcmp(o->name, pair.base.name))) {
+		error("requested name or data port conflicts with this project's existing profile");
+		rc = 3;
+		goto out;
+	}
+	if (data_port == (o->port ? o->port : XI_DEFAULT_INVITE_PORT)) {
+		error("use distinct invitation and data ports");
+		rc = 2;
+		goto out;
+	}
+	fd = xp_socket_open(pair.base.listen, 1);
+	if (fd < 0) {
+		error("cannot bind data listener %s; stop the existing listener or choose an available port", pair.base.listen);
+		rc = 5;
+		goto out;
+	}
+	fprintf(stderr, "Invitation grants the accepted device access to %zu published director%s:\n",
+		pair.count, pair.count == 1 ? "y" : "ies");
+	for (i = 0; i < pair.count; i++) {
+		fputs("  ", stderr);
+		quote_c_style(pair.offers[i].path, NULL, stderr, 0);
+		fputc('\n', stderr);
+	}
+	fprintf(stderr, "Invitation TCP port %u, data TCP port %u.\n",
+		o->port ? o->port : XI_DEFAULT_INVITE_PORT, data_port);
+	rc = xi_offer(invite_interface(o), o->port ? o->port : XI_DEFAULT_INVITE_PORT,
+		      data_port, pair.base.name, pair.base.workspace, pair.origin, !o->code, accept_pair, &pair);
+	if (!rc) {
+		fprintf(stderr, "Paired with %s. Serving authorized content; Ctrl-C to stop.\n", pair.source);
+		rc = xp_serve(ctx, fd);
+	}
+out:
+	if (fd >= 0)
+		close(fd);
+	free(pair.offers);
+	return rc;
+}
+
+/* Probe without opening the vault, allocating an identity, or importing a
+ * profile. Plain git clone gets this far only in an interactive terminal. */
+struct origin_discovery {
+	int queried, result;
+};
+
+static void report_discovery_error(void)
+{
+	error("cannot read XFile publisher records from origin; check this checkout's origin configuration, network and noninteractive Git credentials");
+}
+
+static int select_source(const struct options *o, const unsigned char origin[32],
+			 int paired, const struct origin_discovery *discovery,
+			 char endpoint[XP_ENDPOINT], char advertised[XP_ALIAS], int *proceed)
+{
+	struct xi_candidate hosts[XI_MAX];
+	size_t i, displayed = 0, index[XI_MAX], found;
+	char line[48], *end;
+	unsigned long pick;
+	*proceed = 0;
+	if (o->connect) {
+		if (strlen(o->connect) >= XP_ENDPOINT)
+			return 2;
+		xsnprintf(endpoint, XP_ENDPOINT, "%s", o->connect);
+		*proceed = 1;
+		return 0;
+	}
+	found = xi_discover(invite_interface(o), origin, hosts);
+	for (i = 0; i < found; i++) {
+		if (o->host && strcmp(o->host, hosts[i].name))
+			continue;
+		index[displayed++] = i;
+		fprintf(stderr, "%zu  %s  %s (invitation)\n", displayed, hosts[i].name, hosts[i].endpoint);
+	}
+	if (!displayed) {
+		*proceed = paired;
+		if (!paired && !o->after_clone) {
+			if (discovery->queried) {
+				if (discovery->result) {
+					report_discovery_error();
+					return discovery->result;
+				}
+				error("origin has no XFile publisher records and no local invitation was found; run git xfile link on the publishing device for this same origin and keep it online");
+				return 5;
+			}
+			fputs("No matching XFile invitation. Start git xfile invite on the publisher, or use --connect.\n", stderr);
+			return 5;
+		}
+		return 0;
+	}
+	if (paired)
+		fputs("p  Browse previously paired devices\n", stderr);
+	fputs("Select invitation number (Enter to skip): ", stderr);
+	fflush(stderr);
+	if (!fgets(line, sizeof(line), stdin) || !strcmp(line, "\n"))
+		return 0;
+	if (paired && !strcmp(line, "p\n")) {
+		*proceed = 1;
+		return 0;
+	}
+	errno = 0;
+	pick = strtoul(line, &end, 10);
+	if (errno || end == line || strcmp(end, "\n") || !pick || pick > displayed)
+		return 2;
+	xsnprintf(endpoint, XP_ENDPOINT, "%s", hosts[index[pick - 1]].endpoint);
+	xsnprintf(advertised, XP_ALIAS, "%s", hosts[index[pick - 1]].name);
+	*proceed = 1;
+	return 0;
+}
+
+/* Serialize publish and explicit release across processes without holding
+ * the general Git index lock during hashing/encryption. A kernel lock has
+ * no stale owner after a crash. Receive commits under the vault and index
+ * locks; it never needs this publication mutex. */
+static int publication_lock(struct repository *r)
+{
+	char *file = repo_git_path(r, "xfile-publication");
+	struct stat st;
+	int fd = open(file, O_CREAT | O_RDWR | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC, 0600);
+	free(file);
+	if (fd >= 0 && (fstat(fd, &st) || !S_ISREG(st.st_mode) ||
+			st.st_uid != geteuid() || st.st_nlink != 1 || (st.st_mode & 077) ||
+			flock(fd, LOCK_EX | LOCK_NB))) {
+		close(fd);
+		fd = -1;
+	}
+	return fd;
+}
+
+static int execute(struct repository *r, const struct xv_ctx *ctx, const char *op,
+		   const struct options *o, const char *path)
+{
+	struct lock_file lock = LOCK_INIT;
+	unsigned char acl[XV_ACL][32], via[XV_ACL][32];
+	size_t i;
+	int pubfd, rc = 0;
+	if (!strcmp(op, "invite"))
+		return invite(r, ctx, o, path);
+	if (o->available)
+		return xp_fetch(ctx, NULL, NULL, NULL, 1, o->json, 0, NULL, NULL);
+	if (!strcmp(op, "list")) {
+		struct listing l = { .json = o->json, .jw = JSON_WRITER_INIT };
+		if (l.json)
+			jw_array_begin(&l.jw, 0);
+		rc = xv_list(ctx, NULL, print_item, &l);
+		if (l.json && !rc) {
+			jw_end(&l.jw);
+			puts(l.jw.json.buf);
+		}
+		jw_release(&l.jw);
+		return rc;
+	}
+	if (!strcmp(op, "clean") || !strcmp(op, "del")) {
+		struct xv_summary summary = { 0 };
+		rc = path ? xv_del_report(ctx, path, &summary) : xv_clean_report(ctx, &summary);
+		if (!rc && !path)
+			rc = xp_gc_parts(ctx, 1);
+		if (!rc)
+			printf("withdrew %" PRIu64 " publication(s), removed %" PRIu64
+			       " subscription(s); %" PRIu64 " logical bytes; retained working files and ignore rules\n",
+			       summary.publications, summary.subscriptions, summary.bytes);
+		return rc;
+	}
+	if (!strcmp(op, "clone")) {
+		struct xv_ctx download = *ctx;
+		struct xv_transfer transfer = { .release_guard = release_apply_index };
+		struct apply_index apply = { .repo = r, .lock = LOCK_INIT };
+		if (!o->sealed && (o->file || (o->dir && strchr(o->dir,'/')))) {
+			const char *target = o->file ? o->file : o->dir;
+			if (!xv_path_ok(target)) return 2;
+			rc = xv_can_apply(ctx,target);
+			if (rc) return rc;
+		}
+		rc = xv_begin_transfer(&download, &transfer);
+		if (!rc && o->interactive)
+			return xp_pick_fetch(&download, o->host, o->sealed, lock_apply_index, &apply);
+		if (!rc)
+			rc = xp_fetch(&download, o->host, o->dir, o->file, 0, 0, o->sealed, lock_apply_index, &apply);
+		return rc;
+	}
+	pubfd = publication_lock(r);
+	if (pubfd < 0)
+		return 3;
+	if (repo_hold_locked_index(r, &lock, 0) < 0) {
+		close(pubfd);
+		return 3;
+	}
+	{
+		struct stat st;
+		if (lstat(path, &st) || (!S_ISDIR(st.st_mode) && !S_ISREG(st.st_mode))) {
+			rc = 2;
+			goto out;
+		}
+		if (xfile_tracked(r, path)) {
+			rc = 3;
+			goto out;
+		}
+		if ((o->recipients || o->delegates) && (rc = xp_check_root(ctx->root)))
+			goto out;
+		for (i = 0; i < o->recipients; i++) {
+			size_t j;
+			if ((rc = xp_peer_key(o->to[i], acl[i])))
+				goto out;
+			for (j = 0; j < i; j++)
+				if (!memcmp(acl[i], acl[j], 32)) {
+					rc = 2;
+					goto out;
+				}
+		}
+		for (i = 0; i < o->delegates; i++) {
+			size_t j;
+			if ((rc = xp_peer_key(o->via[i], via[i])))
+				goto out;
+			for (j = 0; j < i; j++)
+				if (!memcmp(via[i], via[j], 32)) {
+					rc = 2;
+					goto out;
+				}
+		}
+		if (!o->dry && (rc = install_guard(path, S_ISDIR(st.st_mode) ? 'd' : 'f', r)))
+			goto out;
+		rollback_lock_file(&lock);
+		rc = xv_add_via(ctx, path, (const unsigned char(*)[32])acl, o->recipients, o->recipients > 0 || o->local,
+				o->expires, o->ttl, o->dry, (const unsigned char(*)[32])via, o->delegates,
+				o->delegates > 0 || o->local);
+		if (!rc && o->dry) {
+			struct xv_summary summary = { 0 };
+			rc = xv_preview(ctx, path, &summary);
+			if (!rc)
+				printf("preview: %" PRIu64 " entries, %" PRIu64 " bytes\n", summary.entries, summary.bytes);
+		}
+	}
+out:
+	rollback_lock_file(&lock);
+	close(pubfd);
+	return rc;
+}
+
+static int path_in_use(const struct xv_item *item, void *arg)
+{
+	return !strcmp(item->path, arg) ? 3 : 0;
+}
+
+static int release_rule(struct repository *r, const struct xv_ctx *ctx, const char *path)
+{
+	struct lock_file lock = LOCK_INIT;
+	int pubfd = publication_lock(r);
+	int rc = 3;
+	if (pubfd < 0)
+		return 3;
+	if (repo_hold_locked_index(r, &lock, 0) >= 0) {
+		rc = xv_list(ctx, NULL, path_in_use, (void *)path);
+		if (!rc)
+			rc = xfile_release_rule(r, path);
+		rollback_lock_file(&lock);
+	}
+	close(pubfd);
+	return rc;
+}
+
+static void audit_keys(struct json_writer *jw, const char *name,
+		       const unsigned char keys[][32], unsigned count)
+{
+	unsigned i;
+	jw_object_inline_begin_array(jw, name);
+	for (i = 0; i < count; i++) {
+		char hex[65];
+		xp_hex(keys[i], 32, hex);
+		jw_array_string(jw, hex);
+	}
+	jw_end(jw);
+}
+
+static int print_event(const struct xv_event *event, void *data)
+{
+	struct listing *list = data;
+	char hex[33];
+	if (!list->json) {
+		printf("%" PRIu64 "\t%" PRIu64 "\t%s\t%s\n", event->sequence,
+		       event->timestamp, event->operation, event->path);
+		return 0;
+	}
+	jw_array_inline_begin_object(&list->jw);
+	jw_object_intmax(&list->jw, "sequence", event->sequence);
+	jw_object_intmax(&list->jw, "timestamp", event->timestamp);
+	jw_object_string(&list->jw, "operation", event->operation);
+	jw_object_string(&list->jw, "path", event->path);
+	xp_hex(event->share, sizeof(event->share), hex);
+	jw_object_string(&list->jw, "share", hex);
+	xp_hex(event->version, sizeof(event->version), hex);
+	jw_object_string(&list->jw, "version", hex);
+	jw_object_intmax(&list->jw, "epoch", event->epoch);
+	jw_object_intmax(&list->jw, "changes", event->changes);
+	audit_keys(&list->jw, "recipients", event->acl, event->recipients);
+	audit_keys(&list->jw, "delegates", event->via, event->delegates);
+	jw_end(&list->jw);
+	return 0;
+}
+
+static int audit_log(const struct xv_ctx *ctx, int json)
+{
+	struct listing list = { .json = json, .jw = JSON_WRITER_INIT };
+	int rc;
+	if (json)
+		jw_array_begin(&list.jw, 0);
+	rc = xv_audit(ctx, print_event, &list);
+	if (json && !rc) {
+		jw_end(&list.jw);
+		puts(list.jw.json.buf);
+	}
+	jw_release(&list.jw);
+	return rc;
+}
+
+static int link_settings(const char *key, const char *value,
+			 const struct config_context *ctx UNUSED, void *data)
+{
+	struct xh_config *cfg = data;
+	if (!strcmp(key, "xfile.linkdirect"))
+		cfg->relay_only = !git_config_bool(key, value);
+	else if (cfg->git_routes && !strcmp(key, "xfile.stun")) {
+		if (!value || !*value || strlen(value) >= sizeof(cfg->stun))
+			die("invalid protected xfile.stun endpoint");
+		xsnprintf(cfg->stun, sizeof(cfg->stun), "%s", value);
+	} else if (cfg->git_routes && !strcmp(key, "xfile.alloweddevice")) {
+		if (!value || cfg->nr_allowed >= ARRAY_SIZE(cfg->allowed) ||
+		    xp_decode_hex(value, cfg->allowed[cfg->nr_allowed], 32))
+			die("invalid protected xfile.allowedDevice public key");
+		cfg->nr_allowed++;
+	}
+	return 0;
+}
+
+/* A command-line recipient may narrow an administrator's admission policy.
+ * Resolve aliases only through the profile already paired with this checkout. */
+static int link_recipient(struct xh_config *cfg, const char *root, const char *to)
+{
+	unsigned char key[32];
+	if (xp_decode_hex(to, key, sizeof(key)) &&
+	    (xp_check_root(root) || xp_peer_key(to, key))) {
+		error("unknown recipient: use the full public ID from 'git xfile id' or a paired alias");
+		return 4;
+	}
+	/* Check that the ID can take part in a device handshake. */
+	{
+		unsigned char secret[32], self[32], shared[32];
+		int rc;
+		if (xp_load_secret(secret)) {
+			xf_wipe(secret, sizeof(secret));
+			error("cannot unlock this device's identity to verify the recipient");
+			return 4;
+		}
+		xf_public(self, secret);
+		rc = !memcmp(self, key, sizeof(self)) || xf_x25519(shared, secret, key);
+		xf_wipe(secret, sizeof(secret));
+		xf_wipe(shared, sizeof(shared));
+		if (rc) {
+			error("use the full public ID of a different device");
+			return 4;
+		}
+	}
+	if (cfg->nr_allowed) {
+		size_t i;
+		for (i = 0; i < cfg->nr_allowed; i++)
+			if (!memcmp(cfg->allowed[i], key, sizeof(key)))
+				break;
+		if (i == cfg->nr_allowed) {
+			error("recipient is excluded by xfile.allowedDevice");
+			return 4;
+		}
+	}
+	memcpy(cfg->allowed[0], key, sizeof(key));
+	cfg->nr_allowed = 1;
+	return 0;
+}
+
+static int link_backend(const char *key, const char *value,
+			const struct config_context *context UNUSED, void *data)
+{
+	int *use_coordinator = data;
+	if (!strcmp(key, "xfile.linkbackend")) {
+		if (!value || (strcmp(value, "git") && strcmp(value, "coordinator")))
+			die("xfile.linkBackend must be git or coordinator");
+		*use_coordinator = !strcmp(value, "coordinator");
+	}
+	return 0;
+}
+
+static int link_binding(struct repository *r, const char *record,
+			const struct xh_config *cfg, int create)
+{
+	unsigned char digest[32], stored[32];
+	int rc = local_record(r, record, 0, NULL, stored);
+	if (!create && rc == 5)
+		return 0;
+	if ((rc && rc != 5) || !cfg || binding_digest(r, cfg->workspace, digest))
+		return 4;
+	return local_record(r, record, create, digest, stored);
+}
+
+static int link_clone(struct repository *r, struct xv_ctx *ctx,
+		      const struct xh_config *cfg, const struct options *o)
+{
+	struct xh_node nodes[XP_MAX_PEERS];
+	struct apply_index apply = { .repo = r, .lock = LOCK_INIT };
+	struct xv_transfer transfer = { .release_guard = release_apply_index };
+	size_t nr = 0;
+	struct xg_remote remote = { .root = cfg->git_root, .url = cfg->git_origin };
+	int rc = cfg->git_routes ?
+		xb_lookup(&remote, cfg, cfg->stun[0] ? cfg->stun : NULL,
+			  nodes, ARRAY_SIZE(nodes), &nr) : xh_list(cfg, nodes, &nr);
+	if (rc)
+		return rc;
+	if (!nr) {
+		if (!o->after_clone)
+			fputs("xfile: no enrolled publisher online for this project\n", stderr);
+		return o->after_clone ? 0 : 5;
+	}
+	rc = xv_begin_transfer(ctx, &transfer);
+	if (!rc)
+		rc = xp_link_clone(ctx, cfg, nodes, nr, o->host, o->dir, o->file, o->all,
+				   o->sealed, lock_apply_index, &apply);
+	if (rc == 5 && cfg->git_routes)
+		fputs("XFile transfer unavailable: check the selected scope and whether either peer can receive TCP. Git origin carries discovery records only.\n", stderr);
+	release_apply_index(&apply);
+	if (cfg->git_routes)
+		for (size_t i = 0; i < nr; i++)
+			xb_clear_node(nodes + i);
+	xf_wipe(nodes, sizeof(nodes));
+	ctx->transfer = NULL;
+	return rc;
+}
+
+static int report_result(int rc)
+{
+	if (rc)
+		fprintf(stderr, "xfile: %s (exit %d)\n",
+			rc >= 1 && rc <= 8 ? reasons[rc] : "operation interrupted", rc);
+	return rc < 0 ? 7 : rc;
+}
+#endif
+
+int cmd_xfile(int argc, const char **argv, const char *prefix, struct repository *repo)
+{
+#ifndef _WIN32
+	struct options o = { 0 };
+	struct xv_ctx ctx = { 0 };
+	struct strbuf store = STRBUF_INIT, root = STRBUF_INIT;
+	char *path = NULL;
+	char endpoint[XP_ENDPOINT] = { 0 };
+	unsigned char origin[32];
+	struct pairing pair = { .repo = repo, .ctx = &ctx };
+	struct origin_discovery discovery = { 0 };
+	struct xh_config hub = { 0 }, git_cfg = { .git_routes = 1 };
+	const struct xh_config *active;
+	int coordinator = 0, enrolled = 0;
+	int rc, clone, inviting, linking, managed = 0, git_link = 0;
+#endif
+	if (argc == 2 && !strcmp(argv[1], "--version")) {
+		puts("git xfile 1.4-dev.7");
+		return 0;
+	}
+	if (argc <= 1 || (argc == 2 && !strcmp(argv[1], "-h"))) {
+		if (argc == 2)
+			printf("%s\n\n", xfile_usage);
+		puts(xfile_quick_help);
+		return argc <= 1 ? 2 : 0;
+	}
+	if (argc == 2 && !strcmp(argv[1], "id")) {
+		const char *identity[] = { "xfile--service", "identity", "show", NULL };
+		return cmd_xfile_service(3, identity, prefix, repo);
+	}
+	if (argc == 2 && !strcmp(argv[1], "--help-all")) {
+		printf("%s\n\n%s\n", xfile_usage, xfile_link_help);
+		return 0;
+	}
+#ifdef _WIN32
+	return error("native Windows XFile transfers are unavailable; run the XFile-enabled Linux Git in a WSL 2 distribution and its Linux working tree");
+#else
+	rc = parse_args(argc, argv, &o);
+	if (rc)
+		return report_result(rc);
+	clone = !strcmp(argv[1], "clone");
+	inviting = !strcmp(argv[1], "invite");
+	linking = !strcmp(argv[1], "link");
+	if (!o.stop && repo && repo_get_work_tree(repo) && !project_origin(repo, origin)) {
+		unsigned char previous[32];
+		git_protected_config(link_backend, &coordinator);
+		/* A dormant enrollment is irrelevant to Git discovery. When the
+		 * checkout has a coordinator binding, still verify it before use. */
+		if (coordinator || o.after_clone ||
+		    local_record(repo, "xfile-link-binding", 0, NULL, previous) != 5) {
+			rc = xl_project(origin, repo_get_work_tree(repo), &hub);
+			if (rc != 0 && rc != 5) {
+				if (rc == 4)
+					error("cannot read the trusted XFile coordinator enrollment for this checkout");
+				goto out;
+			}
+			enrolled = !rc;
+		}
+		managed = enrolled && (coordinator || o.after_clone);
+		memcpy(git_cfg.workspace, origin, sizeof(git_cfg.workspace));
+		git_cfg.git_root = repo_get_work_tree(repo);
+		if (repo_config_get_string_tmp(repo, "remote.origin.url", &git_cfg.git_origin)) {
+			rc = 4;
+			goto out;
+		}
+		if (managed)
+			git_protected_config(link_settings, &hub);
+		else if (!coordinator && linking)
+			git_link = 1;
+		else if (!coordinator && clone && !o.after_clone && !o.name &&
+			 (!o.file || (xp_check_root(git_cfg.git_root) &&
+			  local_record(repo, "xfile-binding", 0, NULL, previous) == 5)) &&
+			 !o.connect && !o.code && !o.iface) {
+			struct xg_remote r = { .root = git_cfg.git_root, .url = git_cfg.git_origin };
+			unsigned char stored[32];
+			size_t nr = 0;
+			struct xg_ref records[XP_MAX_PEERS];
+			int bound = !local_record(repo, "xfile-git-binding", 0, NULL, stored);
+			int paired = !xp_check_root(git_cfg.git_root);
+			/* A user opening the interactive picker may be upgrading a
+			 * paired checkout. Its old profile must not hide Git offers.
+			 * Keep offline, noninteractive paired retrieval on its original path. */
+			if (o.all || bound || can_prompt() || !paired) {
+				rc = xg_list(&r, "refs/xfile/v6/offers/", records, ARRAY_SIZE(records), &nr);
+				discovery.queried = 1;
+				discovery.result = rc;
+				if (rc && ((o.dir && !paired) || o.file || o.all || bound || !can_prompt())) {
+					report_discovery_error();
+					goto out;
+				}
+				git_link = !rc && nr;
+				if (!git_link && ((o.dir && !paired) || o.file || o.all || bound || !can_prompt())) {
+					error("origin has no XFile publisher records; run git xfile link on the source and keep it online");
+					rc = 5;
+					goto out;
+				}
+			}
+		}
+		if (git_link)
+			git_protected_config(link_settings, &git_cfg);
+	}
+	active = git_link ? &git_cfg : &hub;
+	if (linking && o.file && !git_link) {
+		error("directed file links require Git-origin discovery");
+		rc = 4;
+		goto out;
+	}
+	if ((linking && !o.stop && !managed && !git_link) ||
+	    (clone && o.all && !managed && !git_link)) {
+		error(coordinator ? "no trusted XFile coordinator enrollment for this project" :
+			"this checkout needs an origin for XFile rendezvous");
+		rc = 4;
+		goto out;
+	}
+	if (o.after_clone && managed) {
+		const char *hex = getenv("GIT_XFILE_CLONE_ORIGIN_HASH");
+		unsigned char original[32];
+		if (!can_prompt() || !hex || xp_decode_hex(hex, original, 32) ||
+		    memcmp(original, origin, 32)) {
+			rc = 0;
+			goto out;
+		}
+	}
+	if (inviting && !can_prompt())
+		return report_result(2);
+	if (clone && ((!managed && !git_link) || o.connect || o.code || o.iface || o.name) && !o.dir && !o.file &&
+	    (o.interactive || o.connect || o.name || o.iface || o.code || can_prompt())) {
+		int proceed = 0;
+		int paired = repo && repo_get_work_tree(repo) && !xp_check_root(repo_get_work_tree(repo));
+		if (!can_prompt())
+			return report_result(o.after_clone ? 0 : 2);
+		o.interactive = 1;
+		rc = project_origin(repo, origin);
+		if (rc == 4 && !paired && !o.after_clone)
+			error("no usable remote.origin.url for Git-backed XFile discovery");
+		if (o.after_clone) {
+			unsigned char original[32];
+			const char *hex = getenv("GIT_XFILE_CLONE_ORIGIN_HASH");
+			if (rc || !hex || xp_decode_hex(hex, original, sizeof(original)) ||
+			    memcmp(original, origin, sizeof(origin)))
+				return 0;
+		}
+		if (rc && !o.connect && paired) {
+			/* Legacy profiles can pair worktrees without a Git remote. */
+			proceed = 1;
+			rc = 0;
+		} else if (!rc)
+			rc = select_source(&o, origin, paired, &discovery, endpoint, pair.advertised, &proceed);
+		if (rc || !proceed)
+			return report_result(rc);
+	}
+	if ((inviting || linking) && (o.dir || o.file) &&
+	    !(path = item_path(prefix, o.dir ? o.dir : o.file, 1)))
+		return report_result(2);
+	if (o.path && !(path = item_path(prefix, o.path, !strcmp(argv[1], "del"))))
+		return report_result(2);
+	rc = context(repo, &ctx, &store, &root, strcmp(argv[1], "list") || o.available,
+		     !o.available && !o.recipients && !o.delegates && strcmp(argv[1], "clone"));
+	if (!rc && linking && o.stop) {
+		rc = xl_stop(&ctx);
+		goto out;
+	}
+	if (!rc) {
+		rc = link_binding(repo, "xfile-link-binding", enrolled ? &hub : NULL, 0);
+		if (rc == 4)
+			error("cannot verify this checkout's saved XFile coordinator binding against its enrollment and origin");
+	}
+	if (!rc) {
+		rc = link_binding(repo, "xfile-git-binding", git_cfg.git_origin ? &git_cfg : NULL, 0);
+		if (rc == 4)
+			error("cannot verify this checkout's saved XFile Git binding against its current origin");
+	}
+	if (!rc && linking && o.file)
+		rc = link_recipient(&git_cfg, ctx.root, o.to[0]);
+	if (!rc && (linking || ((managed || git_link) && clone && (!o.file || git_link) &&
+	    !o.connect && !o.code && !o.iface && !o.name))) {
+		rc = binding(repo, &ctx, 0);
+		if (rc == 4)
+			error("cannot verify this checkout's legacy pairing profile and origin against its saved binding");
+		if (!rc)
+			rc = link_binding(repo, git_link ? "xfile-git-binding" : "xfile-link-binding", active, 1);
+		if (!rc && linking)
+			rc = xl_publish(&ctx, active, o.name, path, !!o.file, o.all, o.auto_scope, o.foreground);
+		else if (!rc)
+			rc = link_clone(repo, &ctx, active, &o);
+		goto out;
+	}
+	if (!rc && endpoint[0]) {
+		rc = xp_pair_prepare(ctx.root, o.name, DEFAULT_LISTEN, NULL, &pair.base);
+		if (!rc && o.name && strcmp(o.name, pair.base.name))
+			rc = 3;
+		if (!rc) {
+			memcpy(pair.origin, origin, sizeof(origin));
+			rc = xi_join(endpoint, pair.base.name, origin, !o.code,
+					     check_pair, accept_pair, &pair);
+		}
+		if (!rc)
+			o.host = pair.source;
+	}
+	if (!rc && (o.available || clone || !strcmp(argv[1], "add")))
+		rc = binding(repo, &ctx, o.available || o.recipients || o.delegates || !strcmp(argv[1], "clone"));
+	if (rc == 5 && !strcmp(argv[1], "list") && !o.available) {
+		if (o.json)
+			puts("[]");
+		rc = 0;
+	} else if (!rc)
+		rc = execute(repo, &ctx, argv[1], &o, path);
+out:
+	xf_wipe(&git_cfg, sizeof(git_cfg));
+	free(path);
+	xf_wipe(&hub, sizeof(hub));
+	xf_wipe(ctx.wrap, sizeof(ctx.wrap));
+	strbuf_release(&store);
+	strbuf_release(&root);
+	return report_result(rc);
+#endif
+}
+
+int cmd_xfile_service(int argc, const char **argv, const char *prefix, struct repository *repo)
+{
+#ifndef _WIN32
+	struct xv_ctx ctx = { 0 };
+	struct strbuf store = STRBUF_INIT, root = STRBUF_INIT;
+	int rc;
+#endif
+	if (argc < 2 || (argc == 2 && (!strcmp(argv[1], "-h") || !strcmp(argv[1], "--help-all")))) {
+		puts(service_usage);
+		return argc < 2 ? 2 : 0;
+	}
+#ifdef _WIN32
+	(void)prefix;
+	(void)repo;
+	return error("native Windows XFile device services are unavailable; use the XFile-enabled Linux Git in the same WSL 2 distribution as the working tree");
+#else
+	if (!strcmp(argv[1], "hub")) {
+		rc = device_paths(repo, &store);
+		if (!rc)
+			rc = prepare_device(repo, 0);
+		if (!rc)
+			rc = xl_admin(argc - 2, argv + 2, repo ? repo_get_work_tree(repo) : NULL);
+		goto done;
+	}
+	if (argc == 4 && !strcmp(argv[1], "run") && !strcmp(argv[2], "--role=relay") &&
+	    starts_with(argv[3], "--listen="))
+		return report_result(xp_relay_run(argv[3] + 9));
+	if (strcmp(argv[1], "run") && strcmp(argv[1], "gc") &&
+	    strcmp(argv[1], "protect") && strcmp(argv[1], "audit")) {
+		const char *show[] = { "identity", "show" };
+		int ident = argc == 3 && !strcmp(argv[1], "identity") &&
+			(!strcmp(argv[2], "init") || !strcmp(argv[2], "show"));
+		int config = argc == 5 && !strcmp(argv[1], "config") &&
+			(!strcmp(argv[2], "check") || !strcmp(argv[2], "import")) &&
+			!strcmp(argv[3], "--file");
+		int import_key = argc == 3 && !strcmp(argv[1], "keychain") &&
+			!strcmp(argv[2], "import");
+
+		if (!ident && !config && !import_key)
+			return report_result(2);
+		rc = device_paths(repo, &store);
+		if (!rc && !import_key)
+			rc = prepare_device(repo, 0);
+		if (!rc)
+			rc = ident ? xp_service(NULL, ARRAY_SIZE(show), show) :
+				xp_service(NULL, argc - 1, argv + 1);
+		goto done;
+	}
+	if (!strcmp(argv[1], "audit")) {
+		unsigned char instance[32];
+
+		if (!(argc == 2 || (argc == 3 && !strcmp(argv[2], "--json"))) ||
+		    !repo || !repo_get_work_tree(repo))
+			return report_result(2);
+		/* There can be no audit events before the first registration. */
+		rc = local_record(repo, "xfile-instance", 0, NULL, instance);
+		if (!rc)
+			rc = context(repo, &ctx, &store, &root, 0, 1);
+	} else {
+		rc = context(repo, &ctx, &store, &root, 1, strcmp(argv[1], "run"));
+	}
+	if (rc == 5 && !strcmp(argv[1], "audit")) {
+		if (argc == 3)
+			puts("[]");
+		rc = 0;
+		goto done;
+	}
+	if (!rc && !strcmp(argv[1], "run"))
+		rc = binding(repo, &ctx, 1);
+	if (!rc && !strcmp(argv[1], "audit"))
+		rc = audit_log(&ctx, argc == 3);
+	else if (!rc && !strcmp(argv[1], "gc")) {
+		rc = argc == 2 ? xv_gc(&ctx) : 2;
+		if (!rc)
+			rc = xp_gc_parts(&ctx, 0);
+	} else if (!rc && !strcmp(argv[1], "protect")) {
+		char *path = NULL;
+		rc = 2;
+		if (argc == 5 && !strcmp(argv[2], "release") && !strcmp(argv[3], "--") &&
+		    (path = item_path(prefix, argv[4], 1)))
+			rc = release_rule(repo, &ctx, path);
+		free(path);
+	} else if (!rc)
+		rc = xp_service(&ctx, argc - 1, argv + 1);
+done:
+	xf_wipe(ctx.wrap, sizeof(ctx.wrap));
+	strbuf_release(&store);
+	strbuf_release(&root);
+	return report_result(rc);
+#endif
+}
diff --git a/command-list.txt b/command-list.txt
index bc361aac8c..6b35a8eefc 100644
--- a/command-list.txt
+++ b/command-list.txt
@@ -212,6 +212,8 @@ git-version                             ancillaryinterrogators
 git-whatchanged                         ancillaryinterrogators          complete
 git-worktree                            mainporcelain
 git-write-tree                          plumbingmanipulators
+git-xfile                               mainporcelain
+git-xfile--service                      ancillarymanipulators
 gitattributes                           userinterfaces
 gitcli                                  userinterfaces
 gitcore-tutorial                        guide
diff --git a/contrib/xfile/unicode/LICENSE.txt b/contrib/xfile/unicode/LICENSE.txt
new file mode 100644
index 0000000000..8a4a6af827
--- /dev/null
+++ b/contrib/xfile/unicode/LICENSE.txt
@@ -0,0 +1,42 @@
+UNICODE LICENSE V3
+
+COPYRIGHT AND PERMISSION NOTICE
+
+Copyright © 1991-2026 Unicode, Inc.
+Data source notices: © 2023 Unicode®, Inc.
+
+NOTICE TO USER: Carefully read the following legal agreement. BY
+DOWNLOADING, INSTALLING, COPYING OR OTHERWISE USING DATA FILES, AND/OR
+SOFTWARE, YOU UNEQUIVOCALLY ACCEPT, AND AGREE TO BE BOUND BY, ALL OF THE
+TERMS AND CONDITIONS OF THIS AGREEMENT. IF YOU DO NOT AGREE, DO NOT
+DOWNLOAD, INSTALL, COPY, DISTRIBUTE OR USE THE DATA FILES OR SOFTWARE.
+
+Permission is hereby granted, free of charge, to any person obtaining a
+copy of data files and any associated documentation (the "Data Files") or
+software and any associated documentation (the "Software") to deal in the
+Data Files or Software without restriction, including without limitation
+the rights to use, copy, modify, merge, publish, distribute, and/or sell
+copies of the Data Files or Software, and to permit persons to whom the
+Data Files or Software are furnished to do so, provided that either (a)
+this copyright and permission notice appear with all copies of the Data
+Files or Software, or (b) this copyright and permission notice appear in
+associated Documentation.
+
+THE DATA FILES AND SOFTWARE ARE PROVIDED "AS IS", WITHOUT WARRANTY OF ANY
+KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
+MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT OF
+THIRD PARTY RIGHTS.
+
+IN NO EVENT SHALL THE COPYRIGHT HOLDER OR HOLDERS INCLUDED IN THIS NOTICE
+BE LIABLE FOR ANY CLAIM, OR ANY SPECIAL INDIRECT OR CONSEQUENTIAL DAMAGES,
+OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS,
+WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION,
+ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THE DATA
+FILES OR SOFTWARE.
+
+Except as contained in this notice, the name of a copyright holder shall
+not be used in advertising or otherwise to promote the sale, use or other
+dealings in these Data Files or Software without prior written
+authorization of the copyright holder.
+
+SPDX-License-Identifier: Unicode-3.0
diff --git a/contrib/xfile/unicode/README.md b/contrib/xfile/unicode/README.md
new file mode 100644
index 0000000000..a8e9880bfd
--- /dev/null
+++ b/contrib/xfile/unicode/README.md
@@ -0,0 +1,15 @@
+# XFile Unicode tables
+
+The checked-in tables use Unicode 15.1.0. See LICENSE.txt for the Unicode
+copyright and license.
+
+Obtain UnicodeData.txt, CaseFolding.txt and DerivedCoreProperties.txt from
+the [Unicode Character Database](https://www.unicode.org/Public/15.1.0/ucd/).
+The generator checks the hashes of its inputs. To reproduce the tables,
+run the following commands from the repository root.
+
+    python3 contrib/xfile/unicode/generate.py /usr/share/unicode /tmp/xfunicode-data.inc
+    cmp /tmp/xfunicode-data.inc xfile/xfunicode-data.inc
+
+The ordinary build compiles the checked-in tables. Python is required only
+to regenerate them.
diff --git a/contrib/xfile/unicode/generate.py b/contrib/xfile/unicode/generate.py
new file mode 100644
index 0000000000..265683219a
--- /dev/null
+++ b/contrib/xfile/unicode/generate.py
@@ -0,0 +1,83 @@
+#!/usr/bin/env python3
+"""Generate XFile Unicode 15.1.0 tables from a local, exact UCD release."""
+import argparse
+import functools
+import hashlib
+from pathlib import Path
+
+SOURCES = {
+    'UnicodeData.txt': '2fc713e6a31a87c4850a37fe2caffa4218180fadb5de86b43a143ddb4581fb86',
+    'CaseFolding.txt': '4e55acfdc32825a22e87670e9056a3bf94ad7c5400065778e9e10f8314372bcf',
+    'DerivedCoreProperties.txt': 'f55d0db69123431a7317868725b1fcbf1eab6b265d756d1bd7f0f6d9f9ee108b',
+}
+
+
+def build(directory):
+    contents = {}
+    for name, expected in SOURCES.items():
+        data = (directory / name).read_bytes()
+        if hashlib.sha256(data).hexdigest() != expected:
+            raise ValueError(f'UCD 15.1.0 input digest mismatch for {name}')
+        contents[name] = data.decode('utf-8').splitlines()
+    decomp, fold, combining, ignorable = {}, {}, [], []
+    for line in contents['UnicodeData.txt']:
+        code, _, _, ccc, _, mapping, *_ = line.split(';')
+        cp = int(code, 16)
+        if mapping and not mapping.startswith('<'):
+            decomp[cp] = [int(x, 16) for x in mapping.split()]
+        if int(ccc):
+            combining.append((cp, cp, int(ccc)))
+    for line in contents['CaseFolding.txt']:
+        fields = line.partition('#')[0].strip().split(';')
+        if len(fields) > 2 and fields[1].strip() in ('C', 'F'):
+            fold[int(fields[0], 16)] = [int(x, 16) for x in fields[2].split()]
+    for line in contents['DerivedCoreProperties.txt']:
+        fields = line.partition('#')[0].strip().split(';')
+        if len(fields) == 2 and fields[1].strip() == 'Default_Ignorable_Code_Point':
+            bounds = fields[0].strip().split('..')
+            ignorable.append((int(bounds[0], 16), int(bounds[-1], 16), 1))
+
+    @functools.cache
+    def expand(cp):
+        return sum((expand(i) for i in decomp[cp]), ()) if cp in decomp else (cp,)
+
+    text = ['/* SPDX-License-Identifier: Unicode-3.0',
+            ' * Modified data, derived from the Unicode Character Database 15.1.0.',
+            ' * Copyright © 2023 Unicode®, Inc. See contrib/xfile/unicode/LICENSE.txt.',
+            ' * Generated by contrib/xfile/unicode/generate.py; do not edit.',
+            ' */']
+    for name, table in [('decompose', {k: expand(k) for k in decomp}), ('fold', fold)]:
+        pool, indexes = [], {}
+        entries = []
+        for cp, mapping in sorted(table.items()):
+            mapping = tuple(mapping)
+            if mapping not in indexes:
+                indexes[mapping] = len(pool)
+                pool.extend(mapping)
+            entries.append((cp, indexes[mapping], len(mapping)))
+        assert len(pool) < 65536 and max(x[-1] for x in entries) <= 4
+        text += [f'static const uint32_t {name}_values[] = {{']
+        for start in range(0, len(pool), 10):
+            text += ['\t' + ', '.join(f'0x{x:x}' for x in pool[start:start+10]) + ',']
+        text += ['};', f'static const struct mapping {name}_map[] = {{']
+        text += [f'\t{{0x{cp:x}, {idx}, {n}}},' for cp, idx, n in entries]
+        text += ['};']
+    for name, rows in [('canonical_class', combining), ('ignorable', ignorable)]:
+        ranges = []
+        for lo, hi, value in rows:
+            if ranges and ranges[-1][1] + 1 == lo and ranges[-1][2] == value:
+                ranges[-1] = (ranges[-1][0], hi, value)
+            else:
+                ranges.append((lo, hi, value))
+        text += [f'static const struct property {name}[] = {{']
+        text += [f'\t{{0x{lo:x}, 0x{hi:x}, {value}}},' for lo, hi, value in ranges]
+        text += ['};']
+    return '\n'.join(text) + '\n'
+
+
+if __name__ == '__main__':
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument('ucd', type=Path)
+    parser.add_argument('output', type=Path)
+    args = parser.parse_args()
+    args.output.write_text(build(args.ucd), encoding='utf-8')
diff --git a/entry.c b/entry.c
index 1c4f0f4407..3080cf9a76 100644
--- a/entry.c
+++ b/entry.c
@@ -1,6 +1,7 @@
 #define USE_THE_REPOSITORY_VARIABLE
 
 #include "git-compat-util.h"
+#include "xfile/protect.h"
 #include "odb.h"
 #include "odb/streaming.h"
 #include "dir.h"
@@ -487,6 +488,10 @@ int checkout_entry_ca(struct cache_entry *ce, struct conv_attrs *ca,
 	struct stat st;
 	struct conv_attrs ca_buf;
 
+	if (!topath && !state->base_dir_len && state->istate &&
+	    xfile_protected(state->istate->repo, ce->name))
+		return error(_("refusing to write XFile-protected path: %s"), ce->name);
+
 	if (ce->ce_flags & CE_WT_REMOVE) {
 		if (topath)
 			/*
diff --git a/git.c b/git.c
index 2d27ad4175..3a9ebd86f5 100644
--- a/git.c
+++ b/git.c
@@ -686,6 +686,8 @@ static struct cmd_struct commands[] = {
 #endif
 	{ "worktree", cmd_worktree, RUN_SETUP },
 	{ "write-tree", cmd_write_tree, RUN_SETUP },
+	{ "xfile", cmd_xfile, RUN_SETUP_GENTLY | NO_PARSEOPT },
+	{ "xfile--service", cmd_xfile_service, RUN_SETUP_GENTLY | NO_PARSEOPT },
 };
 
 static struct cmd_struct *get_builtin(const char *s)
diff --git a/meson.build b/meson.build
index b5ac4403c8..3d8596304d 100644
--- a/meson.build
+++ b/meson.build
@@ -579,6 +579,8 @@ libgit_sources = [
   'worktree.c',
   'wrapper.c',
   'write-or-die.c',
+  'xfile/protect.c',
+  'xfile/xfunicode.c',
   'ws.c',
   'wt-status.c',
   'xdiff-interface.c',
@@ -598,6 +600,32 @@ libgit_sources += custom_target(
   env: script_environment,
 )
 
+if host_machine.system() != 'windows'
+  libgit_sources += [
+    'xfile/xfaudit.c',
+    'xfile/xfcrypto.c',
+    'xfile/xfkeychain.c',
+    'xfile/xfrange.c',
+    'xfile/xfrate.c',
+    'xfile/xfgrant.c',
+    'xfile/xfhub.c',
+    'xfile/xfinvite.c',
+    'xfile/xflink-config.c',
+    'xfile/xflink-transport.c',
+    'xfile/xflink-service.c',
+    'xfile/xfbulletin.c',
+    'xfile/xfrgit.c',
+    'xfile/xfrnet.c',
+    'xfile/xfrpublish.c',
+    'xfile/xflan.c',
+    'xfile/xfnoise.c',
+    'xfile/xfpeer.c',
+    'xfile/xfprofile.c',
+    'xfile/xfrelay.c',
+    'xfile/xfvault.c',
+  ]
+endif
+
 builtin_sources = [
   hook_list,
   'builtin/add.c',
@@ -729,6 +757,7 @@ builtin_sources = [
   'builtin/verify-tag.c',
   'builtin/worktree.c',
   'builtin/write-tree.c',
+  'builtin/xfile.c',
 ]
 
 third_party_excludes = [
@@ -1589,7 +1618,7 @@ sha1_backend = get_option('sha1_backend')
 sha1_unsafe_backend = get_option('sha1_unsafe_backend')
 sha256_backend = get_option('sha256_backend')
 
-security_framework = dependency('Security', required: 'CommonCrypto' in [https_backend, sha1_backend, sha1_unsafe_backend])
+security_framework = dependency('Security', required: host_machine.system() == 'darwin' or 'CommonCrypto' in [https_backend, sha1_backend, sha1_unsafe_backend])
 core_foundation_framework = dependency('CoreFoundation', required: security_framework.found())
 if https_backend == 'auto' and security_framework.found()
   https_backend = 'CommonCrypto'
@@ -1605,6 +1634,10 @@ if https_backend == 'auto' and openssl.found()
   https_backend = 'openssl'
 endif
 
+if host_machine.system() == 'darwin' and https_backend != 'CommonCrypto'
+  libgit_dependencies += [security_framework, core_foundation_framework]
+endif
+
 if https_backend == 'CommonCrypto'
   libgit_dependencies += security_framework
   libgit_dependencies += core_foundation_framework
diff --git a/read-cache.c b/read-cache.c
index 59c94d6e27..61b532b44c 100644
--- a/read-cache.c
+++ b/read-cache.c
@@ -8,6 +8,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "git-compat-util.h"
+#include "xfile/protect.h"
 #include "config.h"
 #include "convert.h"
 #include "date.h"
@@ -871,6 +872,9 @@ int add_to_index(struct index_state *istate, const char *path, struct stat *st,
 			  (intent_only ? ADD_CACHE_NEW_ONLY : 0));
 	unsigned hash_flags = pretend ? 0 : INDEX_WRITE_OBJECT;
 
+	if (xfile_protected(istate->repo, path))
+		return error(_("refusing to stage XFile-protected path: %s"), path);
+
 	if (flags & ADD_CACHE_RENORMALIZE)
 		hash_flags |= INDEX_RENORMALIZE;
 
diff --git a/t/meson.build b/t/meson.build
index ae7479a98e..08b7612099 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -957,6 +957,7 @@ integration_tests = [
   't7526-commit-pathspec-file.sh',
   't7527-builtin-fsmonitor.sh',
   't7528-signed-commit-ssh.sh',
+  't7529-xfile.sh',
   't7600-merge.sh',
   't7601-merge-pull-config.sh',
   't7602-merge-octopus-many.sh',
diff --git a/t/t7529-xfile.sh b/t/t7529-xfile.sh
new file mode 100755
index 0000000000..0087dd749e
--- /dev/null
+++ b/t/t7529-xfile.sh
@@ -0,0 +1,147 @@
+#!/bin/sh
+
+test_description='native XFile registrations, Git isolation and working tree protections'
+
+. ./test-lib.sh
+
+# HOME points at the trash directory, but on macOS it does not isolate the
+# login Keychain. This ordinary regression must only create local fixtures.
+sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR
+XFILE_UNLOCK_BACKEND=file
+export XFILE_UNLOCK_BACKEND
+
+test_expect_success 'quick help shows both sides and advanced options are discoverable' '
+	git xfile -h >quick &&
+	test_grep "git xfile add xfdoc" quick &&
+	test_grep "git xfile link " quick &&
+	test_grep "git xfile clone " quick &&
+	test_grep "git xfile link --file=" quick &&
+	test_grep "git xfile --help-all" quick &&
+	git xfile --help-all >options &&
+	test_grep -- "--serve-via=" options &&
+	test_grep -- "--sealed-only" options
+'
+
+test_expect_success !MINGW 'builtin dispatch and first local listing' '
+	git --list-cmds=builtins >builtins &&
+	test_grep "^xfile$" builtins &&
+	git init r &&
+	echo "[]" >expect &&
+	git -C r xfile list --json >actual &&
+	test_cmp expect actual &&
+	test_path_is_file "$HOME/.local/state/git-xfile/identity" &&
+	test_path_is_file "$HOME/.xfile-device-unlock"
+'
+
+test_expect_success !MINGW 'private local entry does not affect any Git ref or object' '
+	XFILE_HOME="$TRASH_DIRECTORY/device" &&
+	XFILE_UNLOCK_FILE="$TRASH_DIRECTORY/key" &&
+	export XFILE_HOME XFILE_UNLOCK_FILE &&
+	mkdir -m 700 "$XFILE_HOME" &&
+	(umask 077 && test-tool genrandom key 32 >"$XFILE_UNLOCK_FILE") &&
+	git -C r commit --allow-empty -m initial &&
+	git -C r cat-file --batch-all-objects --batch-check >before &&
+	echo model >"r/my [part].step" &&
+	git -C r xfile add -- "my [part].step" &&
+	git -C r check-ignore -- "my [part].step" &&
+	git -C r add -A &&
+	git -C r diff --cached --exit-code &&
+	git -C r cat-file --batch-all-objects --batch-check >after &&
+	test_cmp before after &&
+	test_must_fail git -C r add -f -- "my [part].step" &&
+	git -C r cat-file --batch-all-objects --batch-check >again &&
+	test_cmp before again
+'
+
+test_expect_success !MINGW 'ignored stash and alternate index cannot store a private blob' '
+	echo "my [part].step" >candidate &&
+	git -C r hash-object --stdin <"r/my [part].step" >private-id &&
+	test_must_fail git -C r update-index --add -- "my [part].step" &&
+	test_must_fail git -C r stash push --all &&
+	test_must_fail git -C r cat-file -e "$(cat private-id)" &&
+	test_path_is_file "r/my [part].step"
+'
+
+test_expect_success !MINGW 'protected paths survive clean even after withdrawal' '
+	touch r/also-untracked &&
+	test_must_fail git -C r clean -fdx &&
+	test_path_is_file r/also-untracked &&
+	test_path_is_file "r/my [part].step" &&
+	git -C r xfile del -- "my [part].step" &&
+	test_must_fail git -C r clean -fdx &&
+	git -C r check-ignore -- "my [part].step" &&
+	git -C r xfile--service protect release -- "my [part].step" &&
+	test_expect_code 1 git -C r check-ignore -- "my [part].step"
+'
+
+test_expect_success !MINGW 'checkout and hard reset preflight the entire tree' '
+	(
+		cd r &&
+		git checkout -b legacy &&
+		mkdir -p cad &&
+		echo archive >cad/one &&
+		git add cad/one &&
+		git commit -m legacy &&
+		git checkout - &&
+		mkdir -p cad &&
+		echo local-secret >cad/one &&
+		git xfile add -- cad &&
+		git rev-parse HEAD >../before-head &&
+		test_must_fail git checkout legacy &&
+		test_must_fail git reset --hard legacy &&
+		git rev-parse HEAD >../after-head &&
+		test_cmp ../before-head ../after-head &&
+		echo local-secret >../expected-content &&
+		test_cmp ../expected-content cad/one
+	)
+'
+
+test_expect_success !MINGW 'linked worktree registrations retain separate ownership of common exclusions' '
+	git -C r worktree add --detach ../linked HEAD &&
+	mkdir -p linked/cad &&
+	echo linked >linked/cad/one &&
+	git -C linked xfile add -- cad &&
+	git -C linked xfile del -- cad &&
+	git -C linked xfile--service protect release -- cad &&
+	git -C r check-ignore -- cad/one &&
+	test_must_fail git -C r add -f -- cad/one &&
+	git -C r xfile clean &&
+	git -C r xfile--service protect release -- cad &&
+	test_expect_code 1 git -C r check-ignore -- cad/one
+'
+
+test_expect_success !MINGW 'subdirectory argument resolves from caller and tracked preflight stops a publication' '
+	mkdir -p r/sub &&
+	echo test >r/sub/local &&
+	git -C r/sub xfile add -- ./local &&
+	git -C r check-ignore sub/local &&
+	echo tracked >r/sub/other &&
+	git -C r add sub/other &&
+	test_expect_code 3 git -C r xfile add -- sub &&
+	test_must_fail git -C r xfile--service protect release -- sub/local &&
+	git -C r xfile list --json >actual &&
+	test_grep sub/local actual
+'
+
+test_expect_success !MINGW 'auditing an unused checkout is read-only' '
+	git init audit-empty &&
+	echo "[]" >want &&
+	XFILE_HOME="$TRASH_DIRECTORY/audit-unused-state" \
+		git -C audit-empty xfile--service audit --json >actual &&
+	test_cmp want actual &&
+	test_path_is_missing "$TRASH_DIRECTORY/audit-unused-state" &&
+	test_path_is_missing audit-empty/.git/xfile-instance
+'
+
+test_expect_success !MINGW 'private audit describes a publication and withdrawal' '
+	echo event >r/audited-model &&
+	git -C r xfile add -- audited-model &&
+	git -C r xfile del -- audited-model &&
+	git -C r xfile--service audit --json >events &&
+	test_grep "audited-model" events &&
+	test_grep "recipients" events &&
+	test_grep "sequence" events &&
+	test_must_fail git -C r xfile--service audit --invalid
+'
+
+test_done
diff --git a/unpack-trees.c b/unpack-trees.c
index 689b517ad3..65283eb480 100644
--- a/unpack-trees.c
+++ b/unpack-trees.c
@@ -1,6 +1,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "git-compat-util.h"
+#include "xfile/protect.h"
 #include "advice.h"
 #include "strvec.h"
 #include "repository.h"
@@ -495,6 +496,14 @@ static int check_updates(struct unpack_trees_options *o,
 		return 0;
 	}
 
+	/* Preflight the entire update before creating or removing any file. */
+	for (i = 0; i < istate->cache_nr; i++) {
+		const struct cache_entry *ce = istate->cache[i];
+		if ((ce->ce_flags & (CE_UPDATE | CE_WT_REMOVE)) &&
+		    xfile_protected(repo, ce->name))
+			die(_("refusing to overwrite XFile-protected path: %s"), ce->name);
+	}
+
 	if (o->clone)
 		setup_collided_checkout_detection(&state, istate);
 
diff --git a/xfile/posix-dir.h b/xfile/posix-dir.h
new file mode 100644
index 0000000000..4c9740042a
--- /dev/null
+++ b/xfile/posix-dir.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_POSIX_DIR_H
+#define XFILE_POSIX_DIR_H
+
+#include "git-compat-util.h"
+
+/*
+ * Work with raw filesystem names here. In particular, fdopendir() returns
+ * a native DIR even when Git wraps opendir() for macOS precomposition.
+ */
+#ifdef PRECOMPOSE_UNICODE
+#undef DIR
+#undef dirent
+#undef closedir
+#undef opendir
+#undef readdir
+#endif
+
+#endif
diff --git a/xfile/protect.c b/xfile/protect.c
new file mode 100644
index 0000000000..cff0729949
--- /dev/null
+++ b/xfile/protect.c
@@ -0,0 +1,205 @@
+#include "git-compat-util.h"
+#include "abspath.h"
+#include "dir.h"
+#include "lockfile.h"
+#include "path.h"
+#include "read-cache-ll.h"
+#include "repository.h"
+#include "strbuf.h"
+#include "string-list.h"
+#include "xfile/protect.h"
+#include "xfile/xfunicode.h"
+
+static char *loaded_from;
+static struct string_list retained = STRING_LIST_INIT_DUP;
+
+/* Compare whole components; an operation on a directory also touches children. */
+static int overlap(const char *a, const char *b)
+{
+	size_t x = strlen(a), y = strlen(b);
+	while (x && a[x - 1] == '/')
+		x--;
+	while (y && b[y - 1] == '/')
+		y--;
+	if (!git_fspathncmp(a, b, x < y ? x : y) &&
+	    (x == y || (x < y ? b[x] : a[y]) == '/'))
+		return 1;
+	return xfu_overlap(a, b);
+}
+
+static int read_file(const char *file, struct strbuf *out)
+{
+	struct stat st;
+	if (lstat(file, &st) < 0)
+		return errno == ENOENT ? 0 : -1;
+	if (!S_ISREG(st.st_mode) || st.st_size > (off_t)(16 * 1024 * 1024))
+		return -1;
+	return strbuf_read_file(out, file, 0) < 0 || memchr(out->buf, 0, out->len) ? -1 : 0;
+}
+
+static int matches(const char *buf, size_t len, const char *s)
+{
+	return strlen(s) == len && !memcmp(buf, s, len);
+}
+
+static void forget_rules(void)
+{
+	FREE_AND_NULL(loaded_from);
+	string_list_clear(&retained, 0);
+}
+
+/* A separate private file belongs to each linked worktree, even though
+ * info/exclude is shared. No unlocking key is needed to prevent data loss. */
+int xfile_protected(struct repository *r, const char *path)
+{
+	struct string_list_item *item;
+	const char *dir;
+	if (!r || !r->gitdir || !path || !*path)
+		return 0;
+	dir = repo_get_git_dir(r);
+	if (!loaded_from || strcmp(loaded_from, dir)) {
+		char *file = repo_git_path(r, "xfile-protected");
+		struct strbuf data = STRBUF_INIT;
+		char *p, *nl;
+		forget_rules();
+		if (read_file(file, &data))
+			die("cannot read XFile protection records");
+		loaded_from = xstrdup(dir);
+		for (p = data.buf; p < data.buf + data.len; p = nl + 1) {
+			nl = strchr(p, '\n');
+			if (!nl || nl == p)
+				die("invalid XFile protection records");
+			*nl = 0;
+			string_list_append(&retained, p);
+		}
+		free(file);
+		strbuf_release(&data);
+	}
+	for_each_string_list_item(item, &retained)
+		if (overlap(path, item->string))
+			return 1;
+	return 0;
+}
+
+int xfile_tracked(struct repository *r, const char *path)
+{
+	unsigned int i;
+	if (repo_read_index(r) < 0)
+		return 1;
+	for (i = 0; i < r->index->cache_nr; i++)
+		if (overlap(r->index->cache[i]->name, path))
+			return 1;
+	return 0;
+}
+
+/* Atomically add/remove exactly a line or marker/rule pair we own.
+ * All unrelated bytes survive; retries can finish either half of an update. */
+static int edit(const char *file, const char *key, const char *rule, int add)
+{
+	struct lock_file lock = LOCK_INIT;
+	struct strbuf data = STRBUF_INIT, out = STRBUF_INIT;
+	const char *p, *end;
+	int found = 0, rc = 7;
+	int fd = hold_lock_file_for_update_timeout(&lock, file, LOCK_NO_DEREF, 1500);
+	if (fd < 0 || read_file(file, &data))
+		goto done;
+	end = data.buf + data.len;
+	for (p = data.buf; p < end;) {
+		const char *q = memchr(p, '\n', end - p), *next = q ? q + 1 : end;
+		int hit = matches(p, (q ? q : end) - p, key);
+		if (hit && rule) {
+			const char *e = memchr(next, '\n', end - next);
+			if (matches(next, (e ? e : end) - next, rule))
+				next = e ? e + 1 : end;
+			else
+				hit = 0;
+		}
+		if (hit)
+			found = 1;
+		if (!hit || add)
+			strbuf_add(&out, p, next - p);
+		p = next;
+	}
+	if (add && !found) {
+		strbuf_complete_line(&out);
+		strbuf_addf(&out, "%s\n", key);
+		if (rule)
+			strbuf_addf(&out, "%s\n", rule);
+	}
+	if (!strbuf_cmp(&data, &out)) {
+		rc = 0;
+		goto done;
+	}
+	if (write_in_full(fd, out.buf, out.len) < 0 || fsync(fd) || commit_lock_file(&lock))
+		goto done;
+	rc = 0;
+done:
+	rollback_lock_file(&lock);
+	strbuf_release(&data);
+	strbuf_release(&out);
+	return rc;
+}
+
+static int change_rule(struct repository *r, const char *path, char kind, int add)
+{
+	struct strbuf mark = STRBUF_INIT, pattern = STRBUF_INIT, wt = STRBUF_INIT;
+	char *registry = repo_git_path(r, "xfile-protected");
+	char *exclude = repo_git_path(r, "info/exclude");
+	const unsigned char *s;
+	int rc = 7;
+	if (safe_create_leading_directories(r, exclude) < 0 ||
+	    !strbuf_realpath(&wt, repo_get_work_tree(r), 0))
+		goto done;
+	strbuf_addstr(&mark, "# git-xfile-v1 ");
+	for (s = (unsigned char *)wt.buf; *s; s++)
+		strbuf_addf(&mark, "%02x", (unsigned)*s);
+	strbuf_addstr(&mark, " ");
+	strbuf_addstr(&mark, path);
+	strbuf_addch(&pattern, '/');
+	for (s = (const unsigned char *)path; *s; s++) {
+		if (strchr("\\[]*?!# ", *s))
+			strbuf_addch(&pattern, '\\');
+		strbuf_addch(&pattern, *s);
+	}
+	if (kind == 'd')
+		strbuf_addch(&pattern, '/');
+	if (add) {
+		struct dir_struct dir = DIR_INIT;
+		int dtype = kind == 'd' ? DT_DIR : DT_REG;
+		rc = edit(registry, path, NULL, 1);
+		if (!rc)
+			rc = edit(exclude, mark.buf, pattern.buf, 1);
+		if (!rc) {
+			setup_standard_excludes(&dir);
+			if (!is_excluded(&dir, r->index, path, &dtype))
+				rc = 3;
+			dir_clear(&dir);
+		}
+	} else {
+		rc = edit(exclude, mark.buf, pattern.buf, 0);
+		if (!rc && kind == 'f') {
+			strbuf_addch(&pattern, '/');
+			rc = edit(exclude, mark.buf, pattern.buf, 0);
+		}
+		if (!rc)
+			rc = edit(registry, path, NULL, 0);
+	}
+done:
+	forget_rules();
+	free(registry);
+	free(exclude);
+	strbuf_release(&mark);
+	strbuf_release(&pattern);
+	strbuf_release(&wt);
+	return rc;
+}
+
+int xfile_install_rule(struct repository *r, const char *path, char kind)
+{
+	return xfile_tracked(r, path) ? 3 : change_rule(r, path, kind, 1);
+}
+
+int xfile_release_rule(struct repository *r, const char *path)
+{
+	return change_rule(r, path, 'f', 0);
+}
diff --git a/xfile/protect.h b/xfile/protect.h
new file mode 100644
index 0000000000..28f6d6ab7c
--- /dev/null
+++ b/xfile/protect.h
@@ -0,0 +1,9 @@
+#ifndef XFILE_PROTECT_H
+#define XFILE_PROTECT_H
+
+struct repository;
+int xfile_protected(struct repository *r, const char *path);
+int xfile_tracked(struct repository *r, const char *path);
+int xfile_install_rule(struct repository *r, const char *path, char kind);
+int xfile_release_rule(struct repository *r, const char *path);
+#endif
diff --git a/xfile/xfaudit.c b/xfile/xfaudit.c
new file mode 100644
index 0000000000..7da2dadcc1
--- /dev/null
+++ b/xfile/xfaudit.c
@@ -0,0 +1,359 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Bounded, authenticated local audit. A write-ahead intent makes the audit
+ * event and vault state mutation recoverable across a crash on either side
+ * of the metadata rename. Data and wrapping keys are never event fields. */
+#if defined(__APPLE__) && !defined(_DARWIN_C_SOURCE)
+# define _DARWIN_C_SOURCE 1
+#endif
+#ifndef _POSIX_C_SOURCE
+# define _POSIX_C_SOURCE 200809L
+#endif
+#include "xfaudit.h"
+#include "xfcrypto.h"
+#include <sys/stat.h>
+#include <fcntl.h>
+#include <unistd.h>
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <time.h>
+
+#define AUDIT_KEEP 256U
+#define EVENT_MAX  (XV_PATH + 2U * XV_ACL * 32U + 128U)
+#define LOG_MAX	   (16U + AUDIT_KEEP * (4U + EVENT_MAX))
+#define JOURNAL	   "audit-pending"
+#define LOG	   "audit-events"
+
+struct window {
+	unsigned char *bytes;
+	size_t len, oldest_size, last_pos, last_size;
+	uint64_t last;
+	unsigned count;
+};
+
+static uint32_t get4(const unsigned char *p)
+{
+	return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
+}
+static void set4(unsigned char *p, uint32_t v)
+{
+	p[0] = v >> 24;
+	p[1] = v >> 16;
+	p[2] = v >> 8;
+	p[3] = v;
+}
+static uint64_t get8(const unsigned char *p)
+{
+	return ((uint64_t)get4(p) << 32) | get4(p + 4);
+}
+static void set8(unsigned char *p, uint64_t v)
+{
+	set4(p, (uint32_t)(v >> 32));
+	set4(p + 4, (uint32_t)v);
+}
+static int transfer(int fd, int writing, unsigned char *p, size_t n)
+{
+	while (n) {
+		ssize_t got = writing ? write(fd, p, n) : read(fd, p, n);
+		if (got < 0 && errno == EINTR)
+			continue;
+		if (got <= 0)
+			return 7;
+		p += got;
+		n -= (size_t)got;
+	}
+	return 0;
+}
+
+static int encryption_key(const unsigned char wrap[32], const unsigned char salt[32],
+			  const char *name, unsigned char key[32])
+{
+	return xf_hkdf(salt, 32, wrap, 32, name, strlen(name), key, 32);
+}
+
+int xfa_open_blob(int dir, const unsigned char wrap[32], const char *name, size_t max,
+		     unsigned char **plain, size_t *size)
+{
+	int fd, rc = 6;
+	unsigned char salt[32], key[32], nonce[12] = { 0 }, tag[16];
+	unsigned char *p = NULL;
+	struct stat st;
+	size_t n = 0;
+	*plain = NULL;
+	*size = 0;
+	fd = openat(dir, name, O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_NONBLOCK);
+	if (fd < 0)
+		return errno == ENOENT ? 5 : 7;
+	if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_uid != geteuid() ||
+	    (st.st_mode & 077) || st.st_nlink != 1 || st.st_size < 48 ||
+	    (uint64_t)st.st_size > max + 48)
+		goto out;
+	n = (size_t)st.st_size - 48;
+	p = malloc(n ? n : 1);
+	if (!p) {
+		rc = 7;
+		goto out;
+	}
+	if (transfer(fd, 0, salt, 32) || transfer(fd, 0, p, n) || transfer(fd, 0, tag, 16) ||
+	    encryption_key(wrap, salt, name, key) || xf_open(key, nonce, name, strlen(name), p, n, tag, p))
+		goto out;
+	*plain = p;
+	*size = n;
+	p = NULL;
+	rc = 0;
+out:
+	if (p) {
+		xf_wipe(p, n);
+		free(p);
+	}
+	xf_wipe(key, sizeof(key));
+	close(fd);
+	return rc;
+}
+
+int xfa_save_blob(int dir, const unsigned char wrap[32], const char *name,
+		     const unsigned char *plain, size_t n)
+{
+	unsigned char salt[32], key[32], nonce[12] = { 0 }, tag[16], *cipher;
+	char tmp[35];
+	int fd = -1, rc = 7;
+	size_t i;
+	cipher = malloc(n ? n : 1);
+	if (!cipher)
+		return 7;
+	if (xf_random(salt, 32) || encryption_key(wrap, salt, name, key) ||
+	    xf_seal(key, nonce, name, strlen(name), plain, n, cipher, tag))
+		goto out;
+	tmp[0] = 't';
+	tmp[1] = '-';
+	for (i = 0; i < 16; i++)
+		snprintf(tmp + 2 + 2 * i, 3, "%02x", (unsigned)salt[i]);
+	fd = openat(dir, tmp, O_CREAT | O_EXCL | O_CLOEXEC | O_WRONLY, 0600);
+	if (fd < 0)
+		goto out;
+	if (!transfer(fd, 1, salt, 32) && !transfer(fd, 1, cipher, n) && !transfer(fd, 1, tag, 16) &&
+	    !fsync(fd) && !renameat(dir, tmp, dir, name) && !fsync(dir))
+		rc = 0;
+	close(fd);
+	unlinkat(dir, tmp, 0);
+out:
+	xf_wipe(key, 32);
+	free(cipher);
+	return rc;
+}
+
+static size_t encode(const struct xv_event *e, unsigned char *p)
+{
+	size_t plen = strlen(e->path), op = strlen(e->operation);
+	size_t n = 68;
+	set8(p, e->sequence);
+	set8(p + 8, e->timestamp);
+	set8(p + 16, e->epoch);
+	memcpy(p + 24, e->share, 16);
+	memcpy(p + 40, e->version, 16);
+	set4(p + 56, e->changes);
+	p[60] = e->recipients;
+	p[61] = e->delegates;
+	p[62] = (unsigned char)op;
+	p[63] = 0;
+	set4(p + 64, (uint32_t)plen);
+	memcpy(p + n, e->operation, op);
+	n += op;
+	memcpy(p + n, e->path, plen);
+	n += plen;
+	memcpy(p + n, e->acl, e->recipients * 32);
+	n += e->recipients * 32;
+	memcpy(p + n, e->via, e->delegates * 32);
+	n += e->delegates * 32;
+	return n;
+}
+static int decode(const unsigned char *p, size_t n, struct xv_event *e)
+{
+	unsigned a, b, op, plen;
+	if (n < 68)
+		return 6;
+	a = p[60];
+	b = p[61];
+	op = p[62];
+	plen = get4(p + 64);
+	if (p[63] || a > XV_ACL || b > XV_ACL || !op || op >= sizeof(e->operation) ||
+	    !plen || plen >= XV_PATH || n != 68 + op + plen + (a + b) * 32 ||
+	    memchr(p + 68, 0, op + plen))
+		return 6;
+	memset(e, 0, sizeof(*e));
+	e->sequence = get8(p);
+	e->timestamp = get8(p + 8);
+	e->epoch = get8(p + 16);
+	memcpy(e->share, p + 24, 16);
+	memcpy(e->version, p + 40, 16);
+	e->changes = get4(p + 56);
+	e->recipients = a;
+	e->delegates = b;
+	p += 68;
+	memcpy(e->operation, p, op);
+	p += op;
+	memcpy(e->path, p, plen);
+	p += plen;
+	memcpy(e->acl, p, a * 32);
+	p += a * 32;
+	memcpy(e->via, p, b * 32);
+	return e->sequence && xv_stored_path_ok(e->path) ? 0 : 6;
+}
+
+/* Read all records before invoking callbacks or appending a new event. */
+static int load_window(int dir, const unsigned char wrap[32], struct window *w)
+{
+	size_t pos;
+	unsigned i;
+	int rc;
+	memset(w, 0, sizeof(*w));
+	rc = xfa_open_blob(dir, wrap, LOG, LOG_MAX, &w->bytes, &w->len);
+	if (rc == 5)
+		return 0;
+	if (rc)
+		return rc;
+	if (w->len < 8 || memcmp(w->bytes, "XAL1", 4))
+		return 6;
+	w->count = get4(w->bytes + 4);
+	if (!w->count || w->count > AUDIT_KEEP)
+		return 6;
+	for (i = 0, pos = 8; i < w->count; i++) {
+		struct xv_event e;
+		size_t n;
+		if (w->len - pos < 4)
+			return 6;
+		n = get4(w->bytes + pos);
+		if (n > w->len - pos - 4 || decode(w->bytes + pos + 4, n, &e) ||
+		    (i && e.sequence != w->last + 1))
+			return 6;
+		if (!i)
+			w->oldest_size = n + 4;
+		w->last = e.sequence;
+		w->last_pos = pos + 4;
+		w->last_size = n;
+		pos += 4 + n;
+	}
+	return pos == w->len ? 0 : 6;
+}
+static void release_window(struct window *w)
+{
+	if (w->bytes) {
+		xf_wipe(w->bytes, w->len);
+		free(w->bytes);
+	}
+}
+int xfa_read(int dir, const unsigned char wrap[32], xv_event_cb fn, void *arg)
+{
+	struct window w;
+	size_t pos;
+	int rc = load_window(dir, wrap, &w);
+	if (!rc && fn) {
+		for (pos = 8; pos < w.len;) {
+			struct xv_event e;
+			size_t n = get4(w.bytes + pos);
+			pos += 4;
+			rc = decode(w.bytes + pos, n, &e);
+			if (!rc)
+				rc = fn(&e, arg);
+			xf_wipe(&e, sizeof(e));
+			if (rc)
+				break;
+			pos += n;
+		}
+	}
+	release_window(&w);
+	return rc;
+}
+int xfa_prepare(int dir, const unsigned char wrap[32], unsigned char mode,
+		const unsigned char expected[32], struct xv_event *event)
+{
+	struct window w;
+	struct stat st;
+	unsigned char buf[EVENT_MAX + 37];
+	int rc;
+	time_t now;
+	size_t n;
+	if (!fstatat(dir, JOURNAL, &st, AT_SYMLINK_NOFOLLOW) || errno != ENOENT)
+		return 7;
+	rc = load_window(dir, wrap, &w);
+	now = time(NULL);
+	if (!rc && (w.last == UINT64_MAX || now < 0))
+		rc = 7;
+	if (!rc) {
+		event->sequence = w.last + 1;
+		event->timestamp = (uint64_t)now;
+		memcpy(buf, "XAP1", 4);
+		buf[4] = mode;
+		memcpy(buf + 5, expected, 32);
+		n = encode(event, buf + 37);
+		rc = xfa_save_blob(dir, wrap, JOURNAL, buf, 37 + n);
+		xf_wipe(buf, 37 + n);
+	}
+	release_window(&w);
+	return rc;
+}
+static int append(int dir, const unsigned char wrap[32], const unsigned char *event, size_t n, uint64_t sequence)
+{
+	struct window w;
+	unsigned char *data = NULL;
+	size_t start, retained, end;
+	int rc = load_window(dir, wrap, &w);
+	if (rc)
+		goto out;
+	if (w.last == sequence) {
+		rc = w.last_size == n && !memcmp(w.bytes + w.last_pos, event, n) ? 0 : 6;
+		goto out;
+	}
+	if (w.last == UINT64_MAX || w.last + 1 != sequence) {
+		rc = 6;
+		goto out;
+	}
+	start = 8 + (w.count == AUDIT_KEEP ? w.oldest_size : 0);
+	retained = w.count ? w.len - start : 0;
+	end = 8 + retained + 4 + n;
+	if (end > LOG_MAX || !(data = malloc(end))) {
+		rc = 7;
+		goto out;
+	}
+	memcpy(data, "XAL1", 4);
+	set4(data + 4, w.count == AUDIT_KEEP ? w.count : w.count + 1);
+	if (retained)
+		memcpy(data + 8, w.bytes + start, retained);
+	set4(data + 8 + retained, (uint32_t)n);
+	memcpy(data + 12 + retained, event, n);
+	rc = xfa_save_blob(dir, wrap, LOG, data, end);
+	xf_wipe(data, end);
+out:
+	free(data);
+	release_window(&w);
+	return rc;
+}
+int xfa_recover(int dir, const unsigned char wrap[32], xfa_state probe, void *arg)
+{
+	struct xv_event e;
+	unsigned char *p = NULL, actual[32];
+	size_t n = 0;
+	unsigned char mode;
+	int present = 0, rc = xfa_open_blob(dir, wrap, JOURNAL, EVENT_MAX + 37, &p, &n);
+	if (rc == 5)
+		return 0;
+	if (rc)
+		return rc;
+	if (n < 37 || memcmp(p, "XAP1", 4) || (p[4] != 'M' && p[4] != 'D' && p[4] != 'G') ||
+	    decode(p + 37, n - 37, &e)) {
+		rc = 6;
+		goto out;
+	}
+	mode = p[4];
+	rc = probe(arg, mode, &e, actual, &present);
+	if (!rc && ((mode == 'M' && present && !memcmp(p + 5, actual, 32)) || (mode != 'M' && !present)))
+		rc = append(dir, wrap, p + 37, n - 37, e.sequence);
+	if (!rc && (unlinkat(dir, JOURNAL, 0) || fsync(dir)))
+		rc = 7;
+out:
+	xf_wipe(p, n);
+	free(p);
+	xf_wipe(&e, sizeof(e));
+	return rc;
+}
diff --git a/xfile/xfaudit.h b/xfile/xfaudit.h
new file mode 100644
index 0000000000..2b1f6b20ab
--- /dev/null
+++ b/xfile/xfaudit.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_AUDIT_H
+#define XF_AUDIT_H
+#include "xfvault.h"
+typedef int (*xfa_state)(void *, unsigned char, const struct xv_event *, unsigned char[32], int *);
+/* Called only under the worktree vault lock. 'M' compares the desired record
+ * digest, 'D' tests record absence, 'G' tests immutable-object absence. */
+/* Authenticated named blobs, installed atomically within the locked vault. */
+int xfa_open_blob(int dir, const unsigned char wrap[32], const char *name, size_t max,
+		  unsigned char **plain, size_t *size);
+int xfa_save_blob(int dir, const unsigned char wrap[32], const char *name,
+		  const unsigned char *plain, size_t size);
+int xfa_prepare(int, const unsigned char[32], unsigned char, const unsigned char[32], struct xv_event *);
+int xfa_recover(int, const unsigned char[32], xfa_state, void *);
+int xfa_read(int, const unsigned char[32], xv_event_cb, void *);
+#endif
diff --git a/xfile/xfbulletin.c b/xfile/xfbulletin.c
new file mode 100644
index 0000000000..23da3e0c59
--- /dev/null
+++ b/xfile/xfbulletin.c
@@ -0,0 +1,832 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "strbuf.h"
+#include "xflan.h"
+#include "xfbulletin.h"
+
+#define XB_ROOT "refs/xfile/v6/"
+#define XB_MAX (16 * 1024)
+#define XB_TTL 180
+#define XB_RENEW 60
+#define XB_WAIT_MS 45000
+#define XB_SKEW 30
+
+/* Fixed arrays of unsigned bytes, including the network-order timestamp.
+ * Everything before the tag is authenticated additional data. The KDF binds
+ * both device IDs, project, incarnation and direction. */
+struct envelope {
+	unsigned char type[4], issued[8], gen[16], challenge[16], nonce[12];
+	unsigned char tag[16], body[];
+};
+#define XB_HEAD offsetof(struct envelope, body)
+
+struct grant_state {
+	unsigned char peer[32], challenge[16];
+	struct xg_ref grant;
+	char request_oid[65];
+	uint64_t expires;
+};
+struct xb_owner {
+	struct xg_remote remote;
+	unsigned char secret[32], pub[32], token[32], project[16], gen[16];
+	unsigned char pins[XP_MAX_PEERS][32];
+	size_t npins, ngrants;
+	struct grant_state grants[XP_MAX_PEERS];
+	struct xg_ref offer;
+	struct strbuf catalog;
+	uint64_t renewed;
+};
+enum join_issue {
+	JOIN_SELF, JOIN_READ, JOIN_EXPIRED, JOIN_FUTURE, JOIN_INVALID, JOIN_CHANGED,
+	JOIN_BUSY, JOIN_WRITE, JOIN_WAIT, JOIN_POLL, JOIN_DENIED, JOIN_ISSUES
+};
+
+static const char *const issue_text[JOIN_ISSUES] = {
+	[JOIN_SELF] = "publication belongs to this device",
+	[JOIN_READ] = "could not read the XFile announcement or request from origin",
+	[JOIN_EXPIRED] = "publisher announcement expired; keep 'git xfile link' running on the publisher and check its clock",
+	[JOIN_FUTURE] = "publisher announcement is ahead of this clock; check UTC time on both devices",
+	[JOIN_INVALID] = "invalid announcement or authenticated catalog; refresh the publication",
+	[JOIN_CHANGED] = "publisher announcement changed or was withdrawn during discovery; retry clone",
+	[JOIN_BUSY] = "another access request from this device is pending; retry after it finishes",
+	[JOIN_WRITE] = "could not publish the access request to origin; check Git credentials, connectivity and refs/xfile/v6/requests write permission",
+	[JOIN_WAIT] = "request was published but no authenticated grant arrived; check that the publisher is running and that both checkouts use the same origin URL",
+	[JOIN_POLL] = "request was published but its grant could not be read from origin",
+	[JOIN_DENIED] = "publisher explicitly denied this device's request; check the current publication scope and device admission policy"
+};
+
+struct joining {
+	unsigned char pub[32], gen[16], challenge[16], shared[32];
+	struct xg_ref offer, request, grant;
+	unsigned char *advert;
+	size_t advert_len;
+	int done, listener;
+	enum join_issue issue;
+};
+
+static void ref_name(char *dst, size_t cap, const char *kind,
+		     const unsigned char a[32], const unsigned char *b)
+{
+	char owner[65], reader[65];
+	xp_hex(a, 32, owner);
+	if (b) {
+		xp_hex(b, 32, reader);
+		xsnprintf(dst, cap, XB_ROOT "%s/%s/%s", kind, owner, reader);
+	} else {
+		xsnprintf(dst, cap, XB_ROOT "%s/%s", kind, owner);
+	}
+}
+
+static int current_ref(const struct xg_remote *r, struct xg_ref *ref)
+{
+	struct xg_ref entry = { { 0 }, { 0 } };
+	size_t count = 0;
+	int rc = xg_list(r, ref->name, &entry, 1, &count);
+	if (rc)
+		return rc;
+	if (count && strcmp(ref->name, entry.name))
+		return 6;
+	xsnprintf(ref->oid, sizeof(ref->oid), "%s", count ? entry.oid : "");
+	return 0;
+}
+
+static int publish(const struct xg_remote *r, struct xg_ref *ref,
+		   const void *data, size_t len)
+{
+	char oid[65];
+	int rc = xg_put(r, ref->name, data, len, ref->oid, oid);
+	if (!rc)
+		xsnprintf(ref->oid, sizeof(ref->oid), "%s", oid);
+	return rc;
+}
+
+static int fresh(const struct envelope *e, const char *type, size_t n)
+{
+	uint64_t issued, now = (uint64_t)time(NULL);
+	if (n < XB_HEAD || n > XB_MAX || memcmp(e->type, type, 4))
+		return 0;
+	issued = get_be64(e->issued);
+	return issued >= (now > XB_TTL ? now - XB_TTL : 0) && issued <= now + XB_SKEW;
+}
+
+/* secret is a static-static shared secret for requests/grants and a random
+ * session secret for offers. New generation and challenge prevent cross-run
+ * reuse, independent random AEAD nonces protect multiple writes per session. */
+static int record_crypt(int encrypt, struct envelope *e, size_t n,
+			const unsigned char secret[32], const unsigned char project[16],
+			const unsigned char owner[32], const unsigned char *peer,
+			unsigned char *plain)
+{
+	unsigned char info[4+16+32+32+16+16], key[32];
+	int rc;
+	memcpy(info, e->type, 4);
+	memcpy(info+4, project, 16);
+	memcpy(info+20, owner, 32);
+	if (peer)
+		memcpy(info+52, peer, 32);
+	else
+		memset(info+52, 0, 32);
+	memcpy(info+84, e->gen, 16);
+	memcpy(info+100, e->challenge, 16);
+	if (xf_hkdf("git-xfile-bulletin-v6", 21, secret, 32, info, sizeof(info), key, 32))
+		return 7;
+	if (encrypt)
+		rc = xf_seal(key, e->nonce, e, offsetof(struct envelope, tag),
+			     plain, n-XB_HEAD, e->body, e->tag);
+	else
+		rc = xf_open(key, e->nonce, e, offsetof(struct envelope, tag),
+			     e->body, n-XB_HEAD, e->tag, plain);
+	xf_wipe(key, sizeof(key));
+	return rc ? 6 : 0;
+}
+
+static int write_record(const struct xg_remote *r, struct xg_ref *ref, const char *type,
+			const unsigned char project[16], const unsigned char gen[16],
+			const unsigned char *challenge, const unsigned char secret[32],
+			const unsigned char owner[32], const unsigned char *peer,
+			unsigned char *plain, size_t len)
+{
+	struct envelope *e;
+	int rc = 7;
+	if (len > XB_MAX-XB_HEAD)
+		return 6;
+	e = xcalloc(1, XB_HEAD + len);
+	memcpy(e->type, type, 4);
+	put_be64(e->issued, (uint64_t)time(NULL));
+	memcpy(e->gen, gen, 16);
+	if (challenge)
+		memcpy(e->challenge, challenge, 16);
+	if (!xf_random(e->nonce, sizeof(e->nonce))) {
+		rc = record_crypt(1, e, XB_HEAD+len, secret, project, owner, peer, plain);
+		if (!rc)
+			rc = publish(r, ref, e, XB_HEAD+len);
+	}
+	free(e);
+	return rc;
+}
+
+static void append_u16(struct strbuf *s, unsigned n)
+{
+	unsigned char bytes[2];
+	bytes[0] = (unsigned char)(n >> 8);
+	bytes[1] = (unsigned char)n;
+	strbuf_add(s, bytes, 2);
+}
+static int read_u16(const unsigned char **p, size_t *remaining, unsigned *n)
+{
+	if (*remaining < 2)
+		return -1;
+	*n = get_be16(*p);
+	*p += 2;
+	*remaining -= 2;
+	return 0;
+}
+static int append_string(struct strbuf *s, const char *v, size_t cap)
+{
+	size_t n = strnlen(v, cap);
+	if (n >= cap || n > UINT16_MAX || s->len + 2 + n > XB_MAX-XB_HEAD)
+		return -1;
+	append_u16(s, n);
+	strbuf_add(s, v, n);
+	return 0;
+}
+static int read_string(const unsigned char **p, size_t *remaining, char *out, size_t cap)
+{
+	unsigned n;
+	if (read_u16(p, remaining, &n) || n >= cap || n > *remaining || memchr(*p, 0, n))
+		return -1;
+	memcpy(out, *p, n);
+	out[n] = 0;
+	*p += n;
+	*remaining -= n;
+	return 0;
+}
+
+static int ip_literal(const char *s)
+{
+	unsigned char ip[16];
+	return !*s || inet_pton(AF_INET, s, ip) == 1 || inet_pton(AF_INET6, s, ip) == 1;
+}
+static int append_route(struct strbuf *s, const struct xg_route *r)
+{
+	append_u16(s, r->port);
+	return append_string(s, r->lan, sizeof(r->lan)) ||
+	       append_string(s, r->wan, sizeof(r->wan));
+}
+static int read_route(const unsigned char **p, size_t *n, struct xg_route *r)
+{
+	unsigned port;
+	if (read_u16(p, n, &port) || (port && port < 1024) ||
+	    read_string(p, n, r->lan, sizeof(r->lan)) || read_string(p, n, r->wan, sizeof(r->wan)) ||
+	    !ip_literal(r->lan) || !ip_literal(r->wan))
+		return -1;
+	r->port = (uint16_t)port;
+	return 0;
+}
+
+static int make_catalog(struct strbuf *s, const char *name, const struct xg_route *route,
+			const struct xv_item *items, size_t count, size_t pins)
+{
+	int single_file = count == 1 && items[0].kind == 'f';
+	size_t i;
+	if (!xi_alias_ok(name) || count > XV_PAIR_MAX || append_string(s, name, XP_ALIAS) ||
+	    append_route(s, route))
+		return 2;
+	/* dev.6 readers bound the directory count before parsing. Leave their
+	 * directory encoding intact; UINT16_MAX is reserved for one pinned file. */
+	if (single_file && pins != 1)
+		return 2;
+	append_u16(s, single_file ? UINT16_MAX : count);
+	for (i = 0; i < count; i++)
+		if ((!single_file && items[i].kind != 'd') || !xv_stored_path_ok(items[i].path) ||
+		    append_string(s, items[i].path, XV_PATH))
+			return 2;
+	return 0;
+}
+
+void xb_clear_node(struct xh_node *node)
+{
+	for (size_t i = 0; i < node->nr_paths; i++)
+		free(node->paths[i]);
+	free(node->paths);
+	if (node->reverse_fd >= 0)
+		close(node->reverse_fd);
+	xf_wipe(node, sizeof(*node));
+	node->reverse_fd = -1;
+}
+
+static int parse_catalog(const unsigned char *p, size_t n, struct xh_node *out)
+{
+	char path[XV_PATH];
+	struct xg_route route;
+	struct xh_node node = { .reverse_fd = -1 };
+	unsigned count, i;
+	if (read_string(&p, &n, node.name, XP_ALIAS) || !xi_alias_ok(node.name) ||
+	    read_route(&p, &n, &route) || read_u16(&p, &n, &count))
+		return 6;
+	if (count == UINT16_MAX) {
+		node.single_file = 1;
+		count = 1;
+	}
+	if (count > XV_PAIR_MAX)
+		return 6;
+	CALLOC_ARRAY(node.paths, count);
+	for (i = 0; i < count; i++) {
+		if (read_string(&p, &n, path, sizeof(path)) || !xv_stored_path_ok(path))
+			goto invalid;
+		node.paths[node.nr_paths++] = xstrdup(path);
+	}
+	if (n)
+		goto invalid;
+	node.port = route.port;
+	xsnprintf(node.local, sizeof(node.local), "%s", route.lan);
+	xsnprintf(node.address, sizeof(node.address), "%s", route.wan);
+	*out = node;
+	return 0;
+invalid:
+	xb_clear_node(&node);
+	return 6;
+}
+
+static int announce(struct xb_owner *s)
+{
+	uint64_t issued = (uint64_t)time(NULL);
+	int rc = write_record(&s->remote, &s->offer, "X6Of", s->project,
+			      s->gen, NULL, s->token, s->pub, NULL,
+			      (unsigned char *)s->catalog.buf, s->catalog.len);
+	if (!rc)
+		s->renewed = issued;
+	return rc;
+}
+
+int xb_start(struct xb_owner **out, const struct xg_remote *remote, struct xh_config *cfg,
+	     const char *name, const struct xv_item *offers, size_t count,
+	     const struct xg_route *route, const unsigned char (*allow)[32], size_t nallow)
+{
+	struct xb_owner *s;
+	int rc;
+	*out = NULL;
+	if (nallow > XP_MAX_PEERS)
+		return 2;
+	CALLOC_ARRAY(s, 1);
+	s->remote = *remote;
+	strbuf_init(&s->catalog, 0);
+	memcpy(s->project, cfg->workspace, 16);
+	if (nallow)
+		memcpy(s->pins, allow, nallow * 32);
+	s->npins = nallow;
+	rc = make_catalog(&s->catalog, name, route, offers, count, nallow);
+	if (rc)
+		goto fail;
+	rc = 4;
+	if (xp_load_secret(s->secret) || xf_random(s->gen, 16) || xf_random(s->token, 32))
+		goto fail;
+	xf_public(s->pub, s->secret);
+	ref_name(s->offer.name, sizeof(s->offer.name), "offers", s->pub, NULL);
+	rc = current_ref(remote, &s->offer);
+	if (!rc)
+		rc = announce(s);
+	if (!rc) {
+		memcpy(cfg->token, s->token, 32);
+		*out = s;
+		return 0;
+	}
+fail:
+	xb_forget(s);
+	return rc;
+}
+
+static int pinned(const struct xb_owner *s, const unsigned char peer[32])
+{
+	size_t i;
+	for (i = 0; i < s->npins; i++)
+		if (!memcmp(s->pins[i], peer, 32))
+			return 1;
+	return !s->npins;
+}
+
+uint64_t xb_renewed(const struct xb_owner *s)
+{
+	return s->renewed;
+}
+
+int xb_lease_expired(uint64_t issued)
+{
+	uint64_t now = (uint64_t)time(NULL);
+	return now < issued || now - issued >= XB_TTL;
+}
+
+/* Only renew the offer we last published. A deleted or replaced offer is
+ * an explicit loss of ownership. After expiry require a new handshake for
+ * every device, including those which knew the previous catalog key. */
+int xb_reconnect(struct xb_owner *s, struct xh_config *cfg, const char *name,
+		 const struct xv_item *items, size_t nr, const struct xg_route *route)
+{
+	unsigned char token[32], gen[16];
+	uint64_t issued = (uint64_t)time(NULL);
+	struct strbuf catalog = STRBUF_INIT;
+	int rc = make_catalog(&catalog, name, route, items, nr, s->npins);
+	if (!rc && (xf_random(token, sizeof(token)) || xf_random(gen, sizeof(gen))))
+		rc = 7;
+	if (!rc) {
+		rc = write_record(&s->remote, &s->offer, "X6Of", s->project,
+				  gen, NULL, token, s->pub, NULL,
+				  (unsigned char *)catalog.buf, catalog.len);
+		if (!rc) {
+			strbuf_swap(&s->catalog, &catalog);
+			memcpy(s->token, token, sizeof(token));
+			memcpy(cfg->token, token, sizeof(token));
+			memcpy(s->gen, gen, sizeof(gen));
+			s->renewed = issued;
+		}
+	}
+	xf_wipe(token, sizeof(token));
+	xf_wipe(catalog.buf, catalog.len);
+	strbuf_release(&catalog);
+	return rc;
+}
+
+static int service_request(struct xb_owner *s, const struct xg_ref *ref, size_t prefix,
+			   xb_scope_fn check, xb_reverse_fn reverse, void *data)
+{
+	unsigned char wire[XB_HEAD+160], plain[160], shared[32], peer[32], grant[65];
+	struct envelope *e = (struct envelope *)wire;
+	struct grant_state *slot = NULL;
+	struct xg_ref dest = { { 0 }, { 0 } };
+	struct xg_route route;
+	const unsigned char *p = plain;
+	size_t i, n;
+	int rc, approved;
+	if (xp_decode_hex(ref->name + prefix, peer, sizeof(peer)) || !memcmp(peer, s->pub, 32))
+		return 0;
+	for (i = 0; i < s->ngrants; i++)
+		if (!memcmp(s->grants[i].peer, peer, 32)) {
+			slot = &s->grants[i];
+			if (!strcmp(slot->request_oid, ref->oid))
+				return 0;
+			break;
+		}
+	if (!slot && s->ngrants == XP_MAX_PEERS)
+		return 0;
+	rc = xg_read(&s->remote, ref, wire, sizeof(wire), &n);
+	if (rc)
+		return rc == 3 || rc == 6 ? 0 : rc;
+	/* Reclaim expired requests left by a crashed client, even when the
+	 * publisher restarted with a new incarnation before it read them. */
+	if (n >= XB_HEAD && !memcmp(e->type, "X6Rq", 4) &&
+	    get_be64(e->issued) < (uint64_t)time(NULL) - XB_TTL) {
+		rc = xg_drop(&s->remote, ref);
+		return rc == 3 ? 0 : rc;
+	}
+	if (!fresh(e, "X6Rq", n) || memcmp(e->gen, s->gen, 16))
+		return 0;
+	if (xf_x25519(shared, s->secret, peer))
+		return 0;
+	rc = record_crypt(0, e, n, shared, s->project, s->pub, peer, plain);
+	n -= XB_HEAD;
+	if (rc || read_route(&p, &n, &route) || n) {
+		rc = 0;
+		goto out;
+	}
+	ref_name(dest.name, sizeof(dest.name), "grants", s->pub, peer);
+	rc = current_ref(&s->remote, &dest);
+	if (rc)
+		goto out;
+	approved = pinned(s, peer);
+	if (approved) {
+		/* The key opens every name in this frozen catalog. Decide only
+		 * after authenticating the request, immediately before sealing its
+		 * reply. The vault is never held across remote Git operations. */
+		rc = check(data);
+		if (rc && rc != 3)
+			goto out;
+		approved = !rc;
+	}
+	grant[0] = (unsigned char)approved;
+	if (approved) {
+		memcpy(grant+1, s->token, 32);
+		/* Another admitted reader also knows the catalog key. This
+		 * per-device authenticated commitment pins the owner's inventory. */
+		xf_sha256(s->catalog.buf, s->catalog.len, grant+33);
+	}
+	rc = write_record(&s->remote, &dest, "X6Gr", s->project,
+			  s->gen, e->challenge, shared, s->pub, peer,
+			  grant, approved ? sizeof(grant) : 1);
+	if (!rc) {
+		if (!slot)
+			slot = &s->grants[s->ngrants++];
+		memcpy(slot->peer, peer, 32);
+		memcpy(slot->challenge, e->challenge, 16);
+		slot->grant = dest;
+		slot->expires = get_be64(e->issued) + XB_TTL;
+		xsnprintf(slot->request_oid, sizeof(slot->request_oid), "%s", ref->oid);
+		if (approved && reverse)
+			reverse(&route, peer, e->challenge, data);
+	}
+out:
+	xf_wipe(shared, sizeof(shared));
+	xf_wipe(grant, sizeof(grant));
+	/* A competing change to an individual grant does not supersede this
+	 * publisher's offer. Retry this request on the next poll. */
+	return rc == 3 ? 0 : rc;
+}
+
+/* A receiver removes its request after it has opened the grant. Also reap
+ * abandoned authenticated requests after their lifetime. All deletes carry
+ * the pinned OID, so a concurrent replacement survives collection. */
+static int reap_grants(struct xb_owner *s, struct xg_ref *requests, size_t nr,
+		       uint64_t now)
+{
+	size_t i = 0;
+	while (i < s->ngrants) {
+		struct grant_state *g = &s->grants[i];
+		size_t j;
+		int rc;
+		for (j = 0; j < nr; j++)
+			if (!strcmp(requests[j].oid, g->request_oid))
+				break;
+		if (j < nr && now <= g->expires) {
+			i++;
+			continue;
+		}
+		if (j < nr) {
+			rc = xg_drop(&s->remote, requests+j);
+			if (rc && rc != 3)
+				return rc;
+			requests[j].oid[0] = 0;
+		}
+		rc = xg_drop(&s->remote, &g->grant);
+		if (rc && rc != 3)
+			return rc;
+		s->grants[i] = s->grants[--s->ngrants];
+	}
+	return 0;
+}
+
+int xb_tick(struct xb_owner *s, xb_scope_fn check, xb_reverse_fn reverse, void *data)
+{
+	struct xg_ref refs[XP_MAX_PEERS];
+	char prefix[180], hex[65];
+	size_t i, count;
+	uint64_t now = (uint64_t)time(NULL);
+	int rc;
+	if (now >= s->renewed+XB_RENEW || now < s->renewed) {
+		rc = check(data);
+		if (rc == 3)
+			error("XFile link stopped: a published snapshot changed, expired or was withdrawn; start link again with the current scope");
+		if (!rc)
+			rc = announce(s);
+		if (rc)
+			return rc;
+	}
+	xp_hex(s->pub, 32, hex);
+	xsnprintf(prefix, sizeof(prefix), XB_ROOT "requests/%s/", hex);
+	rc = xg_list(&s->remote, prefix, refs, ARRAY_SIZE(refs), &count);
+	if (!rc)
+		rc = reap_grants(s, refs, count, now);
+	if (rc)
+		return rc;
+	for (i = 0; i < count; i++) {
+		if (!refs[i].oid[0] || !starts_with(refs[i].name, prefix))
+			continue;
+		rc = service_request(s, refs+i, strlen(prefix), check, reverse, data);
+		if (rc)
+			return rc;
+	}
+	return 0;
+}
+
+void xb_forget(struct xb_owner *s)
+{
+	if (!s)
+		return;
+	xf_wipe(s->catalog.buf, s->catalog.len);
+	strbuf_release(&s->catalog);
+	xf_wipe(s, sizeof(*s));
+	free(s);
+}
+
+void xb_stop(struct xb_owner *s)
+{
+	size_t i;
+	if (!s)
+		return;
+	xg_drop(&s->remote, &s->offer);
+	for (i = 0; i < s->ngrants; i++)
+		xg_drop(&s->remote, &s->grants[i].grant);
+	xb_forget(s);
+}
+
+/* The request ref is shared by checkouts using the same device identity.
+ * A second live clone must not displace a request still awaiting its grant. */
+static int previous_request(const struct xg_remote *r, const struct joining *j)
+{
+	unsigned char record[XB_HEAD + 160];
+	struct envelope *old = (struct envelope *)record;
+	size_t n;
+	int rc;
+	if (!j->request.oid[0])
+		return 0;
+	rc = xg_read(r, &j->request, record, sizeof(record), &n);
+	if (rc)
+		return rc;
+	return fresh(old, "X6Rq", n) && !memcmp(old->gen, j->gen, 16) ? 3 : 0;
+}
+
+/* An ordinary renewal can move the ref between ls-remote and fetch. Keep
+ * the OID check, then re-read only this ref instead of losing a live peer. */
+static int read_offer(const struct xg_remote *r, struct xg_ref *ref,
+		      unsigned char *buf, size_t *len)
+{
+	for (int attempt = 0; attempt < 3; attempt++) {
+		int rc = xg_read(r, ref, buf, XB_MAX, len);
+		if (rc != 3 || attempt == 2)
+			return rc;
+		rc = current_ref(r, ref);
+		if (rc || !ref->oid[0])
+			return rc ? rc : 3;
+	}
+	return 3;
+}
+
+static int request_offer(const struct xg_remote *r, const struct xh_config *cfg,
+			 const char *stun, struct xg_route *observed, const struct xg_ref *offer,
+			 const unsigned char secret[32], const unsigned char self[32],
+			 struct joining *j)
+{
+	struct envelope *e;
+	struct strbuf message = STRBUF_INIT;
+	struct xg_route route = { { 0 }, { 0 }, 0 };
+	const char *id;
+	int rc;
+	j->listener = -1;
+	j->issue = JOIN_INVALID;
+	if (!skip_prefix(offer->name, XB_ROOT "offers/", &id) ||
+	    xp_decode_hex(id, j->pub, 32))
+		return 5;
+	if (!memcmp(j->pub, self, 32)) {
+		j->issue = JOIN_SELF;
+		return 5;
+	}
+	j->advert = xmalloc(XB_MAX);
+	j->offer = *offer;
+	rc = read_offer(r, &j->offer, j->advert, &j->advert_len);
+	if (rc) {
+		j->issue = rc == 3 ? JOIN_CHANGED : rc == 6 ? JOIN_INVALID : JOIN_READ;
+		return rc;
+	}
+	e = (struct envelope *)j->advert;
+	if (j->advert_len < XB_HEAD || memcmp(e->type, "X6Of", 4))
+		return 5;
+	if (!fresh(e, "X6Of", j->advert_len)) {
+		j->issue = get_be64(e->issued) > (uint64_t)time(NULL) ? JOIN_FUTURE : JOIN_EXPIRED;
+		return 5;
+	}
+	if (xf_x25519(j->shared, secret, j->pub))
+		return 5;
+	memcpy(j->gen, e->gen, 16);
+	if (xf_random(j->challenge, 16))
+		return 7;
+	if (observed->port)
+		j->listener = xn_listen_like(&route, observed);
+	else {
+		j->listener = xn_open(&route, stun);
+		if (j->listener >= 0)
+			*observed = route;
+	}
+	if (append_route(&message, &route)) {
+		rc = 6;
+		goto out;
+	}
+	ref_name(j->request.name, sizeof(j->request.name), "requests", j->pub, self);
+	ref_name(j->grant.name, sizeof(j->grant.name), "grants", j->pub, self);
+	rc = current_ref(r, &j->request);
+	j->issue = JOIN_READ;
+	if (!rc) {
+		rc = previous_request(r, j);
+		if (rc == 3)
+			j->issue = JOIN_BUSY;
+	}
+	if (!rc) {
+		rc = write_record(r, &j->request, "X6Rq", cfg->workspace, j->gen,
+				  j->challenge, j->shared, j->pub, self,
+				  (unsigned char *)message.buf, message.len);
+		j->issue = !rc ? JOIN_WAIT : rc == 3 ? JOIN_BUSY : JOIN_WRITE;
+	}
+	if (rc)
+		j->request.oid[0] = 0; /* Never withdraw an earlier request on failure. */
+out:
+	strbuf_release(&message);
+	return rc;
+}
+
+/* Ignore stale/replaced grants, including the previous grant to this same
+ * device. A matching negative answer is final for this request. */
+static int check_grant(const struct xg_remote *remote, const struct xh_config *cfg,
+		       const unsigned char self[32], struct joining *j, struct xh_node *node)
+{
+	unsigned char record[XB_HEAD+65], payload[65], digest[32], *catalog = NULL;
+	struct envelope *e = (struct envelope *)record, *advert = (struct envelope *)j->advert;
+	struct xg_ref ref = j->grant, latest = j->offer;
+	size_t n;
+	int rc = current_ref(remote, &ref);
+	j->issue = rc ? JOIN_POLL : JOIN_WAIT;
+	if (rc || !*ref.oid || !strcmp(j->grant.oid, ref.oid))
+		return rc;
+	rc = xg_read(remote, &ref, record, sizeof(record), &n);
+	if (rc) {
+		if (rc != 3 && rc != 6)
+			j->issue = JOIN_POLL;
+		return rc == 3 || rc == 6 ? 0 : rc;
+	}
+	if (!fresh(e, "X6Gr", n) || memcmp(e->gen, j->gen, 16) ||
+	    memcmp(e->challenge, j->challenge, 16) ||
+	    record_crypt(0, e, n, j->shared, cfg->workspace, j->pub, self, payload)) {
+		j->grant = ref;
+		return 0;
+	}
+	if (n != XB_HEAD+65 || payload[0] != 1) {
+		j->issue = n == XB_HEAD+1 && !payload[0] ? JOIN_DENIED : JOIN_INVALID;
+		j->done = 1;
+		goto out;
+	}
+	/* Re-read the offer when the server has renewed it, and reject removal
+	 * or an incarnation change between listing and grant consumption. */
+	rc = current_ref(remote, &latest);
+	j->issue = rc ? JOIN_POLL : JOIN_CHANGED;
+	if (rc)
+		goto out;
+	if (!latest.oid[0]) {
+		j->done = 1;
+		goto out;
+	}
+	if (strcmp(latest.oid, j->offer.oid)) {
+		rc = read_offer(remote, &latest, j->advert, &j->advert_len);
+		if (rc) {
+			if (rc == 5)
+				j->issue = JOIN_POLL;
+			else if (rc == 6) {
+				j->issue = JOIN_INVALID;
+				j->done = 1;
+				rc = 0;
+			}
+			goto out;
+		}
+		j->offer = latest;
+	}
+	j->done = 1;
+	if (!fresh(advert, "X6Of", j->advert_len) || memcmp(advert->gen, j->gen, 16))
+		goto out;
+	catalog = xmalloc(j->advert_len);
+	rc = record_crypt(0, advert, j->advert_len, payload+1,
+			  cfg->workspace, j->pub, NULL, catalog);
+	if (!rc)
+		xf_sha256(catalog, j->advert_len-XB_HEAD, digest);
+	if (rc || memcmp(digest, payload+33, 32) ||
+	    parse_catalog(catalog, j->advert_len-XB_HEAD, node)) {
+		j->issue = JOIN_INVALID;
+		rc = 0;
+		goto out;
+	}
+	memcpy(node->pub, j->pub, 32);
+	memcpy(node->token, payload+1, 32);
+	memcpy(node->challenge, j->challenge, 16);
+	node->reverse_fd = j->listener;
+	j->listener = -1;
+	j->done = 2;
+out:
+	xf_wipe(payload, sizeof(payload));
+	if (catalog) {
+		xf_wipe(catalog, j->advert_len);
+		free(catalog);
+	}
+	return rc;
+}
+
+static void end_request(const struct xg_remote *remote, struct joining *j)
+{
+	if (j->request.oid[0])
+		xg_drop(remote, &j->request);
+	if (j->listener >= 0)
+		close(j->listener);
+	free(j->advert);
+	xf_wipe(j, sizeof(*j));
+}
+
+int xb_lookup(const struct xg_remote *remote, const struct xh_config *cfg,
+	      const char *stun, struct xh_node *out, size_t cap, size_t *count)
+{
+	struct xg_ref refs[XP_MAX_PEERS];
+	struct joining *joins;
+	struct xg_route observed = { { 0 }, { 0 }, 0 };
+	unsigned char secret[32], self[32];
+	size_t nrefs = 0, nr = 0, i, pending;
+	size_t issues[JOIN_ISSUES] = { 0 };
+	int64_t deadline;
+	int rc;
+	*count = 0;
+	if (!cap || cap > XP_MAX_PEERS)
+		return 2;
+	rc = xg_list(remote, XB_ROOT "offers/", refs, ARRAY_SIZE(refs), &nrefs);
+	if (rc || !nrefs) {
+		if (!rc || rc == 5)
+			error("%s", rc ? "could not list XFile announcements on origin" :
+				"no publisher announcement on origin; run git xfile link on the publisher");
+		return rc ? rc : 5;
+	}
+	if (xp_load_secret(secret))
+		return 4;
+	xf_public(self, secret);
+	CALLOC_ARRAY(joins, nrefs);
+	for (i = 0; i < nrefs && nr < cap; i++) {
+		rc = request_offer(remote, cfg, stun, &observed, refs+i, secret, self, joins+nr);
+		if (rc) {
+			issues[joins[nr].issue]++;
+			end_request(remote, joins+nr);
+			if (rc == 3 || rc == 5 || rc == 6)
+				continue;
+			goto out;
+		}
+		nr++;
+	}
+	deadline = xp_monotonic_ms() + XB_WAIT_MS;
+	do {
+		pending = 0;
+		for (i = 0; i < nr; i++) {
+			if (joins[i].done)
+				continue;
+			rc = check_grant(remote, cfg, self, joins+i, out+*count);
+			if (rc == 3 || rc == 5) {
+				pending++;
+				continue;
+			}
+			if (rc)
+				goto out;
+			if (joins[i].done == 2)
+				(*count)++;
+			else if (!joins[i].done)
+				pending++;
+		}
+		if (pending)
+			sleep_millisec(350);
+	} while (pending && xp_monotonic_ms() < deadline);
+	rc = *count ? 0 : 5;
+	if (rc == 5) {
+		for (i = 0; i < nr; i++)
+			issues[joins[i].issue]++;
+		for (i = 0; i < ARRAY_SIZE(issues); i++)
+			if (issues[i])
+				error("XFile: %s (%"PRIuMAX")", issue_text[i], (uintmax_t)issues[i]);
+	}
+out:
+	xf_wipe(secret, sizeof(secret));
+	for (i = 0; i < nr; i++)
+		end_request(remote, joins+i);
+	if (rc) {
+		for (i = 0; i < *count; i++)
+			xb_clear_node(out+i);
+		*count = 0;
+	}
+	free(joins);
+	return rc;
+}
diff --git a/xfile/xfbulletin.h b/xfile/xfbulletin.h
new file mode 100644
index 0000000000..3e4efb631f
--- /dev/null
+++ b/xfile/xfbulletin.h
@@ -0,0 +1,37 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_BULLETIN_H
+#define XF_BULLETIN_H
+
+#include "xfhub.h"
+#include "xfrgit.h"
+#include "xfrnet.h"
+
+struct xb_owner;
+typedef int (*xb_scope_fn)(void *);
+typedef void (*xb_reverse_fn)(const struct xg_route *, const unsigned char peer[32],
+			      const unsigned char challenge[16], void *);
+
+/* The caller holds the device/project publication lock for this lifetime.
+ * A fresh session token is installed in cfg only after the first CAS succeeds.
+ * With no pins, a device must prove secret possession and push its request to
+ * the project's protected writer namespace. With pins, both conditions apply. */
+int xb_start(struct xb_owner **out, const struct xg_remote *remote,
+	     struct xh_config *cfg, const char *name, const struct xv_item *offers,
+	     size_t count, const struct xg_route *route,
+	     const unsigned char (*allow)[32], size_t nallow);
+int xb_tick(struct xb_owner *, xb_scope_fn, xb_reverse_fn, void *);
+uint64_t xb_renewed(const struct xb_owner *);
+int xb_lease_expired(uint64_t issued);
+int xb_reconnect(struct xb_owner *, struct xh_config *, const char *name,
+		 const struct xv_item *, size_t, const struct xg_route *);
+void xb_clear_node(struct xh_node *);
+void xb_stop(struct xb_owner *);
+/* Release the launcher's copy after a successful background fork. */
+void xb_forget(struct xb_owner *);
+
+/* Reads short-lived offers, requests access as this device, and decrypts only
+ * replies addressed to its fresh challenge. Returns 5 for no usable grant. */
+int xb_lookup(const struct xg_remote *, const struct xh_config *,
+	      const char *stun, struct xh_node *out,
+	      size_t cap, size_t *count);
+#endif
diff --git a/xfile/xfcrypto.c b/xfile/xfcrypto.c
new file mode 100644
index 0000000000..e6ca69cae9
--- /dev/null
+++ b/xfile/xfcrypto.c
@@ -0,0 +1,627 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Implementations of the algorithms specified by FIPS 180-4 and RFCs
+ * 2104, 5869, 7748 and 8439. Byte encodings are independent of host endian.
+ * No tables are indexed by secret values. */
+#include "xfcrypto.h"
+
+#include <limits.h>
+#include <string.h>
+#if defined(_WIN32)
+# include <windows.h>
+# include <bcrypt.h>
+#elif defined(__linux__)
+# include <errno.h>
+# include <sys/random.h>
+#else
+# include <errno.h>
+# include <fcntl.h>
+# include <unistd.h>
+#endif
+
+void xf_wipe(void *data, size_t len)
+{
+	volatile unsigned char *p = data;
+	while (len--)
+		*p++ = 0;
+}
+
+int xf_random(void *out, size_t len)
+{
+	unsigned char *p = out;
+	size_t left = len;
+#if defined(_WIN32)
+	while (left) {
+		ULONG n = left > 65536 ? 65536 : (ULONG)left;
+		if (BCryptGenRandom(NULL, p, n, BCRYPT_USE_SYSTEM_PREFERRED_RNG))
+			goto fail;
+		left -= n;
+		p += n;
+	}
+#elif defined(__linux__)
+	while (left) {
+		size_t chunk = left > 256 ? 256 : left;
+		ssize_t n = getrandom(p, chunk, 0);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0)
+			goto fail;
+		p += n;
+		left -= (size_t)n;
+	}
+#else
+	int fd = open("/dev/urandom", O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		goto fail;
+	while (left) {
+		ssize_t n = read(fd, p, left > 256 ? 256 : left);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0) {
+			close(fd);
+			goto fail;
+		}
+		p += n;
+		left -= (size_t)n;
+	}
+	close(fd);
+#endif
+	return 0;
+fail:
+	xf_wipe(out, len);
+	return -1;
+}
+
+static uint32_t read_be32(const unsigned char *p)
+{
+	return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) |
+	       ((uint32_t)p[2] << 8) | p[3];
+}
+
+static uint32_t read_le32(const unsigned char *p)
+{
+	return ((uint32_t)p[3] << 24) | ((uint32_t)p[2] << 16) |
+	       ((uint32_t)p[1] << 8) | p[0];
+}
+
+static void write_le32(unsigned char *p, uint32_t x)
+{
+	unsigned i;
+	for (i = 0; i < 4; i++)
+		p[i] = (unsigned char)(x >> (8 * i));
+}
+
+static void write_le64(unsigned char *p, uint64_t x)
+{
+	write_le32(p, (uint32_t)x);
+	write_le32(p + 4, (uint32_t)(x >> 32));
+}
+
+static uint32_t rotr32(uint32_t x, unsigned n)
+{
+	return (x >> n) | (x << (32 - n));
+}
+
+static const uint32_t sha_initial[8] = {
+	0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
+	0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19
+};
+
+static const uint32_t sha_round[64] = {
+	0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
+	0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
+	0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
+	0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
+	0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
+	0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
+	0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
+	0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
+};
+
+static void sha_block(struct xf_sha256_ctx *ctx, const unsigned char *block)
+{
+	uint32_t w[64], a = ctx->state[0], b = ctx->state[1], c = ctx->state[2],
+			d = ctx->state[3], e = ctx->state[4], f = ctx->state[5],
+			g = ctx->state[6], h = ctx->state[7];
+	unsigned i;
+
+	for (i = 0; i < 16; i++)
+		w[i] = read_be32(block + 4 * i);
+	for (; i < 64; i++) {
+		uint32_t x = w[i - 15], y = w[i - 2];
+		w[i] = w[i - 16] + (rotr32(x, 7) ^ rotr32(x, 18) ^ (x >> 3)) + w[i - 7] + (rotr32(y, 17) ^ rotr32(y, 19) ^ (y >> 10));
+	}
+	for (i = 0; i < 64; i++) {
+		uint32_t s1 = rotr32(e, 6) ^ rotr32(e, 11) ^ rotr32(e, 25);
+		uint32_t s0 = rotr32(a, 2) ^ rotr32(a, 13) ^ rotr32(a, 22);
+		uint32_t t1 = h + s1 + ((e & f) ^ (~e & g)) + sha_round[i] + w[i];
+		uint32_t t2 = s0 + ((a & b) ^ (a & c) ^ (b & c));
+		h = g;
+		g = f;
+		f = e;
+		e = d + t1;
+		d = c;
+		c = b;
+		b = a;
+		a = t1 + t2;
+	}
+	ctx->state[0] += a;
+	ctx->state[1] += b;
+	ctx->state[2] += c;
+	ctx->state[3] += d;
+	ctx->state[4] += e;
+	ctx->state[5] += f;
+	ctx->state[6] += g;
+	ctx->state[7] += h;
+	xf_wipe(w, sizeof(w));
+}
+
+void xf_sha256_init(struct xf_sha256_ctx *ctx)
+{
+	memset(ctx, 0, sizeof(*ctx));
+	memcpy(ctx->state, sha_initial, sizeof(sha_initial));
+}
+
+void xf_sha256_update(struct xf_sha256_ctx *ctx, const void *data, size_t len)
+{
+	const unsigned char *p = data;
+	size_t used = (size_t)(ctx->bytes % 64);
+	ctx->bytes += len;
+	while (len) {
+		if (!used && len >= 64) {
+			sha_block(ctx, p);
+			p += 64;
+			len -= 64;
+		} else {
+			size_t n = len < 64 - used ? len : 64 - used;
+			memcpy(ctx->buf + used, p, n);
+			p += n;
+			len -= n;
+			used += n;
+			if (used == 64) {
+				sha_block(ctx, ctx->buf);
+				used = 0;
+			}
+		}
+	}
+}
+
+void xf_sha256_final(struct xf_sha256_ctx *ctx, unsigned char out[32])
+{
+	unsigned char pad[128] = { 0x80 };
+	size_t used = (size_t)(ctx->bytes % 64);
+	size_t n = used < 56 ? 64 - used : 128 - used;
+	uint64_t bits = ctx->bytes << 3;
+	unsigned i;
+	for (i = 0; i < 8; i++)
+		pad[n - 1 - i] = (unsigned char)(bits >> (8 * i));
+	xf_sha256_update(ctx, pad, n);
+	for (i = 0; i < 32; i++)
+		out[i] = (unsigned char)(ctx->state[i / 4] >> (24 - 8 * (i % 4)));
+	xf_wipe(ctx, sizeof(*ctx));
+}
+
+void xf_sha256(const void *data, size_t len, unsigned char out[32])
+{
+	struct xf_sha256_ctx ctx;
+	xf_sha256_init(&ctx);
+	xf_sha256_update(&ctx, data, len);
+	xf_sha256_final(&ctx, out);
+}
+
+struct hmac_ctx {
+	struct xf_sha256_ctx inner, outer;
+};
+
+static void hmac_init(struct hmac_ctx *h, const unsigned char *key, size_t len)
+{
+	unsigned char pad[64] = { 0 };
+	size_t i;
+	if (len > 64)
+		xf_sha256(key, len, pad);
+	else if (len)
+		memcpy(pad, key, len);
+	for (i = 0; i < 64; i++)
+		pad[i] ^= 0x36;
+	xf_sha256_init(&h->inner);
+	xf_sha256_update(&h->inner, pad, 64);
+	for (i = 0; i < 64; i++)
+		pad[i] ^= 0x36 ^ 0x5c;
+	xf_sha256_init(&h->outer);
+	xf_sha256_update(&h->outer, pad, 64);
+	xf_wipe(pad, sizeof(pad));
+}
+
+static void hmac_final(struct hmac_ctx *h, unsigned char out[32])
+{
+	unsigned char digest[32];
+	xf_sha256_final(&h->inner, digest);
+	xf_sha256_update(&h->outer, digest, 32);
+	xf_sha256_final(&h->outer, out);
+	xf_wipe(digest, sizeof(digest));
+}
+
+void xf_hmac(const unsigned char *key, size_t keylen, const void *in,
+	     size_t len, unsigned char out[32])
+{
+	struct hmac_ctx h;
+	hmac_init(&h, key, keylen);
+	xf_sha256_update(&h.inner, in, len);
+	hmac_final(&h, out);
+}
+
+int xf_hkdf(const void *salt, size_t saltlen, const void *ikm, size_t ikmlen,
+	    const void *info, size_t infolen, void *out, size_t outlen)
+{
+	unsigned char prk[32], block[32] = { 0 }, index = 1, *p = out;
+	size_t previous = 0;
+	if (outlen > 255 * sizeof(block))
+		return -1;
+	xf_hmac(salt, saltlen, ikm, ikmlen, prk);
+	while (outlen) {
+		struct hmac_ctx h;
+		size_t n = outlen < 32 ? outlen : 32;
+		hmac_init(&h, prk, 32);
+		xf_sha256_update(&h.inner, block, previous);
+		xf_sha256_update(&h.inner, info, infolen);
+		xf_sha256_update(&h.inner, &index, 1);
+		hmac_final(&h, block);
+		memcpy(p, block, n);
+		p += n;
+		outlen -= n;
+		previous = 32;
+		index++;
+	}
+	xf_wipe(prk, sizeof(prk));
+	xf_wipe(block, sizeof(block));
+	return 0;
+}
+
+/* GF(2^255-19), represented in unsigned 16-bit limbs with a 15-bit
+ * most significant limb. The 32-bit limbs leave space for additions. */
+typedef uint32_t field[16];
+
+static void field_reduce(field out, uint64_t v[16])
+{
+	unsigned pass, i;
+	/* A product limb is < 2^42 after folding 2^256 = 38. The first
+	 * pass reduces that bound; the next passes propagate a carry through
+	 * a run of 0xffff limbs and settle the final wraparound. */
+	for (pass = 0; pass < 4; pass++) {
+		for (i = 0; i < 15; i++) {
+			v[i + 1] += v[i] >> 16;
+			v[i] &= 65535;
+		}
+		v[0] += 19 * (v[15] >> 15);
+		v[15] &= 32767;
+	}
+	for (i = 0; i < 16; i++)
+		out[i] = (uint32_t)v[i];
+}
+
+static void field_add(field out, const field a, const field b)
+{
+	uint64_t v[16];
+	unsigned i;
+	for (i = 0; i < 16; i++)
+		v[i] = a[i] + b[i];
+	field_reduce(out, v);
+}
+
+static void field_sub(field out, const field a, const field b)
+{
+	uint64_t v[16];
+	unsigned i;
+	/* Add twice the modulus limbwise before subtracting. */
+	for (i = 0; i < 16; i++) {
+		unsigned limb = i == 0 ? 65517 : i == 15 ? 32767 :
+							   65535;
+		v[i] = a[i] + 2 * limb - b[i];
+	}
+	field_reduce(out, v);
+}
+
+static void field_mul(field out, const field a, const field b)
+{
+	uint64_t wide[31] = { 0 };
+	unsigned i, j;
+	for (i = 0; i < 16; i++)
+		for (j = 0; j < 16; j++)
+			wide[i + j] += (uint64_t)a[i] * b[j];
+	for (i = 16; i < 31; i++)
+		wide[i - 16] += wide[i] * 38;
+	field_reduce(out, wide);
+	xf_wipe(wide, sizeof(wide));
+}
+
+static void field_swap(field a, field b, uint32_t bit)
+{
+	unsigned i;
+	uint32_t mask = 0U - bit;
+	for (i = 0; i < 16; i++) {
+		uint32_t flip = mask & (a[i] ^ b[i]);
+		a[i] ^= flip;
+		b[i] ^= flip;
+	}
+}
+
+static void field_encode(unsigned char out[32], const field a)
+{
+	field reduced;
+	uint32_t carry = 19, mask;
+	unsigned i;
+	/* Select a-p exactly when a+19 crosses bit 255. */
+	for (i = 0; i < 16; i++) {
+		uint32_t v = a[i] + carry;
+		unsigned width = i == 15 ? 15 : 16;
+		reduced[i] = v & ((1U << width) - 1);
+		carry = v >> width;
+	}
+	mask = 0U - carry;
+	for (i = 0; i < 16; i++) {
+		uint32_t limb = (reduced[i] & mask) | (a[i] & ~mask);
+		out[2 * i] = (unsigned char)limb;
+		out[2 * i + 1] = (unsigned char)(limb >> 8);
+	}
+	xf_wipe(reduced, sizeof(reduced));
+}
+
+int xf_x25519(unsigned char out[32], const unsigned char scalar[32],
+	      const unsigned char point[32])
+{
+	static const field a24 = { 121665 % 65536, 121665 / 65536 };
+	struct {
+		field u, x2, z2, x3, z3, a, aa, b, bb, e, c, d, da, cb;
+		unsigned char k[32];
+	} s = { 0 };
+	int bitpos;
+	unsigned i, swap = 0, nonzero = 0;
+	memcpy(s.k, scalar, 32);
+	s.k[0] &= 248;
+	s.k[31] = (s.k[31] & 127) | 64;
+	for (i = 0; i < 16; i++)
+		s.u[i] = point[2 * i] | ((uint32_t)point[2 * i + 1] << 8);
+	s.u[15] &= 32767;
+	s.x2[0] = 1;
+	memcpy(s.x3, s.u, sizeof(field));
+	s.z3[0] = 1;
+	/* Montgomery ladder. All private scalar bits follow the same path. */
+	for (bitpos = 254; bitpos >= 0; bitpos--) {
+		unsigned bit = (s.k[bitpos / 8] >> (bitpos % 8)) & 1U;
+		field_swap(s.x2, s.x3, swap ^ bit);
+		field_swap(s.z2, s.z3, swap ^ bit);
+		swap = bit;
+		field_add(s.a, s.x2, s.z2);
+		field_mul(s.aa, s.a, s.a);
+		field_sub(s.b, s.x2, s.z2);
+		field_mul(s.bb, s.b, s.b);
+		field_sub(s.e, s.aa, s.bb);
+		field_add(s.c, s.x3, s.z3);
+		field_sub(s.d, s.x3, s.z3);
+		field_mul(s.da, s.d, s.a);
+		field_mul(s.cb, s.c, s.b);
+		field_add(s.a, s.da, s.cb);
+		field_mul(s.x3, s.a, s.a);
+		field_sub(s.a, s.da, s.cb);
+		field_mul(s.a, s.a, s.a);
+		field_mul(s.z3, s.u, s.a);
+		field_mul(s.x2, s.aa, s.bb);
+		field_mul(s.a, a24, s.e);
+		field_add(s.a, s.aa, s.a);
+		field_mul(s.z2, s.e, s.a);
+	}
+	field_swap(s.x2, s.x3, swap);
+	field_swap(s.z2, s.z3, swap);
+	memset(s.a, 0, sizeof(field));
+	s.a[0] = 1;
+	/* Fermat inversion, public exponent p-2 = 2^255-21; low byte 0xeb. */
+	for (bitpos = 254; bitpos >= 0; bitpos--) {
+		field_mul(s.a, s.a, s.a);
+		if (bitpos >= 8 || ((0xebU >> bitpos) & 1))
+			field_mul(s.a, s.a, s.z2);
+	}
+	field_mul(s.a, s.a, s.x2);
+	field_encode(out, s.a);
+	for (i = 0; i < 32; i++)
+		nonzero |= out[i];
+	xf_wipe(&s, sizeof(s));
+	return nonzero ? 0 : -1;
+}
+
+void xf_public(unsigned char out[32], const unsigned char scalar[32])
+{
+	static const unsigned char base[32] = { 9 };
+	(void)xf_x25519(out, scalar, base);
+}
+
+/* The 20-round IETF ChaCha permutation, counter word 12. */
+static void chacha_quarter(uint32_t *a, uint32_t *b, uint32_t *c, uint32_t *d)
+{
+	*a += *b;
+	*d = rotr32(*d ^ *a, 16);
+	*c += *d;
+	*b = rotr32(*b ^ *c, 20);
+	*a += *b;
+	*d = rotr32(*d ^ *a, 24);
+	*c += *d;
+	*b = rotr32(*b ^ *c, 25);
+}
+
+static void chacha_block(const unsigned char key[32], const unsigned char nonce[12],
+			 uint32_t counter, unsigned char out[64])
+{
+	uint32_t start[16] = { 0x61707865, 0x3320646e, 0x79622d32, 0x6b206574 }, w[16];
+	unsigned i;
+	for (i = 0; i < 8; i++)
+		start[4 + i] = read_le32(key + 4 * i);
+	start[12] = counter;
+	for (i = 0; i < 3; i++)
+		start[13 + i] = read_le32(nonce + 4 * i);
+	memcpy(w, start, sizeof(w));
+	for (i = 0; i < 10; i++) {
+		unsigned j;
+		for (j = 0; j < 4; j++)
+			chacha_quarter(&w[j], &w[4 + j], &w[8 + j], &w[12 + j]);
+		for (j = 0; j < 4; j++)
+			chacha_quarter(&w[j], &w[4 + (j + 1) % 4], &w[8 + (j + 2) % 4], &w[12 + (j + 3) % 4]);
+	}
+	for (i = 0; i < 16; i++)
+		write_le32(out + 4 * i, w[i] + start[i]);
+	xf_wipe(start, sizeof(start));
+	xf_wipe(w, sizeof(w));
+}
+
+static void chacha_encrypt(const unsigned char key[32], const unsigned char nonce[12],
+			   const unsigned char *in, size_t len, unsigned char *out)
+{
+	unsigned char stream[64];
+	uint32_t counter = 1;
+	while (len) {
+		size_t i, n = len < sizeof(stream) ? len : sizeof(stream);
+		chacha_block(key, nonce, counter++, stream);
+		for (i = 0; i < n; i++)
+			out[i] = in[i] ^ stream[i];
+		out += n;
+		in += n;
+		len -= n;
+	}
+	xf_wipe(stream, sizeof(stream));
+}
+
+#define POLY_MASK ((1U << 26) - 1)
+struct poly_state {
+	uint32_t h[5], r[5];
+};
+
+static void poly_digits(uint32_t limbs[5], const unsigned char bytes[16])
+{
+	limbs[0] = read_le32(bytes) & POLY_MASK;
+	limbs[1] = (read_le32(bytes + 3) >> 2) & POLY_MASK;
+	limbs[2] = (read_le32(bytes + 6) >> 4) & POLY_MASK;
+	limbs[3] = (read_le32(bytes + 9) >> 6) & POLY_MASK;
+	limbs[4] = read_le32(bytes + 12) >> 8;
+}
+
+static void poly_full(struct poly_state *s, const unsigned char block[16])
+{
+	uint32_t m[5];
+	uint64_t v[5] = { 0 };
+	unsigned i, j, pass;
+	poly_digits(m, block);
+	m[4] += 1U << 24; /* implicit 1 at bit 128 for each full block */
+	for (i = 0; i < 5; i++)
+		m[i] += s->h[i];
+	for (i = 0; i < 5; i++)
+		for (j = 0; j < 5; j++) {
+			unsigned k = i + j;
+			uint64_t product = (uint64_t)m[i] * s->r[j];
+			if (k >= 5)
+				v[k - 5] += 5 * product;
+			else
+				v[k] += product;
+		}
+	/* 2^130 = 5 mod p. Products fit in 59 bits. */
+	for (pass = 0; pass < 3; pass++) {
+		for (i = 0; i < 4; i++) {
+			v[i + 1] += v[i] >> 26;
+			v[i] &= POLY_MASK;
+		}
+		v[0] += (v[4] >> 26) * 5;
+		v[4] &= POLY_MASK;
+	}
+	for (i = 0; i < 5; i++)
+		s->h[i] = (uint32_t)v[i];
+	xf_wipe(v, sizeof(v));
+}
+
+static void poly_padded(struct poly_state *s, const unsigned char *data, size_t len)
+{
+	while (len >= 16) {
+		poly_full(s, data);
+		data += 16;
+		len -= 16;
+	}
+	if (len) {
+		unsigned char tail[16] = { 0 };
+		memcpy(tail, data, len);
+		poly_full(s, tail);
+	}
+}
+
+static void aead_tag(const unsigned char key[32], const unsigned char nonce[12],
+		     const void *ad, size_t adlen, const void *ct, size_t len,
+		     unsigned char tag[16])
+{
+	unsigned char k[64], sizes[16];
+	struct poly_state s = { { 0 }, { 0 } };
+	uint32_t g[5], packed[4], carry = 5, mask;
+	uint64_t word = 0;
+	unsigned i;
+
+	chacha_block(key, nonce, 0, k);
+	k[3] &= 15;
+	k[7] &= 15;
+	k[11] &= 15;
+	k[15] &= 15;
+	k[4] &= 252;
+	k[8] &= 252;
+	k[12] &= 252;
+	poly_digits(s.r, k);
+	poly_padded(&s, ad, adlen);
+	poly_padded(&s, ct, len);
+	write_le64(sizes, adlen);
+	write_le64(sizes + 8, len);
+	poly_full(&s, sizes);
+	for (i = 0; i < 5; i++) {
+		uint32_t d = s.h[i] + carry;
+		g[i] = d & POLY_MASK;
+		carry = d >> 26;
+	}
+	mask = 0U - carry;
+	for (i = 0; i < 5; i++)
+		s.h[i] = (mask & g[i]) | (~mask & s.h[i]);
+	packed[0] = s.h[0] | s.h[1] << 26;
+	packed[1] = s.h[1] >> 6 | s.h[2] << 20;
+	packed[2] = s.h[2] >> 12 | s.h[3] << 14;
+	packed[3] = s.h[3] >> 18 | s.h[4] << 8;
+	for (i = 0; i < 4; i++) {
+		word = (word >> 32) + (uint64_t)packed[i] + read_le32(k + 16 + 4 * i);
+		write_le32(tag + 4 * i, (uint32_t)word);
+	}
+	xf_wipe(k, sizeof(k));
+	xf_wipe(&s, sizeof(s));
+	xf_wipe(packed, sizeof(packed));
+	xf_wipe(g, sizeof(g));
+}
+
+int xf_seal(const unsigned char key[32], const unsigned char nonce[12],
+	    const void *ad, size_t adlen, const void *plain, size_t len,
+	    void *cipher, unsigned char tag[16])
+{
+#if SIZE_MAX > UINT64_C(64) * UINT32_MAX
+	if (len > UINT64_C(64) * UINT32_MAX)
+		return -1;
+#endif
+	chacha_encrypt(key, nonce, plain, len, cipher);
+	aead_tag(key, nonce, ad, adlen, cipher, len, tag);
+	return 0;
+}
+
+int xf_open(const unsigned char key[32], const unsigned char nonce[12],
+	    const void *ad, size_t adlen, const void *cipher, size_t len,
+	    const unsigned char tag[16], void *plain)
+{
+	unsigned char expected[16];
+	unsigned i, diff = 0;
+#if SIZE_MAX > UINT64_C(64) * UINT32_MAX
+	if (len > UINT64_C(64) * UINT32_MAX)
+		return -1;
+#endif
+	aead_tag(key, nonce, ad, adlen, cipher, len, expected);
+	for (i = 0; i < 16; i++)
+		diff |= tag[i] ^ expected[i];
+	xf_wipe(expected, sizeof(expected));
+	if (diff)
+		return -1;
+	chacha_encrypt(key, nonce, cipher, len, plain);
+	return 0;
+}
diff --git a/xfile/xfcrypto.h b/xfile/xfcrypto.h
new file mode 100644
index 0000000000..7042b84cc6
--- /dev/null
+++ b/xfile/xfcrypto.h
@@ -0,0 +1,39 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_CRYPTO_H
+#define XFILE_CRYPTO_H
+
+#include <stddef.h>
+#include <stdint.h>
+
+struct xf_sha256_ctx {
+	uint32_t state[8];
+	uint64_t bytes;
+	unsigned char buf[64];
+};
+
+void xf_sha256_init(struct xf_sha256_ctx *ctx);
+void xf_sha256_update(struct xf_sha256_ctx *ctx, const void *data, size_t len);
+void xf_sha256_final(struct xf_sha256_ctx *ctx, unsigned char out[32]);
+void xf_sha256(const void *data, size_t len, unsigned char out[32]);
+void xf_hmac(const unsigned char *key, size_t keylen, const void *in,
+	     size_t len, unsigned char out[32]);
+int xf_hkdf(const void *salt, size_t saltlen, const void *ikm, size_t ikmlen,
+	    const void *info, size_t infolen, void *out, size_t outlen);
+int xf_x25519(unsigned char out[32], const unsigned char scalar[32],
+	      const unsigned char point[32]);
+void xf_public(unsigned char out[32], const unsigned char scalar[32]);
+
+/* AEAD returns 0 on success, -1 on failure. Plaintext and ciphertext
+ * may coincide exactly. Opening a rejected record does not write plaintext.
+ * All other buffers (including the separate tag) should be disjoint.
+ * Non-repetition of the (key, nonce) pair is the responsibility of the caller. */
+int xf_seal(const unsigned char key[32], const unsigned char nonce[12],
+	    const void *ad, size_t adlen, const void *plain, size_t len,
+	    void *cipher, unsigned char tag[16]);
+int xf_open(const unsigned char key[32], const unsigned char nonce[12],
+	    const void *ad, size_t adlen, const void *cipher, size_t len,
+	    const unsigned char tag[16], void *plain);
+int xf_random(void *out, size_t len);
+void xf_wipe(void *data, size_t len);
+
+#endif
diff --git a/xfile/xfgrant.c b/xfile/xfgrant.c
new file mode 100644
index 0000000000..a6f44b148d
--- /dev/null
+++ b/xfile/xfgrant.c
@@ -0,0 +1,318 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* A permit exists only in the authenticated deputy process. It is scoped
+ * to one recipient/session identity tuple and contains neither key material
+ * nor a portable bearer credential. Restarting the process forgets it. */
+#ifndef _POSIX_C_SOURCE
+#define _POSIX_C_SOURCE 200809L
+#endif
+#include "xfgrant.h"
+#include <string.h>
+#include <time.h>
+#include <unistd.h>
+#ifndef NO_PTHREADS
+#include <pthread.h>
+#endif
+
+#define LEASE_SECONDS 300
+#define LEASE_SLOTS   256
+
+static uint64_t read64(const unsigned char *p)
+{
+	uint64_t value = 0;
+	unsigned i;
+	for (i = 0; i < 8; i++)
+		value = (value << 8) | p[i];
+	return value;
+}
+static void write64(unsigned char *p, uint64_t value)
+{
+	unsigned i;
+	for (i = 0; i < 8; i++) {
+		p[7 - i] = (unsigned char)value;
+		value >>= 8;
+	}
+}
+static void tuple(unsigned char *p, const struct xv_item *i)
+{
+	memcpy(p, i->share, 16);
+	memcpy(p + 16, i->version, 16);
+	write64(p + 32, i->epoch);
+}
+static int same_tuple(const struct xv_item *item, const unsigned char *ptr)
+{
+	return !memcmp(item->share, ptr, 16) && !memcmp(item->version, ptr + 16, 16) &&
+	       item->epoch == read64(ptr + 32);
+}
+static void binding(const struct xv_item *item, unsigned char out[32])
+{
+	struct xf_sha256_ctx ctx;
+	unsigned char fixed[17];
+	fixed[0] = (unsigned char)item->kind;
+	write64(fixed + 1, item->bytes);
+	write64(fixed + 9, item->expires);
+	xf_sha256_init(&ctx);
+	xf_sha256_update(&ctx, fixed, sizeof(fixed));
+	xf_sha256_update(&ctx, item->path, strlen(item->path));
+	xf_sha256_final(&ctx, out);
+}
+struct verify_meta {
+	const unsigned char *id, *owner, *bind;
+	unsigned char *digest;
+	int matched;
+};
+static int match_meta(const struct xv_item *item, void *data)
+{
+	struct verify_meta *v = data;
+	unsigned char hash[32];
+	if (v->owner && (!item->received || memcmp(item->owner, v->owner, 32)))
+		return 0;
+	if (!same_tuple(item, v->id))
+		return 0;
+	binding(item, hash);
+	if (!memcmp(hash, v->bind, 32)) {
+		v->matched = 1;
+		if (v->digest)
+			memcpy(v->digest, item->digest, 32);
+	}
+	return 0;
+}
+
+/* Only an authenticated owner handles these messages. Identity comes from
+ * the Noise session, never from the peer-name or public key in its request. */
+int xg_control(const struct xv_ctx *ctx, struct xp_session *s,
+	       const unsigned char *request, size_t n)
+{
+	unsigned char reply[65] = { XG_REFUSED };
+	uint64_t expiry = 0, epoch;
+	size_t reply_size = 1;
+	int fd = -1, rc;
+	time_t now = time(NULL);
+	if (n != 73 && n != 105)
+		return 6;
+	epoch = read64(request + 33);
+	if (request[0] == XG_LEASE && n == 73 && now >= 0 &&
+	    !xv_permit(ctx, s->remote, request + 41, request + 1, request + 17, epoch, &expiry)) {
+		uint64_t end = (uint64_t)now + LEASE_SECONDS;
+		if (expiry && expiry < end)
+			end = expiry;
+		if (end > (uint64_t)now) {
+			reply[0] = XG_APPROVED;
+			write64(reply + 1, end);
+			reply_size = 9;
+		}
+	} else if (request[0] == XG_ISSUE && n == 105) {
+		struct verify_meta v = { request + 1, NULL, request + 41, NULL, 0 };
+		if (!xv_list(ctx, s->remote, match_meta, &v) && v.matched &&
+		    !xv_permit(ctx, request + 73, s->remote, request + 1, request + 17, epoch, &expiry) &&
+		    !xv_export(ctx, s->remote, request + 1, request + 17, epoch, &fd, reply + 1)) {
+			if (!xv_digest(ctx, s->remote, request + 1, request + 17, epoch, reply + 33)) {
+				reply[0] = XG_MATERIAL;
+				reply_size = 65;
+			}
+			close(fd);
+		}
+	}
+	rc = xp_send(s, reply, reply_size);
+	xf_wipe(reply, sizeof(reply));
+	return rc;
+}
+
+static const struct xp_node *known_owner(const struct xp_profile *p, const unsigned char owner[32])
+{
+	size_t i;
+	for (i = 0; i < p->count; i++)
+		if (!memcmp(p->nodes[i].pub, owner, 32))
+			return p->nodes + i;
+	return NULL;
+}
+struct lease_scope {
+	unsigned char workspace[16], owner[32], delegate[32], recipient[32], id[40];
+};
+struct lease {
+	struct lease_scope scope;
+	uint64_t monotonic_end, wall_end, checked;
+};
+#define LEASE_GROUPS 16
+struct lease_group {
+	struct lease entries[LEASE_SLOTS / LEASE_GROUPS];
+	unsigned next_slot;
+#ifndef NO_PTHREADS
+	pthread_mutex_t gate;
+#endif
+};
+static struct lease_group groups[LEASE_GROUPS];
+#ifndef NO_PTHREADS
+static pthread_once_t once = PTHREAD_ONCE_INIT;
+static int init_error;
+static void init_groups(void)
+{
+	size_t i;
+	for (i = 0; i < LEASE_GROUPS; i++)
+		if (pthread_mutex_init(&groups[i].gate, NULL))
+			init_error = 1;
+}
+#endif
+
+static uint64_t monotonic_seconds(void)
+{
+	struct timespec t;
+#ifdef CLOCK_BOOTTIME
+	if (clock_gettime(CLOCK_BOOTTIME, &t))
+		return 0;
+#else
+	if (clock_gettime(CLOCK_MONOTONIC, &t))
+		return 0;
+#endif
+	return (uint64_t)t.tv_sec;
+}
+
+static int authorize_locked(struct lease_group *group, const struct xp_profile *p, const unsigned char sk[32],
+		 const unsigned char recipient[32], const struct xv_item *item, int force)
+{
+	struct lease_scope scope;
+	struct lease *cached = NULL;
+	struct xp_session s;
+	const struct xp_node *owner = known_owner(p, item->owner);
+	uint64_t ticks = monotonic_seconds(), deadline = 0;
+	time_t now = time(NULL);
+	unsigned char req[73] = { XG_LEASE }, resp[9];
+	size_t n, i;
+	int rc;
+	if (!owner || ticks == 0 || now < 0 || (item->expires && item->expires <= (uint64_t)now))
+		return 5;
+	memcpy(scope.workspace, p->workspace, 16);
+	memcpy(scope.owner, item->owner, 32);
+	/* The serving process pins its static identity at startup; profile
+	 * reloads can remove trust, but cannot change its key mid-session. */
+	xf_sha256(sk, 32, scope.delegate);
+	memcpy(scope.recipient, recipient, 32);
+	tuple(scope.id, item);
+	for (i = 0; i < LEASE_SLOTS / LEASE_GROUPS; i++) {
+		if (!group->entries[i].monotonic_end || memcmp(&group->entries[i].scope, &scope, sizeof(scope)))
+			continue;
+		cached = group->entries + i;
+		if (cached->monotonic_end <= ticks || cached->wall_end <= (uint64_t)now) {
+			memset(cached, 0, sizeof(*cached));
+			cached = NULL;
+		}
+		break;
+	}
+	if (cached && !force && ticks == cached->checked)
+		return 0;
+	rc = xp_connect_session(&s, p, owner, sk);
+	if (rc) {
+		/* Only lack of a route permits using the remaining lifetime.
+		 * An authentication failure or a policy denial invalidates it. */
+		uint64_t after = monotonic_seconds();
+		time_t wall = time(NULL);
+		if (rc == 5 && cached && after >= ticks && after < cached->monotonic_end &&
+		    wall >= now && (uint64_t)wall < cached->wall_end) {
+			cached->checked = after;
+			return 0;
+		}
+		if (cached)
+			memset(cached, 0, sizeof(*cached));
+		return 5;
+	}
+	memcpy(req + 1, scope.id, 40);
+	memcpy(req + 41, recipient, 32);
+	rc = xp_send(&s, req, sizeof(req)) || xp_recv(&s, resp, sizeof(resp), &n);
+	xp_disconnect(&s);
+	if (!rc && n == 9 && resp[0] == XG_APPROVED)
+		deadline = read64(resp + 1);
+	if (deadline > (uint64_t)now + LEASE_SECONDS)
+		deadline = (uint64_t)now + LEASE_SECONDS;
+	if (rc || deadline <= (uint64_t)now) {
+		if (cached)
+			memset(cached, 0, sizeof(*cached));
+		return 5;
+	}
+	/* A delayed/replayed application response cannot extend the lease:
+	 * bind the monotonic window to request START and verify both clocks. */
+	if (monotonic_seconds() >= ticks + (deadline - (uint64_t)now) || time(NULL) >= (time_t)deadline)
+		return 5;
+	if (!cached)
+		cached = group->entries + (group->next_slot++ % (LEASE_SLOTS / LEASE_GROUPS));
+	cached->scope = scope;
+	cached->wall_end = deadline;
+	cached->monotonic_end = ticks + deadline - (uint64_t)now;
+	cached->checked = ticks;
+	return 0;
+}
+
+/* Serialize approvals and denials for a scope; unrelated shards never wait for
+ * this owner's network. No cache entry pointer crosses the shard boundary. */
+int xg_authorize(const struct xp_profile *p, const unsigned char sk[32],
+		 const unsigned char recipient[32], const struct xv_item *item, int force)
+{
+	unsigned index = (recipient[0] ^ item->share[0] ^ item->owner[0]) % LEASE_GROUPS;
+	struct lease_group *group = groups + index;
+	int rc;
+#ifndef NO_PTHREADS
+	if (pthread_once(&once, init_groups) || init_error || pthread_mutex_lock(&group->gate))
+		return 5;
+#endif
+	rc = authorize_locked(group, p, sk, recipient, item, force);
+#ifndef NO_PTHREADS
+	pthread_mutex_unlock(&group->gate);
+#endif
+	return rc;
+}
+/* The owner's permit and the serving device's own subscription are both
+ * live. An already-open immutable descriptor cannot bypass local withdrawal. */
+int xg_may_send(const struct xv_ctx *ctx, const struct xp_profile *p, const unsigned char sk[32],
+		const unsigned char recipient[32], const struct xv_item *item, int force)
+{
+	int fd = -1;
+	int rc = xg_authorize(p, sk, recipient, item, force);
+	if (!rc)
+		rc = xv_cached(ctx, item->owner, item->share, item->version, item->epoch, &fd, NULL);
+	if (fd >= 0)
+		close(fd);
+	return rc;
+}
+int xg_recipient_key(const struct xv_ctx *ctx, const struct xp_profile *profile,
+		     const unsigned char sk[32], const unsigned char delegate[32],
+		     struct xv_item *item, unsigned char key[32])
+{
+	const struct xp_node *owner = known_owner(profile, item->owner);
+	unsigned char req[105] = { XG_ISSUE }, resp[65];
+	struct xp_session s;
+	size_t n = 0;
+	int rc, fd = -1;
+	if (!owner)
+		return 5;
+	tuple(req + 1, item);
+	binding(item, req + 41);
+	memcpy(req + 73, delegate, 32);
+	rc = xp_connect_session(&s, profile, owner, sk);
+	if (rc == 5) {
+		/* A disconnected owner cannot introduce a key OR a path. The
+		 * only permitted fallback is previously authenticated local state. */
+		struct verify_meta v = { req + 1, item->owner, req + 41, item->digest, 0 };
+		if (xv_list(ctx, NULL, match_meta, &v) || !v.matched)
+			return 5;
+		rc = xv_cached(ctx, item->owner, item->share, item->version, item->epoch, &fd, key);
+		if (!rc)
+			close(fd);
+		return rc;
+	}
+	if (rc)
+		return rc;
+	rc = xp_send(&s, req, sizeof(req));
+	if (!rc)
+		rc = xp_recv(&s, resp, sizeof(resp), &n);
+	xp_disconnect(&s);
+	if (!rc) {
+		if (n == 1 && resp[0] == XG_REFUSED)
+			rc = 5;
+		else if (n != 65 || resp[0] != XG_MATERIAL)
+			rc = 6;
+		else {
+			memcpy(key, resp + 1, 32);
+			memcpy(item->digest, resp + 33, 32);
+		}
+	}
+	xf_wipe(resp, sizeof(resp));
+	return rc;
+}
diff --git a/xfile/xfgrant.h b/xfile/xfgrant.h
new file mode 100644
index 0000000000..9fd755c04c
--- /dev/null
+++ b/xfile/xfgrant.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_GRANT_H
+#define XFILE_GRANT_H
+#include "xfpeer_int.h"
+
+enum xg_packet {
+	XG_LEASE = 32,
+	XG_ISSUE,
+	XG_APPROVED,
+	XG_REFUSED,
+	XG_MATERIAL,
+	XG_DEPUTY_GET,
+	XG_NO_KEY
+};
+int xp_connect_session(struct xp_session *s, const struct xp_profile *profile,
+		       const struct xp_node *node, const unsigned char sk[32]);
+void xp_disconnect(struct xp_session *s);
+int xg_control(const struct xv_ctx *ctx, struct xp_session *s,
+	       const unsigned char *request, size_t n);
+int xg_authorize(const struct xp_profile *p, const unsigned char sk[32],
+		 const unsigned char recipient[32], const struct xv_item *item,
+		 int force);
+int xg_may_send(const struct xv_ctx *, const struct xp_profile *, const unsigned char sk[32],
+		const unsigned char recipient[32], const struct xv_item *, int force);
+int xg_recipient_key(const struct xv_ctx *ctx, const struct xp_profile *profile,
+		     const unsigned char sk[32], const unsigned char delegate[32],
+		     struct xv_item *item, unsigned char key[32]);
+#endif
diff --git a/xfile/xfhub.c b/xfile/xfhub.c
new file mode 100644
index 0000000000..5b3ceb7487
--- /dev/null
+++ b/xfile/xfhub.c
@@ -0,0 +1,596 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Project rendezvous and two-outbound stream routing. All control records
+ * travel inside a coordinator-pinned, domain-separated Noise session.
+ * Once matched, the relay only copies bytes. Endpoints establish a second
+ * authenticated session before granting access to application data. */
+#ifndef _POSIX_C_SOURCE
+# define _POSIX_C_SOURCE 200809L
+#endif
+#include "xfhub.h"
+#include "xflan.h"
+#include "xfrelay.h"
+#include <arpa/inet.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <stdint.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <unistd.h>
+#ifndef NO_PTHREADS
+#include <pthread.h>
+#endif
+
+#define CONTROL_MS 8000
+#define LEASE_MS 45000
+#define ADDRESS_LEN 64
+#define PREFIX_LEN 36 /* "XH5", verb, 32-byte admission credential */
+#define NODE_LEN (XP_ALIAS + 32 + 2 + 2 * ADDRESS_LEN)
+#define MAX_REPLY (1 + XP_MAX_PEERS * NODE_LEN)
+#define OFFER_LEN (XP_ALIAS + 2 + ADDRESS_LEN)
+
+void xh_admission(const unsigned char group_token[32], unsigned char verifier[32])
+{
+	static const char label[] = "git-xfile/5 coordinator admission";
+	xf_hmac(group_token, 32, label, sizeof(label) - 1, verifier);
+}
+
+static int hub_handshake(struct xp_session *s, int fd, int initiator,
+			 const unsigned char secret[32], const unsigned char pub[32],
+			 const unsigned char workspace[16])
+{
+	static const char label[] = "git-xfile/5 rendezvous control";
+	unsigned char context[32];
+	int64_t now = xp_monotonic_ms();
+	if (now < 0)
+		return 6;
+	xf_hmac(workspace, 16, label, sizeof(label) - 1, context);
+	return xp_handshake_until(s, fd, initiator, secret, pub, context, now + CONTROL_MS);
+}
+
+static int socket_ip(int fd, int peer, char out[ADDRESS_LEN])
+{
+	struct sockaddr_storage storage;
+	struct sockaddr *sa = (struct sockaddr *)&storage;
+	socklen_t len = sizeof(storage);
+	const void *addr;
+	if (peer ? getpeername(fd, sa, &len) : getsockname(fd, sa, &len))
+		return -1;
+	if (sa->sa_family == AF_INET)
+		addr = &((struct sockaddr_in *)sa)->sin_addr;
+	else if (sa->sa_family == AF_INET6)
+		addr = &((struct sockaddr_in6 *)sa)->sin6_addr;
+	else
+		return -1;
+	return inet_ntop(sa->sa_family, addr, out, ADDRESS_LEN) ? 0 : -1;
+}
+
+/* Do not advertise arbitrary names, public service addresses or link-local
+ * addresses with host-specific IPv6 zone numbers as local candidates. */
+static int private_ip(const char *ip)
+{
+	unsigned char raw[16];
+	if (inet_pton(AF_INET, ip, raw) == 1)
+		return raw[0] == 10 || raw[0] == 127 ||
+			(raw[0] == 172 && (raw[1] & 0xf0) == 16) ||
+			(raw[0] == 192 && raw[1] == 168);
+	if (inet_pton(AF_INET6, ip, raw) == 1)
+		return (raw[0] & 0xfe) == 0xfc ||
+			!memcmp(raw, &in6addr_loopback, sizeof(raw));
+	return 0;
+}
+
+static int unpack_node(struct xh_node *node, const unsigned char *src)
+{
+	unsigned char address[16];
+	memcpy(node->name, src, XP_ALIAS);
+	memcpy(node->pub, src + XP_ALIAS, 32);
+	src += XP_ALIAS + 32;
+	node->port = ((uint16_t)src[0] << 8) | src[1];
+	memcpy(node->address, src + 2, ADDRESS_LEN);
+	memcpy(node->local, src + 2 + ADDRESS_LEN, ADDRESS_LEN);
+	if (!xi_alias_ok(node->name) ||
+	    !memchr(node->address, 0, ADDRESS_LEN) || !memchr(node->local, 0, ADDRESS_LEN))
+		return -1;
+	if (node->local[0] && !private_ip(node->local))
+		return -1;
+	return inet_pton(AF_INET, node->address, address) == 1 ||
+		inet_pton(AF_INET6, node->address, address) == 1 ? 0 : -1;
+}
+
+/* One authenticated operation per socket. Do not transmit a credential
+ * until the server pin and project-specific handshake have been verified. */
+static int request(const struct xh_config *c, unsigned char op, const char *name,
+		   uint16_t port, const unsigned char *target, struct xh_node *out,
+		   size_t *count, int *stream)
+{
+	struct xp_session s = { 0 };
+	unsigned char secret[32] = { 0 }, wire[PREFIX_LEN + OFFER_LEN] = { 'X', 'H', '5' };
+	unsigned char reply[MAX_REPLY];
+	size_t len = PREFIX_LEN, n, i;
+	int fd = -1, rc = 4;
+	if (xp_load_secret(secret) || strncmp(c->endpoint, "tcp:", 4))
+		goto done;
+	fd = xp_socket_open(c->endpoint, 0);
+	rc = 5;
+	if (fd < 0)
+		goto done;
+	rc = 6;
+	if (hub_handshake(&s, fd, 1, secret, c->server, c->workspace))
+		goto done;
+	wire[3] = op;
+	xh_admission(c->token, wire + 4);
+	if (op == 'O' || op == 'S') {
+		char *local = (char *)wire + len + XP_ALIAS + 2;
+		if (!name || !xi_alias_ok(name))
+			goto done;
+		memcpy(wire + len, name, strlen(name));
+		len += XP_ALIAS;
+		if (op == 'O') {
+			wire[len++] = (unsigned char)(port >> 8);
+			wire[len++] = (unsigned char)port;
+			if (port && (socket_ip(fd, 0, local) || !private_ip(local)))
+				local[0] = 0;
+			len += ADDRESS_LEN;
+		}
+	} else if (op == 'D') {
+		memcpy(wire + len, target, 32);
+		len += 32;
+	}
+	if (xp_send(&s, wire, len))
+		goto done;
+	if (op == 'O')
+		s.deadline_ms += LEASE_MS;
+	if (xp_recv(&s, reply, sizeof(reply), &n) || !n)
+		goto done;
+	if (reply[0]) {
+		rc = n == 1 && reply[0] <= 8 ? reply[0] : 6;
+		goto done;
+	}
+	if (op == 'L') {
+		if ((n - 1) % NODE_LEN)
+			goto done;
+		for (i = 0; i < (n - 1) / NODE_LEN; i++)
+			if (unpack_node(out + i, reply + 1 + i * NODE_LEN))
+				goto done;
+		*count = i;
+	} else {
+		if (n != 1)
+			goto done;
+		if (stream) {
+			*stream = fd;
+			fd = -1;
+		}
+	}
+	rc = 0;
+done:
+	if (fd >= 0)
+		close(fd);
+	xf_wipe(secret, sizeof(secret));
+	xf_wipe(wire, sizeof(wire));
+	xf_wipe(&s, sizeof(s));
+	return rc;
+}
+
+int xh_list(const struct xh_config *c, struct xh_node out[XP_MAX_PEERS], size_t *count)
+{
+	*count = 0;
+	return request(c, 'L', NULL, 0, NULL, out, count, NULL);
+}
+
+int xh_online(const struct xh_config *c, const char *name)
+{
+	return request(c, 'S', name, 0, NULL, NULL, NULL, NULL);
+}
+
+int xh_offer(const struct xh_config *c, const char *name, uint16_t port)
+{
+	int fd = -1;
+	request(c, 'O', name, c->relay_only ? 0 : port, NULL, NULL, NULL, &fd);
+	return fd;
+}
+
+int xh_dial(const struct xh_config *c, const unsigned char target[32])
+{
+	int fd = -1;
+	request(c, 'D', NULL, 0, target, NULL, NULL, &fd);
+	return fd;
+}
+
+#ifndef NO_PTHREADS
+#define HUB_SLOTS (XP_MAX_PEERS * 4)
+#define HUB_WORKERS 48
+#define HUB_STREAMS 32 /* Leave capacity for registration and inventory. */
+#define DEVICE_SLOTS 8
+
+struct lease {
+	enum { VACANT, OFFERED, MATCHED } state;
+	int64_t expires;
+	struct xp_session publisher;
+	struct xh_node node;
+};
+
+struct hub;
+struct worker {
+	struct hub *hub;
+	int busy;
+	int fd; /* ownership transfers to a lease on a successful offer */
+};
+
+struct hub {
+	const unsigned char *secret, *verifier, *workspace;
+	pthread_mutex_t lock;
+	pthread_cond_t drained;
+	struct lease leases[HUB_SLOTS];
+	struct worker workers[HUB_WORKERS];
+	int stopping;
+};
+
+/* Caller holds the lock. A stale or disconnected offer cannot be listed or
+ * matched. A live publisher using a stream remains listable until it closes. */
+static void reap(struct hub *h)
+{
+	int64_t now = xp_monotonic_ms();
+	size_t i;
+	for (i = 0; i < HUB_SLOTS; i++) {
+		struct lease *l = h->leases + i;
+		struct pollfd p;
+		if (l->state != OFFERED)
+			continue;
+		p = (struct pollfd){ l->publisher.fd, POLLIN, 0 };
+		if (now >= 0 && now < l->expires && poll(&p, 1, 0) <= 0)
+			continue;
+		close(l->publisher.fd);
+		xf_wipe(l, sizeof(*l));
+	}
+}
+
+static int admit(const unsigned char a[32], const unsigned char b[32])
+{
+	unsigned char diff = 0;
+	size_t i;
+	for (i = 0; i < 32; i++)
+		diff |= a[i] ^ b[i];
+	return !diff;
+}
+
+static size_t list_sources(struct hub *h, const struct xp_session *s, unsigned char *out)
+{
+	char observed[ADDRESS_LEN];
+	size_t i, count = 0;
+	if (socket_ip(s->fd, 1, observed)) {
+		out[0] = 7;
+		return 1;
+	}
+	pthread_mutex_lock(&h->lock);
+	reap(h);
+	for (i = 0; i < HUB_SLOTS && count < XP_MAX_PEERS; i++) {
+		const struct lease *l = h->leases + i;
+		const struct xh_node *node = &l->node;
+		unsigned char *p = out + 1;
+		size_t j;
+		if (l->state == VACANT || !memcmp(node->pub, s->remote, 32))
+			continue;
+		for (j = 0; j < count; j++, p += NODE_LEN)
+			if (!memcmp(p + XP_ALIAS, node->pub, 32))
+				break;
+		if (j != count)
+			continue;
+		memcpy(p, node->name, XP_ALIAS);
+		memcpy(p + XP_ALIAS, node->pub, 32);
+		p += XP_ALIAS + 32;
+		p[0] = (unsigned char)(node->port >> 8);
+		p[1] = (unsigned char)node->port;
+		memcpy(p + 2, node->address, ADDRESS_LEN);
+		memset(p + 2 + ADDRESS_LEN, 0, ADDRESS_LEN);
+		if (!strcmp(node->address, observed))
+			memcpy(p + 2 + ADDRESS_LEN, node->local, ADDRESS_LEN);
+		count++;
+	}
+	pthread_mutex_unlock(&h->lock);
+	out[0] = 0;
+	return 1 + count * NODE_LEN;
+}
+
+static int online(struct hub *h, const unsigned char pub[32], const char *name)
+{
+	size_t i;
+	int rc = 5;
+	if (!xi_alias_ok(name))
+		return 6;
+	pthread_mutex_lock(&h->lock);
+	reap(h);
+	for (i = 0; i < HUB_SLOTS; i++) {
+		const struct lease *l = h->leases + i;
+		if (l->state != VACANT && !memcmp(l->node.pub, pub, 32) &&
+		    !strcmp(l->node.name, name)) {
+			rc = 0;
+			break;
+		}
+	}
+	pthread_mutex_unlock(&h->lock);
+	return rc;
+}
+
+static int save_offer(struct worker *w, const struct xp_session *s, const unsigned char *data)
+{
+	struct hub *h = w->hub;
+	struct lease *vacant = NULL;
+	struct xh_node node = { 0 };
+	const char *name = (const char *)data;
+	const char *local = (const char *)data + XP_ALIAS + 2;
+	size_t i, used = 0, distinct = 0;
+	int rc = 5;
+	if (!xi_alias_ok(name) || !memchr(local, 0, ADDRESS_LEN) ||
+	    (*local && !private_ip(local)) || socket_ip(s->fd, 1, node.address))
+		return 6;
+	memcpy(node.name, name, strlen(name));
+	memcpy(node.local, local, strlen(local));
+	memcpy(node.pub, s->remote, 32);
+	node.port = ((uint16_t)data[XP_ALIAS] << 8) | data[XP_ALIAS + 1];
+	pthread_mutex_lock(&h->lock);
+	reap(h);
+	for (i = 0; i < HUB_SLOTS; i++) {
+		struct lease *l = h->leases + i;
+		size_t j;
+		if (l->state == VACANT) {
+			if (!vacant)
+				vacant = l;
+			continue;
+		}
+		if (!memcmp(l->node.pub, node.pub, 32)) {
+			/* Identity, not a user-controlled label, names a publisher. */
+			if (strcmp(node.name, l->node.name))
+				goto out;
+			if (l->state == OFFERED)
+				used++;
+			continue;
+		}
+		for (j = 0; j < i; j++)
+			if (h->leases[j].state != VACANT &&
+			    !memcmp(h->leases[j].node.pub, l->node.pub, 32))
+				break;
+		if (j == i)
+			distinct++;
+	}
+	if (h->stopping || !vacant || used >= DEVICE_SLOTS || distinct >= XP_MAX_PEERS)
+		goto out;
+	vacant->state = OFFERED;
+	vacant->node = node;
+	vacant->publisher = *s;
+	vacant->expires = xp_monotonic_ms() + LEASE_MS;
+	w->fd = -1;
+	rc = 0;
+out:
+	pthread_mutex_unlock(&h->lock);
+	return rc;
+}
+
+/* The publisher replenishes its offer after matching a connection. Allow a
+ * short scheduling gap between the first stream and parallel data streams. */
+static struct lease *claim(struct hub *h, const unsigned char target[32])
+{
+	int64_t end = xp_monotonic_ms() + 1500;
+	for (;;) {
+		struct lease *offer = NULL;
+		size_t i, active = 0, global_active = 0;
+		pthread_mutex_lock(&h->lock);
+		reap(h);
+		for (i = 0; i < HUB_SLOTS; i++) {
+			struct lease *l = h->leases + i;
+			if (l->state == MATCHED)
+				global_active++;
+			if (l->state == VACANT || memcmp(l->node.pub, target, 32))
+				continue;
+			if (l->state == MATCHED)
+				active++;
+			else if (!offer)
+				offer = l;
+		}
+		if (h->stopping || active >= DEVICE_SLOTS || global_active >= HUB_STREAMS)
+			offer = NULL;
+		if (offer)
+			offer->state = MATCHED;
+		pthread_mutex_unlock(&h->lock);
+		if (offer || !active || active >= DEVICE_SLOTS || global_active >= HUB_STREAMS ||
+		    xp_monotonic_ms() >= end)
+			return offer;
+		poll(NULL, 0, 25);
+	}
+}
+
+static void connect_offer(struct hub *h, struct xp_session *s, const unsigned char target[32])
+{
+	unsigned char status = 0;
+	struct lease *l = NULL;
+	if (memcmp(s->remote, target, 32))
+		l = claim(h, target);
+	if (!l) {
+		status = 5;
+		xp_send(s, &status, 1);
+		return;
+	}
+	l->publisher.deadline_ms = xp_monotonic_ms() + CONTROL_MS;
+	if (!xp_send(&l->publisher, &status, 1) && !xp_send(s, &status, 1)) {
+		int pair[2] = { l->publisher.fd, s->fd };
+		xp_relay_pump(pair);
+	}
+	pthread_mutex_lock(&h->lock);
+	close(l->publisher.fd);
+	xf_wipe(l, sizeof(*l));
+	pthread_mutex_unlock(&h->lock);
+}
+
+static void *handle(void *data)
+{
+	struct worker *w = data;
+	struct hub *h = w->hub;
+	struct xp_session s = { 0 };
+	unsigned char buf[MAX_REPLY], status = 6;
+	size_t n;
+	if (hub_handshake(&s, w->fd, 0, h->secret, NULL, h->workspace) ||
+	    xp_recv(&s, buf, PREFIX_LEN + OFFER_LEN, &n) ||
+	    n < PREFIX_LEN || memcmp(buf, "XH5", 3))
+		goto out;
+	if (!admit(buf + 4, h->verifier)) {
+		status = 4;
+		xp_send(&s, &status, 1);
+		goto out;
+	}
+	switch (buf[3]) {
+	case 'L':
+		if (n == PREFIX_LEN) {
+			n = list_sources(h, &s, buf);
+			xp_send(&s, buf, n);
+			goto out;
+		}
+		break;
+	case 'S':
+		if (n == PREFIX_LEN + XP_ALIAS)
+			status = (unsigned char)online(h, s.remote, (const char *)buf + PREFIX_LEN);
+		break;
+	case 'O':
+		if (n == PREFIX_LEN + OFFER_LEN) {
+			status = (unsigned char)save_offer(w, &s, buf + PREFIX_LEN);
+			if (!status)
+				goto out;
+		}
+		break;
+	case 'D':
+		if (n == PREFIX_LEN + 32) {
+			connect_offer(h, &s, buf + PREFIX_LEN);
+			goto out;
+		}
+		break;
+	}
+	xp_send(&s, &status, 1);
+out:
+	xf_wipe(buf, sizeof(buf));
+	xf_wipe(&s, sizeof(s));
+	pthread_mutex_lock(&h->lock);
+	if (w->fd >= 0)
+		close(w->fd);
+	w->busy = 0;
+	pthread_cond_signal(&h->drained);
+	pthread_mutex_unlock(&h->lock);
+	return NULL;
+}
+
+/* Bound both pre-authentication handshake workers and checked-in slots.
+ * The accept loop stays responsive while a slow connection handshakes. */
+static void dispatch(struct hub *h, int fd, const pthread_attr_t *attr)
+{
+	size_t i;
+	pthread_t thread;
+#if defined(SO_NOSIGPIPE)
+	int one = 1;
+	if (setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof(one))) {
+		close(fd);
+		return;
+	}
+#endif
+	if (fcntl(fd, F_SETFD, FD_CLOEXEC)) {
+		close(fd);
+		return;
+	}
+	pthread_mutex_lock(&h->lock);
+	for (i = 0; i < HUB_WORKERS; i++) {
+		struct worker *w = h->workers + i;
+		if (w->busy)
+			continue;
+		w->hub = h;
+		w->fd = fd;
+		w->busy = 1;
+		if (pthread_create(&thread, attr, handle, w)) {
+			w->busy = 0;
+			close(fd);
+		}
+		break;
+	}
+	if (i == HUB_WORKERS)
+		close(fd);
+	pthread_mutex_unlock(&h->lock);
+}
+
+static void stop(struct hub *h)
+{
+	size_t i;
+	pthread_mutex_lock(&h->lock);
+	h->stopping = 1;
+	for (i = 0; i < HUB_WORKERS; i++)
+		if (h->workers[i].busy && h->workers[i].fd >= 0)
+			shutdown(h->workers[i].fd, SHUT_RDWR);
+	for (i = 0; i < HUB_SLOTS; i++) {
+		struct lease *l = h->leases + i;
+		if (l->state == MATCHED)
+			shutdown(l->publisher.fd, SHUT_RDWR);
+		else if (l->state == OFFERED) {
+			close(l->publisher.fd);
+			xf_wipe(l, sizeof(*l));
+		}
+	}
+	for (;;) {
+		for (i = 0; i < HUB_WORKERS && !h->workers[i].busy; i++)
+			;
+		if (i == HUB_WORKERS)
+			break;
+		pthread_cond_wait(&h->drained, &h->lock);
+	}
+	pthread_mutex_unlock(&h->lock);
+}
+#endif
+
+int xh_run(const char *listen, const unsigned char server_secret[32],
+	   const unsigned char verifier[32], const unsigned char workspace[16])
+{
+#ifndef NO_PTHREADS
+	struct hub h = {
+		.secret = server_secret, .verifier = verifier, .workspace = workspace,
+		.lock = PTHREAD_MUTEX_INITIALIZER, .drained = PTHREAD_COND_INITIALIZER
+	};
+	pthread_attr_t attr;
+	int fd, rc = 7;
+	if (!listen || strncmp(listen, "tcp:", 4))
+		return 2;
+	fd = xp_socket_open(listen, 1);
+	if (fd < 0)
+		return 5;
+	if (pthread_attr_init(&attr))
+		goto close_listener;
+	if (pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED))
+		goto destroy_attr;
+	for (;;) {
+		struct pollfd p = { fd, POLLIN, 0 };
+		int ready = poll(&p, 1, 1000);
+		if (ready < 0 && errno == EINTR)
+			continue;
+		if (ready < 0 || (p.revents & (POLLERR | POLLNVAL | POLLHUP)))
+			break;
+		pthread_mutex_lock(&h.lock);
+		reap(&h);
+		pthread_mutex_unlock(&h.lock);
+		if (ready) {
+			int client = accept(fd, NULL, NULL);
+			if (client >= 0)
+				dispatch(&h, client, &attr);
+			else if (errno == EMFILE || errno == ENFILE || errno == ENOBUFS || errno == ENOMEM)
+				poll(NULL, 0, 100);
+		}
+	}
+	stop(&h);
+destroy_attr:
+	pthread_attr_destroy(&attr);
+close_listener:
+	close(fd);
+	pthread_cond_destroy(&h.drained);
+	pthread_mutex_destroy(&h.lock);
+	xf_wipe(&h, sizeof(h));
+	return rc;
+#else
+	(void)listen;
+	(void)server_secret;
+	(void)verifier;
+	(void)workspace;
+	return 2;
+#endif
+}
diff --git a/xfile/xfhub.h b/xfile/xfhub.h
new file mode 100644
index 0000000000..5e141cfa60
--- /dev/null
+++ b/xfile/xfhub.h
@@ -0,0 +1,44 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_HUB_H
+#define XF_HUB_H
+
+#include "xfpeer_int.h"
+
+struct xh_config {
+	char endpoint[XP_ENDPOINT];
+	unsigned char server[32], token[32], workspace[16];
+	int relay_only;
+	int git_routes;
+	const char *git_root, *git_origin;
+	char stun[XP_ENDPOINT];
+	unsigned char allowed[XV_ACL][32];
+	size_t nr_allowed;
+};
+
+struct xh_node {
+	char name[XP_ALIAS];
+	unsigned char pub[32];
+	uint16_t port;
+	unsigned char token[32], challenge[16]; /* Git rendezvous grant and request binding. */
+	int reverse_fd;
+	char **paths;
+	size_t nr_paths;
+	int single_file; /* Git catalog with one file for one device. */
+	char local[64]; /* Private address candidate, same observed egress only. */
+	char address[64]; /* Observed by the hub. Reachability is not implied. */
+};
+
+/* A list is a snapshot, excludes self and may be empty. An offer blocks
+ * until paired or its lease expires. Successful offer/dial return a raw,
+ * connected stream: the callers still authenticate the end-to-end peer. */
+/* Only the domain-separated admission verifier is needed by a running hub.
+ * Group authorization at the data endpoint uses the original group token. */
+void xh_admission(const unsigned char group_token[32], unsigned char verifier[32]);
+int xh_list(const struct xh_config *, struct xh_node out[XP_MAX_PEERS], size_t *count);
+int xh_online(const struct xh_config *, const char *name);
+int xh_offer(const struct xh_config *, const char *name, uint16_t port);
+int xh_dial(const struct xh_config *, const unsigned char target[32]);
+int xh_run(const char *listen, const unsigned char server_secret[32],
+	   const unsigned char verifier[32], const unsigned char workspace[16]);
+
+#endif
diff --git a/xfile/xfinvite.c b/xfile/xfinvite.c
new file mode 100644
index 0000000000..4a9b7500a3
--- /dev/null
+++ b/xfile/xfinvite.c
@@ -0,0 +1,486 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* An invitation requires either two matching, independently confirmed
+ * session fingerprints or a one-time 128-bit bearer code. Both modes prove
+ * possession of both static keys with Noise before authorizing content. */
+#include "git-compat-util.h"
+#include "strbuf.h"
+#include "compat/terminal.h"
+#include "xfinvite.h"
+#include "xflan.h"
+#include "xfrelay.h"
+#include <arpa/inet.h>
+#include <poll.h>
+#include <sys/socket.h>
+#include <termios.h>
+
+#define XI_WINDOW_MS 300000
+#define XI_IO_MS 8000
+#define XI_ACK_MS 60000
+#define XI_CONFIRM_MS 90000
+#define XI_TRIES 16
+#define XI_NONCE 16
+
+/* Encrypted fixed-width introductions, in network byte order. */
+struct introduction {
+	unsigned char origin[32], pub[32];
+	char alias[XP_ALIAS];
+};
+struct owner_intro {
+	struct introduction id;
+	unsigned char workspace[16], port[2];
+};
+
+static int expired(int64_t deadline)
+{
+	int64_t now = xp_monotonic_ms();
+	return now < 0 || now >= deadline;
+}
+
+static int socket_setup(int fd)
+{
+#ifdef SO_NOSIGPIPE
+	int yes = 1;
+	if (setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &yes, sizeof(yes)))
+		return -1;
+#endif
+	return fcntl(fd, F_SETFD, FD_CLOEXEC);
+}
+
+/* Distinct keys for the two directions, each used for a single AEAD
+ * record. The salt includes independently random challenges from both ends. */
+static int code_keys(int fd, int client, const unsigned char token[16],
+			     unsigned char keys[64], int64_t deadline)
+{
+	static const char label[] = "git-xfile/4 invitation introductions";
+	unsigned char salt[2 * XI_NONCE];
+	if ((client && xf_random(salt, XI_NONCE)) ||
+	    xp_pair_io(fd, salt, XI_NONCE, client, deadline))
+		return 6;
+	if ((!client && xf_random(salt + XI_NONCE, XI_NONCE)) ||
+	    xp_pair_io(fd, salt + XI_NONCE, XI_NONCE, !client, deadline) ||
+	    xf_hkdf(salt, sizeof(salt), token, 16, label, sizeof(label) - 1, keys, 64))
+		return 6;
+	return 0;
+}
+
+/* Ephemeral introductions in comparison mode conceal permanent identities
+ * from passive observers. They are provisional until BOTH users compare
+ * the later Noise session over their independent trusted channel. */
+static int compare_keys(int fd, int client, unsigned char keys[64], int64_t deadline)
+{
+	static const char label[] = "git-xfile/4 comparison introductions";
+	unsigned char secret[32], shared[32], pubs[64];
+	unsigned char *mine = pubs + (client ? 0 : 32);
+	int rc = 6;
+
+	if (xf_random(secret, sizeof(secret)))
+		goto out;
+	xf_public(mine, secret);
+	if (xp_pair_io(fd, pubs, 32, client, deadline) ||
+	    xp_pair_io(fd, pubs + 32, 32, !client, deadline) ||
+	    xf_x25519(shared, secret, pubs + (client ? 32 : 0)) ||
+	    xf_hkdf(pubs, sizeof(pubs), shared, 32, label, sizeof(label) - 1, keys, 64))
+		goto out;
+	rc = 0;
+out:
+	xf_wipe(secret, sizeof(secret));
+	xf_wipe(shared, sizeof(shared));
+	return rc;
+}
+
+static int introduction_keys(int fd, int client, int compare, const unsigned char token[16],
+			     unsigned char keys[64], int64_t deadline)
+{
+	unsigned char magic[4] = { 'X', 'I', '4', 'C' };
+	if (compare)
+		magic[3] = 'S';
+	/* Server dispatch already consumed the four-byte preface. */
+	if (client && xp_pair_io(fd, magic, sizeof(magic), 1, deadline))
+		return 6;
+	return compare ? compare_keys(fd, client, keys, deadline) :
+			 code_keys(fd, client, token, keys, deadline);
+}
+
+static int introduction_io(int fd, int send_record, const unsigned char key[32],
+			   void *clear, size_t n, int64_t deadline)
+{
+	unsigned char nonce[12] = { 0 }, wire[sizeof(struct owner_intro) + 16];
+	if (n > sizeof(wire) - 16)
+		return 6;
+	if (send_record && xf_seal(key, nonce, NULL, 0, clear, n, wire, wire + n))
+		return 6;
+	if (xp_pair_io(fd, wire, n + 16, send_record, deadline))
+		return 6;
+	if (!send_record && xf_open(key, nonce, NULL, 0, wire, n, wire + n, clear))
+		return 6;
+	return 0;
+}
+
+/* Bind both identities, the complete introductions and their roles to the
+ * two Noise transport keys. A forwarding endpoint cannot change the
+ * fingerprint; a terminating intermediary creates two different sessions. */
+static void comparison_string(const struct xp_session *s, int client,
+			      const struct introduction *id, const struct owner_intro *owner,
+			      char out[30])
+{
+	static const char label[] = "git-xfile/4 bilateral session verification";
+	struct xf_sha256_ctx hash;
+	unsigned char digest[32];
+	char hex[25];
+	unsigned i;
+	xf_sha256_init(&hash);
+	xf_sha256_update(&hash, label, sizeof(label) - 1);
+	xf_sha256_update(&hash, client ? s->send_key : s->recv_key, 32);
+	xf_sha256_update(&hash, client ? s->recv_key : s->send_key, 32);
+	xf_sha256_update(&hash, id, sizeof(*id));
+	xf_sha256_update(&hash, owner, sizeof(*owner));
+	xf_sha256_final(&hash, digest);
+	xp_hex(digest, 12, hex);
+	for (i = 0; i < 6; i++) {
+		memcpy(out + i * 5, hex + i * 4, 4);
+		out[i * 5 + 4] = i == 5 ? 0 : '-';
+	}
+	xf_wipe(&hash, sizeof(hash));
+	xf_wipe(digest, sizeof(digest));
+}
+
+/* Read the user's own TTY and the authenticated peer in either order.
+ * A peer refusal interrupts the local prompt and EOF never implies consent. */
+static int confirm_comparison(struct xp_session *s, int client,
+			      const struct introduction *id, const struct owner_intro *owner,
+			      int64_t end)
+{
+	struct pollfd pf[2];
+	char fingerprint[30], line[8];
+	size_t n;
+	int tty, local = 0, remote = 0, rc = 5;
+	int64_t now = xp_monotonic_ms();
+	if (now < 0)
+		return 7;
+	s->deadline_ms = now + XI_CONFIRM_MS;
+	if (end && end < s->deadline_ms)
+		s->deadline_ms = end;
+	if (!isatty(STDIN_FILENO) || (tty = open("/dev/tty", O_RDWR | O_NONBLOCK | O_CLOEXEC)) < 0)
+		return 5;
+	/* Discard input left over from an earlier, refused attempt. */
+	if (tcflush(tty, TCIFLUSH))
+		goto out;
+	comparison_string(s, client, id, owner, fingerprint);
+	if (dprintf(tty, "Device: %s\nVerification fingerprint: %s\n"
+		    "Compare both devices. Type yes to pair (Enter cancels): ",
+		    client ? owner->id.alias : id->alias, fingerprint) < 0)
+		goto out;
+	pf[0].events = pf[1].events = POLLIN;
+	while (!local || !remote) {
+		unsigned char verdict;
+		ssize_t nr;
+		int ready;
+		now = xp_monotonic_ms();
+		if (now < 0 || now >= s->deadline_ms)
+			goto out;
+		pf[0].fd = local ? -1 : tty;
+		pf[1].fd = remote ? -1 : s->fd;
+		ready = poll(pf, ARRAY_SIZE(pf), (int)(s->deadline_ms - now));
+		if (ready < 0 && errno == EINTR)
+			continue;
+		if (ready <= 0)
+			goto out;
+		if (pf[1].revents) {
+			if (xp_recv(s, &verdict, 1, &n) || n != 1 || verdict != 'Y')
+				goto out;
+			remote = 1;
+		}
+		if (pf[0].revents) {
+			nr = read(tty, line, sizeof(line));
+			if (nr < 0 && (errno == EAGAIN || errno == EINTR))
+				continue;
+			if (nr != 4 || memcmp(line, "yes\n", 4))
+				goto out;
+			if (xp_send(s, "Y", 1))
+				goto out;
+			local = 1;
+		}
+	}
+	rc = 0;
+out:
+	if (rc) {
+		(void)xp_send(s, "N", 1);
+		(void)dprintf(tty, "\nPairing cancelled.\n");
+	}
+	close(tty);
+	return rc;
+}
+
+struct invitation {
+	struct owner_intro intro;
+	unsigned char secret[32], token[16];
+};
+
+/* `used` is set BEFORE invoking a callback which may have persistent effects.
+ * In particular a lost ACK never makes the same bearer code usable again. */
+static int serve_invitation(int fd, const struct invitation *o, xi_accept_fn save,
+			    void *data, int64_t deadline, int64_t end, int compare, int *used)
+{
+	struct introduction id;
+	struct owner_intro intro = o->intro;
+	struct xp_session s;
+	struct xp_node peer = { 0 };
+	unsigned char keys[64], confirm, result;
+	size_t n;
+	int rc = 6;
+	if (introduction_keys(fd, 0, compare, o->token, keys, deadline) ||
+	    introduction_io(fd, 0, keys, &id, sizeof(id), deadline) ||
+	    !xi_alias_ok(id.alias) || !strcmp(id.alias, intro.id.alias) ||
+	    memcmp(id.origin, intro.id.origin, 32) || !memcmp(id.pub, intro.id.pub, 32) ||
+	    introduction_io(fd, 1, keys + 32, &intro, sizeof(intro), deadline) ||
+	    xp_handshake_until(&s, fd, 0, o->secret, NULL, intro.workspace, deadline) ||
+	    memcmp(s.remote, id.pub, 32) || expired(deadline))
+		goto out;
+	if (compare) {
+		rc = confirm_comparison(&s, 0, &id, &intro, end);
+		if (rc)
+			goto out;
+		s.deadline_ms = xp_monotonic_ms() + XI_IO_MS;
+		if (s.deadline_ms > end)
+			s.deadline_ms = end;
+	}
+	/* The receiver checks its project pin before we make the grant. */
+	rc = 6;
+	if (xp_recv(&s, &confirm, 1, &n) || n != 1 || expired(s.deadline_ms))
+		goto out;
+	if (confirm != 'Y') {
+		rc = confirm == 'N' ? 5 : 6;
+		goto out;
+	}
+	memcpy(peer.pub, s.remote, sizeof(peer.pub));
+	memcpy(peer.alias, id.alias, strlen(id.alias) + 1);
+	memcpy(peer.endpoint, "receive:only", sizeof("receive:only"));
+	*used = 1;
+	rc = save(intro.workspace, &peer, data);
+	result = (unsigned char)(rc >= 0 && rc <= 8 ? rc : 7);
+	/* Filesystem locks and a durable ACL transaction may take longer than
+	 * the network handshake. Once committed, never reuse the invitation. */
+	s.deadline_ms = xp_monotonic_ms() + XI_IO_MS;
+	(void)xp_send(&s, &result, 1);
+out:
+	xf_wipe(&s, sizeof(s));
+	xf_wipe(keys, sizeof(keys));
+	return rc;
+}
+
+static int show_code(const unsigned char token[16])
+{
+	char code[33];
+	FILE *tty;
+	int rc;
+	if (!isatty(STDIN_FILENO) || !(tty = fopen("/dev/tty", "w")))
+		return 5;
+	xp_hex(token, 16, code);
+	rc = fprintf(tty, "Invitation code: %s\nValid for five minutes and one device. "
+		     "Give this code only to the intended recipient.\n", code) < 0 ? 7 : 0;
+	if (fclose(tty))
+		rc = 7;
+	xf_wipe(code, sizeof(code));
+	return rc;
+}
+
+int xi_offer(const char *requested, unsigned invite_port, unsigned data_port,
+	     const char *alias, const unsigned char workspace[16],
+	     const unsigned char origin[32], int compare, xi_accept_fn save, void *data)
+{
+	struct invitation o = { 0 };
+	char iface[16], ep[64];
+	struct pollfd fds[2];
+	int rc, used = 0, listener = -1, discovery = -1;
+	int64_t end, probe_period = 0;
+	unsigned attempts = 0, probes = 0;
+	int multicast = !requested || strcmp(requested, "none");
+	if (!alias || !xi_alias_ok(alias) || !invite_port || invite_port > 65535 ||
+	    !data_port || data_port > 65535 || data_port == invite_port ||
+	    !save || (multicast && xi_interface(requested, iface)))
+		return 2;
+	if (!isatty(STDIN_FILENO))
+		return 5;
+	rc = xp_load_secret(o.secret);
+	if (rc)
+		goto out;
+	memcpy(o.intro.id.alias, alias, strlen(alias) + 1);
+	memcpy(o.intro.id.origin, origin, 32);
+	memcpy(o.intro.workspace, workspace, 16);
+	o.intro.port[0] = (unsigned char)(data_port >> 8);
+	o.intro.port[1] = (unsigned char)data_port;
+	xf_public(o.intro.id.pub, o.secret);
+	rc = 7;
+	if (!compare && xf_random(o.token, sizeof(o.token)))
+		goto out;
+	snprintf(ep, sizeof(ep), "tcp:0.0.0.0:%u", invite_port);
+	listener = xp_socket_open(ep, 1);
+	if (listener < 0)
+		goto out;
+	if (multicast)
+		discovery = xi_lan_open(iface);
+	if (multicast && discovery < 0)
+		fprintf(stderr, "xfile: multicast unavailable; use the invitation TCP endpoint\n");
+	if (compare) {
+		fprintf(stderr, "Invitation open for comparison.\n");
+		rc = 0;
+	} else
+		rc = show_code(o.token);
+	if (rc)
+		goto out;
+	fds[0].fd = listener;
+	fds[1].fd = discovery;
+	fds[0].events = fds[1].events = POLLIN;
+	end = xp_monotonic_ms();
+	rc = 5;
+	if (end < 0)
+		goto out;
+	end += XI_WINDOW_MS;
+	while (!used && attempts < XI_TRIES) {
+		int64_t now = xp_monotonic_ms(), deadline;
+		unsigned char magic[4];
+		int fd, ready;
+		if (now < 0 || now >= end)
+			break;
+		ready = poll(fds, ARRAY_SIZE(fds), (int)(end - now));
+		if (ready < 0 && errno == EINTR)
+			continue;
+		if (ready <= 0 || (fds[0].revents & (POLLERR | POLLNVAL | POLLHUP)))
+			break;
+		if (fds[1].revents & POLLIN)
+			xi_lan_answer(discovery, iface, origin, alias, invite_port);
+		if (!(fds[0].revents & POLLIN))
+			continue;
+		fd = accept(listener, NULL, NULL);
+		if (fd < 0)
+			continue;
+		now = xp_monotonic_ms();
+		deadline = now + 200;
+		if (deadline > end)
+			deadline = end;
+		if (now >= 0 && !socket_setup(fd) &&
+		    !xp_pair_io(fd, magic, sizeof(magic), 0, deadline)) {
+			if (!memcmp(magic, "XI4P", 4)) {
+				if (now - probe_period >= 1000 || !probe_period) {
+					probes = 0;
+					probe_period = now;
+				}
+				if (probes < 16) {
+					probes++;
+					xi_probe_reply(fd, origin, alias, deadline);
+				}
+			} else {
+				attempts++;
+				deadline = now + XI_IO_MS;
+				if (!memcmp(magic, compare ? "XI4S" : "XI4C", 4))
+					rc = serve_invitation(fd, &o, save, data,
+							      deadline < end ? deadline : end,
+							      end, compare, &used);
+			}
+		}
+		close(fd);
+	}
+out:
+	if (discovery >= 0)
+		close(discovery);
+	if (listener >= 0)
+		close(listener);
+	xf_wipe(&o, sizeof(o));
+	return rc;
+}
+
+static int enter_code(unsigned char token[16])
+{
+	char *text;
+	int rc;
+	if (!isatty(STDIN_FILENO))
+		return 5;
+	text = git_terminal_prompt("Invitation code (Enter to cancel): ", 0);
+	if (!text || !*text)
+		return 5;
+	rc = xp_decode_hex(text, token, 16) ? 2 : 0;
+	xf_wipe(text, strlen(text));
+	return rc;
+}
+
+int xi_join(const char *endpoint, const char *alias, const unsigned char origin[32],
+	    int compare, xi_accept_fn check, xi_accept_fn save, void *data)
+{
+	struct introduction id = { 0 };
+	struct owner_intro owner;
+	struct xp_session s;
+	struct xp_node peer = { 0 };
+	struct in_addr address;
+	unsigned char secret[32], token[16], keys[64], response;
+	char host[16], invite_port[6];
+	unsigned port;
+	int64_t deadline;
+	int rc, fd = -1;
+	size_t n;
+	if (!endpoint || !alias || !xi_alias_ok(alias) || !check || !save ||
+	    xp_endpoint(endpoint, host, sizeof(host), invite_port) != 0 ||
+	    inet_pton(AF_INET, host, &address) != 1 ||
+	    !address.s_addr || ntohl(address.s_addr) >= 0xe0000000U)
+		return 2;
+	rc = compare ? 0 : enter_code(token);
+	if (rc)
+		goto out;
+	rc = xp_load_secret(secret);
+	if (rc)
+		goto out;
+	fd = xp_socket_open(endpoint, 0);
+	rc = 5;
+	if (fd < 0)
+		goto out;
+	memcpy(id.alias, alias, strlen(alias) + 1);
+	memcpy(id.origin, origin, 32);
+	xf_public(id.pub, secret);
+	rc = 6;
+	deadline = xp_monotonic_ms();
+	if (deadline < 0)
+		goto out;
+	deadline += XI_IO_MS;
+	if (introduction_keys(fd, 1, compare, token, keys, deadline) ||
+	    introduction_io(fd, 1, keys, &id, sizeof(id), deadline) ||
+	    introduction_io(fd, 0, keys + 32, &owner, sizeof(owner), deadline) ||
+	    memcmp(owner.id.origin, origin, 32) || !xi_alias_ok(owner.id.alias) ||
+	    !strcmp(owner.id.alias, alias) || !memcmp(owner.id.pub, id.pub, 32))
+		goto out;
+	port = ((unsigned)owner.port[0] << 8) | owner.port[1];
+	if (!port || xp_handshake_until(&s, fd, 1, secret, owner.id.pub, owner.workspace, deadline))
+		goto out;
+	if (compare) {
+		rc = confirm_comparison(&s, 1, &id, &owner, 0);
+		if (rc)
+			goto out;
+		rc = 6;
+	}
+	memcpy(peer.pub, owner.id.pub, 32);
+	memcpy(peer.alias, owner.id.alias, strlen(owner.id.alias) + 1);
+	snprintf(peer.endpoint, sizeof(peer.endpoint), "tcp:%s:%u", host, port);
+	s.deadline_ms = xp_monotonic_ms() + XI_IO_MS;
+	rc = check(owner.workspace, &peer, data);
+	if (rc) {
+		(void)xp_send(&s, "N", 1);
+		goto out;
+	}
+	rc = 6;
+	if (xp_send(&s, "Y", 1))
+		goto out;
+	s.deadline_ms = xp_monotonic_ms() + XI_ACK_MS;
+	if (xp_recv(&s, &response, 1, &n) || n != 1)
+		goto out;
+	if (response) {
+		rc = response <= 8 ? response : 6;
+		goto out;
+	}
+	rc = save(owner.workspace, &peer, data);
+out:
+	if (fd >= 0)
+		close(fd);
+	xf_wipe(secret, sizeof(secret));
+	xf_wipe(token, sizeof(token));
+	xf_wipe(keys, sizeof(keys));
+	xf_wipe(&s, sizeof(s));
+	return rc;
+}
diff --git a/xfile/xfinvite.h b/xfile/xfinvite.h
new file mode 100644
index 0000000000..849c314fa3
--- /dev/null
+++ b/xfile/xfinvite.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_INVITE_H
+#define XF_INVITE_H
+
+#include "xfpeer_int.h"
+
+#define XI_MAX 12
+#define XI_DEFAULT_INVITE_PORT 47361
+struct xi_candidate {
+	char name[XP_ALIAS], endpoint[64];
+};
+typedef int (*xi_accept_fn)(const unsigned char workspace[16],
+			    const struct xp_node *remote, void *data);
+
+/* Discovery labels and address hints are untrusted until xi_join succeeds. */
+size_t xi_discover(const char *iface, const unsigned char origin[32],
+		   struct xi_candidate out[XI_MAX]);
+int xi_offer(const char *iface, unsigned invite_port, unsigned data_port,
+	     const char *alias, const unsigned char workspace[16],
+	     const unsigned char origin[32], int compare, xi_accept_fn save, void *data);
+int xi_join(const char *endpoint, const char *alias, const unsigned char origin[32],
+	    int compare, xi_accept_fn check, xi_accept_fn save, void *data);
+#endif
diff --git a/xfile/xfkeychain.c b/xfile/xfkeychain.c
new file mode 100644
index 0000000000..e01f394126
--- /dev/null
+++ b/xfile/xfkeychain.c
@@ -0,0 +1,116 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "xfkeychain.h"
+
+#ifdef __APPLE__
+#include <CoreFoundation/CoreFoundation.h>
+#include <Security/SecBase.h>
+#include <Security/SecItem.h>
+#include <stdio.h>
+#include <string.h>
+
+/* Standard user-context command-line Git targets the macOS file-based
+ * keychain. This uses neither a shared access group nor iCloud sync. */
+static CFMutableDictionaryRef item_query(const char *account)
+{
+	CFStringRef account_name;
+	CFMutableDictionaryRef query;
+
+	account_name = CFStringCreateWithCString(kCFAllocatorDefault, account,
+						kCFStringEncodingASCII);
+	if (!account_name)
+		return NULL;
+	query = CFDictionaryCreateMutable(kCFAllocatorDefault, 0,
+					  &kCFTypeDictionaryKeyCallBacks,
+					  &kCFTypeDictionaryValueCallBacks);
+	if (query) {
+		CFDictionarySetValue(query, kSecClass, kSecClassGenericPassword);
+		CFDictionarySetValue(query, kSecAttrService, CFSTR("org.git-scm.xfile.wrap.v1"));
+		CFDictionarySetValue(query, kSecAttrAccount, account_name);
+	}
+	CFRelease(account_name);
+	return query;
+}
+
+int xk_supported(void)
+{
+	return 1;
+}
+
+static void keychain_error(const char *operation, OSStatus status)
+{
+	fprintf(stderr, "xfile: macOS Keychain could not %s the device wrapping key (OSStatus %ld). "
+		"Check the current user's default keychain and Git's access to it.\n",
+		operation, (long)status);
+}
+
+enum xk_result xk_read(const char *account, unsigned char key[32])
+{
+	CFMutableDictionaryRef query = item_query(account);
+	CFTypeRef object = NULL;
+	OSStatus status;
+	enum xk_result result = XK_DENIED;
+
+	if (!query)
+		return result;
+	CFDictionarySetValue(query, kSecReturnData, kCFBooleanTrue);
+	CFDictionarySetValue(query, kSecMatchLimit, kSecMatchLimitOne);
+	status = SecItemCopyMatching(query, &object);
+	if (status == errSecItemNotFound)
+		result = XK_ABSENT;
+	else if (status == errSecSuccess && object &&
+		 CFGetTypeID(object) == CFDataGetTypeID() &&
+		 CFDataGetLength((CFDataRef)object) == 32) {
+		CFDataGetBytes((CFDataRef)object, CFRangeMake(0, 32), key);
+		result = XK_OK;
+	} else if (status != errSecSuccess)
+		keychain_error("read", status);
+	else
+		fputs("xfile: the XFile Keychain item has an invalid format.\n", stderr);
+	if (object)
+		CFRelease(object);
+	CFRelease(query);
+	return result;
+}
+
+enum xk_result xk_add(const char *account, const unsigned char key[32])
+{
+	CFMutableDictionaryRef query = item_query(account);
+	CFDataRef value;
+	OSStatus status;
+
+	if (!query)
+		return XK_DENIED;
+	value = CFDataCreateWithBytesNoCopy(kCFAllocatorDefault, key, 32, kCFAllocatorNull);
+	if (!value) {
+		CFRelease(query);
+		return XK_DENIED;
+	}
+	CFDictionarySetValue(query, kSecAttrLabel, CFSTR("Git XFile device wrapping key"));
+	CFDictionarySetValue(query, kSecValueData, value);
+	status = SecItemAdd(query, NULL);
+	CFRelease(query);
+	CFRelease(value);
+	if (status == errSecDuplicateItem)
+		return XK_DUPLICATE;
+	if (status != errSecSuccess)
+		keychain_error("create", status);
+	return status == errSecSuccess ? XK_OK : XK_DENIED;
+}
+#else
+int xk_supported(void)
+{
+	return 0;
+}
+enum xk_result xk_read(const char *account, unsigned char key[32])
+{
+	(void)account;
+	(void)key;
+	return XK_DENIED;
+}
+enum xk_result xk_add(const char *account, const unsigned char key[32])
+{
+	(void)account;
+	(void)key;
+	return XK_DENIED;
+}
+#endif
diff --git a/xfile/xfkeychain.h b/xfile/xfkeychain.h
new file mode 100644
index 0000000000..ac3e7c9cb4
--- /dev/null
+++ b/xfile/xfkeychain.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_KEYCHAIN_H
+#define XF_KEYCHAIN_H
+
+enum xk_result {
+	XK_OK,
+	XK_ABSENT,
+	XK_DUPLICATE,
+	XK_DENIED,
+};
+
+int xk_supported(void);
+enum xk_result xk_read(const char *account, unsigned char key[32]);
+enum xk_result xk_add(const char *account, const unsigned char key[32]);
+
+/* Explicit enrollment from an existing owner-controlled recovery file. */
+int xp_keychain_import(void);
+
+#endif
diff --git a/xfile/xflan.c b/xfile/xflan.c
new file mode 100644
index 0000000000..2ba507c37b
--- /dev/null
+++ b/xfile/xflan.c
@@ -0,0 +1,526 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Optional scoped multicast discovery. Responses carry no identities. The
+ * authenticated session, never a UDP advert, associates a route with a peer. */
+#ifndef _DEFAULT_SOURCE
+# define _DEFAULT_SOURCE
+#endif
+#ifndef _POSIX_C_SOURCE
+# define _POSIX_C_SOURCE 200809L
+#endif
+#include "xflan.h"
+#include "xfinvite.h"
+#include "xfrelay.h"
+#include <arpa/inet.h>
+#include <netinet/in.h>
+#include <sys/socket.h>
+#include <sys/time.h>
+#include <ifaddrs.h>
+#include <net/if.h>
+#include <poll.h>
+#include <fcntl.h>
+#include <errno.h>
+#include <time.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#define DISC_GROUP "239.255.43.71"
+#define DISC_PORT  42319
+#define DISC_MAX   12
+#define DISC_WIRE  20
+static void addr4(struct sockaddr_in *a, struct in_addr ip, unsigned port)
+{
+	memset(a, 0, sizeof(*a));
+	a->sin_family = AF_INET;
+	a->sin_addr = ip;
+	a->sin_port = htons((uint16_t)port);
+}
+static int interface_mask(struct in_addr ip, uint32_t *mask)
+{
+	struct ifaddrs *all = NULL, *i;
+	int rc = -1;
+	/* Loopback has a fixed mask and does not require interface enumeration,
+	 * which can be prohibited in a restricted network namespace. */
+	if ((ntohl(ip.s_addr) >> 24) == 127) {
+		*mask = htonl(0xff000000U);
+		return 0;
+	}
+	if (getifaddrs(&all))
+		return -1;
+	for (i = all; i; i = i->ifa_next) {
+		struct sockaddr_in *a = (struct sockaddr_in *)i->ifa_addr;
+		struct sockaddr_in *m = (struct sockaddr_in *)i->ifa_netmask;
+		if (a && m && a->sin_family == AF_INET && ip.s_addr == a->sin_addr.s_addr) {
+			*mask = m->sin_addr.s_addr;
+			rc = 0;
+			break;
+		}
+	}
+	freeifaddrs(all);
+	return rc;
+}
+/* Reject off-link and non-unicast addresses, including a reflected source. */
+static int on_link(const struct sockaddr_in *src, struct in_addr ip, uint32_t mask)
+{
+	uint32_t host = ntohl(src->sin_addr.s_addr);
+	return src->sin_family == AF_INET && host && host < 0xe0000000U &&
+	       !((src->sin_addr.s_addr ^ ip.s_addr) & mask);
+}
+static int udp_fd(void)
+{
+	unsigned char ttl = 1;
+	int unicast_ttl = 1, fd = socket(AF_INET, SOCK_DGRAM, 0);
+	if (fd >= 0 && (fcntl(fd, F_SETFD, FD_CLOEXEC) ||
+			setsockopt(fd, IPPROTO_IP, IP_MULTICAST_TTL, &ttl, sizeof(ttl)) ||
+			setsockopt(fd, IPPROTO_IP, IP_TTL, &unicast_ttl, sizeof(unicast_ttl)))) {
+		close(fd);
+		return -1;
+	}
+	return fd;
+}
+static int multicast_open(const char *iface, unsigned short port)
+{
+	int one = 1, fd;
+	struct ip_mreq membership;
+	struct sockaddr_in bindaddr;
+	struct in_addr any;
+	uint32_t mask;
+	if (inet_pton(AF_INET, iface, &membership.imr_interface) != 1 ||
+	    interface_mask(membership.imr_interface, &mask))
+		return -1;
+	inet_pton(AF_INET, DISC_GROUP, &membership.imr_multiaddr);
+	fd = udp_fd();
+	if (fd < 0)
+		return -1;
+	any.s_addr = htonl(INADDR_ANY);
+	addr4(&bindaddr, any, port);
+#if defined(SO_REUSEPORT)
+	if (setsockopt(fd, SOL_SOCKET, SO_REUSEPORT, &one, sizeof(one))) {
+		close(fd);
+		return -1;
+	}
+#endif
+	if (setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one)) ||
+	    bind(fd, (struct sockaddr *)&bindaddr, sizeof(bindaddr)) ||
+	    setsockopt(fd, IPPROTO_IP, IP_ADD_MEMBERSHIP, &membership, sizeof(membership))) {
+		close(fd);
+		return -1;
+	}
+	return fd;
+}
+int xp_lan_open(const struct xp_profile *p)
+{
+	return multicast_open(p->discovery, DISC_PORT);
+}
+static void answer(int fd, const struct xp_profile *p)
+{
+	struct sockaddr_in src;
+	struct in_addr ip;
+	unsigned char msg[DISC_WIRE + 1];
+	char host[XP_ENDPOINT], port[6];
+	socklen_t len = sizeof(src);
+	uint32_t mask;
+	ssize_t n = recvfrom(fd, msg, sizeof(msg), 0, (struct sockaddr *)&src, &len);
+	unsigned long value;
+	if (n != DISC_WIRE || memcmp(msg, "XF\3Q", 4) || msg[18] || msg[19] ||
+	    !src.sin_port || inet_pton(AF_INET, p->discovery, &ip) != 1 ||
+	    interface_mask(ip, &mask) || !on_link(&src, ip, mask) ||
+	    xp_endpoint(p->listen, host, sizeof(host), port) != 0)
+		return;
+	value = strtoul(port, NULL, 10);
+	msg[3] = 'A';
+	msg[18] = (unsigned char)(value >> 8);
+	msg[19] = (unsigned char)value;
+	(void)sendto(fd, msg, DISC_WIRE, 0, (struct sockaddr *)&src, len);
+}
+int xp_lan_accept(int fd, int discovery, const struct xp_profile *p)
+{
+	struct pollfd fds[2] = { { fd, POLLIN, 0 }, { discovery, POLLIN, 0 } };
+	if (discovery < 0)
+		return accept(fd, NULL, NULL);
+	for (;;) {
+		int n = poll(fds, 2, -1);
+		if (n < 0)
+			return -1;
+		if (fds[0].revents & POLLIN)
+			return accept(fd, NULL, NULL);
+		if ((fds[0].revents | fds[1].revents) & (POLLERR | POLLHUP | POLLNVAL)) {
+			errno = EIO;
+			return -1;
+		}
+		if (fds[1].revents & POLLIN)
+			answer(discovery, p);
+	}
+}
+static long long milliseconds(void)
+{
+	struct timespec ts;
+	if (clock_gettime(CLOCK_MONOTONIC, &ts))
+		return 0;
+	return (long long)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
+}
+static size_t routes(const char *interface, char out[DISC_MAX][64])
+{
+	struct in_addr group, ip;
+	struct sockaddr_in dst, src;
+	unsigned char query[DISC_WIRE] = { 'X', 'F', 3, 'Q' }, reply[DISC_WIRE + 1];
+	uint32_t mask;
+	int fd;
+	size_t count = 0;
+	long long end;
+	if (inet_pton(AF_INET, interface, &ip) != 1 || interface_mask(ip, &mask) ||
+	    xf_random(query + 4, 14))
+		return 0;
+	fd = udp_fd();
+	if (fd < 0)
+		return 0;
+	addr4(&src, ip, 0);
+	inet_pton(AF_INET, DISC_GROUP, &group);
+	addr4(&dst, group, DISC_PORT);
+	if (bind(fd, (struct sockaddr *)&src, sizeof(src)) ||
+	    setsockopt(fd, IPPROTO_IP, IP_MULTICAST_IF, &ip, sizeof(ip)) ||
+	    sendto(fd, query, sizeof(query), 0, (struct sockaddr *)&dst, sizeof(dst)) != DISC_WIRE)
+		goto out;
+	end = milliseconds() + 420;
+	while (count < DISC_MAX) {
+		struct pollfd pf = { fd, POLLIN, 0 };
+		long long remaining = end - milliseconds();
+		socklen_t len = sizeof(src);
+		ssize_t n;
+		unsigned port;
+		size_t i;
+		char addr[16], endpoint[64];
+		if (remaining <= 0 || poll(&pf, 1, (int)remaining) <= 0)
+			break;
+		n = recvfrom(fd, reply, sizeof(reply), 0, (struct sockaddr *)&src, &len);
+		if (n != DISC_WIRE || memcmp(reply, "XF\3A", 4) || memcmp(query + 4, reply + 4, 14) ||
+		    ntohs(src.sin_port) != DISC_PORT || !on_link(&src, ip, mask) ||
+		    !inet_ntop(AF_INET, &src.sin_addr, addr, sizeof(addr)))
+			continue;
+		port = ((unsigned)reply[18] << 8) | reply[19];
+		if (!port)
+			continue;
+		snprintf(endpoint, sizeof(endpoint), "tcp:%s:%u", addr, port);
+		for (i = 0; i < count; i++)
+			if (!strcmp(out[i], endpoint))
+				break;
+		if (i == count) {
+			memcpy(out[count], endpoint, strlen(endpoint) + 1);
+			count++;
+		}
+	}
+out:
+	close(fd);
+	return count;
+}
+void xp_lan_resolve(struct xp_profile *p, const unsigned char sk[32])
+{
+	char eps[DISC_MAX][64];
+	size_t i, j, count;
+	long long deadline;
+	if (!p->discovery[0])
+		return;
+	for (i = 0; i < p->count; i++)
+		if (!strcmp(p->nodes[i].endpoint, "lan:auto"))
+			break;
+	if (i == p->count)
+		return;
+	count = routes(p->discovery, eps);
+	deadline = milliseconds() + 4500;
+	for (; i < p->count && milliseconds() < deadline; i++) {
+		if (strcmp(p->nodes[i].endpoint, "lan:auto"))
+			continue;
+		for (j = 0; j < count && milliseconds() < deadline; j++) {
+			struct xp_session s;
+			int fd = xp_socket_open(eps[j], 0), rc;
+			struct timeval timeout = { 0, 500000 };
+			if (fd < 0)
+				continue;
+			setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, sizeof(timeout));
+			setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, sizeof(timeout));
+			rc = xp_handshake(&s, fd, 1, sk, p->nodes[i].pub, p->workspace);
+			xf_wipe(&s, sizeof(s));
+			close(fd);
+			if (!rc) {
+				memcpy(p->nodes[i].endpoint, eps[j], strlen(eps[j]) + 1);
+				break;
+			}
+		}
+	}
+}
+
+/* An offer exists only for its foreground invitation window. Queries are
+ * project-independent. A reply carries a nonce-bound public origin filter,
+ * never a URL, file name, workspace ID or credential. A guessable origin
+ * can be recognized by a LAN observer; it is not used for authentication. */
+#define INV_DISC_PORT 42320
+#define LABEL_AT 22
+#define FILTER_AT (LABEL_AT + XP_ALIAS)
+#define INV_PACKET (FILTER_AT + 32)
+
+int xi_interface(const char *requested, char out[16])
+{
+	struct ifaddrs *all = NULL, *i;
+	struct in_addr addr;
+	uint32_t mask;
+	if (requested) {
+		if (inet_pton(AF_INET, requested, &addr) != 1 ||
+		    !addr.s_addr || interface_mask(addr, &mask))
+			return 2;
+		return inet_ntop(AF_INET, &addr, out, 16) ? 0 : 2;
+	}
+	if (!getifaddrs(&all)) {
+		for (i = all; i; i = i->ifa_next) {
+			const struct sockaddr_in *a = (const struct sockaddr_in *)i->ifa_addr;
+			if (!(i->ifa_flags & IFF_UP) || !(i->ifa_flags & IFF_MULTICAST) ||
+			    (i->ifa_flags & IFF_LOOPBACK) || !a || a->sin_family != AF_INET)
+				continue;
+			if (inet_ntop(AF_INET, &a->sin_addr, out, 16)) {
+				freeifaddrs(all);
+				return 0;
+			}
+		}
+		freeifaddrs(all);
+	}
+	memcpy(out, "127.0.0.1", sizeof("127.0.0.1"));
+	return 0;
+}
+
+int xi_lan_open(const char *iface)
+{
+	return multicast_open(iface, INV_DISC_PORT);
+}
+
+int xi_alias_ok(const char alias[XP_ALIAS])
+{
+	size_t i;
+	for (i = 0; i < XP_ALIAS && alias[i]; i++) {
+		unsigned char c = (unsigned char)alias[i];
+		if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
+		      (c >= '0' && c <= '9') || c == '-' || c == '.' || c == '_'))
+			return 0;
+	}
+	return i > 0 && i < XP_ALIAS;
+}
+
+void xi_lan_answer(int fd, const char *iface, const unsigned char origin[32],
+		   const char *name, unsigned port)
+{
+	unsigned char msg[INV_PACKET + 1], zero[INV_PACKET - 20] = { 0 };
+	struct sockaddr_in src;
+	struct in_addr ip;
+	socklen_t len = sizeof(src);
+	uint32_t mask;
+	ssize_t n = recvfrom(fd, msg, sizeof(msg), 0, (struct sockaddr *)&src, &len);
+	if (n != INV_PACKET || memcmp(msg, "XI4?", 4) ||
+	    memcmp(msg + 20, zero, sizeof(zero)) || !src.sin_port ||
+	    inet_pton(AF_INET, iface, &ip) != 1 || interface_mask(ip, &mask) ||
+	    !on_link(&src, ip, mask))
+		return;
+	msg[3] = '!';
+	msg[20] = (unsigned char)(port >> 8);
+	msg[21] = (unsigned char)port;
+	memcpy(msg + LABEL_AT, name, strlen(name));
+	xf_hmac(origin, 32, msg, FILTER_AT, msg + FILTER_AT);
+	(void)sendto(fd, msg, INV_PACKET, 0, (struct sockaddr *)&src, len);
+}
+
+static size_t invite_multicast(const char *requested, const unsigned char origin[32],
+		   struct xi_candidate out[XI_MAX])
+{
+	struct sockaddr_in src, dst;
+	struct in_addr group, ip;
+	char iface[16];
+	unsigned char query[INV_PACKET] = "XI4?", reply[INV_PACKET + 1], filter[32];
+	uint32_t mask;
+	int fd;
+	long long end;
+	size_t count = 0;
+	if (xi_interface(requested, iface) || inet_pton(AF_INET, iface, &ip) != 1 ||
+	    interface_mask(ip, &mask) || xf_random(query + 4, 16))
+		return 0;
+	fd = udp_fd();
+	if (fd < 0)
+		return 0;
+	addr4(&src, ip, 0);
+	inet_pton(AF_INET, DISC_GROUP, &group);
+	addr4(&dst, group, INV_DISC_PORT);
+	if (bind(fd, (struct sockaddr *)&src, sizeof(src)) ||
+	    setsockopt(fd, IPPROTO_IP, IP_MULTICAST_IF, &ip, sizeof(ip)) ||
+	    sendto(fd, query, sizeof(query), 0, (struct sockaddr *)&dst, sizeof(dst)) != INV_PACKET)
+		goto out;
+	end = milliseconds() + 450;
+	while (count < XI_MAX) {
+		struct pollfd pf = { fd, POLLIN, 0 };
+		long long remaining = end - milliseconds();
+		socklen_t nsrc = sizeof(src);
+		char host[16], ep[64];
+		const char *label = (const char *)reply + LABEL_AT;
+		unsigned port;
+		size_t i;
+		if (remaining <= 0 || poll(&pf, 1, (int)remaining) <= 0)
+			break;
+		if (recvfrom(fd, reply, sizeof(reply), 0, (struct sockaddr *)&src, &nsrc) != INV_PACKET ||
+		    memcmp(reply, "XI4!", 4) || memcmp(reply + 4, query + 4, 16) ||
+		    ntohs(src.sin_port) != INV_DISC_PORT || !on_link(&src, ip, mask) ||
+		    !xi_alias_ok(label) || !inet_ntop(AF_INET, &src.sin_addr, host, sizeof(host)))
+			continue;
+		xf_hmac(origin, 32, reply, FILTER_AT, filter);
+		port = ((unsigned)reply[20] << 8) | reply[21];
+		if (!port || memcmp(filter, reply + FILTER_AT, 32))
+			continue;
+		snprintf(ep, sizeof(ep), "tcp:%s:%u", host, port);
+		for (i = 0; i < count; i++)
+			if (!strcmp(ep, out[i].endpoint))
+				break;
+		if (i == count) {
+			memcpy(out[i].endpoint, ep, strlen(ep) + 1);
+			memcpy(out[i].name, label, strlen(label) + 1);
+			count++;
+		}
+	}
+out:
+	close(fd);
+	return count;
+}
+
+/* A Docker-published loopback port survives host/VM multicast isolation.
+ * Probe this ONE local endpoint. A live random challenge prevents replaying
+ * a previous query to learn the offer name without knowing its origin. This
+ * filter is public metadata; only a later interactive pairing can authorize. */
+struct local_probe {
+	unsigned char tag[4], server[16], client[16];
+	char alias[XP_ALIAS];
+};
+
+static void probe_digest(const unsigned char origin[32], const struct local_probe *q,
+			 unsigned char digest[32])
+{
+	xf_hmac(origin, 32, q, sizeof(*q), digest);
+}
+
+void xi_probe_reply(int fd, const unsigned char origin[32], const char *alias,
+		    int64_t deadline)
+{
+	struct local_probe q = { .tag = { 'X', 'I', '4', 'Q' } };
+	unsigned char proof[32], expected[32];
+	if (xf_random(q.server, sizeof(q.server)) ||
+	    xp_pair_io(fd, q.server, sizeof(q.server), 1, deadline) ||
+	    xp_pair_io(fd, q.client, sizeof(q.client), 0, deadline) ||
+	    xp_pair_io(fd, proof, sizeof(proof), 0, deadline))
+		return;
+	probe_digest(origin, &q, expected);
+	if (memcmp(expected, proof, 32))
+		return;
+	q.tag[3] = 'A';
+	memcpy(q.alias, alias, strlen(alias) + 1);
+	probe_digest(origin, &q, proof);
+	if (!xp_pair_io(fd, q.alias, sizeof(q.alias), 1, deadline))
+		(void)xp_pair_io(fd, proof, sizeof(proof), 1, deadline);
+}
+
+static int open_loopback(unsigned short port, int64_t deadline)
+{
+	struct sockaddr_in sa;
+	struct in_addr ip = { htonl(INADDR_LOOPBACK) };
+	int fd, flags, error = 0;
+	socklen_t len = sizeof(error);
+	struct pollfd pf;
+	fd = socket(AF_INET, SOCK_STREAM, 0);
+	if (fd < 0)
+		return -1;
+#ifdef SO_NOSIGPIPE
+	{
+		int yes = 1;
+		if (setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &yes, sizeof(yes)))
+			goto fail;
+	}
+#endif
+	flags = fcntl(fd, F_GETFL);
+	if (flags < 0 || fcntl(fd, F_SETFL, flags | O_NONBLOCK) ||
+	    fcntl(fd, F_SETFD, FD_CLOEXEC))
+		goto fail;
+	addr4(&sa, ip, port);
+	if (!connect(fd, (struct sockaddr *)&sa, sizeof(sa)))
+		return fd;
+	if (errno != EINPROGRESS)
+		goto fail;
+	pf.fd = fd;
+	pf.events = POLLOUT;
+	for (;;) {
+		int64_t now = xp_monotonic_ms();
+		int ready;
+		if (now < 0 || now >= deadline)
+			goto fail;
+		ready = poll(&pf, 1, (int)(deadline - now));
+		if (ready < 0 && errno == EINTR)
+			continue;
+		if (ready > 0 && (pf.revents & POLLOUT) &&
+		    !getsockopt(fd, SOL_SOCKET, SO_ERROR, &error, &len) && !error)
+			return fd;
+		break;
+	}
+fail:
+	close(fd);
+	return -1;
+}
+
+static int probe_port(void)
+{
+	const char *v = getenv("XFILE_INVITE_LOCAL_PORT");
+	unsigned long port = 0;
+	if (!v)
+		return XI_DEFAULT_INVITE_PORT;
+	if (!*v || strlen(v) > 5)
+		return 0;
+	for (; *v; v++) {
+		if (*v < '0' || *v > '9')
+			return 0;
+		port = port * 10 + (unsigned)(*v - '0');
+	}
+	return port <= 65535 ? (int)port : 0;
+}
+
+static size_t probe_loopback(const unsigned char origin[32], struct xi_candidate *out)
+{
+	struct local_probe q = { .tag = { 'X', 'I', '4', 'Q' } };
+	unsigned char magic[4] = { 'X', 'I', '4', 'P' };
+	unsigned char proof[32], expected[32];
+	int port = probe_port(), fd;
+	int64_t deadline = xp_monotonic_ms();
+	size_t count = 0;
+	if (!port || deadline < 0)
+		return 0;
+	deadline += 200;
+	fd = open_loopback((unsigned short)port, deadline);
+	if (fd < 0)
+		return 0;
+	if (xf_random(q.client, sizeof(q.client)) ||
+	    xp_pair_io(fd, magic, sizeof(magic), 1, deadline) ||
+	    xp_pair_io(fd, q.server, sizeof(q.server), 0, deadline))
+		goto out;
+	probe_digest(origin, &q, proof);
+	if (xp_pair_io(fd, q.client, sizeof(q.client), 1, deadline) ||
+	    xp_pair_io(fd, proof, sizeof(proof), 1, deadline) ||
+	    xp_pair_io(fd, q.alias, sizeof(q.alias), 0, deadline) ||
+	    xp_pair_io(fd, proof, sizeof(proof), 0, deadline) || !xi_alias_ok(q.alias))
+		goto out;
+	q.tag[3] = 'A';
+	probe_digest(origin, &q, expected);
+	if (memcmp(expected, proof, 32))
+		goto out;
+	memcpy(out->name, q.alias, strlen(q.alias) + 1);
+	snprintf(out->endpoint, sizeof(out->endpoint), "tcp:127.0.0.1:%d", port);
+	count = 1;
+out:
+	close(fd);
+	return count;
+}
+
+size_t xi_discover(const char *iface, const unsigned char origin[32],
+		   struct xi_candidate out[XI_MAX])
+{
+	size_t count = !iface || strcmp(iface, "none") ? invite_multicast(iface, origin, out) : 0;
+	return count ? count : probe_loopback(origin, out);
+}
diff --git a/xfile/xflan.h b/xfile/xflan.h
new file mode 100644
index 0000000000..9c59801a6e
--- /dev/null
+++ b/xfile/xflan.h
@@ -0,0 +1,15 @@
+#ifndef XF_LAN_H
+#define XF_LAN_H
+#include "xfpeer_int.h"
+int xp_lan_open(const struct xp_profile *);
+int xp_lan_accept(int listener, int discovery_fd, const struct xp_profile *);
+void xp_lan_resolve(struct xp_profile *, const unsigned char sk[32]);
+/* Invitation multicast is scoped separately from existing paired discovery. */
+int xi_interface(const char *requested, char out[16]);
+int xi_lan_open(const char *iface);
+void xi_lan_answer(int fd, const char *iface, const unsigned char origin[32],
+		   const char *name, unsigned port);
+void xi_probe_reply(int fd, const unsigned char origin[32], const char *alias,
+		    int64_t deadline);
+int xi_alias_ok(const char alias[XP_ALIAS]);
+#endif
diff --git a/xfile/xflink-config.c b/xfile/xflink-config.c
new file mode 100644
index 0000000000..21a071e062
--- /dev/null
+++ b/xfile/xflink-config.c
@@ -0,0 +1,359 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Enrollment is a private account operation. Nothing in a checkout chooses
+ * a server pin, introduces a credential, or changes an enrollment. */
+#include "git-compat-util.h"
+#include "abspath.h"
+#include "lockfile.h"
+#include "path.h"
+#include "strbuf.h"
+#include "xflink-config.h"
+#include <sys/file.h>
+
+#define BUNDLE_MAX 1024
+struct enrollment {
+	unsigned char origin[32];
+	struct xh_config cfg;
+};
+
+static int private_read(const char *path, void *buf, size_t cap, size_t *len)
+{
+	struct stat st;
+	int fd = open(path, O_RDONLY | O_NONBLOCK | O_NOFOLLOW | O_CLOEXEC);
+	int rc = 4;
+	if (fd < 0)
+		return errno == ENOENT ? 5 : 4;
+	if (!fstat(fd, &st) && S_ISREG(st.st_mode) &&
+	    st.st_uid == geteuid() && st.st_nlink == 1 && !(st.st_mode & 077) &&
+	    st.st_size > 0 && (uintmax_t)st.st_size < cap &&
+	    read_in_full(fd, buf, (size_t)st.st_size + 1) == st.st_size) {
+		*len = (size_t)st.st_size;
+		rc = 0;
+	}
+	close(fd);
+	return rc;
+}
+
+static int create_record(const char *path, const void *data, size_t len)
+{
+	struct lock_file lk = LOCK_INIT;
+	struct stat st;
+	int rc = 7, fd = hold_lock_file_for_update_timeout(&lk, path, LOCK_NO_DEREF, 3000);
+	if (fd < 0)
+		return 7;
+	if (!lstat(path, &st))
+		rc = 3;
+	else if (errno == ENOENT && !fchmod(fd, 0600) &&
+		 write_in_full(fd, data, len) == (ssize_t)len && !fsync(fd) &&
+		 !commit_lock_file(&lk))
+		rc = 0;
+	rollback_lock_file(&lk);
+	return rc;
+}
+
+static int valid_endpoint(const char *s)
+{
+	char host[XP_ENDPOINT], port[6];
+	return strlen(s) < XP_ENDPOINT && starts_with(s, "tcp:") &&
+		!xp_endpoint(s, host, sizeof(host), port);
+}
+
+static void bundle_text(const struct enrollment *e, char text[BUNDLE_MAX])
+{
+	char origin[65], server[65], workspace[33], token[65];
+	xp_hex(e->origin, 32, origin);
+	xp_hex(e->cfg.server, 32, server);
+	xp_hex(e->cfg.workspace, 16, workspace);
+	xp_hex(e->cfg.token, 32, token);
+	xsnprintf(text, BUNDLE_MAX,
+		  "xfile-link-v1\norigin %s\nendpoint %s\nserver %s\nworkspace %s\ntoken %s\n",
+		  origin, e->cfg.endpoint, server, workspace, token);
+	xf_wipe(token, sizeof(token));
+}
+
+static int parse_bundle(char *text, size_t len, struct enrollment *e)
+{
+	char *line, *next = text;
+	const char *v;
+	if (memchr(text, 0, len) || !len || text[len-1] != '\n')
+		return 4;
+	text[len] = 0;
+	line = strsep(&next, "\n");
+	if (strcmp(line, "xfile-link-v1"))
+		return 4;
+	line = strsep(&next, "\n");
+	if (!line || !skip_prefix(line, "origin ", &v) || xp_decode_hex(v, e->origin, 32))
+		return 4;
+	line = strsep(&next, "\n");
+	if (!line || !skip_prefix(line, "endpoint ", &v) || !valid_endpoint(v))
+		return 4;
+	xsnprintf(e->cfg.endpoint, sizeof(e->cfg.endpoint), "%s", v);
+	line = strsep(&next, "\n");
+	if (!line || !skip_prefix(line, "server ", &v) || xp_decode_hex(v, e->cfg.server, 32))
+		return 4;
+	line = strsep(&next, "\n");
+	if (!line || !skip_prefix(line, "workspace ", &v) || xp_decode_hex(v, e->cfg.workspace, 16))
+		return 4;
+	line = strsep(&next, "\n");
+	return !line || !skip_prefix(line, "token ", &v) || xp_decode_hex(v, e->cfg.token, 32) ||
+		!next || *next ? 4 : 0;
+}
+
+static int record_path(const unsigned char *origin, char path[XV_PATH])
+{
+	char home[XV_PATH], hex[65];
+	struct stat st;
+	const char *leaf = "hub-admin-v1";
+	if (xp_state_path(home))
+		return 4;
+	if (lstat(home, &st))
+		return errno == ENOENT ? 5 : 4;
+	if (xp_home(home))
+		return 4;
+	if (origin) {
+		xp_hex(origin, 32, hex);
+		leaf = hex;
+	}
+	return snprintf(path, XV_PATH, "%s/link-%s", home, leaf) >= XV_PATH ? 4 : 0;
+}
+
+/* The portable export contains a bearer secret and is always mode 0600.
+ * Its local copy (including the coordinator's) is sealed under the device
+ * wrapping key. Bind the local filename to prevent record substitution. */
+static int saved(const unsigned char *origin, struct enrollment *e, int write_record)
+{
+	char path[XV_PATH], text[BUNDLE_MAX];
+	unsigned char wrap[32], raw[12 + BUNDLE_MAX + 16];
+	size_t len = 0;
+	int rc = record_path(origin, path);
+	const char *domain;
+	if (rc)
+		return rc;
+	domain = strrchr(path, '/') + 1;
+	if (!write_record && (rc = private_read(path, raw, sizeof(raw), &len)))
+		return rc;
+	if (xp_wrap(wrap))
+		return 4;
+	if (write_record) {
+		bundle_text(e, text);
+		len = strlen(text);
+		rc = xf_random(raw, 12) ||
+			xf_seal(wrap, raw, domain, strlen(domain), text, len, raw+12, raw+12+len) ?
+			7 : create_record(path, raw, len+28);
+	} else if (len <= 28 || xf_open(wrap, raw, domain, strlen(domain),
+					raw+12, len-28, raw+len-16, text))
+		rc = 4;
+	else
+		rc = parse_bundle(text, len-28, e);
+	xf_wipe(wrap, sizeof(wrap));
+	xf_wipe(text, sizeof(text));
+	xf_wipe(raw, sizeof(raw));
+	return rc;
+}
+
+static int bundle_path_ok(const char *file, const char *worktree)
+{
+	struct strbuf path = STRBUF_INIT, tree = STRBUF_INIT;
+	int ok = 0;
+	if (!file || !is_absolute_path(file) || !strbuf_realpath_forgiving(&path, file, 0))
+		goto out;
+	if (worktree && (!strbuf_realpath(&tree, worktree, 0) ||
+			 (!strncmp(tree.buf, path.buf, tree.len) &&
+			  (!path.buf[tree.len] || path.buf[tree.len] == '/'))))
+		goto out;
+	ok = 1;
+out:
+	strbuf_release(&path);
+	strbuf_release(&tree);
+	return ok;
+}
+
+/* A device-management system can stage the private enrollment at the
+ * standard Git configuration location. A new user then runs only link or
+ * clone. No path in repository-local Git config is considered here. */
+static int staged(const unsigned char origin[32], const char *worktree, struct enrollment *e)
+{
+	char hex[65], text[BUNDLE_MAX];
+	char *dir = xdg_config_home("xfile"), *file;
+	struct stat st;
+	int rc;
+	size_t len;
+	if (!dir)
+		return 5;
+	xp_hex(origin, 32, hex);
+	file = xstrfmt("%s/%s.bundle", dir, hex);
+	if (lstat(file, &st)) {
+		rc = errno == ENOENT ? 5 : 4;
+	} else if (lstat(dir, &st) || !S_ISDIR(st.st_mode) || st.st_uid != geteuid() ||
+		   (st.st_mode & 077) || !bundle_path_ok(file, worktree)) {
+		rc = 4;
+	} else {
+		rc = private_read(file, text, sizeof(text), &len);
+		if (!rc)
+			rc = parse_bundle(text, len, e);
+	}
+	free(dir);
+	free(file);
+	xf_wipe(text, sizeof(text));
+	return rc;
+}
+
+int xl_project(const unsigned char origin[32], const char *worktree, struct xh_config *out)
+{
+	struct enrollment e = { 0 };
+	int rc = saved(origin, &e, 0);
+	if (rc == 5)
+		rc = staged(origin, worktree, &e);
+	if (!rc && memcmp(origin, e.origin, 32))
+		rc = 4;
+	if (!rc)
+		*out = e.cfg;
+	xf_wipe(&e, sizeof(e));
+	return rc;
+}
+
+static int same_enrollment(const struct enrollment *a, const struct enrollment *b)
+{
+	return !memcmp(a->origin, b->origin, 32) && !strcmp(a->cfg.endpoint, b->cfg.endpoint) &&
+		!memcmp(a->cfg.workspace, b->cfg.workspace, 16) &&
+		!memcmp(a->cfg.server, b->cfg.server, 32) &&
+		!memcmp(a->cfg.token, b->cfg.token, 32);
+}
+
+static int read_bundle(const char *path, struct enrollment *e)
+{
+	char text[BUNDLE_MAX];
+	size_t len;
+	int rc = private_read(path, text, sizeof(text), &len);
+	if (!rc)
+		rc = parse_bundle(text, len, e);
+	xf_wipe(text, sizeof(text));
+	return rc;
+}
+
+static int enroll(const char *bundle)
+{
+	struct enrollment e = { 0 }, old = { 0 };
+	int rc = read_bundle(bundle, &e);
+	if (!rc) {
+		rc = saved(e.origin, &e, 1);
+		if (rc == 3) {
+			rc = saved(e.origin, &old, 0);
+			if (!rc && !same_enrollment(&old, &e))
+				rc = 3;
+		}
+	}
+	xf_wipe(&e, sizeof(e));
+	xf_wipe(&old, sizeof(old));
+	return rc;
+}
+
+static int export_bundle(const char *path, struct enrollment *e)
+{
+	char text[BUNDLE_MAX];
+	int rc;
+	if (xf_random(e->cfg.workspace, 16) || xf_random(e->cfg.token, 32))
+		return 7;
+	bundle_text(e, text);
+	rc = create_record(path, text, strlen(text));
+	xf_wipe(text, sizeof(text));
+	return rc;
+}
+
+static int init_hub(const char *origin, const char *endpoint, const char *bundle)
+{
+	char home[XV_PATH], hex[65];
+	unsigned char secret[32], pub[32], project[32], verifier[32];
+	struct enrollment admin = { 0 }, fresh = { 0 };
+	int dir = -1, rc = 4, exists;
+	if (xp_home(home) || xp_load_secret(secret))
+		goto done;
+	xf_public(pub, secret);
+	xf_sha256(origin, strlen(origin), project);
+	dir = open(home, O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_DIRECTORY);
+	if (dir < 0 || flock(dir, LOCK_EX))
+		goto done;
+	rc = saved(NULL, &admin, 0);
+	if (rc && rc != 5)
+		goto done;
+	exists = !rc;
+
+	/* Export first. If interrupted before recording server state, the
+	 * same privately owned export safely completes initialization. */
+	rc = read_bundle(bundle, &fresh);
+	if (rc == 5) {
+		if (exists) {
+			error("coordinator already initialized; distribute the original enrollment bundle");
+			rc = 3;
+			goto done;
+		}
+		memcpy(fresh.origin, project, 32);
+		memcpy(fresh.cfg.server, pub, 32);
+		xsnprintf(fresh.cfg.endpoint, sizeof(fresh.cfg.endpoint), "%s", endpoint);
+		rc = export_bundle(bundle, &fresh);
+	}
+	if (rc)
+		goto done;
+	if (memcmp(fresh.origin, project, 32) || memcmp(fresh.cfg.server, pub, 32) ||
+	    strcmp(endpoint, fresh.cfg.endpoint)) {
+		rc = 3;
+		goto done;
+	}
+	xh_admission(fresh.cfg.token, verifier);
+	memcpy(fresh.cfg.token, verifier, 32);
+	rc = exists ? (same_enrollment(&admin, &fresh) ? 0 : 3) : saved(NULL, &fresh, 1);
+	if (!rc) {
+		xp_hex(project, sizeof(project), hex);
+		printf("Managed enrollment filename: %s.bundle\n", hex);
+	}
+done:
+	if (dir >= 0)
+		close(dir);
+	xf_wipe(secret, sizeof(secret));
+	xf_wipe(verifier, sizeof(verifier));
+	xf_wipe(&admin, sizeof(admin));
+	xf_wipe(&fresh, sizeof(fresh));
+	return rc;
+}
+
+static int run_hub(const char *listen)
+{
+	struct enrollment admin = { 0 };
+	unsigned char secret[32], pub[32];
+	int rc = saved(NULL, &admin, 0);
+	if (!rc)
+		rc = xp_load_secret(secret);
+	if (!rc) {
+		xf_public(pub, secret);
+		rc = memcmp(pub, admin.cfg.server, 32) ? 4 :
+			xh_run(listen, secret, admin.cfg.token, admin.cfg.workspace);
+	}
+	xf_wipe(&admin, sizeof(admin));
+	xf_wipe(secret, sizeof(secret));
+	return rc;
+}
+
+int xl_admin(int argc, const char **argv, const char *worktree)
+{
+	const char *bundle = NULL, *endpoint = NULL, *origin = NULL, *listen = NULL;
+	int i;
+	if (!argc)
+		return 2;
+	for (i = 1; i < argc; i++) {
+		if ((!bundle && skip_prefix(argv[i], "--bundle=", &bundle)) ||
+		    (!endpoint && skip_prefix(argv[i], "--endpoint=", &endpoint)) ||
+		    (!origin && skip_prefix(argv[i], "--origin=", &origin)) ||
+		    (!listen && skip_prefix(argv[i], "--listen=", &listen)))
+			continue;
+		return 2;
+	}
+	if (!strcmp(argv[0], "run") && argc == 2 && listen && valid_endpoint(listen))
+		return run_hub(listen);
+	if (!bundle_path_ok(bundle, worktree))
+		return 2;
+	if (!strcmp(argv[0], "init") && argc == 4 && origin && *origin &&
+	    endpoint && valid_endpoint(endpoint))
+		return init_hub(origin, endpoint, bundle);
+	if (!strcmp(argv[0], "enroll") && argc == 2)
+		return enroll(bundle);
+	return 2;
+}
diff --git a/xfile/xflink-config.h b/xfile/xflink-config.h
new file mode 100644
index 0000000000..55028700f7
--- /dev/null
+++ b/xfile/xflink-config.h
@@ -0,0 +1,7 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_LINK_CONFIG_H
+#define XF_LINK_CONFIG_H
+#include "xfhub.h"
+int xl_project(const unsigned char origin[32], const char *worktree, struct xh_config *);
+int xl_admin(int argc, const char **argv, const char *worktree);
+#endif
diff --git a/xfile/xflink-service.c b/xfile/xflink-service.c
new file mode 100644
index 0000000000..aa1c60679c
--- /dev/null
+++ b/xfile/xflink-service.c
@@ -0,0 +1,574 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "lockfile.h"
+#include "parse.h"
+#include "quote.h"
+#include "strbuf.h"
+#include "xflink-service.h"
+#include "xfrpublish.h"
+#include "xflan.h"
+#include "wrapper.h"
+#include <sys/file.h>
+#ifndef NO_PTHREADS
+#include <pthread.h>
+#endif
+
+struct scope {
+	struct xv_item *items;
+	size_t nr, alloc;
+	const char *path;
+	char kind;
+};
+
+static int collect_scope(const struct xv_item *item, void *data)
+{
+	struct scope *s = data;
+	if (item->kind != s->kind || item->received ||
+	    (item->expires && item->expires <= (uint64_t)time(NULL)) ||
+	    (s->path && strcmp(item->path, s->path)))
+		return 0;
+	if (s->nr >= XV_PAIR_MAX)
+		return 2;
+	ALLOC_GROW(s->items, s->nr + 1, s->alloc);
+	s->items[s->nr++] = *item;
+	return 0;
+}
+
+/* Persist IDs of immutable snapshots only. Withdrawing/re-adding a path
+ * cannot accidentally make new content available under an old selection. */
+static void scope_id(const struct xv_item *item, char hex[65])
+{
+	unsigned char hash[32], epoch[8];
+	struct xf_sha256_ctx sha;
+	put_be64(epoch, item->epoch);
+	xf_sha256_init(&sha);
+	xf_sha256_update(&sha, item->share, 16);
+	xf_sha256_update(&sha, item->version, 16);
+	xf_sha256_update(&sha, epoch, sizeof(epoch));
+	xf_sha256_update(&sha, item->digest, sizeof(item->digest));
+	xf_sha256_final(&sha, hash);
+	xp_hex(hash, sizeof(hash), hex);
+}
+
+static int write_private(const char *path, const struct strbuf *text)
+{
+	struct lock_file lock = LOCK_INIT;
+	const char *stage = "create scope lock";
+	int saved_errno, fd = hold_lock_file_for_update(&lock, path, LOCK_NO_DEREF);
+	ssize_t written;
+
+	if (fd < 0)
+		goto failed;
+	stage = "set scope permissions";
+	if (fchmod(fd, 0600))
+		goto failed;
+	stage = "write scope record";
+	written = write_in_full(fd, text->buf, text->len);
+	if (written != (ssize_t)text->len) {
+		if (written >= 0)
+			errno = EIO;
+		goto failed;
+	}
+	stage = "sync scope record";
+	if (fsync(fd))
+		goto failed;
+	stage = "commit scope record";
+	if (commit_lock_file(&lock))
+		goto failed;
+	rollback_lock_file(&lock);
+	return 0;
+
+failed:
+	/* Cleanup may replace errno. Keep the failing operation visible without
+	 * disclosing the private state path or the contents of this selection. */
+	saved_errno = errno ? errno : EIO;
+	rollback_lock_file(&lock);
+	errno = saved_errno;
+	error_errno("unable to save XFile publication scope (%s)", stage);
+	errno = saved_errno;
+	return 7;
+}
+
+static int read_private(const char *path, char *buf, size_t cap)
+{
+	struct stat st;
+	int fd = open(path, O_RDONLY | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK);
+	int rc = 4;
+	if (fd < 0)
+		return errno == ENOENT ? 5 : 4;
+	if (!fstat(fd, &st) && S_ISREG(st.st_mode) && st.st_uid == geteuid() &&
+	    st.st_nlink == 1 && !(st.st_mode & 077) && st.st_size > 0 &&
+	    (uintmax_t)st.st_size < cap && read_in_full(fd, buf, st.st_size+1) == st.st_size &&
+	    !memchr(buf, 0, st.st_size)) {
+		buf[st.st_size] = 0;
+		rc = 0;
+	}
+	close(fd);
+	return rc;
+}
+
+#define SCOPE_TEXT_MAX (XP_ALIAS + 65 * XV_PAIR_MAX + 1)
+
+static void format_scope(struct strbuf *text, const char *name, const struct scope *s, int automatic)
+{
+	strbuf_addf(text, "%s\n", name);
+	if (automatic) {
+		strbuf_addstr(text, "*\n");
+		return;
+	}
+	for (size_t i = 0; i < s->nr; i++) {
+		char hex[65];
+		scope_id(s->items + i, hex);
+		strbuf_addf(text, "%s\n", hex);
+	}
+}
+
+struct activation {
+	const char *marker;
+	struct strbuf record;
+};
+
+static int persist_activation(void *data)
+{
+	const struct activation *a = data;
+	return write_private(a->marker, &a->record);
+}
+
+/* A protected admission policy change requires a new explicit link. On
+ * upgrade, older releases only recorded per-audience scope files. */
+static int check_legacy_audience(const char *store, const char *policy_id)
+{
+	DIR *d;
+	struct dirent *entry;
+	int rc;
+	d = opendir(store);
+	if (!d)
+		return 7;
+	rc = 0;
+	while (1) {
+		const char *other;
+		errno = 0;
+		entry = readdir(d);
+		if (!entry) {
+			if (errno)
+				rc = 7;
+			break;
+		}
+		if (skip_prefix(entry->d_name, "link-git-scope-", &other) && strcmp(other, policy_id)) {
+			rc = 3;
+			break;
+		}
+	}
+	closedir(d);
+	return rc;
+}
+
+static int parse_scope(const struct xv_ctx *ctx, char *rest, char name[XP_ALIAS],
+		       struct scope *s, int *automatic)
+{
+	char *line;
+	struct scope picked = { 0 };
+	int rc = 4;
+	line = strsep(&rest, "\n");
+	if (!xi_alias_ok(line) || !rest)
+		goto out;
+	xsnprintf(name, XP_ALIAS, "%s", line);
+	if (!strcmp(rest, "*\n") && automatic) {
+		*automatic = 1;
+		return 0;
+	}
+	rc = xv_list(ctx, NULL, collect_scope, s);
+	if (rc) {
+		if (rc == 5)
+			rc = 3; /* Saved scope exists, but its vault disappeared. */
+		goto out;
+	}
+	rc = 4;
+	while (rest && *rest) {
+		size_t i;
+		line = strsep(&rest, "\n");
+		if (strlen(line) != 64 || !rest)
+			goto out;
+		for (i = 0; i < s->nr; i++) {
+			char hex[65];
+			scope_id(s->items + i, hex);
+			if (!strcmp(hex, line)) {
+				if (picked.nr == XV_PAIR_MAX)
+					goto out;
+				ALLOC_GROW(picked.items, picked.nr + 1, picked.alloc);
+				picked.items[picked.nr++] = s->items[i];
+				break;
+			}
+		}
+		if (i == s->nr) {
+			error("a saved publication changed or was withdrawn; select the current scope with --dir or --all");
+			rc = 3;
+			goto out;
+		}
+	}
+	free(s->items);
+	*s = picked;
+	picked.items = NULL;
+	rc = 0;
+out:
+	free(picked.items);
+	return rc;
+}
+
+/* New Git publications bind audience and selection in one atomic record.
+ * An old scope file is consulted only while upgrading a pre-existing vault. */
+static int load_scope(const struct xv_ctx *ctx, const char *policy, const char *marker,
+		      const char *policy_id, char name[XP_ALIAS], struct scope *s, int *automatic)
+{
+	char text[SCOPE_TEXT_MAX + 65];
+	int rc;
+	if (automatic) {
+		rc = read_private(marker, text, sizeof(text));
+		if (!rc) {
+			char *scope = strchr(text, '\n');
+			if (scope)
+				*scope++ = 0;
+			if (strcmp(text, policy_id)) {
+				error("XFile device admission policy changed; confirm the new audience with link --auto, --dir or --all");
+				return 3;
+			}
+			if (scope)
+				return parse_scope(ctx, scope, name, s, automatic);
+			/* Older audience-only marker: selection stored separately. */
+		} else if (rc == 5) {
+			rc = check_legacy_audience(ctx->store, policy_id);
+			if (rc == 3)
+				error("saved XFile publication has a different device admission policy; confirm the new audience explicitly");
+			if (rc)
+				return rc;
+		} else {
+			return rc;
+		}
+	}
+	rc = read_private(policy, text, SCOPE_TEXT_MAX);
+	return rc ? rc : parse_scope(ctx, text, name, s, automatic);
+}
+
+static int select_first_enrolled(struct scope *s)
+{
+	char answer[48], *end;
+	unsigned long pick;
+	size_t i;
+	if (!s->nr || !isatty(0) || !isatty(2) || !git_env_bool("GIT_TERMINAL_PROMPT", 1)) {
+		s->nr = 0; /* Existing individual grants only. */
+		return 0;
+	}
+	for (i = 0; i < s->nr; i++) {
+		fprintf(stderr, "%zu  ", i + 1);
+		quote_c_style(s->items[i].path, NULL, stderr, 0);
+		fputc('\n', stderr);
+	}
+	fputs("Share with enrolled project devices: directory number, 'all', or Enter for existing grants only: ", stderr);
+	fflush(stderr);
+	if (!fgets(answer, sizeof(answer), stdin) || !strcmp(answer, "\n")) {
+		s->nr = 0;
+		return 0;
+	}
+	if (!strcmp(answer, "all\n"))
+		return 0;
+	pick = strtoul(answer, &end, 10);
+	if (!pick || pick > s->nr || strcmp(end, "\n"))
+		return 2;
+	s->items[0] = s->items[pick-1];
+	s->nr = 1;
+	return 0;
+}
+
+static int private_lock_fd(const char *path)
+{
+	struct stat st;
+	int fd = open(path, O_RDWR | O_CREAT | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC, 0600);
+	if (fd >= 0 && (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_nlink != 1 ||
+			st.st_uid != geteuid() || (st.st_mode & 077))) {
+		close(fd);
+		return -1;
+	}
+	return fd;
+}
+
+static int service_file(const struct xv_ctx *ctx)
+{
+	char *path = xstrfmt("%s/link-service", ctx->store);
+	int fd = private_lock_fd(path);
+	free(path);
+	return fd;
+}
+
+static int device_project_lock(const struct xh_config *cfg)
+{
+	char home[XV_PATH], hex[33], *path;
+	int fd;
+	if (xp_home(home))
+		return -1;
+	xp_hex(cfg->workspace, 16, hex);
+	path = xstrfmt("%s/link-publisher-%s", home, hex);
+	fd = private_lock_fd(path);
+	free(path);
+	if (fd >= 0 && flock(fd, LOCK_EX | LOCK_NB)) {
+		close(fd);
+		fd = -1;
+	}
+	return fd;
+}
+
+static int write_link_state(int fd, char state)
+{
+	ssize_t written;
+	do {
+		written = pwrite(fd, &state, 1, 0);
+	} while (written < 0 && errno == EINTR);
+	if (written == 1)
+		return 0;
+	if (!written)
+		errno = EIO;
+	return -1;
+}
+
+int xl_stop(const struct xv_ctx *ctx)
+{
+	int fd = service_file(ctx), rc = 0;
+	if (fd < 0)
+		return 4;
+	if (flock(fd, LOCK_EX | LOCK_NB)) {
+		if ((errno != EAGAIN && errno != EWOULDBLOCK) || write_link_state(fd, 'S') < 0)
+			rc = 7;
+		else {
+			int i;
+			for (i = 0; i < 50; i++) {
+				if (!flock(fd, LOCK_EX | LOCK_NB))
+					break;
+				sleep_millisec(100);
+			}
+			if (i == 50)
+				rc = 7;
+		}
+	}
+	close(fd);
+	return rc;
+}
+
+#ifndef NO_PTHREADS
+/* The registration poll may already have reaped this child. Only signal
+ * our own, still running child if its watcher cannot be told to stop. */
+static void abort_failed_start(pid_t pid)
+{
+	pid_t child;
+	do {
+		child = waitpid(pid, NULL, WNOHANG);
+	} while (child < 0 && errno == EINTR);
+	if (child != 0)
+		return;
+	if (kill(pid, SIGKILL) < 0 && errno != ESRCH) {
+		warning_errno("unable to stop the unregistered XFile publisher");
+		return;
+	}
+	while (waitpid(pid, NULL, 0) < 0 && errno == EINTR)
+		; /* reap the failed startup */
+}
+
+/* This process only publishes immutable records. A user-requested stop
+ * closes its outbound offers and live sockets; clients can retry. Never
+ * signal a PID from a stale pidfile. The kernel owns the lifetime lock. */
+static void *watch_stop(void *data)
+{
+	const int fd = *(int *)data;
+	for (;;) {
+		char state;
+		if (pread(fd, &state, 1, 0) != 1 || state != 'R')
+			_exit(0);
+		sleep_millisec(150);
+	}
+	return NULL;
+}
+#endif
+
+int xl_publish(const struct xv_ctx *ctx, const struct xh_config *cfg,
+	       const char *alias, const char *path, int file, int all, int auto_scope, int foreground)
+{
+	struct scope s = { .path = path, .kind = file ? 'f' : 'd' };
+	struct xh_node online[XP_MAX_PEERS];
+	size_t count;
+	char name[XP_ALIAS], *policy, *marker;
+	int automatic = auto_scope;
+	unsigned char digest[32];
+	char policy_id[65];
+	int fd = service_file(ctx), project_lock = -1, rc = 4;
+#ifndef NO_PTHREADS
+	pthread_t watcher;
+#endif
+	/* A change from pinned to unpinned admission requires a fresh selection. */
+	xf_sha256(cfg->allowed, cfg->nr_allowed * 32, digest);
+	xp_hex(digest, 32, policy_id);
+	policy = cfg->git_routes ? xstrfmt("%s/link-git-scope-%s", ctx->store, policy_id) :
+		xstrfmt("%s/link-scope", ctx->store);
+	marker = xstrfmt("%s/link-git-audience", ctx->store);
+	if ((file && (!path || !cfg->git_routes || cfg->nr_allowed != 1)) ||
+	    (auto_scope && !cfg->git_routes)) {
+		rc = 2;
+		goto out;
+	}
+	if (fd < 0)
+		goto out;
+	if (flock(fd, LOCK_EX | LOCK_NB)) {
+		rc = errno == EWOULDBLOCK || errno == EAGAIN ? 0 : 7;
+		if (!rc && (path || all || alias || auto_scope)) {
+			error("link is already running; stop it with 'git xfile link --stop' before changing its scope");
+			rc = 3;
+		} else if (!rc) {
+			puts("XFile link is already running with its current snapshots; stop and start link to refresh.");
+		}
+		goto out;
+	}
+	project_lock = device_project_lock(cfg);
+	if (project_lock < 0) {
+		error("another checkout of this project may already be publishing on this device");
+		rc = 3;
+		goto out;
+	}
+	if (write_link_state(fd, 'R') < 0) {
+		rc = 7;
+		goto out;
+	}
+	if (xp_device_name(name)) {
+		rc = 4;
+		goto out;
+	}
+	if (!path && !all && !auto_scope) {
+		rc = load_scope(ctx, policy, marker, policy_id, name, &s, cfg->git_routes ? &automatic : NULL);
+		if (rc == 5) {
+			if (cfg->git_routes) {
+				automatic = 1;
+				rc = 0;
+			} else {
+				rc = xv_list(ctx, NULL, collect_scope, &s);
+				if (!rc)
+					rc = select_first_enrolled(&s);
+			}
+		}
+	} else if (!automatic) {
+		rc = xv_list(ctx, NULL, collect_scope, &s);
+		if (!rc && !s.nr)
+			rc = 5;
+	}
+	if (automatic) {
+		rc = xv_list_linkable(ctx, collect_scope, &s);
+		if ((!rc && !s.nr) || rc == 5) {
+			error("no directories eligible for automatic link; add a new directory or explicitly link an existing one with --dir=<path>");
+			rc = 5;
+		}
+	}
+	if (rc)
+		goto out;
+	if (alias) {
+		if (!xi_alias_ok(alias)) {
+			rc = 2;
+			goto out;
+		}
+		xsnprintf(name, sizeof(name), "%s", alias);
+	}
+	if (cfg->git_routes) {
+		if (!s.nr) {
+			rc = 5;
+			goto out;
+		}
+		{
+			struct activation a = { .marker = marker, .record = STRBUF_INIT };
+			if (!file) {
+				strbuf_addf(&a.record, "%s\n", policy_id);
+				format_scope(&a.record, name, &s, automatic);
+			}
+			rc = xg_publish_service(ctx, cfg, name, s.items, s.nr, fd, foreground,
+						file ? NULL : persist_activation, &a);
+			strbuf_release(&a.record);
+		}
+		goto out;
+	}
+	rc = xh_list(cfg, online, &count);
+	if (rc) {
+		error("project coordinator unavailable or enrollment rejected");
+		goto out;
+	}
+	{
+		struct strbuf record = STRBUF_INIT;
+		format_scope(&record, name, &s, 0);
+		rc = write_private(policy, &record);
+		strbuf_release(&record);
+	}
+	if (rc)
+		goto out;
+#ifndef NO_PTHREADS
+	if (!foreground) {
+		int ack[2];
+		pid_t pid;
+		char ready;
+		if (pipe(ack)) {
+			rc = 7;
+			goto out;
+		}
+		fflush(NULL);
+		pid = fork();
+		if (pid < 0) {
+			close(ack[0]);
+			close(ack[1]);
+			rc = 7;
+			goto out;
+		}
+		if (pid) {
+			close(ack[1]);
+			rc = read_in_full(ack[0], &ready, 1) == 1 && ready == 'R' ? 0 : 7;
+			close(ack[0]);
+			if (!rc) {
+				int64_t deadline = xp_monotonic_ms() + 10000;
+				do {
+					rc = xh_online(cfg, name);
+					if (rc != 5 || waitpid(pid, NULL, WNOHANG) == pid)
+						break;
+					sleep_millisec(100);
+				} while (xp_monotonic_ms() < deadline);
+				if (rc && write_link_state(fd, 'S') < 0) {
+					error_errno("unable to write the XFile publisher stop marker");
+					abort_failed_start(pid);
+					rc = 7;
+				}
+			}
+			if (!rc)
+				printf("Link started for %s; git xfile link --stop takes this checkout offline.\n", name);
+			goto out;
+		}
+		close(ack[0]);
+		if (setsid() < 0 || !freopen("/dev/null", "r", stdin) ||
+		    !freopen("/dev/null", "w", stdout) || !freopen("/dev/null", "w", stderr))
+			_exit(7);
+		if (pthread_create(&watcher, NULL, watch_stop, &fd))
+			_exit(7);
+		if (write_in_full(ack[1], "R", 1) != 1)
+			_exit(7);
+		close(ack[1]);
+		_exit(xp_link_serve(ctx, cfg, name, s.items, s.nr));
+	}
+	if (pthread_create(&watcher, NULL, watch_stop, &fd)) {
+		rc = 7;
+		goto out;
+	}
+	rc = xp_link_serve(ctx, cfg, name, s.items, s.nr);
+	pthread_cancel(watcher);
+	pthread_join(watcher, NULL);
+#else
+	(void)foreground;
+	rc = 2;
+#endif
+out:
+	if (fd >= 0)
+		close(fd);
+	if (project_lock >= 0)
+		close(project_lock);
+	free(marker);
+	free(policy);
+	free(s.items);
+	return rc;
+}
diff --git a/xfile/xflink-service.h b/xfile/xflink-service.h
new file mode 100644
index 0000000000..99cb9c4eba
--- /dev/null
+++ b/xfile/xflink-service.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_LINK_SERVICE_H
+#define XF_LINK_SERVICE_H
+#include "xfhub.h"
+/* The worktree store is already private and bound to the enrolled project. */
+int xl_publish(const struct xv_ctx *, const struct xh_config *, const char *alias,
+	       const char *path, int file, int all, int auto_scope, int foreground);
+int xl_stop(const struct xv_ctx *);
+#endif
diff --git a/xfile/xflink-transport.c b/xfile/xflink-transport.c
new file mode 100644
index 0000000000..eb64130eff
--- /dev/null
+++ b/xfile/xflink-transport.c
@@ -0,0 +1,237 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _DEFAULT_SOURCE
+#define _DEFAULT_SOURCE
+#endif
+#ifndef _POSIX_C_SOURCE
+#define _POSIX_C_SOURCE 200809L
+#endif
+#include "xflink-transport.h"
+#include "xfrelay.h"
+#include "xfrnet.h"
+#include <arpa/inet.h>
+#include <fcntl.h>
+#include <ifaddrs.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+/* IK pins the discovered publisher key and exposes the actual initiator
+ * key to the publisher. Prove group membership inside that channel, in
+ * both directions, including a fresh session key to prevent reuse. */
+static void proof(const struct xp_session *s, const struct xh_config *cfg,
+		  int client, int server_proof, unsigned char out[32])
+{
+	unsigned char transcript[8 + 16 + 32] = { 'X','F','L','I','N','K',5,0 };
+	transcript[7] = (unsigned char)server_proof;
+	memcpy(transcript + 8, cfg->workspace, 16);
+	memcpy(transcript + 24, client ? s->send_key : s->recv_key, 32);
+	xf_hmac(cfg->token, 32, transcript, sizeof(transcript), out);
+	xf_wipe(transcript, sizeof(transcript));
+}
+
+static int group_handshake(struct xp_session *s, const struct xh_config *cfg, int client)
+{
+	unsigned char tag[32], other[32];
+	size_t n;
+	unsigned diff = 0;
+	int rc = 6;
+	if (client) {
+		proof(s, cfg, client, 0, tag);
+		if (xp_send(s, tag, sizeof(tag)))
+			goto done;
+	}
+	proof(s, cfg, client, client, tag);
+	if (xp_recv(s, other, sizeof(other), &n) || n != sizeof(tag))
+		goto done;
+	for (size_t i = 0; i < sizeof(tag); i++)
+		diff |= tag[i] ^ other[i];
+	if (diff)
+		goto done;
+	if (!client) {
+		proof(s, cfg, client, 1, tag);
+		if (xp_send(s, tag, sizeof(tag)))
+			goto done;
+	}
+	s->deadline_ms = 0;
+	rc = 0;
+done:
+	xf_wipe(tag, sizeof(tag));
+	xf_wipe(other, sizeof(other));
+	return rc;
+}
+
+static int establish(struct xp_session *s, int fd, const struct xh_config *cfg,
+		     const unsigned char secret[32], const unsigned char *target,
+		     int timeout_ms)
+{
+	int64_t now = xp_monotonic_ms();
+	if (now < 0 || xp_handshake_until(s, fd, !!target, secret, target,
+					  cfg->workspace, now + timeout_ms))
+		return 6;
+	return group_handshake(s, cfg, !!target);
+}
+
+int xp_link_accept(struct xp_session *s, int fd, const struct xh_config *cfg,
+		   const unsigned char secret[32])
+{
+	return establish(s, fd, cfg, secret, NULL, 10000);
+}
+
+static const void *network_bytes(const struct sockaddr *addr)
+{
+	if (addr->sa_family == AF_INET)
+		return &((const struct sockaddr_in *)addr)->sin_addr;
+	return &((const struct sockaddr_in6 *)addr)->sin6_addr;
+}
+
+/* A remote participant may suggest a private LAN address only on a
+ * directly attached subnet. Never use the offered address as a hostname. */
+static int on_link(const char *text)
+{
+	unsigned char value[16];
+	int family = inet_pton(AF_INET, text, value) == 1 ? AF_INET : AF_INET6;
+	size_t len = family == AF_INET ? 4 : 16;
+	struct ifaddrs *list, *it;
+	int match = 0;
+	if (inet_pton(family, text, value) != 1 || getifaddrs(&list))
+		return 0;
+	for (it = list; it && !match; it = it->ifa_next) {
+		const unsigned char *addr, *mask;
+		unsigned diff = 0;
+		if (!it->ifa_addr || it->ifa_addr->sa_family != family ||
+		    !it->ifa_netmask || it->ifa_netmask->sa_family != family)
+			continue;
+		addr = network_bytes(it->ifa_addr);
+		mask = network_bytes(it->ifa_netmask);
+		for (size_t i = 0; i < len; i++)
+			diff |= (value[i] ^ addr[i]) & mask[i];
+		match = !diff;
+	}
+	freeifaddrs(list);
+	return match;
+}
+
+static int candidate(struct xp_session *s, const char *address, uint16_t port,
+		     const struct xh_config *cfg, const unsigned char secret[32],
+		     const unsigned char pub[32])
+{
+	unsigned char raw[16];
+	char tcp[96];
+	int fd;
+	if (inet_pton(AF_INET, address, raw) == 1)
+		snprintf(tcp, sizeof(tcp), "tcp:%s:%u", address, (unsigned)port);
+	else if (inet_pton(AF_INET6, address, raw) == 1)
+		snprintf(tcp, sizeof(tcp), "tcp:[%s]:%u", address, (unsigned)port);
+	else
+		return 5;
+	fd = xp_socket_open(tcp, 0);
+	if (fd < 0)
+		return 5;
+	if (!establish(s, fd, cfg, secret, pub, 1800)) {
+		return 0;
+	}
+	close(fd);
+	return 6;
+}
+
+static int git_candidate(struct xp_session *s, const char *addr, const struct xh_node *src,
+			 const struct xh_config *cfg, const unsigned char sk[32])
+{
+	int fd = xn_dial(addr, src->port);
+	if (fd < 0)
+		return 5;
+	if (!establish(s, fd, cfg, sk, src->pub, 1800))
+		return 0;
+	close(fd);
+	return 6;
+}
+
+static int git_reverse(struct xp_session *s, const struct xh_node *src,
+		       const struct xh_config *cfg, const unsigned char sk[32], int *kind)
+{
+	int fd = xn_reverse_take(src, sk);
+	if (fd < 0)
+		return 5;
+	if (!establish(s, fd, cfg, sk, src->pub, 3000)) {
+		if (kind)
+			*kind = 2;
+		return 0;
+	}
+	close(fd);
+	return 6;
+}
+
+static int git_connect(struct xp_session *s, const struct xh_config *base,
+		       const struct xh_node *src, const unsigned char sk[32],
+		       int prefer_reverse, int *kind)
+{
+	struct xh_config cfg = *base;
+	int rc = 5;
+	memcpy(cfg.token, src->token, sizeof(cfg.token));
+	if (prefer_reverse && !git_reverse(s, src, &cfg, sk, kind))
+		rc = 0;
+	else if (*src->local && !git_candidate(s, src->local, src, &cfg, sk))
+		rc = 0;
+	else if (*src->address && strcmp(src->address, src->local) &&
+		 !git_candidate(s, src->address, src, &cfg, sk))
+		rc = 0;
+	else if (!prefer_reverse)
+		rc = git_reverse(s, src, &cfg, sk, kind);
+	xf_wipe(cfg.token, sizeof(cfg.token));
+	return rc;
+}
+
+int xp_link_connect(struct xp_session *s, const struct xp_profile *p,
+		    const struct xp_node *node, const unsigned char secret[32], int *relayed)
+{
+	const struct xh_node *peer = p->linked_nodes + (node - p->nodes);
+	int fd, rc;
+	if (relayed)
+		*relayed = 0;
+	if (p->link->git_routes)
+		return git_connect(s, p->link, peer, secret, node->prefer_relay == 2, relayed);
+	if (peer->port >= 1024 && !p->link->relay_only && !node->prefer_relay) {
+		if (*peer->local && strcmp(peer->local, peer->address) &&
+		    on_link(peer->local) && !candidate(s, peer->local, peer->port, p->link, secret, node->pub))
+			return 0;
+		if (!candidate(s, peer->address, peer->port, p->link, secret, node->pub))
+			return 0;
+	}
+	fd = xh_dial(p->link, node->pub);
+	if (fd < 0)
+		return 5;
+	rc = establish(s, fd, p->link, secret, node->pub, 10000);
+	if (rc)
+		close(fd);
+	else if (relayed)
+		*relayed = 1;
+	return rc;
+}
+
+/* Ask the kernel for an unused port. Failure to listen never prevents an
+ * outbound-only publisher from using the coordinator. */
+int xp_link_listen(uint16_t *port)
+{
+	struct sockaddr_storage ss;
+	for (int i = 0; i < 2; i++) {
+		int family = i ? AF_INET : AF_INET6;
+		int fd = socket(family, SOCK_STREAM, 0), off = 0;
+		socklen_t n;
+		if (fd < 0)
+			continue;
+		memset(&ss, 0, sizeof(ss));
+		ss.ss_family = family;
+		n = family == AF_INET ? sizeof(struct sockaddr_in) : sizeof(struct sockaddr_in6);
+		if ((family == AF_INET6 && setsockopt(fd, IPPROTO_IPV6, IPV6_V6ONLY, &off, sizeof(off))) ||
+		    fcntl(fd, F_SETFD, FD_CLOEXEC) || bind(fd, (struct sockaddr *)&ss, n) ||
+		    listen(fd, XP_LINK_BACKLOG) || getsockname(fd, (struct sockaddr *)&ss, &n)) {
+			close(fd);
+			continue;
+		}
+		*port = ntohs(family == AF_INET ? ((struct sockaddr_in *)&ss)->sin_port :
+						 ((struct sockaddr_in6 *)&ss)->sin6_port);
+		return fd;
+	}
+	return -1;
+}
diff --git a/xfile/xflink-transport.h b/xfile/xflink-transport.h
new file mode 100644
index 0000000000..b020dc5a53
--- /dev/null
+++ b/xfile/xflink-transport.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_LINK_TRANSPORT_H
+#define XF_LINK_TRANSPORT_H
+#include "xfhub.h"
+
+#define XP_LINK_BACKLOG 16
+
+int xp_link_accept(struct xp_session *s, int fd, const struct xh_config *cfg,
+		   const unsigned char secret[32]);
+int xp_link_connect(struct xp_session *s, const struct xp_profile *p,
+		    const struct xp_node *node, const unsigned char secret[32], int *relayed);
+int xp_link_listen(uint16_t *port);
+#endif
diff --git a/xfile/xfnoise.c b/xfile/xfnoise.c
new file mode 100644
index 0000000000..82f8ec8a99
--- /dev/null
+++ b/xfile/xfnoise.c
@@ -0,0 +1,206 @@
+/* Noise_IK_25519_ChaChaPoly_SHA256. The workspace binds the session to its
+ * profile; at no point do we accept application data in a handshake message. */
+#ifndef _POSIX_C_SOURCE
+# define _POSIX_C_SOURCE 200809L
+#endif
+#include "xfpeer_int.h"
+#include <string.h>
+#include <errno.h>
+#include <sys/socket.h>
+#include <time.h>
+#include <poll.h>
+#include <limits.h>
+#ifndef MSG_NOSIGNAL
+# define MSG_NOSIGNAL 0
+#endif
+struct handshake {
+	unsigned char h[32], ck[32], key[32];
+};
+int64_t xp_monotonic_ms(void)
+{
+	struct timespec ts;
+	if (clock_gettime(CLOCK_MONOTONIC, &ts))
+		return -1;
+	return (int64_t)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
+}
+
+int xp_pair_io(int fd, void *buf, size_t n, int writing, int64_t deadline)
+{
+	unsigned char *p = buf;
+	while (n) {
+		int flags = 0;
+		ssize_t k;
+		if (deadline) {
+			struct pollfd pf = { fd, writing ? POLLOUT : POLLIN, 0 };
+			int64_t now = xp_monotonic_ms(), left = deadline - now;
+			int ready;
+			if (now < 0 || left <= 0)
+				return -1;
+			ready = poll(&pf, 1, left > INT_MAX ? INT_MAX : (int)left);
+			if (ready < 0 && errno == EINTR)
+				continue;
+			if (ready <= 0 || !(pf.revents & pf.events))
+				return -1;
+			flags = MSG_DONTWAIT;
+		}
+		k = writing ? send(fd, p, n, flags | MSG_NOSIGNAL) : recv(fd, p, n, flags);
+		if (deadline && k < 0 && (errno == EAGAIN || errno == EWOULDBLOCK))
+			continue;
+		if (k < 0 && errno == EINTR)
+			continue;
+		if (k <= 0)
+			return -1;
+		p += k;
+		n -= (size_t)k;
+	}
+	return 0;
+}
+static int frame_out(struct xp_session *s, const void *msg, size_t n)
+{
+	unsigned char size[2] = { (unsigned char)(n >> 8), (unsigned char)n };
+	return xp_pair_io(s->fd, size, 2, 1, s->deadline_ms) ||
+	       xp_pair_io(s->fd, (void *)msg, n, 1, s->deadline_ms);
+}
+static int frame_in(struct xp_session *s, void *msg, size_t capacity, size_t *size)
+{
+	unsigned char h[2];
+	if (xp_pair_io(s->fd, h, 2, 0, s->deadline_ms))
+		return -1;
+	*size = ((size_t)h[0] << 8) | h[1];
+	return *size > capacity || xp_pair_io(s->fd, msg, *size, 0, s->deadline_ms);
+}
+/* Handshake mix inputs are bounded by the encrypted static key (48 bytes). */
+static void mix_hash(struct handshake *s, const void *p, size_t len)
+{
+	unsigned char in[80];
+	memcpy(in, s->h, 32);
+	memcpy(in + 32, p, len);
+	xf_sha256(in, 32 + len, s->h);
+	xf_wipe(in, sizeof(in));
+}
+static int mix_dh(struct handshake *s, const unsigned char sk[32], const unsigned char pk[32])
+{
+	unsigned char dh[32], keys[64];
+	int rc = xf_x25519(dh, sk, pk);
+	if (!rc)
+		rc = xf_hkdf(s->ck, 32, dh, 32, NULL, 0, keys, 64);
+	if (!rc) {
+		memcpy(s->ck, keys, 32);
+		memcpy(s->key, keys + 32, 32);
+	}
+	xf_wipe(dh, 32);
+	xf_wipe(keys, 64);
+	return rc;
+}
+/* All handshake cipher operations immediately follow MixKey (nonce zero). */
+static int handshake_crypt(struct handshake *h, int encrypt, unsigned char *wire,
+			   unsigned char *clear, size_t len)
+{
+	unsigned char nonce[12] = { 0 };
+	int rc = encrypt ? xf_seal(h->key, nonce, h->h, 32, clear, len, wire, wire + len) :
+			   xf_open(h->key, nonce, h->h, 32, wire, len, wire + len, clear);
+	if (!rc)
+		mix_hash(h, wire, len + 16);
+	return rc;
+}
+int xp_handshake_until(struct xp_session *s, int fd, int initiator, const unsigned char secret[32],
+		 const unsigned char responder[32], const unsigned char workspace[16], int64_t deadline)
+{
+	static const char protocol[] = "Noise_IK_25519_ChaChaPoly_SHA256";
+	static const char label[] = "xfile/3 peer";
+	struct handshake h;
+	unsigned char eph[32], ep[32], rem_ep[32], m[96], local[32], keys[64];
+	unsigned char prologue[sizeof(label) - 1 + 16];
+	size_t n;
+	int rc = 6;
+	memset(s, 0, sizeof(*s));
+	s->fd = fd;
+	s->deadline_ms = deadline;
+	memcpy(prologue, label, sizeof(label) - 1);
+	memcpy(prologue + sizeof(label) - 1, workspace, 16);
+	memset(h.h, 0, 32);
+	if (sizeof(protocol) - 1 <= 32)
+		memcpy(h.h, protocol, sizeof(protocol) - 1);
+	else
+		xf_sha256(protocol, sizeof(protocol) - 1, h.h);
+	memcpy(h.ck, h.h, 32);
+	mix_hash(&h, prologue, sizeof(prologue));
+	xf_public(local, secret);
+	mix_hash(&h, initiator ? responder : local, 32);
+	if (xf_random(eph, 32))
+		goto done;
+	xf_public(ep, eph);
+	if (initiator) {
+		memcpy(s->remote, responder, 32);
+		memcpy(m, ep, 32);
+		mix_hash(&h, ep, 32);
+		if (mix_dh(&h, eph, responder) || handshake_crypt(&h, 1, m + 32, local, 32) ||
+		    mix_dh(&h, secret, responder) || handshake_crypt(&h, 1, m + 80, NULL, 0) ||
+		    frame_out(s, m, 96) || frame_in(s, m, 48, &n) || n != 48)
+			goto done;
+		memcpy(rem_ep, m, 32);
+		mix_hash(&h, rem_ep, 32);
+		if (mix_dh(&h, eph, rem_ep) || mix_dh(&h, secret, rem_ep) ||
+		    handshake_crypt(&h, 0, m + 32, NULL, 0))
+			goto done;
+	} else {
+		if (frame_in(s, m, 96, &n) || n != 96)
+			goto done;
+		memcpy(rem_ep, m, 32);
+		mix_hash(&h, rem_ep, 32);
+		if (mix_dh(&h, secret, rem_ep) || handshake_crypt(&h, 0, m + 32, s->remote, 32) ||
+		    mix_dh(&h, secret, s->remote) || handshake_crypt(&h, 0, m + 80, NULL, 0))
+			goto done;
+		memcpy(m, ep, 32);
+		mix_hash(&h, ep, 32);
+		if (mix_dh(&h, eph, rem_ep) || mix_dh(&h, eph, s->remote) ||
+		    handshake_crypt(&h, 1, m + 32, NULL, 0) || frame_out(s, m, 48))
+			goto done;
+	}
+	if (xf_hkdf(h.ck, 32, NULL, 0, NULL, 0, keys, sizeof(keys)))
+		goto done;
+	memcpy(s->send_key, keys + (initiator ? 0 : 32), 32);
+	memcpy(s->recv_key, keys + (initiator ? 32 : 0), 32);
+	rc = 0;
+done:
+	xf_wipe(&h, sizeof(h));
+	xf_wipe(eph, 32);
+	xf_wipe(keys, 64);
+	return rc;
+}
+int xp_handshake(struct xp_session *s, int fd, int initiator, const unsigned char secret[32],
+		 const unsigned char responder[32], const unsigned char workspace[16])
+{
+	return xp_handshake_until(s, fd, initiator, secret, responder, workspace, 0);
+}
+
+static void put_nonce(unsigned char nonce[12], uint64_t ctr)
+{
+	unsigned i;
+	memset(nonce, 0, 4);
+	for (i = 0; i < 8; ++i)
+		nonce[i + 4] = (unsigned char)(ctr >> (i * 8));
+}
+int xp_send(struct xp_session *s, const void *data, size_t len)
+{
+	unsigned char nonce[12], wire[XP_FRAME + 1 + 16];
+	int rc;
+	if (len > XP_FRAME + 1 || s->send_ctr == UINT64_MAX)
+		return 6;
+	put_nonce(nonce, s->send_ctr++);
+	rc = xf_seal(s->send_key, nonce, NULL, 0, data, len, wire, wire + len);
+	if (!rc)
+		rc = frame_out(s, wire, len + 16);
+	return rc ? 6 : 0;
+}
+int xp_recv(struct xp_session *s, void *msg, size_t cap, size_t *len)
+{
+	unsigned char nonce[12], wire[XP_FRAME + 1 + 16];
+	size_t n;
+	if (frame_in(s, wire, sizeof(wire), &n) || n < 16 || n - 16 > cap ||
+	    s->recv_ctr == UINT64_MAX)
+		return 6;
+	put_nonce(nonce, s->recv_ctr++);
+	*len = n - 16;
+	return xf_open(s->recv_key, nonce, NULL, 0, wire, n - 16, wire + n - 16, msg) ? 6 : 0;
+}
diff --git a/xfile/xfpair-store.h b/xfile/xfpair-store.h
new file mode 100644
index 0000000000..2790a19c26
--- /dev/null
+++ b/xfile/xfpair-store.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_PAIR_STORE_H
+#define XF_PAIR_STORE_H
+#include "xfpeer_int.h"
+
+/* Preparing a profile is read-only. A NULL workspace proposes a new sender
+ * workspace only when this checkout has no profile. An existing profile wins
+ * over the suggested local name and listening endpoint. */
+int xp_pair_prepare(const char *root, const char *name, const char *listen,
+		    const unsigned char *workspace, struct xp_profile *out);
+/* Read-only preflight and durable commit share pinned-peer validation.
+ * Both re-read under the directory lock; a changed profile can reject at
+ * either stage. */
+int xp_pair_check(const struct xp_profile *base, const char *alias,
+		  const unsigned char pub[32], const char *endpoint);
+int xp_pair_merge(const struct xp_profile *base, const char *alias,
+		  const unsigned char pub[32], const char *endpoint);
+
+#endif
diff --git a/xfile/xfpeer.c b/xfile/xfpeer.c
new file mode 100644
index 0000000000..93c1f4265c
--- /dev/null
+++ b/xfile/xfpeer.c
@@ -0,0 +1,2075 @@
+#include "posix-dir.h"
+#include "xfpeer_int.h"
+#include "xflink-transport.h"
+#include "xfrnet.h"
+#include "xfunicode.h"
+#include "xfrate.h"
+#include "xfrelay.h"
+#include "xfgrant.h"
+#include "xflan.h"
+#include "xfkeychain.h"
+#include "xfrange.h"
+#include "xfrate.h"
+#ifndef NO_PTHREADS
+#include <pthread.h>
+#endif
+#include <sys/socket.h>
+#include <sys/un.h>
+#include <sys/time.h>
+#include <sys/file.h>
+#include <dirent.h>
+#include <time.h>
+#include <sys/stat.h>
+#include <arpa/inet.h>
+#include <netdb.h>
+#include <poll.h>
+#include <fcntl.h>
+#include <errno.h>
+#include <unistd.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <inttypes.h>
+#include "parse.h"
+#ifndef O_CLOEXEC
+# define O_CLOEXEC 0
+#endif
+
+enum packet { LIST = 1,
+	      ITEM,
+	      END,
+	      GET,
+	      KEY,
+	      DATA,
+	      DENIED,
+	      COMPLETE };
+#define LIST_REFUSED 9 /* live authenticated peer, never eligible for offline fallback */
+#define OFFER_HEADER   90
+#define MAX_LIST_BYTES (16U * 1024U * 1024U)
+#define MAX_ITEM_BYTES (100ULL * 1024 * 1024 * 1024)
+struct offer {
+	struct xp_node *node;
+	char *path;
+	unsigned char share[16], version[16], owner[32];
+	uint64_t epoch, expires, bytes;
+	char kind;
+	int ranges;
+};
+struct offers {
+	struct offer *v;
+	size_t n, cap, pathbytes;
+};
+static void be64(unsigned char *p, uint64_t n)
+{
+	for (int i = 7; i >= 0; i--) {
+		p[i] = (unsigned char)n;
+		n >>= 8;
+	}
+}
+static uint64_t from_be(const unsigned char *p)
+{
+	uint64_t n = 0;
+	for (unsigned i = 0; i < 8; i++)
+		n = (n << 8) | p[i];
+	return n;
+}
+static int equal_ip(const char *a, const char *b)
+{
+	unsigned char x[16], y[16];
+	return !strcmp(a, b) || (inet_pton(AF_INET6, a, x) == 1 && inet_pton(AF_INET6, b, y) == 1 &&
+				 !memcmp(x, y, sizeof(x)));
+}
+static int match_host(const struct xp_node *node, const char *wanted)
+{
+	char host[XP_ENDPOINT], port[6];
+	unsigned char raw[16];
+	struct addrinfo hints = { 0 }, *res = NULL, *ai;
+	int match = 0;
+	if (!strcmp(node->endpoint, "receive:only"))
+		return 0;
+	if (!wanted || !strcmp(wanted, node->alias))
+		return 1;
+	if (xp_endpoint(node->endpoint, host, sizeof(host), port) != 0)
+		return 0;
+	if (equal_ip(host, wanted))
+		return 1;
+	/* Accept an explicit numeric IP for a configured DNS endpoint. The
+	 * subsequent connection still pins the full static public key. */
+	if (inet_pton(AF_INET, wanted, raw) != 1 && inet_pton(AF_INET6, wanted, raw) != 1)
+		return 0;
+	hints.ai_socktype = SOCK_STREAM;
+	if (getaddrinfo(host, port, &hints, &res))
+		return 0;
+	for (ai = res; ai && !match; ai = ai->ai_next) {
+		char ip[128];
+		if (!getnameinfo(ai->ai_addr, ai->ai_addrlen, ip, sizeof(ip), NULL, 0, NI_NUMERICHOST))
+			match = equal_ip(ip, wanted);
+	}
+	freeaddrinfo(res);
+	return match;
+}
+static int private_socket_parent(const char *path)
+{
+	char parent[XP_ENDPOINT], real[XV_PATH];
+	struct stat s;
+	char *end;
+	if (strlen(path) >= sizeof(parent))
+		return 0;
+	memcpy(parent, path, strlen(path) + 1);
+	end = strrchr(parent, '/');
+	if (!end || end == parent)
+		return 0;
+	*end = 0;
+	return realpath(parent, real) && !strcmp(real, parent) && !stat(parent, &s) &&
+	       S_ISDIR(s.st_mode) && s.st_uid == geteuid() && !(s.st_mode & 077);
+}
+static int uid_ok(int fd)
+{
+#if defined(__linux__)
+	struct ucred cred;
+	socklen_t n = sizeof(cred);
+	return !getsockopt(fd, SOL_SOCKET, SO_PEERCRED, &cred, &n) && n == sizeof(cred) && cred.uid == geteuid();
+#elif defined(__APPLE__) || defined(__FreeBSD__) || defined(__OpenBSD__) || defined(__NetBSD__)
+	uid_t uid;
+	gid_t gid;
+	return !getpeereid(fd, &uid, &gid) && uid == geteuid();
+#else
+	(void)fd;
+	return 0;
+#endif
+}
+int xn_socket_options(int fd)
+{
+	struct timeval tv = { 15, 0 };
+#if defined(SO_NOSIGPIPE)
+	int enabled = 1;
+	if (setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &enabled, sizeof(enabled)))
+		return -1;
+#endif
+	return fcntl(fd, F_SETFD, FD_CLOEXEC) ||
+	       setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv)) ||
+	       setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof(tv));
+}
+static int connect_deadline(int fd, struct sockaddr *sa, socklen_t len)
+{
+	int flags = fcntl(fd, F_GETFL), err = 0;
+	socklen_t n = sizeof(err);
+	struct pollfd p = { fd, POLLOUT, 0 };
+	if (flags < 0 || fcntl(fd, F_SETFL, flags | O_NONBLOCK) < 0)
+		return -1;
+	if (connect(fd, sa, len) < 0) {
+		int ready;
+		if (errno != EINPROGRESS)
+			return -1;
+		ready = poll(&p, 1, 3000);
+		if (!ready)
+			errno = ETIMEDOUT;
+		if (ready <= 0 || getsockopt(fd, SOL_SOCKET, SO_ERROR, &err, &n))
+			return -1;
+		if (err) {
+			errno = err;
+			return -1;
+		}
+	}
+	return fcntl(fd, F_SETFL, flags);
+}
+int xp_socket_open(const char *endpoint, int server)
+{
+	char host[XP_ENDPOINT], port[6];
+	struct addrinfo hints = { 0 }, *res = NULL, *ai;
+	int family = xp_endpoint(endpoint, host, sizeof(host), port), fd = -1, one = 1;
+	if (family < 0 || family >= 2)
+		return -1;
+	if (family == 1) {
+		struct sockaddr_un addr = { 0 };
+		if (!private_socket_parent(endpoint + 5))
+			return -1;
+		addr.sun_family = AF_UNIX;
+		memcpy(addr.sun_path, endpoint + 5, strlen(endpoint + 5) + 1);
+		fd = socket(AF_UNIX, SOCK_STREAM, 0);
+		if (fd < 0)
+			return -1;
+		if (!xn_socket_options(fd) && (server ? !bind(fd, (struct sockaddr *)&addr, sizeof(addr)) :
+						     !connect_deadline(fd, (struct sockaddr *)&addr, sizeof(addr)) && uid_ok(fd))) {
+			if (!server || (!chmod(addr.sun_path, 0600) && !listen(fd, 16)))
+				return fd;
+			/* The private socket directory is owned by this account. */
+			unlink(addr.sun_path);
+		}
+		close(fd);
+		return -1;
+	}
+	hints.ai_family = AF_UNSPEC;
+	hints.ai_socktype = SOCK_STREAM;
+	hints.ai_flags = AI_NUMERICSERV;
+	if (getaddrinfo(host, port, &hints, &res))
+		return -1;
+	for (ai = res; ai; ai = ai->ai_next) {
+		fd = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
+		if (fd < 0)
+			continue;
+		if (!xn_socket_options(fd)) {
+			if (server) {
+				setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one));
+				if (!bind(fd, ai->ai_addr, ai->ai_addrlen) && !listen(fd, 16))
+					break;
+			} else if (!connect_deadline(fd, ai->ai_addr, ai->ai_addrlen))
+				break;
+		}
+		close(fd);
+		fd = -1;
+	}
+	freeaddrinfo(res);
+	return fd;
+}
+struct listed_item {
+	struct listed_item *next;
+	unsigned char share[16], version[16], owner[32];
+	uint64_t epoch, expires, bytes;
+	char kind;
+	int received;
+	char path[];
+};
+struct listing {
+	struct listed_item *first, **tail;
+	size_t count, bytes;
+	int received_only;
+};
+static int enqueue_item(const struct xv_item *item, void *opaque)
+{
+	struct listing *l = opaque;
+	struct listed_item *n;
+	size_t len = strlen(item->path);
+	if (l->received_only && !item->received)
+		return 0;
+	if (!len || len >= XV_PATH || l->count >= 100000 || l->bytes + len >= MAX_LIST_BYTES)
+		return 6;
+	n = malloc(sizeof(*n) + len + 1);
+	if (!n)
+		return 7;
+	n->next = NULL;
+	memcpy(n->share, item->share, 16);
+	memcpy(n->version, item->version, 16);
+	memcpy(n->owner, item->owner, 32);
+	n->epoch = item->epoch;
+	n->expires = item->expires;
+	n->bytes = item->bytes;
+	n->kind = item->kind;
+	n->received = item->received;
+	memcpy(n->path, item->path, len + 1);
+	*l->tail = n;
+	l->tail = &n->next;
+	l->count++;
+	l->bytes += len;
+	return 0;
+}
+static int send_listing(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *p,
+			const unsigned char sk[32], const unsigned char pk[32])
+{
+	struct listing l = { 0 };
+	struct listed_item *node, *next;
+	unsigned char msg[OFFER_HEADER + XV_PATH];
+	int rc;
+	l.tail = &l.first;
+	rc = xv_list(ctx, s->remote, enqueue_item, &l);
+	l.received_only = 1;
+	if (!rc && !ctx->link)
+		rc = xv_list(ctx, NULL, enqueue_item, &l);
+	/* No local vault lock spans a network call to an owner or recipient. */
+	for (node = l.first; node; node = next) {
+		int policy = 5;
+		next = node->next;
+		if (!rc && node->received) {
+			struct xv_item item = { 0 };
+			memcpy(item.owner, node->owner, 32);
+			memcpy(item.share, node->share, 16);
+			memcpy(item.version, node->version, 16);
+			item.epoch = node->epoch;
+			item.expires = node->expires;
+			policy = xg_may_send(ctx, p, sk, s->remote, &item, 1);
+		} else if (!rc) {
+			policy = xv_allowed(ctx, s->remote, node->share, node->version, node->epoch);
+		}
+		if (policy && policy != 5)
+			rc = policy;
+		if (!policy) {
+			size_t len = strlen(node->path);
+			msg[0] = ITEM;
+			msg[1] = (unsigned char)node->kind;
+			memcpy(msg + 2, node->share, 16);
+			memcpy(msg + 18, node->version, 16);
+			be64(msg + 34, node->epoch);
+			be64(msg + 42, node->expires);
+			be64(msg + 50, node->bytes);
+			memcpy(msg + 58, node->received ? node->owner : pk, 32);
+			memcpy(msg + OFFER_HEADER, node->path, len);
+			rc = xp_send(s, msg, OFFER_HEADER + len);
+		}
+		free(node);
+	}
+	return rc;
+}
+static int send_code(struct xp_session *s, unsigned char code)
+{
+	return xp_send(s, &code, 1);
+}
+/* The authenticated sender compares the prefix before it accepts a resume.
+ * The recipient still verifies the complete object under its content key. */
+static int prefix_hash(int fd, uint64_t count, unsigned char hash[32])
+{
+	unsigned char buf[32768];
+	struct xf_sha256_ctx h;
+	if (lseek(fd, 0, SEEK_SET) < 0)
+		return 7;
+	xf_sha256_init(&h);
+	while (count) {
+		size_t need = count > sizeof(buf) ? sizeof(buf) : (size_t)count;
+		ssize_t n = read(fd, buf, need);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0)
+			return 7;
+		xf_sha256_update(&h, buf, (size_t)n);
+		count -= (size_t)n;
+	}
+	xf_sha256_final(&h, hash);
+	return 0;
+}
+static int serve_legacy(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *profile,
+			const unsigned char secret[32], const unsigned char *request, int delegated)
+{
+	unsigned char frame[XP_FRAME + 1], prefix[32];
+	struct xv_item cached = { 0 };
+	struct stat sb;
+	uint64_t epoch, offset;
+	int fd = -1, rc;
+	epoch = from_be(request + 33);
+	if (delegated) {
+		memcpy(cached.owner, request + 81, 32);
+		memcpy(cached.share, request + 1, 16);
+		memcpy(cached.version, request + 17, 16);
+		cached.epoch = epoch;
+		rc = xg_authorize(profile, secret, s->remote, &cached, 1);
+		if (!rc)
+			rc = xv_cached(ctx, cached.owner, cached.share, cached.version, epoch, &fd, NULL);
+	} else
+		rc = xv_export(ctx, s->remote, request + 1, request + 17, epoch, &fd, frame + 1);
+	if (rc)
+		return send_code(s, DENIED);
+	offset = from_be(request + 41);
+	if (fstat(fd, &sb) || !S_ISREG(sb.st_mode) || sb.st_size < 0) {
+		close(fd);
+		xf_wipe(frame + 1, 32);
+		return 7;
+	}
+	if (offset > (uint64_t)sb.st_size)
+		offset = 0;
+	if (offset && (prefix_hash(fd, offset, prefix) || memcmp(prefix, request + 49, 32)))
+		offset = 0;
+	if (lseek(fd, (off_t)offset, SEEK_SET) < 0 ||
+	    (delegated ? xg_may_send(ctx, profile, secret, s->remote, &cached, 0) :
+			 xv_allowed(ctx, s->remote, request + 1, request + 17, epoch))) {
+		xf_wipe(frame + 1, 32);
+		close(fd);
+		return send_code(s, DENIED);
+	}
+	if (delegated) {
+		frame[0] = XG_NO_KEY;
+		be64(frame + 1, offset);
+		rc = xp_send(s, frame, 9);
+	} else {
+		frame[0] = KEY;
+		be64(frame + 33, offset);
+		rc = xv_digest(ctx, s->remote, request + 1, request + 17, epoch, frame + 41);
+		if (!rc)
+			rc = xp_send(s, frame, 73);
+	}
+	xf_wipe(frame + 1, 32);
+	while (!rc) {
+		ssize_t nr;
+		/* The open object remains immutable. Permission is live, including
+		 * immediately before issuing the final commit-to-receive message. */
+		if ((delegated ? xg_may_send(ctx, profile, secret, s->remote, &cached, 0) :
+				 xv_allowed(ctx, s->remote, request + 1, request + 17, epoch))) {
+			rc = send_code(s, DENIED);
+			break;
+		}
+		do {
+			nr = read(fd, frame + 1, XP_FRAME);
+		} while (nr < 0 && errno == EINTR);
+		if (nr < 0) {
+			rc = 7;
+			break;
+		}
+		if (!nr) {
+			rc = send_code(s, COMPLETE);
+			break;
+		}
+		frame[0] = DATA;
+		rc = xp_send(s, frame, (size_t)nr + 1);
+	}
+	close(fd);
+	return rc;
+}
+static int serve_request(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *profile,
+			 const unsigned char secret[32], const unsigned char public_key[32])
+{
+	unsigned char request[113];
+	int delegated = 0;
+	size_t n;
+	int slot, rc;
+	if (xp_recv(s, request, sizeof(request), &n) || !n)
+		return 6;
+	if (n == 1 && (request[0] == LIST || request[0] == XR_LIST)) {
+		if (!xr_allow_list(s->remote))
+			return send_code(s, DENIED);
+		rc = send_listing(ctx, s, profile, secret, public_key);
+		if (!rc && request[0] == XR_LIST) {
+#ifdef NO_PTHREADS
+			const unsigned char caps[2] = { XR_CAPS, 1 };
+#else
+			const unsigned char caps[2] = { XR_CAPS, 4 };
+#endif
+			return xp_send(s, caps, sizeof(caps));
+		}
+		return rc ? rc : send_code(s, END);
+	}
+	if (ctx->link && request[0] != GET &&
+	    !(request[0] == XR_OPEN && n == 73 && !memcmp(request + 41, public_key, 32)))
+		return send_code(s, DENIED);
+	if (request[0] == XR_OPEN)
+		return xp_range_serve(ctx, s, profile, secret, public_key, request, n);
+	if (request[0] == XG_LEASE || request[0] == XG_ISSUE)
+		return xg_control(ctx, s, request, n);
+	delegated = n == 113 && request[0] == XG_DEPUTY_GET;
+	if (!delegated && (n != 81 || request[0] != GET))
+		return 6;
+	slot = xr_stream_slot(1);
+	if (slot < 0)
+		return send_code(s, DENIED);
+	rc = serve_legacy(ctx, s, profile, secret, request, delegated);
+	xr_stream_release(slot);
+	return rc;
+}
+/* Keep a per-address lock for the lifetime of the listener. A process
+ * killed by a signal can leave a Unix socket directory entry behind.
+ * Only remove it after confirming it is an unserved socket of this uid. */
+static int unix_server_lock(const char *endpoint)
+{
+	char path[XP_ENDPOINT + 8];
+	struct sockaddr_un addr = { 0 };
+	struct stat sb, again;
+	int fd = -1, probe = -1, error;
+	const char *sock = endpoint + 5;
+	if (!private_socket_parent(sock) || snprintf(path, sizeof(path), "%s.lock", sock) >= (int)sizeof(path))
+		return -1;
+	fd = open(path, O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
+	if (fd < 0 || fstat(fd, &sb) || !S_ISREG(sb.st_mode) || sb.st_uid != geteuid() ||
+	    (sb.st_mode & 077) || sb.st_nlink != 1 || flock(fd, LOCK_EX | LOCK_NB))
+		goto fail;
+	if (lstat(sock, &sb) < 0) {
+		if (errno == ENOENT)
+			return fd;
+		goto fail;
+	}
+	if (!S_ISSOCK(sb.st_mode) || sb.st_uid != geteuid())
+		goto fail;
+	addr.sun_family = AF_UNIX;
+	memcpy(addr.sun_path, sock, strlen(sock) + 1);
+	probe = socket(AF_UNIX, SOCK_STREAM, 0);
+	if (probe < 0 || fcntl(probe, F_SETFL, O_NONBLOCK) < 0)
+		goto fail;
+	if (!connect(probe, (struct sockaddr *)&addr, sizeof(addr)))
+		goto fail;
+	error = errno;
+	if (error != ECONNREFUSED || lstat(sock, &again) || sb.st_ino != again.st_ino ||
+	    sb.st_dev != again.st_dev || unlink(sock))
+		goto fail;
+	close(probe);
+	return fd;
+fail:
+	if (probe >= 0)
+		close(probe);
+	if (fd >= 0)
+		close(fd);
+	return -1;
+}
+struct listener_state {
+	const struct xv_ctx *ctx;
+	const struct xp_profile *profile;
+	const unsigned char *sk, *pk;
+	const struct xv_item *offers;
+	size_t offer_count;
+	int (*allowed)(void *, const unsigned char[32]);
+	void *allow_arg;
+#ifndef NO_PTHREADS
+	pthread_mutex_t lock;
+	pthread_cond_t idle;
+	unsigned clients, authenticated;
+	uint64_t last_done;
+	int active[16]; /* Git-mode workers can terminate a scoped session at expiry. */
+#endif
+};
+struct accepted {
+	struct listener_state *state;
+	int fd;
+};
+static void *serve_client(void *opaque)
+{
+	struct accepted *job = opaque;
+	struct listener_state *server = job->state;
+	const struct xp_profile *p = server->profile;
+	int fd = job->fd;
+	struct xp_profile live;
+	struct xp_session s;
+	free(job);
+	if (p->link) {
+		if (!xn_socket_options(fd) && !xp_link_accept(&s, fd, p->link, server->sk) &&
+		    (!server->allowed || server->allowed(server->allow_arg, s.remote))) {
+			struct xv_link_grant grant = {
+				.peer = s.remote, .offers = server->offers, .count = server->offer_count,
+				.file_recipient = p->link->git_routes && p->link->nr_allowed == 1 ?
+					p->link->allowed[0] : NULL
+			};
+			struct xv_ctx scoped = *server->ctx;
+			scoped.link = &grant;
+#ifndef NO_PTHREADS
+			pthread_mutex_lock(&server->lock);
+			server->authenticated++;
+			pthread_mutex_unlock(&server->lock);
+#endif
+			serve_request(&scoped, &s, p, server->sk, server->pk);
+#ifndef NO_PTHREADS
+			pthread_mutex_lock(&server->lock);
+			server->authenticated--;
+			server->last_done = (uint64_t)time(NULL);
+			pthread_mutex_unlock(&server->lock);
+#endif
+		}
+	} else if (!xn_socket_options(fd) && (strncmp(p->listen, "unix:", 5) || uid_ok(fd)) &&
+	    !xp_load_profile(&live) && !strcmp(live.root, p->root) &&
+	    !strcmp(live.listen, p->listen) && !memcmp(live.workspace, p->workspace, 16) &&
+	    !xp_handshake(&s, fd, 0, server->sk, NULL, p->workspace)) {
+		for (size_t i = 0; i < live.count; i++) {
+			if (!memcmp(s.remote, live.nodes[i].pub, 32)) {
+				serve_request(server->ctx, &s, &live, server->sk, server->pk);
+				break;
+			}
+		}
+	}
+	xf_wipe(&s, sizeof(s));
+#ifndef NO_PTHREADS
+	pthread_mutex_lock(&server->lock);
+	for (unsigned i = 0; i < server->clients; i++) {
+		if (server->active[i] == fd) {
+			server->active[i] = server->active[server->clients - 1];
+			break;
+		}
+	}
+	close(fd);
+	server->clients--;
+	pthread_cond_broadcast(&server->idle);
+	pthread_mutex_unlock(&server->lock);
+#else
+	close(fd);
+#endif
+	return NULL;
+}
+static void dispatch(struct listener_state *state, int fd)
+{
+	struct accepted *job = malloc(sizeof(*job));
+#ifndef NO_PTHREADS
+	pthread_t worker;
+#endif
+	if (!job) {
+		close(fd);
+		return;
+	}
+	job->state = state;
+	job->fd = fd;
+#ifndef NO_PTHREADS
+	pthread_mutex_lock(&state->lock);
+	/* Includes short control and handshake connections. Eight data slots
+	 * are shared separately by all processes belonging to this device. */
+	if (state->clients >= 16 || pthread_create(&worker, NULL, serve_client, job)) {
+		close(fd);
+		free(job);
+	} else {
+		state->active[state->clients++] = fd;
+		pthread_detach(worker);
+	}
+	pthread_mutex_unlock(&state->lock);
+#else
+	serve_client(job);
+#endif
+}
+
+int xp_serve(const struct xv_ctx *ctx, int prebound)
+{
+	struct xp_profile p;
+	unsigned char sk[32], pk[32];
+	struct listener_state state = {
+		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk,
+#ifndef NO_PTHREADS
+		.lock = PTHREAD_MUTEX_INITIALIZER, .idle = PTHREAD_COND_INITIALIZER
+#endif
+	};
+	int listening = -1, lan_fd = -1, unix_lock = -1, relay, rc = xp_load_profile(&p);
+	if (rc || !ctx || strcmp(p.root, ctx->root))
+		return 4;
+	if (xp_load_secret(sk))
+		return 4;
+	xf_public(pk, sk);
+	relay = !strncmp(p.listen, "relay:", 6);
+	if (!strncmp(p.listen, "unix:", 5) && (unix_lock = unix_server_lock(p.listen)) < 0) {
+		xf_wipe(sk, 32);
+		return 5;
+	}
+	if (!relay)
+		listening = prebound >= 0 ? prebound : xp_socket_open(p.listen, 1);
+	if (!relay && listening < 0) {
+		if (unix_lock >= 0)
+			close(unix_lock);
+		xf_wipe(sk, 32);
+		return 5;
+	}
+	if (p.discovery[0] && !relay && (lan_fd = xp_lan_open(&p)) < 0) {
+		if (prebound < 0)
+			close(listening);
+		if (unix_lock >= 0)
+			close(unix_lock);
+		xf_wipe(sk, 32);
+		return 5;
+	}
+	for (;;) {
+		int fd = relay ? xp_relay_stream(p.listen, 1) : xp_lan_accept(listening, lan_fd, &p);
+		if (fd < 0) {
+			if (relay) {
+				sleep(1);
+				continue;
+			}
+			if (errno == EINTR || errno == EAGAIN || errno == EWOULDBLOCK)
+				continue;
+			rc = 5;
+			break;
+		}
+		dispatch(&state, fd);
+	}
+#ifndef NO_PTHREADS
+	pthread_mutex_lock(&state.lock);
+	while (state.clients)
+		pthread_cond_wait(&state.idle, &state.lock);
+	pthread_mutex_unlock(&state.lock);
+	pthread_cond_destroy(&state.idle);
+	pthread_mutex_destroy(&state.lock);
+#endif
+	if (lan_fd >= 0)
+		close(lan_fd);
+	if (listening >= 0 && prebound < 0)
+		close(listening);
+	if (unix_lock >= 0) {
+		unlink(p.listen + 5);
+		close(unix_lock);
+	}
+	xf_wipe(sk, 32);
+	return rc;
+}
+#ifndef NO_PTHREADS
+struct direct_listener {
+	struct listener_state *server;
+	int fd;
+};
+
+static void *accept_direct(void *data)
+{
+	struct direct_listener *listener = data;
+	for (;;) {
+		int fd = accept(listener->fd, NULL, NULL);
+		if (fd >= 0)
+			dispatch(listener->server, fd);
+		else if (errno != EINTR && errno != ECONNABORTED)
+			break;
+	}
+	return NULL;
+}
+#endif
+
+int xp_link_serve(const struct xv_ctx *ctx, const struct xh_config *cfg, const char *name,
+		  const struct xv_item *offers, size_t count)
+{
+	struct xp_profile p = { .link = cfg };
+	unsigned char sk[32], pk[32];
+	uint16_t port = 0;
+	struct listener_state server = {
+		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk, .offers = offers, .offer_count = count,
+#ifndef NO_PTHREADS
+		.lock = PTHREAD_MUTEX_INITIALIZER, .idle = PTHREAD_COND_INITIALIZER
+#endif
+	};
+#ifndef NO_PTHREADS
+	struct direct_listener listener = { .server = &server, .fd = -1 };
+	pthread_t direct;
+#endif
+	if (count > XV_PAIR_MAX || (count && !offers) || xp_load_secret(sk))
+		return 4;
+	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
+	xf_public(pk, sk);
+#ifndef NO_PTHREADS
+	if (!cfg->relay_only)
+		listener.fd = xp_link_listen(&port);
+	if (listener.fd >= 0 && pthread_create(&direct, NULL, accept_direct, &listener)) {
+		close(listener.fd);
+		port = 0;
+	}
+#endif
+	fprintf(stderr, "XFile link: publishing as %s; keep this process running.\n", name);
+	for (;;) {
+		int fd = xh_offer(cfg, name, port);
+		if (fd >= 0)
+			dispatch(&server, fd);
+		else
+			sleep(1);
+	}
+}
+
+/* A reverse TCP connection changes the caller of connect(2), not the
+ * Noise roles: the recipient still initiates IK and pins the publisher. */
+static int reverse_recipient(void *arg, const unsigned char peer[32])
+{
+	return !memcmp(arg, peer, 32);
+}
+
+static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
+		     const struct xv_item *offers, size_t count, int listener,
+		     int (*allowed)(void *, const unsigned char[32]), void *allow_arg,
+		     const struct xg_route *route, const unsigned char challenge[16],
+		     uint64_t until, const unsigned char secret[32], int ready_fd, int background)
+{
+	unsigned char sk[32], pk[32];
+	struct xp_profile p = { .link = cfg };
+	struct listener_state state = {
+		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk, .offers = offers,
+		.offer_count = count, .allowed = allowed, .allow_arg = allow_arg,
+#ifndef NO_PTHREADS
+		.lock = PTHREAD_MUTEX_INITIALIZER, .idle = PTHREAD_COND_INITIALIZER
+#endif
+	};
+	int prefer_wan = 0, claimed = 0, rc = 0;
+	if (!cfg->git_routes || (count && !offers) || count > XV_PAIR_MAX || !secret) {
+		fputs("xfile: invalid XFile data worker configuration\n", stderr);
+		return 4;
+	}
+	/* These workers run after fork. In particular, calling the macOS
+	 * Keychain here can abort before the first connection is accepted. */
+	memcpy(sk, secret, sizeof(sk));
+	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
+	xf_public(pk, sk);
+	if (ready_fd >= 0) {
+		int listening;
+		ssize_t written;
+		int fd;
+		if (route) {
+			fputs("xfile: reverse XFile data worker cannot acknowledge a direct listener\n", stderr);
+			close(ready_fd);
+			xf_wipe(sk, sizeof(sk));
+			return 7;
+		}
+		/* xp_link_listen() already bound and listened on this socket.
+		 * Repeating listen preserves its port and confirms that the worker
+		 * can accept connections. SO_ACCEPTCONN is not a portable query:
+		 * Darwin can define it yet reject getsockopt with ENOPROTOOPT. */
+		do {
+			listening = listen(listener, XP_LINK_BACKLOG);
+		} while (listening < 0 && errno == EINTR);
+		if (listening < 0) {
+			int saved_errno = errno;
+			fprintf(stderr, "xfile: cannot listen on XFile data socket: %s (errno %d)\n",
+				strerror(saved_errno), saved_errno);
+			close(ready_fd);
+			xf_wipe(sk, sizeof(sk));
+			return 7;
+		}
+		/* Do not keep a caller's capture pipe or terminal open after ready.
+		 * Failures above remain visible even for a background publication. */
+		fd = background ? open("/dev/null", O_WRONLY) : -1;
+		if (background && (fd < 0 || dup2(fd, STDERR_FILENO) < 0)) {
+			perror("xfile: cannot detach XFile data worker diagnostics");
+			if (fd >= 0)
+				close(fd);
+			close(ready_fd);
+			xf_wipe(sk, sizeof(sk));
+			return 7;
+		}
+		if (fd >= 0 && fd != STDERR_FILENO)
+			close(fd);
+		do {
+			written = write(ready_fd, "R", 1);
+		} while (written < 0 && errno == EINTR);
+		close(ready_fd);
+		if (written != 1) {
+			xf_wipe(sk, sizeof(sk));
+			return 7;
+		}
+	}
+	for (;;) {
+		int fd;
+		if (route) {
+			const char *candidate[2] = { route->lan, route->wan };
+			time_t now = time(NULL);
+			uint64_t expire = until;
+			int64_t wait_ms;
+#ifndef NO_PTHREADS
+			/* Freshness gates first contact. Let an authenticated live
+			 * transfer finish even on a slow link; keep a bounded
+			 * reconnection window for the next directory or lane. */
+			pthread_mutex_lock(&state.lock);
+			if (state.authenticated)
+				expire = (uint64_t)now + 180;
+			else if (state.last_done && state.last_done + 180 > expire)
+				expire = state.last_done + 180;
+			pthread_mutex_unlock(&state.lock);
+#endif
+			if (now < 0 || (uint64_t)now >= expire)
+				break;
+			wait_ms = (int64_t)(expire - (uint64_t)now) * 1000;
+			if (wait_ms > (claimed ? 12000 : 3600))
+				wait_ms = claimed ? 12000 : 3600;
+			if (!candidate[prefer_wan][0])
+				prefer_wan = !prefer_wan;
+			fd = xn_dial(candidate[prefer_wan], route->port);
+			if (fd < 0 || xn_reverse_offer(fd, cfg->token, pk, allow_arg, challenge,
+						      xp_monotonic_ms() + wait_ms)) {
+				if (fd >= 0)
+					close(fd);
+				if (!claimed && candidate[!prefer_wan][0] &&
+				    strcmp(candidate[0], candidate[1]))
+					prefer_wan = !prefer_wan;
+				sleep(1);
+				continue;
+			}
+			claimed = 1;
+		} else {
+			struct pollfd pf = { listener, POLLIN, 0 };
+			int ready = poll(&pf, 1, -1);
+			if (ready < 0 && errno == EINTR)
+				continue;
+			if (ready <= 0 || !(pf.revents & POLLIN)) {
+				rc = 5;
+				break;
+			}
+			fd = accept(listener, NULL, NULL);
+			if (fd < 0) {
+				if (errno == EINTR || errno == EAGAIN || errno == EWOULDBLOCK ||
+				    errno == ECONNABORTED)
+					continue;
+				rc = 5;
+				break;
+			}
+			if (fcntl(fd, F_SETFL, 0) < 0) {
+				close(fd);
+				continue;
+			}
+		}
+		dispatch(&state, fd);
+	}
+#ifndef NO_PTHREADS
+	pthread_mutex_lock(&state.lock);
+	for (unsigned i = 0; i < state.clients; i++)
+		shutdown(state.active[i], SHUT_RDWR);
+	while (state.clients)
+		pthread_cond_wait(&state.idle, &state.lock);
+	pthread_mutex_unlock(&state.lock);
+	pthread_cond_destroy(&state.idle);
+	pthread_mutex_destroy(&state.lock);
+#endif
+	xf_wipe(sk, sizeof(sk));
+	return rc;
+}
+
+int xn_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
+	     const struct xv_item *offers, size_t count, int listener,
+	     const unsigned char secret[32], int ready_fd, int background,
+	     int (*allowed)(void *, const unsigned char[32]), void *arg)
+{
+	return git_serve(ctx, cfg, offers, count, listener, allowed, arg, NULL, NULL, 0,
+			 secret, ready_fd, background);
+}
+
+int xn_reverse_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
+		     const struct xv_item *offers, size_t count, const struct xg_route *route,
+		     const unsigned char recipient[32], const unsigned char challenge[16],
+		     uint64_t until, const unsigned char secret[32])
+{
+	unsigned char peer[32];
+	memcpy(peer, recipient, sizeof(peer));
+	return git_serve(ctx, cfg, offers, count, -1, reverse_recipient, peer,
+			 route, challenge, until, secret, -1, 0);
+}
+
+int xp_service(const struct xv_ctx *ctx, int argc, const char **argv)
+{
+	if (argc == 2 && !strcmp(argv[0], "keychain") && !strcmp(argv[1], "import"))
+		return xp_keychain_import();
+	if (argc == 2 && !strcmp(argv[0], "identity") &&
+	    (!strcmp(argv[1], "show") || !strcmp(argv[1], "init")))
+		return xp_ident(!strcmp(argv[1], "init"));
+	if (argc == 4 && !strcmp(argv[0], "config") &&
+	    (!strcmp(argv[1], "check") || !strcmp(argv[1], "import")) && !strcmp(argv[2], "--file"))
+		return xp_config(argv[3], !strcmp(argv[1], "import"));
+	if (argc == 2 && !strcmp(argv[0], "run") && !strcmp(argv[1], "--role=peer"))
+		return xp_serve(ctx, -1);
+	return 2;
+}
+int xp_connect_session(struct xp_session *s, const struct xp_profile *p,
+		       const struct xp_node *node, const unsigned char sk[32])
+{
+	unsigned long long start = xr_clock_ms();
+	unsigned attempt = 0;
+	int relay = !strncmp(node->endpoint, "relay:", 6);
+	int fd, rc;
+	if (p->link)
+		return xp_link_connect(s, p, node, sk, NULL);
+	/* A failed authenticated relay-admission or Noise handshake is final.
+	 * Only retry transient dial failures on the already selected endpoint. */
+	do {
+		fd = relay ? xp_relay_stream(node->endpoint, 0) : xp_socket_open(node->endpoint, 0);
+		if (fd >= 0)
+			break;
+		if (relay || !xr_retry_dial(errno, attempt++, start))
+			return 5;
+	} while (1);
+	rc = xp_handshake(s, fd, 1, sk, node->pub, p->workspace);
+	if (rc)
+		close(fd);
+	return rc;
+}
+void xp_disconnect(struct xp_session *s)
+{
+	close(s->fd);
+	xf_wipe(s, sizeof(*s));
+}
+static int collect(struct offers *set, unsigned char *msg, size_t n, struct xp_node *node)
+{
+	size_t len = n - OFFER_HEADER;
+	char path[XV_PATH];
+	struct offer *o;
+	if (!len || len >= XV_PATH || memchr(msg + OFFER_HEADER, 0, len) ||
+	    (msg[1] != 'd' && msg[1] != 'f') || from_be(msg + 50) > MAX_ITEM_BYTES ||
+	    set->n >= 100000 || set->pathbytes + len >= MAX_LIST_BYTES)
+		return 6;
+	memcpy(path, msg + OFFER_HEADER, len);
+	path[len] = 0;
+	if (!xv_path_ok(path))
+		return 6;
+	if (set->n == set->cap) {
+		size_t cap = set->cap ? set->cap * 2 : 16;
+		struct offer *grow = realloc(set->v, cap * sizeof(*grow));
+		if (!grow)
+			return 7;
+		set->v = grow;
+		set->cap = cap;
+	}
+	o = set->v + set->n;
+	o->path = strdup(path);
+	if (!o->path)
+		return 7;
+	set->n++;
+	set->pathbytes += len;
+	o->node = node;
+	o->kind = (char)msg[1];
+	memcpy(o->owner, msg + 58, 32);
+	memcpy(o->share, msg + 2, 16);
+	memcpy(o->version, msg + 18, 16);
+	o->epoch = from_be(msg + 34);
+	o->expires = from_be(msg + 42);
+	o->bytes = from_be(msg + 50);
+	return 0;
+}
+static int query_list_mode(int modern, int *legacy, struct offers *set, const struct xp_profile *p, struct xp_node *node,
+		      const unsigned char sk[32])
+{
+	struct xp_session s;
+	unsigned char msg[OFFER_HEADER + XV_PATH];
+	int relayed = 0;
+	int rc = p->link ? xp_link_connect(&s, p, node, sk, &relayed) :
+		xp_connect_session(&s, p, node, sk);
+	size_t start = set->n, n;
+	if (rc)
+		return rc;
+	if (p->link) {
+		node->prefer_relay = relayed;
+		fprintf(stderr, "xfile: %s via %s\n", node->alias,
+			relayed == 2 ? "reverse direct" : relayed ? "coordinator" : "direct");
+	}
+	rc = send_code(&s, modern ? XR_LIST : LIST);
+	while (!rc) {
+		rc = xp_recv(&s, msg, sizeof(msg), &n);
+		if (rc) {
+			/* The legacy dispatcher closes authenticated streams on unknown
+			 * requests. Only an unopened inventory can retry legacy LIST. */
+			if (set->n == start && modern)
+				*legacy = 1;
+			break;
+		}
+		if (n == 1 && msg[0] == DENIED) {
+			rc = LIST_REFUSED;
+			break;
+		}
+		if (modern && n == 2 && msg[0] == XR_CAPS && msg[1] && msg[1] <= 4) {
+			for (size_t i = start; i < set->n; i++)
+				set->v[i].ranges = msg[1];
+			break;
+		}
+		if (!modern && n == 1 && msg[0] == END)
+			break;
+		if (n <= OFFER_HEADER || msg[0] != ITEM) {
+			rc = 6;
+			break;
+		}
+		rc = collect(set, msg, n, node);
+		if (!rc) set->v[set->n - 1].ranges = 0;
+	}
+	if (rc) {
+		while (set->n > start) {
+			char *path = set->v[--set->n].path;
+			set->pathbytes -= strlen(path);
+			free(path);
+		}
+	}
+	xp_disconnect(&s);
+	return rc;
+}
+static int query_list(struct offers *set, const struct xp_profile *p, struct xp_node *node,
+		      const unsigned char sk[32])
+{
+	int legacy = 0, rc = query_list_mode(1, &legacy, set, p, node, sk);
+	if (rc && legacy)
+		rc = query_list_mode(0, &legacy, set, p, node, sk);
+	return rc;
+}
+static int matches(const struct offer *o, const char *dir, const char *file)
+{
+	const char *leaf;
+	if (file)
+		return o->kind == 'f' && !strcmp(o->path, file);
+	if (!dir)
+		return 1;
+	if (o->kind != 'd')
+		return 0;
+	if (!strcmp(o->path, dir))
+		return 1;
+	leaf = strrchr(o->path, '/');
+	return leaf && !strchr(dir, '/') && !strcmp(leaf + 1, dir);
+}
+static void json_string(const char *s)
+{
+	putchar('"');
+	for (; *s; s++) {
+		unsigned char c = (unsigned char)*s;
+		if (c < 32)
+			printf("\\u%04x", (unsigned)c);
+		else {
+			if (c == '"' || c == '\\')
+				putchar('\\');
+			putchar(c);
+		}
+	}
+	putchar('"');
+}
+struct partial {
+	int dir, fd;
+	char name[88];
+};
+static int private_dir(int fd)
+{
+	struct stat sb;
+	return fd >= 0 && !fstat(fd, &sb) && S_ISDIR(sb.st_mode) &&
+	       sb.st_uid == geteuid() && !(sb.st_mode & 077);
+}
+static int clean_old_parts(int dirfd, int discard_all)
+{
+	DIR *dir;
+	struct dirent *e;
+	time_t now = time(NULL);
+	int dupfd = dup(dirfd), rc = 0;
+	if (dupfd < 0)
+		return 7;
+	dir = fdopendir(dupfd);
+	if (!dir) {
+		close(dupfd);
+		return 7;
+	}
+	while ((e = readdir(dir)) != NULL) {
+		char exp[17], *end;
+		struct stat sb, active;
+		uint64_t expiry;
+		int fd;
+		if (strlen(e->d_name) != 86 || e->d_name[16] != '-' || (strcmp(e->d_name + 81, ".part") && strcmp(e->d_name + 81, ".bits")))
+			continue;
+		memcpy(exp, e->d_name, 16);
+		exp[16] = 0;
+		errno = 0;
+		expiry = strtoull(exp, &end, 16);
+		if (errno || *end || now < 0)
+			continue;
+		if (fstatat(dirfd, e->d_name, &sb, AT_SYMLINK_NOFOLLOW) || !S_ISREG(sb.st_mode))
+			continue;
+		if (!discard_all && (!expiry || expiry > (uint64_t)now) && sb.st_mtime > now - 86400)
+			continue;
+		fd = openat(dirfd, e->d_name, O_RDWR | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK);
+		if (fd >= 0) {
+			if (!flock(fd, LOCK_EX | LOCK_NB) && !fstat(fd, &active) &&
+			    active.st_dev == sb.st_dev && active.st_ino == sb.st_ino &&
+			    active.st_mtime == sb.st_mtime && unlinkat(dirfd, e->d_name, 0) && errno != ENOENT)
+				rc = 7;
+			close(fd);
+		}
+	}
+	closedir(dir);
+	return rc || fsync(dirfd) ? 7 : 0;
+}
+int xp_gc_parts(const struct xv_ctx *ctx, int discard_all)
+{
+	int root = open(ctx->store, O_DIRECTORY | O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
+	int dir, rc;
+	if (!private_dir(root)) {
+		if (root >= 0) close(root);
+		return 7;
+	}
+	dir = openat(root, "parts", O_DIRECTORY | O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
+	rc = dir < 0 ? (errno == ENOENT ? 0 : 7) : 0;
+	close(root);
+	if (dir >= 0) {
+		rc = private_dir(dir) ? clean_old_parts(dir, discard_all) : 7;
+		close(dir);
+	}
+	return rc;
+}
+static int partial_open(struct partial *part, const struct xv_ctx *ctx, const struct xp_profile *p,
+			const struct offer *o, const unsigned char recipient[32], int sealed)
+{
+	unsigned char marker[16 + 32 + 32 + 16 + 16 + 8 + 1 + 32], digest[32];
+	char hex[65];
+	struct stat sb, named;
+	int root;
+	part->fd = part->dir = -1;
+	root = open(ctx->store, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+	if (!private_dir(root)) {
+		if (root >= 0)
+			close(root);
+		return 7;
+	}
+	if (mkdirat(root, "parts", 0700) && errno != EEXIST) {
+		close(root);
+		return 7;
+	}
+	part->dir = openat(root, "parts", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+	close(root);
+	if (!private_dir(part->dir))
+		return 7;
+	(void)clean_old_parts(part->dir, 0);
+	memcpy(marker, p->workspace, 16);
+	memcpy(marker + 16, o->node->pub, 32);
+	memcpy(marker + 48, recipient, 32);
+	memcpy(marker + 80, o->share, 16);
+	memcpy(marker + 96, o->version, 16);
+	be64(marker + 112, o->epoch);
+	marker[120] = (unsigned char)sealed;
+	memcpy(marker + 121, o->owner, 32);
+	xf_hmac(ctx->wrap, 32, marker, sizeof(marker), digest);
+	xp_hex(digest, 32, hex);
+	snprintf(part->name, sizeof(part->name), "%016" PRIx64 "-%s.part", o->expires, hex);
+	part->fd = openat(part->dir, part->name, O_CREAT | O_RDWR | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
+	if (part->fd < 0 || fstat(part->fd, &sb) || !S_ISREG(sb.st_mode) || sb.st_nlink != 1 ||
+	    sb.st_uid != geteuid() || (sb.st_mode & 077))
+		return 7;
+	if (flock(part->fd, LOCK_EX | LOCK_NB))
+		return 3;
+	if (fstatat(part->dir, part->name, &named, AT_SYMLINK_NOFOLLOW) ||
+	    named.st_ino != sb.st_ino || named.st_dev != sb.st_dev)
+		return 3;
+	return 0;
+}
+static void partial_close(struct partial *p, int discard)
+{
+	if (p->fd >= 0) {
+		if (discard)
+			unlinkat(p->dir, p->name, 0);
+		close(p->fd);
+	}
+	if (p->dir >= 0)
+		close(p->dir);
+}
+static int write_fd(int fd, const unsigned char *p, size_t n)
+{
+	while (n) {
+		ssize_t k = write(fd, p, n);
+		if (k < 0 && errno == EINTR)
+			continue;
+		if (k <= 0)
+			return 7;
+		p += k;
+		n -= (size_t)k;
+	}
+	return 0;
+}
+static int get_offer(const struct xv_ctx *ctx, const struct xp_profile *p, const struct offer *o,
+		     const unsigned char sk[32], int sealed, xv_guard guard, void *arg)
+{
+	struct xp_session s;
+	unsigned char request[113] = { GET }, frame[XP_FRAME + 1], key[32], recipient[32];
+	size_t n;
+	uint64_t total = 0, accepted;
+	struct xv_item item = { 0 };
+	struct partial tmp = { -1, -1, { 0 } };
+	struct stat sb;
+	int delegated = memcmp(o->owner, o->node->pub, 32) != 0;
+	int rc, discard = 0, slot = -1;
+	if (!sealed && (rc = xv_can_apply(ctx, o->path)))
+		return rc;
+	memcpy(item.path, o->path, strlen(o->path) + 1);
+	item.kind = o->kind;
+	memcpy(item.share, o->share, 16);
+	memcpy(item.version, o->version, 16);
+	memcpy(item.owner, o->owner, 32);
+	item.epoch = o->epoch;
+	item.expires = o->expires;
+	item.bytes = o->bytes;
+	if (delegated) {
+		rc = xg_recipient_key(ctx, p, sk, o->node->pub, &item, key);
+		if (rc)
+			return rc;
+		request[0] = XG_DEPUTY_GET;
+		memcpy(request + 81, o->owner, 32);
+	}
+	xf_public(recipient, sk);
+	rc = partial_open(&tmp, ctx, p, o, recipient, sealed);
+	if (rc)
+		goto close_part;
+	if (o->ranges) {
+		struct xr_receive r = {
+			.vault = ctx, .profile = p, .source = o->node, .secret = sk, .item = &item, .key = key,
+			.partdir = tmp.dir, .datafd = tmp.fd, .partname = tmp.name,
+			.sealed = sealed, .max_lanes = (unsigned)o->ranges, .guard = guard, .guard_arg = arg
+		};
+		rc = xp_range_fetch(&r, &discard);
+		goto close_part;
+	}
+	slot = xr_stream_slot(0);
+	if (slot < 0) {
+		rc = 5;
+		goto close_part;
+	}
+	rc = xp_connect_session(&s, p, o->node, sk);
+	if (rc)
+		goto close_part;
+	if (fstat(tmp.fd, &sb) || sb.st_size < 0) {
+		rc = 7;
+		goto out;
+	}
+	total = (uint64_t)sb.st_size;
+	if (total > o->bytes + 256ULL * 1024 * 1024) {
+		rc = 6;
+		discard = 1;
+		goto out;
+	}
+	memcpy(request + 1, o->share, 16);
+	memcpy(request + 17, o->version, 16);
+	be64(request + 33, o->epoch);
+	be64(request + 41, total);
+	if (prefix_hash(tmp.fd, total, request + 49)) {
+		rc = 7;
+		goto out;
+	}
+	if (xp_send(&s, request, delegated ? 113 : 81) || xp_recv(&s, frame, sizeof(frame), &n)) {
+		rc = 6;
+		goto out;
+	}
+	if (n == 1 && frame[0] == DENIED) {
+		rc = 5;
+		discard = 1;
+		goto out;
+	}
+	if (delegated) {
+		if (n != 9 || frame[0] != XG_NO_KEY) {
+			rc = 6;
+			goto out;
+		}
+		accepted = from_be(frame + 1);
+	} else {
+		if (n != 73 || frame[0] != KEY) {
+			rc = 6;
+			goto out;
+		}
+		memcpy(item.digest, frame + 41, 32);
+		accepted = from_be(frame + 33);
+		memcpy(key, frame + 1, 32);
+		xf_wipe(frame + 1, 32);
+	}
+	if (accepted && accepted != total) {
+		rc = 6;
+		goto out;
+	}
+	if (!accepted && (ftruncate(tmp.fd, 0) || lseek(tmp.fd, 0, SEEK_SET) < 0)) {
+		rc = 7;
+		goto out;
+	}
+	total = accepted;
+	for (;;) {
+		if (xp_recv(&s, frame, sizeof(frame), &n) || !n) {
+			rc = 6;
+			goto out;
+		}
+		if (n == 1 && frame[0] == DENIED) {
+			rc = 5;
+			discard = 1;
+			goto out;
+		}
+		if (n == 1 && frame[0] == COMPLETE)
+			break;
+		if (n < 2 || frame[0] != DATA) {
+			rc = 6;
+			goto out;
+		}
+		total += n - 1;
+		if (total > o->bytes + 256ULL * 1024 * 1024) {
+			rc = 6;
+			discard = 1;
+			goto out;
+		}
+		if (write_fd(tmp.fd, frame + 1, n - 1)) {
+			rc = 7;
+			goto out;
+		}
+	}
+	if (fsync(tmp.fd) || lseek(tmp.fd, 0, SEEK_SET) < 0) {
+		rc = 7;
+		goto out;
+	}
+	rc = xv_receive(ctx, o->owner, &item, key, tmp.fd, sealed, guard, arg);
+	discard = !rc || rc == 5 || rc == 6;
+out:
+	xp_disconnect(&s);
+close_part:
+	if (slot >= 0) xr_stream_release(slot);
+	partial_close(&tmp, discard);
+	xf_wipe(key, 32);
+	xf_wipe(frame, sizeof(frame));
+	return rc;
+}
+static int choose(const struct xp_profile *p, const unsigned *counts)
+{
+	char line[48], *end, hex[65];
+	long n;
+	unsigned indices[XP_MAX_PEERS], choices = 0;
+	for (size_t i = 0; i < p->count; i++)
+		if (counts[i])
+			indices[choices++] = (unsigned)i;
+	if (choices == 1)
+		return (int)indices[0];
+	if (!choices || !isatty(STDIN_FILENO) || !isatty(STDERR_FILENO) ||
+	    !git_env_bool("GIT_TERMINAL_PROMPT", 1))
+		return -1;
+	for (unsigned j = 0; j < choices; j++) {
+		const struct xp_node *node = &p->nodes[indices[j]];
+		xp_hex(node->pub, 32, hex);
+		fprintf(stderr, "%u  %s  %s  %s  (%u)\n", j + 1, node->alias, node->endpoint, hex, counts[indices[j]]);
+	}
+	fputs("Select source number: ", stderr);
+	if (!fgets(line, sizeof(line), stdin))
+		return -1;
+	errno = 0;
+	n = strtol(line, &end, 10);
+	if (errno || end == line || (*end && *end != '\n') || n < 1 || n > (long)choices)
+		return -1;
+	return (int)indices[n - 1];
+}
+/* Read one whole line so a truncated reply cannot authorize this or the
+ * next prompt. Empty input and EOF both cancel. */
+static int menu_line(char *buf, size_t size)
+{
+	char *end;
+	int ch;
+	fflush(stderr);
+	if (!fgets(buf, size, stdin))
+		return 0;
+	end = strchr(buf, '\n');
+	if (!end) {
+		while ((ch = getchar()) != '\n' && ch != EOF)
+			;
+		return -1;
+	}
+	*end = 0;
+	return *buf ? 1 : 0;
+}
+
+static int menu_number(const char *buf, size_t count, size_t *index)
+{
+	size_t number = 0;
+	for (; *buf; buf++) {
+		unsigned digit;
+		if (*buf < '0' || *buf > '9')
+			return -1;
+		digit = (unsigned)(*buf - '0');
+		if (digit > count || number > (count - digit) / 10)
+			return -1;
+		number = number * 10 + digit;
+	}
+	if (!number)
+		return -1;
+	*index = number - 1;
+	return 0;
+}
+
+/* Input is valid UTF-8 (validated at inventory decoding). Preserve readable
+ * international filenames, and quote terminal controls, direction marks and
+ * Unicode line/paragraph separators even inside an authenticated path. */
+static void menu_text(const char *text)
+{
+	const unsigned char *p = (const unsigned char *)text;
+	while (*p) {
+		unsigned char c = *p;
+		if (c < 32 || c == 127 || c == '\\') {
+			fprintf(stderr, "\\x%02x", (unsigned)c);
+			p++;
+		} else if ((c == 0xd8 && p[1] == 0x9c) ||
+			   (c == 0xc2 && p[1] == 0xad)) {
+			fprintf(stderr, "\\u%04x", c == 0xd8 ? 0x61c : 0xad);
+			p += 2;
+		} else if (c == 0xe2 && ((p[1] == 0x80 && p[2] >= 0x8b && p[2] <= 0x8f) ||
+					(p[1] == 0x80 && p[2] >= 0xa8 && p[2] <= 0xae) ||
+					(p[1] == 0x81 && p[2] >= 0xa0 && p[2] <= 0xaf))) {
+			fprintf(stderr, "\\u%04x", 0x2000u + ((p[1] & 63u) << 6) + (p[2] & 63u));
+			p += 3;
+		} else {
+			fputc(c, stderr);
+			p++;
+		}
+	}
+}
+
+static int path_order(const void *a, const void *b)
+{
+	const struct offer *const *left = a, *const *right = b;
+	return strcmp((*left)->path, (*right)->path);
+}
+
+static int pick_directories(const struct xv_ctx *ctx, const struct xp_profile *p,
+			    struct offers *set, const unsigned char sk[32], int sealed,
+			    xv_guard guard, void *arg)
+{
+	struct offer **dirs = NULL;
+	size_t hosts[XP_MAX_PEERS], counts[XP_MAX_PEERS] = { 0 };
+	size_t n = 0, host_count = 0, first = 0, limit, selected_host = 0;
+	char line[32];
+	uint64_t total = 0;
+	int rc = 0;
+
+	for (size_t i = 0; i < set->n; i++)
+		if (set->v[i].kind == 'd')
+			counts[set->v[i].node - p->nodes]++;
+	for (size_t i = 0; i < p->count; i++)
+		if (counts[i])
+			hosts[host_count++] = i;
+	if (!host_count) {
+		fputs("xfile: no authorized directories available\n", stderr);
+		return 5;
+	}
+	if (host_count > 1) {
+		fputs("XFile sources with authorized directories:\n", stderr);
+		for (size_t i = 0; i < host_count; i++) {
+			const struct xp_node *node = p->nodes + hosts[i];
+			char hex[65];
+			xp_hex(node->pub, 32, hex);
+			fprintf(stderr, "%zu  %s  %s  (%zu directories)\n",
+				i + 1, node->alias, hex, counts[hosts[i]]);
+		}
+		fputs("Select source number (Enter to cancel): ", stderr);
+		rc = menu_line(line, sizeof(line));
+		if (rc <= 0)
+			return rc < 0 ? 8 : 0;
+		if (menu_number(line, host_count, &selected_host))
+			return 8;
+	}
+	selected_host = hosts[selected_host];
+	dirs = calloc(counts[selected_host], sizeof(*dirs));
+	if (!dirs)
+		return 7;
+	for (size_t i = 0; i < set->n; i++)
+		if (set->v[i].node == p->nodes + selected_host && set->v[i].kind == 'd')
+			dirs[n++] = set->v + i;
+	QSORT(dirs, n, path_order);
+	fprintf(stderr, "Directories from %s:\n", p->nodes[selected_host].alias);
+	for (size_t i = 0; i < n; i++) {
+		fprintf(stderr, "%zu  ", i + 1);
+		menu_text(dirs[i]->path);
+		fprintf(stderr, "  (%" PRIu64 " bytes)\n", dirs[i]->bytes);
+	}
+	fputs("Select directory number or 'all' (Enter to cancel): ", stderr);
+	rc = menu_line(line, sizeof(line));
+	if (rc <= 0) {
+		rc = rc < 0 ? 8 : 0;
+		goto out;
+	}
+	limit = n;
+	if (strcmp(line, "all")) {
+		if (menu_number(line, n, &first)) {
+			rc = 8;
+			goto out;
+		}
+		limit = first + 1;
+	}
+	for (size_t i = first; i < limit; i++) {
+		if ((i && !strcmp(dirs[i - 1]->path, dirs[i]->path)) ||
+		    (i + 1 < n && !strcmp(dirs[i + 1]->path, dirs[i]->path))) {
+			rc = 8;
+			goto out;
+		}
+		total += dirs[i]->bytes;
+	}
+	fprintf(stderr, "Receive %zu director%s (%" PRIu64 " bytes) from %s? [y/N] ",
+		limit - first, limit - first == 1 ? "y" : "ies", total, p->nodes[selected_host].alias);
+	rc = menu_line(line, sizeof(line));
+	if (rc != 1 || (strcmp(line, "y") && strcmp(line, "yes"))) {
+		rc = rc < 0 ? 8 : 0;
+		goto out;
+	}
+	for (size_t i = first; i < limit; i++) {
+		rc = get_offer(ctx, p, dirs[i], sk, sealed, guard, arg);
+		if (rc) {
+			fprintf(stderr, "xfile: stopped after %zu/%zu directories at ", i - first, limit - first);
+			menu_text(dirs[i]->path);
+			fputc('\n', stderr);
+			break;
+		}
+	}
+out:
+	free(dirs);
+	return rc;
+}
+struct forgotten_id {
+	unsigned char owner[32], share[16], version[16];
+	uint64_t epoch;
+};
+struct known_state {
+	const struct offers *set;
+	const struct xp_profile *profile;
+	const unsigned char *status;
+	const char *dir, *file;
+	struct forgotten_id *forget;
+	size_t n, cap, local_count;
+	struct xv_item local;
+	int missing, exact;
+};
+static int check_sub(const struct xv_item *item, void *opaque)
+{
+	struct known_state *k = opaque;
+	struct offer o = { 0 };
+	size_t j;
+	unsigned char state = 0;
+	if (!item->received)
+		return 0;
+	for (j = 0; j < k->profile->count; j++)
+		if (!memcmp(k->profile->nodes[j].pub, item->owner, 32))
+			state = k->status[j];
+	if (!state)
+		return 0;
+	o.path = (char *)item->path;
+	o.kind = item->kind;
+	if (!matches(&o, k->dir, k->file))
+		return 0;
+	if (state == 2) {
+		if (k->file || k->dir) {
+			int exact = k->dir && !strcmp(k->dir, item->path);
+			if (exact && !k->exact) {
+				k->local_count = 0;
+				k->exact = 1;
+			}
+			if (exact || !k->exact) {
+				k->local = *item;
+				k->local_count++;
+			}
+		}
+	} else {
+		int current = 0;
+		/* Only a complete list from the ACTUAL owner can retire a
+		 * previous grant. A response from a deputy has no such power. */
+		for (j = 0; j < k->set->n; j++) {
+			const struct offer *remote = k->set->v + j;
+			if (!memcmp(item->owner, remote->node->pub, 32) &&
+			    !memcmp(remote->owner, item->owner, 32) && !memcmp(item->share, remote->share, 16) &&
+			    !memcmp(item->version, remote->version, 16) && remote->epoch == item->epoch) {
+				current = 1;
+				break;
+			}
+		}
+		if (!current) {
+			int superseded = 0;
+			for (j = 0; j < k->set->n; j++) {
+				const struct offer *remote = k->set->v + j;
+				if (!memcmp(item->owner, remote->node->pub, 32) &&
+				    !memcmp(remote->owner, item->owner, 32) && !memcmp(item->share, remote->share, 16)) {
+					superseded = 1;
+					break;
+				}
+			}
+			/* Keep the old baseline for three-way conflict detection
+			 * while the owner is still publishing a newer version. */
+			if (!superseded) {
+				struct forgotten_id *id;
+				if (k->n == k->cap) {
+					size_t cap = k->cap ? k->cap * 2 : 16;
+					if (cap > 200000)
+						return 7;
+					id = realloc(k->forget, cap * sizeof(*id));
+					if (!id)
+						return 7;
+					k->forget = id;
+					k->cap = cap;
+				}
+				id = k->forget + k->n++;
+				memcpy(id->owner, item->owner, 32);
+				memcpy(id->share, item->share, 16);
+				memcpy(id->version, item->version, 16);
+				id->epoch = item->epoch;
+			}
+		}
+	}
+	for (j = 0; j < k->set->n; j++)
+		if (!memcmp(item->share, k->set->v[j].share, 16) &&
+		    !memcmp(item->owner, k->set->v[j].owner, 32))
+			return 0;
+	k->missing = 1;
+	return 0;
+}
+static int fetch(const struct xv_ctx *ctx, const char *host, const char *dir, const char *file,
+		 int list_only, int json, int sealed, int interactive, xv_guard guard, void *arg)
+{
+	struct xp_profile p;
+	struct offers set = { 0 };
+	unsigned char status[XP_MAX_PEERS] = { 0 };
+	struct known_state known = { .set = &set, .profile = &p, .status = status, .dir = dir, .file = file };
+	unsigned char sk[32] = { 0 };
+	unsigned counts[XP_MAX_PEERS] = { 0 };
+	size_t matches_count = 0;
+	int rc = xp_load_profile(&p), network_error = 0, attempted = 0, source = -1, exact = 0;
+	if (rc || !ctx || strcmp(ctx->root, p.root))
+		return 4;
+	if ((dir && file) || (dir && !xv_path_ok(dir)) || (file && !xv_path_ok(file)))
+		return 2;
+	if (xp_load_secret(sk))
+		return 4;
+	xp_lan_resolve(&p, sk);
+	if (host) {
+		unsigned candidates = 0;
+		for (size_t i = 0; i < p.count; i++)
+			if (match_host(p.nodes + i, host))
+				candidates++;
+		if (candidates > 1) {
+			rc = 8;
+			goto out;
+		}
+	}
+	for (size_t i = 0; i < p.count; i++) {
+		if (!match_host(p.nodes + i, host))
+			continue;
+		attempted++;
+		rc = query_list(&set, &p, p.nodes + i, sk);
+		if (rc == LIST_REFUSED) {
+			if (interactive) {
+				/* This owner explicitly refused a listing; existing local
+				 * grants may no longer be used as an offline fallback. */
+				status[i] = 1;
+				continue;
+			}
+			rc = 5;
+			goto out;
+		}
+		status[i] = rc == 5 ? 2 : !rc;
+		if (rc) {
+			if (!interactive || !network_error || rc != 5)
+				network_error = rc;
+			if (rc != 5 && !(interactive && rc == 6))
+				goto out;
+		}
+	}
+	rc = 0;
+	if (host && !attempted) {
+		rc = 5;
+		goto out;
+	}
+	rc = xv_list(ctx, NULL, check_sub, &known);
+	for (size_t i = 0; !rc && i < known.n; i++) {
+		struct forgotten_id *id = known.forget + i;
+		rc = xv_forget(ctx, id->owner, id->share, id->version, id->epoch);
+	}
+	if (rc)
+		goto out;
+	if (list_only) {
+		if (json)
+			putchar('[');
+		for (size_t j = 0; j < set.n; j++) {
+			const struct offer *o = set.v + j;
+			if (json) {
+				if (j)
+					putchar(',');
+				fputs("{\"host\":", stdout);
+				json_string(o->node->alias);
+				fputs(",\"path\":", stdout);
+				json_string(o->path);
+				printf(",\"kind\":\"%c\",\"bytes\":%" PRIu64 "}", o->kind, o->bytes);
+			} else
+				printf("%s\t%c\t%s\n", o->node->alias, o->kind, o->path);
+		}
+		if (json)
+			puts("]");
+		if (network_error && !set.n)
+			rc = network_error;
+		goto out;
+	}
+	if (interactive) {
+		rc = !set.n && network_error ? network_error :
+			pick_directories(ctx, &p, &set, sk, sealed, guard, arg);
+		goto out;
+	}
+	if (!host && !dir && !file && known.missing) {
+		rc = 5;
+		goto out;
+	}
+	for (size_t i = 0; i < set.n; i++)
+		if (dir && set.v[i].kind == 'd' && !strcmp(set.v[i].path, dir))
+			exact = 1;
+	for (size_t j = 0; j < set.n; j++) {
+		struct offer *o = set.v + j;
+		if (matches(o, dir, file) && (!exact || !strcmp(o->path, dir))) {
+			counts[o->node - p.nodes]++;
+			matches_count++;
+		}
+	}
+	if (!matches_count) {
+		if ((dir || file) && known.local_count) {
+			if (known.local_count != 1)
+				rc = 8;
+			else {
+				rc = xv_restore_mode(ctx, &known.local, sealed, guard, arg);
+				if (!rc)
+					fputs("xfile: used the previously authorized local cache (owner offline)\n", stderr);
+			}
+		} else
+			rc = (dir || file || host || network_error) ? 5 : 0;
+		goto out;
+	}
+	source = choose(&p, counts);
+	if (source < 0 || ((dir || file) && counts[source] > 1)) {
+		rc = 8;
+		goto out;
+	}
+	for (size_t j = 0; j < set.n; j++) {
+		struct offer *o = set.v + j;
+		if (o->node == p.nodes + source && matches(o, dir, file) && (!exact || !strcmp(o->path, dir))) {
+			rc = get_offer(ctx, &p, o, sk, sealed, guard, arg);
+			if (rc)
+				goto out;
+		}
+	}
+out:
+	for (size_t i = 0; i < set.n; i++)
+		free(set.v[i].path);
+	free(known.forget);
+	free(set.v);
+	xf_wipe(sk, 32);
+	return rc;
+}
+
+int xp_fetch(const struct xv_ctx *ctx, const char *host, const char *dir, const char *file,
+	     int list_only, int json, int sealed, xv_guard guard, void *arg)
+{
+	return fetch(ctx, host, dir, file, list_only, json, sealed, 0, guard, arg);
+}
+
+int xp_pick_fetch(const struct xv_ctx *ctx, const char *host, int sealed,
+		  xv_guard guard, void *arg)
+{
+	if (!isatty(STDIN_FILENO) || !isatty(STDERR_FILENO))
+		return 8;
+	return fetch(ctx, host, NULL, NULL, 0, 0, sealed, 1, guard, arg);
+}
+
+/* Sort on the same component comparison the vault uses for portability.
+ * A directory and any of its descendants sort contiguously. */
+static int link_path_order(const void *left, const void *right)
+{
+	const struct offer *const *a = left, *const *b = right;
+	return xfu_cmp_path((*a)->path, (*b)->path);
+}
+
+struct link_selection {
+	struct offer **dirs;
+	size_t nr;
+};
+
+static int link_select(struct xp_profile *p, const struct offers *offers, const char *dir,
+		       const char *file, int all, int metadata, struct link_selection *result)
+{
+	struct offer **dirs;
+	size_t hosts[XP_MAX_PEERS], counts[XP_MAX_PEERS] = { 0 };
+	size_t nhost = 0, n = 0, target = XP_MAX_PEERS, idx;
+	char line[48];
+	int rc = 0, selection, exact = 0;
+	for (size_t i = 0; dir && i < offers->n; i++)
+		if (offers->v[i].kind == 'd' && !strcmp(dir, offers->v[i].path))
+			exact = 1;
+	for (size_t i = 0; i < offers->n; i++) {
+		struct offer *o = &offers->v[i];
+		if ((o->kind != 'd' && o->kind != 'f') || memcmp(o->owner, o->node->pub, 32))
+			return 6;
+		if (matches(o, dir, file) && (!exact || !strcmp(dir, o->path)))
+			counts[o->node - p->nodes]++;
+	}
+	for (size_t i = 0; i < p->count; i++)
+		if (counts[i])
+			hosts[nhost++] = i;
+	if (!nhost)
+		return 5;
+	if ((dir || file) && (nhost > 1 || counts[hosts[0]] != 1))
+		return 8;
+	if (!all && !dir && !file &&
+	    (!isatty(STDIN_FILENO) || !isatty(STDERR_FILENO) || !git_env_bool("GIT_TERMINAL_PROMPT", 1)))
+		return 8;
+	if (nhost == 1)
+		target = hosts[0];
+	else if (!all) {
+		char hex[65];
+		fputs("XFile sources:\n", stderr);
+		for (size_t i = 0; i < nhost; i++) {
+			const struct xp_node *node = &p->nodes[hosts[i]];
+			xp_hex(node->pub, 32, hex);
+			fprintf(stderr, "%zu  %s  %s  (%zu items)\n",
+				i + 1, node->alias, hex, counts[hosts[i]]);
+		}
+		fputs("Select source number or 'all' (Enter to cancel): ", stderr);
+		selection = menu_line(line, sizeof(line));
+		if (selection <= 0)
+			return selection ? 8 : 0;
+		if (!strcmp(line, "all"))
+			all = 1;
+		else if (menu_number(line, nhost, &idx))
+			return 8;
+		else
+			target = hosts[idx];
+	}
+	dirs = calloc(offers->n, sizeof(*dirs));
+	if (!dirs)
+		return 7;
+	for (size_t i = 0; i < offers->n; i++) {
+		struct offer *o = &offers->v[i];
+		if ((target == XP_MAX_PEERS || o->node == &p->nodes[target]) &&
+		    matches(o, dir, file) && (!exact || !strcmp(o->path, dir)))
+			dirs[n++] = o;
+	}
+	QSORT(dirs, n, link_path_order);
+	if (!dir && !file && !all) {
+		int any_file = dirs[0]->kind == 'f';
+		fprintf(stderr, "%s from %s:\n", any_file ? "Files" : "Directories",
+			p->nodes[target].alias);
+		for (size_t i = 0; i < n; i++) {
+			fprintf(stderr, "%zu  ", i + 1);
+			menu_text(dirs[i]->path);
+			if (metadata)
+				fputc('\n', stderr);
+			else
+				fprintf(stderr, "  (%" PRIu64 " bytes)\n", dirs[i]->bytes);
+		}
+		fprintf(stderr, "Select %s number or 'all' (Enter to cancel): ",
+			any_file ? "file" : "directory");
+		selection = menu_line(line, sizeof(line));
+		if (selection <= 0) {
+			rc = selection ? 8 : 0;
+			goto done;
+		}
+		if (strcmp(line, "all")) {
+			if (menu_number(line, n, &idx)) {
+				rc = 8;
+				goto done;
+			}
+			dirs[0] = dirs[idx];
+			n = 1;
+		}
+	}
+	for (size_t i = 1; i < n; i++)
+		if (xfu_overlap(dirs[i - 1]->path, dirs[i]->path)) {
+			fputs("xfile: overlapping destination paths: ", stderr);
+			menu_text(dirs[i - 1]->path);
+			fputs(" / ", stderr);
+			menu_text(dirs[i]->path);
+			fputc('\n', stderr);
+			rc = 8;
+			goto done;
+		}
+	result->dirs = dirs;
+	result->nr = n;
+	return 0;
+done:
+	free(dirs);
+	return rc;
+}
+
+static int fetch_link_selection(const struct xv_ctx *ctx, struct xp_profile *profile,
+				const struct link_selection *picked, const unsigned char sk[32],
+				int sealed, xv_guard guard, void *arg)
+{
+	for (size_t i = 0; i < picked->nr; i++) {
+		const struct offer *o = picked->dirs[i];
+		int rc = get_offer(ctx, profile, o, sk, sealed, guard, arg);
+		if (rc) {
+			fprintf(stderr, "xfile: stopped after %zu/%zu items at ", i, picked->nr);
+			menu_text(o->path);
+			fputc('\n', stderr);
+			return rc;
+		}
+	}
+	return 0;
+}
+
+static int link_host_matches(const struct xh_node *node, const char *host, int git_routes)
+{
+	if (!host || !strcmp(host, node->name))
+		return 1;
+	/* An address is only a selector over the authenticated catalog. */
+	return git_routes && ((node->local[0] && equal_ip(node->local, host)) ||
+			      (node->address[0] && equal_ip(node->address, host)));
+}
+
+/* Only an authenticated grant opens a catalog. Borrow its validated paths
+ * for the picker; the live, pinned Noise session supplies content identity,
+ * integrity metadata and current authorization after selection. */
+static int catalog_pick(struct xp_profile *p, const char *host, const char *dir,
+			const char *file, int all, struct offers *catalog, struct link_selection *selection)
+{
+	size_t nr = 0;
+	for (size_t i = 0; i < p->count; i++) {
+		const struct xh_node *n = &p->linked_nodes[i];
+		if (n->nr_paths > XV_PAIR_MAX || (n->nr_paths && !n->paths))
+			return 6;
+		nr += n->nr_paths;
+	}
+	catalog->v = calloc(nr ? nr : 1, sizeof(*catalog->v));
+	if (!catalog->v)
+		return 7;
+	for (size_t i = 0; i < p->count; i++) {
+		const struct xh_node *n = &p->linked_nodes[i];
+		if (!link_host_matches(n, host, 1))
+			continue;
+		for (size_t j = 0; j < n->nr_paths; j++) {
+			struct offer *o = &catalog->v[catalog->n++];
+			o->kind = n->single_file ? 'f' : 'd';
+			o->path = n->paths[j];
+			o->node = &p->nodes[i];
+			memcpy(o->owner, n->pub, 32);
+		}
+	}
+	return link_select(p, catalog, dir, file, all, 1, selection);
+}
+
+static int source_path_cmp(const void *left, const void *right)
+{
+	const struct offer *a = left, *b = right;
+	if (a->node != b->node)
+		return a->node < b->node ? -1 : 1;
+	return strcmp(a->path, b->path);
+}
+
+/* Resolve every advertised selection against live inventory before the
+ * first destination is written. Missing/duplicated selections fail closed. */
+static int resolve_selection(struct link_selection *picked, struct offers *live)
+{
+	for (size_t i = 0; i < live->n; i++)
+		if ((live->v[i].kind != 'd' && live->v[i].kind != 'f') ||
+		    memcmp(live->v[i].owner, live->v[i].node->pub, 32))
+			return 6;
+	if (!live->n)
+		return 5;
+	QSORT(live->v, live->n, source_path_cmp);
+	for (size_t i = 1; i < live->n; i++)
+		if (!source_path_cmp(&live->v[i - 1], &live->v[i]))
+			return 6;
+	for (size_t i = 0; i < picked->nr; i++) {
+		struct offer *found = bsearch(picked->dirs[i], live->v, live->n,
+					      sizeof(*live->v), source_path_cmp);
+		if (!found || picked->dirs[i]->kind != found->kind)
+			return 5;
+		picked->dirs[i] = found;
+	}
+	return 0;
+}
+
+int xp_link_clone(const struct xv_ctx *ctx, const struct xh_config *cfg, const struct xh_node *nodes,
+		  size_t count, const char *host, const char *dir, const char *file, int all, int sealed,
+		  xv_guard guard, void *arg)
+{
+	struct xp_profile p = { .link = cfg, .linked_nodes = nodes };
+	struct offers offers = { 0 }, catalog = { 0 };
+	struct link_selection selected = { 0 };
+	unsigned char needed[XP_MAX_PEERS] = { 0 };
+	unsigned char secret[32];
+	size_t matched = 0;
+	int rc = 0;
+	if (count > XP_MAX_PEERS || (dir && (!xv_path_ok(dir) || all)) ||
+	    (file && (!cfg->git_routes || !xv_path_ok(file) || dir || all)))
+		return 2;
+	if (!count)
+		return 5;
+	if (xp_load_secret(secret))
+		return 4;
+	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
+	p.count = count;
+	for (size_t i = 0; i < count; i++) {
+		const struct xh_node *src = &nodes[i];
+		struct xp_node *peer = &p.nodes[i];
+		memcpy(peer->alias, src->name, sizeof(peer->alias));
+		memcpy(peer->pub, src->pub, sizeof(peer->pub));
+		if (link_host_matches(src, host, cfg->git_routes))
+			matched++;
+	}
+	if (!matched || (host && matched > 1)) {
+		rc = matched ? 8 : 5;
+		goto done;
+	}
+	if (cfg->git_routes) {
+		rc = catalog_pick(&p, host, dir, file, all, &catalog, &selected);
+		if (rc || !selected.nr)
+			goto done;
+		for (size_t i = 0; i < selected.nr; i++)
+			needed[selected.dirs[i]->node - p.nodes] = 1;
+	}
+	for (size_t i = 0; i < count; i++) {
+		int legacy = 0;
+		if (cfg->git_routes && !needed[i])
+			continue;
+		if (!link_host_matches(&nodes[i], host, cfg->git_routes))
+			continue;
+		rc = query_list_mode(1, &legacy, &offers, &p, &p.nodes[i], secret);
+		if (rc == LIST_REFUSED)
+			rc = 5;
+		if (rc) {
+			fprintf(stderr, "xfile: %s inventory unavailable (%d)\n", nodes[i].name, rc);
+			/* A selection of all sources must never silently omit a host
+			 * that was present in the discovery snapshot. */
+			goto done;
+		}
+	}
+	if (cfg->git_routes)
+		rc = resolve_selection(&selected, &offers);
+	else
+		rc = link_select(&p, &offers, dir, file, all, 0, &selected);
+	if (!rc)
+		rc = fetch_link_selection(ctx, &p, &selected, secret, sealed, guard, arg);
+done:
+	free(selected.dirs);
+	free(catalog.v);
+	for (size_t i = 0; i < offers.n; i++)
+		free(offers.v[i].path);
+	free(offers.v);
+	xf_wipe(secret, sizeof(secret));
+	return rc;
+}
diff --git a/xfile/xfpeer.h b/xfile/xfpeer.h
new file mode 100644
index 0000000000..cae7a9e7ce
--- /dev/null
+++ b/xfile/xfpeer.h
@@ -0,0 +1,28 @@
+#ifndef XF_PEER_H
+#define XF_PEER_H
+#include "xfvault.h"
+struct xh_config;
+struct xh_node;
+int xp_link_serve(const struct xv_ctx *, const struct xh_config *, const char *name,
+		  const struct xv_item *offers, size_t count);
+int xp_link_clone(const struct xv_ctx *, const struct xh_config *, const struct xh_node *,
+		  size_t count, const char *host, const char *dir, const char *file, int all, int sealed,
+		  xv_guard, void *);
+int xp_gc_parts(const struct xv_ctx *, int discard_all);
+void xp_hex(const unsigned char *, size_t, char *);
+int xp_pin_state_path(char out[XV_PATH]);
+int xp_state_path(char out[XV_PATH]);
+int xp_file_path(char out[XV_PATH]);
+int xp_bootstrap(int allow_new);
+int xp_legacy_local(void);
+int xp_wrap(unsigned char out[32]);
+int xp_peer_key(const char *alias, unsigned char out[32]);
+int xp_check_root(const char *root);
+int xp_serve(const struct xv_ctx *, int prebound);
+int xp_service(const struct xv_ctx *ctx, int argc, const char **argv);
+int xp_fetch(const struct xv_ctx *ctx, const char *host, const char *dir, const char *file,
+	     int list_only, int json, int sealed_only, xv_guard guard, void *opaque);
+int xp_pick_fetch(const struct xv_ctx *ctx, const char *host, int sealed,
+		  xv_guard guard, void *opaque);
+int xp_workspace(const char *root,unsigned char out[16]);
+#endif
diff --git a/xfile/xfpeer_int.h b/xfile/xfpeer_int.h
new file mode 100644
index 0000000000..4e68c19cd7
--- /dev/null
+++ b/xfile/xfpeer_int.h
@@ -0,0 +1,51 @@
+#ifndef XF_PEER_INT_H
+#define XF_PEER_INT_H
+#if defined(__APPLE__) && !defined(_DARWIN_C_SOURCE)
+#define _DARWIN_C_SOURCE 1
+#endif
+#include "xfpeer.h"
+#include "xfcrypto.h"
+#define XP_MAX_PEERS 64
+#define XP_ENDPOINT  512
+#define XP_ALIAS     64
+#define XP_FRAME     32768
+struct xp_node {
+	char alias[XP_ALIAS], endpoint[XP_ENDPOINT];
+	unsigned char pub[32];
+	int prefer_relay; /* Chosen on successful authenticated inventory. */
+};
+struct xh_config;
+struct xh_node;
+struct xp_profile {
+	char root[XV_PATH], name[XP_ALIAS], listen[XP_ENDPOINT], discovery[16];
+	unsigned char workspace[16];
+	struct xp_node nodes[XP_MAX_PEERS];
+	size_t count;
+	const struct xh_config *link; /* Transient authenticated routing for link/clone. */
+	const struct xh_node *linked_nodes;
+	int pair_existing; /* Local snapshot flag, never serialized. */
+};
+struct xp_session {
+	int fd;
+	unsigned char send_key[32], recv_key[32], remote[32];
+	uint64_t send_ctr, recv_ctr;
+	int64_t deadline_ms; /* absolute CLOCK_MONOTONIC milliseconds, zero for ordinary peer I/O */
+};
+int xp_handshake(struct xp_session *, int fd, int initiator, const unsigned char secret[32],
+		 const unsigned char responder[32], const unsigned char workspace[16]);
+int xp_handshake_until(struct xp_session *, int fd, int initiator,
+		       const unsigned char secret[32], const unsigned char responder[32],
+		       const unsigned char workspace[16], int64_t deadline_ms);
+int64_t xp_monotonic_ms(void);
+int xp_pair_io(int fd, void *buf, size_t n, int writing, int64_t deadline);
+int xp_send(struct xp_session *, const void *, size_t);
+int xp_recv(struct xp_session *, void *, size_t, size_t *);
+int xp_device_name(char name[XP_ALIAS]);
+int xp_load_profile(struct xp_profile *);
+int xp_load_secret(unsigned char secret[32]);
+int xp_ident(int init);
+int xp_config(const char *path, int save);
+int xp_home(char out[XV_PATH]);
+int xp_decode_hex(const char *, unsigned char *, size_t);
+int xp_endpoint(const char *value, char *host, size_t hostcap, char port[6]);
+#endif
diff --git a/xfile/xfprofile.c b/xfile/xfprofile.c
new file mode 100644
index 0000000000..a4f0877845
--- /dev/null
+++ b/xfile/xfprofile.c
@@ -0,0 +1,1295 @@
+#include "posix-dir.h"
+#include "xfpair-store.h"
+#include "xfkeychain.h"
+#include <dirent.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/file.h>
+#include <unistd.h>
+#include <fcntl.h>
+#include <errno.h>
+#include <ctype.h>
+#include <limits.h>
+#include <sys/un.h>
+#include <arpa/inet.h>
+#ifdef __linux__
+# include <sys/syscall.h>
+#endif
+#define CFG_LIMIT (96 * 1024)
+
+static int private_fd(int fd, int directory)
+{
+	struct stat sb;
+	return fd >= 0 && !fstat(fd, &sb) && sb.st_uid == geteuid() &&
+	       !(sb.st_mode & 077) && (directory ? S_ISDIR(sb.st_mode) : (S_ISREG(sb.st_mode) && sb.st_nlink == 1));
+}
+/* Use the same state location as dev.2, including on macOS. Path queries
+ * do not create anything: the Git entry points check worktree containment
+ * before the first device or vault write. */
+static int user_path(char out[XV_PATH], const char *override, const char *suffix)
+{
+	const char *base = getenv("HOME");
+	int n;
+	if (override)
+		n = snprintf(out, XV_PATH, "%s", override);
+	else if (base && base[0] == '/')
+		n = snprintf(out, XV_PATH, "%s/%s", base, suffix);
+	else
+		return 4;
+	return n > 1 && n < XV_PATH && out[0] == '/' ? 0 : 4;
+}
+
+int xp_home(char out[XV_PATH])
+{
+	char resolved[XV_PATH];
+	struct stat sb;
+	int fd, rc = 4;
+	if (xp_state_path(out) || !realpath(out, resolved) || strcmp(out, resolved))
+		return 4;
+	fd = open(out, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+	if (fd >= 0) {
+		if (!fstat(fd, &sb) && sb.st_uid == geteuid() && (sb.st_mode & 07777) == 0700)
+			rc = 0;
+		close(fd);
+	}
+	return rc;
+}
+
+/* Only use existing directories owned by this account and not writable by
+ * other users. Check the path before creating children through it. */
+static int safe_parent(const char *path)
+{
+	char real[XV_PATH];
+	struct stat sb;
+	return realpath(path, real) && !strcmp(path, real) && !lstat(path, &sb) &&
+	       S_ISDIR(sb.st_mode) && sb.st_uid == geteuid() && !(sb.st_mode & 022);
+}
+
+static int presence(const char *path)
+{
+	struct stat sb;
+	if (!lstat(path, &sb))
+		return 1;
+	return errno == ENOENT ? 0 : -1;
+}
+
+/*
+ * The dev.2 location remains authoritative if it exists. If both locations
+ * are absent, inspect the existing parents before choosing where first use can
+ * safely create a private directory. A permission error may hide old keys.
+ * Lookup never creates state, changes ownership, or follows a dangling link
+ * into a new location. The chosen private directory persists across commands.
+ */
+static int select_state_path(char out[XV_PATH])
+{
+	const char *base = getenv("HOME"), *override = getenv("XFILE_HOME");
+	const char *parents[] = { ".local", ".local/state" };
+	char alternate[XV_PATH], parent[XV_PATH];
+	int primary_exists, alternate_exists, use_alternate = 0;
+	size_t i;
+
+	if (override)
+		return user_path(out, override, NULL);
+	if (user_path(out, NULL, ".local/state/git-xfile") ||
+	    user_path(alternate, NULL, ".git-xfile-state"))
+		return 4;
+	primary_exists = presence(out);
+	alternate_exists = presence(alternate);
+	if (primary_exists < 0 || alternate_exists < 0)
+		return 4;
+	if (primary_exists && alternate_exists) {
+		fputs("xfile: both default device state locations exist; select the original with XFILE_HOME\n", stderr);
+		return 4;
+	}
+	if (primary_exists)
+		return 0;
+	if (!safe_parent(base))
+		return 4;
+	if (alternate_exists)
+		use_alternate = 1;
+	else {
+		for (i = 0; i < sizeof(parents) / sizeof(parents[0]); i++) {
+			struct stat sb;
+			if (user_path(parent, NULL, parents[i]))
+				return 4;
+			if (lstat(parent, &sb)) {
+				if (errno == ENOENT)
+					break;
+				return 4;
+			}
+			if (!S_ISDIR(sb.st_mode))
+				return 4;
+			if (!safe_parent(parent) || access(parent, W_OK | X_OK))
+				use_alternate = 1;
+		}
+	}
+	if (use_alternate)
+		memcpy(out, alternate, strlen(alternate) + 1);
+	return 0;
+}
+
+/* After checkout containment has been checked, a concurrent path change must
+ * never redirect bootstrap, the vault or a forked worker to a different tree. */
+static char command_state[XV_PATH];
+
+int xp_state_path(char out[XV_PATH])
+{
+	if (select_state_path(out))
+		return 4;
+	return *command_state && strcmp(command_state, out) ? 4 : 0;
+}
+
+int xp_pin_state_path(char out[XV_PATH])
+{
+	if (xp_state_path(out))
+		return 4;
+	memcpy(command_state, out, strlen(out) + 1);
+	return 0;
+}
+
+static int lock_directory(int dir)
+{
+	while (flock(dir, LOCK_EX))
+		if (errno != EINTR)
+			return -1;
+	return 0;
+}
+
+static int make_private_dir(char *path)
+{
+	char *leaf = strrchr(path, '/');
+	int parent, rc = 4;
+	if (!leaf || leaf == path || !leaf[1])
+		return 4;
+	*leaf = 0;
+	if (!safe_parent(path)) {
+		*leaf = '/';
+		return 4;
+	}
+	parent = open(path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+	*leaf++ = '/';
+	if (parent < 0)
+		return 4;
+	if (!lock_directory(parent)) {
+		if (!mkdirat(parent, leaf, 0700)) {
+			/* mkdir honors even a umask which removes owner bits. Only
+			 * adjust the new directory inside this trusted parent. */
+			if (!fchmodat(parent, leaf, 0700, 0) && !fsync(parent))
+				rc = 0;
+		} else if (errno == EEXIST && safe_parent(path)) {
+			rc = 0;
+		}
+	}
+	close(parent);
+	return rc;
+}
+
+static int init_home(void)
+{
+	char path[XV_PATH], *slash;
+	const char *base = getenv("HOME");
+	if (!xp_home(path))
+		return 0;
+	if (xp_state_path(path))
+		return 4;
+	if (!getenv("XFILE_HOME")) {
+		if (!safe_parent(base))
+			return 4;
+		for (slash = path + strlen(base) + 1; (slash = strchr(slash, '/')); slash++) {
+			*slash = 0;
+			if (make_private_dir(path))
+				return 4;
+			*slash = '/';
+		}
+	}
+	return make_private_dir(path) || xp_home(path) ? 4 : 0;
+}
+static int in_tree(const char *path, const char *root)
+{
+	size_t n = strlen(root);
+	return !strncmp(path, root, n) && (!path[n] || path[n] == '/' || (n == 1 && root[0] == '/'));
+}
+static int read_exact(int fd, unsigned char *out, size_t n)
+{
+	unsigned char end;
+	ssize_t k;
+	while (n) {
+		k = read(fd, out, n);
+		if (k < 0 && errno == EINTR)
+			continue;
+		if (k <= 0)
+			return 4;
+		out += k;
+		n -= (size_t)k;
+	}
+	do {
+		k = read(fd, &end, 1);
+	} while (k < 0 && errno == EINTR);
+	return k != 0 ? 4 : 0;
+}
+enum wrap_backend { WRAP_FILE, WRAP_KEYCHAIN, WRAP_INVALID };
+
+static enum wrap_backend wrap_backend(void)
+{
+	const char *value = getenv("XFILE_UNLOCK_BACKEND");
+	char home[XV_PATH], path[XV_PATH];
+	int n, exists;
+	if (value) {
+		if (!strcmp(value, "file"))
+			return WRAP_FILE;
+		if (!strcmp(value, "keychain") && xk_supported())
+			return WRAP_KEYCHAIN;
+		return WRAP_INVALID;
+	}
+	if (getenv("XFILE_UNLOCK_FILE"))
+		return WRAP_FILE;
+	if (xp_state_path(home))
+		return WRAP_INVALID;
+	n = snprintf(path, sizeof(path), "%s/keychain-id", home);
+	if (n < 0 || n >= (int)sizeof(path) || (exists = presence(path)) < 0)
+		return WRAP_INVALID;
+	if (exists)
+		return xk_supported() ? WRAP_KEYCHAIN : WRAP_INVALID;
+	if (!xk_supported())
+		return WRAP_FILE;
+	if (user_path(path, NULL, ".xfile-device-unlock") || (exists = presence(path)) < 0)
+		return WRAP_INVALID;
+	return exists ? WRAP_FILE : WRAP_KEYCHAIN;
+}
+
+int xp_file_path(char out[XV_PATH])
+{
+	enum wrap_backend backend = wrap_backend();
+	const char *file = getenv("XFILE_UNLOCK_FILE");
+	out[0] = 0;
+	if (backend == WRAP_INVALID)
+		return 4;
+	if (backend == WRAP_KEYCHAIN && !file)
+		return 0;
+	return user_path(out, file, ".xfile-device-unlock");
+}
+
+/* Read only the complete, private, single-link file owned by this account. */
+static int raw_from_file(const char *home, unsigned char key[32])
+{
+	char path[XV_PATH], canonical[XV_PATH];
+	struct stat sb;
+	int fd, rc = 4;
+	if (xp_file_path(path) || !*path || !realpath(path, canonical) ||
+	    strcmp(canonical, path) || in_tree(canonical, home))
+		return rc;
+	fd = open(path, O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_NONBLOCK);
+	if (private_fd(fd, 0) && !fstat(fd, &sb) && (sb.st_mode & 07777) == 0600)
+		rc = read_exact(fd, key, 32);
+	if (fd >= 0)
+		close(fd);
+	return rc;
+}
+
+static int derive_wrap(const unsigned char raw[32], unsigned char out[32])
+{
+	static const char domain[] = "git-xfile/3/local-wrap";
+	return xf_hkdf(NULL, 0, raw, 32, domain, sizeof(domain)-1, out, 32) ? 4 : 0;
+}
+static int hex_digit(unsigned c)
+{
+	if (c >= '0' && c <= '9')
+		return (int)(c - '0');
+	if (c >= 'a' && c <= 'f')
+		return (int)(c - 'a' + 10);
+	if (c >= 'A' && c <= 'F')
+		return (int)(c - 'A' + 10);
+	return -1;
+}
+int xp_decode_hex(const char *str, unsigned char *out, size_t len)
+{
+	size_t i;
+	if (strlen(str) != 2 * len)
+		return -1;
+	for (i = 0; i < len; i++) {
+		int a = hex_digit((unsigned char)str[i * 2]), b = hex_digit((unsigned char)str[i * 2 + 1]);
+		if (a < 0 || b < 0)
+			return -1;
+		out[i] = (unsigned char)(a * 16 + b);
+	}
+	return 0;
+}
+void xp_hex(const unsigned char *b, size_t len, char *out)
+{
+	static const char digits[] = "0123456789abcdef";
+	size_t i;
+	for (i = 0; i < len; i++) {
+		out[i * 2] = digits[b[i] >> 4];
+		out[i * 2 + 1] = digits[b[i] & 15];
+	}
+	out[len * 2] = 0;
+}
+static int write_all(int fd, const unsigned char *p, size_t n)
+{
+	while (n) {
+		ssize_t k = write(fd, p, n);
+		if (k < 0 && errno == EINTR)
+			continue;
+		if (k <= 0)
+			return -1;
+		p += k;
+		n -= (size_t)k;
+	}
+	return 0;
+}
+/* Publish a complete, single-link inode without replacing a concurrently
+ * created destination. Linux and macOS keep that invariant even on a crash
+ * between publishing the file and cleaning up the temporary name. */
+static int publish_new(int dir, const char *tmp, const char *name)
+{
+#if defined(__linux__) && defined(SYS_renameat2)
+	return (int)syscall(SYS_renameat2, dir, tmp, dir, name, 1U /* RENAME_NOREPLACE */);
+#elif defined(__APPLE__)
+	return renameatx_np(dir, tmp, dir, name, RENAME_EXCL);
+#else
+	return linkat(dir, tmp, dir, name, 0);
+#endif
+}
+
+/* Directory is private, and installation is atomic. Initialization never
+ * replaces an existing identity, including after concurrent initialization. */
+static int write_private_at(int dir, const char *name, const void *buf, size_t n, int replace)
+{
+	const char *prefix = !strcmp(name, "identity") || !strcmp(name, "keychain-id") ?
+			     ".xfile-init-" : ".xfile-";
+	char tmp[32], hex[17];
+	unsigned char rnd[8];
+	int fd, rc = 7;
+	if (xf_random(rnd, sizeof(rnd)))
+		return 4;
+	xp_hex(rnd, sizeof(rnd), hex);
+	snprintf(tmp, sizeof(tmp), "%s%s", prefix, hex);
+	fd = openat(dir, tmp, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC | O_NOFOLLOW, 0600);
+	if (fd >= 0) {
+		int ok = !fchmod(fd, 0600) && !write_all(fd, buf, n) && !fsync(fd);
+		if (close(fd))
+			ok = 0;
+		if (ok) {
+			int r = replace ? renameat(dir, tmp, dir, name) : publish_new(dir, tmp, name);
+			if (!r)
+				rc = 0;
+			else if (!replace && errno == EEXIST)
+				rc = 3;
+		}
+		unlinkat(dir, tmp, 0);
+		if (!rc && fsync(dir))
+			rc = 7;
+	}
+	return rc;
+}
+
+static int write_private(const char *name, const void *buf, size_t n, int replace)
+{
+	char home[XV_PATH];
+	int dir, rc = 4;
+	if (xp_home(home))
+		return 4;
+	dir = open(home, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
+	if (private_fd(dir, 1))
+		rc = write_private_at(dir, name, buf, n, replace);
+	if (dir >= 0)
+		close(dir);
+	return rc;
+}
+static int read_local(const char *name)
+{
+	char home[XV_PATH];
+	int fd, dir;
+	if (xp_home(home))
+		return -1;
+	dir = open(home, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
+	if (!private_fd(dir, 1)) {
+		if (dir >= 0)
+			close(dir);
+		return -1;
+	}
+	fd = openat(dir, name, O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_NONBLOCK);
+	close(dir);
+	if (private_fd(fd, 0))
+		return fd;
+	if (fd >= 0)
+		close(fd);
+	return -1;
+}
+static const unsigned char identity_label[] = "xfile/3/identity";
+
+/* A copy of this random public identifier can be backed up with XFILE_HOME.
+ * Its Keychain item is access-controlled separately by macOS. */
+static int account_name(int create, char account[33])
+{
+	unsigned char id[16];
+	int fd, rc;
+	if (create) {
+		if (xf_random(id, sizeof(id)))
+			return 4;
+		rc = write_private("keychain-id", id, sizeof(id), 0);
+		if (rc && rc != 3)
+			return rc;
+	}
+	fd = read_local("keychain-id");
+	if (fd < 0)
+		return 4;
+	rc = read_exact(fd, id, sizeof(id));
+	close(fd);
+	if (!rc)
+		xp_hex(id, sizeof(id), account);
+	return rc;
+}
+
+/* A process can stop before publishing its first identity or Keychain ID.
+ * An unpublished temporary inode is not evidence of an established vault.
+ * Never discard unfamiliar files or follow a temporary entry's symlink. */
+static int init_temporary(int dir, const char *name)
+{
+	static const char prefix[] = ".xfile-init-";
+	struct stat sb;
+	const char *suffix;
+	if (strncmp(name, prefix, sizeof(prefix) - 1))
+		return 0;
+	suffix = name + sizeof(prefix) - 1;
+	return strlen(suffix) == 16 && strspn(suffix, "0123456789abcdef") == 16 &&
+	       !fstatat(dir, name, &sb, AT_SYMLINK_NOFOLLOW) && S_ISREG(sb.st_mode) &&
+	       sb.st_uid == geteuid() && !(sb.st_mode & 077) && sb.st_nlink == 1;
+}
+
+/* Missing keys must never be replaced for a previously initialized vault.
+ * This also covers local-only use with encrypted items but no device identity. */
+static int state_is_fresh(const char *home)
+{
+	struct dirent *entry;
+	DIR *dir = opendir(home);
+	int fresh = 1;
+	if (!dir)
+		return 0;
+	for (;;) {
+		errno = 0;
+		entry = readdir(dir);
+		if (!entry) {
+			if (errno)
+				fresh = 0;
+			break;
+		}
+		if (strcmp(entry->d_name, ".") && strcmp(entry->d_name, "..") &&
+		    strcmp(entry->d_name, "keychain-id") && !init_temporary(dirfd(dir), entry->d_name)) {
+			fresh = 0;
+			break;
+		}
+	}
+	closedir(dir);
+	return fresh;
+}
+
+int xp_wrap(unsigned char out[32])
+{
+	enum wrap_backend backend = wrap_backend();
+	unsigned char key[32] = { 0 };
+	char home[XV_PATH], account[33];
+	int rc = 4;
+	if (!xp_home(home)) {
+		if (backend == WRAP_FILE)
+			rc = raw_from_file(home, key);
+		else if (backend == WRAP_KEYCHAIN && !getenv("XFILE_UNLOCK_FILE") &&
+			 !account_name(0, account) && xk_read(account, key) == XK_OK)
+			rc = 0;
+	}
+	if (!rc)
+		rc = derive_wrap(key, out);
+	xf_wipe(key, sizeof(key));
+	return rc;
+}
+
+/* Never overwrite an existing or inaccessible Keychain item. */
+static int prepare_keychain(const char *home)
+{
+	char account[33];
+	unsigned char key[32];
+	enum xk_result state;
+	int rc = 4;
+	if (getenv("XFILE_UNLOCK_FILE"))
+		return rc;
+	if (account_name(0, account) && (!state_is_fresh(home) || account_name(1, account)))
+		return rc;
+	state = xk_read(account, key);
+	if (state == XK_OK)
+		rc = 0;
+	else if (state == XK_ABSENT && state_is_fresh(home) && !xf_random(key, 32)) {
+		state = xk_add(account, key);
+		if (state == XK_OK || state == XK_DUPLICATE)
+			rc = 0; /* xp_wrap re-reads the winner of a concurrent init. */
+	}
+	xf_wipe(key, sizeof(key));
+	return rc;
+}
+
+static int secret_with_wrap(const unsigned char wrap[32], unsigned char secret[32])
+{
+	unsigned char record[60];
+	int fd = read_local("identity"), rc = 4;
+	if (fd >= 0 && !read_exact(fd, record, sizeof(record)) &&
+	    !xf_open(wrap, record, identity_label, sizeof(identity_label) - 1, record + 12, 32, record + 44, secret))
+		rc = 0;
+	if (fd >= 0)
+		close(fd);
+	if (rc)
+		xf_wipe(secret, 32);
+	return rc;
+}
+int xp_load_secret(unsigned char secret[32])
+{
+	unsigned char wrap[32];
+	int rc = xp_wrap(wrap);
+	if (!rc)
+		rc = secret_with_wrap(wrap, secret);
+	else
+		xf_wipe(secret, 32);
+	xf_wipe(wrap, sizeof(wrap));
+	return rc;
+}
+
+/* XFILE_UNLOCK_FILE is accepted in Keychain mode ONLY for this command.
+ * When identity/state already exists, authenticate the raw recovery key
+ * against the protected identity before enrolling it with macOS. */
+int xp_keychain_import(void)
+{
+	unsigned char raw[32], existing[32], secret[32], wrap[32];
+	char home[XV_PATH], account[33];
+	enum xk_result state;
+	int rc = 4;
+	if (wrap_backend() != WRAP_KEYCHAIN || !getenv("XFILE_UNLOCK_FILE") ||
+	    init_home() || xp_home(home) || raw_from_file(home, raw) || derive_wrap(raw, wrap))
+		goto done;
+	if (!state_is_fresh(home) && secret_with_wrap(wrap, secret))
+		goto done;
+	if (account_name(1, account))
+		goto done;
+	state = xk_read(account, existing);
+	if (state == XK_ABSENT) {
+		state = xk_add(account, raw);
+		if (state == XK_OK || state == XK_DUPLICATE)
+			state = xk_read(account, existing);
+	}
+	if (state == XK_OK && !memcmp(raw, existing, sizeof(raw)))
+		rc = 0;
+done:
+	xf_wipe(raw, sizeof(raw));
+	xf_wipe(existing, sizeof(existing));
+	xf_wipe(secret, sizeof(secret));
+	xf_wipe(wrap, sizeof(wrap));
+	return rc;
+}
+
+/* Only a fresh state may create its default key. A caller-specified key is
+ * always caller-owned, including when the supplied pathname is missing. */
+static int prepare_file(const char *home)
+{
+	char path[XV_PATH], *leaf;
+	unsigned char raw[32];
+	int dir, rc = 4;
+	if (xp_file_path(path) || !*path || in_tree(path, home))
+		return 4;
+	if (presence(path) == 1)
+		return 0; /* xp_wrap authenticates and checks permissions. */
+	if (getenv("XFILE_UNLOCK_FILE") || !state_is_fresh(home))
+		return 4;
+	leaf = strrchr(path, '/');
+	*leaf++ = 0;
+	if (!safe_parent(path))
+		return 4;
+	dir = open(path, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
+	if (dir >= 0) {
+		if (!xf_random(raw, sizeof(raw))) {
+			rc = write_private_at(dir, leaf, raw, sizeof(raw), 0);
+			if (rc == 3)
+				rc = 0; /* Another device home may share this default key. */
+		}
+		close(dir);
+	}
+	xf_wipe(raw, sizeof(raw));
+	return rc;
+}
+
+/* Retain evidence that an identity existed even if its encrypted record is
+ * later lost. The public marker never authenticates or unlocks an identity. */
+static int check_device_id(int dir, const unsigned char secret[32])
+{
+	unsigned char pub[32], saved[32];
+	int fd, rc = 4;
+	xf_public(pub, secret);
+	fd = openat(dir, "device-id", O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_NONBLOCK);
+	if (fd >= 0) {
+		if (private_fd(fd, 0) && !read_exact(fd, saved, sizeof(saved)) &&
+		    !memcmp(pub, saved, sizeof(pub)))
+			rc = 0;
+		close(fd);
+	} else if (errno == ENOENT) {
+		rc = write_private_at(dir, "device-id", pub, sizeof(pub), 0);
+	}
+	return rc;
+}
+
+static int new_identity(int dir)
+{
+	unsigned char secret[32], wrap[32], record[60];
+	int rc = 4;
+	if (xp_wrap(wrap) || xf_random(secret, sizeof(secret)) ||
+	    xf_random(record, 12) ||
+	    xf_seal(wrap, record, identity_label, sizeof(identity_label) - 1,
+		    secret, sizeof(secret), record + 12, record + 44))
+		goto end;
+	rc = write_private_at(dir, "identity", record, sizeof(record), 0);
+end:
+	xf_wipe(wrap, sizeof(wrap));
+	xf_wipe(secret, sizeof(secret));
+	return rc;
+}
+
+int xp_bootstrap(int allow_new)
+{
+	char home[XV_PATH];
+	struct stat sb;
+	unsigned char secret[32];
+	enum wrap_backend backend;
+	int dir, rc = 4;
+	if (allow_new) {
+		const char *vault = getenv("XFILE_VAULT_DIR");
+		if (vault && *vault) {
+			char trees[XV_PATH];
+			int n = snprintf(trees, sizeof(trees), "%s/trees", vault);
+			if (n < 0 || n >= (int)sizeof(trees))
+				return 4;
+			if (presence(trees) != 0)
+				allow_new = 0;
+		}
+	}
+	if (xp_home(home) && (!allow_new || init_home() || xp_home(home)))
+		return 4;
+	dir = open(home, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
+	if (!private_fd(dir, 1))
+		goto end;
+	/* A descriptor lock on the state directory needs no removable lockfile.
+	 * It serializes competing first-use processes and is released on exit. */
+	if (lock_directory(dir))
+		goto end;
+	backend = wrap_backend();
+	if (backend == WRAP_INVALID)
+		goto end;
+	if (fstatat(dir, "identity", &sb, AT_SYMLINK_NOFOLLOW)) {
+		if (errno != ENOENT || !allow_new || !state_is_fresh(home))
+			goto end;
+		rc = backend == WRAP_FILE ? prepare_file(home) : prepare_keychain(home);
+		if (rc)
+			goto end;
+		rc = new_identity(dir);
+		if (rc)
+			goto end;
+	}
+	rc = xp_load_secret(secret);
+	if (rc) {
+		if (backend == WRAP_FILE)
+			fputs("xfile: unable to open the device identity using file-based unlock. "
+			      "Check the original identity and its 32-byte unlock file (mode 0600).\n", stderr);
+		else
+			fputs("xfile: unable to open the device identity using the macOS Keychain. "
+			      "Check the original identity, keychain-id and matching Keychain item.\n", stderr);
+	} else
+		rc = check_device_id(dir, secret);
+end:
+	if (dir >= 0)
+		close(dir);
+	xf_wipe(secret, sizeof(secret));
+	return rc;
+}
+
+static int private_trees(int dir)
+{
+	struct stat sb;
+	return !fstatat(dir, "trees", &sb, AT_SYMLINK_NOFOLLOW) && S_ISDIR(sb.st_mode) &&
+	       sb.st_uid == geteuid() && !(sb.st_mode & 077);
+}
+
+/* A dev.2 local-only vault could have been created without an identity.
+ * Its original key still unlocks it; never replace this ambiguous state
+ * with a new identity. Only use this compatibility path for an existing
+ * worktree. Vault operations authenticate encrypted records as usual. */
+int xp_legacy_local(void)
+{
+	const char *vault = getenv("XFILE_VAULT_DIR");
+	char home[XV_PATH];
+	DIR *dir;
+	struct dirent *entry;
+	unsigned char wrap[32];
+	int trees = 0, rc = 4;
+	if (xp_home(home) || !(dir = opendir(home)))
+		return 4;
+	if (vault && *vault) {
+		int external = open(vault, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
+		trees = private_fd(external, 1) && private_trees(external);
+		if (external >= 0)
+			close(external);
+	}
+	for (;;) {
+		errno = 0;
+		entry = readdir(dir);
+		if (!entry) {
+			if (!errno && trees)
+				rc = xp_wrap(wrap);
+			break;
+		}
+		if (!strcmp(entry->d_name, ".") || !strcmp(entry->d_name, ".."))
+			continue;
+		if (strcmp(entry->d_name, "trees") || !private_trees(dirfd(dir)))
+			break;
+		trees = 1;
+	}
+	closedir(dir);
+	xf_wipe(wrap, sizeof(wrap));
+	return rc;
+}
+
+int xp_ident(int init)
+{
+	unsigned char secret[32], pub[32];
+	char hex[65];
+	int rc = init ? xp_bootstrap(1) : 0;
+	if (!rc)
+		rc = xp_load_secret(secret);
+	if (!rc) {
+		xf_public(pub, secret);
+		xp_hex(pub, sizeof(pub), hex);
+		puts(hex);
+	}
+	xf_wipe(secret, sizeof(secret));
+	return rc;
+}
+static int text_copy(char *dest, size_t n, const char *source)
+{
+	size_t len = strlen(source);
+	if (!len || len >= n)
+		return -1;
+	memcpy(dest, source, len + 1);
+	return 0;
+}
+static int valid_name(const char *s)
+{
+	if (!*s || strlen(s) >= XP_ALIAS)
+		return 0;
+	for (; *s; s++)
+		if (!isalnum((unsigned char)*s) && *s != '-' && *s != '_' && *s != '.')
+			return 0;
+	return 1;
+}
+/* Endpoints are mechanical routes only. Identity always comes from Noise IK. */
+int xp_endpoint(const char *value, char *host, size_t hostcap, char port[6])
+{
+	const char *v, *colon;
+	size_t n;
+	unsigned long pn = 0;
+	if (!strcmp(value, "receive:only"))
+		return 4;
+	if (!strcmp(value, "lan:auto"))
+		return 3;
+	if (!strncmp(value, "unix:", 5))
+		return value[5] == '/' && strlen(value + 5) < sizeof(((struct sockaddr_un *)0)->sun_path) ? 1 : -1;
+	if (!strncmp(value, "tcp:", 4))
+		v = value + 4;
+	else if (!strncmp(value, "relay:", 6))
+		v = value + 6;
+	else
+		return -1;
+	if (*v == '[') {
+		v++;
+		colon = strchr(v, ']');
+		if (!colon || colon[1] != ':')
+			return -1;
+		n = (size_t)(colon - v);
+		colon += 2;
+	} else {
+		colon = strchr(v, ':');
+		if (!colon)
+			return -1;
+		n = (size_t)(colon - v);
+		colon++;
+	}
+	if (!n || n >= hostcap || !*colon || strlen(colon) > 5)
+		return -1;
+	for (size_t i = 0; i < n; i++)
+		if (!(isalnum((unsigned char)v[i]) || strchr(".:%_-", v[i])))
+			return -1;
+	for (const char *s = colon; *s; s++) {
+		if (*s < '0' || *s > '9')
+			return -1;
+		pn = pn * 10 + (unsigned)(*s - '0');
+	}
+	if (!pn || pn > 65535)
+		return -1;
+	memcpy(host, v, n);
+	host[n] = 0;
+	memcpy(port, colon, strlen(colon) + 1);
+	return value[0] == 'r' ? 2 : 0;
+}
+static int parse_profile(char *data, struct xp_profile *p)
+{
+	char *next = data, *line, host[XP_ENDPOINT], port[6], canon[XV_PATH];
+	int fields = 0;
+	memset(p, 0, sizeof(*p));
+	while (next) {
+		char *val;
+		size_t len;
+		line = next;
+		next = strchr(line, '\n');
+		if (next)
+			*next++ = 0;
+		len = strlen(line);
+		if (len && line[len - 1] == '\r')
+			line[--len] = 0;
+		if (!*line || line[0] == '#')
+			continue;
+		if (!len || strpbrk(line, "\t\r"))
+			return 2;
+		val = strchr(line, ' ');
+		if (!val || val == line || !val[1] || val[1] == ' ')
+			return 2;
+		*val++ = 0;
+		if (!strcmp(line, "workspace") && !(fields & 1)) {
+			if (xp_decode_hex(val, p->workspace, 16))
+				return 2;
+			fields |= 1;
+		} else if (!strcmp(line, "name") && !(fields & 2)) {
+			if (!valid_name(val) || text_copy(p->name, sizeof(p->name), val))
+				return 2;
+			fields |= 2;
+		} else if (!strcmp(line, "root") && !(fields & 4)) {
+			if (val[0] != '/' || text_copy(p->root, sizeof(p->root), val) ||
+			    !realpath(val, canon) || strcmp(val, canon))
+				return 2;
+			fields |= 4;
+		} else if (!strcmp(line, "listen") && !(fields & 8)) {
+			int kind = xp_endpoint(val, host, sizeof(host), port);
+			if (kind < 0 || kind > 2 ||
+			    text_copy(p->listen, sizeof(p->listen), val))
+				return 2;
+			fields |= 8;
+		} else if (!strcmp(line, "discovery") && !p->discovery[0]) {
+			struct in_addr iface;
+			if (inet_pton(AF_INET, val, &iface) != 1 || !iface.s_addr ||
+			    text_copy(p->discovery, sizeof(p->discovery), val))
+				return 2;
+		} else if (!strcmp(line, "peer") && p->count < XP_MAX_PEERS) {
+			struct xp_node *q = p->nodes + p->count;
+			char *key = strchr(val, ' '), *ep;
+			if (!key)
+				return 2;
+			*key++ = 0;
+			ep = strchr(key, ' ');
+			if (!ep)
+				return 2;
+			*ep++ = 0;
+			if (!valid_name(val) || text_copy(q->alias, sizeof(q->alias), val) ||
+			    xp_decode_hex(key, q->pub, 32) || text_copy(q->endpoint, sizeof(q->endpoint), ep) ||
+			    xp_endpoint(ep, host, sizeof(host), port) < 0)
+				return 2;
+			for (size_t i = 0; i < p->count; i++)
+				if (!strcmp(p->nodes[i].alias, q->alias) || !memcmp(p->nodes[i].pub, q->pub, 32))
+					return 2;
+			p->count++;
+		} else
+			return 2;
+	}
+	if (fields != 15)
+		return 2;
+	if (p->discovery[0] && xp_endpoint(p->listen, host, sizeof(host), port) != 0)
+		return 2;
+	for (size_t i = 0; i < p->count; i++)
+		if (!strcmp(p->nodes[i].alias, p->name) ||
+		    (!strcmp(p->nodes[i].endpoint, "lan:auto") && !p->discovery[0]))
+			return 2;
+	return 0;
+}
+static void profile_name(const char *root, char name[73])
+{
+	unsigned char digest[32];
+	memcpy(name, "profile-", 8);
+	xf_sha256(root, strlen(root), digest);
+	xp_hex(digest, 32, name + 8);
+}
+static int profile_location_ok(const char *root)
+{
+	char home[XV_PATH], key[XV_PATH], canonical[XV_PATH];
+	if (xp_home(home) || in_tree(home, root) || in_tree(root, home) ||
+	    xp_file_path(key) || (*key && (!realpath(key, canonical) ||
+					   strcmp(canonical, key) || in_tree(key, root))))
+		return 4;
+	return 0;
+}
+
+static int read_profile(int fd, struct xp_profile *p, char **original)
+{
+	struct stat sb;
+	char *data, *copy;
+	int rc = 4;
+	if (fstat(fd, &sb) || sb.st_size < 1 || sb.st_size > CFG_LIMIT)
+		return 2;
+	data = malloc((size_t)sb.st_size + 1);
+	if (!data)
+		return 7;
+	if (read_exact(fd, (unsigned char *)data, (size_t)sb.st_size) ||
+	    memchr(data, 0, (size_t)sb.st_size))
+		goto end;
+	data[sb.st_size] = 0;
+	copy = strdup(data);
+	if (!copy) {
+		rc = 7;
+		goto end;
+	}
+	rc = parse_profile(copy, p);
+	free(copy);
+	if (!rc)
+		rc = profile_location_ok(p->root);
+
+	if (!rc && original) {
+		*original = data;
+		data = NULL;
+	}
+end:
+	free(data);
+	return rc;
+}
+int xp_load_profile(struct xp_profile *p)
+{
+	char cwd[XV_PATH], name[73], *slash;
+	int fd, rc;
+	if (!getcwd(cwd, sizeof(cwd)))
+		return 4;
+	for (;;) {
+		profile_name(cwd, name);
+		fd = read_local(name);
+		if (fd >= 0) {
+			rc = read_profile(fd, p, NULL);
+			close(fd);
+			return !rc && !strcmp(cwd, p->root) ? 0 : 4;
+		}
+		slash = strrchr(cwd, '/');
+		if (!slash || slash == cwd)
+			break;
+		*slash = 0;
+	}
+	/* Local preview installations may still hold a single active profile.
+	 * All callers binding content additionally compare ctx->root exactly. */
+	fd = read_local("profile");
+	if (fd < 0)
+		return 4;
+	rc = read_profile(fd, p, NULL);
+	close(fd);
+	return rc;
+}
+/* Serialize explicit imports and invitation merges. The directory inode is
+ * stable across atomic profile replacement. Readers see whole profiles. */
+static int profile_dir(void)
+{
+	char home[XV_PATH];
+	int fd;
+	if (xp_home(home))
+		return -1;
+	fd = open(home, O_DIRECTORY | O_RDONLY | O_CLOEXEC | O_NOFOLLOW);
+	if (private_fd(fd, 1) && !lock_directory(fd))
+		return fd;
+	if (fd >= 0)
+		close(fd);
+	return -1;
+}
+
+int xp_config(const char *file, int save)
+{
+	struct xp_profile p;
+	char *raw = NULL, name[73];
+	int fd = open(file, O_RDONLY | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK), rc = 4;
+	if (private_fd(fd, 0))
+		rc = read_profile(fd, &p, save ? &raw : NULL);
+	if (fd >= 0)
+		close(fd);
+	if (!rc && save) {
+		int dir = profile_dir();
+		profile_name(p.root, name);
+		rc = dir < 0 ? 4 : write_private_at(dir, name, raw, strlen(raw), 1);
+		if (dir >= 0)
+			close(dir);
+	}
+	free(raw);
+	return rc;
+}
+
+/* Keep absent distinct from malformed/inaccessible. A legacy profile for
+ * this root is carried forward only after passing all its original checks. */
+static int pair_read(int dir, const char *root, struct xp_profile *out, char **raw)
+{
+	char name[73];
+	int fd, legacy = 0, rc;
+	profile_name(root, name);
+	fd = openat(dir, name, O_RDONLY | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK);
+	if (fd < 0 && errno == ENOENT) {
+		legacy = 1;
+		fd = openat(dir, "profile", O_RDONLY | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK);
+	}
+	if (fd < 0)
+		return errno == ENOENT ? 5 : 4;
+	rc = private_fd(fd, 0) ? read_profile(fd, out, raw) : 4;
+	close(fd);
+	if (!rc && strcmp(root, out->root)) {
+		if (raw)
+			FREE_AND_NULL(*raw);
+		rc = legacy ? 5 : 4;
+	}
+	return rc;
+}
+
+static int pair_public_key(unsigned char pub[32])
+{
+	unsigned char secret[32];
+	int rc = xp_load_secret(secret);
+	if (!rc)
+		xf_public(pub, secret);
+	xf_wipe(secret, sizeof(secret));
+	return rc;
+}
+
+int xp_device_name(char name[XP_ALIAS])
+{
+	char host[256] = { 0 }, suffix[13];
+	unsigned char pub[32];
+	size_t at = 0;
+	if (pair_public_key(pub))
+		return 4;
+	xp_hex(pub, 6, suffix);
+	if (gethostname(host, sizeof(host) - 1))
+		memcpy(host, "device", 7);
+	for (const char *p = host; *p && at < XP_ALIAS - sizeof(suffix) - 1; p++) {
+		unsigned char c = (unsigned char)*p;
+		name[at++] = (c < 128 && (isalnum(c) || c == '-' || c == '.' || c == '_')) ?
+			     (char)c : '-';
+	}
+	name[at++] = '-';
+	memcpy(name + at, suffix, sizeof(suffix));
+	return 0;
+}
+
+int xp_pair_prepare(const char *root, const char *name, const char *listen,
+		    const unsigned char *workspace, struct xp_profile *out)
+{
+	char canonical[XV_PATH], hostname[XP_ALIAS], host[XP_ENDPOINT], port[6];
+	int dir, rc;
+	if (!root || strpbrk(root, "\n\r\t") || !realpath(root, canonical) ||
+	    strcmp(root, canonical) || !listen)
+		return 2;
+	if (profile_location_ok(root))
+		return 4;
+	dir = profile_dir();
+	if (dir < 0)
+		return 4;
+	rc = pair_read(dir, root, out, NULL);
+	close(dir);
+	if (rc != 5) {
+		if (!rc) {
+			out->pair_existing = 1;
+			if (workspace && memcmp(workspace, out->workspace, 16))
+				rc = 3;
+		}
+		return rc;
+	}
+
+	memset(out, 0, sizeof(*out));
+	if (!name) {
+		if (xp_device_name(hostname))
+			return 4;
+		name = hostname;
+	}
+	if (!valid_name(name) || text_copy(out->name, sizeof(out->name), name) ||
+	    xp_endpoint(listen, host, sizeof(host), port) != 0 ||
+	    text_copy(out->listen, sizeof(out->listen), listen) ||
+	    text_copy(out->root, sizeof(out->root), root))
+		return 2;
+	if (workspace)
+		memcpy(out->workspace, workspace, 16);
+	else if (xf_random(out->workspace, 16))
+		return 7;
+	return 0;
+}
+
+/* An authenticated peer that used to receive only may now offer a
+ * route. Replace just its route, retaining all unrelated profile text. */
+static int upgrade_receive_route(int dir, const char *root, char *raw,
+				 const char *alias, const char *endpoint, int save)
+{
+	size_t alias_len = strlen(alias), old_len = strlen("receive:only");
+	char name[73], *line = raw;
+	while (*line) {
+		char *end = strchr(line, '\n'), *route;
+		size_t len = end ? (size_t)(end - line) : strlen(line);
+		if (len && line[len - 1] == '\r')
+			len--;
+		/* peer <alias> <64 hex> receive:only */
+		if (len == 5 + alias_len + 1 + 64 + 1 + old_len &&
+		    !memcmp(line, "peer ", 5) && !memcmp(line + 5, alias, alias_len) &&
+		    line[5 + alias_len] == ' ') {
+			size_t endpoint_len = strlen(endpoint);
+			size_t cap = strlen(raw) - old_len + endpoint_len + 1;
+			char *updated;
+			int rc = 7;
+			route = line + len - old_len;
+			if (memcmp(route, "receive:only", old_len) || cap > CFG_LIMIT + 1)
+				return 3;
+			if (!save)
+				return 0;
+			updated = malloc(cap);
+			if (updated) {
+				size_t head = (size_t)(route - raw);
+				memcpy(updated, raw, head);
+				memcpy(updated + head, endpoint, endpoint_len);
+				memcpy(updated + head + endpoint_len, route + old_len,
+				       cap - head - endpoint_len);
+				profile_name(root, name);
+				rc = write_private_at(dir, name, updated, cap - 1, 1);
+				free(updated);
+			}
+			return rc;
+		}
+		if (!end)
+			break;
+		line = end + 1;
+	}
+	return 3;
+}
+
+static int pair_update(const struct xp_profile *base, const char *alias,
+		       const unsigned char pub[32], const char *endpoint, int save)
+{
+	struct xp_profile live;
+	char *raw = NULL, *data = NULL;
+	char name[73], key[65], workspace[33], host[XP_ENDPOINT], port[6];
+	unsigned char local[32];
+	size_t rawlen, cap;
+	int dir, rc, n, kind;
+	if (!valid_name(alias) || !strcmp(alias, base->name) || !endpoint)
+		return 2;
+	if (pair_public_key(local) || !memcmp(local, pub, 32))
+		return 4;
+	kind = xp_endpoint(endpoint, host, sizeof(host), port);
+	if (kind != 0 && kind != 4)
+		return 2;
+	dir = profile_dir();
+	if (dir < 0)
+		return 4;
+	rc = pair_read(dir, base->root, &live, &raw);
+	if (rc == 5 && !base->pair_existing) {
+		live = *base;
+		live.count = 0;
+		rc = 0;
+	}
+	if (rc)
+		goto out;
+	if (strcmp(live.name, base->name) || strcmp(live.listen, base->listen) ||
+	    memcmp(live.workspace, base->workspace, 16)) {
+		rc = 3;
+		goto out;
+	}
+	for (size_t i = 0; i < live.count; i++) {
+		const struct xp_node *peer = &live.nodes[i];
+		int same_key = !memcmp(pub, peer->pub, 32);
+		int same_alias = !strcmp(alias, peer->alias);
+		if (same_key || same_alias) {
+			/* A source may already know an inbound route for this
+			 * receiver. Do not replace it with receive:only. */
+			rc = 3;
+			if (same_key && same_alias) {
+				if (kind == 4 || !strcmp(endpoint, peer->endpoint))
+					rc = 0;
+				else if (raw && !strcmp(peer->endpoint, "receive:only"))
+					rc = upgrade_receive_route(dir, base->root, raw, alias, endpoint, save);
+			}
+			goto out;
+		}
+	}
+	if (live.count == XP_MAX_PEERS) {
+		rc = 3;
+		goto out;
+	}
+	for (size_t i = 0; i < base->count; i++)
+		if (!strcmp(alias, base->nodes[i].alias) || !memcmp(pub, base->nodes[i].pub, 32)) {
+			rc = 3; /* Revoked while the invitation was open. */
+			goto out;
+		}
+
+	/* Append to existing text verbatim, preserving comments, discovery,
+	 * routes, and concurrent enrollment of other authorized peers. */
+	rawlen = raw ? strlen(raw) : 0;
+	cap = rawlen + XV_PATH + 3 * XP_ENDPOINT + 3 * XP_ALIAS + 256;
+	data = malloc(cap);
+	if (!data) {
+		rc = 7;
+		goto out;
+	}
+	xp_hex(pub, 32, key);
+	if (raw) {
+		n = snprintf(data, cap, "%s%speer %s %s %s\n", raw,
+			     raw[rawlen - 1] == '\n' ? "" : "\n", alias, key, endpoint);
+	} else {
+		xp_hex(base->workspace, 16, workspace);
+		n = snprintf(data, cap, "workspace %s\nname %s\nroot %s\nlisten %s\npeer %s %s %s\n",
+			     workspace, base->name, base->root, base->listen, alias, key, endpoint);
+	}
+	if (n < 0 || (size_t)n >= cap || n > CFG_LIMIT) {
+		rc = 7;
+		goto out;
+	}
+	profile_name(base->root, name);
+	rc = save ? write_private_at(dir, name, data, (size_t)n, 1) : 0;
+out:
+	free(data);
+	free(raw);
+	close(dir);
+	return rc;
+}
+int xp_pair_check(const struct xp_profile *base, const char *alias,
+		  const unsigned char pub[32], const char *endpoint)
+{
+	return pair_update(base, alias, pub, endpoint, 0);
+}
+
+int xp_pair_merge(const struct xp_profile *base, const char *alias,
+		  const unsigned char pub[32], const char *endpoint)
+{
+	return pair_update(base, alias, pub, endpoint, 1);
+}
+
+int xp_peer_key(const char *alias, unsigned char out[32])
+{
+	struct xp_profile p;
+	if (xp_load_profile(&p))
+		return 4;
+	for (size_t i = 0; i < p.count; i++)
+		if (!strcmp(alias, p.nodes[i].alias)) {
+			memcpy(out, p.nodes[i].pub, 32);
+			return 0;
+		}
+	return 4;
+}
+int xp_check_root(const char *root)
+{
+	struct xp_profile p;
+	return root && !xp_load_profile(&p) && !strcmp(root, p.root) ? 0 : 4;
+}
+
+int xp_workspace(const char *root, unsigned char out[16])
+{
+	struct xp_profile p;
+	if (!root || xp_load_profile(&p) || strcmp(root, p.root))
+		return 4;
+	memcpy(out, p.workspace, 16);
+	return 0;
+}
diff --git a/xfile/xfrange.c b/xfile/xfrange.c
new file mode 100644
index 0000000000..f3e678e8f3
--- /dev/null
+++ b/xfile/xfrange.c
@@ -0,0 +1,497 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Independently authenticated read lanes over one immutable object. The sparse
+ * spool is indexed in ciphertext coordinates; no private path enters its map. */
+#ifndef _POSIX_C_SOURCE
+#define _POSIX_C_SOURCE 200809L
+#endif
+#include "xfrange.h"
+#include "xfgrant.h"
+#include "xfrelay.h"
+#include "xfrate.h"
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/file.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#ifndef NO_PTHREADS
+#include <pthread.h>
+#endif
+
+#define RANGE_SIZE (4U * 1024 * 1024)
+#define LANES 4
+#define MAP_RECORD 64 /* ciphertext SHA-256 and context-bound MAC; flags are packed separately */
+#define XR_OVERHEAD (256ULL * 1024 * 1024)
+
+static void putnum(unsigned char *p, uint64_t n)
+{
+	unsigned i;
+	for (i = 0; i < 8; i++) {
+		p[7 - i] = (unsigned char)n;
+		n >>= 8;
+	}
+}
+static uint64_t getnum(const unsigned char *p)
+{
+	uint64_t n = 0;
+	unsigned i;
+	for (i = 0; i < 8; i++)
+		n = n * 256 + p[i];
+	return n;
+}
+static int code(struct xp_session *s, unsigned char b)
+{
+	return xp_send(s, &b, 1);
+}
+static int positioned(int fd, unsigned char *buf, size_t n, uint64_t off, int writing)
+{
+	while (n) {
+		ssize_t r = writing ? pwrite(fd, buf, n, (off_t)off) :
+				      pread(fd, buf, n, (off_t)off);
+		if (r < 0 && errno == EINTR)
+			continue;
+		if (r <= 0)
+			return 7;
+		buf += r;
+		off += (size_t)r;
+		n -= (size_t)r;
+	}
+	return 0;
+}
+struct serving {
+	const struct xv_ctx *ctx;
+	const struct xp_profile *profile;
+	struct xp_session *s;
+	const unsigned char *sk;
+	struct xv_item i;
+	int deputy;
+};
+static int current(const struct serving *v, int force)
+{
+	return v->deputy ? xg_may_send(v->ctx, v->profile, v->sk, v->s->remote, &v->i, force) :
+			   xv_allowed(v->ctx, v->s->remote, v->i.share, v->i.version, v->i.epoch);
+}
+static int send_block(struct serving *v, int fd, uint64_t off, uint64_t left)
+{
+	struct xf_sha256_ctx hash;
+	unsigned char data[XP_FRAME + 1];
+	xf_sha256_init(&hash);
+	while (left) {
+		size_t n = left > XP_FRAME ? XP_FRAME : (size_t)left;
+		if (current(v, 0))
+			return 5;
+		if (positioned(fd, data + 1, n, off, 0))
+			return 7;
+		xf_sha256_update(&hash, data + 1, n);
+		data[0] = XR_DATA;
+		if (xp_send(v->s, data, n + 1))
+			return 6;
+		left -= n;
+		off += n;
+	}
+	if (current(v, 0))
+		return 5;
+	data[0] = XR_HASH;
+	xf_sha256_final(&hash, data + 1);
+	return xp_send(v->s, data, 33);
+}
+int xp_range_serve(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *p,
+		   const unsigned char sk[32], const unsigned char pk[32], const unsigned char *req, size_t n)
+{
+	struct serving v = { .ctx = ctx, .profile = p, .s = s, .sk = sk };
+	unsigned char meta[73] = { 0 }, cmd[9];
+	struct stat sb;
+	int obj = -1, rc, slot;
+	uint64_t size;
+	if (n != 73 || req[0] != XR_OPEN)
+		return 6;
+	memcpy(v.i.share, req + 1, 16);
+	memcpy(v.i.version, req + 17, 16);
+	v.i.epoch = getnum(req + 33);
+	memcpy(v.i.owner, req + 41, 32);
+	v.deputy = memcmp(v.i.owner, pk, 32) != 0;
+	slot = xr_stream_slot(1);
+	if (slot < 0)
+		return code(s, XR_BUSY);
+	if (v.deputy) {
+		rc = current(&v, 1);
+		if (!rc)
+			rc = xv_cached(ctx, v.i.owner, v.i.share, v.i.version, v.i.epoch, &obj, NULL);
+		meta[0] = XR_DEPUTY;
+	} else {
+		rc = xv_export(ctx, s->remote, v.i.share, v.i.version, v.i.epoch, &obj, meta + 9);
+		if (!rc)
+			rc = xv_digest(ctx, s->remote, v.i.share, v.i.version, v.i.epoch, meta + 41);
+		meta[0] = XR_OWNER;
+	}
+	if (rc) {
+		rc = code(s, XR_DENIED);
+		goto done;
+	}
+	if (fstat(obj, &sb) || sb.st_size <= 0) {
+		rc = 7;
+		goto done;
+	}
+	size = (uint64_t)sb.st_size;
+	putnum(meta + 1, size);
+	rc = xp_send(s, meta, v.deputy ? 9 : sizeof(meta));
+	xf_wipe(meta + 9, 32);
+	while (!rc && !(rc = xp_recv(s, cmd, sizeof(cmd), &n))) {
+		uint64_t off;
+		if (n == 1 && cmd[0] == XR_FINISH) {
+			rc = code(s, current(&v, 1) ? XR_DENIED : XR_CONFIRMED);
+			break;
+		}
+		if (n != 9 || cmd[0] != XR_BLOCK || (off = getnum(cmd + 1)) >= size || off % RANGE_SIZE) {
+			rc = 6;
+			break;
+		}
+		rc = send_block(&v, obj, off, size - off > RANGE_SIZE ? RANGE_SIZE : size - off);
+		if (rc == 5) {
+			rc = code(s, XR_DENIED);
+			break;
+		}
+	}
+done:
+	xf_wipe(meta, sizeof(meta));
+	if (obj >= 0)
+		close(obj);
+	xr_stream_release(slot);
+	return rc;
+}
+
+struct transfer {
+	struct xr_receive *r;
+	uint64_t size;
+	unsigned blocks, pending;
+	int map;
+	unsigned *todo;
+#ifndef NO_PTHREADS
+	pthread_mutex_t bitmap_lock;
+#endif
+	unsigned char mapkey[32];
+};
+struct lane {
+	struct transfer *t;
+	struct xp_session s;
+	unsigned start, stride;
+	int connected, rc, slot, denied;
+#ifndef NO_PTHREADS
+	pthread_t thread;
+#endif
+};
+static int open_lane(struct lane *lane, int first)
+{
+	struct xr_receive *r = lane->t->r;
+	unsigned char req[73] = { XR_OPEN }, meta[73];
+	int deputy = memcmp(r->source->pub, r->item->owner, 32) != 0;
+	uint64_t size;
+	size_t n;
+	int rc;
+	lane->slot = xr_stream_slot(0);
+	if (lane->slot < 0)
+		return 8; /* optional lane can be omitted */
+	rc = xp_connect_session(&lane->s, r->profile, r->source, r->secret);
+	if (rc)
+		return rc;
+	lane->connected = 1;
+	memcpy(req + 1, r->item->share, 16);
+	memcpy(req + 17, r->item->version, 16);
+	putnum(req + 33, r->item->epoch);
+	memcpy(req + 41, r->item->owner, 32);
+	if (xp_send(&lane->s, req, sizeof(req)) || xp_recv(&lane->s, meta, sizeof(meta), &n))
+		return 6;
+	if (n == 1 && meta[0] == XR_DENIED) {
+		lane->denied = 1;
+		return 5;
+	}
+	if (n == 1 && meta[0] == XR_BUSY)
+		return 8;
+	rc = 6;
+	if (n != (deputy ? 9U : 73U) || meta[0] != (deputy ? XR_DEPUTY : XR_OWNER))
+		goto out;
+	size = getnum(meta + 1);
+	if (!size || size > r->item->bytes + XR_OVERHEAD || (!first && size != lane->t->size))
+		goto out;
+	if (!deputy) {
+		if (first) {
+			memcpy(r->key, meta + 9, 32);
+			memcpy(r->item->digest, meta + 41, 32);
+		} else if (memcmp(r->key, meta + 9, 32) || memcmp(r->item->digest, meta + 41, 32))
+			goto out;
+	}
+	lane->t->size = size;
+	rc = 0;
+out:
+	xf_wipe(meta, sizeof(meta));
+	return rc;
+}
+static void close_lane(struct lane *lane)
+{
+	if (lane->connected)
+		xp_disconnect(&lane->s);
+	if (lane->slot >= 0)
+		xr_stream_release(lane->slot);
+	lane->slot = -1;
+	lane->connected = 0;
+}
+static int finish_lane(struct lane *lane)
+{
+	unsigned char reply;
+	size_t n;
+	if (code(&lane->s, XR_FINISH) || xp_recv(&lane->s, &reply, 1, &n) || n != 1)
+		return 6;
+	if (reply == XR_DENIED) {
+		lane->denied = 1;
+		return 5;
+	}
+	return reply == XR_CONFIRMED ? 0 : 6;
+}
+static uint64_t block_len(const struct transfer *t, unsigned block)
+{
+	uint64_t rest = t->size - (uint64_t)block * RANGE_SIZE;
+	return rest < RANGE_SIZE ? rest : RANGE_SIZE;
+}
+static void map_mac(const struct transfer *t, unsigned block, const unsigned char digest[32], unsigned char mac[32])
+{
+	unsigned char data[48];
+	putnum(data, block);
+	putnum(data + 8, t->size);
+	memcpy(data + 16, digest, 32);
+	xf_hmac(t->mapkey, 32, data, sizeof(data), mac);
+}
+static uint64_t record_offset(const struct transfer *t, unsigned block)
+{
+	return (t->blocks + 7) / 8 + (uint64_t)block * MAP_RECORD;
+}
+static int mark_complete(struct transfer *t, unsigned block)
+{
+	unsigned char bits = 0;
+	int rc;
+#ifndef NO_PTHREADS
+	if (pthread_mutex_lock(&t->bitmap_lock))
+		return 7;
+#endif
+	rc = positioned(t->map, &bits, 1, block / 8, 0);
+	bits |= (unsigned char)(1U << (block % 8));
+	if (!rc)
+		rc = positioned(t->map, &bits, 1, block / 8, 1);
+#ifndef NO_PTHREADS
+	pthread_mutex_unlock(&t->bitmap_lock);
+#endif
+	return rc;
+}
+static int verified_block(const struct transfer *t, unsigned block)
+{
+	unsigned char rec[MAP_RECORD], mac[32], buf[XP_FRAME], digest[32], bits;
+	struct xf_sha256_ctx h;
+	uint64_t off = (uint64_t)block * RANGE_SIZE, left = block_len(t, block);
+	if (positioned(t->map, &bits, 1, block / 8, 0) || !(bits & (1U << (block % 8))) ||
+	    positioned(t->map, rec, sizeof(rec), record_offset(t, block), 0))
+		return 0;
+	map_mac(t, block, rec, mac);
+	if (memcmp(mac, rec + 32, 32))
+		return 0;
+	xf_sha256_init(&h);
+	while (left) {
+		size_t len = left > sizeof(buf) ? sizeof(buf) : (size_t)left;
+		if (positioned(t->r->datafd, buf, len, off, 0))
+			return 0;
+		xf_sha256_update(&h, buf, len);
+		left -= len;
+		off += len;
+	}
+	xf_sha256_final(&h, digest);
+	return !memcmp(rec, digest, 32);
+}
+static int receive_block(struct lane *lane, unsigned b)
+{
+	struct transfer *t = lane->t;
+	unsigned char cmd[9] = { XR_BLOCK }, msg[XP_FRAME + 1], rec[MAP_RECORD];
+	uint64_t off = (uint64_t)b * RANGE_SIZE, left = block_len(t, b);
+	struct xf_sha256_ctx h;
+	size_t n;
+	putnum(cmd + 1, off);
+	if (xp_send(&lane->s, cmd, sizeof(cmd)))
+		return 6;
+	xf_sha256_init(&h);
+	while (left) {
+		if (xp_recv(&lane->s, msg, sizeof(msg), &n))
+			return 6;
+		if (n == 1 && msg[0] == XR_DENIED) {
+			lane->denied = 1;
+			return 5;
+		}
+		if (n < 2 || msg[0] != XR_DATA || n - 1 > left)
+			return 6;
+		if (positioned(t->r->datafd, msg + 1, n - 1, off, 1))
+			return 7;
+		xf_sha256_update(&h, msg + 1, n - 1);
+		left -= n - 1;
+		off += n - 1;
+	}
+	xf_sha256_final(&h, rec);
+	if (xp_recv(&lane->s, msg, sizeof(msg), &n))
+		return 6;
+	if (n == 1 && msg[0] == XR_DENIED) {
+		lane->denied = 1;
+		return 5;
+	}
+	if (n != 33 || msg[0] != XR_HASH || memcmp(msg + 1, rec, 32))
+		return 6;
+	map_mac(t, b, rec, rec + 32);
+	/* On crash a bit may reach disk before the corresponding pages; the
+	 * reader therefore rehashes every authenticated bit before skipping. */
+	if (positioned(t->map, rec, sizeof(rec), record_offset(t, b), 1))
+		return 7;
+	return mark_complete(t, b);
+}
+static void *run_lane(void *arg)
+{
+	struct lane *lane = arg;
+	unsigned block;
+	for (block = lane->start; block < lane->t->pending; block += lane->stride) {
+		if ((lane->rc = receive_block(lane, lane->t->todo[block])))
+			break;
+	}
+	if (!lane->rc)
+		lane->rc = finish_lane(lane);
+	return NULL;
+}
+static int open_map(struct transfer *t, const char *name)
+{
+	struct stat st;
+	t->map = openat(t->r->partdir, name, O_CREAT | O_RDWR | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
+	if (t->map < 0 || fstat(t->map, &st) || !S_ISREG(st.st_mode) || st.st_uid != geteuid() ||
+	    st.st_nlink != 1 || (st.st_mode & 077) || flock(t->map, LOCK_EX | LOCK_NB))
+		return 7;
+	if (ftruncate(t->map, (off_t)record_offset(t, t->blocks)) || ftruncate(t->r->datafd, (off_t)t->size))
+		return 7;
+	xf_hmac(t->r->vault->wrap, 32, name, strlen(name), t->mapkey);
+	return 0;
+}
+int xp_range_fetch(struct xr_receive *r, int *discard)
+{
+	struct transfer t = { .r = r, .map = -1,
+#ifndef NO_PTHREADS
+		.bitmap_lock = PTHREAD_MUTEX_INITIALIZER
+#endif
+	};
+	struct lane lanes[LANES] = { { .t = NULL } };
+	int rc, cache = -1;
+	unsigned i, n = 1;
+	char mapname[90];
+#ifndef NO_PTHREADS
+	unsigned started = 0;
+	int multiplex = strncmp(r->source->endpoint, "relay:", 6) != 0;
+#endif
+	for (i = 0; i < LANES; i++) {
+		lanes[i].t = &t;
+		lanes[i].slot = -1;
+	}
+	if (strlen(r->partname) != 86)
+		return 7;
+	memcpy(mapname, r->partname, 81);
+	memcpy(mapname + 81, ".bits", 6);
+#ifndef NO_PTHREADS
+	/* Probe outside any paired stream. Old relays can pair just one
+	 * connection, including while a client waits for the grant below. */
+	if (!multiplex && r->max_lanes > 1 && r->item->bytes > RANGE_SIZE)
+		multiplex = xp_relay_can_multiplex(r->source->endpoint);
+#endif
+	rc = open_lane(lanes, 1);
+	if (rc)
+		goto out;
+	if (!xv_cached(r->vault, r->item->owner, r->item->share, r->item->version, r->item->epoch, &cache, NULL)) {
+		close(cache);
+		rc = finish_lane(lanes);
+		close_lane(lanes);
+		if (rc)
+			goto out;
+		rc = xv_apply_cached(r->vault, r->item, r->sealed, r->guard, r->guard_arg);
+		if (rc != 5 && rc != 6)
+			goto out;
+		rc = open_lane(lanes, 0);
+		if (rc)
+			goto out;
+	}
+	t.blocks = (unsigned)((t.size + RANGE_SIZE - 1) / RANGE_SIZE);
+	t.todo = calloc(t.blocks, sizeof(*t.todo));
+	if (!t.todo || (rc = open_map(&t, mapname))) {
+		rc = 7;
+		goto out;
+	}
+	for (i = 0; i < t.blocks; i++) {
+		if (!verified_block(&t, i))
+			t.todo[t.pending++] = i;
+	}
+#ifndef NO_PTHREADS
+	if (multiplex) {
+		while (n < LANES && n < r->max_lanes && n < t.pending) {
+			rc = open_lane(lanes + n, 0);
+			if (rc == 8) {
+				close_lane(lanes + n);
+				rc = 0;
+				break;
+			}
+			if (rc)
+				goto out;
+			n++;
+		}
+	}
+#endif
+	for (i = 0; i < n; i++) {
+		lanes[i].start = i;
+		lanes[i].stride = n;
+	}
+#ifndef NO_PTHREADS
+	for (i = 1; i < n; i++) {
+		if (pthread_create(&lanes[i].thread, NULL, run_lane, lanes + i)) {
+			rc = 7;
+			break;
+		}
+		started++;
+	}
+#endif
+	if (!rc)
+		run_lane(lanes);
+#ifndef NO_PTHREADS
+	for (i = 1; i <= started; i++)
+		pthread_join(lanes[i].thread, NULL);
+#endif
+	for (i = 0; i < n; i++)
+		if (lanes[i].rc && (!rc || lanes[i].rc == 5))
+			rc = lanes[i].rc;
+	if (!rc && (fsync(r->datafd) || lseek(r->datafd, 0, SEEK_SET) < 0))
+		rc = 7;
+	if (!rc) {
+		rc = xv_receive(r->vault, r->item->owner, r->item, r->key, r->datafd,
+				r->sealed, r->guard, r->guard_arg);
+		if (rc == 5 || rc == 6)
+			*discard = 1;
+	}
+out:
+	for (i = 0; i < LANES; i++) {
+		if (lanes[i].denied)
+			*discard = 1;
+		close_lane(lanes + i);
+	}
+	if (!rc)
+		*discard = 1;
+	if (*discard)
+		unlinkat(r->partdir, mapname, 0);
+	if (t.map >= 0 && !*discard) {
+		if (fsync(r->datafd) || fsync(t.map))
+			rc = 7;
+	}
+	if (t.map >= 0)
+		close(t.map);
+#ifndef NO_PTHREADS
+	pthread_mutex_destroy(&t.bitmap_lock);
+#endif
+	free(t.todo);
+	xf_wipe(t.mapkey, 32);
+	return rc == 8 ? 5 : rc;
+}
diff --git a/xfile/xfrange.h b/xfile/xfrange.h
new file mode 100644
index 0000000000..45e5ef16d5
--- /dev/null
+++ b/xfile/xfrange.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_RANGE_H
+#define XF_RANGE_H
+#include "xfpeer_int.h"
+
+enum xr_packet {
+	XR_LIST = 48, XR_CAPS, XR_OPEN, XR_OWNER, XR_DEPUTY, XR_BLOCK,
+	XR_DATA, XR_HASH, XR_FINISH, XR_CONFIRMED, XR_DENIED, XR_BUSY
+};
+struct xr_receive {
+	const struct xv_ctx *vault;
+	const struct xp_profile *profile;
+	const struct xp_node *source;
+	const unsigned char *secret;
+	struct xv_item *item;
+	unsigned char *key;
+	int partdir, datafd, sealed;
+	unsigned max_lanes;
+	const char *partname;
+	xv_guard guard;
+	void *guard_arg;
+};
+int xp_range_serve(const struct xv_ctx *, struct xp_session *, const struct xp_profile *,
+		   const unsigned char[32], const unsigned char[32], const unsigned char *, size_t);
+int xp_range_fetch(struct xr_receive *, int *discard);
+#endif
diff --git a/xfile/xfrate.c b/xfile/xfrate.c
new file mode 100644
index 0000000000..44fe5d48f1
--- /dev/null
+++ b/xfile/xfrate.c
@@ -0,0 +1,148 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _POSIX_C_SOURCE
+#define _POSIX_C_SOURCE 200809L
+#endif
+#include "xfrate.h"
+#include "xfpeer_int.h"
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/file.h>
+#include <sys/stat.h>
+#include <time.h>
+#include <unistd.h>
+#ifndef NO_PTHREADS
+#include <pthread.h>
+#endif
+
+#define LIST_BURST 24
+#define TOKEN_MS 125
+#define STREAMS 8
+/* Use milliseconds of refill credit so there is no floating point rounding. */
+struct budget {
+	unsigned char peer[32];
+	unsigned credit;
+	unsigned long long updated;
+};
+static struct budget budgets[XP_MAX_PEERS];
+#ifndef NO_PTHREADS
+static pthread_mutex_t budget_lock = PTHREAD_MUTEX_INITIALIZER;
+#endif
+
+unsigned long long xr_clock_ms(void)
+{
+	struct timespec t;
+	if (clock_gettime(CLOCK_MONOTONIC, &t))
+		return 0;
+	return (unsigned long long)t.tv_sec * 1000 + (unsigned long long)t.tv_nsec / 1000000;
+}
+
+static int charge(const unsigned char peer[32], unsigned long long now)
+{
+	const unsigned capacity = LIST_BURST * TOKEN_MS;
+	struct budget *old = NULL;
+	size_t i;
+	for (i = 0; i < XP_MAX_PEERS; i++) {
+		struct budget *b = budgets + i;
+		if (b->updated && !memcmp(b->peer, peer, 32)) {
+			unsigned long long elapsed = now >= b->updated ? now - b->updated : 0;
+			b->credit += elapsed < capacity - b->credit ? (unsigned)elapsed : capacity - b->credit;
+			b->updated = now;
+			if (b->credit < TOKEN_MS)
+				return 0;
+			b->credit -= TOKEN_MS;
+			return 1;
+		}
+		if (!old && (!b->updated || (now >= b->updated && now - b->updated >= capacity)))
+			old = b;
+	}
+	if (!old)
+		return 0;
+	memcpy(old->peer, peer, 32);
+	old->updated = now;
+	old->credit = capacity - TOKEN_MS;
+	return 1;
+}
+
+int xr_allow_list(const unsigned char peer[32])
+{
+	unsigned long long now = xr_clock_ms();
+	int ok;
+	if (!now)
+		return 0;
+#ifndef NO_PTHREADS
+	if (pthread_mutex_lock(&budget_lock))
+		return 0;
+#endif
+	ok = charge(peer, now);
+#ifndef NO_PTHREADS
+	pthread_mutex_unlock(&budget_lock);
+#endif
+	return ok;
+}
+
+int xr_stream_slot(int serving)
+{
+	char root[XV_PATH], name[32];
+	struct stat sb;
+	int dir, i, fd = -1;
+	(void)serving; /* Both roles intentionally draw from the same identity's pool. */
+	if (xp_home(root))
+		return -1;
+	dir = open(root, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+	if (dir < 0)
+		return -1;
+	if (fstat(dir, &sb) || !S_ISDIR(sb.st_mode) || sb.st_uid != geteuid() || (sb.st_mode & 077))
+		goto out;
+	for (i = 0; i < STREAMS; i++) {
+		snprintf(name, sizeof(name), "stream-%d.lock", i);
+		fd = openat(dir, name, O_RDWR | O_CREAT | O_CLOEXEC | O_NOFOLLOW | O_NONBLOCK, 0600);
+		if (fd < 0)
+			break;
+		if (fstat(fd, &sb) || !S_ISREG(sb.st_mode) || sb.st_nlink != 1 ||
+		    sb.st_uid != geteuid() || (sb.st_mode & 077)) {
+			close(fd);
+			fd = -1;
+			break;
+		}
+		if (!flock(fd, LOCK_EX | LOCK_NB))
+			break;
+		{
+			int busy = errno == EWOULDBLOCK || errno == EAGAIN;
+			close(fd);
+			fd = -1;
+			if (!busy)
+				break;
+		}
+	}
+out:
+	close(dir);
+	return fd;
+}
+
+void xr_stream_release(int fd)
+{
+	if (fd >= 0)
+		close(fd);
+}
+
+int xr_retry_dial(int error_number, unsigned attempt, unsigned long long start_ms)
+{
+	struct timespec delay;
+	unsigned long long now = xr_clock_ms();
+	unsigned ms;
+	if (attempt >= 2 || !start_ms || now < start_ms)
+		return 0;
+	if (error_number != ECONNREFUSED && error_number != ECONNRESET &&
+	    error_number != ENETUNREACH && error_number != EHOSTUNREACH &&
+	    error_number != ETIMEDOUT && error_number != EAGAIN)
+		return 0;
+	ms = 50U << attempt;
+	if (now - start_ms + ms > 250)
+		return 0;
+	delay.tv_sec = 0;
+	delay.tv_nsec = (long)ms * 1000000;
+	/* An interruption ends this retry instead of swallowing cancellation. */
+	return !nanosleep(&delay, NULL);
+}
diff --git a/xfile/xfrate.h b/xfile/xfrate.h
new file mode 100644
index 0000000000..2e5fe2d06f
--- /dev/null
+++ b/xfile/xfrate.h
@@ -0,0 +1,13 @@
+#ifndef XFILE_RATE_H
+#define XFILE_RATE_H
+
+/* Called only after a peer has authenticated against the local profile. */
+int xr_allow_list(const unsigned char peer[32]);
+/* A device has eight data streams in total. Control sessions take no slot.
+ * The fd owns the nonblocking OS lock. Close it on every completion path. */
+int xr_stream_slot(int serving);
+void xr_stream_release(int fd);
+/* Returns true after sleeping if another same-endpoint dial is warranted. */
+int xr_retry_dial(int error_number, unsigned attempt, unsigned long long start_ms);
+unsigned long long xr_clock_ms(void);
+#endif
diff --git a/xfile/xfrelay.c b/xfile/xfrelay.c
new file mode 100644
index 0000000000..4bbfe7fe1c
--- /dev/null
+++ b/xfile/xfrelay.c
@@ -0,0 +1,400 @@
+/* The relay pairs two outbound sockets. It never dials another host or
+ * receives a vault key. A relay key controls admission to this single lane.
+ * Only the Noise endpoint authenticates the peer and authorizes an item. */
+#include "xfrelay.h"
+#include "xfrate.h"
+#ifndef NO_PTHREADS
+#include <pthread.h>
+#endif
+#include "xfcrypto.h"
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/stat.h>
+#include <sys/time.h>
+#include <time.h>
+#include <unistd.h>
+#define RELAY_PROBE 2
+#ifndef MSG_NOSIGNAL
+# define MSG_NOSIGNAL 0
+#endif
+
+static int transfer(int fd, unsigned char *buf, size_t len, int writing)
+{
+	while (len) {
+		ssize_t n = writing ? send(fd, buf, len, MSG_NOSIGNAL) : recv(fd, buf, len, 0);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0)
+			return -1;
+		buf += n;
+		len -= (size_t)n;
+	}
+	return 0;
+}
+
+static int timeout_fd(int fd, int seconds)
+{
+	struct timeval t = { 0, 0 };
+	t.tv_sec = seconds;
+	return setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &t, sizeof(t)) ||
+	       setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &t, sizeof(t));
+}
+
+static int read_key(unsigned char key[32])
+{
+	const char *path = getenv("XFILE_RELAY_KEY_FILE");
+	struct stat st;
+	size_t got = 0;
+	int fd, rc = -1;
+	if (!path || path[0] != '/')
+		return -1;
+	fd = open(path, O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_NONBLOCK);
+	if (fd < 0)
+		return -1;
+	if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_nlink != 1 ||
+	    st.st_uid != geteuid() || (st.st_mode & 077) || st.st_size != 32)
+		goto done;
+	while (got < 32) {
+		ssize_t n = read(fd, key + got, 32 - got);
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n <= 0)
+			goto done;
+		got += (size_t)n;
+	}
+	rc = 0;
+done:
+	close(fd);
+	return rc;
+}
+
+static int same_mac(const unsigned char a[32], const unsigned char b[32])
+{
+	unsigned char d = 0;
+	size_t i;
+	for (i = 0; i < 32; i++)
+		d |= a[i] ^ b[i];
+	return d == 0;
+}
+
+/* domain byte, publisher/client role, independent server and client nonces. */
+static int authenticate(int fd, const unsigned char key[32], int server, int role)
+{
+	unsigned char transcript[66] = { 0 }, reply[65], tag[32];
+	int result = -1;
+	transcript[0] = 'C';
+	if (server) {
+		if (xf_random(transcript + 2, 32) || transfer(fd, transcript + 2, 32, 1) ||
+		    transfer(fd, reply, sizeof(reply), 0) || reply[0] > RELAY_PROBE)
+			goto done;
+#ifdef NO_PTHREADS
+		if (reply[0] == RELAY_PROBE)
+			goto done;
+#endif
+		transcript[1] = reply[0];
+		memcpy(transcript + 34, reply + 1, 32);
+		xf_hmac(key, 32, transcript, sizeof(transcript), tag);
+		if (!same_mac(tag, reply + 33))
+			goto done;
+		transcript[0] = 'S';
+		xf_hmac(key, 32, transcript, sizeof(transcript), tag);
+		if (transfer(fd, tag, 32, 1))
+			goto done;
+	} else {
+		if (transfer(fd, transcript + 2, 32, 0) || xf_random(transcript + 34, 32))
+			goto done;
+		reply[0] = transcript[1] = (unsigned char)role;
+		memcpy(reply + 1, transcript + 34, 32);
+		xf_hmac(key, 32, transcript, sizeof(transcript), reply + 33);
+		if (transfer(fd, reply, sizeof(reply), 1) || transfer(fd, reply, 32, 0))
+			goto done;
+		transcript[0] = 'S';
+		xf_hmac(key, 32, transcript, sizeof(transcript), tag);
+		if (!same_mac(tag, reply))
+			goto done;
+	}
+	result = transcript[1];
+done:
+	xf_wipe(transcript, sizeof(transcript));
+	xf_wipe(reply, sizeof(reply));
+	xf_wipe(tag, sizeof(tag));
+	return result;
+}
+
+/* The extended role is covered by both existing HMAC transcripts. An old
+ * relay closes an unknown role; its data protocol remains fully usable.
+ * A dropped probe never causes a peer switch or a weaker data handshake. */
+int xp_relay_can_multiplex(const char *ep)
+{
+#ifndef NO_PTHREADS
+	unsigned char key[32] = { 0 };
+	char addr[512];
+	int fd = -1, ok = 0;
+	if (!strncmp(ep, "relay:", 6) && strlen(ep + 6) < sizeof(addr) - 4 && !read_key(key)) {
+		memcpy(addr, "tcp:", 4);
+		memcpy(addr + 4, ep + 6, strlen(ep + 6) + 1);
+		fd = xp_socket_open(addr, 0);
+		if (fd >= 0 && !timeout_fd(fd, 1))
+			ok = authenticate(fd, key, 0, RELAY_PROBE) == RELAY_PROBE;
+	}
+	if (fd >= 0)
+		close(fd);
+	xf_wipe(key, sizeof(key));
+	return ok;
+#else
+	(void)ep;
+	return 0;
+#endif
+}
+
+int xp_relay_stream(const char *ep, int publish)
+{
+	unsigned char key[32] = { 0 }, ack = 0;
+	char addr[512];
+	int fd = -1;
+	if (strncmp(ep, "relay:", 6) || strlen(ep + 6) >= sizeof(addr) - 4 || read_key(key))
+		goto done;
+	memcpy(addr, "tcp:", 4);
+	memcpy(addr + 4, ep + 6, strlen(ep + 6) + 1);
+	fd = xp_socket_open(addr, 0);
+	if (fd >= 0 && (authenticate(fd, key, 0, publish) < 0 || timeout_fd(fd, publish ? 80 : 10) ||
+			transfer(fd, &ack, 1, 0) || ack != 0xa1 || timeout_fd(fd, 15))) {
+		close(fd);
+		fd = -1;
+	}
+done:
+	xf_wipe(key, sizeof(key));
+	return fd;
+}
+
+struct pipe_buf {
+	unsigned char b[32768];
+	size_t off, len;
+	int eof, closed;
+};
+
+/* Two bounded buffers preserve backpressure in either direction. */
+void xp_relay_pump(int f[2])
+{
+	struct pipe_buf buf[2] = { 0 };
+	int i;
+	for (i = 0; i < 2; i++) {
+		int flags = fcntl(f[i], F_GETFL);
+		if (flags < 0 || fcntl(f[i], F_SETFL, flags | O_NONBLOCK))
+			return;
+	}
+	for (;;) {
+		struct pollfd p[2] = { { f[0], 0, 0 }, { f[1], 0, 0 } };
+		int ready;
+		for (i = 0; i < 2; i++) {
+			if (!buf[i].len && !buf[i].eof)
+				p[i].events |= POLLIN;
+			if (buf[1 - i].len)
+				p[i].events |= POLLOUT;
+			if (buf[i].eof && !buf[i].len && !buf[i].closed) {
+				shutdown(f[1 - i], SHUT_WR);
+				buf[i].closed = 1;
+			}
+		}
+		if (buf[0].closed && buf[1].closed)
+			break;
+		ready = poll(p, 2, 60000);
+		if (ready < 0 && errno == EINTR)
+			continue;
+		if (ready <= 0)
+			break;
+		for (i = 0; i < 2; i++) {
+			ssize_t n;
+			struct pipe_buf *w = &buf[1 - i];
+			if (p[i].revents & (POLLERR | POLLNVAL))
+				return;
+			if ((p[i].revents & (POLLIN | POLLHUP)) && !buf[i].eof && !buf[i].len) {
+				n = recv(f[i], buf[i].b, sizeof(buf[i].b), 0);
+				if (n > 0) {
+					buf[i].len = (size_t)n;
+					buf[i].off = 0;
+				} else if (!n)
+					buf[i].eof = 1;
+				else if (errno != EAGAIN && errno != EINTR && errno != EWOULDBLOCK)
+					return;
+			}
+			if ((p[i].revents & POLLOUT) && w->len) {
+				n = send(f[i], w->b + w->off, w->len, MSG_NOSIGNAL);
+				if (n > 0) {
+					w->off += (size_t)n;
+					w->len -= (size_t)n;
+				} else if (n < 0 && errno != EAGAIN && errno != EINTR && errno != EWOULDBLOCK)
+					return;
+			}
+		}
+	}
+}
+
+#define RELAY_CAPACITY 8
+struct relay_wait {
+	int fd;
+	uint64_t since;
+};
+struct relay_queue {
+	struct relay_wait wait[RELAY_CAPACITY];
+	unsigned count;
+};
+
+static void pop_wait(struct relay_queue *q)
+{
+	q->count--;
+	memmove(q->wait, q->wait + 1, q->count * sizeof(q->wait[0]));
+}
+
+static void start_pair(int pair[2])
+{
+	unsigned char ack = 0xa1;
+	if (!transfer(pair[0], &ack, 1, 1) && !transfer(pair[1], &ack, 1, 1))
+		xp_relay_pump(pair);
+}
+
+#ifndef NO_PTHREADS
+/* Stable per-process slots. Pump threads own their descriptor pair. */
+struct relay_task {
+	int fd[2];
+	int active;
+};
+static struct relay_task tasks[RELAY_CAPACITY];
+static pthread_mutex_t tasks_lock = PTHREAD_MUTEX_INITIALIZER;
+static pthread_cond_t drained = PTHREAD_COND_INITIALIZER;
+
+static void *pump_worker(void *arg)
+{
+	struct relay_task *t = arg;
+	start_pair(t->fd);
+	pthread_mutex_lock(&tasks_lock);
+	close(t->fd[0]);
+	close(t->fd[1]);
+	t->active = 0;
+	pthread_cond_signal(&drained);
+	pthread_mutex_unlock(&tasks_lock);
+	return NULL;
+}
+#endif
+
+/* Acknowledgements are issued only once both admissions have succeeded.
+ * A previous relay or peer sees the same two-nonce handshake and wire bytes. */
+static void pair_streams(int a, int b)
+{
+#ifndef NO_PTHREADS
+	pthread_attr_t attr;
+	unsigned i;
+	if (pthread_attr_init(&attr))
+		goto close_pair;
+	if (pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED)) {
+		pthread_attr_destroy(&attr);
+		goto close_pair;
+	}
+	pthread_mutex_lock(&tasks_lock);
+	for (i = 0; i < RELAY_CAPACITY; i++) {
+		pthread_t thread;
+		if (tasks[i].active)
+			continue;
+		tasks[i].fd[0] = a;
+		tasks[i].fd[1] = b;
+		tasks[i].active = 1;
+		if (!pthread_create(&thread, &attr, pump_worker, &tasks[i])) {
+			pthread_mutex_unlock(&tasks_lock);
+			pthread_attr_destroy(&attr);
+			return;
+		}
+		tasks[i].active = 0;
+		break;
+	}
+	pthread_mutex_unlock(&tasks_lock);
+	pthread_attr_destroy(&attr);
+close_pair:
+#else
+	int pair[2] = { a, b };
+	start_pair(pair);
+#endif
+	close(a);
+	close(b);
+}
+
+int xp_relay_run(const char *ep)
+{
+	unsigned char key[32] = { 0 };
+	struct relay_queue queue[2] = { 0 };
+	int listener, rc = 4;
+	unsigned i;
+	if (strncmp(ep, "tcp:", 4) || read_key(key))
+		goto done;
+	listener = xp_socket_open(ep, 1);
+	if (listener < 0) {
+		rc = 5;
+		goto done;
+	}
+	for (;;) {
+		struct pollfd p = { listener, POLLIN, 0 };
+		int fd, role, r = poll(&p, 1, 1000);
+		uint64_t now = xr_clock_ms();
+		for (i = 0; i < 2; i++) {
+			struct relay_queue *q = &queue[i];
+			while (q->count && now - q->wait[0].since >= (i ? 70000U : 8000U)) {
+				close(q->wait[0].fd);
+				pop_wait(q);
+			}
+		}
+		if (r < 0 && errno == EINTR)
+			continue;
+		if (r < 0 || (p.revents & (POLLERR | POLLHUP | POLLNVAL)))
+			break;
+		if (!r)
+			continue;
+		fd = accept(listener, NULL, NULL);
+		if (fd < 0)
+			continue;
+		if (fcntl(fd, F_SETFD, FD_CLOEXEC) || timeout_fd(fd, 3)) {
+			close(fd);
+			continue;
+		}
+		role = authenticate(fd, key, 1, 0);
+		if (role == RELAY_PROBE || role < 0 || queue[role].count >= RELAY_CAPACITY) {
+			close(fd);
+			continue;
+		}
+		queue[role].wait[queue[role].count++] = (struct relay_wait){ fd, now };
+		if (queue[0].count && queue[1].count) {
+			pair_streams(queue[0].wait[0].fd, queue[1].wait[0].fd);
+			pop_wait(&queue[0]);
+			pop_wait(&queue[1]);
+		}
+	}
+	for (i = 0; i < 2; i++)
+		while (queue[i].count) {
+			close(queue[i].wait[0].fd);
+			pop_wait(&queue[i]);
+		}
+	close(listener);
+#ifndef NO_PTHREADS
+	pthread_mutex_lock(&tasks_lock);
+	for (i = 0; i < RELAY_CAPACITY; i++)
+		if (tasks[i].active) {
+			shutdown(tasks[i].fd[0], SHUT_RDWR);
+			shutdown(tasks[i].fd[1], SHUT_RDWR);
+		}
+	for (;;) {
+		for (i = 0; i < RELAY_CAPACITY && !tasks[i].active; i++)
+			;
+		if (i == RELAY_CAPACITY)
+			break;
+		pthread_cond_wait(&drained, &tasks_lock);
+	}
+	pthread_mutex_unlock(&tasks_lock);
+#endif
+	rc = 7;
+done:
+	xf_wipe(key, sizeof(key));
+	return rc;
+}
diff --git a/xfile/xfrelay.h b/xfile/xfrelay.h
new file mode 100644
index 0000000000..f835cb1baa
--- /dev/null
+++ b/xfile/xfrelay.h
@@ -0,0 +1,8 @@
+#ifndef XF_RELAY_H
+#define XF_RELAY_H
+int xp_relay_can_multiplex(const char *endpoint);
+void xp_relay_pump(int sockets[2]);
+int xp_relay_stream(const char *endpoint, int publish);
+int xp_relay_run(const char *listen_endpoint);
+int xp_socket_open(const char *endpoint, int server);
+#endif
diff --git a/xfile/xfrgit.c b/xfile/xfrgit.c
new file mode 100644
index 0000000000..598999a870
--- /dev/null
+++ b/xfile/xfrgit.c
@@ -0,0 +1,771 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _DEFAULT_SOURCE
+#define _DEFAULT_SOURCE 1
+#endif
+#ifndef _XOPEN_SOURCE
+#define _XOPEN_SOURCE 700
+#endif
+#if defined(__APPLE__) && !defined(_DARWIN_C_SOURCE)
+#define _DARWIN_C_SOURCE 1
+#endif
+#include "xfrgit.h"
+#include <errno.h>
+#include <fcntl.h>
+#include <ftw.h>
+#include <limits.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/resource.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+#ifdef __APPLE__
+#include <mach-o/dyld.h>
+#endif
+#ifdef __linux__
+#include <sys/syscall.h>
+#endif
+
+extern char **environ;
+#define XG_PREFIX "refs/xfile/v6/"
+#define XG_MAX_REFS 512
+#define XG_TIMEOUT 30
+#define XG_FILE_LIMIT (4U * 1024U * 1024U)
+
+struct scratch {
+	char path[4096], git[4096], helpers[4112], protocols[48];
+	char *searchpath;
+	char **env;
+	size_t hashlen;
+};
+
+static int hexchars(const char *s, size_t n)
+{
+	for (size_t i = 0; i < n; i++)
+		if (!((s[i] >= '0' && s[i] <= '9') || (s[i] >= 'a' && s[i] <= 'f')))
+			return 0;
+	return 1;
+}
+
+static int oid_ok(const char *s)
+{
+	size_t n = s ? strlen(s) : 0;
+	return (n == 40 || n == 64) && hexchars(s, n) && s[strspn(s, "0")];
+}
+
+static int ref_ok(const char *ref, int prefix)
+{
+	const char *p;
+	size_t n;
+	int offers;
+
+	if (!ref || strncmp(ref, XG_PREFIX, sizeof(XG_PREFIX) - 1))
+		return 0;
+	p = ref + sizeof(XG_PREFIX) - 1;
+	offers = !strncmp(p, "offers/", 7);
+	if (offers || !strncmp(p, "grants/", 7))
+		p += 7;
+	else if (!strncmp(p, "requests/", 9))
+		p += 9;
+	else
+		return 0;
+	n = strlen(p);
+	if (offers)
+		return (prefix && !n) || (n == 64 && hexchars(p, 64));
+	return (n == 129 || (prefix && n == 65)) &&
+		hexchars(p, 64) && p[64] == '/' &&
+		(n == 65 || hexchars(p + 65, 64));
+}
+
+static int url_ok(const char *url)
+{
+	const char *colon;
+
+	if (!url || !*url || strlen(url) > 3500 || *url == '-')
+		return 0;
+	for (const char *p = url; *p; p++)
+		if ((unsigned char)*p < 32 || (unsigned char)*p == 127)
+			return 0;
+	if (*url == '/' || !strncmp(url, "file:///", 8) ||
+	    !strncmp(url, "https://", 8) || !strncmp(url, "ssh://", 6))
+		return 1;
+	colon = strchr(url, ':'); /* conventional SSH host:path notation */
+	return colon && colon > url && colon[1] && colon[1] != ':' &&
+		!strstr(url, "://") && strcspn(url, "/ ") >= (size_t)(colon - url);
+}
+
+/* Never carry repository paths, template configuration, object stores or
+ * runtime -c settings into the isolated transport repository. Identity,
+ * credential helpers and SSH agent settings from the host remain usable. */
+static int omit_env(const char *s)
+{
+	static const char *const skip[] = {
+		"GIT_DIR=", "GIT_COMMON_DIR=", "GIT_WORK_TREE=", "GIT_INDEX_FILE=",
+		"GIT_OBJECT_DIRECTORY=", "GIT_ALTERNATE_OBJECT_DIRECTORIES=", "GIT_NAMESPACE=",
+		"GIT_SHALLOW_FILE=", "GIT_GRAFT_FILE=", "GIT_REPLACE_REF_BASE=",
+		"GIT_CONFIG=", "GIT_CONFIG_PARAMETERS=", "GIT_CONFIG_COUNT=", "GIT_CONFIG_KEY_",
+		"GIT_CONFIG_VALUE_", "GIT_QUARANTINE_PATH=", "GIT_ALLOW_PROTOCOL=",
+		"GIT_TERMINAL_PROMPT=", "GIT_NO_REPLACE_OBJECTS=", "GIT_NO_LAZY_FETCH=",
+		"GIT_CEILING_DIRECTORIES=", "GIT_TEMPLATE_DIR=", "GIT_DEFAULT_HASH=",
+		"GIT_PROTOCOL_FROM_USER=", "LC_ALL=", NULL
+	};
+	for (size_t i = 0; skip[i]; i++)
+		if (!strncmp(s, skip[i], strlen(skip[i])))
+			return 1;
+	return 0;
+}
+
+/* In-tree ./git works before installation, even with an older Git first in
+ * PATH. A standalone library test can use the host Git for plumbing. */
+static int self_git(char *buf, size_t cap)
+{
+#if defined(__linux__)
+	ssize_t n = readlink("/proc/self/exe", buf, cap - 1);
+	if (n < 0 || (size_t)n >= cap - 1)
+		return 0;
+	buf[n] = 0;
+#elif defined(__APPLE__)
+	uint32_t n = (uint32_t)cap;
+	if (_NSGetExecutablePath(buf, &n))
+		return 0;
+#else
+	(void)buf;
+	(void)cap;
+	return 0;
+#endif
+	return *buf == '/' && strrchr(buf, '/') && !strcmp(strrchr(buf, '/') + 1, "git");
+}
+
+static int allowed_protocol(const char *list, const char *name)
+{
+	size_t len = strlen(name);
+	if (!list)
+		return 1;
+	while (*list) {
+		size_t n = strcspn(list, ":");
+		if (n == len && !memcmp(list, name, n))
+			return 1;
+		if (!list[n])
+			break;
+		list += n + 1;
+	}
+	return 0;
+}
+
+static int init_exec(struct scratch *s)
+{
+	const char *path = getenv("PATH"), *p;
+	int native;
+	size_t n = 0, used = 0;
+
+	p = path;
+	native = self_git(s->git, sizeof(s->git));
+	if (!native) {
+		while (p && *p) {
+			size_t len = strcspn(p, ":");
+			if (*p == '/' && len + 5 < sizeof(s->git)) {
+				memcpy(s->git, p, len);
+				memcpy(s->git + len, "/git", 5);
+				if (!access(s->git, X_OK))
+					break;
+			}
+			p = p[len] ? p + len + 1 : NULL;
+		}
+		if (!p || !*p)
+			return 7;
+	}
+	if (native) {
+		char helper[4130];
+		size_t dirlen = (size_t)(strrchr(s->git, '/') - s->git);
+		size_t needed = dirlen + (path ? strlen(path) : 0) + 7;
+
+		s->searchpath = malloc(needed);
+		if (!s->searchpath)
+			return 7;
+		snprintf(s->searchpath, needed, "PATH=%.*s%s%s", (int)dirlen, s->git,
+			 path ? ":" : "", path ? path : "");
+		/* In the build tree the builtins and helpers live beside ./git.
+		 * Installed Git uses its own libexec path when they live elsewhere. */
+		snprintf(helper, sizeof(helper), "%.*s/git-rev-list", (int)dirlen, s->git);
+		if (!access(helper, X_OK)) {
+			snprintf(helper, sizeof(helper), "%.*s/git-upload-pack", (int)dirlen, s->git);
+			if (!access(helper, X_OK))
+				snprintf(s->helpers, sizeof(s->helpers), "GIT_EXEC_PATH=%.*s",
+					 (int)dirlen, s->git);
+		}
+	}
+	while (environ[n])
+		n++;
+	s->env = calloc(n + 9, sizeof(*s->env));
+	if (!s->env)
+		return 7;
+	for (size_t i = 0; i < n; i++)
+		if (!omit_env(environ[i]) && !(s->searchpath && !strncmp(environ[i], "PATH=", 5)) &&
+		    !(*s->helpers && !strncmp(environ[i], "GIT_EXEC_PATH=", 14)))
+			s->env[used++] = environ[i];
+	{
+		static const char *const names[] = { "file", "https", "ssh" };
+		const char *restriction = getenv("GIT_ALLOW_PROTOCOL");
+		static const char prefix[] = "GIT_ALLOW_PROTOCOL=";
+		size_t len = sizeof(prefix) - 1;
+
+		memcpy(s->protocols, prefix, sizeof(prefix));
+		for (size_t i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
+			size_t name_len = strlen(names[i]);
+			if (!allowed_protocol(restriction, names[i]))
+				continue;
+			if (len + name_len + 1 >= sizeof(s->protocols))
+				return 7;
+			if (len != sizeof(prefix) - 1)
+				s->protocols[len++] = ':';
+			memcpy(s->protocols + len, names[i], name_len + 1);
+			len += name_len;
+		}
+		s->env[used++] = s->protocols;
+	}
+	s->env[used++] = (char *)"GIT_TERMINAL_PROMPT=0";
+	s->env[used++] = (char *)"GIT_NO_REPLACE_OBJECTS=1";
+	s->env[used++] = (char *)"GIT_NO_LAZY_FETCH=1";
+	s->env[used++] = (char *)"LC_ALL=C";
+	if (s->searchpath)
+		s->env[used++] = s->searchpath;
+	if (*s->helpers)
+		s->env[used++] = s->helpers;
+	return 0;
+}
+
+static int64_t now_ms(void)
+{
+	struct timespec t;
+	if (clock_gettime(CLOCK_MONOTONIC, &t))
+		return -1;
+	return (int64_t)t.tv_sec * 1000 + t.tv_nsec / 1000000;
+}
+
+static void close_extra(long limit)
+{
+#if defined(__linux__) && defined(SYS_close_range)
+	if (!syscall(SYS_close_range, 3U, ~0U, 0U))
+		return;
+#endif
+	for (int fd = 3; fd < limit; fd++)
+		close(fd);
+}
+
+/* Never forward helper stderr. It can contain credential-bearing URLs,
+ * proxy settings or arbitrary text supplied by a remote. */
+struct transport_error {
+	char text[8192];
+	size_t used;
+};
+
+static void drain_errors(int fd, struct transport_error *err)
+{
+	char buf[4096];
+
+	/* Bound the work per poll even when a helper emits stderr continuously. */
+	for (unsigned i = 0; i < 16; i++) {
+		ssize_t n = read(fd, buf, sizeof(buf));
+		size_t copy = sizeof(err->text) - 1 - err->used;
+		if (n <= 0)
+			break;
+		if (copy > (size_t)n)
+			copy = (size_t)n;
+		memcpy(err->text + err->used, buf, copy);
+		err->used += copy;
+	}
+}
+
+static int starts_with(const char *text, const char *prefix)
+{
+	return !strncmp(text, prefix, strlen(prefix));
+}
+
+static int dns_failure(struct transport_error *err)
+{
+	char *line, *next;
+
+	err->text[err->used] = 0;
+	for (line = err->text; line; line = next) {
+		const char *detail;
+
+		next = strchr(line, '\n');
+		if (next)
+			*next++ = 0;
+		if (starts_with(line, "ssh: Could not resolve hostname "))
+			return 1;
+		if (!starts_with(line, "fatal: unable to access '"))
+			continue;
+		detail = strrchr(line, '\'');
+		if (detail && (starts_with(detail, "': Could not resolve host:") ||
+			       starts_with(detail, "': Could not resolve proxy:")))
+			return 1;
+	}
+	return 0;
+}
+
+#define XG_DNS_FAILURE 128 /* internal result from a plumbing subprocess */
+/* Run stock Git plumbing. Stdio is private and bounded, the deadline covers
+ * credential/transport subprocesses too. A short read must never look like
+ * a valid empty ref list. No shell command is assembled from remote data. */
+static int command_until(const struct scratch *s, const char *cwd, const char *const args[],
+		   const void *input, size_t inlen, void *out, size_t cap, size_t *n, int64_t remote_deadline)
+{
+	const char *argv[38] = { s->git, "-C", cwd };
+	FILE *in = NULL, *capture = NULL;
+	int errfd = -1, err_read = -1, infd, outfd, status, rc = 7;
+	struct transport_error err;
+	size_t argc = 3;
+	pid_t pid, done;
+	struct stat st;
+	struct rlimit filesize;
+	long maxfd = sysconf(_SC_OPEN_MAX);
+	int64_t start = now_ms();
+	int64_t deadline = remote_deadline ? remote_deadline : start + XG_TIMEOUT * 1000;
+	/* A local receive-pack updates the real server's packed-refs. A size
+	 * ceiling there could interrupt a valid multi-megabyte ref rewrite. */
+	int limit_files = strcmp(args[0], "push") != 0;
+
+	err.used = 0;
+	*n = 0;
+	if (start < 0 || maxfd < 3 || getrlimit(RLIMIT_FSIZE, &filesize))
+		return 7;
+	if (filesize.rlim_cur > XG_FILE_LIMIT)
+		filesize.rlim_cur = XG_FILE_LIMIT;
+	for (size_t i = 0; args[i]; i++) {
+		if (argc + 1 >= sizeof(argv) / sizeof(argv[0]))
+			return 2;
+		argv[argc++] = args[i];
+	}
+	in = tmpfile();
+	capture = tmpfile();
+	if (remote_deadline) {
+		int fds[2];
+		if (pipe(fds))
+			goto finish;
+		err_read = fds[0];
+		errfd = fds[1];
+		if (fcntl(err_read, F_SETFL, O_NONBLOCK) < 0)
+			goto finish;
+	} else {
+		errfd = open("/dev/null", O_WRONLY);
+	}
+	if (!in || !capture || errfd < 0 || (inlen && fwrite(input, 1, inlen, in) != inlen) ||
+	    fseek(in, 0, SEEK_SET))
+		goto finish;
+	infd = fileno(in);
+	outfd = fileno(capture);
+	pid = fork();
+	if (pid < 0)
+		goto finish;
+	if (!pid) {
+		if (setpgid(0, 0) || (limit_files && setrlimit(RLIMIT_FSIZE, &filesize)) ||
+		    dup2(infd, 0) < 0 || dup2(outfd, 1) < 0 ||
+		    dup2(errfd, 2) < 0)
+			_exit(127);
+		close_extra(maxfd);
+		execve(s->git, (char *const *)argv, s->env);
+		_exit(127);
+	}
+	close(errfd);
+	errfd = -1;
+	setpgid(pid, pid);
+	for (;;) {
+		int64_t now;
+		const struct timespec pause = { 0, 3000000 };
+		if (err_read >= 0)
+			drain_errors(err_read, &err);
+		done = waitpid(pid, &status, WNOHANG);
+		if (done == pid)
+			break;
+		if (done < 0 && errno != EINTR)
+			goto finish;
+		now = now_ms();
+		if (now < 0 || now >= deadline ||
+		    fstat(fileno(capture), &st) || (uintmax_t)st.st_size > cap) {
+			kill(-pid, SIGKILL);
+			kill(pid, SIGKILL);
+			while (waitpid(pid, &status, 0) < 0 && errno == EINTR)
+				;
+			rc = (now >= 0 && now < deadline) ? 6 : 5;
+			goto finish;
+		}
+		nanosleep(&pause, NULL);
+	}
+	if (fstat(fileno(capture), &st) || st.st_size < 0)
+		goto finish;
+	if ((uintmax_t)st.st_size > cap) {
+		rc = 6;
+		goto finish;
+	}
+	*n = (size_t)st.st_size;
+	if (fseek(capture, 0, SEEK_SET) || (*n && fread(out, 1, *n, capture) != *n))
+		goto finish;
+	rc = WIFEXITED(status) && !WEXITSTATUS(status) ? 0 : 5;
+finish:
+	if (in)
+		fclose(in);
+	if (capture)
+		fclose(capture);
+	if (errfd >= 0)
+		close(errfd);
+	if (err_read >= 0) {
+		if (rc == 5) {
+			drain_errors(err_read, &err);
+			if (dns_failure(&err))
+				rc = XG_DNS_FAILURE;
+		}
+		close(err_read);
+	}
+	return rc;
+}
+
+static int command(const struct scratch *s, const char *cwd, const char *const args[],
+		   const void *input, size_t inlen, void *out, size_t cap, size_t *n)
+{
+	return command_until(s, cwd, args, input, inlen, out, cap, n, 0);
+}
+
+/* Only repeat the initial read. A failed push may already have taken
+ * effect; its caller owns the existing lease and recovery semantics. */
+static int remote_command(const struct scratch *s, const char *const args[],
+			  void *out, size_t cap, size_t *n)
+{
+	static int64_t last_report = -1;
+	const struct timespec backoff = { 0, 500000000 };
+	int64_t start = now_ms(), deadline, now;
+	int rc;
+
+	*n = 0;
+	if (start < 0)
+		return 7;
+	deadline = start + XG_TIMEOUT * 1000;
+	rc = command_until(s, s->path, args, NULL, 0, out, cap, n, deadline);
+	now = now_ms();
+	if (rc == XG_DNS_FAILURE && !strcmp(args[0], "ls-remote") &&
+	    now >= 0 && now + 500 < deadline) {
+		nanosleep(&backoff, NULL);
+		now = now_ms();
+		if (now >= 0 && now < deadline)
+			rc = command_until(s, s->path, args, NULL, 0, out, cap, n, deadline);
+	}
+	if (rc != XG_DNS_FAILURE)
+		return rc;
+	now = now_ms();
+	if (now >= 0 && (last_report < 0 || now - last_report >= 60000)) {
+		last_report = now;
+		fputs("xfile: Git transport reported a DNS lookup failure for the origin host or proxy; "
+		      "check name resolution on this device and retry git ls-remote origin.\n", stderr);
+	}
+	return 5;
+}
+
+static int remove_entry(const char *p, const struct stat *st, int type, struct FTW *info)
+{
+	(void)st;
+	(void)type;
+	(void)info;
+	return remove(p);
+}
+
+static void cleanup(struct scratch *s)
+{
+	if (*s->path)
+		nftw(s->path, remove_entry, 8, FTW_DEPTH | FTW_PHYS);
+	free(s->env);
+	free(s->searchpath);
+}
+
+static int origin_error(const char *reason)
+{
+	fprintf(stderr, "xfile: Git origin preflight: %s\n", reason);
+	return 4;
+}
+
+static int prepare(struct scratch *s, const struct xg_remote *r)
+{
+	const char *cfg[] = { "config", "--local", "--includes", "--null", "--get-regexp",
+		"^(remote\\.origin\\.(push)?url|extensions\\.objectformat)$", NULL };
+	char buf[16385];
+	size_t n;
+	int got = 0, rc;
+	const char *tmp = getenv("TMPDIR");
+	const char *init[] = { "init", "--quiet", "--bare", "--template=", NULL, ".", NULL };
+
+	if (!r || !r->root || *r->root != '/')
+		return origin_error("an absolute working tree path is required");
+	if (!url_ok(r->url))
+		return origin_error("remote.origin.url must be a valid HTTPS, SSH or absolute local URL/path");
+	rc = init_exec(s);
+	if (rc)
+		return rc;
+	rc = command(s, r->root, cfg, NULL, 0, buf, sizeof(buf) - 1, &n);
+	if (rc || !n || buf[n - 1])
+		return origin_error("cannot read the checkout's local origin configuration");
+	s->hashlen = 40;
+	for (size_t i = 0; i < n;) {
+		char *key = buf + i, *val = strchr(key, '\n');
+		i += strlen(key) + 1;
+		if (!val)
+			return origin_error("invalid local origin configuration");
+		*val++ = 0;
+		if (!strcmp(key, "extensions.objectformat")) {
+			if (!strcmp(val, "sha256"))
+				s->hashlen = 64;
+			else if (strcmp(val, "sha1"))
+				return origin_error("unsupported repository object format");
+		} else {
+			if (strcmp(val, r->url))
+				return origin_error(!strcmp(key, "remote.origin.pushurl") ?
+					"remote.origin.pushurl differs from remote.origin.url" :
+					"remote.origin.url does not match the URL selected for this checkout");
+			if (!strcmp(key, "remote.origin.url"))
+				got = 1;
+		}
+	}
+	if (!got)
+		return origin_error("remote.origin.url is missing from the checkout's local configuration");
+	if (!tmp || *tmp != '/')
+		tmp = "/tmp";
+	if (snprintf(buf, sizeof(buf), "%s/git-xfile-mail-XXXXXX", tmp) >= (int)sizeof(s->path) ||
+	    !mkdtemp(buf))
+		return 7;
+	memcpy(s->path, buf, strlen(buf) + 1);
+	init[4] = s->hashlen == 64 ? "--object-format=sha256" : "--object-format=sha1";
+	rc = command(s, s->path, init, NULL, 0, buf, sizeof(buf), &n);
+	if (!rc) {
+		FILE *cfgfile;
+		int good;
+		snprintf(buf, sizeof(buf), "%s/config", s->path);
+		cfgfile = fopen(buf, "a");
+		if (!cfgfile)
+			return 7;
+		good = fputs("\n[core]\n\thooksPath = /dev/null\n[gc]\n\tauto = 0\n"
+			     "[maintenance]\n\tauto = false\n", cfgfile) >= 0;
+		if (fclose(cfgfile) || !good)
+			return 7;
+	}
+	return rc;
+}
+
+int xg_list(const struct xg_remote *r, const char *prefix, struct xg_ref *refs,
+	    size_t cap, size_t *nr)
+{
+	struct scratch s = { 0 };
+	char pattern[184], *buf = NULL;
+	const char *args[] = { "ls-remote", "--refs", "--", NULL, pattern, NULL };
+	size_t n, used = 0, len, max;
+	int rc;
+
+	if (!nr || !refs || !cap || !ref_ok(prefix, 1))
+		return 2;
+	*nr = 0;
+	if (cap > XG_MAX_REFS)
+		cap = XG_MAX_REFS;
+	max = cap * (sizeof(struct xg_ref) + 2);
+	buf = malloc(max + 1);
+	if (!buf)
+		return 7;
+	len = strlen(prefix);
+	snprintf(pattern, sizeof(pattern), "%s%s", prefix, prefix[len - 1] == '/' ? "*" : "");
+	rc = prepare(&s, r);
+	if (rc)
+		goto finish;
+	args[3] = r->url;
+	rc = remote_command(&s, args, buf, max, &n);
+	if (rc)
+		goto finish;
+	buf[n] = 0;
+	rc = 6;
+	for (size_t i = 0; i < n;) {
+		char *oid = buf + i, *name = strchr(oid, '\t'), *eol;
+		if (!name || (size_t)(name - oid) != s.hashlen)
+			goto finish;
+		*name++ = 0;
+		eol = strchr(name, '\n');
+		if (!eol || used == cap)
+			goto finish;
+		*eol = 0;
+		if (!oid_ok(oid) || !ref_ok(name, 0) || strncmp(name, prefix, len) ||
+		    (prefix[len - 1] != '/' && strcmp(name, prefix)))
+			goto finish;
+		memcpy(refs[used].oid, oid, s.hashlen + 1);
+		memcpy(refs[used++].name, name, (size_t)(eol - name) + 1);
+		i = (size_t)(eol + 1 - buf);
+	}
+	*nr = used;
+	rc = 0;
+finish:
+	cleanup(&s);
+	free(buf);
+	return rc;
+}
+
+int xg_read(const struct xg_remote *r, const struct xg_ref *ref, void *out,
+	    size_t cap, size_t *len)
+{
+	struct scratch s = { 0 };
+	char buf[300], spec[232], query[67], header[128], *data = NULL, *nl;
+	const char *fetch[] = { "-c", "fetch.unpackLimit=1", "fetch", "--quiet",
+		"--depth=1", "--no-tags", "--no-write-fetch-head", "--recurse-submodules=no",
+		"--no-auto-maintenance", "--refmap=", "--", NULL, spec, NULL };
+	const char *resolved[] = { "rev-parse", "--verify", "refs/xfile-mail/read", NULL };
+	const char *check[] = { "cat-file", "--batch-check", NULL };
+	const char *cat[] = { "cat-file", "--batch", NULL };
+	size_t n, body;
+	int rc;
+
+	if (!ref || !ref_ok(ref->name, 0) || !oid_ok(ref->oid) || !out || !len)
+		return 2;
+	*len = 0;
+	rc = prepare(&s, r);
+	if (rc)
+		goto finish;
+	if (strlen(ref->oid) != s.hashlen) {
+		rc = 6;
+		goto finish;
+	}
+	fetch[11] = r->url;
+	snprintf(spec, sizeof(spec), "%s:refs/xfile-mail/read", ref->name);
+	rc = remote_command(&s, fetch, buf, sizeof(buf), &n);
+	if (!rc)
+		rc = command(&s, s.path, resolved, NULL, 0, buf, sizeof(buf), &n);
+	if (rc)
+		goto finish;
+	if (n != s.hashlen + 1 || buf[s.hashlen] != '\n' || memcmp(buf, ref->oid, s.hashlen)) {
+		rc = 3; /* The ref moved between the advertisement and fetch. */
+		goto finish;
+	}
+	if (cap > XG_RECORD_MAX)
+		cap = XG_RECORD_MAX;
+	snprintf(query, sizeof(query), "%s\n", ref->oid);
+	rc = command(&s, s.path, check, query, strlen(query), buf, sizeof(buf) - 1, &n);
+	if (rc)
+		goto finish;
+	buf[n] = 0;
+	/* Refuse trees, tags and oversized blobs before decompressing content. */
+	if (n <= s.hashlen + 7 || memcmp(buf, ref->oid, s.hashlen) ||
+	    memcmp(buf + s.hashlen, " blob ", 6) || buf[n - 1] != '\n') {
+		rc = 6;
+		goto finish;
+	}
+	body = 0;
+	for (size_t i = s.hashlen + 6; i < n - 1; i++) {
+		if (buf[i] < '0' || buf[i] > '9' ||
+		    (body = body * 10 + (size_t)(buf[i] - '0')) > cap) {
+			rc = 6;
+			goto finish;
+		}
+	}
+	data = malloc(body + sizeof(header) + 1);
+	if (!data) {
+		rc = 7;
+		goto finish;
+	}
+	rc = command(&s, s.path, cat, query, strlen(query), data, body + sizeof(header), &n);
+	if (rc)
+		goto finish;
+	rc = 6;
+	nl = memchr(data, '\n', n);
+	if (!nl || nl - data >= (int)sizeof(header) || n < (size_t)(nl + 1 - data) + 1 ||
+	    data[n - 1] != '\n')
+		goto finish;
+	body = n - (size_t)(nl + 1 - data) - 1;
+	snprintf(header, sizeof(header), "%s blob %zu", ref->oid, body);
+	if (body > cap || strlen(header) != (size_t)(nl - data) ||
+	    memcmp(data, header, strlen(header)))
+		goto finish;
+	memcpy(out, nl + 1, body);
+	*len = body;
+	rc = 0;
+finish:
+	free(data);
+	cleanup(&s);
+	return rc;
+}
+
+static int push(const struct scratch *s, const struct xg_remote *r, const char *name,
+		const char *new_oid, const char *expected)
+{
+	char lease[270], spec[250], status[4097];
+	const char *args[] = { "push", "--porcelain", "--no-verify", "--no-follow-tags",
+		"--signed=no", "--recurse-submodules=no", lease, "--", r->url, spec, NULL };
+	size_t n;
+	int rc;
+
+	snprintf(lease, sizeof(lease), "--force-with-lease=%s:%s", name, expected);
+	snprintf(spec, sizeof(spec), "%s:%s", new_oid, name);
+	rc = remote_command(s, args, status, sizeof(status) - 1, &n);
+	status[n] = 0;
+	if (rc == 5 && strstr(status, "[rejected]") && strstr(status, "(stale info)"))
+		return 3;
+	/* Two publishers may both pass Git's client-side lease check before
+	 * receive-pack serializes the updates. Distinguish this race from a
+	 * server policy refusal, preserving the original failure otherwise. */
+	if (rc == 5 && strstr(status, "[remote rejected]")) {
+		struct xg_ref observed;
+		size_t nr;
+		if (!xg_list(r, name, &observed, 1, &nr) &&
+		    strcmp(nr ? observed.oid : "", expected))
+			return 3;
+	}
+	return rc;
+}
+
+int xg_put(const struct xg_remote *r, const char *name, const void *content, size_t len,
+	   const char *old, char result_oid[65])
+{
+	struct scratch s = { 0 };
+	const char *hash[] = { "hash-object", "-w", "--stdin", NULL };
+	char oid[66], expected[65];
+	size_t n;
+	int rc;
+
+	if (!old)
+		old = "";
+	if (!result_oid || !ref_ok(name, 0) || (*old && !oid_ok(old)) ||
+	    (!content && len) || len > XG_RECORD_MAX)
+		return 2;
+	memcpy(expected, old, strlen(old) + 1);
+	*result_oid = 0;
+	rc = prepare(&s, r);
+	if (rc)
+		goto finish;
+	if (*expected && strlen(expected) != s.hashlen) {
+		rc = 2;
+		goto finish;
+	}
+	rc = command(&s, s.path, hash, content, len, oid, sizeof(oid) - 1, &n);
+	if (rc)
+		goto finish;
+	if (n != s.hashlen + 1 || oid[s.hashlen] != '\n' || !hexchars(oid, s.hashlen)) {
+		rc = 7;
+		goto finish;
+	}
+	oid[s.hashlen] = 0;
+	rc = push(&s, r, name, oid, expected);
+	if (!rc)
+		memcpy(result_oid, oid, s.hashlen + 1);
+finish:
+	cleanup(&s);
+	return rc;
+}
+
+int xg_drop(const struct xg_remote *r, const struct xg_ref *ref)
+{
+	struct scratch s = { 0 };
+	int rc;
+
+	if (!ref || !ref_ok(ref->name, 0) || !oid_ok(ref->oid))
+		return 2;
+	rc = prepare(&s, r);
+	if (!rc)
+		rc = strlen(ref->oid) == s.hashlen ? push(&s, r, ref->name, "", ref->oid) : 2;
+	cleanup(&s);
+	return rc;
+}
diff --git a/xfile/xfrgit.h b/xfile/xfrgit.h
new file mode 100644
index 0000000000..a54abb43c2
--- /dev/null
+++ b/xfile/xfrgit.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_REMOTE_GIT_H
+#define XFILE_REMOTE_GIT_H
+
+#include <stddef.h>
+
+#define XG_RECORD_MAX 65536
+struct xg_remote {
+	const char *root;
+	const char *url;
+};
+struct xg_ref {
+	char name[180];
+	char oid[65];
+};
+
+/* Prefixes are full mailbox directory names ending in '/', or exact refs.
+ * The URL is the exact origin pinned at the start of the operation. */
+int xg_list(const struct xg_remote *, const char *prefix, struct xg_ref *,
+	    size_t cap, size_t *nr);
+int xg_read(const struct xg_remote *, const struct xg_ref *, void *,
+	    size_t cap, size_t *len);
+/* Empty expected OID creates a ref. Otherwise all writes require a lease. */
+int xg_put(const struct xg_remote *, const char *name, const void *, size_t len,
+	   const char *old_oid_or_empty, char result_oid[65]);
+int xg_drop(const struct xg_remote *, const struct xg_ref *);
+#endif
diff --git a/xfile/xfrnet.c b/xfile/xfrnet.c
new file mode 100644
index 0000000000..83a8fb3c86
--- /dev/null
+++ b/xfile/xfrnet.c
@@ -0,0 +1,304 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _DEFAULT_SOURCE
+#define _DEFAULT_SOURCE
+#endif
+#ifndef _POSIX_C_SOURCE
+#define _POSIX_C_SOURCE 200809L
+#endif
+#include "xfrnet.h"
+#include "xflink-transport.h"
+#include "xfrelay.h"
+#include <arpa/inet.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <ifaddrs.h>
+#include <net/if.h>
+#include <netdb.h>
+#include <poll.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+static const unsigned char cookie[4] = { 0x21, 0x12, 0xa4, 0x42 };
+
+static uint16_t read16(const unsigned char *p)
+{
+	return ((uint16_t)p[0] << 8) | p[1];
+}
+
+/* Only a success response to this transaction from the connected UDP
+ * endpoint counts. The XOR-MAPPED port belongs to UDP; never publish it
+ * as the TCP listener port. */
+static int mapped(const unsigned char *msg, size_t n,
+		  const unsigned char tx[20], char ip[64])
+{
+	char result[64] = { 0 };
+	if (n < 20 || read16(msg) != 0x0101 || read16(msg + 2) != n - 20 ||
+	    ((n - 20) & 3) || memcmp(msg + 4, tx + 4, 16))
+		return -1;
+	for (size_t pos = 20; pos < n;) {
+		const unsigned char *attr = msg + pos;
+		unsigned char decoded[16];
+		size_t len, padded, addrlen;
+		int family;
+		if (n - pos < 4)
+			return -1;
+		len = read16(attr + 2);
+		padded = (len + 3) & ~(size_t)3;
+		if (padded > n - pos - 4)
+			return -1;
+		pos += 4 + padded;
+		if (read16(attr) != 0x0020)
+			continue;
+		if (*result || len < 4 || attr[4] != 0 || (attr[5] != 1 && attr[5] != 2))
+			return -1;
+		family = attr[5] == 1 ? AF_INET : AF_INET6;
+		addrlen = family == AF_INET ? 4 : 16;
+		if (len != 4 + addrlen)
+			return -1;
+		for (size_t i = 0; i < addrlen; i++)
+			decoded[i] = attr[8 + i] ^ tx[4 + i];
+		if (!inet_ntop(family, decoded, result, sizeof(result)))
+			return -1;
+	}
+	if (!*result)
+		return -1;
+	memcpy(ip, result, sizeof(result));
+	return 0;
+}
+
+static void discover(struct xg_route *r, const char *stun)
+{
+	char endpoint[512], host[256], service[6], local[64];
+	unsigned char tx[20] = { 0, 1 }, reply[1536];
+	struct addrinfo hints = { 0 }, *list;
+	int64_t end;
+	if (stun && !strcmp(stun, "off"))
+		return;
+	if (!stun || !*stun)
+		stun = "stun.cloudflare.com:3478";
+	if (snprintf(endpoint, sizeof(endpoint), "tcp:%s", stun) >= (int)sizeof(endpoint) ||
+	    xp_endpoint(endpoint, host, sizeof(host), service) != 0)
+		return;
+	memcpy(tx + 4, cookie, sizeof(cookie));
+	if (xf_random(tx + 8, 12))
+		return;
+	hints.ai_family = AF_UNSPEC;
+	hints.ai_socktype = SOCK_DGRAM;
+	hints.ai_flags = AI_NUMERICSERV;
+	if (getaddrinfo(host, service, &hints, &list))
+		return;
+	end = xp_monotonic_ms() + 1800;
+	for (struct addrinfo *ai = list; ai && !r->wan[0]; ai = ai->ai_next) {
+		struct sockaddr_storage ss;
+		socklen_t size = sizeof(ss);
+		int fd = socket(ai->ai_family, SOCK_DGRAM, 0);
+		if (fd < 0)
+			continue;
+		if (fcntl(fd, F_SETFD, FD_CLOEXEC) || connect(fd, ai->ai_addr, ai->ai_addrlen))
+			goto next;
+		if (!getsockname(fd, (struct sockaddr *)&ss, &size) &&
+		    !getnameinfo((struct sockaddr *)&ss, size, local, sizeof(local), NULL, 0, NI_NUMERICHOST) &&
+		    strcmp(local, "127.0.0.1") && strcmp(local, "::1") && !strchr(local, '%'))
+			memcpy(r->lan, local, strlen(local) + 1);
+		for (int i = 0; i < 2 && !r->wan[0]; i++) {
+			struct pollfd p = { fd, POLLIN, 0 };
+			int64_t left = end - xp_monotonic_ms();
+			ssize_t n;
+			if (left <= 0 || send(fd, tx, sizeof(tx), 0) != sizeof(tx))
+				break;
+			if (poll(&p, 1, left > 450 ? 450 : (int)left) <= 0 || !(p.revents & POLLIN))
+				continue;
+			n = recv(fd, reply, sizeof(reply), 0);
+			if (n > 0 && (size_t)n < sizeof(reply))
+				mapped(reply, (size_t)n, tx, r->wan);
+		}
+next:
+		close(fd);
+	}
+	freeaddrinfo(list);
+}
+
+static void local_address(char out[64])
+{
+	struct ifaddrs *list;
+	int score = 0;
+	if (getifaddrs(&list))
+		return;
+	for (struct ifaddrs *it = list; it; it = it->ifa_next) {
+		const struct sockaddr *sa = it->ifa_addr;
+		char candidate[64];
+		socklen_t size;
+		int rank;
+		if (!sa || !(it->ifa_flags & IFF_UP) || (it->ifa_flags & IFF_LOOPBACK))
+			continue;
+		if (sa->sa_family == AF_INET) {
+			size = sizeof(struct sockaddr_in);
+			rank = 2;
+		} else if (sa->sa_family == AF_INET6) {
+			const struct sockaddr_in6 *v6 = (const struct sockaddr_in6 *)sa;
+			if (IN6_IS_ADDR_LINKLOCAL(&v6->sin6_addr))
+				continue;
+			size = sizeof(*v6);
+			rank = 1;
+		} else {
+			continue;
+		}
+		if (rank > score && !getnameinfo(sa, size, candidate, sizeof(candidate),
+						NULL, 0, NI_NUMERICHOST)) {
+			memcpy(out, candidate, strlen(candidate) + 1);
+			score = rank;
+		}
+	}
+	freeifaddrs(list);
+}
+
+int xn_listen_like(struct xg_route *route, const struct xg_route *observation)
+{
+	int fd;
+	if (observation)
+		*route = *observation;
+	else
+		memset(route, 0, sizeof(*route));
+	route->port = 0;
+	fd = xp_link_listen(&route->port);
+	if (fd < 0)
+		return -1;
+	if (fcntl(fd, F_SETFL, O_NONBLOCK) < 0) {
+		close(fd);
+		route->port = 0;
+		return -1;
+	}
+	return fd;
+}
+
+int xn_open(struct xg_route *route, const char *stun)
+{
+	int fd = xn_listen_like(route, NULL);
+	if (fd < 0)
+		return -1;
+	local_address(route->lan);
+	if (!route->lan[0])
+		memcpy(route->lan, "127.0.0.1", sizeof("127.0.0.1"));
+	discover(route, stun);
+	return fd;
+}
+
+/* Contact numeric, non-multicast candidates at unprivileged ports only.
+ * Peers authenticate the stream before any inventory or file operation. */
+int xn_dial(const char *address, uint16_t port)
+{
+	struct in_addr ipv4;
+	struct in6_addr ipv6;
+	char endpoint[96];
+	if (port < 1024)
+		return -1;
+	if (inet_pton(AF_INET, address, &ipv4) == 1) {
+		uint32_t addr = ntohl(ipv4.s_addr);
+		if (!(addr >> 24) || (addr >> 28) >= 14)
+			return -1;
+		snprintf(endpoint, sizeof(endpoint), "tcp:%s:%u", address, (unsigned)port);
+	} else if (inet_pton(AF_INET6, address, &ipv6) == 1) {
+		if (IN6_IS_ADDR_UNSPECIFIED(&ipv6) || IN6_IS_ADDR_MULTICAST(&ipv6) ||
+		    IN6_IS_ADDR_V4MAPPED(&ipv6) || IN6_IS_ADDR_LINKLOCAL(&ipv6))
+			return -1;
+		snprintf(endpoint, sizeof(endpoint), "tcp:[%s]:%u", address, (unsigned)port);
+	} else {
+		return -1;
+	}
+	return xp_socket_open(endpoint, 0);
+}
+
+static void reverse_tag(const unsigned char token[32], const unsigned char pub[32],
+			const unsigned char recv[32], const unsigned char challenge[16],
+			const unsigned char fresh[16], int ack, unsigned char out[32])
+{
+	unsigned char buf[104] = { 'X', 'F', 'R', 'E', 'V', '6', 0, 0 };
+	buf[7] = (unsigned char)ack;
+	memcpy(buf + 8, pub, 32);
+	memcpy(buf + 40, recv, 32);
+	memcpy(buf + 72, challenge, 16);
+	memcpy(buf + 88, fresh, 16);
+	xf_hmac(token, 32, buf, sizeof(buf), out);
+}
+
+static int same_tag(const unsigned char a[32], const unsigned char b[32])
+{
+	unsigned diff = 0;
+	for (size_t i = 0; i < 32; i++)
+		diff |= a[i] ^ b[i];
+	return !diff;
+}
+
+/* The idle stream occupies only one socket per receiving device. The
+ * receiver claims it before either side starts the usual Noise session. */
+int xn_reverse_offer(int fd, const unsigned char token[32], const unsigned char pub[32],
+		     const unsigned char recv[32], const unsigned char challenge[16],
+		     int64_t deadline)
+{
+	unsigned char msg[48], expected[32], ack[32];
+	if (xf_random(msg, 16))
+		return -1;
+	reverse_tag(token, pub, recv, challenge, msg, 0, msg + 16);
+	reverse_tag(token, pub, recv, challenge, msg, 1, expected);
+	if (xp_pair_io(fd, msg, sizeof(msg), 1, deadline) ||
+	    xp_pair_io(fd, ack, sizeof(ack), 0, deadline))
+		return -1;
+	if (!same_tag(ack, expected))
+		return -1;
+	reverse_tag(token, pub, recv, challenge, msg, 2, expected);
+	return xp_pair_io(fd, expected, sizeof(expected), 1, deadline);
+}
+
+/* There is one non-blocking listener per publication so parallel range
+ * threads cannot steal a different publisher's first-contact stream. */
+int xn_reverse_take(const struct xh_node *node, const unsigned char secret[32])
+{
+	struct pollfd p = { node->reverse_fd, POLLIN, 0 };
+	int64_t end = xp_monotonic_ms() + 12000;
+	unsigned char self[32];
+	if (p.fd < 0)
+		return -1;
+	xf_public(self, secret);
+	for (;;) {
+		unsigned char msg[48], tag[32], receipt[32];
+		int64_t left = end - xp_monotonic_ms(), header_end;
+		int fd, flags, ready;
+		if (left <= 0)
+			return -1;
+		ready = poll(&p, 1, (int)left);
+		if (ready < 0 && errno == EINTR)
+			continue;
+		if (ready <= 0 || !(p.revents & POLLIN))
+			return -1;
+		fd = accept(p.fd, NULL, NULL);
+		if (fd < 0) {
+			if (errno == EINTR || errno == EAGAIN || errno == EWOULDBLOCK ||
+			    errno == ECONNABORTED)
+				continue;
+			return -1;
+		}
+		flags = fcntl(fd, F_GETFL);
+		/* Leave room for the receiver's acknowledgement and the
+		 * publisher's live receipt over a high-latency WAN. */
+		header_end = xp_monotonic_ms() + 2400;
+		if (header_end > end)
+			header_end = end;
+		if (flags >= 0 && !xn_socket_options(fd) &&
+		    !fcntl(fd, F_SETFL, flags & ~O_NONBLOCK) &&
+		    !xp_pair_io(fd, msg, sizeof(msg), 0, header_end)) {
+			reverse_tag(node->token, node->pub, self, node->challenge, msg, 0, tag);
+			if (same_tag(tag, msg + 16)) {
+				reverse_tag(node->token, node->pub, self, node->challenge, msg, 1, tag);
+				if (!xp_pair_io(fd, tag, sizeof(tag), 1, header_end) &&
+				    !xp_pair_io(fd, receipt, sizeof(receipt), 0, header_end)) {
+					reverse_tag(node->token, node->pub, self, node->challenge, msg, 2, tag);
+					if (same_tag(tag, receipt))
+						return fd;
+				}
+			}
+		}
+		close(fd);
+	}
+}
diff --git a/xfile/xfrnet.h b/xfile/xfrnet.h
new file mode 100644
index 0000000000..d8da91ff0c
--- /dev/null
+++ b/xfile/xfrnet.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_REMOTE_NET_H
+#define XFILE_REMOTE_NET_H
+
+#include "xfhub.h"
+
+struct xg_route {
+	char lan[64], wan[64];
+	uint16_t port;
+};
+
+/* Returns an owned TCP listener. STUN discovers only an address hint. */
+int xn_open(struct xg_route *route, const char *stun);
+/* Reuse this clone's observation; each destination still gets its own port. */
+int xn_listen_like(struct xg_route *route, const struct xg_route *observation);
+int xn_socket_options(int);
+int xn_dial(const char *address, uint16_t port);
+/* The launcher unlocks the identity before forking. A worker must not call
+ * an OS key store after fork; ready_fd acknowledges its initialized listener. */
+int xn_serve(const struct xv_ctx *, const struct xh_config *, const struct xv_item *,
+	     size_t, int listener, const unsigned char secret[32], int ready_fd, int background,
+	     int (*allowed)(void *, const unsigned char[32]), void *);
+int xn_reverse_serve(const struct xv_ctx *, const struct xh_config *, const struct xv_item *,
+		     size_t, const struct xg_route *, const unsigned char recipient[32],
+		     const unsigned char challenge[16], uint64_t until_epoch,
+		     const unsigned char secret[32]);
+int xn_reverse_offer(int fd, const unsigned char token[32], const unsigned char publisher[32],
+		     const unsigned char recipient[32], const unsigned char challenge[16],
+		     int64_t deadline);
+int xn_reverse_take(const struct xh_node *, const unsigned char secret[32]);
+
+#endif
diff --git a/xfile/xfrpublish.c b/xfile/xfrpublish.c
new file mode 100644
index 0000000000..9642da475b
--- /dev/null
+++ b/xfile/xfrpublish.c
@@ -0,0 +1,598 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "xfbulletin.h"
+#include "xfrpublish.h"
+#ifndef NO_PTHREADS
+#include <pthread.h>
+
+struct publisher {
+	const struct xv_ctx *ctx;
+	struct xh_config cfg;
+	const struct xv_item *items;
+	const char *name;
+	size_t nr, next_key;
+	uint64_t issued;
+	int listener, life[2], state_fd, background;
+	FILE *granted;
+	pid_t direct, reverse[XP_MAX_PEERS];
+	unsigned char peers[XP_MAX_PEERS][32];
+	unsigned char secret[32];
+};
+static volatile sig_atomic_t stopping;
+
+static void stop_service(int sig UNUSED)
+{
+	stopping = 1;
+}
+
+/* A signal must not look like a user stop or a damaged lease. */
+static ssize_t read_state(int fd, void *buf, size_t size, off_t pos)
+{
+	ssize_t n;
+	do {
+		n = pread(fd, buf, size, pos);
+	} while (n < 0 && errno == EINTR);
+	return n;
+}
+
+static int quiet_stderr(void)
+{
+	int saved_errno, fd = open("/dev/null", O_WRONLY);
+	if (fd < 0)
+		return -1;
+	if (dup2(fd, STDERR_FILENO) < 0) {
+		saved_errno = errno;
+		close(fd);
+		errno = saved_errno;
+		return -1;
+	}
+	if (fd != STDERR_FILENO)
+		close(fd);
+	return 0;
+}
+
+/* The supervisor publishes the current lease before the admitted device keys
+ * in this anonymous local file. Workers check it even if origin I/O stalls. */
+static int update_lease(struct publisher *p, uint64_t issued)
+{
+	ssize_t n;
+	do {
+		n = pwrite(fileno(p->granted), &issued, sizeof(issued), 0);
+	} while (n < 0 && errno == EINTR);
+	if (n != sizeof(issued)) {
+		if (n >= 0)
+			errno = EIO;
+		error_errno("unable to write XFile publisher lease");
+		return 7;
+	}
+	p->issued = issued;
+	return 0;
+}
+
+/* A worker can be blocked on a remote TCP peer when its supervisor dies.
+ * Only the supervisor holds the write end. EOF releases sockets and locks
+ * even on SIGKILL, without trusting a PID saved by a previous process. */
+/* 1 means live, 0 an intentional stop/expired lease, -1 a local I/O error.
+ * Check synchronously before announcing readiness as well as in the guard. */
+static int worker_live(const struct publisher *p)
+{
+	char byte;
+	uint64_t issued;
+	ssize_t n = read_state(p->state_fd, &byte, 1, 0);
+	if (n != 1) {
+		if (n >= 0)
+			errno = EIO;
+		error_errno("XFile data worker cannot read publisher stop state");
+		return -1;
+	}
+	if (byte != 'R') {
+		fputs("XFile data worker stopped: publisher stop state is not active.\n", stderr);
+		return 0;
+	}
+	n = read_state(fileno(p->granted), &issued, sizeof(issued), 0);
+	if (n != sizeof(issued)) {
+		if (n >= 0)
+			errno = EIO;
+		error_errno("XFile data worker cannot read publisher lease");
+		return -1;
+	}
+	if (xb_lease_expired(issued)) {
+		fputs("XFile data worker stopped: publication lease expired or the clock moved backwards.\n", stderr);
+		return 0;
+	}
+	return 1;
+}
+
+static void *watch_supervisor(void *arg)
+{
+	struct publisher *p = arg;
+	struct pollfd pipefd = { .fd = p->life[0], .events = POLLIN };
+	int live;
+	while ((live = worker_live(p)) > 0) {
+		int rc = poll(&pipefd, 1, 200);
+		if (rc < 0 && errno != EINTR) {
+			error_errno("XFile data worker cannot watch publisher lifetime");
+			_exit(7);
+		}
+		if (rc > 0 && (pipefd.revents & (POLLERR | POLLNVAL))) {
+			error("XFile data worker lifetime pipe failed (poll events 0x%x)", pipefd.revents);
+			_exit(7);
+		}
+		if (rc > 0) {
+			fputs("XFile data worker stopped: publisher lifetime pipe closed.\n", stderr);
+			break;
+		}
+	}
+	_exit(live < 0 ? 7 : 0);
+}
+
+static int worker_init(struct publisher *p)
+{
+	pthread_t guard;
+	int rc;
+	signal(SIGTERM, SIG_DFL);
+	signal(SIGINT, SIG_DFL);
+	close(p->life[1]);
+	if (worker_live(p) <= 0) {
+		error("XFile data worker has no active publisher state or lease at startup");
+		return 7;
+	}
+	rc = pthread_create(&guard, NULL, watch_supervisor, p);
+	if (rc) {
+		error("unable to start XFile data worker watchdog: %s (error %d)", strerror(rc), rc);
+		return 7;
+	}
+	rc = pthread_detach(guard);
+	if (rc) {
+		error("unable to detach XFile data worker watchdog: %s (error %d)", strerror(rc), rc);
+		return 7;
+	}
+	return 0;
+}
+
+static int allowed_key(void *data, const unsigned char peer[32])
+{
+	struct publisher *p = data;
+	unsigned char entry[32];
+	int fd = fileno(p->granted);
+	for (off_t pos = 0; pos < XP_MAX_PEERS * 32; pos += 32) {
+		if (read_state(fd, entry, 32, (off_t)sizeof(p->issued) + pos) != 32)
+			break;
+		if (!memcmp(entry, peer, 32))
+			return 1;
+	}
+	return 0;
+}
+
+static pid_t wait_child(pid_t pid, int *status, int options)
+{
+	pid_t result;
+	int child_status;
+	do {
+		result = waitpid(pid, &child_status, options);
+	} while (result < 0 && errno == EINTR);
+	if (status)
+		*status = result > 0 ? child_status : -1;
+	return result;
+}
+
+static void reap_worker(pid_t *pid, int terminate, int *status)
+{
+	pid_t result;
+	if (status)
+		*status = -1;
+	if (*pid <= 0)
+		return;
+	result = wait_child(*pid, status, WNOHANG);
+	if (result != 0) {
+		*pid = 0;
+		return;
+	}
+	if (!terminate)
+		return;
+	kill(*pid, SIGTERM);
+	/* A newly forked worker can still inherit the supervisor's TERM
+	 * handler. Give it a short grace period, then guarantee its removal. */
+	for (unsigned int i = 0; i < 50; i++) {
+		result = wait_child(*pid, status, WNOHANG);
+		if (result != 0) {
+			*pid = 0;
+			return;
+		}
+		sleep_millisec(10);
+	}
+	kill(*pid, SIGKILL);
+	wait_child(*pid, status, 0);
+	*pid = 0;
+}
+
+static void worker_exit_error(const char *role, int status)
+{
+	if (status >= 0 && WIFSIGNALED(status))
+		error("XFile %s terminated by signal %d", role, WTERMSIG(status));
+	else if (status >= 0 && WIFEXITED(status))
+		error("XFile %s exited with status %d", role, WEXITSTATUS(status));
+	else
+		error("XFile %s exited without a readable wait status", role);
+}
+
+static void reverse_worker(const struct xg_route *route, const unsigned char peer[32],
+			   const unsigned char challenge[16], void *data)
+{
+	struct publisher *p = data;
+	size_t slot = XP_MAX_PEERS;
+	pid_t pid;
+	if (xb_lease_expired(p->issued))
+		return;
+	/* The proof of group membership also pins the Noise identity to a
+	 * previously admitted requester. A leaked group token alone is insufficient. */
+	if (!allowed_key(p, peer)) {
+		ssize_t n;
+		do {
+			n = pwrite(fileno(p->granted), peer, 32,
+				   (off_t)sizeof(p->issued) + (off_t)p->next_key * 32);
+		} while (n < 0 && errno == EINTR);
+		if (n != 32)
+			return;
+		p->next_key = (p->next_key + 1) % XP_MAX_PEERS;
+	}
+	for (size_t i = 0; i < XP_MAX_PEERS; i++) {
+		reap_worker(&p->reverse[i], 0, NULL);
+		if (p->reverse[i] && !memcmp(p->peers[i], peer, 32)) {
+			reap_worker(&p->reverse[i], 1, NULL);
+			slot = i;
+			break;
+		}
+		if (!p->reverse[i] && slot == XP_MAX_PEERS)
+			slot = i;
+	}
+	if (slot == XP_MAX_PEERS)
+		return;
+	pid = fork();
+	if (pid == 0) {
+		int rc;
+		if (worker_init(p))
+			_exit(7);
+		close(p->listener);
+		rc = xn_reverse_serve(p->ctx, &p->cfg, p->items, p->nr, route, peer,
+				      challenge, (uint64_t)time(NULL) + 180, p->secret);
+		xf_wipe(p->secret, sizeof(p->secret));
+		_exit(rc);
+	}
+	if (pid > 0) {
+		p->reverse[slot] = pid;
+		memcpy(p->peers[slot], peer, 32);
+	}
+}
+
+static int start_direct(struct publisher *p, int ack)
+{
+	int ready[2], rc = 7;
+	int64_t deadline;
+	if (pipe(ready)) {
+		error_errno("unable to create XFile data worker readiness pipe");
+		return 7;
+	}
+	if (fcntl(ready[0], F_SETFD, FD_CLOEXEC) || fcntl(ready[1], F_SETFD, FD_CLOEXEC)) {
+		error_errno("unable to protect XFile data worker readiness pipe");
+		close(ready[0]);
+		close(ready[1]);
+		return 7;
+	}
+	p->direct = fork();
+	if (p->direct == 0) {
+		close(ready[0]);
+		if (ack >= 0)
+			close(ack);
+		if (worker_init(p))
+			_exit(7);
+		rc = xn_serve(p->ctx, &p->cfg, p->items, p->nr, p->listener,
+			      p->secret, ready[1], p->background, allowed_key, p);
+		xf_wipe(p->secret, sizeof(p->secret));
+		_exit(rc);
+	}
+	if (p->direct < 0)
+		error_errno("unable to fork XFile data worker");
+	close(ready[1]);
+	deadline = xp_monotonic_ms();
+	if (deadline < 0) {
+		error_errno("unable to read XFile startup clock");
+		goto done;
+	}
+	deadline += 10000;
+	while (p->direct > 0 && !stopping) {
+		struct pollfd pollfd = { .fd = ready[0], .events = POLLIN };
+		int64_t now = xp_monotonic_ms();
+		int available;
+		char state;
+		if (now < 0) {
+			error_errno("unable to read XFile startup clock");
+			break;
+		}
+		if (now >= deadline) {
+			error("XFile data worker did not become ready within 10 seconds");
+			break;
+		}
+		available = poll(&pollfd, 1, (int)(deadline - now));
+		if (available < 0 && errno == EINTR)
+			continue;
+		if (available < 0)
+			error_errno("unable to wait for XFile data worker readiness");
+		else if (!available)
+			error("XFile data worker did not become ready within 10 seconds");
+		else if (pollfd.revents & (POLLERR | POLLNVAL))
+			error("XFile data worker readiness pipe failed (poll events 0x%x)", pollfd.revents);
+		/* A pipe may report hangup together with its final buffered byte. */
+		if (available > 0 && (pollfd.revents & (POLLIN | POLLHUP)) &&
+		    read_in_full(ready[0], &state, 1) == 1 && state == 'R')
+			rc = 0;
+		break;
+	}
+done:
+	close(ready[0]);
+	if (rc) {
+		int status = -1;
+		/* EOF can precede waitpid observing the exit by a scheduling tick.
+		 * Preserve a natural exit/signal before terminating a stuck worker. */
+		for (unsigned int i = 0; i < 20 && p->direct > 0; i++) {
+			reap_worker(&p->direct, 0, &status);
+			if (p->direct > 0)
+				sleep_millisec(10);
+		}
+		if (status >= 0)
+			worker_exit_error("data worker", status);
+		error("XFile data worker failed to initialize; publication was not activated");
+		reap_worker(&p->direct, 1, NULL);
+	}
+	return rc;
+}
+
+static void stop_workers(struct publisher *p)
+{
+	reap_worker(&p->direct, 1, NULL);
+	for (size_t i = 0; i < XP_MAX_PEERS; i++)
+		reap_worker(&p->reverse[i], 1, NULL);
+}
+
+static int check_catalog(void *data)
+{
+	struct publisher *p = data;
+	return xv_check_publication(p->ctx, p->items, p->nr);
+}
+
+static int reconnect(struct publisher *p, struct xb_owner *owner)
+{
+	struct xg_route route;
+	int fd, rc = check_catalog(p);
+	if (rc) {
+		if (rc == 3)
+			error("XFile link stopped: the previously authorized %s selection changed while offline",
+			      p->nr == 1 && p->items[0].kind == 'f' ? "file" : "directory");
+		return rc;
+	}
+	fd = xn_open(&route, p->cfg.stun[0] ? p->cfg.stun : NULL);
+	if (fd < 0)
+		return 5;
+	rc = xb_reconnect(owner, &p->cfg, p->name, p->items, p->nr, &route);
+	if (rc)
+		close(fd);
+	else
+		p->listener = fd;
+	return rc;
+}
+
+static int serve(struct publisher *p, struct xb_owner *owner, int state_fd, int ack,
+		 int (*on_ready)(void *), void *data)
+{
+	char state;
+	unsigned int interval = 1;
+	int rc, paused = 0;
+	struct sigaction action = { 0 }, oldterm, oldint;
+	stopping = 0;
+	action.sa_handler = stop_service;
+	sigemptyset(&action.sa_mask);
+	sigaction(SIGTERM, &action, &oldterm);
+	sigaction(SIGINT, &action, &oldint);
+	rc = update_lease(p, xb_renewed(owner));
+	if (!rc)
+		rc = start_direct(p, ack);
+	/* The encrypted offer and worker are ready. Persist the new default
+	 * before granting any requester access or reporting successful startup. */
+	if (!rc && (stopping || read_state(state_fd, &state, 1, 0) != 1 || state != 'R')) {
+		error("XFile publisher was stopped or its state became unavailable before activation");
+		rc = 7;
+	}
+	if (!rc && on_ready)
+		rc = on_ready(data);
+	if (!rc && ack < 0)
+		fprintf(stderr, "XFile link active for %s (%zu %s).\n", p->name, p->nr,
+			p->nr == 1 && p->items[0].kind == 'f' ? "file" : "directories");
+	if (ack >= 0) {
+		/* Keep startup errors attached to the calling terminal. Detach only
+		 * after initialization and scope persistence have succeeded. */
+		if (!rc && quiet_stderr()) {
+			error_errno("unable to detach XFile publisher diagnostics");
+			rc = 7;
+		}
+		if (!rc && write_in_full(ack, "R", 1) != 1)
+			rc = 7;
+		close(ack);
+	}
+	while (!rc && !stopping && read_state(state_fd, &state, 1, 0) == 1 && state == 'R') {
+		int status;
+		if (!paused && xb_lease_expired(p->issued)) {
+			stop_workers(p);
+			close(p->listener);
+			p->listener = -1;
+			if (ftruncate(fileno(p->granted), 0)) {
+				rc = 7;
+				break;
+			}
+			p->next_key = 0;
+			paused = 1;
+			fputs("XFile offer expired; pausing transfers until the origin can renew this publication.\n", stderr);
+		}
+		if (paused) {
+			status = reconnect(p, owner);
+			if (!status) {
+				if (stopping || read_state(state_fd, &state, 1, 0) != 1 || state != 'R')
+					break;
+				rc = update_lease(p, xb_renewed(owner));
+				if (!rc)
+					rc = start_direct(p, -1);
+				if (rc)
+					break;
+				paused = 0;
+				fputs("XFile publication renewed; accepting fresh device requests.\n", stderr);
+			}
+		} else {
+			int worker_status;
+			reap_worker(&p->direct, 0, &worker_status);
+			if (!p->direct) {
+				if (xb_lease_expired(p->issued))
+					continue;
+				worker_exit_error("data worker", worker_status);
+				error("XFile data worker exited; withdrawing this publication");
+				rc = 7;
+				break;
+			}
+			status = xb_tick(owner, check_catalog, reverse_worker, p);
+		}
+		if (status == 3) {
+			rc = status;
+			break;
+		}
+		if (!paused) {
+			/* A renewal can itself stall past the old lease. Rotate all
+			 * grants on the next iteration before re-enabling transfers. */
+			if (xb_lease_expired(p->issued))
+				continue;
+			if (p->issued != xb_renewed(owner)) {
+				rc = update_lease(p, xb_renewed(owner));
+				if (rc)
+					break;
+			}
+		}
+		interval = status ? (interval < 15 ? interval * 2 : 30) : 2;
+		for (unsigned int i = 0; i < interval * 5 && !stopping; i++) {
+			if (read_state(state_fd, &state, 1, 0) != 1 || state != 'R')
+				break;
+			sleep_millisec(200);
+		}
+	}
+	close(p->life[1]);
+	stop_workers(p);
+	xb_stop(owner);
+	sigaction(SIGINT, &oldint, NULL);
+	sigaction(SIGTERM, &oldterm, NULL);
+	return rc;
+}
+#endif
+
+int xg_publish_service(const struct xv_ctx *ctx, const struct xh_config *cfg,
+		       const char *name, const struct xv_item *items, size_t nr,
+		       int state_fd, int foreground, int (*on_ready)(void *), void *data)
+{
+#ifndef NO_PTHREADS
+	struct publisher p = { .ctx = ctx, .cfg = *cfg, .items = items, .nr = nr, .name = name };
+	struct xg_remote remote = { .root = cfg->git_root, .url = cfg->git_origin };
+	struct xb_owner *owner = NULL;
+	struct xg_route route;
+	int rc;
+	p.state_fd = state_fd;
+	p.background = !foreground;
+	/* Unlock in the original process. macOS Security/CoreFoundation APIs
+	 * must not be called from the forked supervisor or its data workers. */
+	if (xp_load_secret(p.secret)) {
+		xf_wipe(p.secret, sizeof(p.secret));
+		return 4;
+	}
+	if (pipe(p.life)) {
+		xf_wipe(p.secret, sizeof(p.secret));
+		return 7;
+	}
+	p.granted = tmpfile();
+	if (!p.granted || fcntl(fileno(p.granted), F_SETFD, FD_CLOEXEC) ||
+	    fcntl(p.life[1], F_SETFD, FD_CLOEXEC) || fcntl(p.life[0], F_SETFD, FD_CLOEXEC)) {
+		rc = 7;
+		goto done;
+	}
+	p.listener = xn_open(&route, cfg->stun[0] ? cfg->stun : NULL);
+	if (p.listener < 0) {
+		rc = 5;
+		goto done;
+	}
+	if (route.wan[0])
+		fprintf(stderr, "XFile STUN observed %s; TCP reachability will be tested by the peer.\n", route.wan);
+	else if (!strcmp(cfg->stun, "off"))
+		fputs("XFile public address discovery is disabled.\n", stderr);
+	else
+		fputs("XFile has no STUN response; local and reverse routes remain available.\n", stderr);
+	rc = xb_start(&owner, &remote, &p.cfg, name, items, nr, &route, cfg->allowed,
+		      cfg->nr_allowed);
+	if (rc) {
+		error("unable to publish the encrypted XFile offer; check origin write access and XFile ref policy");
+	} else if (foreground) {
+		rc = serve(&p, owner, state_fd, -1, on_ready, data);
+		p.life[1] = -1;
+	} else {
+		int ack[2];
+		pid_t child;
+		fflush(NULL);
+		if (pipe(ack)) {
+			rc = 7;
+			xb_stop(owner);
+		} else {
+			child = fork();
+			if (!child) {
+				close(ack[0]);
+				if (setsid() < 0 || !freopen("/dev/null", "r", stdin) ||
+				    !freopen("/dev/null", "w", stdout)) {
+					error_errno("unable to detach XFile publisher session");
+					_exit(7);
+				}
+				rc = serve(&p, owner, state_fd, ack[1], on_ready, data);
+				xf_wipe(p.secret, sizeof(p.secret));
+				_exit(rc);
+			}
+			close(ack[1]);
+			if (child < 0) {
+				xb_stop(owner);
+				rc = 7;
+			} else {
+				char ready;
+				rc = read_in_full(ack[0], &ready, 1) == 1 && ready == 'R' ? 0 : 7;
+				if (rc) {
+					int status;
+					/* A failed child closes its ready pipe before cleaning up
+					 * its offer and service lock. A caller may retry immediately. */
+					wait_child(child, &status, 0);
+					xb_stop(owner);
+					if (status >= 0 && WIFSIGNALED(status))
+						worker_exit_error("publisher", status);
+					error("XFile publisher did not become ready; retry git xfile link --foreground for diagnostics");
+				} else {
+					xb_forget(owner);
+				}
+			}
+			close(ack[0]);
+		}
+	}
+	if (!rc && !foreground)
+		printf("Linked %s via origin (%zu %s); git xfile link --stop takes it offline.\n", name, nr,
+		       nr == 1 && items[0].kind == 'f' ? "file" : "directories");
+	if (p.listener >= 0)
+		close(p.listener);
+done:
+	close(p.life[0]);
+	if (p.granted)
+		fclose(p.granted);
+	if (p.life[1] >= 0)
+		close(p.life[1]);
+	xf_wipe(&p.cfg, sizeof(p.cfg));
+	xf_wipe(p.secret, sizeof(p.secret));
+	return rc;
+#else
+	return error("XFile Git rendezvous requires POSIX threads");
+#endif
+}
diff --git a/xfile/xfrpublish.h b/xfile/xfrpublish.h
new file mode 100644
index 0000000000..30b3308432
--- /dev/null
+++ b/xfile/xfrpublish.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_REMOTE_PUBLISH_H
+#define XF_REMOTE_PUBLISH_H
+#include "xfhub.h"
+int xg_publish_service(const struct xv_ctx *, const struct xh_config *, const char *name,
+		       const struct xv_item *, size_t, int state_fd, int foreground,
+		       int (*on_ready)(void *), void *data);
+#endif
diff --git a/xfile/xfunicode-data.inc b/xfile/xfunicode-data.inc
new file mode 100644
index 0000000000..9bb641e095
--- /dev/null
+++ b/xfile/xfunicode-data.inc
@@ -0,0 +1,4496 @@
+/* SPDX-License-Identifier: Unicode-3.0
+ * Modified data, derived from the Unicode Character Database 15.1.0.
+ * Copyright © 2023 Unicode®, Inc. See contrib/xfile/unicode/LICENSE.txt.
+ * Generated by contrib/xfile/unicode/generate.py; do not edit.
+ */
+static const uint32_t decompose_values[] = {
+	0x41, 0x300, 0x41, 0x301, 0x41, 0x302, 0x41, 0x303, 0x41, 0x308,
+	0x41, 0x30a, 0x43, 0x327, 0x45, 0x300, 0x45, 0x301, 0x45, 0x302,
+	0x45, 0x308, 0x49, 0x300, 0x49, 0x301, 0x49, 0x302, 0x49, 0x308,
+	0x4e, 0x303, 0x4f, 0x300, 0x4f, 0x301, 0x4f, 0x302, 0x4f, 0x303,
+	0x4f, 0x308, 0x55, 0x300, 0x55, 0x301, 0x55, 0x302, 0x55, 0x308,
+	0x59, 0x301, 0x61, 0x300, 0x61, 0x301, 0x61, 0x302, 0x61, 0x303,
+	0x61, 0x308, 0x61, 0x30a, 0x63, 0x327, 0x65, 0x300, 0x65, 0x301,
+	0x65, 0x302, 0x65, 0x308, 0x69, 0x300, 0x69, 0x301, 0x69, 0x302,
+	0x69, 0x308, 0x6e, 0x303, 0x6f, 0x300, 0x6f, 0x301, 0x6f, 0x302,
+	0x6f, 0x303, 0x6f, 0x308, 0x75, 0x300, 0x75, 0x301, 0x75, 0x302,
+	0x75, 0x308, 0x79, 0x301, 0x79, 0x308, 0x41, 0x304, 0x61, 0x304,
+	0x41, 0x306, 0x61, 0x306, 0x41, 0x328, 0x61, 0x328, 0x43, 0x301,
+	0x63, 0x301, 0x43, 0x302, 0x63, 0x302, 0x43, 0x307, 0x63, 0x307,
+	0x43, 0x30c, 0x63, 0x30c, 0x44, 0x30c, 0x64, 0x30c, 0x45, 0x304,
+	0x65, 0x304, 0x45, 0x306, 0x65, 0x306, 0x45, 0x307, 0x65, 0x307,
+	0x45, 0x328, 0x65, 0x328, 0x45, 0x30c, 0x65, 0x30c, 0x47, 0x302,
+	0x67, 0x302, 0x47, 0x306, 0x67, 0x306, 0x47, 0x307, 0x67, 0x307,
+	0x47, 0x327, 0x67, 0x327, 0x48, 0x302, 0x68, 0x302, 0x49, 0x303,
+	0x69, 0x303, 0x49, 0x304, 0x69, 0x304, 0x49, 0x306, 0x69, 0x306,
+	0x49, 0x328, 0x69, 0x328, 0x49, 0x307, 0x4a, 0x302, 0x6a, 0x302,
+	0x4b, 0x327, 0x6b, 0x327, 0x4c, 0x301, 0x6c, 0x301, 0x4c, 0x327,
+	0x6c, 0x327, 0x4c, 0x30c, 0x6c, 0x30c, 0x4e, 0x301, 0x6e, 0x301,
+	0x4e, 0x327, 0x6e, 0x327, 0x4e, 0x30c, 0x6e, 0x30c, 0x4f, 0x304,
+	0x6f, 0x304, 0x4f, 0x306, 0x6f, 0x306, 0x4f, 0x30b, 0x6f, 0x30b,
+	0x52, 0x301, 0x72, 0x301, 0x52, 0x327, 0x72, 0x327, 0x52, 0x30c,
+	0x72, 0x30c, 0x53, 0x301, 0x73, 0x301, 0x53, 0x302, 0x73, 0x302,
+	0x53, 0x327, 0x73, 0x327, 0x53, 0x30c, 0x73, 0x30c, 0x54, 0x327,
+	0x74, 0x327, 0x54, 0x30c, 0x74, 0x30c, 0x55, 0x303, 0x75, 0x303,
+	0x55, 0x304, 0x75, 0x304, 0x55, 0x306, 0x75, 0x306, 0x55, 0x30a,
+	0x75, 0x30a, 0x55, 0x30b, 0x75, 0x30b, 0x55, 0x328, 0x75, 0x328,
+	0x57, 0x302, 0x77, 0x302, 0x59, 0x302, 0x79, 0x302, 0x59, 0x308,
+	0x5a, 0x301, 0x7a, 0x301, 0x5a, 0x307, 0x7a, 0x307, 0x5a, 0x30c,
+	0x7a, 0x30c, 0x4f, 0x31b, 0x6f, 0x31b, 0x55, 0x31b, 0x75, 0x31b,
+	0x41, 0x30c, 0x61, 0x30c, 0x49, 0x30c, 0x69, 0x30c, 0x4f, 0x30c,
+	0x6f, 0x30c, 0x55, 0x30c, 0x75, 0x30c, 0x55, 0x308, 0x304, 0x75,
+	0x308, 0x304, 0x55, 0x308, 0x301, 0x75, 0x308, 0x301, 0x55, 0x308,
+	0x30c, 0x75, 0x308, 0x30c, 0x55, 0x308, 0x300, 0x75, 0x308, 0x300,
+	0x41, 0x308, 0x304, 0x61, 0x308, 0x304, 0x41, 0x307, 0x304, 0x61,
+	0x307, 0x304, 0xc6, 0x304, 0xe6, 0x304, 0x47, 0x30c, 0x67, 0x30c,
+	0x4b, 0x30c, 0x6b, 0x30c, 0x4f, 0x328, 0x6f, 0x328, 0x4f, 0x328,
+	0x304, 0x6f, 0x328, 0x304, 0x1b7, 0x30c, 0x292, 0x30c, 0x6a, 0x30c,
+	0x47, 0x301, 0x67, 0x301, 0x4e, 0x300, 0x6e, 0x300, 0x41, 0x30a,
+	0x301, 0x61, 0x30a, 0x301, 0xc6, 0x301, 0xe6, 0x301, 0xd8, 0x301,
+	0xf8, 0x301, 0x41, 0x30f, 0x61, 0x30f, 0x41, 0x311, 0x61, 0x311,
+	0x45, 0x30f, 0x65, 0x30f, 0x45, 0x311, 0x65, 0x311, 0x49, 0x30f,
+	0x69, 0x30f, 0x49, 0x311, 0x69, 0x311, 0x4f, 0x30f, 0x6f, 0x30f,
+	0x4f, 0x311, 0x6f, 0x311, 0x52, 0x30f, 0x72, 0x30f, 0x52, 0x311,
+	0x72, 0x311, 0x55, 0x30f, 0x75, 0x30f, 0x55, 0x311, 0x75, 0x311,
+	0x53, 0x326, 0x73, 0x326, 0x54, 0x326, 0x74, 0x326, 0x48, 0x30c,
+	0x68, 0x30c, 0x41, 0x307, 0x61, 0x307, 0x45, 0x327, 0x65, 0x327,
+	0x4f, 0x308, 0x304, 0x6f, 0x308, 0x304, 0x4f, 0x303, 0x304, 0x6f,
+	0x303, 0x304, 0x4f, 0x307, 0x6f, 0x307, 0x4f, 0x307, 0x304, 0x6f,
+	0x307, 0x304, 0x59, 0x304, 0x79, 0x304, 0x300, 0x301, 0x313, 0x308,
+	0x301, 0x2b9, 0x3b, 0xa8, 0x301, 0x391, 0x301, 0xb7, 0x395, 0x301,
+	0x397, 0x301, 0x399, 0x301, 0x39f, 0x301, 0x3a5, 0x301, 0x3a9, 0x301,
+	0x3b9, 0x308, 0x301, 0x399, 0x308, 0x3a5, 0x308, 0x3b1, 0x301, 0x3b5,
+	0x301, 0x3b7, 0x301, 0x3b9, 0x301, 0x3c5, 0x308, 0x301, 0x3b9, 0x308,
+	0x3c5, 0x308, 0x3bf, 0x301, 0x3c5, 0x301, 0x3c9, 0x301, 0x3d2, 0x301,
+	0x3d2, 0x308, 0x415, 0x300, 0x415, 0x308, 0x413, 0x301, 0x406, 0x308,
+	0x41a, 0x301, 0x418, 0x300, 0x423, 0x306, 0x418, 0x306, 0x438, 0x306,
+	0x435, 0x300, 0x435, 0x308, 0x433, 0x301, 0x456, 0x308, 0x43a, 0x301,
+	0x438, 0x300, 0x443, 0x306, 0x474, 0x30f, 0x475, 0x30f, 0x416, 0x306,
+	0x436, 0x306, 0x410, 0x306, 0x430, 0x306, 0x410, 0x308, 0x430, 0x308,
+	0x415, 0x306, 0x435, 0x306, 0x4d8, 0x308, 0x4d9, 0x308, 0x416, 0x308,
+	0x436, 0x308, 0x417, 0x308, 0x437, 0x308, 0x418, 0x304, 0x438, 0x304,
+	0x418, 0x308, 0x438, 0x308, 0x41e, 0x308, 0x43e, 0x308, 0x4e8, 0x308,
+	0x4e9, 0x308, 0x42d, 0x308, 0x44d, 0x308, 0x423, 0x304, 0x443, 0x304,
+	0x423, 0x308, 0x443, 0x308, 0x423, 0x30b, 0x443, 0x30b, 0x427, 0x308,
+	0x447, 0x308, 0x42b, 0x308, 0x44b, 0x308, 0x627, 0x653, 0x627, 0x654,
+	0x648, 0x654, 0x627, 0x655, 0x64a, 0x654, 0x6d5, 0x654, 0x6c1, 0x654,
+	0x6d2, 0x654, 0x928, 0x93c, 0x930, 0x93c, 0x933, 0x93c, 0x915, 0x93c,
+	0x916, 0x93c, 0x917, 0x93c, 0x91c, 0x93c, 0x921, 0x93c, 0x922, 0x93c,
+	0x92b, 0x93c, 0x92f, 0x93c, 0x9c7, 0x9be, 0x9c7, 0x9d7, 0x9a1, 0x9bc,
+	0x9a2, 0x9bc, 0x9af, 0x9bc, 0xa32, 0xa3c, 0xa38, 0xa3c, 0xa16, 0xa3c,
+	0xa17, 0xa3c, 0xa1c, 0xa3c, 0xa2b, 0xa3c, 0xb47, 0xb56, 0xb47, 0xb3e,
+	0xb47, 0xb57, 0xb21, 0xb3c, 0xb22, 0xb3c, 0xb92, 0xbd7, 0xbc6, 0xbbe,
+	0xbc7, 0xbbe, 0xbc6, 0xbd7, 0xc46, 0xc56, 0xcbf, 0xcd5, 0xcc6, 0xcd5,
+	0xcc6, 0xcd6, 0xcc6, 0xcc2, 0xcc6, 0xcc2, 0xcd5, 0xd46, 0xd3e, 0xd47,
+	0xd3e, 0xd46, 0xd57, 0xdd9, 0xdca, 0xdd9, 0xdcf, 0xdd9, 0xdcf, 0xdca,
+	0xdd9, 0xddf, 0xf42, 0xfb7, 0xf4c, 0xfb7, 0xf51, 0xfb7, 0xf56, 0xfb7,
+	0xf5b, 0xfb7, 0xf40, 0xfb5, 0xf71, 0xf72, 0xf71, 0xf74, 0xfb2, 0xf80,
+	0xfb3, 0xf80, 0xf71, 0xf80, 0xf92, 0xfb7, 0xf9c, 0xfb7, 0xfa1, 0xfb7,
+	0xfa6, 0xfb7, 0xfab, 0xfb7, 0xf90, 0xfb5, 0x1025, 0x102e, 0x1b05, 0x1b35,
+	0x1b07, 0x1b35, 0x1b09, 0x1b35, 0x1b0b, 0x1b35, 0x1b0d, 0x1b35, 0x1b11, 0x1b35,
+	0x1b3a, 0x1b35, 0x1b3c, 0x1b35, 0x1b3e, 0x1b35, 0x1b3f, 0x1b35, 0x1b42, 0x1b35,
+	0x41, 0x325, 0x61, 0x325, 0x42, 0x307, 0x62, 0x307, 0x42, 0x323,
+	0x62, 0x323, 0x42, 0x331, 0x62, 0x331, 0x43, 0x327, 0x301, 0x63,
+	0x327, 0x301, 0x44, 0x307, 0x64, 0x307, 0x44, 0x323, 0x64, 0x323,
+	0x44, 0x331, 0x64, 0x331, 0x44, 0x327, 0x64, 0x327, 0x44, 0x32d,
+	0x64, 0x32d, 0x45, 0x304, 0x300, 0x65, 0x304, 0x300, 0x45, 0x304,
+	0x301, 0x65, 0x304, 0x301, 0x45, 0x32d, 0x65, 0x32d, 0x45, 0x330,
+	0x65, 0x330, 0x45, 0x327, 0x306, 0x65, 0x327, 0x306, 0x46, 0x307,
+	0x66, 0x307, 0x47, 0x304, 0x67, 0x304, 0x48, 0x307, 0x68, 0x307,
+	0x48, 0x323, 0x68, 0x323, 0x48, 0x308, 0x68, 0x308, 0x48, 0x327,
+	0x68, 0x327, 0x48, 0x32e, 0x68, 0x32e, 0x49, 0x330, 0x69, 0x330,
+	0x49, 0x308, 0x301, 0x69, 0x308, 0x301, 0x4b, 0x301, 0x6b, 0x301,
+	0x4b, 0x323, 0x6b, 0x323, 0x4b, 0x331, 0x6b, 0x331, 0x4c, 0x323,
+	0x6c, 0x323, 0x4c, 0x323, 0x304, 0x6c, 0x323, 0x304, 0x4c, 0x331,
+	0x6c, 0x331, 0x4c, 0x32d, 0x6c, 0x32d, 0x4d, 0x301, 0x6d, 0x301,
+	0x4d, 0x307, 0x6d, 0x307, 0x4d, 0x323, 0x6d, 0x323, 0x4e, 0x307,
+	0x6e, 0x307, 0x4e, 0x323, 0x6e, 0x323, 0x4e, 0x331, 0x6e, 0x331,
+	0x4e, 0x32d, 0x6e, 0x32d, 0x4f, 0x303, 0x301, 0x6f, 0x303, 0x301,
+	0x4f, 0x303, 0x308, 0x6f, 0x303, 0x308, 0x4f, 0x304, 0x300, 0x6f,
+	0x304, 0x300, 0x4f, 0x304, 0x301, 0x6f, 0x304, 0x301, 0x50, 0x301,
+	0x70, 0x301, 0x50, 0x307, 0x70, 0x307, 0x52, 0x307, 0x72, 0x307,
+	0x52, 0x323, 0x72, 0x323, 0x52, 0x323, 0x304, 0x72, 0x323, 0x304,
+	0x52, 0x331, 0x72, 0x331, 0x53, 0x307, 0x73, 0x307, 0x53, 0x323,
+	0x73, 0x323, 0x53, 0x301, 0x307, 0x73, 0x301, 0x307, 0x53, 0x30c,
+	0x307, 0x73, 0x30c, 0x307, 0x53, 0x323, 0x307, 0x73, 0x323, 0x307,
+	0x54, 0x307, 0x74, 0x307, 0x54, 0x323, 0x74, 0x323, 0x54, 0x331,
+	0x74, 0x331, 0x54, 0x32d, 0x74, 0x32d, 0x55, 0x324, 0x75, 0x324,
+	0x55, 0x330, 0x75, 0x330, 0x55, 0x32d, 0x75, 0x32d, 0x55, 0x303,
+	0x301, 0x75, 0x303, 0x301, 0x55, 0x304, 0x308, 0x75, 0x304, 0x308,
+	0x56, 0x303, 0x76, 0x303, 0x56, 0x323, 0x76, 0x323, 0x57, 0x300,
+	0x77, 0x300, 0x57, 0x301, 0x77, 0x301, 0x57, 0x308, 0x77, 0x308,
+	0x57, 0x307, 0x77, 0x307, 0x57, 0x323, 0x77, 0x323, 0x58, 0x307,
+	0x78, 0x307, 0x58, 0x308, 0x78, 0x308, 0x59, 0x307, 0x79, 0x307,
+	0x5a, 0x302, 0x7a, 0x302, 0x5a, 0x323, 0x7a, 0x323, 0x5a, 0x331,
+	0x7a, 0x331, 0x68, 0x331, 0x74, 0x308, 0x77, 0x30a, 0x79, 0x30a,
+	0x17f, 0x307, 0x41, 0x323, 0x61, 0x323, 0x41, 0x309, 0x61, 0x309,
+	0x41, 0x302, 0x301, 0x61, 0x302, 0x301, 0x41, 0x302, 0x300, 0x61,
+	0x302, 0x300, 0x41, 0x302, 0x309, 0x61, 0x302, 0x309, 0x41, 0x302,
+	0x303, 0x61, 0x302, 0x303, 0x41, 0x323, 0x302, 0x61, 0x323, 0x302,
+	0x41, 0x306, 0x301, 0x61, 0x306, 0x301, 0x41, 0x306, 0x300, 0x61,
+	0x306, 0x300, 0x41, 0x306, 0x309, 0x61, 0x306, 0x309, 0x41, 0x306,
+	0x303, 0x61, 0x306, 0x303, 0x41, 0x323, 0x306, 0x61, 0x323, 0x306,
+	0x45, 0x323, 0x65, 0x323, 0x45, 0x309, 0x65, 0x309, 0x45, 0x303,
+	0x65, 0x303, 0x45, 0x302, 0x301, 0x65, 0x302, 0x301, 0x45, 0x302,
+	0x300, 0x65, 0x302, 0x300, 0x45, 0x302, 0x309, 0x65, 0x302, 0x309,
+	0x45, 0x302, 0x303, 0x65, 0x302, 0x303, 0x45, 0x323, 0x302, 0x65,
+	0x323, 0x302, 0x49, 0x309, 0x69, 0x309, 0x49, 0x323, 0x69, 0x323,
+	0x4f, 0x323, 0x6f, 0x323, 0x4f, 0x309, 0x6f, 0x309, 0x4f, 0x302,
+	0x301, 0x6f, 0x302, 0x301, 0x4f, 0x302, 0x300, 0x6f, 0x302, 0x300,
+	0x4f, 0x302, 0x309, 0x6f, 0x302, 0x309, 0x4f, 0x302, 0x303, 0x6f,
+	0x302, 0x303, 0x4f, 0x323, 0x302, 0x6f, 0x323, 0x302, 0x4f, 0x31b,
+	0x301, 0x6f, 0x31b, 0x301, 0x4f, 0x31b, 0x300, 0x6f, 0x31b, 0x300,
+	0x4f, 0x31b, 0x309, 0x6f, 0x31b, 0x309, 0x4f, 0x31b, 0x303, 0x6f,
+	0x31b, 0x303, 0x4f, 0x31b, 0x323, 0x6f, 0x31b, 0x323, 0x55, 0x323,
+	0x75, 0x323, 0x55, 0x309, 0x75, 0x309, 0x55, 0x31b, 0x301, 0x75,
+	0x31b, 0x301, 0x55, 0x31b, 0x300, 0x75, 0x31b, 0x300, 0x55, 0x31b,
+	0x309, 0x75, 0x31b, 0x309, 0x55, 0x31b, 0x303, 0x75, 0x31b, 0x303,
+	0x55, 0x31b, 0x323, 0x75, 0x31b, 0x323, 0x59, 0x300, 0x79, 0x300,
+	0x59, 0x323, 0x79, 0x323, 0x59, 0x309, 0x79, 0x309, 0x59, 0x303,
+	0x79, 0x303, 0x3b1, 0x313, 0x3b1, 0x314, 0x3b1, 0x313, 0x300, 0x3b1,
+	0x314, 0x300, 0x3b1, 0x313, 0x301, 0x3b1, 0x314, 0x301, 0x3b1, 0x313,
+	0x342, 0x3b1, 0x314, 0x342, 0x391, 0x313, 0x391, 0x314, 0x391, 0x313,
+	0x300, 0x391, 0x314, 0x300, 0x391, 0x313, 0x301, 0x391, 0x314, 0x301,
+	0x391, 0x313, 0x342, 0x391, 0x314, 0x342, 0x3b5, 0x313, 0x3b5, 0x314,
+	0x3b5, 0x313, 0x300, 0x3b5, 0x314, 0x300, 0x3b5, 0x313, 0x301, 0x3b5,
+	0x314, 0x301, 0x395, 0x313, 0x395, 0x314, 0x395, 0x313, 0x300, 0x395,
+	0x314, 0x300, 0x395, 0x313, 0x301, 0x395, 0x314, 0x301, 0x3b7, 0x313,
+	0x3b7, 0x314, 0x3b7, 0x313, 0x300, 0x3b7, 0x314, 0x300, 0x3b7, 0x313,
+	0x301, 0x3b7, 0x314, 0x301, 0x3b7, 0x313, 0x342, 0x3b7, 0x314, 0x342,
+	0x397, 0x313, 0x397, 0x314, 0x397, 0x313, 0x300, 0x397, 0x314, 0x300,
+	0x397, 0x313, 0x301, 0x397, 0x314, 0x301, 0x397, 0x313, 0x342, 0x397,
+	0x314, 0x342, 0x3b9, 0x313, 0x3b9, 0x314, 0x3b9, 0x313, 0x300, 0x3b9,
+	0x314, 0x300, 0x3b9, 0x313, 0x301, 0x3b9, 0x314, 0x301, 0x3b9, 0x313,
+	0x342, 0x3b9, 0x314, 0x342, 0x399, 0x313, 0x399, 0x314, 0x399, 0x313,
+	0x300, 0x399, 0x314, 0x300, 0x399, 0x313, 0x301, 0x399, 0x314, 0x301,
+	0x399, 0x313, 0x342, 0x399, 0x314, 0x342, 0x3bf, 0x313, 0x3bf, 0x314,
+	0x3bf, 0x313, 0x300, 0x3bf, 0x314, 0x300, 0x3bf, 0x313, 0x301, 0x3bf,
+	0x314, 0x301, 0x39f, 0x313, 0x39f, 0x314, 0x39f, 0x313, 0x300, 0x39f,
+	0x314, 0x300, 0x39f, 0x313, 0x301, 0x39f, 0x314, 0x301, 0x3c5, 0x313,
+	0x3c5, 0x314, 0x3c5, 0x313, 0x300, 0x3c5, 0x314, 0x300, 0x3c5, 0x313,
+	0x301, 0x3c5, 0x314, 0x301, 0x3c5, 0x313, 0x342, 0x3c5, 0x314, 0x342,
+	0x3a5, 0x314, 0x3a5, 0x314, 0x300, 0x3a5, 0x314, 0x301, 0x3a5, 0x314,
+	0x342, 0x3c9, 0x313, 0x3c9, 0x314, 0x3c9, 0x313, 0x300, 0x3c9, 0x314,
+	0x300, 0x3c9, 0x313, 0x301, 0x3c9, 0x314, 0x301, 0x3c9, 0x313, 0x342,
+	0x3c9, 0x314, 0x342, 0x3a9, 0x313, 0x3a9, 0x314, 0x3a9, 0x313, 0x300,
+	0x3a9, 0x314, 0x300, 0x3a9, 0x313, 0x301, 0x3a9, 0x314, 0x301, 0x3a9,
+	0x313, 0x342, 0x3a9, 0x314, 0x342, 0x3b1, 0x300, 0x3b5, 0x300, 0x3b7,
+	0x300, 0x3b9, 0x300, 0x3bf, 0x300, 0x3c5, 0x300, 0x3c9, 0x300, 0x3b1,
+	0x313, 0x345, 0x3b1, 0x314, 0x345, 0x3b1, 0x313, 0x300, 0x345, 0x3b1,
+	0x314, 0x300, 0x345, 0x3b1, 0x313, 0x301, 0x345, 0x3b1, 0x314, 0x301,
+	0x345, 0x3b1, 0x313, 0x342, 0x345, 0x3b1, 0x314, 0x342, 0x345, 0x391,
+	0x313, 0x345, 0x391, 0x314, 0x345, 0x391, 0x313, 0x300, 0x345, 0x391,
+	0x314, 0x300, 0x345, 0x391, 0x313, 0x301, 0x345, 0x391, 0x314, 0x301,
+	0x345, 0x391, 0x313, 0x342, 0x345, 0x391, 0x314, 0x342, 0x345, 0x3b7,
+	0x313, 0x345, 0x3b7, 0x314, 0x345, 0x3b7, 0x313, 0x300, 0x345, 0x3b7,
+	0x314, 0x300, 0x345, 0x3b7, 0x313, 0x301, 0x345, 0x3b7, 0x314, 0x301,
+	0x345, 0x3b7, 0x313, 0x342, 0x345, 0x3b7, 0x314, 0x342, 0x345, 0x397,
+	0x313, 0x345, 0x397, 0x314, 0x345, 0x397, 0x313, 0x300, 0x345, 0x397,
+	0x314, 0x300, 0x345, 0x397, 0x313, 0x301, 0x345, 0x397, 0x314, 0x301,
+	0x345, 0x397, 0x313, 0x342, 0x345, 0x397, 0x314, 0x342, 0x345, 0x3c9,
+	0x313, 0x345, 0x3c9, 0x314, 0x345, 0x3c9, 0x313, 0x300, 0x345, 0x3c9,
+	0x314, 0x300, 0x345, 0x3c9, 0x313, 0x301, 0x345, 0x3c9, 0x314, 0x301,
+	0x345, 0x3c9, 0x313, 0x342, 0x345, 0x3c9, 0x314, 0x342, 0x345, 0x3a9,
+	0x313, 0x345, 0x3a9, 0x314, 0x345, 0x3a9, 0x313, 0x300, 0x345, 0x3a9,
+	0x314, 0x300, 0x345, 0x3a9, 0x313, 0x301, 0x345, 0x3a9, 0x314, 0x301,
+	0x345, 0x3a9, 0x313, 0x342, 0x345, 0x3a9, 0x314, 0x342, 0x345, 0x3b1,
+	0x306, 0x3b1, 0x304, 0x3b1, 0x300, 0x345, 0x3b1, 0x345, 0x3b1, 0x301,
+	0x345, 0x3b1, 0x342, 0x3b1, 0x342, 0x345, 0x391, 0x306, 0x391, 0x304,
+	0x391, 0x300, 0x391, 0x345, 0x3b9, 0xa8, 0x342, 0x3b7, 0x300, 0x345,
+	0x3b7, 0x345, 0x3b7, 0x301, 0x345, 0x3b7, 0x342, 0x3b7, 0x342, 0x345,
+	0x395, 0x300, 0x397, 0x300, 0x397, 0x345, 0x1fbf, 0x300, 0x1fbf, 0x301,
+	0x1fbf, 0x342, 0x3b9, 0x306, 0x3b9, 0x304, 0x3b9, 0x308, 0x300, 0x3b9,
+	0x342, 0x3b9, 0x308, 0x342, 0x399, 0x306, 0x399, 0x304, 0x399, 0x300,
+	0x1ffe, 0x300, 0x1ffe, 0x301, 0x1ffe, 0x342, 0x3c5, 0x306, 0x3c5, 0x304,
+	0x3c5, 0x308, 0x300, 0x3c1, 0x313, 0x3c1, 0x314, 0x3c5, 0x342, 0x3c5,
+	0x308, 0x342, 0x3a5, 0x306, 0x3a5, 0x304, 0x3a5, 0x300, 0x3a1, 0x314,
+	0xa8, 0x300, 0x60, 0x3c9, 0x300, 0x345, 0x3c9, 0x345, 0x3c9, 0x301,
+	0x345, 0x3c9, 0x342, 0x3c9, 0x342, 0x345, 0x39f, 0x300, 0x3a9, 0x300,
+	0x3a9, 0x345, 0xb4, 0x2002, 0x2003, 0x3a9, 0x4b, 0x2190, 0x338, 0x2192,
+	0x338, 0x2194, 0x338, 0x21d0, 0x338, 0x21d4, 0x338, 0x21d2, 0x338, 0x2203,
+	0x338, 0x2208, 0x338, 0x220b, 0x338, 0x2223, 0x338, 0x2225, 0x338, 0x223c,
+	0x338, 0x2243, 0x338, 0x2245, 0x338, 0x2248, 0x338, 0x3d, 0x338, 0x2261,
+	0x338, 0x224d, 0x338, 0x3c, 0x338, 0x3e, 0x338, 0x2264, 0x338, 0x2265,
+	0x338, 0x2272, 0x338, 0x2273, 0x338, 0x2276, 0x338, 0x2277, 0x338, 0x227a,
+	0x338, 0x227b, 0x338, 0x2282, 0x338, 0x2283, 0x338, 0x2286, 0x338, 0x2287,
+	0x338, 0x22a2, 0x338, 0x22a8, 0x338, 0x22a9, 0x338, 0x22ab, 0x338, 0x227c,
+	0x338, 0x227d, 0x338, 0x2291, 0x338, 0x2292, 0x338, 0x22b2, 0x338, 0x22b3,
+	0x338, 0x22b4, 0x338, 0x22b5, 0x338, 0x3008, 0x3009, 0x2add, 0x338, 0x304b,
+	0x3099, 0x304d, 0x3099, 0x304f, 0x3099, 0x3051, 0x3099, 0x3053, 0x3099, 0x3055,
+	0x3099, 0x3057, 0x3099, 0x3059, 0x3099, 0x305b, 0x3099, 0x305d, 0x3099, 0x305f,
+	0x3099, 0x3061, 0x3099, 0x3064, 0x3099, 0x3066, 0x3099, 0x3068, 0x3099, 0x306f,
+	0x3099, 0x306f, 0x309a, 0x3072, 0x3099, 0x3072, 0x309a, 0x3075, 0x3099, 0x3075,
+	0x309a, 0x3078, 0x3099, 0x3078, 0x309a, 0x307b, 0x3099, 0x307b, 0x309a, 0x3046,
+	0x3099, 0x309d, 0x3099, 0x30ab, 0x3099, 0x30ad, 0x3099, 0x30af, 0x3099, 0x30b1,
+	0x3099, 0x30b3, 0x3099, 0x30b5, 0x3099, 0x30b7, 0x3099, 0x30b9, 0x3099, 0x30bb,
+	0x3099, 0x30bd, 0x3099, 0x30bf, 0x3099, 0x30c1, 0x3099, 0x30c4, 0x3099, 0x30c6,
+	0x3099, 0x30c8, 0x3099, 0x30cf, 0x3099, 0x30cf, 0x309a, 0x30d2, 0x3099, 0x30d2,
+	0x309a, 0x30d5, 0x3099, 0x30d5, 0x309a, 0x30d8, 0x3099, 0x30d8, 0x309a, 0x30db,
+	0x3099, 0x30db, 0x309a, 0x30a6, 0x3099, 0x30ef, 0x3099, 0x30f0, 0x3099, 0x30f1,
+	0x3099, 0x30f2, 0x3099, 0x30fd, 0x3099, 0x8c48, 0x66f4, 0x8eca, 0x8cc8, 0x6ed1,
+	0x4e32, 0x53e5, 0x9f9c, 0x5951, 0x91d1, 0x5587, 0x5948, 0x61f6, 0x7669, 0x7f85,
+	0x863f, 0x87ba, 0x88f8, 0x908f, 0x6a02, 0x6d1b, 0x70d9, 0x73de, 0x843d, 0x916a,
+	0x99f1, 0x4e82, 0x5375, 0x6b04, 0x721b, 0x862d, 0x9e1e, 0x5d50, 0x6feb, 0x85cd,
+	0x8964, 0x62c9, 0x81d8, 0x881f, 0x5eca, 0x6717, 0x6d6a, 0x72fc, 0x90ce, 0x4f86,
+	0x51b7, 0x52de, 0x64c4, 0x6ad3, 0x7210, 0x76e7, 0x8001, 0x8606, 0x865c, 0x8def,
+	0x9732, 0x9b6f, 0x9dfa, 0x788c, 0x797f, 0x7da0, 0x83c9, 0x9304, 0x9e7f, 0x8ad6,
+	0x58df, 0x5f04, 0x7c60, 0x807e, 0x7262, 0x78ca, 0x8cc2, 0x96f7, 0x58d8, 0x5c62,
+	0x6a13, 0x6dda, 0x6f0f, 0x7d2f, 0x7e37, 0x964b, 0x52d2, 0x808b, 0x51dc, 0x51cc,
+	0x7a1c, 0x7dbe, 0x83f1, 0x9675, 0x8b80, 0x62cf, 0x8afe, 0x4e39, 0x5be7, 0x6012,
+	0x7387, 0x7570, 0x5317, 0x78fb, 0x4fbf, 0x5fa9, 0x4e0d, 0x6ccc, 0x6578, 0x7d22,
+	0x53c3, 0x585e, 0x7701, 0x8449, 0x8aaa, 0x6bba, 0x8fb0, 0x6c88, 0x62fe, 0x82e5,
+	0x63a0, 0x7565, 0x4eae, 0x5169, 0x51c9, 0x6881, 0x7ce7, 0x826f, 0x8ad2, 0x91cf,
+	0x52f5, 0x5442, 0x5973, 0x5eec, 0x65c5, 0x6ffe, 0x792a, 0x95ad, 0x9a6a, 0x9e97,
+	0x9ece, 0x529b, 0x66c6, 0x6b77, 0x8f62, 0x5e74, 0x6190, 0x6200, 0x649a, 0x6f23,
+	0x7149, 0x7489, 0x79ca, 0x7df4, 0x806f, 0x8f26, 0x84ee, 0x9023, 0x934a, 0x5217,
+	0x52a3, 0x54bd, 0x70c8, 0x88c2, 0x5ec9, 0x5ff5, 0x637b, 0x6bae, 0x7c3e, 0x7375,
+	0x4ee4, 0x56f9, 0x5dba, 0x601c, 0x73b2, 0x7469, 0x7f9a, 0x8046, 0x9234, 0x96f6,
+	0x9748, 0x9818, 0x4f8b, 0x79ae, 0x91b4, 0x96b8, 0x60e1, 0x4e86, 0x50da, 0x5bee,
+	0x5c3f, 0x6599, 0x71ce, 0x7642, 0x84fc, 0x907c, 0x9f8d, 0x6688, 0x962e, 0x5289,
+	0x677b, 0x67f3, 0x6d41, 0x6e9c, 0x7409, 0x7559, 0x786b, 0x7d10, 0x985e, 0x516d,
+	0x622e, 0x9678, 0x502b, 0x5d19, 0x6dea, 0x8f2a, 0x5f8b, 0x6144, 0x6817, 0x9686,
+	0x5229, 0x540f, 0x5c65, 0x6613, 0x674e, 0x68a8, 0x6ce5, 0x7406, 0x75e2, 0x7f79,
+	0x88cf, 0x88e1, 0x91cc, 0x96e2, 0x533f, 0x6eba, 0x541d, 0x71d0, 0x7498, 0x85fa,
+	0x96a3, 0x9c57, 0x9e9f, 0x6797, 0x6dcb, 0x81e8, 0x7acb, 0x7b20, 0x7c92, 0x72c0,
+	0x7099, 0x8b58, 0x4ec0, 0x8336, 0x523a, 0x5207, 0x5ea6, 0x62d3, 0x7cd6, 0x5b85,
+	0x6d1e, 0x66b4, 0x8f3b, 0x884c, 0x964d, 0x898b, 0x5ed3, 0x5140, 0x55c0, 0x585a,
+	0x6674, 0x51de, 0x732a, 0x76ca, 0x793c, 0x795e, 0x7965, 0x798f, 0x9756, 0x7cbe,
+	0x7fbd, 0x8612, 0x8af8, 0x9038, 0x90fd, 0x98ef, 0x98fc, 0x9928, 0x9db4, 0x90de,
+	0x96b7, 0x4fae, 0x50e7, 0x514d, 0x52c9, 0x52e4, 0x5351, 0x559d, 0x5606, 0x5668,
+	0x5840, 0x58a8, 0x5c64, 0x5c6e, 0x6094, 0x6168, 0x618e, 0x61f2, 0x654f, 0x65e2,
+	0x6691, 0x6885, 0x6d77, 0x6e1a, 0x6f22, 0x716e, 0x722b, 0x7422, 0x7891, 0x793e,
+	0x7949, 0x7948, 0x7950, 0x7956, 0x795d, 0x798d, 0x798e, 0x7a40, 0x7a81, 0x7bc0,
+	0x7e09, 0x7e41, 0x7f72, 0x8005, 0x81ed, 0x8279, 0x8457, 0x8910, 0x8996, 0x8b01,
+	0x8b39, 0x8cd3, 0x8d08, 0x8fb6, 0x96e3, 0x97ff, 0x983b, 0x6075, 0x242ee, 0x8218,
+	0x4e26, 0x51b5, 0x5168, 0x4f80, 0x5145, 0x5180, 0x52c7, 0x52fa, 0x5555, 0x5599,
+	0x55e2, 0x58b3, 0x5944, 0x5954, 0x5a62, 0x5b28, 0x5ed2, 0x5ed9, 0x5f69, 0x5fad,
+	0x60d8, 0x614e, 0x6108, 0x6160, 0x6234, 0x63c4, 0x641c, 0x6452, 0x6556, 0x671b,
+	0x6756, 0x6b79, 0x6edb, 0x6ecb, 0x701e, 0x77a7, 0x7235, 0x72af, 0x7471, 0x7506,
+	0x753b, 0x761d, 0x761f, 0x76db, 0x76f4, 0x774a, 0x7740, 0x78cc, 0x7ab1, 0x7c7b,
+	0x7d5b, 0x7f3e, 0x8352, 0x83ef, 0x8779, 0x8941, 0x8986, 0x8abf, 0x8acb, 0x8aed,
+	0x8b8a, 0x8f38, 0x9072, 0x9199, 0x9276, 0x967c, 0x97db, 0x980b, 0x9b12, 0x2284a,
+	0x22844, 0x233d5, 0x3b9d, 0x4018, 0x4039, 0x25249, 0x25cd0, 0x27ed3, 0x9f43, 0x9f8e,
+	0x5d9, 0x5b4, 0x5f2, 0x5b7, 0x5e9, 0x5c1, 0x5e9, 0x5c2, 0x5e9, 0x5bc,
+	0x5c1, 0x5e9, 0x5bc, 0x5c2, 0x5d0, 0x5b7, 0x5d0, 0x5b8, 0x5d0, 0x5bc,
+	0x5d1, 0x5bc, 0x5d2, 0x5bc, 0x5d3, 0x5bc, 0x5d4, 0x5bc, 0x5d5, 0x5bc,
+	0x5d6, 0x5bc, 0x5d8, 0x5bc, 0x5d9, 0x5bc, 0x5da, 0x5bc, 0x5db, 0x5bc,
+	0x5dc, 0x5bc, 0x5de, 0x5bc, 0x5e0, 0x5bc, 0x5e1, 0x5bc, 0x5e3, 0x5bc,
+	0x5e4, 0x5bc, 0x5e6, 0x5bc, 0x5e7, 0x5bc, 0x5e8, 0x5bc, 0x5e9, 0x5bc,
+	0x5ea, 0x5bc, 0x5d5, 0x5b9, 0x5d1, 0x5bf, 0x5db, 0x5bf, 0x5e4, 0x5bf,
+	0x11099, 0x110ba, 0x1109b, 0x110ba, 0x110a5, 0x110ba, 0x11131, 0x11127, 0x11132, 0x11127,
+	0x11347, 0x1133e, 0x11347, 0x11357, 0x114b9, 0x114ba, 0x114b9, 0x114b0, 0x114b9, 0x114bd,
+	0x115b8, 0x115af, 0x115b9, 0x115af, 0x11935, 0x11930, 0x1d157, 0x1d165, 0x1d158, 0x1d165,
+	0x1d158, 0x1d165, 0x1d16e, 0x1d158, 0x1d165, 0x1d16f, 0x1d158, 0x1d165, 0x1d170, 0x1d158,
+	0x1d165, 0x1d171, 0x1d158, 0x1d165, 0x1d172, 0x1d1b9, 0x1d165, 0x1d1ba, 0x1d165, 0x1d1b9,
+	0x1d165, 0x1d16e, 0x1d1ba, 0x1d165, 0x1d16e, 0x1d1b9, 0x1d165, 0x1d16f, 0x1d1ba, 0x1d165,
+	0x1d16f, 0x4e3d, 0x4e38, 0x4e41, 0x20122, 0x4f60, 0x4fbb, 0x5002, 0x507a, 0x5099,
+	0x50cf, 0x349e, 0x2063a, 0x5154, 0x5164, 0x5177, 0x2051c, 0x34b9, 0x5167, 0x518d,
+	0x2054b, 0x5197, 0x51a4, 0x4ecc, 0x51ac, 0x291df, 0x51f5, 0x5203, 0x34df, 0x523b,
+	0x5246, 0x5272, 0x5277, 0x3515, 0x5305, 0x5306, 0x5349, 0x535a, 0x5373, 0x537d,
+	0x537f, 0x20a2c, 0x7070, 0x53ca, 0x53df, 0x20b63, 0x53eb, 0x53f1, 0x5406, 0x549e,
+	0x5438, 0x5448, 0x5468, 0x54a2, 0x54f6, 0x5510, 0x5553, 0x5563, 0x5584, 0x55ab,
+	0x55b3, 0x55c2, 0x5716, 0x5717, 0x5651, 0x5674, 0x58ee, 0x57ce, 0x57f4, 0x580d,
+	0x578b, 0x5832, 0x5831, 0x58ac, 0x214e4, 0x58f2, 0x58f7, 0x5906, 0x591a, 0x5922,
+	0x5962, 0x216a8, 0x216ea, 0x59ec, 0x5a1b, 0x5a27, 0x59d8, 0x5a66, 0x36ee, 0x36fc,
+	0x5b08, 0x5b3e, 0x219c8, 0x5bc3, 0x5bd8, 0x5bf3, 0x21b18, 0x5bff, 0x5c06, 0x5f53,
+	0x5c22, 0x3781, 0x5c60, 0x5cc0, 0x5c8d, 0x21de4, 0x5d43, 0x21de6, 0x5d6e, 0x5d6b,
+	0x5d7c, 0x5de1, 0x5de2, 0x382f, 0x5dfd, 0x5e28, 0x5e3d, 0x5e69, 0x3862, 0x22183,
+	0x387c, 0x5eb0, 0x5eb3, 0x5eb6, 0x2a392, 0x5efe, 0x22331, 0x8201, 0x5f22, 0x38c7,
+	0x232b8, 0x261da, 0x5f62, 0x5f6b, 0x38e3, 0x5f9a, 0x5fcd, 0x5fd7, 0x5ff9, 0x6081,
+	0x393a, 0x391c, 0x226d4, 0x60c7, 0x6148, 0x614c, 0x617a, 0x61b2, 0x61a4, 0x61af,
+	0x61de, 0x6210, 0x621b, 0x625d, 0x62b1, 0x62d4, 0x6350, 0x22b0c, 0x633d, 0x62fc,
+	0x6368, 0x6383, 0x63e4, 0x22bf1, 0x6422, 0x63c5, 0x63a9, 0x3a2e, 0x6469, 0x647e,
+	0x649d, 0x6477, 0x3a6c, 0x656c, 0x2300a, 0x65e3, 0x66f8, 0x6649, 0x3b19, 0x3b08,
+	0x3ae4, 0x5192, 0x5195, 0x6700, 0x669c, 0x80ad, 0x43d9, 0x6721, 0x675e, 0x6753,
+	0x233c3, 0x3b49, 0x67fa, 0x6785, 0x6852, 0x2346d, 0x688e, 0x681f, 0x6914, 0x6942,
+	0x69a3, 0x69ea, 0x6aa8, 0x236a3, 0x6adb, 0x3c18, 0x6b21, 0x238a7, 0x6b54, 0x3c4e,
+	0x6b72, 0x6b9f, 0x6bbb, 0x23a8d, 0x21d0b, 0x23afa, 0x6c4e, 0x23cbc, 0x6cbf, 0x6ccd,
+	0x6c67, 0x6d16, 0x6d3e, 0x6d69, 0x6d78, 0x6d85, 0x23d1e, 0x6d34, 0x6e2f, 0x6e6e,
+	0x3d33, 0x6ec7, 0x23ed1, 0x6df9, 0x6f6e, 0x23f5e, 0x23f8e, 0x6fc6, 0x7039, 0x701b,
+	0x3d96, 0x704a, 0x707d, 0x7077, 0x70ad, 0x20525, 0x7145, 0x24263, 0x719c, 0x243ab,
+	0x7228, 0x7250, 0x24608, 0x7280, 0x7295, 0x24735, 0x24814, 0x737a, 0x738b, 0x3eac,
+	0x73a5, 0x3eb8, 0x7447, 0x745c, 0x7485, 0x74ca, 0x3f1b, 0x7524, 0x24c36, 0x753e,
+	0x24c92, 0x2219f, 0x7610, 0x24fa1, 0x24fb8, 0x25044, 0x3ffc, 0x4008, 0x250f3, 0x250f2,
+	0x25119, 0x25133, 0x771e, 0x771f, 0x778b, 0x4046, 0x4096, 0x2541d, 0x784e, 0x40e3,
+	0x25626, 0x2569a, 0x256c5, 0x79eb, 0x412f, 0x7a4a, 0x7a4f, 0x2597c, 0x25aa7, 0x7aee,
+	0x4202, 0x25bab, 0x7bc6, 0x7bc9, 0x4227, 0x25c80, 0x7cd2, 0x42a0, 0x7ce8, 0x7ce3,
+	0x7d00, 0x25f86, 0x7d63, 0x4301, 0x7dc7, 0x7e02, 0x7e45, 0x4334, 0x26228, 0x26247,
+	0x4359, 0x262d9, 0x7f7a, 0x2633e, 0x7f95, 0x7ffa, 0x264da, 0x26523, 0x8060, 0x265a8,
+	0x8070, 0x2335f, 0x43d5, 0x80b2, 0x8103, 0x440b, 0x813e, 0x5ab5, 0x267a7, 0x267b5,
+	0x23393, 0x2339c, 0x8204, 0x8f9e, 0x446b, 0x8291, 0x828b, 0x829d, 0x52b3, 0x82b1,
+	0x82b3, 0x82bd, 0x82e6, 0x26b3c, 0x831d, 0x8363, 0x83ad, 0x8323, 0x83bd, 0x83e7,
+	0x8353, 0x83ca, 0x83cc, 0x83dc, 0x26c36, 0x26d6b, 0x26cd5, 0x452b, 0x84f1, 0x84f3,
+	0x8516, 0x273ca, 0x8564, 0x26f2c, 0x455d, 0x4561, 0x26fb1, 0x270d2, 0x456b, 0x8650,
+	0x8667, 0x8669, 0x86a9, 0x8688, 0x870e, 0x86e2, 0x8728, 0x876b, 0x8786, 0x45d7,
+	0x87e1, 0x8801, 0x45f9, 0x8860, 0x8863, 0x27667, 0x88d7, 0x88de, 0x4635, 0x88fa,
+	0x34bb, 0x278ae, 0x27966, 0x46be, 0x46c7, 0x8aa0, 0x8c55, 0x27ca8, 0x8cab, 0x8cc1,
+	0x8d1b, 0x8d77, 0x27f2f, 0x20804, 0x8dcb, 0x8dbc, 0x8df0, 0x208de, 0x8ed4, 0x285d2,
+	0x285ed, 0x9094, 0x90f1, 0x9111, 0x2872e, 0x911b, 0x9238, 0x92d7, 0x92d8, 0x927c,
+	0x93f9, 0x9415, 0x28bfa, 0x958b, 0x4995, 0x95b7, 0x28d77, 0x49e6, 0x96c3, 0x5db2,
+	0x9723, 0x29145, 0x2921a, 0x4a6e, 0x4a76, 0x97e0, 0x2940a, 0x4ab2, 0x29496, 0x9829,
+	0x295b6, 0x98e2, 0x4b33, 0x9929, 0x99a7, 0x99c2, 0x99fe, 0x4bce, 0x29b30, 0x9c40,
+	0x9cfd, 0x4cce, 0x4ced, 0x9d67, 0x2a0ce, 0x4cf8, 0x2a105, 0x2a20e, 0x2a291, 0x9ebb,
+	0x4d56, 0x9ef9, 0x9efe, 0x9f05, 0x9f0f, 0x9f16, 0x9f3b, 0x2a600,
+};
+static const struct mapping decompose_map[] = {
+	{0xc0, 0, 2},
+	{0xc1, 2, 2},
+	{0xc2, 4, 2},
+	{0xc3, 6, 2},
+	{0xc4, 8, 2},
+	{0xc5, 10, 2},
+	{0xc7, 12, 2},
+	{0xc8, 14, 2},
+	{0xc9, 16, 2},
+	{0xca, 18, 2},
+	{0xcb, 20, 2},
+	{0xcc, 22, 2},
+	{0xcd, 24, 2},
+	{0xce, 26, 2},
+	{0xcf, 28, 2},
+	{0xd1, 30, 2},
+	{0xd2, 32, 2},
+	{0xd3, 34, 2},
+	{0xd4, 36, 2},
+	{0xd5, 38, 2},
+	{0xd6, 40, 2},
+	{0xd9, 42, 2},
+	{0xda, 44, 2},
+	{0xdb, 46, 2},
+	{0xdc, 48, 2},
+	{0xdd, 50, 2},
+	{0xe0, 52, 2},
+	{0xe1, 54, 2},
+	{0xe2, 56, 2},
+	{0xe3, 58, 2},
+	{0xe4, 60, 2},
+	{0xe5, 62, 2},
+	{0xe7, 64, 2},
+	{0xe8, 66, 2},
+	{0xe9, 68, 2},
+	{0xea, 70, 2},
+	{0xeb, 72, 2},
+	{0xec, 74, 2},
+	{0xed, 76, 2},
+	{0xee, 78, 2},
+	{0xef, 80, 2},
+	{0xf1, 82, 2},
+	{0xf2, 84, 2},
+	{0xf3, 86, 2},
+	{0xf4, 88, 2},
+	{0xf5, 90, 2},
+	{0xf6, 92, 2},
+	{0xf9, 94, 2},
+	{0xfa, 96, 2},
+	{0xfb, 98, 2},
+	{0xfc, 100, 2},
+	{0xfd, 102, 2},
+	{0xff, 104, 2},
+	{0x100, 106, 2},
+	{0x101, 108, 2},
+	{0x102, 110, 2},
+	{0x103, 112, 2},
+	{0x104, 114, 2},
+	{0x105, 116, 2},
+	{0x106, 118, 2},
+	{0x107, 120, 2},
+	{0x108, 122, 2},
+	{0x109, 124, 2},
+	{0x10a, 126, 2},
+	{0x10b, 128, 2},
+	{0x10c, 130, 2},
+	{0x10d, 132, 2},
+	{0x10e, 134, 2},
+	{0x10f, 136, 2},
+	{0x112, 138, 2},
+	{0x113, 140, 2},
+	{0x114, 142, 2},
+	{0x115, 144, 2},
+	{0x116, 146, 2},
+	{0x117, 148, 2},
+	{0x118, 150, 2},
+	{0x119, 152, 2},
+	{0x11a, 154, 2},
+	{0x11b, 156, 2},
+	{0x11c, 158, 2},
+	{0x11d, 160, 2},
+	{0x11e, 162, 2},
+	{0x11f, 164, 2},
+	{0x120, 166, 2},
+	{0x121, 168, 2},
+	{0x122, 170, 2},
+	{0x123, 172, 2},
+	{0x124, 174, 2},
+	{0x125, 176, 2},
+	{0x128, 178, 2},
+	{0x129, 180, 2},
+	{0x12a, 182, 2},
+	{0x12b, 184, 2},
+	{0x12c, 186, 2},
+	{0x12d, 188, 2},
+	{0x12e, 190, 2},
+	{0x12f, 192, 2},
+	{0x130, 194, 2},
+	{0x134, 196, 2},
+	{0x135, 198, 2},
+	{0x136, 200, 2},
+	{0x137, 202, 2},
+	{0x139, 204, 2},
+	{0x13a, 206, 2},
+	{0x13b, 208, 2},
+	{0x13c, 210, 2},
+	{0x13d, 212, 2},
+	{0x13e, 214, 2},
+	{0x143, 216, 2},
+	{0x144, 218, 2},
+	{0x145, 220, 2},
+	{0x146, 222, 2},
+	{0x147, 224, 2},
+	{0x148, 226, 2},
+	{0x14c, 228, 2},
+	{0x14d, 230, 2},
+	{0x14e, 232, 2},
+	{0x14f, 234, 2},
+	{0x150, 236, 2},
+	{0x151, 238, 2},
+	{0x154, 240, 2},
+	{0x155, 242, 2},
+	{0x156, 244, 2},
+	{0x157, 246, 2},
+	{0x158, 248, 2},
+	{0x159, 250, 2},
+	{0x15a, 252, 2},
+	{0x15b, 254, 2},
+	{0x15c, 256, 2},
+	{0x15d, 258, 2},
+	{0x15e, 260, 2},
+	{0x15f, 262, 2},
+	{0x160, 264, 2},
+	{0x161, 266, 2},
+	{0x162, 268, 2},
+	{0x163, 270, 2},
+	{0x164, 272, 2},
+	{0x165, 274, 2},
+	{0x168, 276, 2},
+	{0x169, 278, 2},
+	{0x16a, 280, 2},
+	{0x16b, 282, 2},
+	{0x16c, 284, 2},
+	{0x16d, 286, 2},
+	{0x16e, 288, 2},
+	{0x16f, 290, 2},
+	{0x170, 292, 2},
+	{0x171, 294, 2},
+	{0x172, 296, 2},
+	{0x173, 298, 2},
+	{0x174, 300, 2},
+	{0x175, 302, 2},
+	{0x176, 304, 2},
+	{0x177, 306, 2},
+	{0x178, 308, 2},
+	{0x179, 310, 2},
+	{0x17a, 312, 2},
+	{0x17b, 314, 2},
+	{0x17c, 316, 2},
+	{0x17d, 318, 2},
+	{0x17e, 320, 2},
+	{0x1a0, 322, 2},
+	{0x1a1, 324, 2},
+	{0x1af, 326, 2},
+	{0x1b0, 328, 2},
+	{0x1cd, 330, 2},
+	{0x1ce, 332, 2},
+	{0x1cf, 334, 2},
+	{0x1d0, 336, 2},
+	{0x1d1, 338, 2},
+	{0x1d2, 340, 2},
+	{0x1d3, 342, 2},
+	{0x1d4, 344, 2},
+	{0x1d5, 346, 3},
+	{0x1d6, 349, 3},
+	{0x1d7, 352, 3},
+	{0x1d8, 355, 3},
+	{0x1d9, 358, 3},
+	{0x1da, 361, 3},
+	{0x1db, 364, 3},
+	{0x1dc, 367, 3},
+	{0x1de, 370, 3},
+	{0x1df, 373, 3},
+	{0x1e0, 376, 3},
+	{0x1e1, 379, 3},
+	{0x1e2, 382, 2},
+	{0x1e3, 384, 2},
+	{0x1e6, 386, 2},
+	{0x1e7, 388, 2},
+	{0x1e8, 390, 2},
+	{0x1e9, 392, 2},
+	{0x1ea, 394, 2},
+	{0x1eb, 396, 2},
+	{0x1ec, 398, 3},
+	{0x1ed, 401, 3},
+	{0x1ee, 404, 2},
+	{0x1ef, 406, 2},
+	{0x1f0, 408, 2},
+	{0x1f4, 410, 2},
+	{0x1f5, 412, 2},
+	{0x1f8, 414, 2},
+	{0x1f9, 416, 2},
+	{0x1fa, 418, 3},
+	{0x1fb, 421, 3},
+	{0x1fc, 424, 2},
+	{0x1fd, 426, 2},
+	{0x1fe, 428, 2},
+	{0x1ff, 430, 2},
+	{0x200, 432, 2},
+	{0x201, 434, 2},
+	{0x202, 436, 2},
+	{0x203, 438, 2},
+	{0x204, 440, 2},
+	{0x205, 442, 2},
+	{0x206, 444, 2},
+	{0x207, 446, 2},
+	{0x208, 448, 2},
+	{0x209, 450, 2},
+	{0x20a, 452, 2},
+	{0x20b, 454, 2},
+	{0x20c, 456, 2},
+	{0x20d, 458, 2},
+	{0x20e, 460, 2},
+	{0x20f, 462, 2},
+	{0x210, 464, 2},
+	{0x211, 466, 2},
+	{0x212, 468, 2},
+	{0x213, 470, 2},
+	{0x214, 472, 2},
+	{0x215, 474, 2},
+	{0x216, 476, 2},
+	{0x217, 478, 2},
+	{0x218, 480, 2},
+	{0x219, 482, 2},
+	{0x21a, 484, 2},
+	{0x21b, 486, 2},
+	{0x21e, 488, 2},
+	{0x21f, 490, 2},
+	{0x226, 492, 2},
+	{0x227, 494, 2},
+	{0x228, 496, 2},
+	{0x229, 498, 2},
+	{0x22a, 500, 3},
+	{0x22b, 503, 3},
+	{0x22c, 506, 3},
+	{0x22d, 509, 3},
+	{0x22e, 512, 2},
+	{0x22f, 514, 2},
+	{0x230, 516, 3},
+	{0x231, 519, 3},
+	{0x232, 522, 2},
+	{0x233, 524, 2},
+	{0x340, 526, 1},
+	{0x341, 527, 1},
+	{0x343, 528, 1},
+	{0x344, 529, 2},
+	{0x374, 531, 1},
+	{0x37e, 532, 1},
+	{0x385, 533, 2},
+	{0x386, 535, 2},
+	{0x387, 537, 1},
+	{0x388, 538, 2},
+	{0x389, 540, 2},
+	{0x38a, 542, 2},
+	{0x38c, 544, 2},
+	{0x38e, 546, 2},
+	{0x38f, 548, 2},
+	{0x390, 550, 3},
+	{0x3aa, 553, 2},
+	{0x3ab, 555, 2},
+	{0x3ac, 557, 2},
+	{0x3ad, 559, 2},
+	{0x3ae, 561, 2},
+	{0x3af, 563, 2},
+	{0x3b0, 565, 3},
+	{0x3ca, 568, 2},
+	{0x3cb, 570, 2},
+	{0x3cc, 572, 2},
+	{0x3cd, 574, 2},
+	{0x3ce, 576, 2},
+	{0x3d3, 578, 2},
+	{0x3d4, 580, 2},
+	{0x400, 582, 2},
+	{0x401, 584, 2},
+	{0x403, 586, 2},
+	{0x407, 588, 2},
+	{0x40c, 590, 2},
+	{0x40d, 592, 2},
+	{0x40e, 594, 2},
+	{0x419, 596, 2},
+	{0x439, 598, 2},
+	{0x450, 600, 2},
+	{0x451, 602, 2},
+	{0x453, 604, 2},
+	{0x457, 606, 2},
+	{0x45c, 608, 2},
+	{0x45d, 610, 2},
+	{0x45e, 612, 2},
+	{0x476, 614, 2},
+	{0x477, 616, 2},
+	{0x4c1, 618, 2},
+	{0x4c2, 620, 2},
+	{0x4d0, 622, 2},
+	{0x4d1, 624, 2},
+	{0x4d2, 626, 2},
+	{0x4d3, 628, 2},
+	{0x4d6, 630, 2},
+	{0x4d7, 632, 2},
+	{0x4da, 634, 2},
+	{0x4db, 636, 2},
+	{0x4dc, 638, 2},
+	{0x4dd, 640, 2},
+	{0x4de, 642, 2},
+	{0x4df, 644, 2},
+	{0x4e2, 646, 2},
+	{0x4e3, 648, 2},
+	{0x4e4, 650, 2},
+	{0x4e5, 652, 2},
+	{0x4e6, 654, 2},
+	{0x4e7, 656, 2},
+	{0x4ea, 658, 2},
+	{0x4eb, 660, 2},
+	{0x4ec, 662, 2},
+	{0x4ed, 664, 2},
+	{0x4ee, 666, 2},
+	{0x4ef, 668, 2},
+	{0x4f0, 670, 2},
+	{0x4f1, 672, 2},
+	{0x4f2, 674, 2},
+	{0x4f3, 676, 2},
+	{0x4f4, 678, 2},
+	{0x4f5, 680, 2},
+	{0x4f8, 682, 2},
+	{0x4f9, 684, 2},
+	{0x622, 686, 2},
+	{0x623, 688, 2},
+	{0x624, 690, 2},
+	{0x625, 692, 2},
+	{0x626, 694, 2},
+	{0x6c0, 696, 2},
+	{0x6c2, 698, 2},
+	{0x6d3, 700, 2},
+	{0x929, 702, 2},
+	{0x931, 704, 2},
+	{0x934, 706, 2},
+	{0x958, 708, 2},
+	{0x959, 710, 2},
+	{0x95a, 712, 2},
+	{0x95b, 714, 2},
+	{0x95c, 716, 2},
+	{0x95d, 718, 2},
+	{0x95e, 720, 2},
+	{0x95f, 722, 2},
+	{0x9cb, 724, 2},
+	{0x9cc, 726, 2},
+	{0x9dc, 728, 2},
+	{0x9dd, 730, 2},
+	{0x9df, 732, 2},
+	{0xa33, 734, 2},
+	{0xa36, 736, 2},
+	{0xa59, 738, 2},
+	{0xa5a, 740, 2},
+	{0xa5b, 742, 2},
+	{0xa5e, 744, 2},
+	{0xb48, 746, 2},
+	{0xb4b, 748, 2},
+	{0xb4c, 750, 2},
+	{0xb5c, 752, 2},
+	{0xb5d, 754, 2},
+	{0xb94, 756, 2},
+	{0xbca, 758, 2},
+	{0xbcb, 760, 2},
+	{0xbcc, 762, 2},
+	{0xc48, 764, 2},
+	{0xcc0, 766, 2},
+	{0xcc7, 768, 2},
+	{0xcc8, 770, 2},
+	{0xcca, 772, 2},
+	{0xccb, 774, 3},
+	{0xd4a, 777, 2},
+	{0xd4b, 779, 2},
+	{0xd4c, 781, 2},
+	{0xdda, 783, 2},
+	{0xddc, 785, 2},
+	{0xddd, 787, 3},
+	{0xdde, 790, 2},
+	{0xf43, 792, 2},
+	{0xf4d, 794, 2},
+	{0xf52, 796, 2},
+	{0xf57, 798, 2},
+	{0xf5c, 800, 2},
+	{0xf69, 802, 2},
+	{0xf73, 804, 2},
+	{0xf75, 806, 2},
+	{0xf76, 808, 2},
+	{0xf78, 810, 2},
+	{0xf81, 812, 2},
+	{0xf93, 814, 2},
+	{0xf9d, 816, 2},
+	{0xfa2, 818, 2},
+	{0xfa7, 820, 2},
+	{0xfac, 822, 2},
+	{0xfb9, 824, 2},
+	{0x1026, 826, 2},
+	{0x1b06, 828, 2},
+	{0x1b08, 830, 2},
+	{0x1b0a, 832, 2},
+	{0x1b0c, 834, 2},
+	{0x1b0e, 836, 2},
+	{0x1b12, 838, 2},
+	{0x1b3b, 840, 2},
+	{0x1b3d, 842, 2},
+	{0x1b40, 844, 2},
+	{0x1b41, 846, 2},
+	{0x1b43, 848, 2},
+	{0x1e00, 850, 2},
+	{0x1e01, 852, 2},
+	{0x1e02, 854, 2},
+	{0x1e03, 856, 2},
+	{0x1e04, 858, 2},
+	{0x1e05, 860, 2},
+	{0x1e06, 862, 2},
+	{0x1e07, 864, 2},
+	{0x1e08, 866, 3},
+	{0x1e09, 869, 3},
+	{0x1e0a, 872, 2},
+	{0x1e0b, 874, 2},
+	{0x1e0c, 876, 2},
+	{0x1e0d, 878, 2},
+	{0x1e0e, 880, 2},
+	{0x1e0f, 882, 2},
+	{0x1e10, 884, 2},
+	{0x1e11, 886, 2},
+	{0x1e12, 888, 2},
+	{0x1e13, 890, 2},
+	{0x1e14, 892, 3},
+	{0x1e15, 895, 3},
+	{0x1e16, 898, 3},
+	{0x1e17, 901, 3},
+	{0x1e18, 904, 2},
+	{0x1e19, 906, 2},
+	{0x1e1a, 908, 2},
+	{0x1e1b, 910, 2},
+	{0x1e1c, 912, 3},
+	{0x1e1d, 915, 3},
+	{0x1e1e, 918, 2},
+	{0x1e1f, 920, 2},
+	{0x1e20, 922, 2},
+	{0x1e21, 924, 2},
+	{0x1e22, 926, 2},
+	{0x1e23, 928, 2},
+	{0x1e24, 930, 2},
+	{0x1e25, 932, 2},
+	{0x1e26, 934, 2},
+	{0x1e27, 936, 2},
+	{0x1e28, 938, 2},
+	{0x1e29, 940, 2},
+	{0x1e2a, 942, 2},
+	{0x1e2b, 944, 2},
+	{0x1e2c, 946, 2},
+	{0x1e2d, 948, 2},
+	{0x1e2e, 950, 3},
+	{0x1e2f, 953, 3},
+	{0x1e30, 956, 2},
+	{0x1e31, 958, 2},
+	{0x1e32, 960, 2},
+	{0x1e33, 962, 2},
+	{0x1e34, 964, 2},
+	{0x1e35, 966, 2},
+	{0x1e36, 968, 2},
+	{0x1e37, 970, 2},
+	{0x1e38, 972, 3},
+	{0x1e39, 975, 3},
+	{0x1e3a, 978, 2},
+	{0x1e3b, 980, 2},
+	{0x1e3c, 982, 2},
+	{0x1e3d, 984, 2},
+	{0x1e3e, 986, 2},
+	{0x1e3f, 988, 2},
+	{0x1e40, 990, 2},
+	{0x1e41, 992, 2},
+	{0x1e42, 994, 2},
+	{0x1e43, 996, 2},
+	{0x1e44, 998, 2},
+	{0x1e45, 1000, 2},
+	{0x1e46, 1002, 2},
+	{0x1e47, 1004, 2},
+	{0x1e48, 1006, 2},
+	{0x1e49, 1008, 2},
+	{0x1e4a, 1010, 2},
+	{0x1e4b, 1012, 2},
+	{0x1e4c, 1014, 3},
+	{0x1e4d, 1017, 3},
+	{0x1e4e, 1020, 3},
+	{0x1e4f, 1023, 3},
+	{0x1e50, 1026, 3},
+	{0x1e51, 1029, 3},
+	{0x1e52, 1032, 3},
+	{0x1e53, 1035, 3},
+	{0x1e54, 1038, 2},
+	{0x1e55, 1040, 2},
+	{0x1e56, 1042, 2},
+	{0x1e57, 1044, 2},
+	{0x1e58, 1046, 2},
+	{0x1e59, 1048, 2},
+	{0x1e5a, 1050, 2},
+	{0x1e5b, 1052, 2},
+	{0x1e5c, 1054, 3},
+	{0x1e5d, 1057, 3},
+	{0x1e5e, 1060, 2},
+	{0x1e5f, 1062, 2},
+	{0x1e60, 1064, 2},
+	{0x1e61, 1066, 2},
+	{0x1e62, 1068, 2},
+	{0x1e63, 1070, 2},
+	{0x1e64, 1072, 3},
+	{0x1e65, 1075, 3},
+	{0x1e66, 1078, 3},
+	{0x1e67, 1081, 3},
+	{0x1e68, 1084, 3},
+	{0x1e69, 1087, 3},
+	{0x1e6a, 1090, 2},
+	{0x1e6b, 1092, 2},
+	{0x1e6c, 1094, 2},
+	{0x1e6d, 1096, 2},
+	{0x1e6e, 1098, 2},
+	{0x1e6f, 1100, 2},
+	{0x1e70, 1102, 2},
+	{0x1e71, 1104, 2},
+	{0x1e72, 1106, 2},
+	{0x1e73, 1108, 2},
+	{0x1e74, 1110, 2},
+	{0x1e75, 1112, 2},
+	{0x1e76, 1114, 2},
+	{0x1e77, 1116, 2},
+	{0x1e78, 1118, 3},
+	{0x1e79, 1121, 3},
+	{0x1e7a, 1124, 3},
+	{0x1e7b, 1127, 3},
+	{0x1e7c, 1130, 2},
+	{0x1e7d, 1132, 2},
+	{0x1e7e, 1134, 2},
+	{0x1e7f, 1136, 2},
+	{0x1e80, 1138, 2},
+	{0x1e81, 1140, 2},
+	{0x1e82, 1142, 2},
+	{0x1e83, 1144, 2},
+	{0x1e84, 1146, 2},
+	{0x1e85, 1148, 2},
+	{0x1e86, 1150, 2},
+	{0x1e87, 1152, 2},
+	{0x1e88, 1154, 2},
+	{0x1e89, 1156, 2},
+	{0x1e8a, 1158, 2},
+	{0x1e8b, 1160, 2},
+	{0x1e8c, 1162, 2},
+	{0x1e8d, 1164, 2},
+	{0x1e8e, 1166, 2},
+	{0x1e8f, 1168, 2},
+	{0x1e90, 1170, 2},
+	{0x1e91, 1172, 2},
+	{0x1e92, 1174, 2},
+	{0x1e93, 1176, 2},
+	{0x1e94, 1178, 2},
+	{0x1e95, 1180, 2},
+	{0x1e96, 1182, 2},
+	{0x1e97, 1184, 2},
+	{0x1e98, 1186, 2},
+	{0x1e99, 1188, 2},
+	{0x1e9b, 1190, 2},
+	{0x1ea0, 1192, 2},
+	{0x1ea1, 1194, 2},
+	{0x1ea2, 1196, 2},
+	{0x1ea3, 1198, 2},
+	{0x1ea4, 1200, 3},
+	{0x1ea5, 1203, 3},
+	{0x1ea6, 1206, 3},
+	{0x1ea7, 1209, 3},
+	{0x1ea8, 1212, 3},
+	{0x1ea9, 1215, 3},
+	{0x1eaa, 1218, 3},
+	{0x1eab, 1221, 3},
+	{0x1eac, 1224, 3},
+	{0x1ead, 1227, 3},
+	{0x1eae, 1230, 3},
+	{0x1eaf, 1233, 3},
+	{0x1eb0, 1236, 3},
+	{0x1eb1, 1239, 3},
+	{0x1eb2, 1242, 3},
+	{0x1eb3, 1245, 3},
+	{0x1eb4, 1248, 3},
+	{0x1eb5, 1251, 3},
+	{0x1eb6, 1254, 3},
+	{0x1eb7, 1257, 3},
+	{0x1eb8, 1260, 2},
+	{0x1eb9, 1262, 2},
+	{0x1eba, 1264, 2},
+	{0x1ebb, 1266, 2},
+	{0x1ebc, 1268, 2},
+	{0x1ebd, 1270, 2},
+	{0x1ebe, 1272, 3},
+	{0x1ebf, 1275, 3},
+	{0x1ec0, 1278, 3},
+	{0x1ec1, 1281, 3},
+	{0x1ec2, 1284, 3},
+	{0x1ec3, 1287, 3},
+	{0x1ec4, 1290, 3},
+	{0x1ec5, 1293, 3},
+	{0x1ec6, 1296, 3},
+	{0x1ec7, 1299, 3},
+	{0x1ec8, 1302, 2},
+	{0x1ec9, 1304, 2},
+	{0x1eca, 1306, 2},
+	{0x1ecb, 1308, 2},
+	{0x1ecc, 1310, 2},
+	{0x1ecd, 1312, 2},
+	{0x1ece, 1314, 2},
+	{0x1ecf, 1316, 2},
+	{0x1ed0, 1318, 3},
+	{0x1ed1, 1321, 3},
+	{0x1ed2, 1324, 3},
+	{0x1ed3, 1327, 3},
+	{0x1ed4, 1330, 3},
+	{0x1ed5, 1333, 3},
+	{0x1ed6, 1336, 3},
+	{0x1ed7, 1339, 3},
+	{0x1ed8, 1342, 3},
+	{0x1ed9, 1345, 3},
+	{0x1eda, 1348, 3},
+	{0x1edb, 1351, 3},
+	{0x1edc, 1354, 3},
+	{0x1edd, 1357, 3},
+	{0x1ede, 1360, 3},
+	{0x1edf, 1363, 3},
+	{0x1ee0, 1366, 3},
+	{0x1ee1, 1369, 3},
+	{0x1ee2, 1372, 3},
+	{0x1ee3, 1375, 3},
+	{0x1ee4, 1378, 2},
+	{0x1ee5, 1380, 2},
+	{0x1ee6, 1382, 2},
+	{0x1ee7, 1384, 2},
+	{0x1ee8, 1386, 3},
+	{0x1ee9, 1389, 3},
+	{0x1eea, 1392, 3},
+	{0x1eeb, 1395, 3},
+	{0x1eec, 1398, 3},
+	{0x1eed, 1401, 3},
+	{0x1eee, 1404, 3},
+	{0x1eef, 1407, 3},
+	{0x1ef0, 1410, 3},
+	{0x1ef1, 1413, 3},
+	{0x1ef2, 1416, 2},
+	{0x1ef3, 1418, 2},
+	{0x1ef4, 1420, 2},
+	{0x1ef5, 1422, 2},
+	{0x1ef6, 1424, 2},
+	{0x1ef7, 1426, 2},
+	{0x1ef8, 1428, 2},
+	{0x1ef9, 1430, 2},
+	{0x1f00, 1432, 2},
+	{0x1f01, 1434, 2},
+	{0x1f02, 1436, 3},
+	{0x1f03, 1439, 3},
+	{0x1f04, 1442, 3},
+	{0x1f05, 1445, 3},
+	{0x1f06, 1448, 3},
+	{0x1f07, 1451, 3},
+	{0x1f08, 1454, 2},
+	{0x1f09, 1456, 2},
+	{0x1f0a, 1458, 3},
+	{0x1f0b, 1461, 3},
+	{0x1f0c, 1464, 3},
+	{0x1f0d, 1467, 3},
+	{0x1f0e, 1470, 3},
+	{0x1f0f, 1473, 3},
+	{0x1f10, 1476, 2},
+	{0x1f11, 1478, 2},
+	{0x1f12, 1480, 3},
+	{0x1f13, 1483, 3},
+	{0x1f14, 1486, 3},
+	{0x1f15, 1489, 3},
+	{0x1f18, 1492, 2},
+	{0x1f19, 1494, 2},
+	{0x1f1a, 1496, 3},
+	{0x1f1b, 1499, 3},
+	{0x1f1c, 1502, 3},
+	{0x1f1d, 1505, 3},
+	{0x1f20, 1508, 2},
+	{0x1f21, 1510, 2},
+	{0x1f22, 1512, 3},
+	{0x1f23, 1515, 3},
+	{0x1f24, 1518, 3},
+	{0x1f25, 1521, 3},
+	{0x1f26, 1524, 3},
+	{0x1f27, 1527, 3},
+	{0x1f28, 1530, 2},
+	{0x1f29, 1532, 2},
+	{0x1f2a, 1534, 3},
+	{0x1f2b, 1537, 3},
+	{0x1f2c, 1540, 3},
+	{0x1f2d, 1543, 3},
+	{0x1f2e, 1546, 3},
+	{0x1f2f, 1549, 3},
+	{0x1f30, 1552, 2},
+	{0x1f31, 1554, 2},
+	{0x1f32, 1556, 3},
+	{0x1f33, 1559, 3},
+	{0x1f34, 1562, 3},
+	{0x1f35, 1565, 3},
+	{0x1f36, 1568, 3},
+	{0x1f37, 1571, 3},
+	{0x1f38, 1574, 2},
+	{0x1f39, 1576, 2},
+	{0x1f3a, 1578, 3},
+	{0x1f3b, 1581, 3},
+	{0x1f3c, 1584, 3},
+	{0x1f3d, 1587, 3},
+	{0x1f3e, 1590, 3},
+	{0x1f3f, 1593, 3},
+	{0x1f40, 1596, 2},
+	{0x1f41, 1598, 2},
+	{0x1f42, 1600, 3},
+	{0x1f43, 1603, 3},
+	{0x1f44, 1606, 3},
+	{0x1f45, 1609, 3},
+	{0x1f48, 1612, 2},
+	{0x1f49, 1614, 2},
+	{0x1f4a, 1616, 3},
+	{0x1f4b, 1619, 3},
+	{0x1f4c, 1622, 3},
+	{0x1f4d, 1625, 3},
+	{0x1f50, 1628, 2},
+	{0x1f51, 1630, 2},
+	{0x1f52, 1632, 3},
+	{0x1f53, 1635, 3},
+	{0x1f54, 1638, 3},
+	{0x1f55, 1641, 3},
+	{0x1f56, 1644, 3},
+	{0x1f57, 1647, 3},
+	{0x1f59, 1650, 2},
+	{0x1f5b, 1652, 3},
+	{0x1f5d, 1655, 3},
+	{0x1f5f, 1658, 3},
+	{0x1f60, 1661, 2},
+	{0x1f61, 1663, 2},
+	{0x1f62, 1665, 3},
+	{0x1f63, 1668, 3},
+	{0x1f64, 1671, 3},
+	{0x1f65, 1674, 3},
+	{0x1f66, 1677, 3},
+	{0x1f67, 1680, 3},
+	{0x1f68, 1683, 2},
+	{0x1f69, 1685, 2},
+	{0x1f6a, 1687, 3},
+	{0x1f6b, 1690, 3},
+	{0x1f6c, 1693, 3},
+	{0x1f6d, 1696, 3},
+	{0x1f6e, 1699, 3},
+	{0x1f6f, 1702, 3},
+	{0x1f70, 1705, 2},
+	{0x1f71, 557, 2},
+	{0x1f72, 1707, 2},
+	{0x1f73, 559, 2},
+	{0x1f74, 1709, 2},
+	{0x1f75, 561, 2},
+	{0x1f76, 1711, 2},
+	{0x1f77, 563, 2},
+	{0x1f78, 1713, 2},
+	{0x1f79, 572, 2},
+	{0x1f7a, 1715, 2},
+	{0x1f7b, 574, 2},
+	{0x1f7c, 1717, 2},
+	{0x1f7d, 576, 2},
+	{0x1f80, 1719, 3},
+	{0x1f81, 1722, 3},
+	{0x1f82, 1725, 4},
+	{0x1f83, 1729, 4},
+	{0x1f84, 1733, 4},
+	{0x1f85, 1737, 4},
+	{0x1f86, 1741, 4},
+	{0x1f87, 1745, 4},
+	{0x1f88, 1749, 3},
+	{0x1f89, 1752, 3},
+	{0x1f8a, 1755, 4},
+	{0x1f8b, 1759, 4},
+	{0x1f8c, 1763, 4},
+	{0x1f8d, 1767, 4},
+	{0x1f8e, 1771, 4},
+	{0x1f8f, 1775, 4},
+	{0x1f90, 1779, 3},
+	{0x1f91, 1782, 3},
+	{0x1f92, 1785, 4},
+	{0x1f93, 1789, 4},
+	{0x1f94, 1793, 4},
+	{0x1f95, 1797, 4},
+	{0x1f96, 1801, 4},
+	{0x1f97, 1805, 4},
+	{0x1f98, 1809, 3},
+	{0x1f99, 1812, 3},
+	{0x1f9a, 1815, 4},
+	{0x1f9b, 1819, 4},
+	{0x1f9c, 1823, 4},
+	{0x1f9d, 1827, 4},
+	{0x1f9e, 1831, 4},
+	{0x1f9f, 1835, 4},
+	{0x1fa0, 1839, 3},
+	{0x1fa1, 1842, 3},
+	{0x1fa2, 1845, 4},
+	{0x1fa3, 1849, 4},
+	{0x1fa4, 1853, 4},
+	{0x1fa5, 1857, 4},
+	{0x1fa6, 1861, 4},
+	{0x1fa7, 1865, 4},
+	{0x1fa8, 1869, 3},
+	{0x1fa9, 1872, 3},
+	{0x1faa, 1875, 4},
+	{0x1fab, 1879, 4},
+	{0x1fac, 1883, 4},
+	{0x1fad, 1887, 4},
+	{0x1fae, 1891, 4},
+	{0x1faf, 1895, 4},
+	{0x1fb0, 1899, 2},
+	{0x1fb1, 1901, 2},
+	{0x1fb2, 1903, 3},
+	{0x1fb3, 1906, 2},
+	{0x1fb4, 1908, 3},
+	{0x1fb6, 1911, 2},
+	{0x1fb7, 1913, 3},
+	{0x1fb8, 1916, 2},
+	{0x1fb9, 1918, 2},
+	{0x1fba, 1920, 2},
+	{0x1fbb, 535, 2},
+	{0x1fbc, 1922, 2},
+	{0x1fbe, 1924, 1},
+	{0x1fc1, 1925, 2},
+	{0x1fc2, 1927, 3},
+	{0x1fc3, 1930, 2},
+	{0x1fc4, 1932, 3},
+	{0x1fc6, 1935, 2},
+	{0x1fc7, 1937, 3},
+	{0x1fc8, 1940, 2},
+	{0x1fc9, 538, 2},
+	{0x1fca, 1942, 2},
+	{0x1fcb, 540, 2},
+	{0x1fcc, 1944, 2},
+	{0x1fcd, 1946, 2},
+	{0x1fce, 1948, 2},
+	{0x1fcf, 1950, 2},
+	{0x1fd0, 1952, 2},
+	{0x1fd1, 1954, 2},
+	{0x1fd2, 1956, 3},
+	{0x1fd3, 550, 3},
+	{0x1fd6, 1959, 2},
+	{0x1fd7, 1961, 3},
+	{0x1fd8, 1964, 2},
+	{0x1fd9, 1966, 2},
+	{0x1fda, 1968, 2},
+	{0x1fdb, 542, 2},
+	{0x1fdd, 1970, 2},
+	{0x1fde, 1972, 2},
+	{0x1fdf, 1974, 2},
+	{0x1fe0, 1976, 2},
+	{0x1fe1, 1978, 2},
+	{0x1fe2, 1980, 3},
+	{0x1fe3, 565, 3},
+	{0x1fe4, 1983, 2},
+	{0x1fe5, 1985, 2},
+	{0x1fe6, 1987, 2},
+	{0x1fe7, 1989, 3},
+	{0x1fe8, 1992, 2},
+	{0x1fe9, 1994, 2},
+	{0x1fea, 1996, 2},
+	{0x1feb, 546, 2},
+	{0x1fec, 1998, 2},
+	{0x1fed, 2000, 2},
+	{0x1fee, 533, 2},
+	{0x1fef, 2002, 1},
+	{0x1ff2, 2003, 3},
+	{0x1ff3, 2006, 2},
+	{0x1ff4, 2008, 3},
+	{0x1ff6, 2011, 2},
+	{0x1ff7, 2013, 3},
+	{0x1ff8, 2016, 2},
+	{0x1ff9, 544, 2},
+	{0x1ffa, 2018, 2},
+	{0x1ffb, 548, 2},
+	{0x1ffc, 2020, 2},
+	{0x1ffd, 2022, 1},
+	{0x2000, 2023, 1},
+	{0x2001, 2024, 1},
+	{0x2126, 2025, 1},
+	{0x212a, 2026, 1},
+	{0x212b, 10, 2},
+	{0x219a, 2027, 2},
+	{0x219b, 2029, 2},
+	{0x21ae, 2031, 2},
+	{0x21cd, 2033, 2},
+	{0x21ce, 2035, 2},
+	{0x21cf, 2037, 2},
+	{0x2204, 2039, 2},
+	{0x2209, 2041, 2},
+	{0x220c, 2043, 2},
+	{0x2224, 2045, 2},
+	{0x2226, 2047, 2},
+	{0x2241, 2049, 2},
+	{0x2244, 2051, 2},
+	{0x2247, 2053, 2},
+	{0x2249, 2055, 2},
+	{0x2260, 2057, 2},
+	{0x2262, 2059, 2},
+	{0x226d, 2061, 2},
+	{0x226e, 2063, 2},
+	{0x226f, 2065, 2},
+	{0x2270, 2067, 2},
+	{0x2271, 2069, 2},
+	{0x2274, 2071, 2},
+	{0x2275, 2073, 2},
+	{0x2278, 2075, 2},
+	{0x2279, 2077, 2},
+	{0x2280, 2079, 2},
+	{0x2281, 2081, 2},
+	{0x2284, 2083, 2},
+	{0x2285, 2085, 2},
+	{0x2288, 2087, 2},
+	{0x2289, 2089, 2},
+	{0x22ac, 2091, 2},
+	{0x22ad, 2093, 2},
+	{0x22ae, 2095, 2},
+	{0x22af, 2097, 2},
+	{0x22e0, 2099, 2},
+	{0x22e1, 2101, 2},
+	{0x22e2, 2103, 2},
+	{0x22e3, 2105, 2},
+	{0x22ea, 2107, 2},
+	{0x22eb, 2109, 2},
+	{0x22ec, 2111, 2},
+	{0x22ed, 2113, 2},
+	{0x2329, 2115, 1},
+	{0x232a, 2116, 1},
+	{0x2adc, 2117, 2},
+	{0x304c, 2119, 2},
+	{0x304e, 2121, 2},
+	{0x3050, 2123, 2},
+	{0x3052, 2125, 2},
+	{0x3054, 2127, 2},
+	{0x3056, 2129, 2},
+	{0x3058, 2131, 2},
+	{0x305a, 2133, 2},
+	{0x305c, 2135, 2},
+	{0x305e, 2137, 2},
+	{0x3060, 2139, 2},
+	{0x3062, 2141, 2},
+	{0x3065, 2143, 2},
+	{0x3067, 2145, 2},
+	{0x3069, 2147, 2},
+	{0x3070, 2149, 2},
+	{0x3071, 2151, 2},
+	{0x3073, 2153, 2},
+	{0x3074, 2155, 2},
+	{0x3076, 2157, 2},
+	{0x3077, 2159, 2},
+	{0x3079, 2161, 2},
+	{0x307a, 2163, 2},
+	{0x307c, 2165, 2},
+	{0x307d, 2167, 2},
+	{0x3094, 2169, 2},
+	{0x309e, 2171, 2},
+	{0x30ac, 2173, 2},
+	{0x30ae, 2175, 2},
+	{0x30b0, 2177, 2},
+	{0x30b2, 2179, 2},
+	{0x30b4, 2181, 2},
+	{0x30b6, 2183, 2},
+	{0x30b8, 2185, 2},
+	{0x30ba, 2187, 2},
+	{0x30bc, 2189, 2},
+	{0x30be, 2191, 2},
+	{0x30c0, 2193, 2},
+	{0x30c2, 2195, 2},
+	{0x30c5, 2197, 2},
+	{0x30c7, 2199, 2},
+	{0x30c9, 2201, 2},
+	{0x30d0, 2203, 2},
+	{0x30d1, 2205, 2},
+	{0x30d3, 2207, 2},
+	{0x30d4, 2209, 2},
+	{0x30d6, 2211, 2},
+	{0x30d7, 2213, 2},
+	{0x30d9, 2215, 2},
+	{0x30da, 2217, 2},
+	{0x30dc, 2219, 2},
+	{0x30dd, 2221, 2},
+	{0x30f4, 2223, 2},
+	{0x30f7, 2225, 2},
+	{0x30f8, 2227, 2},
+	{0x30f9, 2229, 2},
+	{0x30fa, 2231, 2},
+	{0x30fe, 2233, 2},
+	{0xf900, 2235, 1},
+	{0xf901, 2236, 1},
+	{0xf902, 2237, 1},
+	{0xf903, 2238, 1},
+	{0xf904, 2239, 1},
+	{0xf905, 2240, 1},
+	{0xf906, 2241, 1},
+	{0xf907, 2242, 1},
+	{0xf908, 2242, 1},
+	{0xf909, 2243, 1},
+	{0xf90a, 2244, 1},
+	{0xf90b, 2245, 1},
+	{0xf90c, 2246, 1},
+	{0xf90d, 2247, 1},
+	{0xf90e, 2248, 1},
+	{0xf90f, 2249, 1},
+	{0xf910, 2250, 1},
+	{0xf911, 2251, 1},
+	{0xf912, 2252, 1},
+	{0xf913, 2253, 1},
+	{0xf914, 2254, 1},
+	{0xf915, 2255, 1},
+	{0xf916, 2256, 1},
+	{0xf917, 2257, 1},
+	{0xf918, 2258, 1},
+	{0xf919, 2259, 1},
+	{0xf91a, 2260, 1},
+	{0xf91b, 2261, 1},
+	{0xf91c, 2262, 1},
+	{0xf91d, 2263, 1},
+	{0xf91e, 2264, 1},
+	{0xf91f, 2265, 1},
+	{0xf920, 2266, 1},
+	{0xf921, 2267, 1},
+	{0xf922, 2268, 1},
+	{0xf923, 2269, 1},
+	{0xf924, 2270, 1},
+	{0xf925, 2271, 1},
+	{0xf926, 2272, 1},
+	{0xf927, 2273, 1},
+	{0xf928, 2274, 1},
+	{0xf929, 2275, 1},
+	{0xf92a, 2276, 1},
+	{0xf92b, 2277, 1},
+	{0xf92c, 2278, 1},
+	{0xf92d, 2279, 1},
+	{0xf92e, 2280, 1},
+	{0xf92f, 2281, 1},
+	{0xf930, 2282, 1},
+	{0xf931, 2283, 1},
+	{0xf932, 2284, 1},
+	{0xf933, 2285, 1},
+	{0xf934, 2286, 1},
+	{0xf935, 2287, 1},
+	{0xf936, 2288, 1},
+	{0xf937, 2289, 1},
+	{0xf938, 2290, 1},
+	{0xf939, 2291, 1},
+	{0xf93a, 2292, 1},
+	{0xf93b, 2293, 1},
+	{0xf93c, 2294, 1},
+	{0xf93d, 2295, 1},
+	{0xf93e, 2296, 1},
+	{0xf93f, 2297, 1},
+	{0xf940, 2298, 1},
+	{0xf941, 2299, 1},
+	{0xf942, 2300, 1},
+	{0xf943, 2301, 1},
+	{0xf944, 2302, 1},
+	{0xf945, 2303, 1},
+	{0xf946, 2304, 1},
+	{0xf947, 2305, 1},
+	{0xf948, 2306, 1},
+	{0xf949, 2307, 1},
+	{0xf94a, 2308, 1},
+	{0xf94b, 2309, 1},
+	{0xf94c, 2310, 1},
+	{0xf94d, 2311, 1},
+	{0xf94e, 2312, 1},
+	{0xf94f, 2313, 1},
+	{0xf950, 2314, 1},
+	{0xf951, 2315, 1},
+	{0xf952, 2316, 1},
+	{0xf953, 2317, 1},
+	{0xf954, 2318, 1},
+	{0xf955, 2319, 1},
+	{0xf956, 2320, 1},
+	{0xf957, 2321, 1},
+	{0xf958, 2322, 1},
+	{0xf959, 2323, 1},
+	{0xf95a, 2324, 1},
+	{0xf95b, 2325, 1},
+	{0xf95c, 2254, 1},
+	{0xf95d, 2326, 1},
+	{0xf95e, 2327, 1},
+	{0xf95f, 2328, 1},
+	{0xf960, 2329, 1},
+	{0xf961, 2330, 1},
+	{0xf962, 2331, 1},
+	{0xf963, 2332, 1},
+	{0xf964, 2333, 1},
+	{0xf965, 2334, 1},
+	{0xf966, 2335, 1},
+	{0xf967, 2336, 1},
+	{0xf968, 2337, 1},
+	{0xf969, 2338, 1},
+	{0xf96a, 2339, 1},
+	{0xf96b, 2340, 1},
+	{0xf96c, 2341, 1},
+	{0xf96d, 2342, 1},
+	{0xf96e, 2343, 1},
+	{0xf96f, 2344, 1},
+	{0xf970, 2345, 1},
+	{0xf971, 2346, 1},
+	{0xf972, 2347, 1},
+	{0xf973, 2348, 1},
+	{0xf974, 2349, 1},
+	{0xf975, 2350, 1},
+	{0xf976, 2351, 1},
+	{0xf977, 2352, 1},
+	{0xf978, 2353, 1},
+	{0xf979, 2354, 1},
+	{0xf97a, 2355, 1},
+	{0xf97b, 2356, 1},
+	{0xf97c, 2357, 1},
+	{0xf97d, 2358, 1},
+	{0xf97e, 2359, 1},
+	{0xf97f, 2360, 1},
+	{0xf980, 2361, 1},
+	{0xf981, 2362, 1},
+	{0xf982, 2363, 1},
+	{0xf983, 2364, 1},
+	{0xf984, 2365, 1},
+	{0xf985, 2366, 1},
+	{0xf986, 2367, 1},
+	{0xf987, 2368, 1},
+	{0xf988, 2369, 1},
+	{0xf989, 2370, 1},
+	{0xf98a, 2371, 1},
+	{0xf98b, 2372, 1},
+	{0xf98c, 2373, 1},
+	{0xf98d, 2374, 1},
+	{0xf98e, 2375, 1},
+	{0xf98f, 2376, 1},
+	{0xf990, 2377, 1},
+	{0xf991, 2378, 1},
+	{0xf992, 2379, 1},
+	{0xf993, 2380, 1},
+	{0xf994, 2381, 1},
+	{0xf995, 2382, 1},
+	{0xf996, 2383, 1},
+	{0xf997, 2384, 1},
+	{0xf998, 2385, 1},
+	{0xf999, 2386, 1},
+	{0xf99a, 2387, 1},
+	{0xf99b, 2388, 1},
+	{0xf99c, 2389, 1},
+	{0xf99d, 2390, 1},
+	{0xf99e, 2391, 1},
+	{0xf99f, 2392, 1},
+	{0xf9a0, 2393, 1},
+	{0xf9a1, 2344, 1},
+	{0xf9a2, 2394, 1},
+	{0xf9a3, 2395, 1},
+	{0xf9a4, 2396, 1},
+	{0xf9a5, 2397, 1},
+	{0xf9a6, 2398, 1},
+	{0xf9a7, 2399, 1},
+	{0xf9a8, 2400, 1},
+	{0xf9a9, 2401, 1},
+	{0xf9aa, 2328, 1},
+	{0xf9ab, 2402, 1},
+	{0xf9ac, 2403, 1},
+	{0xf9ad, 2404, 1},
+	{0xf9ae, 2405, 1},
+	{0xf9af, 2406, 1},
+	{0xf9b0, 2407, 1},
+	{0xf9b1, 2408, 1},
+	{0xf9b2, 2409, 1},
+	{0xf9b3, 2410, 1},
+	{0xf9b4, 2411, 1},
+	{0xf9b5, 2412, 1},
+	{0xf9b6, 2413, 1},
+	{0xf9b7, 2414, 1},
+	{0xf9b8, 2415, 1},
+	{0xf9b9, 2416, 1},
+	{0xf9ba, 2417, 1},
+	{0xf9bb, 2418, 1},
+	{0xf9bc, 2419, 1},
+	{0xf9bd, 2420, 1},
+	{0xf9be, 2421, 1},
+	{0xf9bf, 2254, 1},
+	{0xf9c0, 2422, 1},
+	{0xf9c1, 2423, 1},
+	{0xf9c2, 2424, 1},
+	{0xf9c3, 2425, 1},
+	{0xf9c4, 2426, 1},
+	{0xf9c5, 2427, 1},
+	{0xf9c6, 2428, 1},
+	{0xf9c7, 2429, 1},
+	{0xf9c8, 2430, 1},
+	{0xf9c9, 2431, 1},
+	{0xf9ca, 2432, 1},
+	{0xf9cb, 2433, 1},
+	{0xf9cc, 2434, 1},
+	{0xf9cd, 2435, 1},
+	{0xf9ce, 2436, 1},
+	{0xf9cf, 2437, 1},
+	{0xf9d0, 2438, 1},
+	{0xf9d1, 2439, 1},
+	{0xf9d2, 2440, 1},
+	{0xf9d3, 2441, 1},
+	{0xf9d4, 2442, 1},
+	{0xf9d5, 2443, 1},
+	{0xf9d6, 2444, 1},
+	{0xf9d7, 2445, 1},
+	{0xf9d8, 2446, 1},
+	{0xf9d9, 2447, 1},
+	{0xf9da, 2448, 1},
+	{0xf9db, 2330, 1},
+	{0xf9dc, 2449, 1},
+	{0xf9dd, 2450, 1},
+	{0xf9de, 2451, 1},
+	{0xf9df, 2452, 1},
+	{0xf9e0, 2453, 1},
+	{0xf9e1, 2454, 1},
+	{0xf9e2, 2455, 1},
+	{0xf9e3, 2456, 1},
+	{0xf9e4, 2457, 1},
+	{0xf9e5, 2458, 1},
+	{0xf9e6, 2459, 1},
+	{0xf9e7, 2460, 1},
+	{0xf9e8, 2461, 1},
+	{0xf9e9, 2462, 1},
+	{0xf9ea, 2463, 1},
+	{0xf9eb, 2464, 1},
+	{0xf9ec, 2465, 1},
+	{0xf9ed, 2466, 1},
+	{0xf9ee, 2467, 1},
+	{0xf9ef, 2468, 1},
+	{0xf9f0, 2469, 1},
+	{0xf9f1, 2470, 1},
+	{0xf9f2, 2471, 1},
+	{0xf9f3, 2472, 1},
+	{0xf9f4, 2473, 1},
+	{0xf9f5, 2474, 1},
+	{0xf9f6, 2475, 1},
+	{0xf9f7, 2476, 1},
+	{0xf9f8, 2477, 1},
+	{0xf9f9, 2478, 1},
+	{0xf9fa, 2479, 1},
+	{0xf9fb, 2480, 1},
+	{0xf9fc, 2481, 1},
+	{0xf9fd, 2482, 1},
+	{0xf9fe, 2483, 1},
+	{0xf9ff, 2484, 1},
+	{0xfa00, 2485, 1},
+	{0xfa01, 2486, 1},
+	{0xfa02, 2487, 1},
+	{0xfa03, 2488, 1},
+	{0xfa04, 2489, 1},
+	{0xfa05, 2490, 1},
+	{0xfa06, 2491, 1},
+	{0xfa07, 2492, 1},
+	{0xfa08, 2493, 1},
+	{0xfa09, 2494, 1},
+	{0xfa0a, 2495, 1},
+	{0xfa0b, 2496, 1},
+	{0xfa0c, 2497, 1},
+	{0xfa0d, 2498, 1},
+	{0xfa10, 2499, 1},
+	{0xfa12, 2500, 1},
+	{0xfa15, 2501, 1},
+	{0xfa16, 2502, 1},
+	{0xfa17, 2503, 1},
+	{0xfa18, 2504, 1},
+	{0xfa19, 2505, 1},
+	{0xfa1a, 2506, 1},
+	{0xfa1b, 2507, 1},
+	{0xfa1c, 2508, 1},
+	{0xfa1d, 2509, 1},
+	{0xfa1e, 2510, 1},
+	{0xfa20, 2511, 1},
+	{0xfa22, 2512, 1},
+	{0xfa25, 2513, 1},
+	{0xfa26, 2514, 1},
+	{0xfa2a, 2515, 1},
+	{0xfa2b, 2516, 1},
+	{0xfa2c, 2517, 1},
+	{0xfa2d, 2518, 1},
+	{0xfa2e, 2519, 1},
+	{0xfa2f, 2520, 1},
+	{0xfa30, 2521, 1},
+	{0xfa31, 2522, 1},
+	{0xfa32, 2523, 1},
+	{0xfa33, 2524, 1},
+	{0xfa34, 2525, 1},
+	{0xfa35, 2526, 1},
+	{0xfa36, 2527, 1},
+	{0xfa37, 2528, 1},
+	{0xfa38, 2529, 1},
+	{0xfa39, 2530, 1},
+	{0xfa3a, 2531, 1},
+	{0xfa3b, 2532, 1},
+	{0xfa3c, 2533, 1},
+	{0xfa3d, 2534, 1},
+	{0xfa3e, 2535, 1},
+	{0xfa3f, 2536, 1},
+	{0xfa40, 2537, 1},
+	{0xfa41, 2538, 1},
+	{0xfa42, 2539, 1},
+	{0xfa43, 2540, 1},
+	{0xfa44, 2541, 1},
+	{0xfa45, 2542, 1},
+	{0xfa46, 2543, 1},
+	{0xfa47, 2544, 1},
+	{0xfa48, 2545, 1},
+	{0xfa49, 2546, 1},
+	{0xfa4a, 2547, 1},
+	{0xfa4b, 2548, 1},
+	{0xfa4c, 2549, 1},
+	{0xfa4d, 2550, 1},
+	{0xfa4e, 2551, 1},
+	{0xfa4f, 2552, 1},
+	{0xfa50, 2553, 1},
+	{0xfa51, 2554, 1},
+	{0xfa52, 2555, 1},
+	{0xfa53, 2556, 1},
+	{0xfa54, 2557, 1},
+	{0xfa55, 2558, 1},
+	{0xfa56, 2559, 1},
+	{0xfa57, 2383, 1},
+	{0xfa58, 2560, 1},
+	{0xfa59, 2561, 1},
+	{0xfa5a, 2562, 1},
+	{0xfa5b, 2563, 1},
+	{0xfa5c, 2564, 1},
+	{0xfa5d, 2565, 1},
+	{0xfa5e, 2565, 1},
+	{0xfa5f, 2566, 1},
+	{0xfa60, 2567, 1},
+	{0xfa61, 2568, 1},
+	{0xfa62, 2569, 1},
+	{0xfa63, 2570, 1},
+	{0xfa64, 2571, 1},
+	{0xfa65, 2572, 1},
+	{0xfa66, 2573, 1},
+	{0xfa67, 2513, 1},
+	{0xfa68, 2574, 1},
+	{0xfa69, 2575, 1},
+	{0xfa6a, 2576, 1},
+	{0xfa6b, 2577, 1},
+	{0xfa6c, 2578, 1},
+	{0xfa6d, 2579, 1},
+	{0xfa70, 2580, 1},
+	{0xfa71, 2581, 1},
+	{0xfa72, 2582, 1},
+	{0xfa73, 2583, 1},
+	{0xfa74, 2584, 1},
+	{0xfa75, 2585, 1},
+	{0xfa76, 2586, 1},
+	{0xfa77, 2587, 1},
+	{0xfa78, 2527, 1},
+	{0xfa79, 2588, 1},
+	{0xfa7a, 2589, 1},
+	{0xfa7b, 2590, 1},
+	{0xfa7c, 2499, 1},
+	{0xfa7d, 2591, 1},
+	{0xfa7e, 2592, 1},
+	{0xfa7f, 2593, 1},
+	{0xfa80, 2594, 1},
+	{0xfa81, 2595, 1},
+	{0xfa82, 2596, 1},
+	{0xfa83, 2597, 1},
+	{0xfa84, 2598, 1},
+	{0xfa85, 2599, 1},
+	{0xfa86, 2600, 1},
+	{0xfa87, 2601, 1},
+	{0xfa88, 2602, 1},
+	{0xfa89, 2536, 1},
+	{0xfa8a, 2603, 1},
+	{0xfa8b, 2537, 1},
+	{0xfa8c, 2604, 1},
+	{0xfa8d, 2605, 1},
+	{0xfa8e, 2606, 1},
+	{0xfa8f, 2607, 1},
+	{0xfa90, 2608, 1},
+	{0xfa91, 2500, 1},
+	{0xfa92, 2275, 1},
+	{0xfa93, 2609, 1},
+	{0xfa94, 2610, 1},
+	{0xfa95, 2611, 1},
+	{0xfa96, 2345, 1},
+	{0xfa97, 2432, 1},
+	{0xfa98, 2612, 1},
+	{0xfa99, 2613, 1},
+	{0xfa9a, 2544, 1},
+	{0xfa9b, 2614, 1},
+	{0xfa9c, 2545, 1},
+	{0xfa9d, 2615, 1},
+	{0xfa9e, 2616, 1},
+	{0xfa9f, 2617, 1},
+	{0xfaa0, 2502, 1},
+	{0xfaa1, 2618, 1},
+	{0xfaa2, 2619, 1},
+	{0xfaa3, 2620, 1},
+	{0xfaa4, 2621, 1},
+	{0xfaa5, 2622, 1},
+	{0xfaa6, 2503, 1},
+	{0xfaa7, 2623, 1},
+	{0xfaa8, 2624, 1},
+	{0xfaa9, 2625, 1},
+	{0xfaaa, 2626, 1},
+	{0xfaab, 2627, 1},
+	{0xfaac, 2628, 1},
+	{0xfaad, 2559, 1},
+	{0xfaae, 2629, 1},
+	{0xfaaf, 2630, 1},
+	{0xfab0, 2383, 1},
+	{0xfab1, 2631, 1},
+	{0xfab2, 2563, 1},
+	{0xfab3, 2632, 1},
+	{0xfab4, 2633, 1},
+	{0xfab5, 2634, 1},
+	{0xfab6, 2635, 1},
+	{0xfab7, 2636, 1},
+	{0xfab8, 2568, 1},
+	{0xfab9, 2637, 1},
+	{0xfaba, 2512, 1},
+	{0xfabb, 2638, 1},
+	{0xfabc, 2569, 1},
+	{0xfabd, 2326, 1},
+	{0xfabe, 2639, 1},
+	{0xfabf, 2570, 1},
+	{0xfac0, 2640, 1},
+	{0xfac1, 2572, 1},
+	{0xfac2, 2641, 1},
+	{0xfac3, 2642, 1},
+	{0xfac4, 2643, 1},
+	{0xfac5, 2644, 1},
+	{0xfac6, 2645, 1},
+	{0xfac7, 2574, 1},
+	{0xfac8, 2508, 1},
+	{0xfac9, 2646, 1},
+	{0xfaca, 2575, 1},
+	{0xfacb, 2647, 1},
+	{0xfacc, 2576, 1},
+	{0xfacd, 2648, 1},
+	{0xface, 2242, 1},
+	{0xfacf, 2649, 1},
+	{0xfad0, 2650, 1},
+	{0xfad1, 2651, 1},
+	{0xfad2, 2652, 1},
+	{0xfad3, 2653, 1},
+	{0xfad4, 2654, 1},
+	{0xfad5, 2655, 1},
+	{0xfad6, 2656, 1},
+	{0xfad7, 2657, 1},
+	{0xfad8, 2658, 1},
+	{0xfad9, 2659, 1},
+	{0xfb1d, 2660, 2},
+	{0xfb1f, 2662, 2},
+	{0xfb2a, 2664, 2},
+	{0xfb2b, 2666, 2},
+	{0xfb2c, 2668, 3},
+	{0xfb2d, 2671, 3},
+	{0xfb2e, 2674, 2},
+	{0xfb2f, 2676, 2},
+	{0xfb30, 2678, 2},
+	{0xfb31, 2680, 2},
+	{0xfb32, 2682, 2},
+	{0xfb33, 2684, 2},
+	{0xfb34, 2686, 2},
+	{0xfb35, 2688, 2},
+	{0xfb36, 2690, 2},
+	{0xfb38, 2692, 2},
+	{0xfb39, 2694, 2},
+	{0xfb3a, 2696, 2},
+	{0xfb3b, 2698, 2},
+	{0xfb3c, 2700, 2},
+	{0xfb3e, 2702, 2},
+	{0xfb40, 2704, 2},
+	{0xfb41, 2706, 2},
+	{0xfb43, 2708, 2},
+	{0xfb44, 2710, 2},
+	{0xfb46, 2712, 2},
+	{0xfb47, 2714, 2},
+	{0xfb48, 2716, 2},
+	{0xfb49, 2718, 2},
+	{0xfb4a, 2720, 2},
+	{0xfb4b, 2722, 2},
+	{0xfb4c, 2724, 2},
+	{0xfb4d, 2726, 2},
+	{0xfb4e, 2728, 2},
+	{0x1109a, 2730, 2},
+	{0x1109c, 2732, 2},
+	{0x110ab, 2734, 2},
+	{0x1112e, 2736, 2},
+	{0x1112f, 2738, 2},
+	{0x1134b, 2740, 2},
+	{0x1134c, 2742, 2},
+	{0x114bb, 2744, 2},
+	{0x114bc, 2746, 2},
+	{0x114be, 2748, 2},
+	{0x115ba, 2750, 2},
+	{0x115bb, 2752, 2},
+	{0x11938, 2754, 2},
+	{0x1d15e, 2756, 2},
+	{0x1d15f, 2758, 2},
+	{0x1d160, 2760, 3},
+	{0x1d161, 2763, 3},
+	{0x1d162, 2766, 3},
+	{0x1d163, 2769, 3},
+	{0x1d164, 2772, 3},
+	{0x1d1bb, 2775, 2},
+	{0x1d1bc, 2777, 2},
+	{0x1d1bd, 2779, 3},
+	{0x1d1be, 2782, 3},
+	{0x1d1bf, 2785, 3},
+	{0x1d1c0, 2788, 3},
+	{0x2f800, 2791, 1},
+	{0x2f801, 2792, 1},
+	{0x2f802, 2793, 1},
+	{0x2f803, 2794, 1},
+	{0x2f804, 2795, 1},
+	{0x2f805, 2521, 1},
+	{0x2f806, 2796, 1},
+	{0x2f807, 2797, 1},
+	{0x2f808, 2798, 1},
+	{0x2f809, 2799, 1},
+	{0x2f80a, 2522, 1},
+	{0x2f80b, 2800, 1},
+	{0x2f80c, 2801, 1},
+	{0x2f80d, 2802, 1},
+	{0x2f80e, 2523, 1},
+	{0x2f80f, 2803, 1},
+	{0x2f810, 2804, 1},
+	{0x2f811, 2805, 1},
+	{0x2f812, 2806, 1},
+	{0x2f813, 2807, 1},
+	{0x2f814, 2808, 1},
+	{0x2f815, 2809, 1},
+	{0x2f816, 2810, 1},
+	{0x2f817, 2811, 1},
+	{0x2f818, 2812, 1},
+	{0x2f819, 2813, 1},
+	{0x2f81a, 2814, 1},
+	{0x2f81b, 2581, 1},
+	{0x2f81c, 2815, 1},
+	{0x2f81d, 2816, 1},
+	{0x2f81e, 2817, 1},
+	{0x2f81f, 2818, 1},
+	{0x2f820, 2819, 1},
+	{0x2f821, 2820, 1},
+	{0x2f822, 2821, 1},
+	{0x2f823, 2822, 1},
+	{0x2f824, 2823, 1},
+	{0x2f825, 2586, 1},
+	{0x2f826, 2524, 1},
+	{0x2f827, 2525, 1},
+	{0x2f828, 2587, 1},
+	{0x2f829, 2824, 1},
+	{0x2f82a, 2825, 1},
+	{0x2f82b, 2332, 1},
+	{0x2f82c, 2826, 1},
+	{0x2f82d, 2526, 1},
+	{0x2f82e, 2827, 1},
+	{0x2f82f, 2828, 1},
+	{0x2f830, 2829, 1},
+	{0x2f831, 2830, 1},
+	{0x2f832, 2830, 1},
+	{0x2f833, 2830, 1},
+	{0x2f834, 2831, 1},
+	{0x2f835, 2832, 1},
+	{0x2f836, 2833, 1},
+	{0x2f837, 2834, 1},
+	{0x2f838, 2835, 1},
+	{0x2f839, 2836, 1},
+	{0x2f83a, 2837, 1},
+	{0x2f83b, 2838, 1},
+	{0x2f83c, 2839, 1},
+	{0x2f83d, 2840, 1},
+	{0x2f83e, 2841, 1},
+	{0x2f83f, 2842, 1},
+	{0x2f840, 2843, 1},
+	{0x2f841, 2844, 1},
+	{0x2f842, 2845, 1},
+	{0x2f843, 2846, 1},
+	{0x2f844, 2847, 1},
+	{0x2f845, 2848, 1},
+	{0x2f846, 2848, 1},
+	{0x2f847, 2589, 1},
+	{0x2f848, 2849, 1},
+	{0x2f849, 2850, 1},
+	{0x2f84a, 2851, 1},
+	{0x2f84b, 2852, 1},
+	{0x2f84c, 2528, 1},
+	{0x2f84d, 2853, 1},
+	{0x2f84e, 2854, 1},
+	{0x2f84f, 2855, 1},
+	{0x2f850, 2485, 1},
+	{0x2f851, 2856, 1},
+	{0x2f852, 2857, 1},
+	{0x2f853, 2858, 1},
+	{0x2f854, 2859, 1},
+	{0x2f855, 2860, 1},
+	{0x2f856, 2861, 1},
+	{0x2f857, 2862, 1},
+	{0x2f858, 2863, 1},
+	{0x2f859, 2864, 1},
+	{0x2f85a, 2865, 1},
+	{0x2f85b, 2866, 1},
+	{0x2f85c, 2867, 1},
+	{0x2f85d, 2868, 1},
+	{0x2f85e, 2869, 1},
+	{0x2f85f, 2870, 1},
+	{0x2f860, 2871, 1},
+	{0x2f861, 2872, 1},
+	{0x2f862, 2873, 1},
+	{0x2f863, 2874, 1},
+	{0x2f864, 2875, 1},
+	{0x2f865, 2876, 1},
+	{0x2f866, 2877, 1},
+	{0x2f867, 2878, 1},
+	{0x2f868, 2879, 1},
+	{0x2f869, 2880, 1},
+	{0x2f86a, 2881, 1},
+	{0x2f86b, 2881, 1},
+	{0x2f86c, 2882, 1},
+	{0x2f86d, 2883, 1},
+	{0x2f86e, 2884, 1},
+	{0x2f86f, 2328, 1},
+	{0x2f870, 2885, 1},
+	{0x2f871, 2886, 1},
+	{0x2f872, 2887, 1},
+	{0x2f873, 2888, 1},
+	{0x2f874, 2889, 1},
+	{0x2f875, 2890, 1},
+	{0x2f876, 2891, 1},
+	{0x2f877, 2892, 1},
+	{0x2f878, 2533, 1},
+	{0x2f879, 2893, 1},
+	{0x2f87a, 2894, 1},
+	{0x2f87b, 2895, 1},
+	{0x2f87c, 2896, 1},
+	{0x2f87d, 2897, 1},
+	{0x2f87e, 2898, 1},
+	{0x2f87f, 2899, 1},
+	{0x2f880, 2900, 1},
+	{0x2f881, 2901, 1},
+	{0x2f882, 2902, 1},
+	{0x2f883, 2903, 1},
+	{0x2f884, 2904, 1},
+	{0x2f885, 2905, 1},
+	{0x2f886, 2906, 1},
+	{0x2f887, 2907, 1},
+	{0x2f888, 2908, 1},
+	{0x2f889, 2909, 1},
+	{0x2f88a, 2910, 1},
+	{0x2f88b, 2911, 1},
+	{0x2f88c, 2912, 1},
+	{0x2f88d, 2913, 1},
+	{0x2f88e, 2274, 1},
+	{0x2f88f, 2914, 1},
+	{0x2f890, 2915, 1},
+	{0x2f891, 2916, 1},
+	{0x2f892, 2916, 1},
+	{0x2f893, 2917, 1},
+	{0x2f894, 2918, 1},
+	{0x2f895, 2918, 1},
+	{0x2f896, 2919, 1},
+	{0x2f897, 2920, 1},
+	{0x2f898, 2921, 1},
+	{0x2f899, 2922, 1},
+	{0x2f89a, 2923, 1},
+	{0x2f89b, 2924, 1},
+	{0x2f89c, 2925, 1},
+	{0x2f89d, 2926, 1},
+	{0x2f89e, 2927, 1},
+	{0x2f89f, 2928, 1},
+	{0x2f8a0, 2929, 1},
+	{0x2f8a1, 2930, 1},
+	{0x2f8a2, 2931, 1},
+	{0x2f8a3, 2534, 1},
+	{0x2f8a4, 2932, 1},
+	{0x2f8a5, 2933, 1},
+	{0x2f8a6, 2934, 1},
+	{0x2f8a7, 2935, 1},
+	{0x2f8a8, 2601, 1},
+	{0x2f8a9, 2935, 1},
+	{0x2f8aa, 2936, 1},
+	{0x2f8ab, 2536, 1},
+	{0x2f8ac, 2937, 1},
+	{0x2f8ad, 2938, 1},
+	{0x2f8ae, 2939, 1},
+	{0x2f8af, 2940, 1},
+	{0x2f8b0, 2537, 1},
+	{0x2f8b1, 2247, 1},
+	{0x2f8b2, 2941, 1},
+	{0x2f8b3, 2942, 1},
+	{0x2f8b4, 2943, 1},
+	{0x2f8b5, 2944, 1},
+	{0x2f8b6, 2945, 1},
+	{0x2f8b7, 2946, 1},
+	{0x2f8b8, 2947, 1},
+	{0x2f8b9, 2948, 1},
+	{0x2f8ba, 2949, 1},
+	{0x2f8bb, 2950, 1},
+	{0x2f8bc, 2951, 1},
+	{0x2f8bd, 2952, 1},
+	{0x2f8be, 2953, 1},
+	{0x2f8bf, 2954, 1},
+	{0x2f8c0, 2955, 1},
+	{0x2f8c1, 2956, 1},
+	{0x2f8c2, 2957, 1},
+	{0x2f8c3, 2958, 1},
+	{0x2f8c4, 2959, 1},
+	{0x2f8c5, 2960, 1},
+	{0x2f8c6, 2961, 1},
+	{0x2f8c7, 2962, 1},
+	{0x2f8c8, 2538, 1},
+	{0x2f8c9, 2963, 1},
+	{0x2f8ca, 2964, 1},
+	{0x2f8cb, 2965, 1},
+	{0x2f8cc, 2966, 1},
+	{0x2f8cd, 2967, 1},
+	{0x2f8ce, 2968, 1},
+	{0x2f8cf, 2540, 1},
+	{0x2f8d0, 2969, 1},
+	{0x2f8d1, 2970, 1},
+	{0x2f8d2, 2971, 1},
+	{0x2f8d3, 2972, 1},
+	{0x2f8d4, 2973, 1},
+	{0x2f8d5, 2974, 1},
+	{0x2f8d6, 2975, 1},
+	{0x2f8d7, 2976, 1},
+	{0x2f8d8, 2275, 1},
+	{0x2f8d9, 2609, 1},
+	{0x2f8da, 2977, 1},
+	{0x2f8db, 2978, 1},
+	{0x2f8dc, 2979, 1},
+	{0x2f8dd, 2980, 1},
+	{0x2f8de, 2981, 1},
+	{0x2f8df, 2982, 1},
+	{0x2f8e0, 2983, 1},
+	{0x2f8e1, 2984, 1},
+	{0x2f8e2, 2541, 1},
+	{0x2f8e3, 2985, 1},
+	{0x2f8e4, 2986, 1},
+	{0x2f8e5, 2987, 1},
+	{0x2f8e6, 2988, 1},
+	{0x2f8e7, 2652, 1},
+	{0x2f8e8, 2989, 1},
+	{0x2f8e9, 2990, 1},
+	{0x2f8ea, 2991, 1},
+	{0x2f8eb, 2992, 1},
+	{0x2f8ec, 2993, 1},
+	{0x2f8ed, 2994, 1},
+	{0x2f8ee, 2995, 1},
+	{0x2f8ef, 2996, 1},
+	{0x2f8f0, 2997, 1},
+	{0x2f8f1, 2998, 1},
+	{0x2f8f2, 2999, 1},
+	{0x2f8f3, 3000, 1},
+	{0x2f8f4, 3001, 1},
+	{0x2f8f5, 2345, 1},
+	{0x2f8f6, 3002, 1},
+	{0x2f8f7, 3003, 1},
+	{0x2f8f8, 3004, 1},
+	{0x2f8f9, 3005, 1},
+	{0x2f8fa, 3006, 1},
+	{0x2f8fb, 3007, 1},
+	{0x2f8fc, 3008, 1},
+	{0x2f8fd, 3009, 1},
+	{0x2f8fe, 3010, 1},
+	{0x2f8ff, 3011, 1},
+	{0x2f900, 3012, 1},
+	{0x2f901, 2542, 1},
+	{0x2f902, 2432, 1},
+	{0x2f903, 3013, 1},
+	{0x2f904, 3014, 1},
+	{0x2f905, 3015, 1},
+	{0x2f906, 3016, 1},
+	{0x2f907, 3017, 1},
+	{0x2f908, 3018, 1},
+	{0x2f909, 3019, 1},
+	{0x2f90a, 3020, 1},
+	{0x2f90b, 2613, 1},
+	{0x2f90c, 3021, 1},
+	{0x2f90d, 3022, 1},
+	{0x2f90e, 3023, 1},
+	{0x2f90f, 3024, 1},
+	{0x2f910, 3025, 1},
+	{0x2f911, 3026, 1},
+	{0x2f912, 3027, 1},
+	{0x2f913, 3028, 1},
+	{0x2f914, 2614, 1},
+	{0x2f915, 3029, 1},
+	{0x2f916, 3030, 1},
+	{0x2f917, 3031, 1},
+	{0x2f918, 3032, 1},
+	{0x2f919, 3033, 1},
+	{0x2f91a, 3034, 1},
+	{0x2f91b, 3035, 1},
+	{0x2f91c, 3036, 1},
+	{0x2f91d, 3037, 1},
+	{0x2f91e, 3038, 1},
+	{0x2f91f, 3039, 1},
+	{0x2f920, 3040, 1},
+	{0x2f921, 2616, 1},
+	{0x2f922, 3041, 1},
+	{0x2f923, 3042, 1},
+	{0x2f924, 3043, 1},
+	{0x2f925, 3044, 1},
+	{0x2f926, 3045, 1},
+	{0x2f927, 3046, 1},
+	{0x2f928, 3047, 1},
+	{0x2f929, 3048, 1},
+	{0x2f92a, 3049, 1},
+	{0x2f92b, 3050, 1},
+	{0x2f92c, 3051, 1},
+	{0x2f92d, 3051, 1},
+	{0x2f92e, 3052, 1},
+	{0x2f92f, 3053, 1},
+	{0x2f930, 2618, 1},
+	{0x2f931, 3054, 1},
+	{0x2f932, 3055, 1},
+	{0x2f933, 3056, 1},
+	{0x2f934, 3057, 1},
+	{0x2f935, 3058, 1},
+	{0x2f936, 3059, 1},
+	{0x2f937, 3060, 1},
+	{0x2f938, 2331, 1},
+	{0x2f939, 3061, 1},
+	{0x2f93a, 3062, 1},
+	{0x2f93b, 3063, 1},
+	{0x2f93c, 3064, 1},
+	{0x2f93d, 3065, 1},
+	{0x2f93e, 3066, 1},
+	{0x2f93f, 3067, 1},
+	{0x2f940, 2624, 1},
+	{0x2f941, 3068, 1},
+	{0x2f942, 3069, 1},
+	{0x2f943, 3070, 1},
+	{0x2f944, 3071, 1},
+	{0x2f945, 3072, 1},
+	{0x2f946, 3073, 1},
+	{0x2f947, 3073, 1},
+	{0x2f948, 2625, 1},
+	{0x2f949, 2654, 1},
+	{0x2f94a, 3074, 1},
+	{0x2f94b, 3075, 1},
+	{0x2f94c, 3076, 1},
+	{0x2f94d, 3077, 1},
+	{0x2f94e, 3078, 1},
+	{0x2f94f, 2293, 1},
+	{0x2f950, 2627, 1},
+	{0x2f951, 3079, 1},
+	{0x2f952, 3080, 1},
+	{0x2f953, 2553, 1},
+	{0x2f954, 3081, 1},
+	{0x2f955, 3082, 1},
+	{0x2f956, 2507, 1},
+	{0x2f957, 3083, 1},
+	{0x2f958, 3084, 1},
+	{0x2f959, 2557, 1},
+	{0x2f95a, 3085, 1},
+	{0x2f95b, 3086, 1},
+	{0x2f95c, 3087, 1},
+	{0x2f95d, 3088, 1},
+	{0x2f95e, 3088, 1},
+	{0x2f95f, 3089, 1},
+	{0x2f960, 3090, 1},
+	{0x2f961, 3091, 1},
+	{0x2f962, 3092, 1},
+	{0x2f963, 3093, 1},
+	{0x2f964, 3094, 1},
+	{0x2f965, 3095, 1},
+	{0x2f966, 3096, 1},
+	{0x2f967, 3097, 1},
+	{0x2f968, 3098, 1},
+	{0x2f969, 3099, 1},
+	{0x2f96a, 3100, 1},
+	{0x2f96b, 3101, 1},
+	{0x2f96c, 3102, 1},
+	{0x2f96d, 3103, 1},
+	{0x2f96e, 3104, 1},
+	{0x2f96f, 3105, 1},
+	{0x2f970, 3106, 1},
+	{0x2f971, 3107, 1},
+	{0x2f972, 3108, 1},
+	{0x2f973, 3109, 1},
+	{0x2f974, 3110, 1},
+	{0x2f975, 3111, 1},
+	{0x2f976, 3112, 1},
+	{0x2f977, 3113, 1},
+	{0x2f978, 3114, 1},
+	{0x2f979, 3115, 1},
+	{0x2f97a, 2563, 1},
+	{0x2f97b, 3116, 1},
+	{0x2f97c, 3117, 1},
+	{0x2f97d, 3118, 1},
+	{0x2f97e, 3119, 1},
+	{0x2f97f, 3120, 1},
+	{0x2f980, 3121, 1},
+	{0x2f981, 3122, 1},
+	{0x2f982, 3123, 1},
+	{0x2f983, 3124, 1},
+	{0x2f984, 3125, 1},
+	{0x2f985, 3126, 1},
+	{0x2f986, 3127, 1},
+	{0x2f987, 3128, 1},
+	{0x2f988, 3129, 1},
+	{0x2f989, 3130, 1},
+	{0x2f98a, 3131, 1},
+	{0x2f98b, 2917, 1},
+	{0x2f98c, 3132, 1},
+	{0x2f98d, 3133, 1},
+	{0x2f98e, 3134, 1},
+	{0x2f98f, 3135, 1},
+	{0x2f990, 3136, 1},
+	{0x2f991, 3137, 1},
+	{0x2f992, 3138, 1},
+	{0x2f993, 3139, 1},
+	{0x2f994, 3140, 1},
+	{0x2f995, 3141, 1},
+	{0x2f996, 3142, 1},
+	{0x2f997, 3143, 1},
+	{0x2f998, 2349, 1},
+	{0x2f999, 3144, 1},
+	{0x2f99a, 3145, 1},
+	{0x2f99b, 3146, 1},
+	{0x2f99c, 3147, 1},
+	{0x2f99d, 3148, 1},
+	{0x2f99e, 3149, 1},
+	{0x2f99f, 2566, 1},
+	{0x2f9a0, 3150, 1},
+	{0x2f9a1, 3151, 1},
+	{0x2f9a2, 3152, 1},
+	{0x2f9a3, 3153, 1},
+	{0x2f9a4, 3154, 1},
+	{0x2f9a5, 3155, 1},
+	{0x2f9a6, 3156, 1},
+	{0x2f9a7, 3157, 1},
+	{0x2f9a8, 3158, 1},
+	{0x2f9a9, 3159, 1},
+	{0x2f9aa, 3160, 1},
+	{0x2f9ab, 3161, 1},
+	{0x2f9ac, 3162, 1},
+	{0x2f9ad, 3163, 1},
+	{0x2f9ae, 3164, 1},
+	{0x2f9af, 3165, 1},
+	{0x2f9b0, 3166, 1},
+	{0x2f9b1, 3167, 1},
+	{0x2f9b2, 3168, 1},
+	{0x2f9b3, 3169, 1},
+	{0x2f9b4, 2288, 1},
+	{0x2f9b5, 3170, 1},
+	{0x2f9b6, 3171, 1},
+	{0x2f9b7, 3172, 1},
+	{0x2f9b8, 3173, 1},
+	{0x2f9b9, 3174, 1},
+	{0x2f9ba, 3175, 1},
+	{0x2f9bb, 2634, 1},
+	{0x2f9bc, 3176, 1},
+	{0x2f9bd, 3177, 1},
+	{0x2f9be, 3178, 1},
+	{0x2f9bf, 3179, 1},
+	{0x2f9c0, 3180, 1},
+	{0x2f9c1, 3181, 1},
+	{0x2f9c2, 3182, 1},
+	{0x2f9c3, 3183, 1},
+	{0x2f9c4, 3184, 1},
+	{0x2f9c5, 3185, 1},
+	{0x2f9c6, 3186, 1},
+	{0x2f9c7, 3187, 1},
+	{0x2f9c8, 3188, 1},
+	{0x2f9c9, 3189, 1},
+	{0x2f9ca, 3190, 1},
+	{0x2f9cb, 3191, 1},
+	{0x2f9cc, 3192, 1},
+	{0x2f9cd, 3193, 1},
+	{0x2f9ce, 3194, 1},
+	{0x2f9cf, 3195, 1},
+	{0x2f9d0, 2639, 1},
+	{0x2f9d1, 2640, 1},
+	{0x2f9d2, 3196, 1},
+	{0x2f9d3, 3197, 1},
+	{0x2f9d4, 3198, 1},
+	{0x2f9d5, 3199, 1},
+	{0x2f9d6, 3200, 1},
+	{0x2f9d7, 3201, 1},
+	{0x2f9d8, 3202, 1},
+	{0x2f9d9, 3203, 1},
+	{0x2f9da, 3204, 1},
+	{0x2f9db, 3205, 1},
+	{0x2f9dc, 3206, 1},
+	{0x2f9dd, 3207, 1},
+	{0x2f9de, 3208, 1},
+	{0x2f9df, 2641, 1},
+	{0x2f9e0, 3209, 1},
+	{0x2f9e1, 3210, 1},
+	{0x2f9e2, 3211, 1},
+	{0x2f9e3, 3212, 1},
+	{0x2f9e4, 3213, 1},
+	{0x2f9e5, 3214, 1},
+	{0x2f9e6, 3215, 1},
+	{0x2f9e7, 3216, 1},
+	{0x2f9e8, 3217, 1},
+	{0x2f9e9, 3218, 1},
+	{0x2f9ea, 3219, 1},
+	{0x2f9eb, 3220, 1},
+	{0x2f9ec, 3221, 1},
+	{0x2f9ed, 3222, 1},
+	{0x2f9ee, 3223, 1},
+	{0x2f9ef, 3224, 1},
+	{0x2f9f0, 3225, 1},
+	{0x2f9f1, 3226, 1},
+	{0x2f9f2, 3227, 1},
+	{0x2f9f3, 3228, 1},
+	{0x2f9f4, 3229, 1},
+	{0x2f9f5, 3230, 1},
+	{0x2f9f6, 3231, 1},
+	{0x2f9f7, 3232, 1},
+	{0x2f9f8, 3233, 1},
+	{0x2f9f9, 3234, 1},
+	{0x2f9fa, 3235, 1},
+	{0x2f9fb, 3236, 1},
+	{0x2f9fc, 3237, 1},
+	{0x2f9fd, 3238, 1},
+	{0x2f9fe, 2647, 1},
+	{0x2f9ff, 2647, 1},
+	{0x2fa00, 3239, 1},
+	{0x2fa01, 3240, 1},
+	{0x2fa02, 3241, 1},
+	{0x2fa03, 3242, 1},
+	{0x2fa04, 3243, 1},
+	{0x2fa05, 3244, 1},
+	{0x2fa06, 3245, 1},
+	{0x2fa07, 3246, 1},
+	{0x2fa08, 3247, 1},
+	{0x2fa09, 3248, 1},
+	{0x2fa0a, 2648, 1},
+	{0x2fa0b, 3249, 1},
+	{0x2fa0c, 3250, 1},
+	{0x2fa0d, 3251, 1},
+	{0x2fa0e, 3252, 1},
+	{0x2fa0f, 3253, 1},
+	{0x2fa10, 3254, 1},
+	{0x2fa11, 3255, 1},
+	{0x2fa12, 3256, 1},
+	{0x2fa13, 3257, 1},
+	{0x2fa14, 3258, 1},
+	{0x2fa15, 3259, 1},
+	{0x2fa16, 3260, 1},
+	{0x2fa17, 3261, 1},
+	{0x2fa18, 3262, 1},
+	{0x2fa19, 3263, 1},
+	{0x2fa1a, 3264, 1},
+	{0x2fa1b, 3265, 1},
+	{0x2fa1c, 3266, 1},
+	{0x2fa1d, 3267, 1},
+};
+static const uint32_t fold_values[] = {
+	0x61, 0x62, 0x63, 0x64, 0x65, 0x66, 0x67, 0x68, 0x69, 0x6a,
+	0x6b, 0x6c, 0x6d, 0x6e, 0x6f, 0x70, 0x71, 0x72, 0x73, 0x74,
+	0x75, 0x76, 0x77, 0x78, 0x79, 0x7a, 0x3bc, 0xe0, 0xe1, 0xe2,
+	0xe3, 0xe4, 0xe5, 0xe6, 0xe7, 0xe8, 0xe9, 0xea, 0xeb, 0xec,
+	0xed, 0xee, 0xef, 0xf0, 0xf1, 0xf2, 0xf3, 0xf4, 0xf5, 0xf6,
+	0xf8, 0xf9, 0xfa, 0xfb, 0xfc, 0xfd, 0xfe, 0x73, 0x73, 0x101,
+	0x103, 0x105, 0x107, 0x109, 0x10b, 0x10d, 0x10f, 0x111, 0x113, 0x115,
+	0x117, 0x119, 0x11b, 0x11d, 0x11f, 0x121, 0x123, 0x125, 0x127, 0x129,
+	0x12b, 0x12d, 0x12f, 0x69, 0x307, 0x133, 0x135, 0x137, 0x13a, 0x13c,
+	0x13e, 0x140, 0x142, 0x144, 0x146, 0x148, 0x2bc, 0x6e, 0x14b, 0x14d,
+	0x14f, 0x151, 0x153, 0x155, 0x157, 0x159, 0x15b, 0x15d, 0x15f, 0x161,
+	0x163, 0x165, 0x167, 0x169, 0x16b, 0x16d, 0x16f, 0x171, 0x173, 0x175,
+	0x177, 0xff, 0x17a, 0x17c, 0x17e, 0x253, 0x183, 0x185, 0x254, 0x188,
+	0x256, 0x257, 0x18c, 0x1dd, 0x259, 0x25b, 0x192, 0x260, 0x263, 0x269,
+	0x268, 0x199, 0x26f, 0x272, 0x275, 0x1a1, 0x1a3, 0x1a5, 0x280, 0x1a8,
+	0x283, 0x1ad, 0x288, 0x1b0, 0x28a, 0x28b, 0x1b4, 0x1b6, 0x292, 0x1b9,
+	0x1bd, 0x1c6, 0x1c9, 0x1cc, 0x1ce, 0x1d0, 0x1d2, 0x1d4, 0x1d6, 0x1d8,
+	0x1da, 0x1dc, 0x1df, 0x1e1, 0x1e3, 0x1e5, 0x1e7, 0x1e9, 0x1eb, 0x1ed,
+	0x1ef, 0x6a, 0x30c, 0x1f3, 0x1f5, 0x195, 0x1bf, 0x1f9, 0x1fb, 0x1fd,
+	0x1ff, 0x201, 0x203, 0x205, 0x207, 0x209, 0x20b, 0x20d, 0x20f, 0x211,
+	0x213, 0x215, 0x217, 0x219, 0x21b, 0x21d, 0x21f, 0x19e, 0x223, 0x225,
+	0x227, 0x229, 0x22b, 0x22d, 0x22f, 0x231, 0x233, 0x2c65, 0x23c, 0x19a,
+	0x2c66, 0x242, 0x180, 0x289, 0x28c, 0x247, 0x249, 0x24b, 0x24d, 0x24f,
+	0x3b9, 0x371, 0x373, 0x377, 0x3f3, 0x3ac, 0x3ad, 0x3ae, 0x3af, 0x3cc,
+	0x3cd, 0x3ce, 0x3b9, 0x308, 0x301, 0x3b1, 0x3b2, 0x3b3, 0x3b4, 0x3b5,
+	0x3b6, 0x3b7, 0x3b8, 0x3ba, 0x3bb, 0x3bd, 0x3be, 0x3bf, 0x3c0, 0x3c1,
+	0x3c3, 0x3c4, 0x3c5, 0x3c6, 0x3c7, 0x3c8, 0x3c9, 0x3ca, 0x3cb, 0x3c5,
+	0x308, 0x301, 0x3d7, 0x3d9, 0x3db, 0x3dd, 0x3df, 0x3e1, 0x3e3, 0x3e5,
+	0x3e7, 0x3e9, 0x3eb, 0x3ed, 0x3ef, 0x3f8, 0x3f2, 0x3fb, 0x37b, 0x37c,
+	0x37d, 0x450, 0x451, 0x452, 0x453, 0x454, 0x455, 0x456, 0x457, 0x458,
+	0x459, 0x45a, 0x45b, 0x45c, 0x45d, 0x45e, 0x45f, 0x430, 0x431, 0x432,
+	0x433, 0x434, 0x435, 0x436, 0x437, 0x438, 0x439, 0x43a, 0x43b, 0x43c,
+	0x43d, 0x43e, 0x43f, 0x440, 0x441, 0x442, 0x443, 0x444, 0x445, 0x446,
+	0x447, 0x448, 0x449, 0x44a, 0x44b, 0x44c, 0x44d, 0x44e, 0x44f, 0x461,
+	0x463, 0x465, 0x467, 0x469, 0x46b, 0x46d, 0x46f, 0x471, 0x473, 0x475,
+	0x477, 0x479, 0x47b, 0x47d, 0x47f, 0x481, 0x48b, 0x48d, 0x48f, 0x491,
+	0x493, 0x495, 0x497, 0x499, 0x49b, 0x49d, 0x49f, 0x4a1, 0x4a3, 0x4a5,
+	0x4a7, 0x4a9, 0x4ab, 0x4ad, 0x4af, 0x4b1, 0x4b3, 0x4b5, 0x4b7, 0x4b9,
+	0x4bb, 0x4bd, 0x4bf, 0x4cf, 0x4c2, 0x4c4, 0x4c6, 0x4c8, 0x4ca, 0x4cc,
+	0x4ce, 0x4d1, 0x4d3, 0x4d5, 0x4d7, 0x4d9, 0x4db, 0x4dd, 0x4df, 0x4e1,
+	0x4e3, 0x4e5, 0x4e7, 0x4e9, 0x4eb, 0x4ed, 0x4ef, 0x4f1, 0x4f3, 0x4f5,
+	0x4f7, 0x4f9, 0x4fb, 0x4fd, 0x4ff, 0x501, 0x503, 0x505, 0x507, 0x509,
+	0x50b, 0x50d, 0x50f, 0x511, 0x513, 0x515, 0x517, 0x519, 0x51b, 0x51d,
+	0x51f, 0x521, 0x523, 0x525, 0x527, 0x529, 0x52b, 0x52d, 0x52f, 0x561,
+	0x562, 0x563, 0x564, 0x565, 0x566, 0x567, 0x568, 0x569, 0x56a, 0x56b,
+	0x56c, 0x56d, 0x56e, 0x56f, 0x570, 0x571, 0x572, 0x573, 0x574, 0x575,
+	0x576, 0x577, 0x578, 0x579, 0x57a, 0x57b, 0x57c, 0x57d, 0x57e, 0x57f,
+	0x580, 0x581, 0x582, 0x583, 0x584, 0x585, 0x586, 0x565, 0x582, 0x2d00,
+	0x2d01, 0x2d02, 0x2d03, 0x2d04, 0x2d05, 0x2d06, 0x2d07, 0x2d08, 0x2d09, 0x2d0a,
+	0x2d0b, 0x2d0c, 0x2d0d, 0x2d0e, 0x2d0f, 0x2d10, 0x2d11, 0x2d12, 0x2d13, 0x2d14,
+	0x2d15, 0x2d16, 0x2d17, 0x2d18, 0x2d19, 0x2d1a, 0x2d1b, 0x2d1c, 0x2d1d, 0x2d1e,
+	0x2d1f, 0x2d20, 0x2d21, 0x2d22, 0x2d23, 0x2d24, 0x2d25, 0x2d27, 0x2d2d, 0x13f0,
+	0x13f1, 0x13f2, 0x13f3, 0x13f4, 0x13f5, 0xa64b, 0x10d0, 0x10d1, 0x10d2, 0x10d3,
+	0x10d4, 0x10d5, 0x10d6, 0x10d7, 0x10d8, 0x10d9, 0x10da, 0x10db, 0x10dc, 0x10dd,
+	0x10de, 0x10df, 0x10e0, 0x10e1, 0x10e2, 0x10e3, 0x10e4, 0x10e5, 0x10e6, 0x10e7,
+	0x10e8, 0x10e9, 0x10ea, 0x10eb, 0x10ec, 0x10ed, 0x10ee, 0x10ef, 0x10f0, 0x10f1,
+	0x10f2, 0x10f3, 0x10f4, 0x10f5, 0x10f6, 0x10f7, 0x10f8, 0x10f9, 0x10fa, 0x10fd,
+	0x10fe, 0x10ff, 0x1e01, 0x1e03, 0x1e05, 0x1e07, 0x1e09, 0x1e0b, 0x1e0d, 0x1e0f,
+	0x1e11, 0x1e13, 0x1e15, 0x1e17, 0x1e19, 0x1e1b, 0x1e1d, 0x1e1f, 0x1e21, 0x1e23,
+	0x1e25, 0x1e27, 0x1e29, 0x1e2b, 0x1e2d, 0x1e2f, 0x1e31, 0x1e33, 0x1e35, 0x1e37,
+	0x1e39, 0x1e3b, 0x1e3d, 0x1e3f, 0x1e41, 0x1e43, 0x1e45, 0x1e47, 0x1e49, 0x1e4b,
+	0x1e4d, 0x1e4f, 0x1e51, 0x1e53, 0x1e55, 0x1e57, 0x1e59, 0x1e5b, 0x1e5d, 0x1e5f,
+	0x1e61, 0x1e63, 0x1e65, 0x1e67, 0x1e69, 0x1e6b, 0x1e6d, 0x1e6f, 0x1e71, 0x1e73,
+	0x1e75, 0x1e77, 0x1e79, 0x1e7b, 0x1e7d, 0x1e7f, 0x1e81, 0x1e83, 0x1e85, 0x1e87,
+	0x1e89, 0x1e8b, 0x1e8d, 0x1e8f, 0x1e91, 0x1e93, 0x1e95, 0x68, 0x331, 0x74,
+	0x308, 0x77, 0x30a, 0x79, 0x30a, 0x61, 0x2be, 0x1ea1, 0x1ea3, 0x1ea5,
+	0x1ea7, 0x1ea9, 0x1eab, 0x1ead, 0x1eaf, 0x1eb1, 0x1eb3, 0x1eb5, 0x1eb7, 0x1eb9,
+	0x1ebb, 0x1ebd, 0x1ebf, 0x1ec1, 0x1ec3, 0x1ec5, 0x1ec7, 0x1ec9, 0x1ecb, 0x1ecd,
+	0x1ecf, 0x1ed1, 0x1ed3, 0x1ed5, 0x1ed7, 0x1ed9, 0x1edb, 0x1edd, 0x1edf, 0x1ee1,
+	0x1ee3, 0x1ee5, 0x1ee7, 0x1ee9, 0x1eeb, 0x1eed, 0x1eef, 0x1ef1, 0x1ef3, 0x1ef5,
+	0x1ef7, 0x1ef9, 0x1efb, 0x1efd, 0x1eff, 0x1f00, 0x1f01, 0x1f02, 0x1f03, 0x1f04,
+	0x1f05, 0x1f06, 0x1f07, 0x1f10, 0x1f11, 0x1f12, 0x1f13, 0x1f14, 0x1f15, 0x1f20,
+	0x1f21, 0x1f22, 0x1f23, 0x1f24, 0x1f25, 0x1f26, 0x1f27, 0x1f30, 0x1f31, 0x1f32,
+	0x1f33, 0x1f34, 0x1f35, 0x1f36, 0x1f37, 0x1f40, 0x1f41, 0x1f42, 0x1f43, 0x1f44,
+	0x1f45, 0x3c5, 0x313, 0x3c5, 0x313, 0x300, 0x3c5, 0x313, 0x301, 0x3c5,
+	0x313, 0x342, 0x1f51, 0x1f53, 0x1f55, 0x1f57, 0x1f60, 0x1f61, 0x1f62, 0x1f63,
+	0x1f64, 0x1f65, 0x1f66, 0x1f67, 0x1f00, 0x3b9, 0x1f01, 0x3b9, 0x1f02, 0x3b9,
+	0x1f03, 0x3b9, 0x1f04, 0x3b9, 0x1f05, 0x3b9, 0x1f06, 0x3b9, 0x1f07, 0x3b9,
+	0x1f20, 0x3b9, 0x1f21, 0x3b9, 0x1f22, 0x3b9, 0x1f23, 0x3b9, 0x1f24, 0x3b9,
+	0x1f25, 0x3b9, 0x1f26, 0x3b9, 0x1f27, 0x3b9, 0x1f60, 0x3b9, 0x1f61, 0x3b9,
+	0x1f62, 0x3b9, 0x1f63, 0x3b9, 0x1f64, 0x3b9, 0x1f65, 0x3b9, 0x1f66, 0x3b9,
+	0x1f67, 0x3b9, 0x1f70, 0x3b9, 0x3b1, 0x3b9, 0x3ac, 0x3b9, 0x3b1, 0x342,
+	0x3b1, 0x342, 0x3b9, 0x1fb0, 0x1fb1, 0x1f70, 0x1f71, 0x1f74, 0x3b9, 0x3b7,
+	0x3b9, 0x3ae, 0x3b9, 0x3b7, 0x342, 0x3b7, 0x342, 0x3b9, 0x1f72, 0x1f73,
+	0x1f74, 0x1f75, 0x3b9, 0x308, 0x300, 0x3b9, 0x342, 0x3b9, 0x308, 0x342,
+	0x1fd0, 0x1fd1, 0x1f76, 0x1f77, 0x3c5, 0x308, 0x300, 0x3c1, 0x313, 0x3c5,
+	0x342, 0x3c5, 0x308, 0x342, 0x1fe0, 0x1fe1, 0x1f7a, 0x1f7b, 0x1fe5, 0x1f7c,
+	0x3b9, 0x3c9, 0x3b9, 0x3ce, 0x3b9, 0x3c9, 0x342, 0x3c9, 0x342, 0x3b9,
+	0x1f78, 0x1f79, 0x1f7c, 0x1f7d, 0x214e, 0x2170, 0x2171, 0x2172, 0x2173, 0x2174,
+	0x2175, 0x2176, 0x2177, 0x2178, 0x2179, 0x217a, 0x217b, 0x217c, 0x217d, 0x217e,
+	0x217f, 0x2184, 0x24d0, 0x24d1, 0x24d2, 0x24d3, 0x24d4, 0x24d5, 0x24d6, 0x24d7,
+	0x24d8, 0x24d9, 0x24da, 0x24db, 0x24dc, 0x24dd, 0x24de, 0x24df, 0x24e0, 0x24e1,
+	0x24e2, 0x24e3, 0x24e4, 0x24e5, 0x24e6, 0x24e7, 0x24e8, 0x24e9, 0x2c30, 0x2c31,
+	0x2c32, 0x2c33, 0x2c34, 0x2c35, 0x2c36, 0x2c37, 0x2c38, 0x2c39, 0x2c3a, 0x2c3b,
+	0x2c3c, 0x2c3d, 0x2c3e, 0x2c3f, 0x2c40, 0x2c41, 0x2c42, 0x2c43, 0x2c44, 0x2c45,
+	0x2c46, 0x2c47, 0x2c48, 0x2c49, 0x2c4a, 0x2c4b, 0x2c4c, 0x2c4d, 0x2c4e, 0x2c4f,
+	0x2c50, 0x2c51, 0x2c52, 0x2c53, 0x2c54, 0x2c55, 0x2c56, 0x2c57, 0x2c58, 0x2c59,
+	0x2c5a, 0x2c5b, 0x2c5c, 0x2c5d, 0x2c5e, 0x2c5f, 0x2c61, 0x26b, 0x1d7d, 0x27d,
+	0x2c68, 0x2c6a, 0x2c6c, 0x251, 0x271, 0x250, 0x252, 0x2c73, 0x2c76, 0x23f,
+	0x240, 0x2c81, 0x2c83, 0x2c85, 0x2c87, 0x2c89, 0x2c8b, 0x2c8d, 0x2c8f, 0x2c91,
+	0x2c93, 0x2c95, 0x2c97, 0x2c99, 0x2c9b, 0x2c9d, 0x2c9f, 0x2ca1, 0x2ca3, 0x2ca5,
+	0x2ca7, 0x2ca9, 0x2cab, 0x2cad, 0x2caf, 0x2cb1, 0x2cb3, 0x2cb5, 0x2cb7, 0x2cb9,
+	0x2cbb, 0x2cbd, 0x2cbf, 0x2cc1, 0x2cc3, 0x2cc5, 0x2cc7, 0x2cc9, 0x2ccb, 0x2ccd,
+	0x2ccf, 0x2cd1, 0x2cd3, 0x2cd5, 0x2cd7, 0x2cd9, 0x2cdb, 0x2cdd, 0x2cdf, 0x2ce1,
+	0x2ce3, 0x2cec, 0x2cee, 0x2cf3, 0xa641, 0xa643, 0xa645, 0xa647, 0xa649, 0xa64d,
+	0xa64f, 0xa651, 0xa653, 0xa655, 0xa657, 0xa659, 0xa65b, 0xa65d, 0xa65f, 0xa661,
+	0xa663, 0xa665, 0xa667, 0xa669, 0xa66b, 0xa66d, 0xa681, 0xa683, 0xa685, 0xa687,
+	0xa689, 0xa68b, 0xa68d, 0xa68f, 0xa691, 0xa693, 0xa695, 0xa697, 0xa699, 0xa69b,
+	0xa723, 0xa725, 0xa727, 0xa729, 0xa72b, 0xa72d, 0xa72f, 0xa733, 0xa735, 0xa737,
+	0xa739, 0xa73b, 0xa73d, 0xa73f, 0xa741, 0xa743, 0xa745, 0xa747, 0xa749, 0xa74b,
+	0xa74d, 0xa74f, 0xa751, 0xa753, 0xa755, 0xa757, 0xa759, 0xa75b, 0xa75d, 0xa75f,
+	0xa761, 0xa763, 0xa765, 0xa767, 0xa769, 0xa76b, 0xa76d, 0xa76f, 0xa77a, 0xa77c,
+	0x1d79, 0xa77f, 0xa781, 0xa783, 0xa785, 0xa787, 0xa78c, 0x265, 0xa791, 0xa793,
+	0xa797, 0xa799, 0xa79b, 0xa79d, 0xa79f, 0xa7a1, 0xa7a3, 0xa7a5, 0xa7a7, 0xa7a9,
+	0x266, 0x25c, 0x261, 0x26c, 0x26a, 0x29e, 0x287, 0x29d, 0xab53, 0xa7b5,
+	0xa7b7, 0xa7b9, 0xa7bb, 0xa7bd, 0xa7bf, 0xa7c1, 0xa7c3, 0xa794, 0x282, 0x1d8e,
+	0xa7c8, 0xa7ca, 0xa7d1, 0xa7d7, 0xa7d9, 0xa7f6, 0x13a0, 0x13a1, 0x13a2, 0x13a3,
+	0x13a4, 0x13a5, 0x13a6, 0x13a7, 0x13a8, 0x13a9, 0x13aa, 0x13ab, 0x13ac, 0x13ad,
+	0x13ae, 0x13af, 0x13b0, 0x13b1, 0x13b2, 0x13b3, 0x13b4, 0x13b5, 0x13b6, 0x13b7,
+	0x13b8, 0x13b9, 0x13ba, 0x13bb, 0x13bc, 0x13bd, 0x13be, 0x13bf, 0x13c0, 0x13c1,
+	0x13c2, 0x13c3, 0x13c4, 0x13c5, 0x13c6, 0x13c7, 0x13c8, 0x13c9, 0x13ca, 0x13cb,
+	0x13cc, 0x13cd, 0x13ce, 0x13cf, 0x13d0, 0x13d1, 0x13d2, 0x13d3, 0x13d4, 0x13d5,
+	0x13d6, 0x13d7, 0x13d8, 0x13d9, 0x13da, 0x13db, 0x13dc, 0x13dd, 0x13de, 0x13df,
+	0x13e0, 0x13e1, 0x13e2, 0x13e3, 0x13e4, 0x13e5, 0x13e6, 0x13e7, 0x13e8, 0x13e9,
+	0x13ea, 0x13eb, 0x13ec, 0x13ed, 0x13ee, 0x13ef, 0x66, 0x66, 0x66, 0x69,
+	0x66, 0x6c, 0x66, 0x66, 0x69, 0x66, 0x66, 0x6c, 0x73, 0x74,
+	0x574, 0x576, 0x574, 0x565, 0x574, 0x56b, 0x57e, 0x576, 0x574, 0x56d,
+	0xff41, 0xff42, 0xff43, 0xff44, 0xff45, 0xff46, 0xff47, 0xff48, 0xff49, 0xff4a,
+	0xff4b, 0xff4c, 0xff4d, 0xff4e, 0xff4f, 0xff50, 0xff51, 0xff52, 0xff53, 0xff54,
+	0xff55, 0xff56, 0xff57, 0xff58, 0xff59, 0xff5a, 0x10428, 0x10429, 0x1042a, 0x1042b,
+	0x1042c, 0x1042d, 0x1042e, 0x1042f, 0x10430, 0x10431, 0x10432, 0x10433, 0x10434, 0x10435,
+	0x10436, 0x10437, 0x10438, 0x10439, 0x1043a, 0x1043b, 0x1043c, 0x1043d, 0x1043e, 0x1043f,
+	0x10440, 0x10441, 0x10442, 0x10443, 0x10444, 0x10445, 0x10446, 0x10447, 0x10448, 0x10449,
+	0x1044a, 0x1044b, 0x1044c, 0x1044d, 0x1044e, 0x1044f, 0x104d8, 0x104d9, 0x104da, 0x104db,
+	0x104dc, 0x104dd, 0x104de, 0x104df, 0x104e0, 0x104e1, 0x104e2, 0x104e3, 0x104e4, 0x104e5,
+	0x104e6, 0x104e7, 0x104e8, 0x104e9, 0x104ea, 0x104eb, 0x104ec, 0x104ed, 0x104ee, 0x104ef,
+	0x104f0, 0x104f1, 0x104f2, 0x104f3, 0x104f4, 0x104f5, 0x104f6, 0x104f7, 0x104f8, 0x104f9,
+	0x104fa, 0x104fb, 0x10597, 0x10598, 0x10599, 0x1059a, 0x1059b, 0x1059c, 0x1059d, 0x1059e,
+	0x1059f, 0x105a0, 0x105a1, 0x105a3, 0x105a4, 0x105a5, 0x105a6, 0x105a7, 0x105a8, 0x105a9,
+	0x105aa, 0x105ab, 0x105ac, 0x105ad, 0x105ae, 0x105af, 0x105b0, 0x105b1, 0x105b3, 0x105b4,
+	0x105b5, 0x105b6, 0x105b7, 0x105b8, 0x105b9, 0x105bb, 0x105bc, 0x10cc0, 0x10cc1, 0x10cc2,
+	0x10cc3, 0x10cc4, 0x10cc5, 0x10cc6, 0x10cc7, 0x10cc8, 0x10cc9, 0x10cca, 0x10ccb, 0x10ccc,
+	0x10ccd, 0x10cce, 0x10ccf, 0x10cd0, 0x10cd1, 0x10cd2, 0x10cd3, 0x10cd4, 0x10cd5, 0x10cd6,
+	0x10cd7, 0x10cd8, 0x10cd9, 0x10cda, 0x10cdb, 0x10cdc, 0x10cdd, 0x10cde, 0x10cdf, 0x10ce0,
+	0x10ce1, 0x10ce2, 0x10ce3, 0x10ce4, 0x10ce5, 0x10ce6, 0x10ce7, 0x10ce8, 0x10ce9, 0x10cea,
+	0x10ceb, 0x10cec, 0x10ced, 0x10cee, 0x10cef, 0x10cf0, 0x10cf1, 0x10cf2, 0x118c0, 0x118c1,
+	0x118c2, 0x118c3, 0x118c4, 0x118c5, 0x118c6, 0x118c7, 0x118c8, 0x118c9, 0x118ca, 0x118cb,
+	0x118cc, 0x118cd, 0x118ce, 0x118cf, 0x118d0, 0x118d1, 0x118d2, 0x118d3, 0x118d4, 0x118d5,
+	0x118d6, 0x118d7, 0x118d8, 0x118d9, 0x118da, 0x118db, 0x118dc, 0x118dd, 0x118de, 0x118df,
+	0x16e60, 0x16e61, 0x16e62, 0x16e63, 0x16e64, 0x16e65, 0x16e66, 0x16e67, 0x16e68, 0x16e69,
+	0x16e6a, 0x16e6b, 0x16e6c, 0x16e6d, 0x16e6e, 0x16e6f, 0x16e70, 0x16e71, 0x16e72, 0x16e73,
+	0x16e74, 0x16e75, 0x16e76, 0x16e77, 0x16e78, 0x16e79, 0x16e7a, 0x16e7b, 0x16e7c, 0x16e7d,
+	0x16e7e, 0x16e7f, 0x1e922, 0x1e923, 0x1e924, 0x1e925, 0x1e926, 0x1e927, 0x1e928, 0x1e929,
+	0x1e92a, 0x1e92b, 0x1e92c, 0x1e92d, 0x1e92e, 0x1e92f, 0x1e930, 0x1e931, 0x1e932, 0x1e933,
+	0x1e934, 0x1e935, 0x1e936, 0x1e937, 0x1e938, 0x1e939, 0x1e93a, 0x1e93b, 0x1e93c, 0x1e93d,
+	0x1e93e, 0x1e93f, 0x1e940, 0x1e941, 0x1e942, 0x1e943,
+};
+static const struct mapping fold_map[] = {
+	{0x41, 0, 1},
+	{0x42, 1, 1},
+	{0x43, 2, 1},
+	{0x44, 3, 1},
+	{0x45, 4, 1},
+	{0x46, 5, 1},
+	{0x47, 6, 1},
+	{0x48, 7, 1},
+	{0x49, 8, 1},
+	{0x4a, 9, 1},
+	{0x4b, 10, 1},
+	{0x4c, 11, 1},
+	{0x4d, 12, 1},
+	{0x4e, 13, 1},
+	{0x4f, 14, 1},
+	{0x50, 15, 1},
+	{0x51, 16, 1},
+	{0x52, 17, 1},
+	{0x53, 18, 1},
+	{0x54, 19, 1},
+	{0x55, 20, 1},
+	{0x56, 21, 1},
+	{0x57, 22, 1},
+	{0x58, 23, 1},
+	{0x59, 24, 1},
+	{0x5a, 25, 1},
+	{0xb5, 26, 1},
+	{0xc0, 27, 1},
+	{0xc1, 28, 1},
+	{0xc2, 29, 1},
+	{0xc3, 30, 1},
+	{0xc4, 31, 1},
+	{0xc5, 32, 1},
+	{0xc6, 33, 1},
+	{0xc7, 34, 1},
+	{0xc8, 35, 1},
+	{0xc9, 36, 1},
+	{0xca, 37, 1},
+	{0xcb, 38, 1},
+	{0xcc, 39, 1},
+	{0xcd, 40, 1},
+	{0xce, 41, 1},
+	{0xcf, 42, 1},
+	{0xd0, 43, 1},
+	{0xd1, 44, 1},
+	{0xd2, 45, 1},
+	{0xd3, 46, 1},
+	{0xd4, 47, 1},
+	{0xd5, 48, 1},
+	{0xd6, 49, 1},
+	{0xd8, 50, 1},
+	{0xd9, 51, 1},
+	{0xda, 52, 1},
+	{0xdb, 53, 1},
+	{0xdc, 54, 1},
+	{0xdd, 55, 1},
+	{0xde, 56, 1},
+	{0xdf, 57, 2},
+	{0x100, 59, 1},
+	{0x102, 60, 1},
+	{0x104, 61, 1},
+	{0x106, 62, 1},
+	{0x108, 63, 1},
+	{0x10a, 64, 1},
+	{0x10c, 65, 1},
+	{0x10e, 66, 1},
+	{0x110, 67, 1},
+	{0x112, 68, 1},
+	{0x114, 69, 1},
+	{0x116, 70, 1},
+	{0x118, 71, 1},
+	{0x11a, 72, 1},
+	{0x11c, 73, 1},
+	{0x11e, 74, 1},
+	{0x120, 75, 1},
+	{0x122, 76, 1},
+	{0x124, 77, 1},
+	{0x126, 78, 1},
+	{0x128, 79, 1},
+	{0x12a, 80, 1},
+	{0x12c, 81, 1},
+	{0x12e, 82, 1},
+	{0x130, 83, 2},
+	{0x132, 85, 1},
+	{0x134, 86, 1},
+	{0x136, 87, 1},
+	{0x139, 88, 1},
+	{0x13b, 89, 1},
+	{0x13d, 90, 1},
+	{0x13f, 91, 1},
+	{0x141, 92, 1},
+	{0x143, 93, 1},
+	{0x145, 94, 1},
+	{0x147, 95, 1},
+	{0x149, 96, 2},
+	{0x14a, 98, 1},
+	{0x14c, 99, 1},
+	{0x14e, 100, 1},
+	{0x150, 101, 1},
+	{0x152, 102, 1},
+	{0x154, 103, 1},
+	{0x156, 104, 1},
+	{0x158, 105, 1},
+	{0x15a, 106, 1},
+	{0x15c, 107, 1},
+	{0x15e, 108, 1},
+	{0x160, 109, 1},
+	{0x162, 110, 1},
+	{0x164, 111, 1},
+	{0x166, 112, 1},
+	{0x168, 113, 1},
+	{0x16a, 114, 1},
+	{0x16c, 115, 1},
+	{0x16e, 116, 1},
+	{0x170, 117, 1},
+	{0x172, 118, 1},
+	{0x174, 119, 1},
+	{0x176, 120, 1},
+	{0x178, 121, 1},
+	{0x179, 122, 1},
+	{0x17b, 123, 1},
+	{0x17d, 124, 1},
+	{0x17f, 18, 1},
+	{0x181, 125, 1},
+	{0x182, 126, 1},
+	{0x184, 127, 1},
+	{0x186, 128, 1},
+	{0x187, 129, 1},
+	{0x189, 130, 1},
+	{0x18a, 131, 1},
+	{0x18b, 132, 1},
+	{0x18e, 133, 1},
+	{0x18f, 134, 1},
+	{0x190, 135, 1},
+	{0x191, 136, 1},
+	{0x193, 137, 1},
+	{0x194, 138, 1},
+	{0x196, 139, 1},
+	{0x197, 140, 1},
+	{0x198, 141, 1},
+	{0x19c, 142, 1},
+	{0x19d, 143, 1},
+	{0x19f, 144, 1},
+	{0x1a0, 145, 1},
+	{0x1a2, 146, 1},
+	{0x1a4, 147, 1},
+	{0x1a6, 148, 1},
+	{0x1a7, 149, 1},
+	{0x1a9, 150, 1},
+	{0x1ac, 151, 1},
+	{0x1ae, 152, 1},
+	{0x1af, 153, 1},
+	{0x1b1, 154, 1},
+	{0x1b2, 155, 1},
+	{0x1b3, 156, 1},
+	{0x1b5, 157, 1},
+	{0x1b7, 158, 1},
+	{0x1b8, 159, 1},
+	{0x1bc, 160, 1},
+	{0x1c4, 161, 1},
+	{0x1c5, 161, 1},
+	{0x1c7, 162, 1},
+	{0x1c8, 162, 1},
+	{0x1ca, 163, 1},
+	{0x1cb, 163, 1},
+	{0x1cd, 164, 1},
+	{0x1cf, 165, 1},
+	{0x1d1, 166, 1},
+	{0x1d3, 167, 1},
+	{0x1d5, 168, 1},
+	{0x1d7, 169, 1},
+	{0x1d9, 170, 1},
+	{0x1db, 171, 1},
+	{0x1de, 172, 1},
+	{0x1e0, 173, 1},
+	{0x1e2, 174, 1},
+	{0x1e4, 175, 1},
+	{0x1e6, 176, 1},
+	{0x1e8, 177, 1},
+	{0x1ea, 178, 1},
+	{0x1ec, 179, 1},
+	{0x1ee, 180, 1},
+	{0x1f0, 181, 2},
+	{0x1f1, 183, 1},
+	{0x1f2, 183, 1},
+	{0x1f4, 184, 1},
+	{0x1f6, 185, 1},
+	{0x1f7, 186, 1},
+	{0x1f8, 187, 1},
+	{0x1fa, 188, 1},
+	{0x1fc, 189, 1},
+	{0x1fe, 190, 1},
+	{0x200, 191, 1},
+	{0x202, 192, 1},
+	{0x204, 193, 1},
+	{0x206, 194, 1},
+	{0x208, 195, 1},
+	{0x20a, 196, 1},
+	{0x20c, 197, 1},
+	{0x20e, 198, 1},
+	{0x210, 199, 1},
+	{0x212, 200, 1},
+	{0x214, 201, 1},
+	{0x216, 202, 1},
+	{0x218, 203, 1},
+	{0x21a, 204, 1},
+	{0x21c, 205, 1},
+	{0x21e, 206, 1},
+	{0x220, 207, 1},
+	{0x222, 208, 1},
+	{0x224, 209, 1},
+	{0x226, 210, 1},
+	{0x228, 211, 1},
+	{0x22a, 212, 1},
+	{0x22c, 213, 1},
+	{0x22e, 214, 1},
+	{0x230, 215, 1},
+	{0x232, 216, 1},
+	{0x23a, 217, 1},
+	{0x23b, 218, 1},
+	{0x23d, 219, 1},
+	{0x23e, 220, 1},
+	{0x241, 221, 1},
+	{0x243, 222, 1},
+	{0x244, 223, 1},
+	{0x245, 224, 1},
+	{0x246, 225, 1},
+	{0x248, 226, 1},
+	{0x24a, 227, 1},
+	{0x24c, 228, 1},
+	{0x24e, 229, 1},
+	{0x345, 230, 1},
+	{0x370, 231, 1},
+	{0x372, 232, 1},
+	{0x376, 233, 1},
+	{0x37f, 234, 1},
+	{0x386, 235, 1},
+	{0x388, 236, 1},
+	{0x389, 237, 1},
+	{0x38a, 238, 1},
+	{0x38c, 239, 1},
+	{0x38e, 240, 1},
+	{0x38f, 241, 1},
+	{0x390, 242, 3},
+	{0x391, 245, 1},
+	{0x392, 246, 1},
+	{0x393, 247, 1},
+	{0x394, 248, 1},
+	{0x395, 249, 1},
+	{0x396, 250, 1},
+	{0x397, 251, 1},
+	{0x398, 252, 1},
+	{0x399, 230, 1},
+	{0x39a, 253, 1},
+	{0x39b, 254, 1},
+	{0x39c, 26, 1},
+	{0x39d, 255, 1},
+	{0x39e, 256, 1},
+	{0x39f, 257, 1},
+	{0x3a0, 258, 1},
+	{0x3a1, 259, 1},
+	{0x3a3, 260, 1},
+	{0x3a4, 261, 1},
+	{0x3a5, 262, 1},
+	{0x3a6, 263, 1},
+	{0x3a7, 264, 1},
+	{0x3a8, 265, 1},
+	{0x3a9, 266, 1},
+	{0x3aa, 267, 1},
+	{0x3ab, 268, 1},
+	{0x3b0, 269, 3},
+	{0x3c2, 260, 1},
+	{0x3cf, 272, 1},
+	{0x3d0, 246, 1},
+	{0x3d1, 252, 1},
+	{0x3d5, 263, 1},
+	{0x3d6, 258, 1},
+	{0x3d8, 273, 1},
+	{0x3da, 274, 1},
+	{0x3dc, 275, 1},
+	{0x3de, 276, 1},
+	{0x3e0, 277, 1},
+	{0x3e2, 278, 1},
+	{0x3e4, 279, 1},
+	{0x3e6, 280, 1},
+	{0x3e8, 281, 1},
+	{0x3ea, 282, 1},
+	{0x3ec, 283, 1},
+	{0x3ee, 284, 1},
+	{0x3f0, 253, 1},
+	{0x3f1, 259, 1},
+	{0x3f4, 252, 1},
+	{0x3f5, 249, 1},
+	{0x3f7, 285, 1},
+	{0x3f9, 286, 1},
+	{0x3fa, 287, 1},
+	{0x3fd, 288, 1},
+	{0x3fe, 289, 1},
+	{0x3ff, 290, 1},
+	{0x400, 291, 1},
+	{0x401, 292, 1},
+	{0x402, 293, 1},
+	{0x403, 294, 1},
+	{0x404, 295, 1},
+	{0x405, 296, 1},
+	{0x406, 297, 1},
+	{0x407, 298, 1},
+	{0x408, 299, 1},
+	{0x409, 300, 1},
+	{0x40a, 301, 1},
+	{0x40b, 302, 1},
+	{0x40c, 303, 1},
+	{0x40d, 304, 1},
+	{0x40e, 305, 1},
+	{0x40f, 306, 1},
+	{0x410, 307, 1},
+	{0x411, 308, 1},
+	{0x412, 309, 1},
+	{0x413, 310, 1},
+	{0x414, 311, 1},
+	{0x415, 312, 1},
+	{0x416, 313, 1},
+	{0x417, 314, 1},
+	{0x418, 315, 1},
+	{0x419, 316, 1},
+	{0x41a, 317, 1},
+	{0x41b, 318, 1},
+	{0x41c, 319, 1},
+	{0x41d, 320, 1},
+	{0x41e, 321, 1},
+	{0x41f, 322, 1},
+	{0x420, 323, 1},
+	{0x421, 324, 1},
+	{0x422, 325, 1},
+	{0x423, 326, 1},
+	{0x424, 327, 1},
+	{0x425, 328, 1},
+	{0x426, 329, 1},
+	{0x427, 330, 1},
+	{0x428, 331, 1},
+	{0x429, 332, 1},
+	{0x42a, 333, 1},
+	{0x42b, 334, 1},
+	{0x42c, 335, 1},
+	{0x42d, 336, 1},
+	{0x42e, 337, 1},
+	{0x42f, 338, 1},
+	{0x460, 339, 1},
+	{0x462, 340, 1},
+	{0x464, 341, 1},
+	{0x466, 342, 1},
+	{0x468, 343, 1},
+	{0x46a, 344, 1},
+	{0x46c, 345, 1},
+	{0x46e, 346, 1},
+	{0x470, 347, 1},
+	{0x472, 348, 1},
+	{0x474, 349, 1},
+	{0x476, 350, 1},
+	{0x478, 351, 1},
+	{0x47a, 352, 1},
+	{0x47c, 353, 1},
+	{0x47e, 354, 1},
+	{0x480, 355, 1},
+	{0x48a, 356, 1},
+	{0x48c, 357, 1},
+	{0x48e, 358, 1},
+	{0x490, 359, 1},
+	{0x492, 360, 1},
+	{0x494, 361, 1},
+	{0x496, 362, 1},
+	{0x498, 363, 1},
+	{0x49a, 364, 1},
+	{0x49c, 365, 1},
+	{0x49e, 366, 1},
+	{0x4a0, 367, 1},
+	{0x4a2, 368, 1},
+	{0x4a4, 369, 1},
+	{0x4a6, 370, 1},
+	{0x4a8, 371, 1},
+	{0x4aa, 372, 1},
+	{0x4ac, 373, 1},
+	{0x4ae, 374, 1},
+	{0x4b0, 375, 1},
+	{0x4b2, 376, 1},
+	{0x4b4, 377, 1},
+	{0x4b6, 378, 1},
+	{0x4b8, 379, 1},
+	{0x4ba, 380, 1},
+	{0x4bc, 381, 1},
+	{0x4be, 382, 1},
+	{0x4c0, 383, 1},
+	{0x4c1, 384, 1},
+	{0x4c3, 385, 1},
+	{0x4c5, 386, 1},
+	{0x4c7, 387, 1},
+	{0x4c9, 388, 1},
+	{0x4cb, 389, 1},
+	{0x4cd, 390, 1},
+	{0x4d0, 391, 1},
+	{0x4d2, 392, 1},
+	{0x4d4, 393, 1},
+	{0x4d6, 394, 1},
+	{0x4d8, 395, 1},
+	{0x4da, 396, 1},
+	{0x4dc, 397, 1},
+	{0x4de, 398, 1},
+	{0x4e0, 399, 1},
+	{0x4e2, 400, 1},
+	{0x4e4, 401, 1},
+	{0x4e6, 402, 1},
+	{0x4e8, 403, 1},
+	{0x4ea, 404, 1},
+	{0x4ec, 405, 1},
+	{0x4ee, 406, 1},
+	{0x4f0, 407, 1},
+	{0x4f2, 408, 1},
+	{0x4f4, 409, 1},
+	{0x4f6, 410, 1},
+	{0x4f8, 411, 1},
+	{0x4fa, 412, 1},
+	{0x4fc, 413, 1},
+	{0x4fe, 414, 1},
+	{0x500, 415, 1},
+	{0x502, 416, 1},
+	{0x504, 417, 1},
+	{0x506, 418, 1},
+	{0x508, 419, 1},
+	{0x50a, 420, 1},
+	{0x50c, 421, 1},
+	{0x50e, 422, 1},
+	{0x510, 423, 1},
+	{0x512, 424, 1},
+	{0x514, 425, 1},
+	{0x516, 426, 1},
+	{0x518, 427, 1},
+	{0x51a, 428, 1},
+	{0x51c, 429, 1},
+	{0x51e, 430, 1},
+	{0x520, 431, 1},
+	{0x522, 432, 1},
+	{0x524, 433, 1},
+	{0x526, 434, 1},
+	{0x528, 435, 1},
+	{0x52a, 436, 1},
+	{0x52c, 437, 1},
+	{0x52e, 438, 1},
+	{0x531, 439, 1},
+	{0x532, 440, 1},
+	{0x533, 441, 1},
+	{0x534, 442, 1},
+	{0x535, 443, 1},
+	{0x536, 444, 1},
+	{0x537, 445, 1},
+	{0x538, 446, 1},
+	{0x539, 447, 1},
+	{0x53a, 448, 1},
+	{0x53b, 449, 1},
+	{0x53c, 450, 1},
+	{0x53d, 451, 1},
+	{0x53e, 452, 1},
+	{0x53f, 453, 1},
+	{0x540, 454, 1},
+	{0x541, 455, 1},
+	{0x542, 456, 1},
+	{0x543, 457, 1},
+	{0x544, 458, 1},
+	{0x545, 459, 1},
+	{0x546, 460, 1},
+	{0x547, 461, 1},
+	{0x548, 462, 1},
+	{0x549, 463, 1},
+	{0x54a, 464, 1},
+	{0x54b, 465, 1},
+	{0x54c, 466, 1},
+	{0x54d, 467, 1},
+	{0x54e, 468, 1},
+	{0x54f, 469, 1},
+	{0x550, 470, 1},
+	{0x551, 471, 1},
+	{0x552, 472, 1},
+	{0x553, 473, 1},
+	{0x554, 474, 1},
+	{0x555, 475, 1},
+	{0x556, 476, 1},
+	{0x587, 477, 2},
+	{0x10a0, 479, 1},
+	{0x10a1, 480, 1},
+	{0x10a2, 481, 1},
+	{0x10a3, 482, 1},
+	{0x10a4, 483, 1},
+	{0x10a5, 484, 1},
+	{0x10a6, 485, 1},
+	{0x10a7, 486, 1},
+	{0x10a8, 487, 1},
+	{0x10a9, 488, 1},
+	{0x10aa, 489, 1},
+	{0x10ab, 490, 1},
+	{0x10ac, 491, 1},
+	{0x10ad, 492, 1},
+	{0x10ae, 493, 1},
+	{0x10af, 494, 1},
+	{0x10b0, 495, 1},
+	{0x10b1, 496, 1},
+	{0x10b2, 497, 1},
+	{0x10b3, 498, 1},
+	{0x10b4, 499, 1},
+	{0x10b5, 500, 1},
+	{0x10b6, 501, 1},
+	{0x10b7, 502, 1},
+	{0x10b8, 503, 1},
+	{0x10b9, 504, 1},
+	{0x10ba, 505, 1},
+	{0x10bb, 506, 1},
+	{0x10bc, 507, 1},
+	{0x10bd, 508, 1},
+	{0x10be, 509, 1},
+	{0x10bf, 510, 1},
+	{0x10c0, 511, 1},
+	{0x10c1, 512, 1},
+	{0x10c2, 513, 1},
+	{0x10c3, 514, 1},
+	{0x10c4, 515, 1},
+	{0x10c5, 516, 1},
+	{0x10c7, 517, 1},
+	{0x10cd, 518, 1},
+	{0x13f8, 519, 1},
+	{0x13f9, 520, 1},
+	{0x13fa, 521, 1},
+	{0x13fb, 522, 1},
+	{0x13fc, 523, 1},
+	{0x13fd, 524, 1},
+	{0x1c80, 309, 1},
+	{0x1c81, 311, 1},
+	{0x1c82, 321, 1},
+	{0x1c83, 324, 1},
+	{0x1c84, 325, 1},
+	{0x1c85, 325, 1},
+	{0x1c86, 333, 1},
+	{0x1c87, 340, 1},
+	{0x1c88, 525, 1},
+	{0x1c90, 526, 1},
+	{0x1c91, 527, 1},
+	{0x1c92, 528, 1},
+	{0x1c93, 529, 1},
+	{0x1c94, 530, 1},
+	{0x1c95, 531, 1},
+	{0x1c96, 532, 1},
+	{0x1c97, 533, 1},
+	{0x1c98, 534, 1},
+	{0x1c99, 535, 1},
+	{0x1c9a, 536, 1},
+	{0x1c9b, 537, 1},
+	{0x1c9c, 538, 1},
+	{0x1c9d, 539, 1},
+	{0x1c9e, 540, 1},
+	{0x1c9f, 541, 1},
+	{0x1ca0, 542, 1},
+	{0x1ca1, 543, 1},
+	{0x1ca2, 544, 1},
+	{0x1ca3, 545, 1},
+	{0x1ca4, 546, 1},
+	{0x1ca5, 547, 1},
+	{0x1ca6, 548, 1},
+	{0x1ca7, 549, 1},
+	{0x1ca8, 550, 1},
+	{0x1ca9, 551, 1},
+	{0x1caa, 552, 1},
+	{0x1cab, 553, 1},
+	{0x1cac, 554, 1},
+	{0x1cad, 555, 1},
+	{0x1cae, 556, 1},
+	{0x1caf, 557, 1},
+	{0x1cb0, 558, 1},
+	{0x1cb1, 559, 1},
+	{0x1cb2, 560, 1},
+	{0x1cb3, 561, 1},
+	{0x1cb4, 562, 1},
+	{0x1cb5, 563, 1},
+	{0x1cb6, 564, 1},
+	{0x1cb7, 565, 1},
+	{0x1cb8, 566, 1},
+	{0x1cb9, 567, 1},
+	{0x1cba, 568, 1},
+	{0x1cbd, 569, 1},
+	{0x1cbe, 570, 1},
+	{0x1cbf, 571, 1},
+	{0x1e00, 572, 1},
+	{0x1e02, 573, 1},
+	{0x1e04, 574, 1},
+	{0x1e06, 575, 1},
+	{0x1e08, 576, 1},
+	{0x1e0a, 577, 1},
+	{0x1e0c, 578, 1},
+	{0x1e0e, 579, 1},
+	{0x1e10, 580, 1},
+	{0x1e12, 581, 1},
+	{0x1e14, 582, 1},
+	{0x1e16, 583, 1},
+	{0x1e18, 584, 1},
+	{0x1e1a, 585, 1},
+	{0x1e1c, 586, 1},
+	{0x1e1e, 587, 1},
+	{0x1e20, 588, 1},
+	{0x1e22, 589, 1},
+	{0x1e24, 590, 1},
+	{0x1e26, 591, 1},
+	{0x1e28, 592, 1},
+	{0x1e2a, 593, 1},
+	{0x1e2c, 594, 1},
+	{0x1e2e, 595, 1},
+	{0x1e30, 596, 1},
+	{0x1e32, 597, 1},
+	{0x1e34, 598, 1},
+	{0x1e36, 599, 1},
+	{0x1e38, 600, 1},
+	{0x1e3a, 601, 1},
+	{0x1e3c, 602, 1},
+	{0x1e3e, 603, 1},
+	{0x1e40, 604, 1},
+	{0x1e42, 605, 1},
+	{0x1e44, 606, 1},
+	{0x1e46, 607, 1},
+	{0x1e48, 608, 1},
+	{0x1e4a, 609, 1},
+	{0x1e4c, 610, 1},
+	{0x1e4e, 611, 1},
+	{0x1e50, 612, 1},
+	{0x1e52, 613, 1},
+	{0x1e54, 614, 1},
+	{0x1e56, 615, 1},
+	{0x1e58, 616, 1},
+	{0x1e5a, 617, 1},
+	{0x1e5c, 618, 1},
+	{0x1e5e, 619, 1},
+	{0x1e60, 620, 1},
+	{0x1e62, 621, 1},
+	{0x1e64, 622, 1},
+	{0x1e66, 623, 1},
+	{0x1e68, 624, 1},
+	{0x1e6a, 625, 1},
+	{0x1e6c, 626, 1},
+	{0x1e6e, 627, 1},
+	{0x1e70, 628, 1},
+	{0x1e72, 629, 1},
+	{0x1e74, 630, 1},
+	{0x1e76, 631, 1},
+	{0x1e78, 632, 1},
+	{0x1e7a, 633, 1},
+	{0x1e7c, 634, 1},
+	{0x1e7e, 635, 1},
+	{0x1e80, 636, 1},
+	{0x1e82, 637, 1},
+	{0x1e84, 638, 1},
+	{0x1e86, 639, 1},
+	{0x1e88, 640, 1},
+	{0x1e8a, 641, 1},
+	{0x1e8c, 642, 1},
+	{0x1e8e, 643, 1},
+	{0x1e90, 644, 1},
+	{0x1e92, 645, 1},
+	{0x1e94, 646, 1},
+	{0x1e96, 647, 2},
+	{0x1e97, 649, 2},
+	{0x1e98, 651, 2},
+	{0x1e99, 653, 2},
+	{0x1e9a, 655, 2},
+	{0x1e9b, 620, 1},
+	{0x1e9e, 57, 2},
+	{0x1ea0, 657, 1},
+	{0x1ea2, 658, 1},
+	{0x1ea4, 659, 1},
+	{0x1ea6, 660, 1},
+	{0x1ea8, 661, 1},
+	{0x1eaa, 662, 1},
+	{0x1eac, 663, 1},
+	{0x1eae, 664, 1},
+	{0x1eb0, 665, 1},
+	{0x1eb2, 666, 1},
+	{0x1eb4, 667, 1},
+	{0x1eb6, 668, 1},
+	{0x1eb8, 669, 1},
+	{0x1eba, 670, 1},
+	{0x1ebc, 671, 1},
+	{0x1ebe, 672, 1},
+	{0x1ec0, 673, 1},
+	{0x1ec2, 674, 1},
+	{0x1ec4, 675, 1},
+	{0x1ec6, 676, 1},
+	{0x1ec8, 677, 1},
+	{0x1eca, 678, 1},
+	{0x1ecc, 679, 1},
+	{0x1ece, 680, 1},
+	{0x1ed0, 681, 1},
+	{0x1ed2, 682, 1},
+	{0x1ed4, 683, 1},
+	{0x1ed6, 684, 1},
+	{0x1ed8, 685, 1},
+	{0x1eda, 686, 1},
+	{0x1edc, 687, 1},
+	{0x1ede, 688, 1},
+	{0x1ee0, 689, 1},
+	{0x1ee2, 690, 1},
+	{0x1ee4, 691, 1},
+	{0x1ee6, 692, 1},
+	{0x1ee8, 693, 1},
+	{0x1eea, 694, 1},
+	{0x1eec, 695, 1},
+	{0x1eee, 696, 1},
+	{0x1ef0, 697, 1},
+	{0x1ef2, 698, 1},
+	{0x1ef4, 699, 1},
+	{0x1ef6, 700, 1},
+	{0x1ef8, 701, 1},
+	{0x1efa, 702, 1},
+	{0x1efc, 703, 1},
+	{0x1efe, 704, 1},
+	{0x1f08, 705, 1},
+	{0x1f09, 706, 1},
+	{0x1f0a, 707, 1},
+	{0x1f0b, 708, 1},
+	{0x1f0c, 709, 1},
+	{0x1f0d, 710, 1},
+	{0x1f0e, 711, 1},
+	{0x1f0f, 712, 1},
+	{0x1f18, 713, 1},
+	{0x1f19, 714, 1},
+	{0x1f1a, 715, 1},
+	{0x1f1b, 716, 1},
+	{0x1f1c, 717, 1},
+	{0x1f1d, 718, 1},
+	{0x1f28, 719, 1},
+	{0x1f29, 720, 1},
+	{0x1f2a, 721, 1},
+	{0x1f2b, 722, 1},
+	{0x1f2c, 723, 1},
+	{0x1f2d, 724, 1},
+	{0x1f2e, 725, 1},
+	{0x1f2f, 726, 1},
+	{0x1f38, 727, 1},
+	{0x1f39, 728, 1},
+	{0x1f3a, 729, 1},
+	{0x1f3b, 730, 1},
+	{0x1f3c, 731, 1},
+	{0x1f3d, 732, 1},
+	{0x1f3e, 733, 1},
+	{0x1f3f, 734, 1},
+	{0x1f48, 735, 1},
+	{0x1f49, 736, 1},
+	{0x1f4a, 737, 1},
+	{0x1f4b, 738, 1},
+	{0x1f4c, 739, 1},
+	{0x1f4d, 740, 1},
+	{0x1f50, 741, 2},
+	{0x1f52, 743, 3},
+	{0x1f54, 746, 3},
+	{0x1f56, 749, 3},
+	{0x1f59, 752, 1},
+	{0x1f5b, 753, 1},
+	{0x1f5d, 754, 1},
+	{0x1f5f, 755, 1},
+	{0x1f68, 756, 1},
+	{0x1f69, 757, 1},
+	{0x1f6a, 758, 1},
+	{0x1f6b, 759, 1},
+	{0x1f6c, 760, 1},
+	{0x1f6d, 761, 1},
+	{0x1f6e, 762, 1},
+	{0x1f6f, 763, 1},
+	{0x1f80, 764, 2},
+	{0x1f81, 766, 2},
+	{0x1f82, 768, 2},
+	{0x1f83, 770, 2},
+	{0x1f84, 772, 2},
+	{0x1f85, 774, 2},
+	{0x1f86, 776, 2},
+	{0x1f87, 778, 2},
+	{0x1f88, 764, 2},
+	{0x1f89, 766, 2},
+	{0x1f8a, 768, 2},
+	{0x1f8b, 770, 2},
+	{0x1f8c, 772, 2},
+	{0x1f8d, 774, 2},
+	{0x1f8e, 776, 2},
+	{0x1f8f, 778, 2},
+	{0x1f90, 780, 2},
+	{0x1f91, 782, 2},
+	{0x1f92, 784, 2},
+	{0x1f93, 786, 2},
+	{0x1f94, 788, 2},
+	{0x1f95, 790, 2},
+	{0x1f96, 792, 2},
+	{0x1f97, 794, 2},
+	{0x1f98, 780, 2},
+	{0x1f99, 782, 2},
+	{0x1f9a, 784, 2},
+	{0x1f9b, 786, 2},
+	{0x1f9c, 788, 2},
+	{0x1f9d, 790, 2},
+	{0x1f9e, 792, 2},
+	{0x1f9f, 794, 2},
+	{0x1fa0, 796, 2},
+	{0x1fa1, 798, 2},
+	{0x1fa2, 800, 2},
+	{0x1fa3, 802, 2},
+	{0x1fa4, 804, 2},
+	{0x1fa5, 806, 2},
+	{0x1fa6, 808, 2},
+	{0x1fa7, 810, 2},
+	{0x1fa8, 796, 2},
+	{0x1fa9, 798, 2},
+	{0x1faa, 800, 2},
+	{0x1fab, 802, 2},
+	{0x1fac, 804, 2},
+	{0x1fad, 806, 2},
+	{0x1fae, 808, 2},
+	{0x1faf, 810, 2},
+	{0x1fb2, 812, 2},
+	{0x1fb3, 814, 2},
+	{0x1fb4, 816, 2},
+	{0x1fb6, 818, 2},
+	{0x1fb7, 820, 3},
+	{0x1fb8, 823, 1},
+	{0x1fb9, 824, 1},
+	{0x1fba, 825, 1},
+	{0x1fbb, 826, 1},
+	{0x1fbc, 814, 2},
+	{0x1fbe, 230, 1},
+	{0x1fc2, 827, 2},
+	{0x1fc3, 829, 2},
+	{0x1fc4, 831, 2},
+	{0x1fc6, 833, 2},
+	{0x1fc7, 835, 3},
+	{0x1fc8, 838, 1},
+	{0x1fc9, 839, 1},
+	{0x1fca, 840, 1},
+	{0x1fcb, 841, 1},
+	{0x1fcc, 829, 2},
+	{0x1fd2, 842, 3},
+	{0x1fd3, 242, 3},
+	{0x1fd6, 845, 2},
+	{0x1fd7, 847, 3},
+	{0x1fd8, 850, 1},
+	{0x1fd9, 851, 1},
+	{0x1fda, 852, 1},
+	{0x1fdb, 853, 1},
+	{0x1fe2, 854, 3},
+	{0x1fe3, 269, 3},
+	{0x1fe4, 857, 2},
+	{0x1fe6, 859, 2},
+	{0x1fe7, 861, 3},
+	{0x1fe8, 864, 1},
+	{0x1fe9, 865, 1},
+	{0x1fea, 866, 1},
+	{0x1feb, 867, 1},
+	{0x1fec, 868, 1},
+	{0x1ff2, 869, 2},
+	{0x1ff3, 871, 2},
+	{0x1ff4, 873, 2},
+	{0x1ff6, 875, 2},
+	{0x1ff7, 877, 3},
+	{0x1ff8, 880, 1},
+	{0x1ff9, 881, 1},
+	{0x1ffa, 882, 1},
+	{0x1ffb, 883, 1},
+	{0x1ffc, 871, 2},
+	{0x2126, 266, 1},
+	{0x212a, 10, 1},
+	{0x212b, 32, 1},
+	{0x2132, 884, 1},
+	{0x2160, 885, 1},
+	{0x2161, 886, 1},
+	{0x2162, 887, 1},
+	{0x2163, 888, 1},
+	{0x2164, 889, 1},
+	{0x2165, 890, 1},
+	{0x2166, 891, 1},
+	{0x2167, 892, 1},
+	{0x2168, 893, 1},
+	{0x2169, 894, 1},
+	{0x216a, 895, 1},
+	{0x216b, 896, 1},
+	{0x216c, 897, 1},
+	{0x216d, 898, 1},
+	{0x216e, 899, 1},
+	{0x216f, 900, 1},
+	{0x2183, 901, 1},
+	{0x24b6, 902, 1},
+	{0x24b7, 903, 1},
+	{0x24b8, 904, 1},
+	{0x24b9, 905, 1},
+	{0x24ba, 906, 1},
+	{0x24bb, 907, 1},
+	{0x24bc, 908, 1},
+	{0x24bd, 909, 1},
+	{0x24be, 910, 1},
+	{0x24bf, 911, 1},
+	{0x24c0, 912, 1},
+	{0x24c1, 913, 1},
+	{0x24c2, 914, 1},
+	{0x24c3, 915, 1},
+	{0x24c4, 916, 1},
+	{0x24c5, 917, 1},
+	{0x24c6, 918, 1},
+	{0x24c7, 919, 1},
+	{0x24c8, 920, 1},
+	{0x24c9, 921, 1},
+	{0x24ca, 922, 1},
+	{0x24cb, 923, 1},
+	{0x24cc, 924, 1},
+	{0x24cd, 925, 1},
+	{0x24ce, 926, 1},
+	{0x24cf, 927, 1},
+	{0x2c00, 928, 1},
+	{0x2c01, 929, 1},
+	{0x2c02, 930, 1},
+	{0x2c03, 931, 1},
+	{0x2c04, 932, 1},
+	{0x2c05, 933, 1},
+	{0x2c06, 934, 1},
+	{0x2c07, 935, 1},
+	{0x2c08, 936, 1},
+	{0x2c09, 937, 1},
+	{0x2c0a, 938, 1},
+	{0x2c0b, 939, 1},
+	{0x2c0c, 940, 1},
+	{0x2c0d, 941, 1},
+	{0x2c0e, 942, 1},
+	{0x2c0f, 943, 1},
+	{0x2c10, 944, 1},
+	{0x2c11, 945, 1},
+	{0x2c12, 946, 1},
+	{0x2c13, 947, 1},
+	{0x2c14, 948, 1},
+	{0x2c15, 949, 1},
+	{0x2c16, 950, 1},
+	{0x2c17, 951, 1},
+	{0x2c18, 952, 1},
+	{0x2c19, 953, 1},
+	{0x2c1a, 954, 1},
+	{0x2c1b, 955, 1},
+	{0x2c1c, 956, 1},
+	{0x2c1d, 957, 1},
+	{0x2c1e, 958, 1},
+	{0x2c1f, 959, 1},
+	{0x2c20, 960, 1},
+	{0x2c21, 961, 1},
+	{0x2c22, 962, 1},
+	{0x2c23, 963, 1},
+	{0x2c24, 964, 1},
+	{0x2c25, 965, 1},
+	{0x2c26, 966, 1},
+	{0x2c27, 967, 1},
+	{0x2c28, 968, 1},
+	{0x2c29, 969, 1},
+	{0x2c2a, 970, 1},
+	{0x2c2b, 971, 1},
+	{0x2c2c, 972, 1},
+	{0x2c2d, 973, 1},
+	{0x2c2e, 974, 1},
+	{0x2c2f, 975, 1},
+	{0x2c60, 976, 1},
+	{0x2c62, 977, 1},
+	{0x2c63, 978, 1},
+	{0x2c64, 979, 1},
+	{0x2c67, 980, 1},
+	{0x2c69, 981, 1},
+	{0x2c6b, 982, 1},
+	{0x2c6d, 983, 1},
+	{0x2c6e, 984, 1},
+	{0x2c6f, 985, 1},
+	{0x2c70, 986, 1},
+	{0x2c72, 987, 1},
+	{0x2c75, 988, 1},
+	{0x2c7e, 989, 1},
+	{0x2c7f, 990, 1},
+	{0x2c80, 991, 1},
+	{0x2c82, 992, 1},
+	{0x2c84, 993, 1},
+	{0x2c86, 994, 1},
+	{0x2c88, 995, 1},
+	{0x2c8a, 996, 1},
+	{0x2c8c, 997, 1},
+	{0x2c8e, 998, 1},
+	{0x2c90, 999, 1},
+	{0x2c92, 1000, 1},
+	{0x2c94, 1001, 1},
+	{0x2c96, 1002, 1},
+	{0x2c98, 1003, 1},
+	{0x2c9a, 1004, 1},
+	{0x2c9c, 1005, 1},
+	{0x2c9e, 1006, 1},
+	{0x2ca0, 1007, 1},
+	{0x2ca2, 1008, 1},
+	{0x2ca4, 1009, 1},
+	{0x2ca6, 1010, 1},
+	{0x2ca8, 1011, 1},
+	{0x2caa, 1012, 1},
+	{0x2cac, 1013, 1},
+	{0x2cae, 1014, 1},
+	{0x2cb0, 1015, 1},
+	{0x2cb2, 1016, 1},
+	{0x2cb4, 1017, 1},
+	{0x2cb6, 1018, 1},
+	{0x2cb8, 1019, 1},
+	{0x2cba, 1020, 1},
+	{0x2cbc, 1021, 1},
+	{0x2cbe, 1022, 1},
+	{0x2cc0, 1023, 1},
+	{0x2cc2, 1024, 1},
+	{0x2cc4, 1025, 1},
+	{0x2cc6, 1026, 1},
+	{0x2cc8, 1027, 1},
+	{0x2cca, 1028, 1},
+	{0x2ccc, 1029, 1},
+	{0x2cce, 1030, 1},
+	{0x2cd0, 1031, 1},
+	{0x2cd2, 1032, 1},
+	{0x2cd4, 1033, 1},
+	{0x2cd6, 1034, 1},
+	{0x2cd8, 1035, 1},
+	{0x2cda, 1036, 1},
+	{0x2cdc, 1037, 1},
+	{0x2cde, 1038, 1},
+	{0x2ce0, 1039, 1},
+	{0x2ce2, 1040, 1},
+	{0x2ceb, 1041, 1},
+	{0x2ced, 1042, 1},
+	{0x2cf2, 1043, 1},
+	{0xa640, 1044, 1},
+	{0xa642, 1045, 1},
+	{0xa644, 1046, 1},
+	{0xa646, 1047, 1},
+	{0xa648, 1048, 1},
+	{0xa64a, 525, 1},
+	{0xa64c, 1049, 1},
+	{0xa64e, 1050, 1},
+	{0xa650, 1051, 1},
+	{0xa652, 1052, 1},
+	{0xa654, 1053, 1},
+	{0xa656, 1054, 1},
+	{0xa658, 1055, 1},
+	{0xa65a, 1056, 1},
+	{0xa65c, 1057, 1},
+	{0xa65e, 1058, 1},
+	{0xa660, 1059, 1},
+	{0xa662, 1060, 1},
+	{0xa664, 1061, 1},
+	{0xa666, 1062, 1},
+	{0xa668, 1063, 1},
+	{0xa66a, 1064, 1},
+	{0xa66c, 1065, 1},
+	{0xa680, 1066, 1},
+	{0xa682, 1067, 1},
+	{0xa684, 1068, 1},
+	{0xa686, 1069, 1},
+	{0xa688, 1070, 1},
+	{0xa68a, 1071, 1},
+	{0xa68c, 1072, 1},
+	{0xa68e, 1073, 1},
+	{0xa690, 1074, 1},
+	{0xa692, 1075, 1},
+	{0xa694, 1076, 1},
+	{0xa696, 1077, 1},
+	{0xa698, 1078, 1},
+	{0xa69a, 1079, 1},
+	{0xa722, 1080, 1},
+	{0xa724, 1081, 1},
+	{0xa726, 1082, 1},
+	{0xa728, 1083, 1},
+	{0xa72a, 1084, 1},
+	{0xa72c, 1085, 1},
+	{0xa72e, 1086, 1},
+	{0xa732, 1087, 1},
+	{0xa734, 1088, 1},
+	{0xa736, 1089, 1},
+	{0xa738, 1090, 1},
+	{0xa73a, 1091, 1},
+	{0xa73c, 1092, 1},
+	{0xa73e, 1093, 1},
+	{0xa740, 1094, 1},
+	{0xa742, 1095, 1},
+	{0xa744, 1096, 1},
+	{0xa746, 1097, 1},
+	{0xa748, 1098, 1},
+	{0xa74a, 1099, 1},
+	{0xa74c, 1100, 1},
+	{0xa74e, 1101, 1},
+	{0xa750, 1102, 1},
+	{0xa752, 1103, 1},
+	{0xa754, 1104, 1},
+	{0xa756, 1105, 1},
+	{0xa758, 1106, 1},
+	{0xa75a, 1107, 1},
+	{0xa75c, 1108, 1},
+	{0xa75e, 1109, 1},
+	{0xa760, 1110, 1},
+	{0xa762, 1111, 1},
+	{0xa764, 1112, 1},
+	{0xa766, 1113, 1},
+	{0xa768, 1114, 1},
+	{0xa76a, 1115, 1},
+	{0xa76c, 1116, 1},
+	{0xa76e, 1117, 1},
+	{0xa779, 1118, 1},
+	{0xa77b, 1119, 1},
+	{0xa77d, 1120, 1},
+	{0xa77e, 1121, 1},
+	{0xa780, 1122, 1},
+	{0xa782, 1123, 1},
+	{0xa784, 1124, 1},
+	{0xa786, 1125, 1},
+	{0xa78b, 1126, 1},
+	{0xa78d, 1127, 1},
+	{0xa790, 1128, 1},
+	{0xa792, 1129, 1},
+	{0xa796, 1130, 1},
+	{0xa798, 1131, 1},
+	{0xa79a, 1132, 1},
+	{0xa79c, 1133, 1},
+	{0xa79e, 1134, 1},
+	{0xa7a0, 1135, 1},
+	{0xa7a2, 1136, 1},
+	{0xa7a4, 1137, 1},
+	{0xa7a6, 1138, 1},
+	{0xa7a8, 1139, 1},
+	{0xa7aa, 1140, 1},
+	{0xa7ab, 1141, 1},
+	{0xa7ac, 1142, 1},
+	{0xa7ad, 1143, 1},
+	{0xa7ae, 1144, 1},
+	{0xa7b0, 1145, 1},
+	{0xa7b1, 1146, 1},
+	{0xa7b2, 1147, 1},
+	{0xa7b3, 1148, 1},
+	{0xa7b4, 1149, 1},
+	{0xa7b6, 1150, 1},
+	{0xa7b8, 1151, 1},
+	{0xa7ba, 1152, 1},
+	{0xa7bc, 1153, 1},
+	{0xa7be, 1154, 1},
+	{0xa7c0, 1155, 1},
+	{0xa7c2, 1156, 1},
+	{0xa7c4, 1157, 1},
+	{0xa7c5, 1158, 1},
+	{0xa7c6, 1159, 1},
+	{0xa7c7, 1160, 1},
+	{0xa7c9, 1161, 1},
+	{0xa7d0, 1162, 1},
+	{0xa7d6, 1163, 1},
+	{0xa7d8, 1164, 1},
+	{0xa7f5, 1165, 1},
+	{0xab70, 1166, 1},
+	{0xab71, 1167, 1},
+	{0xab72, 1168, 1},
+	{0xab73, 1169, 1},
+	{0xab74, 1170, 1},
+	{0xab75, 1171, 1},
+	{0xab76, 1172, 1},
+	{0xab77, 1173, 1},
+	{0xab78, 1174, 1},
+	{0xab79, 1175, 1},
+	{0xab7a, 1176, 1},
+	{0xab7b, 1177, 1},
+	{0xab7c, 1178, 1},
+	{0xab7d, 1179, 1},
+	{0xab7e, 1180, 1},
+	{0xab7f, 1181, 1},
+	{0xab80, 1182, 1},
+	{0xab81, 1183, 1},
+	{0xab82, 1184, 1},
+	{0xab83, 1185, 1},
+	{0xab84, 1186, 1},
+	{0xab85, 1187, 1},
+	{0xab86, 1188, 1},
+	{0xab87, 1189, 1},
+	{0xab88, 1190, 1},
+	{0xab89, 1191, 1},
+	{0xab8a, 1192, 1},
+	{0xab8b, 1193, 1},
+	{0xab8c, 1194, 1},
+	{0xab8d, 1195, 1},
+	{0xab8e, 1196, 1},
+	{0xab8f, 1197, 1},
+	{0xab90, 1198, 1},
+	{0xab91, 1199, 1},
+	{0xab92, 1200, 1},
+	{0xab93, 1201, 1},
+	{0xab94, 1202, 1},
+	{0xab95, 1203, 1},
+	{0xab96, 1204, 1},
+	{0xab97, 1205, 1},
+	{0xab98, 1206, 1},
+	{0xab99, 1207, 1},
+	{0xab9a, 1208, 1},
+	{0xab9b, 1209, 1},
+	{0xab9c, 1210, 1},
+	{0xab9d, 1211, 1},
+	{0xab9e, 1212, 1},
+	{0xab9f, 1213, 1},
+	{0xaba0, 1214, 1},
+	{0xaba1, 1215, 1},
+	{0xaba2, 1216, 1},
+	{0xaba3, 1217, 1},
+	{0xaba4, 1218, 1},
+	{0xaba5, 1219, 1},
+	{0xaba6, 1220, 1},
+	{0xaba7, 1221, 1},
+	{0xaba8, 1222, 1},
+	{0xaba9, 1223, 1},
+	{0xabaa, 1224, 1},
+	{0xabab, 1225, 1},
+	{0xabac, 1226, 1},
+	{0xabad, 1227, 1},
+	{0xabae, 1228, 1},
+	{0xabaf, 1229, 1},
+	{0xabb0, 1230, 1},
+	{0xabb1, 1231, 1},
+	{0xabb2, 1232, 1},
+	{0xabb3, 1233, 1},
+	{0xabb4, 1234, 1},
+	{0xabb5, 1235, 1},
+	{0xabb6, 1236, 1},
+	{0xabb7, 1237, 1},
+	{0xabb8, 1238, 1},
+	{0xabb9, 1239, 1},
+	{0xabba, 1240, 1},
+	{0xabbb, 1241, 1},
+	{0xabbc, 1242, 1},
+	{0xabbd, 1243, 1},
+	{0xabbe, 1244, 1},
+	{0xabbf, 1245, 1},
+	{0xfb00, 1246, 2},
+	{0xfb01, 1248, 2},
+	{0xfb02, 1250, 2},
+	{0xfb03, 1252, 3},
+	{0xfb04, 1255, 3},
+	{0xfb05, 1258, 2},
+	{0xfb06, 1258, 2},
+	{0xfb13, 1260, 2},
+	{0xfb14, 1262, 2},
+	{0xfb15, 1264, 2},
+	{0xfb16, 1266, 2},
+	{0xfb17, 1268, 2},
+	{0xff21, 1270, 1},
+	{0xff22, 1271, 1},
+	{0xff23, 1272, 1},
+	{0xff24, 1273, 1},
+	{0xff25, 1274, 1},
+	{0xff26, 1275, 1},
+	{0xff27, 1276, 1},
+	{0xff28, 1277, 1},
+	{0xff29, 1278, 1},
+	{0xff2a, 1279, 1},
+	{0xff2b, 1280, 1},
+	{0xff2c, 1281, 1},
+	{0xff2d, 1282, 1},
+	{0xff2e, 1283, 1},
+	{0xff2f, 1284, 1},
+	{0xff30, 1285, 1},
+	{0xff31, 1286, 1},
+	{0xff32, 1287, 1},
+	{0xff33, 1288, 1},
+	{0xff34, 1289, 1},
+	{0xff35, 1290, 1},
+	{0xff36, 1291, 1},
+	{0xff37, 1292, 1},
+	{0xff38, 1293, 1},
+	{0xff39, 1294, 1},
+	{0xff3a, 1295, 1},
+	{0x10400, 1296, 1},
+	{0x10401, 1297, 1},
+	{0x10402, 1298, 1},
+	{0x10403, 1299, 1},
+	{0x10404, 1300, 1},
+	{0x10405, 1301, 1},
+	{0x10406, 1302, 1},
+	{0x10407, 1303, 1},
+	{0x10408, 1304, 1},
+	{0x10409, 1305, 1},
+	{0x1040a, 1306, 1},
+	{0x1040b, 1307, 1},
+	{0x1040c, 1308, 1},
+	{0x1040d, 1309, 1},
+	{0x1040e, 1310, 1},
+	{0x1040f, 1311, 1},
+	{0x10410, 1312, 1},
+	{0x10411, 1313, 1},
+	{0x10412, 1314, 1},
+	{0x10413, 1315, 1},
+	{0x10414, 1316, 1},
+	{0x10415, 1317, 1},
+	{0x10416, 1318, 1},
+	{0x10417, 1319, 1},
+	{0x10418, 1320, 1},
+	{0x10419, 1321, 1},
+	{0x1041a, 1322, 1},
+	{0x1041b, 1323, 1},
+	{0x1041c, 1324, 1},
+	{0x1041d, 1325, 1},
+	{0x1041e, 1326, 1},
+	{0x1041f, 1327, 1},
+	{0x10420, 1328, 1},
+	{0x10421, 1329, 1},
+	{0x10422, 1330, 1},
+	{0x10423, 1331, 1},
+	{0x10424, 1332, 1},
+	{0x10425, 1333, 1},
+	{0x10426, 1334, 1},
+	{0x10427, 1335, 1},
+	{0x104b0, 1336, 1},
+	{0x104b1, 1337, 1},
+	{0x104b2, 1338, 1},
+	{0x104b3, 1339, 1},
+	{0x104b4, 1340, 1},
+	{0x104b5, 1341, 1},
+	{0x104b6, 1342, 1},
+	{0x104b7, 1343, 1},
+	{0x104b8, 1344, 1},
+	{0x104b9, 1345, 1},
+	{0x104ba, 1346, 1},
+	{0x104bb, 1347, 1},
+	{0x104bc, 1348, 1},
+	{0x104bd, 1349, 1},
+	{0x104be, 1350, 1},
+	{0x104bf, 1351, 1},
+	{0x104c0, 1352, 1},
+	{0x104c1, 1353, 1},
+	{0x104c2, 1354, 1},
+	{0x104c3, 1355, 1},
+	{0x104c4, 1356, 1},
+	{0x104c5, 1357, 1},
+	{0x104c6, 1358, 1},
+	{0x104c7, 1359, 1},
+	{0x104c8, 1360, 1},
+	{0x104c9, 1361, 1},
+	{0x104ca, 1362, 1},
+	{0x104cb, 1363, 1},
+	{0x104cc, 1364, 1},
+	{0x104cd, 1365, 1},
+	{0x104ce, 1366, 1},
+	{0x104cf, 1367, 1},
+	{0x104d0, 1368, 1},
+	{0x104d1, 1369, 1},
+	{0x104d2, 1370, 1},
+	{0x104d3, 1371, 1},
+	{0x10570, 1372, 1},
+	{0x10571, 1373, 1},
+	{0x10572, 1374, 1},
+	{0x10573, 1375, 1},
+	{0x10574, 1376, 1},
+	{0x10575, 1377, 1},
+	{0x10576, 1378, 1},
+	{0x10577, 1379, 1},
+	{0x10578, 1380, 1},
+	{0x10579, 1381, 1},
+	{0x1057a, 1382, 1},
+	{0x1057c, 1383, 1},
+	{0x1057d, 1384, 1},
+	{0x1057e, 1385, 1},
+	{0x1057f, 1386, 1},
+	{0x10580, 1387, 1},
+	{0x10581, 1388, 1},
+	{0x10582, 1389, 1},
+	{0x10583, 1390, 1},
+	{0x10584, 1391, 1},
+	{0x10585, 1392, 1},
+	{0x10586, 1393, 1},
+	{0x10587, 1394, 1},
+	{0x10588, 1395, 1},
+	{0x10589, 1396, 1},
+	{0x1058a, 1397, 1},
+	{0x1058c, 1398, 1},
+	{0x1058d, 1399, 1},
+	{0x1058e, 1400, 1},
+	{0x1058f, 1401, 1},
+	{0x10590, 1402, 1},
+	{0x10591, 1403, 1},
+	{0x10592, 1404, 1},
+	{0x10594, 1405, 1},
+	{0x10595, 1406, 1},
+	{0x10c80, 1407, 1},
+	{0x10c81, 1408, 1},
+	{0x10c82, 1409, 1},
+	{0x10c83, 1410, 1},
+	{0x10c84, 1411, 1},
+	{0x10c85, 1412, 1},
+	{0x10c86, 1413, 1},
+	{0x10c87, 1414, 1},
+	{0x10c88, 1415, 1},
+	{0x10c89, 1416, 1},
+	{0x10c8a, 1417, 1},
+	{0x10c8b, 1418, 1},
+	{0x10c8c, 1419, 1},
+	{0x10c8d, 1420, 1},
+	{0x10c8e, 1421, 1},
+	{0x10c8f, 1422, 1},
+	{0x10c90, 1423, 1},
+	{0x10c91, 1424, 1},
+	{0x10c92, 1425, 1},
+	{0x10c93, 1426, 1},
+	{0x10c94, 1427, 1},
+	{0x10c95, 1428, 1},
+	{0x10c96, 1429, 1},
+	{0x10c97, 1430, 1},
+	{0x10c98, 1431, 1},
+	{0x10c99, 1432, 1},
+	{0x10c9a, 1433, 1},
+	{0x10c9b, 1434, 1},
+	{0x10c9c, 1435, 1},
+	{0x10c9d, 1436, 1},
+	{0x10c9e, 1437, 1},
+	{0x10c9f, 1438, 1},
+	{0x10ca0, 1439, 1},
+	{0x10ca1, 1440, 1},
+	{0x10ca2, 1441, 1},
+	{0x10ca3, 1442, 1},
+	{0x10ca4, 1443, 1},
+	{0x10ca5, 1444, 1},
+	{0x10ca6, 1445, 1},
+	{0x10ca7, 1446, 1},
+	{0x10ca8, 1447, 1},
+	{0x10ca9, 1448, 1},
+	{0x10caa, 1449, 1},
+	{0x10cab, 1450, 1},
+	{0x10cac, 1451, 1},
+	{0x10cad, 1452, 1},
+	{0x10cae, 1453, 1},
+	{0x10caf, 1454, 1},
+	{0x10cb0, 1455, 1},
+	{0x10cb1, 1456, 1},
+	{0x10cb2, 1457, 1},
+	{0x118a0, 1458, 1},
+	{0x118a1, 1459, 1},
+	{0x118a2, 1460, 1},
+	{0x118a3, 1461, 1},
+	{0x118a4, 1462, 1},
+	{0x118a5, 1463, 1},
+	{0x118a6, 1464, 1},
+	{0x118a7, 1465, 1},
+	{0x118a8, 1466, 1},
+	{0x118a9, 1467, 1},
+	{0x118aa, 1468, 1},
+	{0x118ab, 1469, 1},
+	{0x118ac, 1470, 1},
+	{0x118ad, 1471, 1},
+	{0x118ae, 1472, 1},
+	{0x118af, 1473, 1},
+	{0x118b0, 1474, 1},
+	{0x118b1, 1475, 1},
+	{0x118b2, 1476, 1},
+	{0x118b3, 1477, 1},
+	{0x118b4, 1478, 1},
+	{0x118b5, 1479, 1},
+	{0x118b6, 1480, 1},
+	{0x118b7, 1481, 1},
+	{0x118b8, 1482, 1},
+	{0x118b9, 1483, 1},
+	{0x118ba, 1484, 1},
+	{0x118bb, 1485, 1},
+	{0x118bc, 1486, 1},
+	{0x118bd, 1487, 1},
+	{0x118be, 1488, 1},
+	{0x118bf, 1489, 1},
+	{0x16e40, 1490, 1},
+	{0x16e41, 1491, 1},
+	{0x16e42, 1492, 1},
+	{0x16e43, 1493, 1},
+	{0x16e44, 1494, 1},
+	{0x16e45, 1495, 1},
+	{0x16e46, 1496, 1},
+	{0x16e47, 1497, 1},
+	{0x16e48, 1498, 1},
+	{0x16e49, 1499, 1},
+	{0x16e4a, 1500, 1},
+	{0x16e4b, 1501, 1},
+	{0x16e4c, 1502, 1},
+	{0x16e4d, 1503, 1},
+	{0x16e4e, 1504, 1},
+	{0x16e4f, 1505, 1},
+	{0x16e50, 1506, 1},
+	{0x16e51, 1507, 1},
+	{0x16e52, 1508, 1},
+	{0x16e53, 1509, 1},
+	{0x16e54, 1510, 1},
+	{0x16e55, 1511, 1},
+	{0x16e56, 1512, 1},
+	{0x16e57, 1513, 1},
+	{0x16e58, 1514, 1},
+	{0x16e59, 1515, 1},
+	{0x16e5a, 1516, 1},
+	{0x16e5b, 1517, 1},
+	{0x16e5c, 1518, 1},
+	{0x16e5d, 1519, 1},
+	{0x16e5e, 1520, 1},
+	{0x16e5f, 1521, 1},
+	{0x1e900, 1522, 1},
+	{0x1e901, 1523, 1},
+	{0x1e902, 1524, 1},
+	{0x1e903, 1525, 1},
+	{0x1e904, 1526, 1},
+	{0x1e905, 1527, 1},
+	{0x1e906, 1528, 1},
+	{0x1e907, 1529, 1},
+	{0x1e908, 1530, 1},
+	{0x1e909, 1531, 1},
+	{0x1e90a, 1532, 1},
+	{0x1e90b, 1533, 1},
+	{0x1e90c, 1534, 1},
+	{0x1e90d, 1535, 1},
+	{0x1e90e, 1536, 1},
+	{0x1e90f, 1537, 1},
+	{0x1e910, 1538, 1},
+	{0x1e911, 1539, 1},
+	{0x1e912, 1540, 1},
+	{0x1e913, 1541, 1},
+	{0x1e914, 1542, 1},
+	{0x1e915, 1543, 1},
+	{0x1e916, 1544, 1},
+	{0x1e917, 1545, 1},
+	{0x1e918, 1546, 1},
+	{0x1e919, 1547, 1},
+	{0x1e91a, 1548, 1},
+	{0x1e91b, 1549, 1},
+	{0x1e91c, 1550, 1},
+	{0x1e91d, 1551, 1},
+	{0x1e91e, 1552, 1},
+	{0x1e91f, 1553, 1},
+	{0x1e920, 1554, 1},
+	{0x1e921, 1555, 1},
+};
+static const struct property canonical_class[] = {
+	{0x300, 0x314, 230},
+	{0x315, 0x315, 232},
+	{0x316, 0x319, 220},
+	{0x31a, 0x31a, 232},
+	{0x31b, 0x31b, 216},
+	{0x31c, 0x320, 220},
+	{0x321, 0x322, 202},
+	{0x323, 0x326, 220},
+	{0x327, 0x328, 202},
+	{0x329, 0x333, 220},
+	{0x334, 0x338, 1},
+	{0x339, 0x33c, 220},
+	{0x33d, 0x344, 230},
+	{0x345, 0x345, 240},
+	{0x346, 0x346, 230},
+	{0x347, 0x349, 220},
+	{0x34a, 0x34c, 230},
+	{0x34d, 0x34e, 220},
+	{0x350, 0x352, 230},
+	{0x353, 0x356, 220},
+	{0x357, 0x357, 230},
+	{0x358, 0x358, 232},
+	{0x359, 0x35a, 220},
+	{0x35b, 0x35b, 230},
+	{0x35c, 0x35c, 233},
+	{0x35d, 0x35e, 234},
+	{0x35f, 0x35f, 233},
+	{0x360, 0x361, 234},
+	{0x362, 0x362, 233},
+	{0x363, 0x36f, 230},
+	{0x483, 0x487, 230},
+	{0x591, 0x591, 220},
+	{0x592, 0x595, 230},
+	{0x596, 0x596, 220},
+	{0x597, 0x599, 230},
+	{0x59a, 0x59a, 222},
+	{0x59b, 0x59b, 220},
+	{0x59c, 0x5a1, 230},
+	{0x5a2, 0x5a7, 220},
+	{0x5a8, 0x5a9, 230},
+	{0x5aa, 0x5aa, 220},
+	{0x5ab, 0x5ac, 230},
+	{0x5ad, 0x5ad, 222},
+	{0x5ae, 0x5ae, 228},
+	{0x5af, 0x5af, 230},
+	{0x5b0, 0x5b0, 10},
+	{0x5b1, 0x5b1, 11},
+	{0x5b2, 0x5b2, 12},
+	{0x5b3, 0x5b3, 13},
+	{0x5b4, 0x5b4, 14},
+	{0x5b5, 0x5b5, 15},
+	{0x5b6, 0x5b6, 16},
+	{0x5b7, 0x5b7, 17},
+	{0x5b8, 0x5b8, 18},
+	{0x5b9, 0x5ba, 19},
+	{0x5bb, 0x5bb, 20},
+	{0x5bc, 0x5bc, 21},
+	{0x5bd, 0x5bd, 22},
+	{0x5bf, 0x5bf, 23},
+	{0x5c1, 0x5c1, 24},
+	{0x5c2, 0x5c2, 25},
+	{0x5c4, 0x5c4, 230},
+	{0x5c5, 0x5c5, 220},
+	{0x5c7, 0x5c7, 18},
+	{0x610, 0x617, 230},
+	{0x618, 0x618, 30},
+	{0x619, 0x619, 31},
+	{0x61a, 0x61a, 32},
+	{0x64b, 0x64b, 27},
+	{0x64c, 0x64c, 28},
+	{0x64d, 0x64d, 29},
+	{0x64e, 0x64e, 30},
+	{0x64f, 0x64f, 31},
+	{0x650, 0x650, 32},
+	{0x651, 0x651, 33},
+	{0x652, 0x652, 34},
+	{0x653, 0x654, 230},
+	{0x655, 0x656, 220},
+	{0x657, 0x65b, 230},
+	{0x65c, 0x65c, 220},
+	{0x65d, 0x65e, 230},
+	{0x65f, 0x65f, 220},
+	{0x670, 0x670, 35},
+	{0x6d6, 0x6dc, 230},
+	{0x6df, 0x6e2, 230},
+	{0x6e3, 0x6e3, 220},
+	{0x6e4, 0x6e4, 230},
+	{0x6e7, 0x6e8, 230},
+	{0x6ea, 0x6ea, 220},
+	{0x6eb, 0x6ec, 230},
+	{0x6ed, 0x6ed, 220},
+	{0x711, 0x711, 36},
+	{0x730, 0x730, 230},
+	{0x731, 0x731, 220},
+	{0x732, 0x733, 230},
+	{0x734, 0x734, 220},
+	{0x735, 0x736, 230},
+	{0x737, 0x739, 220},
+	{0x73a, 0x73a, 230},
+	{0x73b, 0x73c, 220},
+	{0x73d, 0x73d, 230},
+	{0x73e, 0x73e, 220},
+	{0x73f, 0x741, 230},
+	{0x742, 0x742, 220},
+	{0x743, 0x743, 230},
+	{0x744, 0x744, 220},
+	{0x745, 0x745, 230},
+	{0x746, 0x746, 220},
+	{0x747, 0x747, 230},
+	{0x748, 0x748, 220},
+	{0x749, 0x74a, 230},
+	{0x7eb, 0x7f1, 230},
+	{0x7f2, 0x7f2, 220},
+	{0x7f3, 0x7f3, 230},
+	{0x7fd, 0x7fd, 220},
+	{0x816, 0x819, 230},
+	{0x81b, 0x823, 230},
+	{0x825, 0x827, 230},
+	{0x829, 0x82d, 230},
+	{0x859, 0x85b, 220},
+	{0x898, 0x898, 230},
+	{0x899, 0x89b, 220},
+	{0x89c, 0x89f, 230},
+	{0x8ca, 0x8ce, 230},
+	{0x8cf, 0x8d3, 220},
+	{0x8d4, 0x8e1, 230},
+	{0x8e3, 0x8e3, 220},
+	{0x8e4, 0x8e5, 230},
+	{0x8e6, 0x8e6, 220},
+	{0x8e7, 0x8e8, 230},
+	{0x8e9, 0x8e9, 220},
+	{0x8ea, 0x8ec, 230},
+	{0x8ed, 0x8ef, 220},
+	{0x8f0, 0x8f0, 27},
+	{0x8f1, 0x8f1, 28},
+	{0x8f2, 0x8f2, 29},
+	{0x8f3, 0x8f5, 230},
+	{0x8f6, 0x8f6, 220},
+	{0x8f7, 0x8f8, 230},
+	{0x8f9, 0x8fa, 220},
+	{0x8fb, 0x8ff, 230},
+	{0x93c, 0x93c, 7},
+	{0x94d, 0x94d, 9},
+	{0x951, 0x951, 230},
+	{0x952, 0x952, 220},
+	{0x953, 0x954, 230},
+	{0x9bc, 0x9bc, 7},
+	{0x9cd, 0x9cd, 9},
+	{0x9fe, 0x9fe, 230},
+	{0xa3c, 0xa3c, 7},
+	{0xa4d, 0xa4d, 9},
+	{0xabc, 0xabc, 7},
+	{0xacd, 0xacd, 9},
+	{0xb3c, 0xb3c, 7},
+	{0xb4d, 0xb4d, 9},
+	{0xbcd, 0xbcd, 9},
+	{0xc3c, 0xc3c, 7},
+	{0xc4d, 0xc4d, 9},
+	{0xc55, 0xc55, 84},
+	{0xc56, 0xc56, 91},
+	{0xcbc, 0xcbc, 7},
+	{0xccd, 0xccd, 9},
+	{0xd3b, 0xd3c, 9},
+	{0xd4d, 0xd4d, 9},
+	{0xdca, 0xdca, 9},
+	{0xe38, 0xe39, 103},
+	{0xe3a, 0xe3a, 9},
+	{0xe48, 0xe4b, 107},
+	{0xeb8, 0xeb9, 118},
+	{0xeba, 0xeba, 9},
+	{0xec8, 0xecb, 122},
+	{0xf18, 0xf19, 220},
+	{0xf35, 0xf35, 220},
+	{0xf37, 0xf37, 220},
+	{0xf39, 0xf39, 216},
+	{0xf71, 0xf71, 129},
+	{0xf72, 0xf72, 130},
+	{0xf74, 0xf74, 132},
+	{0xf7a, 0xf7d, 130},
+	{0xf80, 0xf80, 130},
+	{0xf82, 0xf83, 230},
+	{0xf84, 0xf84, 9},
+	{0xf86, 0xf87, 230},
+	{0xfc6, 0xfc6, 220},
+	{0x1037, 0x1037, 7},
+	{0x1039, 0x103a, 9},
+	{0x108d, 0x108d, 220},
+	{0x135d, 0x135f, 230},
+	{0x1714, 0x1715, 9},
+	{0x1734, 0x1734, 9},
+	{0x17d2, 0x17d2, 9},
+	{0x17dd, 0x17dd, 230},
+	{0x18a9, 0x18a9, 228},
+	{0x1939, 0x1939, 222},
+	{0x193a, 0x193a, 230},
+	{0x193b, 0x193b, 220},
+	{0x1a17, 0x1a17, 230},
+	{0x1a18, 0x1a18, 220},
+	{0x1a60, 0x1a60, 9},
+	{0x1a75, 0x1a7c, 230},
+	{0x1a7f, 0x1a7f, 220},
+	{0x1ab0, 0x1ab4, 230},
+	{0x1ab5, 0x1aba, 220},
+	{0x1abb, 0x1abc, 230},
+	{0x1abd, 0x1abd, 220},
+	{0x1abf, 0x1ac0, 220},
+	{0x1ac1, 0x1ac2, 230},
+	{0x1ac3, 0x1ac4, 220},
+	{0x1ac5, 0x1ac9, 230},
+	{0x1aca, 0x1aca, 220},
+	{0x1acb, 0x1ace, 230},
+	{0x1b34, 0x1b34, 7},
+	{0x1b44, 0x1b44, 9},
+	{0x1b6b, 0x1b6b, 230},
+	{0x1b6c, 0x1b6c, 220},
+	{0x1b6d, 0x1b73, 230},
+	{0x1baa, 0x1bab, 9},
+	{0x1be6, 0x1be6, 7},
+	{0x1bf2, 0x1bf3, 9},
+	{0x1c37, 0x1c37, 7},
+	{0x1cd0, 0x1cd2, 230},
+	{0x1cd4, 0x1cd4, 1},
+	{0x1cd5, 0x1cd9, 220},
+	{0x1cda, 0x1cdb, 230},
+	{0x1cdc, 0x1cdf, 220},
+	{0x1ce0, 0x1ce0, 230},
+	{0x1ce2, 0x1ce8, 1},
+	{0x1ced, 0x1ced, 220},
+	{0x1cf4, 0x1cf4, 230},
+	{0x1cf8, 0x1cf9, 230},
+	{0x1dc0, 0x1dc1, 230},
+	{0x1dc2, 0x1dc2, 220},
+	{0x1dc3, 0x1dc9, 230},
+	{0x1dca, 0x1dca, 220},
+	{0x1dcb, 0x1dcc, 230},
+	{0x1dcd, 0x1dcd, 234},
+	{0x1dce, 0x1dce, 214},
+	{0x1dcf, 0x1dcf, 220},
+	{0x1dd0, 0x1dd0, 202},
+	{0x1dd1, 0x1df5, 230},
+	{0x1df6, 0x1df6, 232},
+	{0x1df7, 0x1df8, 228},
+	{0x1df9, 0x1df9, 220},
+	{0x1dfa, 0x1dfa, 218},
+	{0x1dfb, 0x1dfb, 230},
+	{0x1dfc, 0x1dfc, 233},
+	{0x1dfd, 0x1dfd, 220},
+	{0x1dfe, 0x1dfe, 230},
+	{0x1dff, 0x1dff, 220},
+	{0x20d0, 0x20d1, 230},
+	{0x20d2, 0x20d3, 1},
+	{0x20d4, 0x20d7, 230},
+	{0x20d8, 0x20da, 1},
+	{0x20db, 0x20dc, 230},
+	{0x20e1, 0x20e1, 230},
+	{0x20e5, 0x20e6, 1},
+	{0x20e7, 0x20e7, 230},
+	{0x20e8, 0x20e8, 220},
+	{0x20e9, 0x20e9, 230},
+	{0x20ea, 0x20eb, 1},
+	{0x20ec, 0x20ef, 220},
+	{0x20f0, 0x20f0, 230},
+	{0x2cef, 0x2cf1, 230},
+	{0x2d7f, 0x2d7f, 9},
+	{0x2de0, 0x2dff, 230},
+	{0x302a, 0x302a, 218},
+	{0x302b, 0x302b, 228},
+	{0x302c, 0x302c, 232},
+	{0x302d, 0x302d, 222},
+	{0x302e, 0x302f, 224},
+	{0x3099, 0x309a, 8},
+	{0xa66f, 0xa66f, 230},
+	{0xa674, 0xa67d, 230},
+	{0xa69e, 0xa69f, 230},
+	{0xa6f0, 0xa6f1, 230},
+	{0xa806, 0xa806, 9},
+	{0xa82c, 0xa82c, 9},
+	{0xa8c4, 0xa8c4, 9},
+	{0xa8e0, 0xa8f1, 230},
+	{0xa92b, 0xa92d, 220},
+	{0xa953, 0xa953, 9},
+	{0xa9b3, 0xa9b3, 7},
+	{0xa9c0, 0xa9c0, 9},
+	{0xaab0, 0xaab0, 230},
+	{0xaab2, 0xaab3, 230},
+	{0xaab4, 0xaab4, 220},
+	{0xaab7, 0xaab8, 230},
+	{0xaabe, 0xaabf, 230},
+	{0xaac1, 0xaac1, 230},
+	{0xaaf6, 0xaaf6, 9},
+	{0xabed, 0xabed, 9},
+	{0xfb1e, 0xfb1e, 26},
+	{0xfe20, 0xfe26, 230},
+	{0xfe27, 0xfe2d, 220},
+	{0xfe2e, 0xfe2f, 230},
+	{0x101fd, 0x101fd, 220},
+	{0x102e0, 0x102e0, 220},
+	{0x10376, 0x1037a, 230},
+	{0x10a0d, 0x10a0d, 220},
+	{0x10a0f, 0x10a0f, 230},
+	{0x10a38, 0x10a38, 230},
+	{0x10a39, 0x10a39, 1},
+	{0x10a3a, 0x10a3a, 220},
+	{0x10a3f, 0x10a3f, 9},
+	{0x10ae5, 0x10ae5, 230},
+	{0x10ae6, 0x10ae6, 220},
+	{0x10d24, 0x10d27, 230},
+	{0x10eab, 0x10eac, 230},
+	{0x10efd, 0x10eff, 220},
+	{0x10f46, 0x10f47, 220},
+	{0x10f48, 0x10f4a, 230},
+	{0x10f4b, 0x10f4b, 220},
+	{0x10f4c, 0x10f4c, 230},
+	{0x10f4d, 0x10f50, 220},
+	{0x10f82, 0x10f82, 230},
+	{0x10f83, 0x10f83, 220},
+	{0x10f84, 0x10f84, 230},
+	{0x10f85, 0x10f85, 220},
+	{0x11046, 0x11046, 9},
+	{0x11070, 0x11070, 9},
+	{0x1107f, 0x1107f, 9},
+	{0x110b9, 0x110b9, 9},
+	{0x110ba, 0x110ba, 7},
+	{0x11100, 0x11102, 230},
+	{0x11133, 0x11134, 9},
+	{0x11173, 0x11173, 7},
+	{0x111c0, 0x111c0, 9},
+	{0x111ca, 0x111ca, 7},
+	{0x11235, 0x11235, 9},
+	{0x11236, 0x11236, 7},
+	{0x112e9, 0x112e9, 7},
+	{0x112ea, 0x112ea, 9},
+	{0x1133b, 0x1133c, 7},
+	{0x1134d, 0x1134d, 9},
+	{0x11366, 0x1136c, 230},
+	{0x11370, 0x11374, 230},
+	{0x11442, 0x11442, 9},
+	{0x11446, 0x11446, 7},
+	{0x1145e, 0x1145e, 230},
+	{0x114c2, 0x114c2, 9},
+	{0x114c3, 0x114c3, 7},
+	{0x115bf, 0x115bf, 9},
+	{0x115c0, 0x115c0, 7},
+	{0x1163f, 0x1163f, 9},
+	{0x116b6, 0x116b6, 9},
+	{0x116b7, 0x116b7, 7},
+	{0x1172b, 0x1172b, 9},
+	{0x11839, 0x11839, 9},
+	{0x1183a, 0x1183a, 7},
+	{0x1193d, 0x1193e, 9},
+	{0x11943, 0x11943, 7},
+	{0x119e0, 0x119e0, 9},
+	{0x11a34, 0x11a34, 9},
+	{0x11a47, 0x11a47, 9},
+	{0x11a99, 0x11a99, 9},
+	{0x11c3f, 0x11c3f, 9},
+	{0x11d42, 0x11d42, 7},
+	{0x11d44, 0x11d45, 9},
+	{0x11d97, 0x11d97, 9},
+	{0x11f41, 0x11f42, 9},
+	{0x16af0, 0x16af4, 1},
+	{0x16b30, 0x16b36, 230},
+	{0x16ff0, 0x16ff1, 6},
+	{0x1bc9e, 0x1bc9e, 1},
+	{0x1d165, 0x1d166, 216},
+	{0x1d167, 0x1d169, 1},
+	{0x1d16d, 0x1d16d, 226},
+	{0x1d16e, 0x1d172, 216},
+	{0x1d17b, 0x1d182, 220},
+	{0x1d185, 0x1d189, 230},
+	{0x1d18a, 0x1d18b, 220},
+	{0x1d1aa, 0x1d1ad, 230},
+	{0x1d242, 0x1d244, 230},
+	{0x1e000, 0x1e006, 230},
+	{0x1e008, 0x1e018, 230},
+	{0x1e01b, 0x1e021, 230},
+	{0x1e023, 0x1e024, 230},
+	{0x1e026, 0x1e02a, 230},
+	{0x1e08f, 0x1e08f, 230},
+	{0x1e130, 0x1e136, 230},
+	{0x1e2ae, 0x1e2ae, 230},
+	{0x1e2ec, 0x1e2ef, 230},
+	{0x1e4ec, 0x1e4ed, 232},
+	{0x1e4ee, 0x1e4ee, 220},
+	{0x1e4ef, 0x1e4ef, 230},
+	{0x1e8d0, 0x1e8d6, 220},
+	{0x1e944, 0x1e949, 230},
+	{0x1e94a, 0x1e94a, 7},
+};
+static const struct property ignorable[] = {
+	{0xad, 0xad, 1},
+	{0x34f, 0x34f, 1},
+	{0x61c, 0x61c, 1},
+	{0x115f, 0x1160, 1},
+	{0x17b4, 0x17b5, 1},
+	{0x180b, 0x180f, 1},
+	{0x200b, 0x200f, 1},
+	{0x202a, 0x202e, 1},
+	{0x2060, 0x206f, 1},
+	{0x3164, 0x3164, 1},
+	{0xfe00, 0xfe0f, 1},
+	{0xfeff, 0xfeff, 1},
+	{0xffa0, 0xffa0, 1},
+	{0xfff0, 0xfff8, 1},
+	{0x1bca0, 0x1bca3, 1},
+	{0x1d173, 0x1d17a, 1},
+	{0xe0000, 0xe0fff, 1},
+};
diff --git a/xfile/xfunicode.c b/xfile/xfunicode.c
new file mode 100644
index 0000000000..e6fa1115ef
--- /dev/null
+++ b/xfile/xfunicode.c
@@ -0,0 +1,349 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Preserve original UTF-8 spellings; compare independent portable keys. */
+#include "xfunicode.h"
+#include <stdint.h>
+#include <string.h>
+
+struct mapping {
+	uint32_t cp;
+	uint16_t offset;
+	uint8_t count;
+};
+struct property {
+	uint32_t first, last;
+	uint8_t value;
+};
+#include "xfunicode-data.inc"
+
+#define COUNT(a) (sizeof(a) / sizeof((a)[0]))
+/* A filesystem component is at most 255 original UTF-8 bytes. Unicode 15.1
+ * full per-scalar canonical decomposition and case folding expand to at most
+ * four code points; still check every insertion at runtime. */
+struct key {
+	uint32_t scalar[1020];
+	uint8_t order[1020];
+	size_t count;
+};
+
+static const struct mapping *mapping(const struct mapping *m, size_t size, uint32_t cp)
+{
+	size_t lo = 0;
+	while (lo < size) {
+		size_t mid = lo + (size - lo) / 2;
+		if (m[mid].cp < cp)
+			lo = mid + 1;
+		else if (m[mid].cp > cp)
+			size = mid;
+		else
+			return m + mid;
+	}
+	return NULL;
+}
+
+static unsigned property(const struct property *p, size_t size, uint32_t cp)
+{
+	size_t lo = 0;
+	while (lo < size) {
+		size_t mid = lo + (size - lo) / 2;
+		if (p[mid].last < cp)
+			lo = mid + 1;
+		else if (p[mid].first > cp)
+			size = mid;
+		else
+			return p[mid].value;
+	}
+	return 0;
+}
+
+static int next_scalar(const unsigned char **cursor, const unsigned char *end, uint32_t *value)
+{
+	const unsigned char *p = *cursor;
+	unsigned lead = *p++, n, minimum;
+	uint32_t cp;
+	if (lead < 0x80) {
+		*value = lead;
+		*cursor = p;
+		return 0;
+	}
+	if (lead >= 0xc2 && lead <= 0xdf) {
+		n = 1;
+		cp = lead & 0x1f;
+		minimum = 0x80;
+	} else if (lead >= 0xe0 && lead <= 0xef) {
+		n = 2;
+		cp = lead & 0x0f;
+		minimum = 0x800;
+	} else if (lead >= 0xf0 && lead <= 0xf4) {
+		n = 3;
+		cp = lead & 7;
+		minimum = 0x10000;
+	} else
+		return -1;
+	if ((size_t)(end - p) < n)
+		return -1;
+	while (n--) {
+		unsigned byte = *p++;
+		if ((byte & 0xc0) != 0x80)
+			return -1;
+		cp = (cp << 6) | (byte & 63);
+	}
+	if (cp < minimum || cp > 0x10ffff || (cp >= 0xd800 && cp <= 0xdfff))
+		return -1;
+	*value = cp;
+	*cursor = p;
+	return 0;
+}
+
+static int insert_scalar(struct key *out, uint32_t cp)
+{
+	unsigned ccc = cp < 128 ? 0 : property(canonical_class, COUNT(canonical_class), cp);
+	size_t i = out->count;
+	if (i >= COUNT(out->scalar))
+		return -1;
+	/* Stable canonical ordering never crosses a starter. */
+	while (ccc && i && out->order[i - 1] > ccc) {
+		out->scalar[i] = out->scalar[i - 1];
+		out->order[i] = out->order[i - 1];
+		i--;
+	}
+	out->scalar[i] = cp;
+	out->order[i] = (uint8_t)ccc;
+	out->count++;
+	return 0;
+}
+
+static int decompose(struct key *out, uint32_t cp)
+{
+	const struct mapping *m;
+	unsigned i;
+	if (cp >= 0xac00 && cp <= 0xd7a3) {
+		unsigned syllable = cp - 0xac00, tail = syllable % 28;
+		return insert_scalar(out, 0x1100 + syllable / 588) ||
+		       insert_scalar(out, 0x1161 + syllable % 588 / 28) ||
+		       (tail && insert_scalar(out, 0x11a7 + tail));
+	}
+	m = cp < 128 ? NULL : mapping(decompose_map, COUNT(decompose_map), cp);
+	if (!m)
+		return insert_scalar(out, cp);
+	for (i = 0; i < m->count; i++)
+		if (insert_scalar(out, decompose_values[m->offset + i]))
+			return -1;
+	return 0;
+}
+
+static int portable_key(const char *name, size_t n, struct key *out)
+{
+	struct key nfd;
+	const unsigned char *p = (const unsigned char *)name, *end = p + n;
+	size_t i;
+	if (n > 255)
+		return -1;
+	nfd.count = out->count = 0;
+	while (p < end) {
+		uint32_t cp;
+		if (next_scalar(&p, end, &cp))
+			return -1;
+		if (cp >= 128 && property(ignorable, COUNT(ignorable), cp))
+			continue;
+		if (decompose(&nfd, cp))
+			return -1;
+	}
+	/* D145 canonical caseless matching: NFD → full default folding → NFD.
+	 * Ordering before folding matters for U+0345. The additional ignorable
+	 * filter above conservatively accounts for filesystem name aliases. */
+	for (i = 0; i < nfd.count; i++) {
+		uint32_t cp = nfd.scalar[i];
+		const struct mapping *m = mapping(fold_map, COUNT(fold_map), cp);
+		unsigned j;
+		if (!m) {
+			if (decompose(out, cp))
+				return -1;
+		} else {
+			for (j = 0; j < m->count; j++)
+				if (decompose(out, fold_values[m->offset + j]))
+					return -1;
+		}
+	}
+	return 0;
+}
+
+static int word(const struct key *k, size_t n, const char *ascii)
+{
+	size_t i;
+	if (strlen(ascii) != n)
+		return 0;
+	for (i = 0; i < n; i++)
+		if (k->scalar[i] != (unsigned char)ascii[i])
+			return 0;
+	return 1;
+}
+
+int xfu_valid_component(const char *name, size_t n)
+{
+	struct key k;
+	const unsigned char *p = (const unsigned char *)name, *end = p + n;
+	size_t stem;
+	if (!n || n > 255 || portable_key(name, n, &k) || !k.count)
+		return 0;
+	while (p < end) {
+		uint32_t cp;
+		if (next_scalar(&p, end, &cp) || cp < 32 || (cp >= 0x7f && cp <= 0x9f) ||
+		    (cp < 128 && strchr("/\\:*?\"<>|", (int)cp)) || (cp & 0xffff) >= 0xfffe ||
+		    (cp >= 0xfdd0 && cp <= 0xfdef) || (cp >= 0x202a && cp <= 0x202e) ||
+		    (cp >= 0x2066 && cp <= 0x2069))
+			return 0;
+	}
+	if (k.scalar[k.count - 1] == '.' || k.scalar[k.count - 1] == ' ' ||
+	    (k.count >= 4 && word(&k, 4, ".git") && (k.count == 4 || k.scalar[4] == '~')) ||
+	    (k.count >= 5 && word(&k, 4, "git~")))
+		return 0;
+	for (stem = 0; stem < k.count && k.scalar[stem] != '.'; stem++)
+		;
+	while (stem && k.scalar[stem - 1] == ' ')
+		stem--;
+	if (word(&k, stem, "con") || word(&k, stem, "prn") || word(&k, stem, "aux") ||
+	    word(&k, stem, "nul") || word(&k, stem, "conin$") || word(&k, stem, "conout$"))
+		return 0;
+	if (stem == 4 && (word(&k, 3, "com") || word(&k, 3, "lpt"))) {
+		uint32_t d = k.scalar[3];
+		if ((d >= '0' && d <= '9') || d == 0xb9 || d == 0xb2 || d == 0xb3)
+			return 0;
+	}
+	return 1;
+}
+
+int xfu_cmp_component(const char *a, size_t an, const char *b, size_t bn)
+{
+	struct key ak, bk;
+	size_t i, n = an < bn ? an : bn;
+	/* Common ASCII names and legacy CJK spellings keep the old order. */
+	if (an == bn && !memcmp(a, b, an))
+		return 0;
+	for (i = 0; i < n; i++) {
+		unsigned x = (unsigned char)a[i], y = (unsigned char)b[i];
+		if ((x | y) >= 128)
+			break;
+		if (x >= 'A' && x <= 'Z')
+			x += 'a' - 'A';
+		if (y >= 'A' && y <= 'Z')
+			y += 'a' - 'A';
+		if (x != y)
+			return x < y ? -1 : 1;
+	}
+	if (i == n && an == bn)
+		return 0;
+	if (portable_key(a, an, &ak) || portable_key(b, bn, &bk)) {
+		int raw = memcmp(a, b, n);
+		return raw ? raw : (an > bn) - (an < bn);
+	}
+	n = ak.count < bk.count ? ak.count : bk.count;
+	for (i = 0; i < n; i++)
+		if (ak.scalar[i] != bk.scalar[i])
+			return ak.scalar[i] < bk.scalar[i] ? -1 : 1;
+	return (ak.count > bk.count) - (ak.count < bk.count);
+}
+
+static int compare_path(const char *a, const char *b, int prefix)
+{
+	for (;;) {
+		const char *ae = strchr(a, '/'), *be = strchr(b, '/');
+		size_t alen = ae ? (size_t)(ae - a) : strlen(a);
+		size_t blen = be ? (size_t)(be - b) : strlen(b);
+		int d = xfu_cmp_component(a, alen, b, blen);
+		if (d)
+			return d;
+		if (!ae || !be)
+			return prefix ? 0 : (ae != NULL) - (be != NULL);
+		a = ae + 1;
+		b = be + 1;
+	}
+}
+int xfu_cmp_path(const char *a, const char *b)
+{
+	return compare_path(a, b, 0);
+}
+int xfu_overlap(const char *a, const char *b)
+{
+	return !compare_path(a, b, 1);
+}
+
+static size_t encode_utf8(uint32_t cp, unsigned char out[4])
+{
+	if (cp < 128) {
+		out[0] = (uint8_t)cp;
+		return 1;
+	}
+	if (cp < 0x800) {
+		out[0] = 0xc0 | (cp >> 6);
+		out[1] = 0x80 | (cp & 63);
+		return 2;
+	}
+	if (cp < 0x10000) {
+		out[0] = 0xe0 | (cp >> 12);
+		out[1] = 0x80 | ((cp >> 6) & 63);
+		out[2] = 0x80 | (cp & 63);
+		return 3;
+	}
+	out[0] = 0xf0 | (cp >> 18);
+	out[1] = 0x80 | ((cp >> 12) & 63);
+	out[2] = 0x80 | ((cp >> 6) & 63);
+	out[3] = 0x80 | (cp & 63);
+	return 4;
+}
+
+/* Canonical, case-preserving semantic path for snapshot digests on filesystems
+ * that store canonically equivalent byte spellings. The manifest still records
+ * each exact original spelling. */
+int xfu_nfd_path(const unsigned char *p, size_t n, unsigned char *out, size_t cap, size_t *length)
+{
+	const unsigned char *end = p + n;
+	size_t used = 0;
+	while (p < end) {
+		struct key seg;
+		size_t i;
+		seg.count = 0;
+		while (p < end && *p != '/') {
+			uint32_t cp;
+			if (next_scalar(&p, end, &cp) || decompose(&seg, cp))
+				return -1;
+		}
+		for (i = 0; i < seg.count; i++) {
+			unsigned char utf[4];
+			size_t bytes = encode_utf8(seg.scalar[i], utf);
+			if (cap - used < bytes)
+				return -1;
+			memcpy(out + used, utf, bytes);
+			used += bytes;
+		}
+		if (p < end) {
+			if (used == cap)
+				return -1;
+			out[used++] = '/';
+			p++;
+		}
+	}
+	*length = used;
+	return 0;
+}
+
+int xfu_disk_alias(const char *existing, const char *component)
+{
+	struct key a, b;
+	size_t alen = strlen(existing), blen = strlen(component), i;
+	/* Most siblings already have a directly representable spelling. */
+	while (alen && (existing[alen - 1] == '.' || existing[alen - 1] == ' '))
+		alen--;
+	if (!xfu_cmp_component(existing, alen, component, blen))
+		return 1;
+	{ /* ordinary ASCII fast path */
+		for (i = 0; i < alen && (unsigned char)existing[i] < 128; i++)
+			;
+		if (i == alen)
+			return 0;
+	}
+	if (portable_key(existing, alen, &a) || portable_key(component, blen, &b))
+		return 0;
+	while (a.count && (a.scalar[a.count - 1] == '.' || a.scalar[a.count - 1] == ' '))
+		a.count--;
+	return a.count == b.count && !memcmp(a.scalar, b.scalar, a.count * sizeof(a.scalar[0]));
+}
diff --git a/xfile/xfunicode.h b/xfile/xfunicode.h
new file mode 100644
index 0000000000..c78d30e44b
--- /dev/null
+++ b/xfile/xfunicode.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_UNICODE_H
+#define XF_UNICODE_H
+#include <stddef.h>
+int xfu_valid_component(const char *, size_t);
+int xfu_cmp_component(const char *, size_t, const char *, size_t);
+int xfu_cmp_path(const char *, const char *);
+int xfu_disk_alias(const char *, const char *);
+int xfu_overlap(const char *, const char *);
+int xfu_nfd_path(const unsigned char *, size_t, unsigned char *, size_t, size_t *);
+#endif
diff --git a/xfile/xfvault.c b/xfile/xfvault.c
new file mode 100644
index 0000000000..2e6915389e
--- /dev/null
+++ b/xfile/xfvault.c
@@ -0,0 +1,2596 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Per-worktree encrypted item store. All record and object names are random
+ * identifiers. Private metadata is authenticated under the caller's wrap key. */
+#include "posix-dir.h"
+#include "xfvault.h"
+#include "xfcrypto.h"
+#include "xfunicode.h"
+#include "xfaudit.h"
+#include <sys/types.h>
+#include <sys/stat.h>
+#include <sys/file.h>
+#include <fcntl.h>
+#include <unistd.h>
+#include <dirent.h>
+#include <errno.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <strings.h>
+#include <time.h>
+#ifdef __linux__
+# include <sys/syscall.h>
+#endif
+#ifdef __APPLE__
+# include <sys/attr.h>
+#endif
+
+#define XV_CHUNK	(4U * 1024U * 1024U)
+#define XV_MAX_FILE	((uint64_t)64 << 30)
+#define XV_MAX_TREE	((uint64_t)100 << 30)
+#define XV_MAX_ITEMS	100000U
+#define XV_MAX_MANIFEST (16U << 20)
+#define XV_META		(XV_PATH + XV_ACL * 64 + 256)
+#define DIRFLAGS	(O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
+#define FILEFLAGS	(O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC)
+struct record {
+	struct xv_item item;
+	unsigned char owner[32], key[32], digest[32], applied[32], acl[XV_ACL][32], via[XV_ACL][32];
+	unsigned n, nvia, has_applied, link_default;
+};
+struct locked {
+	int dir, lock;
+	const struct xv_ctx *ctx;
+};
+static int write_all(int fd, const void *data, size_t n)
+{
+	const unsigned char *p = data;
+	while (n) {
+		ssize_t r = write(fd, p, n);
+		if (r < 0 && errno == EINTR)
+			continue;
+		if (r <= 0)
+			return -1;
+		p += r;
+		n -= (size_t)r;
+	}
+	return 0;
+}
+static int read_all(int fd, void *data, size_t n)
+{
+	unsigned char *p = data;
+	while (n) {
+		ssize_t r = read(fd, p, n);
+		if (r < 0 && errno == EINTR)
+			continue;
+		if (r <= 0)
+			return -1;
+		p += r;
+		n -= (size_t)r;
+	}
+	return 0;
+}
+static int eof(int fd)
+{
+	char b;
+	ssize_t r;
+	do {
+		r = read(fd, &b, 1);
+	} while (r < 0 && errno == EINTR);
+	return r == 0;
+}
+static void put64(unsigned char *p, uint64_t v)
+{
+	int i;
+	for (i = 7; i >= 0; i--) {
+		p[i] = (unsigned char)v;
+		v >>= 8;
+	}
+}
+static uint64_t get64(const unsigned char *p)
+{
+	uint64_t v = 0;
+	int i;
+	for (i = 0; i < 8; i++)
+		v = (v << 8) | p[i];
+	return v;
+}
+static void put32(unsigned char *p, uint32_t v)
+{
+	p[0] = v >> 24;
+	p[1] = v >> 16;
+	p[2] = v >> 8;
+	p[3] = v;
+}
+static uint32_t get32(const unsigned char *p)
+{
+	return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
+}
+static void objname(char name[36], char type, const unsigned char id[16])
+{
+	static const char hex[] = "0123456789abcdef";
+	int i;
+	name[0] = type;
+	name[1] = '-';
+	for (i = 0; i < 16; i++) {
+		name[2 + 2 * i] = hex[id[i] >> 4];
+		name[3 + 2 * i] = hex[id[i] & 15];
+	}
+	name[34] = 0;
+}
+static int newname(char name[36], char type)
+{
+	unsigned char id[16];
+	if (xf_random(id, sizeof(id)))
+		return -1;
+	objname(name, type, id);
+	return 0;
+}
+static int legacy_component_ok(const unsigned char *s, size_t n)
+{
+	size_t i;
+	if (!n || n > 255 || s[n - 1] == '.' || s[n - 1] == ' ' ||
+	    (n >= 4 && !strncasecmp((const char *)s, ".git", 4) && (n == 4 || s[4] == '~')) ||
+	    (n >= 5 && !strncasecmp((const char *)s, "git~", 4)))
+		return 0;
+	for (i = 0; i < n; i++) {
+		unsigned c = s[i];
+		if (c < 128) {
+			if (c < 32 || c == 127 || strchr("\\:*?\"<>|", c))
+				return 0;
+		} else {
+			/* Conservative portable set: ASCII plus unified CJK ideographs.
+			 * Other Unicode needs normalization and portable case folding. */
+			unsigned cp;
+			if (c < 0xe0 || c > 0xef || i + 2 >= n ||
+			    (s[i + 1] & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80)
+				return 0;
+			cp = ((c & 15) << 12) | ((s[i + 1] & 63) << 6) | (s[i + 2] & 63);
+			if (cp < 0x4e00 || cp > 0x9fff)
+				return 0;
+			i += 2;
+		}
+	}
+	{
+		size_t stem = 0;
+		while (stem < n && s[stem] != '.')
+			stem++;
+		if ((stem == 3 && (!strncasecmp((const char *)s, "con", 3) ||
+				   !strncasecmp((const char *)s, "prn", 3) || !strncasecmp((const char *)s, "nul", 3) ||
+				   !strncasecmp((const char *)s, "aux", 3))) ||
+		    (stem == 4 && (!strncasecmp((const char *)s, "com", 3) || !strncasecmp((const char *)s, "lpt", 3)) &&
+		     s[3] >= '0' && s[3] <= '9'))
+			return 0;
+	}
+	return 1;
+}
+static int path_ok(const char *path, int legacy)
+{
+	const char *s = path, *end;
+	unsigned depth = 0;
+	if (!s || !*s || strlen(s) >= XV_PATH)
+		return 0;
+	for (;;) {
+		if (++depth > 128)
+			return 0;
+		end = strchr(s, '/');
+		if (!xfu_valid_component(s, end ? (size_t)(end - s) : strlen(s)) &&
+		    !(legacy && legacy_component_ok((const unsigned char *)s, end ? (size_t)(end - s) : strlen(s))))
+			return 0;
+		if (!end)
+			return 1;
+		s = end + 1;
+	}
+}
+int xv_path_ok(const char *path)
+{
+	return path_ok(path, 0);
+}
+int xv_stored_path_ok(const char *path)
+{
+	return path_ok(path, 1);
+}
+
+/* Authenticated old records remain listable and removable even if their names
+ * are now excluded by stronger device-name rules. New capture/application
+ * always validates the current rules. */
+static int no_sibling_alias(int dir, const char *component)
+{
+	DIR *d;
+	struct dirent *e;
+	int fd = openat(dir, ".", DIRFLAGS), rc = 0;
+	unsigned matches = 0;
+	if (fd < 0)
+		return -1;
+	d = fdopendir(fd);
+	if (!d) {
+		close(fd);
+		return -1;
+	}
+	for (;;) {
+		struct stat requested, actual;
+		errno = 0;
+		e = readdir(d);
+		if (!e) {
+			if (errno)
+				rc = -1;
+			break;
+		}
+		if (!xfu_disk_alias(e->d_name, component))
+			continue;
+		if (++matches != 1) {
+			rc = -1;
+			break;
+		}
+		if (!strcmp(e->d_name, component))
+			continue;
+		/* A normalizing filesystem may return an equivalent spelling
+		 * even for a just-created name. Accept only one matching inode
+		 * which the filesystem itself resolves using the requested name. */
+		if (fstatat(dir, component, &requested, AT_SYMLINK_NOFOLLOW) ||
+		    fstatat(dir, e->d_name, &actual, AT_SYMLINK_NOFOLLOW) ||
+		    requested.st_dev != actual.st_dev || requested.st_ino != actual.st_ino) {
+			rc = -1;
+			break;
+		}
+	}
+	closedir(d);
+	if (rc)
+		errno = EEXIST;
+	return rc;
+}
+
+/* Open a path's parent one component at a time. Never follow a symlink. */
+static int parent_at(int root, const char *path, int create, char leaf[256])
+{
+	char tmp[XV_PATH], *p, *slash;
+	int cur = openat(root, ".", DIRFLAGS);
+	if (!xv_path_ok(path) || cur < 0) {
+		if (cur >= 0)
+			close(cur);
+		errno = EINVAL;
+		return -1;
+	}
+	memcpy(tmp, path, strlen(path) + 1);
+	p = tmp;
+	while ((slash = strchr(p, '/')) != NULL) {
+		int next;
+		*slash = 0;
+		if (create && no_sibling_alias(cur, p)) {
+			close(cur);
+			errno = EEXIST;
+			return -1;
+		}
+		next = openat(cur, p, DIRFLAGS);
+		if (next < 0 && create && errno == ENOENT &&
+		    (!mkdirat(cur, p, 0700) || errno == EEXIST))
+			next = openat(cur, p, DIRFLAGS);
+		close(cur);
+		if (next < 0)
+			return -1;
+		cur = next;
+		p = slash + 1;
+	}
+	if (create && no_sibling_alias(cur, p)) {
+		close(cur);
+		errno = EEXIST;
+		return -1;
+	}
+	memcpy(leaf, p, strlen(p) + 1);
+	return cur;
+}
+#define PAIR_INTENT "pair-grants"
+#define PAIR_HEADER 36U /* magic and recipient public key */
+#define PAIR_ENTRY 40U  /* share ID, version ID and expected policy epoch */
+static int recover_pair(struct locked *l);
+static int recover_pending(struct locked *l);
+static int audit_replay(struct locked *l);
+static int enter(struct locked *l, const struct xv_ctx *c, int write_lock)
+{
+	struct stat st;
+	l->ctx = c;
+	l->lock = -1;
+	l->dir = open(c->store, DIRFLAGS);
+	if (l->dir < 0)
+		return 7;
+	if (fstat(l->dir, &st) || st.st_uid != geteuid() || (st.st_mode & 077))
+		goto fail;
+	l->lock = openat(l->dir, "lock", O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
+	if (l->lock < 0 || fstat(l->lock, &st) || !S_ISREG(st.st_mode) ||
+	    st.st_uid != geteuid() || (st.st_mode & 077))
+		goto fail;
+	if (flock(l->lock, write_lock ? LOCK_EX : LOCK_SH))
+		goto fail;
+	/* After a crash a reader can be the first to reopen the vault. Do
+	 * not serve a partially applied batch. flock upgrade can race, so
+	 * recovery re-reads the journal once the exclusive lock is held. */
+	if (!write_lock) {
+		if (!fstatat(l->dir, PAIR_INTENT, &st, AT_SYMLINK_NOFOLLOW)) {
+			if (flock(l->lock, LOCK_EX))
+				goto fail;
+			write_lock = 1;
+		} else if (errno != ENOENT)
+			goto fail;
+	}
+	if (write_lock) {
+		int rc = audit_replay(l);
+		if (!rc)
+			rc = recover_pending(l);
+		if (!rc)
+			rc = recover_pair(l);
+		if (rc) {
+			close(l->lock);
+			close(l->dir);
+			return rc;
+		}
+	}
+	return 0;
+fail:
+	if (l->lock >= 0)
+		close(l->lock);
+	close(l->dir);
+	return 7;
+}
+static void leave(struct locked *l)
+{
+	close(l->lock);
+	close(l->dir);
+}
+/* Withdrawal invalidates work already in flight. The existing lock inode is
+ * stable across processes. Empty legacy locks have all-zero generation. */
+static int transfer_generation(struct locked *l, unsigned char out[16], int renew)
+{
+	ssize_t n;
+	if (lseek(l->lock, 0, SEEK_SET) < 0)
+		return 7;
+	if (renew)
+		return xf_random(out, 16) || write_all(l->lock, out, 16) || fsync(l->lock) ? 7 : 0;
+	do {
+		n = read(l->lock, out, 16);
+	} while (n < 0 && errno == EINTR);
+	if (!n)
+		memset(out, 0, 16);
+	return n == 0 || n == 16 ? 0 : 7;
+}
+
+int xv_begin_transfer(struct xv_ctx *ctx, struct xv_transfer *transfer)
+{
+	struct locked l;
+	int rc = enter(&l, ctx, 0);
+	if (!rc) {
+		rc = transfer_generation(&l, transfer->generation, 0);
+		leave(&l);
+	}
+	if (!rc)
+		ctx->transfer = transfer;
+	return rc;
+}
+
+/* Atomic exchange requires matching volumes. Check the closest existing
+ * parent, including mounts below the checkout, before requesting the body. */
+int xv_can_apply(const struct xv_ctx *c, const char *path)
+{
+	struct stat store, dest;
+	char buf[XV_PATH], *p, *next;
+	int fd, rc = 0;
+	if (!xv_path_ok(path) || stat(c->store, &store))
+		return 7;
+	fd = open(c->root, DIRFLAGS);
+	if (fd < 0)
+		return 7;
+	memcpy(buf, path, strlen(path) + 1);
+	for (p = buf; (next = strchr(p, '/')); p = next + 1) {
+		int child;
+		*next = 0;
+		child = openat(fd, p, DIRFLAGS);
+		if (child < 0) {
+			if (errno != ENOENT)
+				rc = 3;
+			break;
+		}
+		close(fd);
+		fd = child;
+	}
+	if (!rc && fstat(fd, &dest))
+		rc = 7;
+	if (!rc && dest.st_dev != store.st_dev) {
+		fputs("xfile: set XFILE_VAULT_DIR to an owner-only directory outside the checkout on the target filesystem for atomic materialization, or use --sealed-only\n", stderr);
+		rc = 7;
+	}
+	close(fd);
+	return rc;
+}
+
+static int timed_out(uint64_t expires)
+{
+	time_t now = time(NULL);
+	return now < 0 || (expires && (uint64_t)now >= expires);
+}
+static size_t encode_record(const struct record *r, unsigned char *p)
+{
+	unsigned char *s = p;
+	size_t len = strlen(r->item.path);
+	/* Only a newly opted-in local directory uses XVM3. XVM1/XVM2
+	 * cannot distinguish an ordinary registration from --local-only. */
+	memcpy(p, r->link_default ? "XVM3" : "XVM2", 4);
+	p += 4;
+	memcpy(p, r->item.share, 16);
+	p += 16;
+	memcpy(p, r->item.version, 16);
+	p += 16;
+	put64(p, r->item.epoch);
+	p += 8;
+	put64(p, r->item.expires);
+	p += 8;
+	put64(p, r->item.bytes);
+	p += 8;
+	*p++ = r->item.kind;
+	*p++ = r->item.received;
+	*p++ = r->has_applied;
+	*p++ = r->n;
+	memcpy(p, r->owner, 32);
+	p += 32;
+	memcpy(p, r->key, 32);
+	p += 32;
+	memcpy(p, r->digest, 32);
+	p += 32;
+	memcpy(p, r->applied, 32);
+	p += 32;
+	memcpy(p, r->acl, r->n * 32);
+	p += r->n * 32;
+	*p++ = r->nvia;
+	memcpy(p, r->via, r->nvia * 32);
+	p += r->nvia * 32;
+	memcpy(p, r->item.path, len + 1);
+	p += len + 1;
+	return (size_t)(p - s);
+}
+static int decode_record(struct record *r, const unsigned char *p, size_t n)
+{
+	const unsigned char *end = p + n;
+	int has_delegates;
+	memset(r, 0, sizeof(*r));
+	if (n < 193 || (memcmp(p, "XVM1", 4) && memcmp(p, "XVM2", 4) && memcmp(p, "XVM3", 4)))
+		return 6;
+	r->link_default = p[3] == '3';
+	has_delegates = p[3] != '1';
+	p += 4;
+	memcpy(r->item.share, p, 16);
+	p += 16;
+	memcpy(r->item.version, p, 16);
+	p += 16;
+	r->item.epoch = get64(p);
+	p += 8;
+	r->item.expires = get64(p);
+	p += 8;
+	r->item.bytes = get64(p);
+	p += 8;
+	r->item.kind = *p++;
+	r->item.received = *p++;
+	r->has_applied = *p++;
+	r->n = *p++;
+	if (r->n > XV_ACL || (r->item.kind != 'f' && r->item.kind != 'd') ||
+	    r->has_applied > 1 || r->item.received > 1 || (size_t)(end - p) < 129 + r->n * 32)
+		return 6;
+	memcpy(r->owner, p, 32);
+	memcpy(r->item.owner, p, 32);
+	p += 32;
+	memcpy(r->key, p, 32);
+	p += 32;
+	memcpy(r->digest, p, 32);
+	memcpy(r->item.digest, p, 32);
+	p += 32;
+	memcpy(r->applied, p, 32);
+	p += 32;
+	r->item.materialized = r->has_applied && !memcmp(r->applied, r->digest, 32);
+	memcpy(r->acl, p, r->n * 32);
+	p += r->n * 32;
+	if (has_delegates) {
+		r->nvia = *p++;
+		if (r->nvia > XV_ACL || (size_t)(end - p) < 1 + r->nvia * 32)
+			return 6;
+		memcpy(r->via, p, r->nvia * 32);
+		p += r->nvia * 32;
+	}
+	if (r->link_default && (r->item.received || r->item.kind != 'd' || r->n || r->nvia))
+		return 6;
+	if ((size_t)(end - p) > XV_PATH || end[-1] || memchr(p, 0, (size_t)(end - p - 1)) ||
+	    !xv_stored_path_ok((const char *)p))
+		return 6;
+	memcpy(r->item.path, p, (size_t)(end - p));
+	return 0;
+}
+static int meta_key(const struct locked *l, const unsigned char salt[32], unsigned char out[32])
+{
+	const char label[] = "Git XFile private item metadata v1";
+	return xf_hkdf(salt, 32, l->ctx->wrap, 32, label, sizeof(label) - 1, out, 32);
+}
+static int put_named(struct locked *l, const struct record *r, char type)
+{
+	char tmp[36], name[36];
+	unsigned char buf[XV_META], salt[32], key[32], tag[16], nonce[12] = { 0 };
+	size_t n = encode_record(r, buf);
+	int fd = -1, rc = 7;
+	objname(name, type, r->item.share);
+	if (newname(tmp, 't') || xf_random(salt, 32) || meta_key(l, salt, key) ||
+	    xf_seal(key, nonce, name, 34, buf, n, buf, tag))
+		goto out;
+	fd = openat(l->dir, tmp, O_EXCL | O_WRONLY | O_CREAT | O_CLOEXEC, 0600);
+	if (fd < 0)
+		goto out;
+	if (!write_all(fd, salt, 32) && !write_all(fd, buf, n) && !write_all(fd, tag, 16) &&
+	    !fsync(fd) && !renameat(l->dir, tmp, l->dir, name))
+		rc = fsync(l->dir) ? 7 : 0;
+	close(fd);
+	unlinkat(l->dir, tmp, 0);
+out:
+	xf_wipe(key, sizeof(key));
+	xf_wipe(buf, sizeof(buf));
+	return rc;
+}
+static int get_record(struct locked *l, const char *name, struct record *r)
+{
+	unsigned char buf[XV_META], salt[32], key[32], tag[16], nonce[12] = { 0 };
+	struct stat st;
+	int fd = openat(l->dir, name, FILEFLAGS), rc = 6;
+	if (fd < 0)
+		return errno == ENOENT ? 5 : 7;
+	if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_size < 48 || st.st_size > (off_t)(sizeof(buf) + 48))
+		goto out;
+	{
+		size_t n = (size_t)st.st_size - 48;
+		if (read_all(fd, salt, 32) || read_all(fd, buf, n) || read_all(fd, tag, 16) ||
+		    !eof(fd) || meta_key(l, salt, key) || xf_open(key, nonce, name, 34, buf, n, tag, buf))
+			goto out;
+		rc = decode_record(r, buf, n);
+		if (!rc) {
+			char actual[36];
+			objname(actual, *name, r->item.share);
+			if (strcmp(actual, name))
+				rc = 6;
+		}
+	}
+out:
+	close(fd);
+	xf_wipe(key, sizeof(key));
+	xf_wipe(buf, sizeof(buf));
+	return rc;
+}
+static void record_digest(const struct record *r, unsigned char out[32])
+{
+	unsigned char buf[XV_META];
+	size_t len = encode_record(r, buf);
+	xf_sha256(buf, len, out);
+	xf_wipe(buf, len);
+}
+static int audit_probe(void *arg, unsigned char mode, const struct xv_event *event,
+		       unsigned char digest[32], int *present)
+{
+	struct locked *l = arg;
+	char name[36];
+	if (mode == 'G') {
+		struct stat st;
+		objname(name, 'v', event->version);
+		*present = !fstatat(l->dir, name, &st, AT_SYMLINK_NOFOLLOW);
+		return *present || errno == ENOENT ? 0 : 7;
+	} else {
+		struct record r;
+		int rc;
+		objname(name, 'm', event->share);
+		rc = get_record(l, name, &r);
+		*present = !rc;
+		if (!rc)
+			record_digest(&r, digest);
+		xf_wipe(&r, sizeof(r));
+		return rc == 5 ? 0 : rc;
+	}
+}
+static int audit_replay(struct locked *l)
+{
+	return xfa_recover(l->dir, l->ctx->wrap, audit_probe, l);
+}
+static int audit_begin(struct locked *l, const struct record *r, const char *operation,
+		       unsigned char mode, unsigned changes, const unsigned char desired[32])
+{
+	struct xv_event e;
+	int rc;
+	memset(&e, 0, sizeof(e));
+	memcpy(e.operation, operation, strlen(operation) + 1);
+	memcpy(e.path, r->item.path, strlen(r->item.path) + 1);
+	memcpy(e.share, r->item.share, 16);
+	memcpy(e.version, r->item.version, 16);
+	e.epoch = r->item.epoch;
+	e.changes = changes;
+	e.recipients = r->n;
+	e.delegates = r->nvia;
+	memcpy(e.acl, r->acl, r->n * 32);
+	memcpy(e.via, r->via, r->nvia * 32);
+	rc = xfa_prepare(l->dir, l->ctx->wrap, mode, desired, &e);
+	xf_wipe(&e, sizeof(e));
+	return rc;
+}
+static int put_record(struct locked *l, const struct record *r)
+{
+	struct record old;
+	char name[36];
+	unsigned char desired[32], before[32];
+	unsigned changes = 0;
+	int rc, exists;
+	const char *operation;
+	objname(name, 'm', r->item.share);
+	rc = get_record(l, name, &old);
+	exists = !rc;
+	if (rc && rc != 5)
+		goto out;
+	record_digest(r, desired);
+	if (exists) {
+		record_digest(&old, before);
+		if (!memcmp(desired, before, 32)) {
+			rc = 0;
+			goto out;
+		}
+	}
+	if (!exists || memcmp(old.item.version, r->item.version, 16))
+		changes |= XV_AUDIT_CONTENT;
+	if ((!exists && (r->n || r->link_default)) ||
+	    (exists && (old.link_default != r->link_default || old.n != r->n || memcmp(old.acl, r->acl, r->n * 32))))
+		changes |= XV_AUDIT_ACL;
+	if ((!exists && r->nvia) || (exists && (old.nvia != r->nvia || memcmp(old.via, r->via, r->nvia * 32))))
+		changes |= XV_AUDIT_DELEGATES;
+	if ((!exists && r->item.expires) || (exists && old.item.expires != r->item.expires))
+		changes |= XV_AUDIT_TTL;
+	if (r->has_applied && (!exists || !old.has_applied || memcmp(old.applied, r->applied, 32)))
+		changes |= XV_AUDIT_APPLIED;
+	if (r->item.received)
+		operation = changes & XV_AUDIT_APPLIED ? "materialize" : "receive-sealed";
+	else if (!exists)
+		operation = "publish";
+	else
+		operation = changes & XV_AUDIT_CONTENT ? "publish-version" : "change-policy";
+	rc = audit_begin(l, r, operation, 'M', changes, desired);
+	if (!rc) {
+		int mutated = put_named(l, r, 'm');
+		rc = audit_replay(l);
+		if (!rc)
+			rc = mutated;
+	}
+out:
+	xf_wipe(&old, sizeof(old));
+	xf_wipe(before, sizeof(before));
+	xf_wipe(desired, sizeof(desired));
+	return rc;
+}
+int xv_audit(const struct xv_ctx *c, xv_event_cb fn, void *arg)
+{
+	struct locked l;
+	int rc = enter(&l, c, 1);
+	if (!rc) {
+		rc = xfa_read(l.dir, c->wrap, fn, arg);
+		leave(&l);
+	}
+	return rc;
+}
+
+static int valid_name(const char *s, char type)
+{
+	return strlen(s) == 34 && s[0] == type && s[1] == '-' && strspn(s + 2, "0123456789abcdef") == 32;
+}
+typedef int (*walk_record)(struct locked *, const char *, struct record *, void *);
+static int records(struct locked *l, walk_record fn, void *arg)
+{
+	int fd = openat(l->dir, ".", DIRFLAGS), rc = 0;
+	DIR *dir;
+	struct dirent *e;
+	if (fd < 0)
+		return 7;
+	dir = fdopendir(fd);
+	if (!dir) {
+		close(fd);
+		return 7;
+	}
+	for (;;) {
+		struct record r;
+		errno = 0;
+		e = readdir(dir);
+		if (!e) {
+			if (errno)
+				rc = 7;
+			break;
+		}
+		if (!valid_name(e->d_name, 'm'))
+			continue;
+		rc = get_record(l, e->d_name, &r);
+		if (!rc)
+			rc = fn(l, e->d_name, &r, arg);
+		xf_wipe(&r, sizeof(r));
+		if (rc)
+			break;
+	}
+	closedir(dir);
+	return rc;
+}
+static int visible(const struct xv_ctx *ctx, const struct record *r, const unsigned char *peer)
+{
+	unsigned i;
+	if (!peer)
+		return 1;
+	if (r->item.received || timed_out(r->item.expires))
+		return 0;
+	if (ctx->link) {
+		const struct xv_link_grant *link = ctx->link;
+		if (memcmp(peer, link->peer, 32))
+			return 0;
+		if (r->item.kind == 'f' && (link->count != 1 || !link->file_recipient ||
+					    memcmp(peer, link->file_recipient, 32)))
+			return 0;
+		/* An explicit group publication names an immutable record. A new
+		 * version, an ACL change, expiry or withdrawal invalidates it. */
+		for (size_t j = 0; j < link->count; j++) {
+			const struct xv_item *offer = &link->offers[j];
+			if (offer->kind == r->item.kind && offer->epoch == r->item.epoch &&
+			    !memcmp(offer->share, r->item.share, 16) &&
+			    !memcmp(offer->version, r->item.version, 16))
+				return 1;
+		}
+		if (link->count)
+			return 0;
+	}
+	for (i = 0; i < r->n; i++)
+		if (!memcmp(r->acl[i], peer, 32))
+			return 1;
+	return 0;
+}
+struct list_arg {
+	const unsigned char *peer;
+	xv_cb cb;
+	void *data;
+	int default_only;
+};
+static int list_record(struct locked *l, const char *name, struct record *r, void *arg)
+{
+	struct list_arg *a = arg;
+	(void)l;
+	(void)name;
+	if ((a->default_only && !r->link_default) || !visible(l->ctx, r, a->peer))
+		return 0;
+	return a->cb(&r->item, a->data);
+}
+static int list_items(const struct xv_ctx *c, const unsigned char *peer, xv_cb fn, void *arg,
+		      int default_only)
+{
+	struct locked l;
+	struct list_arg a = { peer, fn, arg, default_only };
+	int rc = enter(&l, c, 0);
+	if (rc)
+		return rc;
+	rc = records(&l, list_record, &a);
+	leave(&l);
+	return rc;
+}
+int xv_list(const struct xv_ctx *c, const unsigned char *peer, xv_cb fn, void *arg)
+{
+	return list_items(c, peer, fn, arg, 0);
+}
+
+int xv_list_linkable(const struct xv_ctx *c, xv_cb fn, void *arg)
+{
+	return list_items(c, NULL, fn, arg, 1);
+}
+/* A catalog is encrypted under one key. Verify its selected records by
+ * authenticated share ID before a new reader receives that key. No scan of
+ * the worktree, payloads, or unrelated registrations is necessary. */
+int xv_check_publication(const struct xv_ctx *c, const struct xv_item *items, size_t nr)
+{
+	struct locked l;
+	struct record r;
+	uint64_t earliest = 0;
+	size_t i;
+	int rc;
+
+	if (!items || !nr || nr > XV_PAIR_MAX)
+		return 3;
+	rc = enter(&l, c, 0);
+	if (rc)
+		return rc;
+	for (i = 0; i < nr; i++) {
+		const struct xv_item *expected = &items[i];
+		char name[36];
+		objname(name, 'm', expected->share);
+		rc = get_record(&l, name, &r);
+		if (rc == 5) /* withdrawn */
+			rc = 3;
+		if (rc)
+			break;
+		if (r.item.received || r.item.kind != expected->kind ||
+		    r.item.epoch != expected->epoch ||
+		    memcmp(r.item.version, expected->version, sizeof(expected->version)) ||
+		    memcmp(r.item.digest, expected->digest, sizeof(expected->digest)) ||
+		    strcmp(r.item.path, expected->path)) {
+			rc = 3;
+			break;
+		}
+		if (r.item.expires && (!earliest || r.item.expires < earliest))
+			earliest = r.item.expires;
+	}
+	if (!rc && timed_out(earliest))
+		rc = 3;
+	xf_wipe(&r, sizeof(r));
+	leave(&l);
+	return rc;
+}
+struct lookup {
+	const char *path;
+	struct record *out;
+	int found, overlap;
+};
+static int lookup_record(struct locked *l, const char *name, struct record *r, void *arg)
+{
+	struct lookup *a = arg;
+	(void)l;
+	(void)name;
+	if (!strcmp(a->path, r->item.path)) {
+		if (a->found)
+			return 6;
+		*a->out = *r;
+		a->found = 1;
+	} else if (xfu_overlap(a->path, r->item.path))
+		a->overlap = 1;
+	return 0;
+}
+static int lookup(struct locked *l, const char *path, struct record *r, int *found)
+{
+	struct lookup a = { path, r, 0, 0 };
+	int rc = records(l, lookup_record, &a);
+	*found = a.found;
+	return rc ? rc : (a.overlap ? 3 : 0);
+}
+/* Object stream. AAD binds role, length, sequence number and both identifiers.
+ * Entries and body chunks use separate domain-derived keys. */
+struct manifest {
+	unsigned char *p;
+	size_t n, cap, entries, blocks;
+	char path[XV_PATH];
+	int executable, pending;
+	uint64_t size;
+	struct xf_sha256_ctx file_hash;
+};
+static int append_json(struct manifest *j, const void *buf, size_t n)
+{
+	if (n > XV_MAX_MANIFEST - j->n)
+		return 2;
+	if (j->n + n > j->cap) {
+		unsigned char *p;
+		size_t cap = j->cap ? j->cap * 2 : 512;
+		while (cap < j->n + n)
+			cap *= 2;
+		p = realloc(j->p, cap);
+		if (!p)
+			return 7;
+		j->p = p;
+		j->cap = cap;
+	}
+	memcpy(j->p + j->n, buf, n);
+	j->n += n;
+	return 0;
+}
+static int json_text(struct manifest *j, const char *s)
+{
+	return append_json(j, s, strlen(s));
+}
+static int json_hex(struct manifest *j, const unsigned char digest[32])
+{
+	static const char hex[] = "0123456789abcdef";
+	unsigned char s[64];
+	unsigned i;
+	for (i = 0; i < 32; i++) {
+		s[2 * i] = hex[digest[i] >> 4];
+		s[2 * i + 1] = hex[digest[i] & 15];
+	}
+	return append_json(j, s, sizeof(s));
+}
+static int json_num(struct manifest *j, uint64_t num)
+{
+	char buf[32];
+	int n = snprintf(buf, sizeof(buf), "%llu", (unsigned long long)num);
+	return n < 0 || (size_t)n >= sizeof(buf) ? 7 : append_json(j, buf, (size_t)n);
+}
+/* Paths have already passed xv_path_ok: no quote, backslash or control code.
+ * Therefore all path bytes are emitted verbatim as UTF-8 JSON strings. */
+static int json_file_end(struct manifest *j)
+{
+	unsigned char digest[32];
+	int rc;
+	if (!j->pending)
+		return 0;
+	j->pending = 0;
+	xf_sha256_final(&j->file_hash, digest);
+	rc = json_text(j, j->executable ? "],\"executable\":true,\"path\":\"" : "],\"executable\":false,\"path\":\"");
+	if (!rc)
+		rc = json_text(j, j->path);
+	if (!rc)
+		rc = json_text(j, "\",\"sha256\":\"");
+	if (!rc)
+		rc = json_hex(j, digest);
+	if (!rc)
+		rc = json_text(j, "\",\"size\":");
+	if (!rc)
+		rc = json_num(j, j->size);
+	if (!rc)
+		rc = json_text(j, ",\"type\":\"file\"}");
+	return rc;
+}
+static int json_entry(struct manifest *j, const char *path, char kind, int executable, uint64_t size)
+{
+	int rc = json_file_end(j);
+	if (!rc)
+		rc = json_text(j, j->entries++ ? "," : "{\"entries\":[");
+	if (rc)
+		return rc;
+	if (kind == 'd') {
+		rc = json_text(j, "{\"path\":\"");
+		if (!rc)
+			rc = json_text(j, path);
+		if (!rc)
+			rc = json_text(j, "\",\"type\":\"directory\"}");
+		return rc;
+	}
+	memcpy(j->path, path, strlen(path) + 1);
+	j->size = size;
+	j->executable = executable;
+	j->blocks = 0;
+	j->pending = 1;
+	xf_sha256_init(&j->file_hash);
+	return json_text(j, "{\"blocks\":[");
+}
+static int json_block(struct manifest *j, uint32_t n, const unsigned char digest[32], const unsigned char cipher[32])
+{
+	int rc = json_text(j, j->blocks++ ? ",{\"cipherSha256\":\"" : "{\"cipherSha256\":\"");
+	if (!rc)
+		rc = json_hex(j, cipher);
+	if (!rc)
+		rc = json_text(j, "\",\"sha256\":\"");
+	if (!rc)
+		rc = json_hex(j, digest);
+	if (!rc)
+		rc = json_text(j, "\",\"size\":");
+	if (!rc)
+		rc = json_num(j, n);
+	if (!rc)
+		rc = json_text(j, "}");
+	return rc;
+}
+static int json_end(struct manifest *j, const char *root, char kind)
+{
+	int rc = json_file_end(j);
+	if (!rc)
+		rc = json_text(j, kind == 'd' ? "],\"kind\":\"directory\",\"rootName\":\"" :
+						"],\"kind\":\"file\",\"rootName\":\"");
+	if (!rc)
+		rc = json_text(j, root);
+	if (!rc)
+		rc = json_text(j, "\",\"v\":1}");
+	return rc;
+}
+static void cipher_digest(const unsigned char *cipher, size_t n, const unsigned char tag[16], unsigned char out[32])
+{
+	struct xf_sha256_ctx sha;
+	xf_sha256_init(&sha);
+	xf_sha256_update(&sha, cipher, n);
+	xf_sha256_update(&sha, tag, 16);
+	xf_sha256_final(&sha, out);
+}
+
+struct stream {
+	int fd;
+	unsigned char *buf, dk[32], mk[32], id[32];
+	uint64_t seq, bytes;
+	uint32_t count, metadata;
+	struct xf_sha256_ctx sha;
+	struct manifest json;
+	unsigned char cipher[32];
+};
+static int stream_init(struct stream *s, int fd, const struct record *r)
+{
+	memset(s, 0, sizeof(*s));
+	s->fd = fd;
+	memcpy(s->id, r->item.share, 16);
+	memcpy(s->id + 16, r->item.version, 16);
+	s->buf = malloc(XV_CHUNK);
+	if (!s->buf)
+		return 7;
+	xf_sha256_init(&s->sha);
+	if (xf_hkdf(s->id, sizeof(s->id), r->key, 32, "XFile:v1:manifest", 17, s->mk, 32) ||
+	    xf_hkdf(s->id, sizeof(s->id), r->key, 32, "XFile:v1:contents", 17, s->dk, 32)) {
+		free(s->buf);
+		return 7;
+	}
+	return 0;
+}
+static void stream_clear(struct stream *s)
+{
+	if (s->json.p) {
+		xf_wipe(s->json.p, s->json.n);
+		free(s->json.p);
+	}
+	xf_wipe(s->buf, XV_CHUNK);
+	free(s->buf);
+	xf_wipe(s, sizeof(*s));
+}
+static void frame_params(struct stream *s, unsigned char type, uint32_t n, unsigned char ad[50], unsigned char nonce[12])
+{
+	ad[0] = 1;
+	memcpy(ad + 1, s->id, 32);
+	ad[33] = type;
+	put64(ad + 34, s->seq);
+	put32(ad + 42, n);
+	memcpy(ad + 46, "XFO1", 4);
+	memset(nonce, 0, 4);
+	put64(nonce + 4, s->seq++);
+}
+static int hash_frame(struct stream *s, unsigned char type, uint32_t n)
+{
+	unsigned char h[5];
+	h[0] = type;
+	if (type == 'E') {
+		unsigned char normalized[XV_PATH * 4];
+		size_t bytes;
+		if (n < 10 || xfu_nfd_path(s->buf + 10, n - 10, normalized, sizeof(normalized), &bytes))
+			return 6;
+		put32(h + 1, (uint32_t)(10 + bytes));
+		xf_sha256_update(&s->sha, h, 5);
+		xf_sha256_update(&s->sha, s->buf, 10);
+		xf_sha256_update(&s->sha, normalized, bytes);
+	} else {
+		put32(h + 1, n);
+		xf_sha256_update(&s->sha, h, 5);
+		xf_sha256_update(&s->sha, s->buf, n);
+	}
+	return 0;
+}
+static int emit(struct stream *s, unsigned char type, uint32_t n)
+{
+	unsigned char h[5], ad[50], nonce[12], tag[16];
+	if ((type == 'E' || type == 'B') && hash_frame(s, type, n))
+		return 6;
+	if (s->fd < 0)
+		return 0;
+	h[0] = type;
+	put32(h + 1, n);
+	frame_params(s, type, n, ad, nonce);
+	if (xf_seal(type == 'B' ? s->dk : s->mk, nonce, ad, sizeof(ad), s->buf, n, s->buf, tag))
+		return 7;
+	if (type == 'B')
+		cipher_digest(s->buf, n, tag, s->cipher);
+	if (write_all(s->fd, h, 5) || write_all(s->fd, s->buf, n) || write_all(s->fd, tag, 16))
+		return 7;
+	return 0;
+}
+static int take_frame(struct stream *s, unsigned char *type, uint32_t *n)
+{
+	unsigned char h[5], ad[50], nonce[12], tag[16];
+	if (read_all(s->fd, h, 5))
+		return 6;
+	*type = h[0];
+	*n = get32(h + 1);
+	if (*n > XV_CHUNK || (*type == 'E' && (*n < 10 || *n >= 10 + XV_PATH)) ||
+	    (*type == 'Z' && *n != 32) || (*type != 'E' && *type != 'M' && *type != 'Z' && *type != 'B'))
+		return 6;
+	frame_params(s, *type, *n, ad, nonce);
+	if (read_all(s->fd, s->buf, *n) || read_all(s->fd, tag, 16))
+		return 6;
+	if (*type == 'B')
+		cipher_digest(s->buf, *n, tag, s->cipher);
+	if (xf_open(*type == 'B' ? s->dk : s->mk, nonce, ad, sizeof(ad), s->buf, *n, tag, s->buf))
+		return 6;
+	if ((*type == 'B' || *type == 'E') && hash_frame(s, *type, *n))
+		return 6;
+	return 0;
+}
+struct names {
+	char **v;
+	size_t n;
+};
+static int compare_name(const void *a, const void *b)
+{
+	return xfu_cmp_path(*(const char *const *)a, *(const char *const *)b);
+}
+static void free_names(struct names *names)
+{
+	size_t i;
+	for (i = 0; i < names->n; i++)
+		free(names->v[i]);
+	free(names->v);
+}
+static int child_names(int fd, struct names *names)
+{
+	struct dirent *e;
+	int clone = openat(fd, ".", DIRFLAGS), rc = 0;
+	DIR *d;
+	size_t cap = 0, bytes = 0, i;
+	memset(names, 0, sizeof(*names));
+	if (clone < 0)
+		return 7;
+	d = fdopendir(clone);
+	if (!d) {
+		close(clone);
+		return 7;
+	}
+	for (;;) {
+		size_t n;
+		errno = 0;
+		e = readdir(d);
+		if (!e) {
+			if (errno)
+				rc = 7;
+			break;
+		}
+		if (!strcmp(e->d_name, ".") || !strcmp(e->d_name, ".."))
+			continue;
+		n = strlen(e->d_name);
+		if (!xfu_valid_component(e->d_name, n) ||
+		    (bytes += n + 1) > XV_MAX_MANIFEST || names->n >= XV_MAX_ITEMS) {
+			rc = 2;
+			break;
+		}
+		if (names->n == cap) {
+			char **v;
+			cap = cap ? cap * 2 : 16;
+			v = realloc(names->v, cap * sizeof(*v));
+			if (!v) {
+				rc = 7;
+				break;
+			}
+			names->v = v;
+		}
+		names->v[names->n] = strdup(e->d_name);
+		if (!names->v[names->n]) {
+			rc = 7;
+			break;
+		}
+		names->n++;
+	}
+	closedir(d);
+	if (!rc && names->n > 1) {
+		QSORT(names->v, names->n, compare_name);
+		for (i = 1; i < names->n; i++)
+			if (!xfu_cmp_path(names->v[i - 1], names->v[i])) {
+				rc = 3;
+				break;
+			}
+	}
+	if (rc)
+		free_names(names);
+	return rc;
+}
+static int same_stat(const struct stat *a, const struct stat *b)
+{
+#ifdef __APPLE__
+# define XF_MTIME st_mtimespec
+# define XF_CTIME st_ctimespec
+#else
+# define XF_MTIME st_mtim
+# define XF_CTIME st_ctim
+#endif
+	return a->st_ino == b->st_ino && a->st_dev == b->st_dev && a->st_mode == b->st_mode &&
+	       a->st_size == b->st_size && a->XF_MTIME.tv_sec == b->XF_MTIME.tv_sec &&
+	       a->XF_MTIME.tv_nsec == b->XF_MTIME.tv_nsec && a->XF_CTIME.tv_sec == b->XF_CTIME.tv_sec &&
+	       a->XF_CTIME.tv_nsec == b->XF_CTIME.tv_nsec;
+}
+static int scan_node(struct stream *s, int parent, const char *leaf, char *rel, size_t off, unsigned depth, char *kind)
+{
+	struct stat before, after, named;
+	char type;
+	size_t n = 10 + off;
+	uint64_t size;
+	int fd, rc;
+	if (depth > 128 || off >= XV_PATH || ++s->count > XV_MAX_ITEMS ||
+	    (s->metadata += (uint32_t)n) > XV_MAX_MANIFEST)
+		return 2;
+	if (fstatat(parent, leaf, &named, AT_SYMLINK_NOFOLLOW))
+		return 7;
+	if (!S_ISREG(named.st_mode) && !S_ISDIR(named.st_mode))
+		return 2;
+	fd = openat(parent, leaf, S_ISDIR(named.st_mode) ? DIRFLAGS : FILEFLAGS);
+	if (fd < 0)
+		return 7;
+	if (fstat(fd, &before) || !same_stat(&named, &before)) {
+		rc = 3;
+		goto out;
+	}
+	type = S_ISREG(before.st_mode) ? 'f' : 'd';
+	size = type == 'd' ? 0 : (uint64_t)before.st_size;
+	if (kind)
+		*kind = type;
+	if (size > XV_MAX_FILE || s->bytes > XV_MAX_TREE - size) {
+		rc = 2;
+		goto out;
+	}
+	s->bytes += size;
+	s->buf[0] = type;
+	s->buf[1] = type == 'f' && (before.st_mode & 0111) ? 1 : 0;
+	put64(s->buf + 2, size);
+	memcpy(s->buf + 10, rel, off);
+	if (s->fd >= 0) {
+		rc = json_entry(&s->json, rel, type, s->buf[1], size);
+		if (rc)
+			goto out;
+	}
+	rc = emit(s, 'E', (uint32_t)n);
+	if (rc)
+		goto out;
+	if (type == 'f') {
+		while (size) {
+			unsigned char plain[32];
+			uint32_t block = size > XV_CHUNK ? XV_CHUNK : (uint32_t)size;
+			if (read_all(fd, s->buf, block)) {
+				rc = 3;
+				goto out;
+			}
+			if (s->fd >= 0) {
+				xf_sha256(s->buf, block, plain);
+				xf_sha256_update(&s->json.file_hash, s->buf, block);
+			}
+			rc = emit(s, 'B', block);
+			if (!rc && s->fd >= 0)
+				rc = json_block(&s->json, block, plain, s->cipher);
+			if (rc)
+				goto out;
+			size -= block;
+		}
+		if (!eof(fd)) {
+			rc = 3;
+			goto out;
+		}
+	} else {
+		struct names names;
+		size_t i;
+		rc = child_names(fd, &names);
+		if (rc)
+			goto out;
+		for (i = 0; i < names.n; i++) {
+			size_t start = off + (off ? 1 : 0), len = strlen(names.v[i]);
+			if (start + len >= XV_PATH) {
+				rc = 2;
+				break;
+			}
+			if (off)
+				rel[off] = '/';
+			memcpy(rel + start, names.v[i], len + 1);
+			rc = scan_node(s, fd, names.v[i], rel, start + len, depth + 1, NULL);
+			rel[off] = 0;
+			if (rc)
+				break;
+		}
+		free_names(&names);
+	}
+	if (!rc && (fstat(fd, &after) || !same_stat(&before, &after) ||
+		    fstatat(parent, leaf, &after, AT_SYMLINK_NOFOLLOW) || !same_stat(&before, &after)))
+		rc = 3;
+out:
+	close(fd);
+	return rc;
+}
+static int snapshot(int parent, const char *leaf, struct record *r, int fd, unsigned char digest[32], char *kind, uint64_t *bytes)
+{
+	struct stream s;
+	char path[XV_PATH] = { 0 };
+	int rc = stream_init(&s, fd, r);
+	if (rc)
+		return rc;
+	rc = scan_node(&s, parent, leaf, path, 0, 0, kind);
+	if (!rc && fd >= 0) {
+		size_t off = 0;
+		rc = json_end(&s.json, r->item.path, *kind);
+		while (!rc && off < s.json.n) {
+			uint32_t n = s.json.n - off > XV_CHUNK ? XV_CHUNK : (uint32_t)(s.json.n - off);
+			memcpy(s.buf, s.json.p + off, n);
+			rc = emit(&s, 'M', n);
+			off += n;
+		}
+	}
+	if (!rc) {
+		xf_sha256_final(&s.sha, digest);
+		memcpy(s.buf, digest, 32);
+		rc = emit(&s, 'Z', 32);
+		*bytes = s.bytes;
+	}
+	stream_clear(&s);
+	return rc;
+}
+int xv_preview(const struct xv_ctx *c, const char *path, struct xv_summary *stats)
+{
+	struct record placeholder = { 0 };
+	struct stream stream;
+	char rel[XV_PATH] = { 0 }, leaf[256], kind;
+	int root, parent, rc;
+	if (!xv_path_ok(path))
+		return 2;
+	root = open(c->root, DIRFLAGS);
+	if (root < 0)
+		return 7;
+	parent = parent_at(root, path, 0, leaf);
+	close(root);
+	if (parent < 0)
+		return 7;
+	rc = stream_init(&stream, -1, &placeholder);
+	if (!rc) {
+		rc = scan_node(&stream, parent, leaf, rel, 0, 0, &kind);
+		if (!rc) {
+			stats->entries = stream.count;
+			stats->bytes = stream.bytes;
+		}
+		stream_clear(&stream);
+	}
+	close(parent);
+	return rc;
+}
+static int key_in(const unsigned char keys[][32], size_t n, const unsigned char key[32])
+{
+	size_t i;
+	for (i = 0; i < n; i++)
+		if (!memcmp(keys[i], key, 32))
+			return 1;
+	return 0;
+}
+static int key_cmp(const void *a, const void *b)
+{
+	return memcmp(a, b, 32);
+}
+static size_t canonical_keys(unsigned char a[][32], size_t n)
+{
+	size_t i, w = 0;
+	QSORT(a, n, key_cmp);
+	for (i = 0; i < n; i++) {
+		if (!w || memcmp(a[i], a[w - 1], 32)) {
+			if (w != i)
+				memcpy(a[w], a[i], 32);
+			w++;
+		}
+	}
+	return w;
+}
+/* The durable intent is the commit point. Each record and its audit event
+ * can then be replayed exactly once. Readers never see a subset of grants. */
+static int recover_pair(struct locked *l)
+{
+	struct record r;
+	unsigned char *intent = NULL;
+	size_t size = 0, off;
+	int rc = xfa_open_blob(l->dir, l->ctx->wrap, PAIR_INTENT,
+			       PAIR_HEADER + PAIR_ENTRY * XV_PAIR_MAX, &intent, &size);
+	if (rc == 5)
+		return 0;
+	if (rc)
+		return rc;
+	if (size <= PAIR_HEADER || (size - PAIR_HEADER) % PAIR_ENTRY || memcmp(intent, "XPG1", 4)) {
+		rc = 6;
+		goto out;
+	}
+	for (off = PAIR_HEADER; off < size; off += PAIR_ENTRY) {
+		const unsigned char *row = intent + off;
+		uint64_t epoch = get64(row + 32);
+		char file[36];
+		objname(file, 'm', row);
+		rc = get_record(l, file, &r);
+		if (rc)
+			goto out;
+		if (r.item.received || r.item.kind != 'd' || memcmp(r.item.version, row + 16, 16) ||
+		    epoch == UINT64_MAX) {
+			rc = 6;
+			goto out;
+		}
+		if (r.item.epoch == epoch + 1 &&
+		    key_in((const unsigned char (*)[32])r.acl, r.n, intent + 4))
+			continue;
+		if (r.item.epoch != epoch || r.n >= XV_ACL ||
+		    key_in((const unsigned char (*)[32])r.acl, r.n, intent + 4)) {
+			rc = 6;
+			goto out;
+		}
+		r.link_default = 0;
+		memcpy(r.acl[r.n++], intent + 4, 32);
+		canonical_keys(r.acl, r.n);
+		r.item.epoch++;
+		rc = put_record(l, &r);
+		if (rc)
+			goto out;
+	}
+	if (unlinkat(l->dir, PAIR_INTENT, 0) || fsync(l->dir))
+		rc = 7;
+out:
+	xf_wipe(&r, sizeof(r));
+	xf_wipe(intent, size);
+	free(intent);
+	return rc;
+}
+
+int xv_pair_grant(const struct xv_ctx *ctx, const struct xv_item *offers, size_t count,
+		  const unsigned char pub[32])
+{
+	unsigned char intent[PAIR_HEADER + PAIR_ENTRY * XV_PAIR_MAX];
+	struct locked l;
+	struct record r;
+	size_t size = PAIR_HEADER, i;
+	int rc;
+	if (!offers || !count || count > XV_PAIR_MAX || !pub)
+		return 2;
+	rc = enter(&l, ctx, 1);
+	if (rc)
+		return rc;
+	memcpy(intent, "XPG1", 4);
+	memcpy(intent + 4, pub, 32);
+	for (i = 0; i < count; i++) {
+		const struct xv_item *offer = &offers[i];
+		char name[36];
+		size_t j;
+		objname(name, 'm', offer->share);
+		rc = get_record(&l, name, &r);
+		if (rc)
+			goto out;
+		if (r.item.kind != 'd' || r.item.received || timed_out(r.item.expires) ||
+		    strcmp(r.item.path, offer->path) || memcmp(r.item.version, offer->version, 16)) {
+			rc = 3;
+			goto out;
+		}
+		for (j = 0; j < i; j++)
+			if (!memcmp(offer->share, offers[j].share, 16)) {
+				rc = 2;
+				goto out;
+			}
+		if (key_in((const unsigned char (*)[32])r.acl, r.n, pub))
+			continue; /* Already authorized. No write, epoch or audit event. */
+		if (r.item.epoch != offer->epoch || r.n == XV_ACL || r.item.epoch == UINT64_MAX) {
+			rc = 3;
+			goto out;
+		}
+		memcpy(intent + size, offer->share, 16);
+		memcpy(intent + size + 16, offer->version, 16);
+		put64(intent + size + 32, offer->epoch);
+		size += PAIR_ENTRY;
+	}
+	if (size != PAIR_HEADER) {
+		rc = xfa_save_blob(l.dir, ctx->wrap, PAIR_INTENT, intent, size);
+		if (!rc)
+			rc = recover_pair(&l);
+	}
+out:
+	leave(&l);
+	xf_wipe(intent, sizeof(intent));
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+
+int xv_add_via(const struct xv_ctx *c, const char *path, const unsigned char (*acl)[32], size_t n,
+	       int replace_acl, uint64_t expires, int set_expiry, int dry_run,
+	       const unsigned char (*via)[32], size_t nvia, int replace_via)
+{
+	struct locked l;
+	struct record r, old;
+	unsigned char second[32];
+	char obj[36] = { 0 }, oldobj[36], leaf[256], kind;
+	uint64_t bytes;
+	int rc, found = 0, root = -1, parent = -1, fd = -1, created = 0, committed = 0;
+	memset(&r, 0, sizeof(r));
+	memset(&old, 0, sizeof(old));
+	if (!xv_path_ok(path) || n > XV_ACL || (n && !acl) || nvia > XV_ACL || (nvia && !via))
+		return 2;
+	rc = enter(&l, c, 1);
+	if (rc)
+		return rc;
+	rc = lookup(&l, path, &old, &found);
+	if (rc)
+		goto out;
+	if (found && old.item.received) {
+		rc = 3;
+		goto out;
+	}
+	root = open(c->root, DIRFLAGS);
+	if (root < 0 || (parent = parent_at(root, path, 0, leaf)) < 0) {
+		rc = 7;
+		goto out;
+	}
+	if (found)
+		r = old;
+	else if (xf_random(r.item.share, 16)) {
+		rc = 7;
+		goto out;
+	}
+	if (!found) {
+		struct record check;
+		char m[36];
+		objname(m, 'm', r.item.share);
+		rc = get_record(&l, m, &check);
+		xf_wipe(&check, sizeof(check));
+		if (rc != 5) {
+			rc = rc ? rc : 7;
+			goto out;
+		}
+	}
+	rc = 7;
+	if (xf_random(r.item.version, 16) || xf_random(r.key, 32))
+		goto out;
+	memcpy(r.item.path, path, strlen(path) + 1);
+	if (replace_acl) {
+		memset(r.acl, 0, sizeof(r.acl));
+		if (n)
+			memcpy(r.acl, acl, n * 32);
+		r.n = (unsigned)canonical_keys(r.acl, n);
+	}
+	if (replace_via) {
+		size_t i;
+		for (i = 0; i < nvia; i++)
+			if (!key_in((const unsigned char(*)[32])r.acl, r.n, via[i])) {
+				rc = 2;
+				goto out;
+			}
+		if (nvia)
+			memcpy(r.via, via, nvia * 32);
+		r.nvia = (unsigned)canonical_keys(r.via, nvia);
+	} else if (replace_acl) {
+		unsigned i, w = 0;
+		for (i = 0; i < r.nvia; i++)
+			if (key_in((const unsigned char(*)[32])r.acl, r.n, r.via[i])) {
+				if (w != i)
+					memcpy(r.via[w], r.via[i], 32);
+				w++;
+			}
+		r.nvia = w;
+	}
+	if (set_expiry)
+		r.item.expires = expires;
+	if (!dry_run) {
+		objname(obj, 'v', r.item.version);
+		fd = openat(l.dir, obj, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC, 0600);
+		if (fd < 0)
+			goto out;
+		created = 1;
+	}
+	rc = snapshot(parent, leaf, &r, fd, r.digest, &r.item.kind, &r.item.bytes);
+	if (rc || dry_run)
+		goto out;
+	rc = snapshot(parent, leaf, &r, -1, second, &kind, &bytes);
+	if (rc || memcmp(second, r.digest, 32) || kind != r.item.kind || bytes != r.item.bytes) {
+		if (!rc)
+			rc = 3;
+		goto out;
+	}
+	if (found && !timed_out(old.item.expires) && !memcmp(old.digest, r.digest, 32)) {
+		memcpy(r.item.version, old.item.version, 16);
+		memcpy(r.key, old.key, 32);
+	} else if (fsync(fd) || fsync(l.dir)) {
+		rc = 7;
+		goto out;
+	}
+
+	/* Refreshes preserve earlier privacy choices, including legacy records.
+	 * Local-only and explicit recipient/delegate changes withdraw defaults. */
+	if (replace_acl || replace_via)
+		r.link_default = 0;
+	else if (!found && r.item.kind == 'd')
+		r.link_default = 1;
+	if (r.item.kind != 'd')
+		r.link_default = 0;
+	if (found && r.link_default == old.link_default &&
+	    r.item.expires == old.item.expires && r.n == old.n && r.nvia == old.nvia &&
+	    !memcmp(r.via, old.via, r.nvia * 32) &&
+	    !memcmp(r.acl, old.acl, r.n * 32) && !memcmp(old.item.version, r.item.version, 16)) {
+		rc = 0;
+		goto out;
+	}
+	if (r.item.epoch == UINT64_MAX) {
+		rc = 6;
+		goto out;
+	}
+	r.item.epoch++;
+	rc = put_record(&l, &r);
+	/* On directory fsync failure a rename may already be visible. Keep the
+	 * new object in that ambiguous case rather than orphaning a live record. */
+	committed = !found || memcmp(old.item.version, r.item.version, 16);
+	if (!rc && found && committed) {
+		objname(oldobj, 'v', old.item.version);
+		if (unlinkat(l.dir, oldobj, 0) && errno != ENOENT)
+			rc = 7;
+	}
+out:
+	if (fd >= 0)
+		close(fd);
+	if (created && !committed)
+		unlinkat(l.dir, obj, 0);
+	if (parent >= 0)
+		close(parent);
+	if (root >= 0)
+		close(root);
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	xf_wipe(&old, sizeof(old));
+	return rc;
+}
+int xv_add(const struct xv_ctx *c, const char *path, const unsigned char (*acl)[32], size_t n,
+	   int replace_acl, uint64_t expires, int set_expiry, int dry_run)
+{
+	return xv_add_via(c, path, acl, n, replace_acl, expires, set_expiry, dry_run, NULL, 0, 0);
+}
+static int erase_as(struct locked *l, const char *name, struct record *r, struct xv_summary *summary, const char *operation)
+{
+	char obj[36];
+	unsigned char absent[32] = { 0 };
+	int deleted, rc = audit_begin(l, r, operation, 'D', XV_AUDIT_REMOVED, absent);
+	if (rc)
+		return rc;
+	objname(obj, 'v', r->item.version);
+	deleted = unlinkat(l->dir, name, 0) || fsync(l->dir);
+	rc = audit_replay(l);
+	if (rc || deleted)
+		return rc ? rc : 7;
+	if (unlinkat(l->dir, obj, 0) && errno != ENOENT)
+		return 7;
+	if (summary) {
+		summary->entries++;
+		summary->bytes += r->item.bytes;
+		if (r->item.received)
+			summary->subscriptions++;
+		else
+			summary->publications++;
+	}
+	return 0;
+}
+static int erase_record(struct locked *l, const char *name, struct record *r, void *summary)
+{
+	return erase_as(l, name, r, summary, r->item.received ? "unsubscribe" : "unpublish");
+}
+int xv_del_report(const struct xv_ctx *c, const char *path, struct xv_summary *summary)
+{
+	struct locked l;
+	struct record r;
+	char name[36];
+	int rc, found = 0;
+	if (!xv_stored_path_ok(path))
+		return 2;
+	rc = enter(&l, c, 1);
+	if (rc)
+		return rc;
+	{
+		unsigned char generation[16];
+		rc = transfer_generation(&l, generation, 1);
+	}
+	if (!rc)
+		rc = lookup(&l, path, &r, &found);
+	if (!rc && found) {
+		objname(name, 'm', r.item.share);
+		rc = erase_record(&l, name, &r, summary);
+	}
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+int xv_del(const struct xv_ctx *c, const char *path)
+{
+	return xv_del_report(c, path, NULL);
+}
+int xv_clean_report(const struct xv_ctx *c, struct xv_summary *summary)
+{
+	struct locked l;
+	int rc = enter(&l, c, 1);
+	if (rc)
+		return rc;
+	{
+		unsigned char generation[16];
+		rc = transfer_generation(&l, generation, 1);
+	}
+	if (!rc)
+		rc = records(&l, erase_record, summary);
+	leave(&l);
+	return rc;
+}
+int xv_clean(const struct xv_ctx *c)
+{
+	return xv_clean_report(c, NULL);
+}
+static int authorize(struct locked *l, const unsigned char peer[32], const unsigned char share[16],
+		     const unsigned char version[16], uint64_t epoch, struct record *r)
+{
+	char name[36];
+	int rc;
+	if (!peer)
+		return 5;
+	objname(name, 'm', share);
+	rc = get_record(l, name, r);
+	if (rc)
+		return rc;
+	return visible(l->ctx, r, peer) && !memcmp(version, r->item.version, 16) && epoch == r->item.epoch ? 0 : 5;
+}
+int xv_allowed(const struct xv_ctx *c, const unsigned char peer[32], const unsigned char share[16],
+	       const unsigned char version[16], uint64_t epoch)
+{
+	struct locked l;
+	struct record r;
+	int rc = enter(&l, c, 0);
+	if (rc)
+		return rc;
+	rc = authorize(&l, peer, share, version, epoch, &r);
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+int xv_export(const struct xv_ctx *c, const unsigned char peer[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, int *fd, unsigned char key[32])
+{
+	struct locked l;
+	struct record r;
+	char obj[36];
+	struct stat st;
+	int rc = enter(&l, c, 0);
+	if (rc)
+		return rc;
+	*fd = -1;
+	rc = authorize(&l, peer, share, version, epoch, &r);
+	if (!rc) {
+		objname(obj, 'v', version);
+		*fd = openat(l.dir, obj, FILEFLAGS);
+		if (*fd < 0 || fstat(*fd, &st) || !S_ISREG(st.st_mode)) {
+			if (*fd >= 0)
+				close(*fd);
+			*fd = -1;
+			rc = 7;
+		} else
+			memcpy(key, r.key, 32);
+	}
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+struct member {
+	char *path;
+	char kind;
+};
+static int member_cmp(const void *a, const void *b)
+{
+	return xfu_cmp_path(((const struct member *)a)->path, ((const struct member *)b)->path);
+}
+static int check_tree(struct member *m, size_t n)
+{
+	size_t i;
+	QSORT(m, n, member_cmp);
+	for (i = 0; i < n; i++) {
+		char parent[XV_PATH], *slash;
+		struct member key, *match;
+		if (i && !xfu_cmp_path(m[i - 1].path, m[i].path))
+			return 6;
+		if (!*m[i].path)
+			continue;
+		memcpy(parent, m[i].path, strlen(m[i].path) + 1);
+		slash = strrchr(parent, '/');
+		if (slash)
+			*slash = 0;
+		else
+			parent[0] = 0;
+		key.path = parent;
+		match = bsearch(&key, m, n, sizeof(*m), member_cmp);
+		if (!match || match->kind != 'd' || strcmp(match->path, parent))
+			return 6;
+	}
+	return 0;
+}
+/* Decrypt and verify all frames even when sealed-only. Plaintext is written
+ * only to a private staging inode/directory if the caller requested apply. */
+static int extract(int fd, struct record *r, int stage, const char *name)
+{
+	struct stream s;
+	struct member *members = NULL;
+	size_t cap = 0, nm = 0, i, json_pos = 0;
+	int rc, tree = -1, current = -1;
+	unsigned char type;
+	uint64_t remaining = 0;
+	uint32_t n;
+	rc = stream_init(&s, fd, r);
+	if (rc)
+		return rc;
+	for (;;) {
+		char path[XV_PATH], leaf[256], kind;
+		uint64_t size;
+		int parent, mode;
+		rc = take_frame(&s, &type, &n);
+		if (rc)
+			break;
+		if (json_pos && type != 'M' && type != 'Z') {
+			rc = 6;
+			break;
+		}
+		if (type == 'B') {
+			unsigned char plain[32];
+			uint32_t required = remaining > XV_CHUNK ? XV_CHUNK : (uint32_t)remaining;
+			if (!required || n != required) {
+				rc = 6;
+				break;
+			}
+			xf_sha256(s.buf, n, plain);
+			xf_sha256_update(&s.json.file_hash, s.buf, n);
+			rc = json_block(&s.json, n, plain, s.cipher);
+			if (rc)
+				break;
+			if (current >= 0 && write_all(current, s.buf, n)) {
+				rc = 7;
+				break;
+			}
+			remaining -= n;
+			continue;
+		}
+		if (remaining) {
+			rc = 6;
+			break;
+		}
+		if (current >= 0) {
+			if (fsync(current)) {
+				rc = 7;
+				break;
+			}
+			close(current);
+			current = -1;
+		}
+		if (type == 'M') {
+			if (!nm || !n) {
+				rc = 6;
+				break;
+			}
+			if (!json_pos) {
+				rc = json_end(&s.json, r->item.path, r->item.kind);
+				if (rc)
+					break;
+			}
+			if (n > s.json.n - json_pos || memcmp(s.json.p + json_pos, s.buf, n)) {
+				rc = 6;
+				break;
+			}
+			json_pos += n;
+			continue;
+		}
+		if (type == 'Z') {
+			if (!json_pos || json_pos != s.json.n) {
+				rc = 6;
+				break;
+			}
+			xf_sha256_final(&s.sha, r->digest);
+			if (memcmp(s.buf, r->digest, 32) || !eof(fd) || !nm || s.bytes != r->item.bytes)
+				rc = 6;
+			else
+				rc = check_tree(members, nm);
+			if (!rc && tree >= 0 && fsync(tree))
+				rc = 7;
+			break;
+		}
+		size = n - 10;
+		memcpy(path, s.buf + 10, (size_t)size);
+		path[size] = 0;
+		kind = (char)s.buf[0];
+		mode = s.buf[1];
+		remaining = get64(s.buf + 2);
+		if ((kind != 'd' && kind != 'f') || mode > 1 || (kind == 'd' && (remaining || mode)) ||
+		    remaining > XV_MAX_FILE || s.bytes > XV_MAX_TREE - remaining || memchr(path, 0, (size_t)size) ||
+		    (nm ? (!xv_path_ok(path) || r->item.kind != 'd') : (*path || kind != r->item.kind)) ||
+		    nm >= XV_MAX_ITEMS || (s.metadata += n) > XV_MAX_MANIFEST) {
+			rc = 6;
+			break;
+		}
+		s.bytes += remaining;
+		rc = json_entry(&s.json, path, kind, mode, remaining);
+		if (rc)
+			break;
+		if (nm == cap) {
+			struct member *v;
+			cap = cap ? cap * 2 : 16;
+			v = realloc(members, cap * sizeof(*v));
+			if (!v) {
+				rc = 7;
+				break;
+			}
+			members = v;
+		}
+		members[nm].path = strdup(path);
+		if (!members[nm].path) {
+			rc = 7;
+			break;
+		}
+		members[nm++].kind = kind;
+		if (stage < 0)
+			continue;
+		if (*path)
+			parent = parent_at(tree, path, 0, leaf);
+		else {
+			parent = openat(stage, ".", DIRFLAGS);
+			memcpy(leaf, name, strlen(name) + 1);
+		}
+		if (parent < 0) {
+			rc = 6;
+			break;
+		}
+		if (kind == 'd') {
+			if (mkdirat(parent, leaf, 0700))
+				rc = errno == EEXIST ? 6 : 7;
+			if (!rc && !*path && (tree = openat(parent, leaf, DIRFLAGS)) < 0)
+				rc = 7;
+		} else {
+			current = openat(parent, leaf, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC, mode ? 0700 : 0600);
+			if (current < 0)
+				rc = errno == EEXIST ? 6 : 7;
+		}
+		if (!rc && fsync(parent))
+			rc = 7;
+		close(parent);
+		if (rc)
+			break;
+	}
+	if (current >= 0)
+		close(current);
+	if (tree >= 0)
+		close(tree);
+	for (i = 0; i < nm; i++)
+		free(members[i].path);
+	free(members);
+	stream_clear(&s);
+	return rc;
+}
+/* Only deletes private staging data or a previously verified demoted version. */
+static int remove_tree(int parent, const char *name, unsigned depth)
+{
+	struct stat st;
+	int fd, rc = 0;
+	DIR *d;
+	struct dirent *e;
+	if (fstatat(parent, name, &st, AT_SYMLINK_NOFOLLOW))
+		return errno == ENOENT ? 0 : 7;
+	if (!S_ISDIR(st.st_mode))
+		return unlinkat(parent, name, 0) ? 7 : 0;
+	if (depth > 129 || (fd = openat(parent, name, DIRFLAGS)) < 0)
+		return 7;
+	d = fdopendir(fd);
+	if (!d) {
+		close(fd);
+		return 7;
+	}
+	for (;;) {
+		errno = 0;
+		e = readdir(d);
+		if (!e) {
+			if (errno)
+				rc = 7;
+			break;
+		}
+		if (!strcmp(e->d_name, ".") || !strcmp(e->d_name, ".."))
+			continue;
+		rc = remove_tree(fd, e->d_name, depth + 1);
+		if (rc)
+			break;
+	}
+	closedir(d);
+	return rc ? rc : (unlinkat(parent, name, AT_REMOVEDIR) ? 7 : 0);
+}
+static int move_private(int stage, const char *name, int parent, const char *leaf, int exchange)
+{
+#if defined(__linux__) && defined(SYS_renameat2)
+	return (int)syscall(SYS_renameat2, stage, name, parent, leaf, exchange ? 2U : 1U);
+#elif defined(__APPLE__)
+	return renameatx_np(stage, name, parent, leaf, exchange ? RENAME_SWAP : RENAME_EXCL);
+#else
+	(void)stage;
+	(void)name;
+	(void)parent;
+	(void)leaf;
+	(void)exchange;
+	errno = ENOTSUP;
+	return -1;
+#endif
+}
+static int copy_cipher(int in, int out, uint64_t plaintext)
+{
+	unsigned char buf[65536];
+	uint64_t used = 0;
+	/* Metadata, entry tags and the final frame. Tiny files can each contribute
+	 * one partial block; the file count is bounded independently. */
+	uint64_t max = plaintext + 2ULL * XV_MAX_MANIFEST + 2ULL * XV_MAX_ITEMS * 21 + 4 * 21 +
+		       (plaintext / XV_CHUNK + 2) * 21 + 32;
+	for (;;) {
+		ssize_t n = read(in, buf, sizeof(buf));
+		if (n < 0 && errno == EINTR)
+			continue;
+		if (n < 0)
+			return 7;
+		if (!n)
+			return 0;
+		used += (size_t)n;
+		if (used > max)
+			return 6;
+		if (write_all(out, buf, (size_t)n))
+			return 7;
+	}
+}
+static int current_matches(int parent, const char *leaf, struct record *r, const unsigned char want[32])
+{
+	unsigned char hash[32];
+	char kind;
+	uint64_t bytes;
+	int rc = snapshot(parent, leaf, r, -1, hash, &kind, &bytes);
+	return rc ? rc : (memcmp(want, hash, 32) ? 3 : 0);
+}
+static int receive_impl(const struct xv_ctx *c, const unsigned char owner[32], const struct xv_item *item,
+			const unsigned char key[32], int input_fd, int sealed, xv_guard guard, void *data, int require_existing)
+{
+	struct locked l;
+	struct record old, r, existing;
+	char tree[36] = { 0 }, pending[36], journal[36], spool[36] = { 0 }, obj[36], meta[36], leaf[256], oldobj[36];
+	int rc, found = 0, root = -1, parent = -1, fd = -1, has = 0, stage_safe = 0, spool_open = 0, swapped = 0;
+	int same = 0, linked = 0, writing_record = 0, journaled = 0, guard_held = 0, ready = 0;
+	struct stat st;
+	memset(&r, 0, sizeof(r));
+	memset(&old, 0, sizeof(old));
+	if (!item || !owner || (!require_existing && !key) || !memchr(item->path, 0, sizeof(item->path)) ||
+	    !xv_path_ok(item->path) || item->bytes > XV_MAX_TREE || !item->epoch ||
+	    (item->kind != 'f' && item->kind != 'd') || (!sealed && !guard))
+		return 2;
+	if (timed_out(item->expires))
+		return 5;
+	rc = enter(&l, c, 1);
+	if (rc)
+		return rc;
+	if (c->transfer) {
+		unsigned char generation[16];
+		rc = transfer_generation(&l, generation, 0);
+		if (!rc && memcmp(generation, c->transfer->generation, 16))
+			rc = 5;
+		if (rc)
+			goto out;
+	}
+	rc = lookup(&l, item->path, &old, &found);
+	if (rc)
+		goto out;
+	objname(meta, 'm', item->share);
+	if (require_existing && (!found || !old.item.received || old.item.epoch != item->epoch ||
+				 memcmp(old.item.version, item->version, 16) || old.item.bytes != item->bytes ||
+				 old.item.kind != item->kind || old.item.expires != item->expires ||
+				 memcmp(old.owner, owner, 32) || memcmp(old.item.share, item->share, 16) ||
+				 timed_out(old.item.expires))) {
+		rc = 5;
+		goto out;
+	}
+	if (found) {
+		if (!old.item.received || memcmp(old.owner, owner, 32) || memcmp(old.item.share, item->share, 16)) {
+			rc = 3;
+			goto out;
+		}
+		if (old.item.epoch > item->epoch) {
+			rc = 5;
+			goto out;
+		}
+		same = !memcmp(old.item.version, item->version, 16);
+		if ((old.item.epoch == item->epoch && !same) || (same && key && memcmp(key, old.key, 32))) {
+			rc = 6;
+			goto out;
+		}
+		r = old;
+	} else {
+		rc = get_record(&l, meta, &existing);
+		xf_wipe(&existing, sizeof(existing));
+		if (rc != 5) {
+			if (!rc)
+				rc = 3;
+			goto out;
+		}
+	}
+	r.item = *item;
+	r.item.received = 1;
+	memcpy(r.owner, owner, 32);
+	memcpy(r.item.owner, owner, 32);
+	if (key)
+		memcpy(r.key, key, 32);
+	objname(obj, 'v', item->version);
+	objname(pending, 'p', item->share);
+	objname(journal, 'j', item->share);
+	if (newname(spool, 't') || newname(tree, 's')) {
+		rc = 7;
+		goto out;
+	}
+	if (require_existing) {
+		fd = openat(l.dir, obj, FILEFLAGS);
+		if (fd < 0) {
+			rc = errno == ENOENT ? 5 : 7;
+			goto out;
+		}
+		if (fstat(fd, &st) || !S_ISREG(st.st_mode)) {
+			rc = 6;
+			goto out;
+		}
+		if (!sealed && old.has_applied && !memcmp(old.applied, old.digest, 32)) {
+			int wt = open(c->root, DIRFLAGS);
+			int dir = wt < 0 ? -1 : parent_at(wt, item->path, 0, leaf);
+			if (dir >= 0) {
+				ready = !fstatat(dir, leaf, &st, AT_SYMLINK_NOFOLLOW);
+				close(dir);
+			}
+			if (wt >= 0)
+				close(wt);
+		}
+	} else {
+		fd = openat(l.dir, spool, O_EXCL | O_CREAT | O_RDWR | O_CLOEXEC, 0600);
+		if (fd < 0) {
+			rc = 7;
+			goto out;
+		}
+		spool_open = 1;
+		rc = copy_cipher(input_fd, fd, item->bytes);
+		if (rc || fsync(fd) || lseek(fd, 0, SEEK_SET) < 0) {
+			if (!rc)
+				rc = 7;
+			goto out;
+		}
+	}
+	if (!sealed && !ready) {
+		if (fstatat(l.dir, tree, &st, AT_SYMLINK_NOFOLLOW) == 0 || errno != ENOENT) {
+			rc = 7;
+			goto out;
+		}
+		stage_safe = 1;
+	}
+	rc = extract(fd, &r, (sealed || ready) ? -1 : l.dir, tree);
+	if (rc)
+		goto out;
+	if (memcmp(r.digest, item->digest, 32) || (same && memcmp(r.digest, old.digest, 32))) {
+		rc = 6;
+		goto out;
+	}
+	if (timed_out(item->expires)) {
+		rc = 5;
+		goto out;
+	}
+	if (!require_existing && same) {
+		if (renameat(l.dir, spool, l.dir, obj) || fsync(l.dir)) {
+			rc = 7;
+			goto out;
+		}
+		spool_open = 0;
+	} else if (!require_existing) {
+		if (linkat(l.dir, spool, l.dir, obj, 0)) {
+			rc = errno == EEXIST ? 6 : 7;
+			goto out;
+		}
+		linked = 1;
+	}
+	if (!sealed) {
+		rc = guard(item->path, item->kind, data);
+		if (rc)
+			goto out;
+		guard_held = 1;
+		root = open(c->root, DIRFLAGS);
+		if (root < 0 || (parent = parent_at(root, item->path, 1, leaf)) < 0) {
+			rc = 3;
+			goto out;
+		}
+		has = fstatat(parent, leaf, &st, AT_SYMLINK_NOFOLLOW) == 0;
+		if (ready && !has) {
+			rc = 3;
+			goto out;
+		}
+		if (!has && errno != ENOENT) {
+			rc = 7;
+			goto out;
+		}
+		if (has) {
+			if (!found || !old.has_applied) {
+				rc = 3;
+				goto out;
+			}
+			rc = current_matches(parent, leaf, &old, old.applied);
+			if (rc)
+				goto out;
+		}
+		if (timed_out(r.item.expires)) {
+			rc = 5;
+			goto out;
+		}
+		if (!has || memcmp(old.applied, r.digest, 32)) {
+			rc = put_named(&l, &r, 'j');
+			if (rc)
+				goto out;
+			journaled = 1;
+			if (move_private(l.dir, tree, l.dir, pending, 0)) {
+				rc = 7;
+				goto out;
+			}
+			stage_safe = 0;
+			if (fsync(l.dir)) {
+				rc = 7;
+				goto out;
+			}
+			if (move_private(l.dir, pending, parent, leaf, has)) {
+				rc = errno == EEXIST ? 3 : 7;
+				goto out;
+			}
+			if (has) {
+				/* Competing replacement between validation and atomic exchange.
+				 * Preserve the demoted data until it has been checked again. */
+				stage_safe = 0;
+				rc = current_matches(l.dir, pending, &old, old.applied);
+				if (rc) {
+					(void)move_private(l.dir, pending, parent, leaf, 1);
+					goto out;
+				}
+				swapped = 1;
+			}
+			if (fsync(parent) || fsync(l.dir)) {
+				rc = 7;
+				goto out;
+			}
+		}
+		memcpy(r.applied, r.digest, 32);
+		r.has_applied = 1;
+	}
+	if (require_existing && (sealed || ready)) {
+		rc = 0;
+		goto out;
+	}
+	writing_record = 1;
+	rc = put_record(&l, &r);
+	if (!rc) {
+		if (swapped)
+			rc = remove_tree(l.dir, pending, 0);
+		if (!rc && journaled && (unlinkat(l.dir, journal, 0) || fsync(l.dir)))
+			rc = 7;
+		if (found && !same) {
+			objname(oldobj, 'v', old.item.version);
+			if (unlinkat(l.dir, oldobj, 0) && errno != ENOENT)
+				rc = 7;
+		}
+	}
+out:
+	if (guard_held && c->transfer && c->transfer->release_guard)
+		c->transfer->release_guard(data);
+	if (stage_safe && tree[0] && remove_tree(l.dir, tree, 0) && !rc)
+		rc = 7;
+	if (linked && !writing_record && !journaled)
+		unlinkat(l.dir, obj, 0);
+	if (spool_open)
+		unlinkat(l.dir, spool, 0);
+	if (fd >= 0)
+		close(fd);
+	if (parent >= 0)
+		close(parent);
+	if (root >= 0)
+		close(root);
+	leave(&l);
+	xf_wipe(&old, sizeof(old));
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+/* A journal records the fully verified candidate with the pre-exchange
+ * applied digest. Recovery only finishes metadata and staging cleanup. It
+ * never writes new bytes into a worktree or overwrites a concurrent edit. */
+static int recover_one(struct locked *l, const char *journal)
+{
+	struct record r;
+	char pending[36], leaf[256];
+	struct stat st;
+	unsigned char work_hash[32], stage_hash[32];
+	int rc, root = -1, parent = -1, has_work = 0, has_stage = 0, new_work = 0;
+	char kind;
+	uint64_t bytes;
+	rc = get_record(l, journal, &r);
+	if (rc)
+		return rc;
+	objname(pending, 'p', r.item.share);
+	root = open(l->ctx->root, DIRFLAGS);
+	if (root < 0) {
+		rc = 7;
+		goto out;
+	}
+	parent = parent_at(root, r.item.path, 0, leaf);
+	if (parent < 0 && errno != ENOENT) {
+		rc = 3;
+		goto out;
+	}
+	if (parent >= 0) {
+		has_work = !fstatat(parent, leaf, &st, AT_SYMLINK_NOFOLLOW);
+		if (!has_work && errno != ENOENT) {
+			rc = 7;
+			goto out;
+		}
+	}
+	if (has_work) {
+		rc = snapshot(parent, leaf, &r, -1, work_hash, &kind, &bytes);
+		if (rc)
+			goto out;
+		new_work = !memcmp(work_hash, r.digest, 32);
+		if (!new_work && (!r.has_applied || memcmp(work_hash, r.applied, 32))) {
+			rc = 3;
+			goto out;
+		}
+	}
+	has_stage = !fstatat(l->dir, pending, &st, AT_SYMLINK_NOFOLLOW);
+	if (!has_stage && errno != ENOENT) {
+		rc = 7;
+		goto out;
+	}
+	if (has_stage) {
+		rc = snapshot(l->dir, pending, &r, -1, stage_hash, &kind, &bytes);
+		if (rc)
+			goto out;
+		if (memcmp(stage_hash, r.digest, 32) && (!r.has_applied || memcmp(stage_hash, r.applied, 32))) {
+			rc = 3;
+			goto out;
+		}
+		/* The only prior working copy might now be in staging. Preserve it. */
+		if (!has_work && r.has_applied && !memcmp(stage_hash, r.applied, 32)) {
+			rc = 3;
+			goto out;
+		}
+	}
+	if (new_work) {
+		memcpy(r.applied, r.digest, 32);
+		r.has_applied = 1;
+		rc = put_record(l, &r);
+		if (rc)
+			goto out;
+	}
+	if (has_stage) {
+		rc = remove_tree(l->dir, pending, 0);
+		if (rc)
+			goto out;
+	}
+	if (unlinkat(l->dir, journal, 0) || fsync(l->dir))
+		rc = 7;
+out:
+	if (parent >= 0)
+		close(parent);
+	if (root >= 0)
+		close(root);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+static int recover_pending(struct locked *l)
+{
+	DIR *d;
+	struct dirent *e;
+	int fd = openat(l->dir, ".", DIRFLAGS), rc = 0;
+	if (fd < 0)
+		return 7;
+	d = fdopendir(fd);
+	if (!d) {
+		close(fd);
+		return 7;
+	}
+	for (;;) {
+		errno = 0;
+		e = readdir(d);
+		if (!e) {
+			if (errno)
+				rc = 7;
+			break;
+		}
+		if (valid_name(e->d_name, 'j')) {
+			rc = recover_one(l, e->d_name);
+			if (rc)
+				break;
+		}
+	}
+	closedir(d);
+	return rc;
+}
+struct refs {
+	unsigned char (*v)[16];
+	size_t n, cap;
+};
+static int ref_record(struct locked *l, const char *name, struct record *r, void *arg)
+{
+	struct refs *refs = arg;
+	(void)l;
+	(void)name;
+	if (timed_out(r->item.expires))
+		return 0;
+	if (refs->n == refs->cap) {
+		void *p;
+		size_t next = refs->cap ? refs->cap * 2 : 16;
+		if (next < refs->cap || next > SIZE_MAX / 16)
+			return 7;
+		p = realloc(refs->v, next * 16);
+		if (!p)
+			return 7;
+		refs->v = p;
+		refs->cap = next;
+	}
+	memcpy(refs->v[refs->n++], r->item.version, 16);
+	return 0;
+}
+static int id_cmp(const void *a, const void *b)
+{
+	return memcmp(a, b, 16);
+}
+static int expire_blob(struct locked *l, const char *unused, struct record *r, void *arg)
+{
+	struct refs *refs = arg;
+	char obj[36];
+	struct stat st;
+	unsigned char absent[32] = { 0 };
+	int rc, removed;
+	(void)unused;
+	if (!timed_out(r->item.expires) ||
+	    (refs->n && bsearch(r->item.version, refs->v, refs->n, 16, id_cmp)))
+		return 0;
+	objname(obj, 'v', r->item.version);
+	if (fstatat(l->dir, obj, &st, AT_SYMLINK_NOFOLLOW))
+		return errno == ENOENT ? 0 : 7;
+	rc = audit_begin(l, r, "expire-gc", 'G', XV_AUDIT_REMOVED, absent);
+	if (rc)
+		return rc;
+	removed = unlinkat(l->dir, obj, 0) || fsync(l->dir);
+	rc = audit_replay(l);
+	return rc ? rc : (removed ? 7 : 0);
+}
+int xv_gc(const struct xv_ctx *c)
+{
+	struct locked l;
+	struct refs refs = { NULL, 0, 0 };
+	DIR *d = NULL;
+	struct dirent *e;
+	int fd, rc = enter(&l, c, 1);
+	if (rc)
+		return rc;
+	rc = records(&l, ref_record, &refs);
+	if (rc)
+		goto out;
+	QSORT(refs.v, refs.n, id_cmp);
+	rc = records(&l, expire_blob, &refs);
+	if (rc)
+		goto out;
+	fd = openat(l.dir, ".", DIRFLAGS);
+	if (fd < 0) {
+		rc = 7;
+		goto out;
+	}
+	d = fdopendir(fd);
+	if (!d) {
+		close(fd);
+		rc = 7;
+		goto out;
+	}
+	for (;;) {
+		const char *name;
+		errno = 0;
+		e = readdir(d);
+		if (!e) {
+			if (errno)
+				rc = 7;
+			break;
+		}
+		name = e->d_name;
+		if (valid_name(name, 'v')) {
+			unsigned i;
+			unsigned char id[16];
+			for (i = 0; i < 16; i++) {
+				unsigned char a = name[2 + i * 2], b = name[3 + i * 2];
+				id[i] = (unsigned char)(((a <= '9' ? a - '0' : a - 'a' + 10) << 4) | (b <= '9' ? b - '0' : b - 'a' + 10));
+			}
+			if (refs.n && bsearch(id, refs.v, refs.n, 16, id_cmp))
+				continue;
+		} else if (!valid_name(name, 't') && !valid_name(name, 's'))
+			continue;
+		rc = remove_tree(l.dir, name, 0);
+		if (rc)
+			break;
+	}
+	if (!rc && fsync(l.dir))
+		rc = 7;
+out:
+	if (d)
+		closedir(d);
+	free(refs.v);
+	leave(&l);
+	return rc;
+}
+int xv_permit(const struct xv_ctx *c, const unsigned char delegate[32], const unsigned char recipient[32],
+	      const unsigned char share[16], const unsigned char version[16], uint64_t epoch, uint64_t *expires)
+{
+	struct locked l;
+	struct record r;
+	int rc = enter(&l, c, 0);
+	if (rc)
+		return rc;
+	rc = authorize(&l, recipient, share, version, epoch, &r);
+	if (!rc && (!visible(c, &r, delegate) || !key_in((const unsigned char(*)[32])r.via, r.nvia, delegate)))
+		rc = 5;
+	if (!rc)
+		*expires = r.item.expires;
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+int xv_cached(const struct xv_ctx *c, const unsigned char owner[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, int *fd, unsigned char key[32])
+{
+	struct locked l;
+	struct record r;
+	char name[36];
+	struct stat st;
+	int rc = enter(&l, c, 0);
+	if (rc)
+		return rc;
+	*fd = -1;
+	objname(name, 'm', share);
+	rc = get_record(&l, name, &r);
+	if (!rc && (!r.item.received || timed_out(r.item.expires) || memcmp(r.owner, owner, 32) ||
+		    memcmp(r.item.version, version, 16) || r.item.epoch != epoch))
+		rc = 5;
+	if (!rc) {
+		objname(name, 'v', version);
+		*fd = openat(l.dir, name, FILEFLAGS);
+		if (*fd < 0 || fstat(*fd, &st) || !S_ISREG(st.st_mode)) {
+			if (*fd >= 0)
+				close(*fd);
+			*fd = -1;
+			rc = 7;
+		} else if (key)
+			memcpy(key, r.key, 32);
+	}
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+
+int xv_receive(const struct xv_ctx *c, const unsigned char owner[32], const struct xv_item *i,
+	       const unsigned char key[32], int input_fd, int sealed, xv_guard guard, void *data)
+{
+	return receive_impl(c, owner, i, key, input_fd, sealed, guard, data, 0);
+}
+int xv_apply_cached(const struct xv_ctx *c, const struct xv_item *i, int sealed,
+		    xv_guard guard, void *data)
+{
+	if (!i)
+		return 5;
+	return receive_impl(c, i->owner, i, NULL, -1, sealed, guard, data, 1);
+}
+
+int xv_restore_mode(const struct xv_ctx *c, const struct xv_item *i, int sealed, xv_guard guard, void *data)
+{
+	return i && i->received ? xv_apply_cached(c, i, sealed, guard, data) : 5;
+}
+
+/* A complete, authenticated publisher inventory can invalidate a formerly
+ * received version. Keep the user's working files and Git exclusion intact. */
+int xv_forget(const struct xv_ctx *c, const unsigned char owner[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch)
+{
+	struct locked l;
+	struct record r;
+	char name[36];
+	int rc = enter(&l, c, 1);
+	if (rc)
+		return rc;
+	objname(name, 'm', share);
+	rc = get_record(&l, name, &r);
+	if (!rc && r.item.received && !memcmp(owner, r.owner, 32) &&
+	    !memcmp(version, r.item.version, 16) && r.item.epoch == epoch)
+		rc = erase_as(&l, name, &r, NULL, "owner-withdrawal");
+	if (rc == 5)
+		rc = 0;
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+
+int xv_digest(const struct xv_ctx *c, const unsigned char recipient[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, unsigned char digest[32])
+{
+	struct locked l;
+	struct record r;
+	int rc = enter(&l, c, 0);
+	if (rc)
+		return rc;
+	rc = authorize(&l, recipient, share, version, epoch, &r);
+	if (!rc)
+		memcpy(digest, r.digest, 32);
+	leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+
+int xv_restore(const struct xv_ctx *c, const struct xv_item *i, xv_guard guard, void *data)
+{
+	return xv_restore_mode(c, i, 0, guard, data);
+}
diff --git a/xfile/xfvault.h b/xfile/xfvault.h
new file mode 100644
index 0000000000..ae71e7ab57
--- /dev/null
+++ b/xfile/xfvault.h
@@ -0,0 +1,102 @@
+#ifndef XF_VAULT_H
+#define XF_VAULT_H
+#include <stddef.h>
+#include <stdint.h>
+#define XV_PATH 4096
+#define XV_ACL	64
+struct xv_transfer {
+	unsigned char generation[16];
+	void (*release_guard)(void *);
+};
+struct xv_item;
+struct xv_link_grant {
+	const unsigned char *peer;
+	const unsigned char *file_recipient; /* Only a Git-mode single-device pin. */
+	const struct xv_item *offers;
+	size_t count;
+};
+struct xv_ctx {
+	const char *store, *root;
+	unsigned char wrap[32];
+	struct xv_transfer *transfer;
+	const struct xv_link_grant *link; /* Session-scoped, never serialized. */
+};
+struct xv_item {
+	char path[XV_PATH];
+	unsigned char share[16], version[16], owner[32];
+	uint64_t epoch, expires, bytes;
+	char kind; /* 'f' or 'd' */
+	int received, materialized;
+	unsigned char digest[32]; /* frozen SHA-256 from the authenticated owner */
+};
+typedef int (*xv_cb)(const struct xv_item *, void *);
+typedef int (*xv_guard)(const char *path, char kind, void *);
+struct xv_event {
+	uint64_t sequence, timestamp, epoch;
+	char operation[24], path[XV_PATH];
+	unsigned char share[16], version[16];
+	unsigned recipients, delegates, changes;
+	unsigned char acl[XV_ACL][32], via[XV_ACL][32];
+};
+#define XV_AUDIT_CONTENT   1U
+#define XV_AUDIT_ACL	   2U
+#define XV_AUDIT_DELEGATES 4U
+#define XV_AUDIT_TTL	   8U
+#define XV_AUDIT_APPLIED   16U
+#define XV_AUDIT_REMOVED   32U
+typedef int (*xv_event_cb)(const struct xv_event *, void *);
+int xv_audit(const struct xv_ctx *, xv_event_cb, void *);
+int xv_stored_path_ok(const char *);
+int xv_path_ok(const char *path);
+int xv_begin_transfer(struct xv_ctx *, struct xv_transfer *);
+int xv_can_apply(const struct xv_ctx *, const char *path);
+int xv_add(const struct xv_ctx *, const char *, const unsigned char (*)[32],
+	   size_t, int replace_acl, uint64_t expires, int set_expiry, int dry_run);
+int xv_add_via(const struct xv_ctx *, const char *, const unsigned char (*)[32],
+	       size_t, int replace_acl, uint64_t expires, int set_expiry, int dry_run,
+	       const unsigned char (*via)[32], size_t nvia, int replace_via);
+/* A confirmed invitation authorizes only the offered immutable directory
+ * records. Preflight and publication share the worktree vault lock. */
+#define XV_PAIR_MAX 128
+int xv_pair_grant(const struct xv_ctx *, const struct xv_item *offers, size_t count,
+		  const unsigned char pub[32]);
+int xv_permit(const struct xv_ctx *, const unsigned char delegate[32],
+	      const unsigned char recipient[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, uint64_t *expires);
+int xv_cached(const struct xv_ctx *, const unsigned char owner[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, int *fd, unsigned char key[32]);
+struct xv_summary {
+	uint64_t entries, bytes, publications, subscriptions;
+};
+int xv_preview(const struct xv_ctx *, const char *path, struct xv_summary *);
+int xv_clean_report(const struct xv_ctx *, struct xv_summary *);
+int xv_del_report(const struct xv_ctx *, const char *, struct xv_summary *);
+int xv_del(const struct xv_ctx *, const char *);
+int xv_clean(const struct xv_ctx *);
+int xv_gc(const struct xv_ctx *);
+/* NULL recipient lists local records, including expired publications.
+ * A non-NULL recipient lists only active publications for that public key.
+ * The callback executes under a shared vault lock; do not re-enter the vault. */
+int xv_list(const struct xv_ctx *, const unsigned char *recipient, xv_cb, void *);
+/* Local owned snapshots explicitly eligible for automatic project sharing. */
+int xv_list_linkable(const struct xv_ctx *, xv_cb, void *);
+/* Check a frozen Git-origin catalog under one vault lock. A withdrawn,
+ * replaced, or expired record invalidates the key for the entire catalog. */
+int xv_check_publication(const struct xv_ctx *, const struct xv_item *, size_t);
+int xv_digest(const struct xv_ctx *, const unsigned char recipient[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, unsigned char digest[32]);
+int xv_allowed(const struct xv_ctx *, const unsigned char recipient[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch);
+int xv_export(const struct xv_ctx *, const unsigned char recipient[32],
+	      const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
+	      int *fd, unsigned char key[32]);
+/* Positioned, complete, authenticated-owner spool; key comes from a mutually
+ * authenticated session. 'guard' installs and verifies the Git protections. */
+int xv_forget(const struct xv_ctx *, const unsigned char owner[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch);
+int xv_apply_cached(const struct xv_ctx *, const struct xv_item *, int sealed, xv_guard, void *);
+int xv_restore_mode(const struct xv_ctx *, const struct xv_item *, int sealed, xv_guard, void *);
+int xv_restore(const struct xv_ctx *, const struct xv_item *, xv_guard, void *);
+int xv_receive(const struct xv_ctx *, const unsigned char owner[32], const struct xv_item *,
+	       const unsigned char key[32], int input_fd, int sealed_only, xv_guard, void *);
+#endif
-- 
gitgitgadget

